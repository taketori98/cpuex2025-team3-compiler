open Asm
open BasicBlock

module BlockSet = Set.Make(Int)

(* exit以外の子孫すべて *)
let get_descendants bb_map bid =
  (* dfs search *)
  let visited = ref BlockSet.empty in
  let stack = ref [bid] in
  while !stack <> [] do
    let v = List.hd !stack in
    stack := List.tl !stack;
    if not (BlockSet.mem v !visited) then (
      visited := BlockSet.add v !visited;
      match BlockMap.find_opt v bb_map with
      | Some block ->
        (match block.succ with
        | Some succs -> stack := succs @ !stack
        | None -> ())
      | None -> ()
    )
  done;
  BlockSet.remove max_int !visited

let get_common_descendant bb_map block =
  let succ1, succ2 =
    match block.succ with
    | Some([x; y]) -> (x, y)
    | _ -> failwith "is_branch_tail: not a branch block"
  in
  (* 共通の子孫がいればnon-tail *)
  let desc1 = get_descendants bb_map succ1 in
  let desc2 = get_descendants bb_map succ2 in
  let inter = BlockSet.inter desc1 desc2 in
  BlockSet.fold (fun x acc ->
    match acc with
    | None -> Some x
    | Some y -> Some (min x y)
  ) inter None

(* 以下emitと共通 *)
let stackset = ref S.empty
let stackmap = ref []
let save x =
  stackset := S.add x !stackset;
  if not (List.mem x !stackmap) then
    stackmap := !stackmap @ [x]

let locate x =
  let rec loc = function
    | [] -> []
    | y :: zs when x = y -> 0 :: List.map succ (loc zs)
    | _ :: zs -> List.map succ (loc zs) in
  loc !stackmap
let offset x = 4 * List.hd (locate x)
let stacksize () = align ((List.length !stackmap + 1) * 4)

let reg r =
  if is_reg r
  then String.sub r 1 (String.length r - 1)
  else r

type asm_instr =
  | Reg3 of {rd: string; rs1: string; rs2: string}
  | Reg2Imm of {rd: string; rs1: string; imm: int}
  | Reg2 of {rd: string; rs1: string}
  | RegImm of {rd: string; imm: int}
  | RegLabel of {rd: string; label: string}
  | Br of {rs1: string; rs2: string; label: string}
  | Print of {rs1: string}
  | Read of {rd: string}

let print_code op asm_instr line_msg_opt oc =
  let line_msg =
    match line_msg_opt with
    | Some msg -> msg
    | None -> ""
  in
  match asm_instr with
  | Reg3 {rd; rs1; rs2} ->
    Printf.fprintf oc "\t%s\t%s, %s, %s\t%s\n" op (reg rd) (reg rs1) (reg rs2) line_msg
  | Reg2Imm {rd; rs1; imm} ->
    (match op with
    | "lw" | "sw" | "flw" | "fsw" ->
      Printf.fprintf oc "\t%s\t%s, %d(%s)\t%s\n" op (reg rd) imm (reg rs1) line_msg
    | _ ->  Printf.fprintf oc "\t%s\t%s, %s, %d\t%s\n" op (reg rd) (reg rs1) imm line_msg)
  | Reg2 {rd; rs1} ->
    Printf.fprintf oc "\t%s\t%s, %s\t%s\n" op (reg rd) (reg rs1) line_msg
  | RegImm {rd; imm} ->
    Printf.fprintf oc "\t%s\t%s, %d\t%s\n" op (reg rd) imm line_msg
  | RegLabel {rd; label} ->
    Printf.fprintf oc "\t%s\t%s, %s\t%s\n" op (reg rd) label line_msg
  | Br {rs1; rs2; label} ->
    Printf.fprintf oc "\t%s\t%s, %s, %s\t%s\n" op (reg rs1) (reg rs2) label line_msg
  | Print {rs1} ->
    Printf.fprintf oc "\t%s\t%s\t%s\n" op (reg rs1) line_msg
  | Read {rd} ->
    Printf.fprintf oc "\t%s\t%s\t%s\n" op (reg rd) line_msg

let print_load_label r label oc =
  print_code "la" (RegLabel {rd = r; label = label}) None oc

let op_str exp =
  match exp with
  | Nop -> "nop"
  | Li(_) -> "li"
  | FLi(_) -> "fli"
  | SetL(_) -> "setl"
  | Mv(_) -> "mv"
  | Neg(_) -> "neg"
  | FMv(_) -> "fmv"
  | FNeg(_) -> "fneg"
  | FInv(_) -> "finv"
  | FHalf(_) -> "fhalf"
  | FSqr(_) -> "fsqr"
  | FSqrt(_) -> "fsqrt"
  | FAbs(_) -> "fabs"
  | FIszero(_) -> "fiszero"
  | FIspos(_) -> "fispos"
  | FIsneg(_) -> "fisneg"
  | Floor(_) -> "floor"
  | FToi(_) -> "ftoi"
  | ITof(_) -> "itof"
  | FLess(_, _) -> "fless"
  | Add(_, V(_)) -> "add"
  | Add(_, C(_)) -> "addi"
  | Sub(_, V(_)) -> "sub"
  | Sub(_, C(_)) -> "subi"
  | Xor(_, V(_)) -> "xor"
  | Xor(_, C(_)) -> "xori"
  | Slw(_, V(_)) -> "sll"
  | Slw(_, C(_)) -> "slli"
  | Srw(_, V(_)) -> "sra"
  | Srw(_, C(_)) -> "srai"
  | FAdd(_, _) -> "fadd"
  | FSub(_, _) -> "fsub"
  | FMul(_, _) -> "fmul"
  | Lw(_, _) -> "lw"
  | Sw(_, _, _) -> "sw"
  | FLw(_, _) -> "flw"
  | FSw(_, _, _) -> "fsw"
  | Read -> "read_int"
  | FRead -> "read_float"
  | Print(_) -> "print_char"
  | _ -> failwith "op_str: invalid operation"

let rec generator bid oc dest node =
  let Loc(exp, pos) = node in
  let start_line, end_line = Pos.calculate_line pos in
  let line_msg = Printf.sprintf "! block %d" bid in
  match dest with
  | Some(x) -> (
    match exp with
    | Nop -> ()
    | Li(i) when -512 <= i && i < 512 ->
      print_code "li" (RegImm {rd = x; imm = i}) (Some line_msg) oc
    | Li(i) when -8388608 <= i && i < 8388608 -> (* 即値が10bitを超えたが24bit以内 *)
        let middle = (i lsr 10) land 0x3fff in
        let lower  = i land 0x3ff in
        print_code "li" (RegImm {rd = x; imm = lower}) (Some line_msg) oc;
        print_code "lui" (RegImm {rd = x; imm = middle}) None oc;
    | Li(i) ->
      let upper  = (i lsr 24) land 0xff in
      let middle = (i lsr 10) land 0x3fff in
      let lower  = i land 0x3ff in
      print_code "li" (RegImm {rd = x; imm = lower}) (Some line_msg) oc;
      print_code "lmi" (RegImm {rd = x; imm = middle}) None oc;
      print_code "lui" (RegImm {rd = x; imm = upper}) None oc
    | FLi(Id.L(l)) ->
      print_load_label (reg reg_tmp) l oc;
      print_code "flw" (Reg2Imm {rd = x; rs1 = reg_tmp; imm = 0}) (Some line_msg) oc
    | SetL(Id.L(y)) ->
      print_load_label x y oc
    | Mv(y) | FMv(y) when x = y -> ()
    | Mv(y) | Neg(y) | FMv(y) | FNeg(y)
    | FInv(y) | FHalf(y) | FSqr(y) | FSqrt(y) | FAbs(y)
    | FIszero(y) | FIspos(y) | FIsneg(y) | Floor(y) | FToi(y) | ITof(y) ->
      print_code (op_str exp) (Reg2 {rd = x; rs1 = y}) (Some line_msg) oc
    | Add(y, V(z)) | Sub(y, V(z)) | Xor(y, V(z)) | Slw(y, V(z)) | Srw(y, V(z)) ->
      print_code (op_str exp) (Reg3 {rd = x; rs1 = y; rs2 = z}) (Some line_msg) oc
    | Add(y, C(z)) | Sub(y, C(z)) | Xor(y, C(z)) | Slw(y, C(z)) | Srw(y, C(z)) ->
      print_code (op_str exp) (Reg2Imm {rd = x; rs1 = y; imm = z}) (Some line_msg) oc
    | FAdd(y, z) | FSub(y, z) | FMul(y, z) | FLess(y, z) ->
      print_code (op_str exp) (Reg3 {rd = x; rs1 = y; rs2 = z}) (Some line_msg) oc
    | Lw(y, C(z)) | FLw(y, C(z)) ->
      print_code (op_str exp) (Reg2Imm {rd = x; rs1 = y; imm = z}) (Some line_msg) oc
    | Sw(y, z, C(w)) | FSw(y, z, C(w)) ->
      print_code (op_str exp) (Reg2Imm {rd = y; rs1 = z; imm = w}) (Some line_msg) oc
    | Lw(_, V(_)) | FLw(_, V(_)) | Sw(_, _, V(_)) | FSw(_, _, V(_)) ->
      let msg = Printf.sprintf "emitBb: immediate required for %s" (op_str exp) in
      failwith msg
    | Read | FRead ->
      print_code (op_str exp) (Read {rd = x}) (Some line_msg) oc
    | Print(y) ->
      print_code (op_str exp) (Print {rs1 = y}) (Some line_msg) oc
    | Comment(s) -> Printf.fprintf oc "#\t%s\n" s
    | Save(y, z) when List.mem y (reg_hp :: allregs) && not (S.mem z !stackset) ->
      save z;
      print_code "sw" (Reg2Imm {rd = y; rs1 = reg_sp; imm = -4 - offset z}) (Some line_msg) oc
    | Save(y, z) when List.mem y allfregs && not (S.mem z !stackset) ->
      save z;
      print_code "fsw" (Reg2Imm {rd = y; rs1 = reg_sp; imm = -4 - offset z}) (Some line_msg) oc
    | Save(y, z) ->
      if (S.mem z !stackset) then ()
      else
        let msg = Printf.sprintf "emitBb: trying to save unrecognized register %s as %s" y z in
        failwith msg
    | Restore(y) when List.mem x allregs ->
      print_code "lw" (Reg2Imm {rd = x; rs1 = reg_sp; imm = -4 - offset y}) (Some line_msg) oc
    | Restore(y) ->
      assert (List.mem x allfregs);
      print_code "flw" (Reg2Imm {rd = x; rs1 = reg_sp; imm = -4 - offset y}) (Some line_msg) oc
    | CallCls(_, _, _) | CallDir(_, _ , _) ->
      let ss = stacksize () in
      print_code "subi" (Reg2Imm {rd = reg_sp; rs1 = reg_sp; imm = ss}) (Some line_msg) oc;
      print_code "sw" (Reg2Imm {rd = reg_ra; rs1 = reg_sp; imm = 0}) (Some line_msg) oc;
      (match exp with
      | CallCls(_, _, _) ->
        print_code "lw" (Reg2Imm {rd = reg_tmp; rs1 = reg_cl; imm = 0}) (Some line_msg) oc;
        print_code "jalr" (Reg2Imm {rd = reg_ra; rs1 = reg_tmp; imm = 0}) (Some line_msg) oc
      | CallDir(Id.L(y), _, _) ->
        print_code "jal" (RegLabel {rd = reg_ra; label = y}) (Some line_msg) oc;
      | _ -> failwith "unreachable");
      print_code "lw" (Reg2Imm {rd = reg_ra; rs1 = reg_sp; imm = 0}) (Some line_msg) oc;
      print_code "addi" (Reg2Imm {rd = reg_sp; rs1 = reg_sp; imm = ss}) (Some line_msg) oc
    | _ -> failwith "emitBb: unexpected branch expr"
  )
  | None -> (
    match exp with
    | CallCls(_, _, _) ->
      print_code "jalr" (Reg2Imm {rd = reg_zero; rs1 = reg_tmp; imm = 0}) (Some line_msg) oc
    | CallDir(Id.L(x), _, _) ->
      print_code "jal" (RegLabel {rd = reg_zero; label = x}) (Some line_msg) oc;
    | Nop -> ()
    | Restore(_) ->
      failwith "emitBb: restore detection in ans"
    | If(_, _, _, _, _) ->
      failwith "emitBb: unexpected branch expr"
    | _ ->
      (* 非 call/nop の末尾式は戻り値レジスタへ出力して終了する。
         float 系と int 系で戻りレジスタを使い分ける。 *)
      let is_float =
        match exp with
        | FMv(_) | FNeg(_) | FInv(_) | FHalf(_) | FSqr(_) | FSqrt(_) | FAbs(_) | FIszero(_) | FIspos(_) | FIsneg(_) | FAdd(_, _) | FSub(_, _) | FMul(_, _) | FLw(_, _) | FRead -> true
        | _ -> false
      in
      let ret_reg = if is_float then reg_freturn else reg_return in
      (* 再利用: 単純にこのノードを戻りレジスタ宛で生成する。 *)
      generator bid oc (Some ret_reg) node
  )

and generator_tail_if oc x y succ1 succ2 b bn target bb_map cfg visited is_main =
  let b_else = Id.genid (b ^ "_else") in
  print_code bn (Br {rs1 = x; rs2 = y; label = b_else}) None oc;
  let stackset_back = !stackset in
  generator_block visited succ1 bb_map cfg oc target is_main;
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_block visited succ2 bb_map cfg oc target is_main

and generator_non_tail_if oc x y succ1 succ2 b bn target bb_map cfg visited is_main =
  let b_else = Id.genid (b ^ "_else") in
  let b_cont = Id.genid (b ^ "_cont") in
  print_code bn (Br {rs1 = x; rs2 = y; label = b_else}) None oc;
  let stackset_back = !stackset in
  generator_block visited succ1 bb_map cfg oc target is_main;
  let stackset1 = !stackset in
  print_code "jal" (RegLabel {rd = reg_zero; label = b_cont}) None oc;
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_block visited succ2 bb_map cfg oc target is_main;
  Printf.fprintf oc "%s:\n" b_cont;
  let stackset2 = !stackset in
  stackset := S.inter stackset1 stackset2

and generator_block visited bid bb_map cfg oc target is_main =
  if BlockSet.mem bid visited then ()
  else if bid = target then ()
  else
  let block = BlockMap.find bid bb_map in
  let visited' = BlockSet.add bid visited in
  let is_terminate = ref false in
  List.iter (fun (_, instr) ->
    match instr with
    | Subst((x, _), n) ->
      generator bid oc (Some x) n
    | Basic(n) ->
      let dest =
        (* 最後がCallCls/CallDirならjal/jalr ra ...という形に、そうでなければ末尾呼び出し *)
        if is_main then (
          let Loc(exp, _) = n in
          match exp with
          | CallCls(_, _, _) | CallDir(_, _, _) ->
            (match block.succ with
            | Some([x]) when x = max_int -> (Some ("dummy"))
            | None -> (Some ("dummy"))
            | _ -> None)
          | _ -> None
        ) else None
      in
      generator bid oc dest n;
      if dest = None then (
        let Loc(exp, _) = n in
        match exp with
        | CallCls(_, _, _) | CallDir(_, _, _) -> is_terminate := true
        | _ -> ()
      )
    | Branch(cond, x, y) ->
      is_terminate := true;
      let b, bn =
        match cond with
        | Eq -> "beq", "bne"
        | LE -> "ble", "bgt"
        | GE -> "bge", "blt"
      in
      let succ1, succ2 =
        match block.succ with
        | Some([x; y]) -> (x, y)
        | _ -> failwith "is_branch_tail: not a branch block"
      in
      (match get_common_descendant bb_map block with
      | Some target' ->
        generator_non_tail_if oc x y succ1 succ2 b bn target' bb_map cfg visited' is_main;
        generator_block visited' target' bb_map cfg oc target is_main
      | None ->
        generator_tail_if oc x y succ1 succ2 b bn target bb_map cfg visited' is_main
    )
  ) block.sentences;
  (* 終わりならretを挿入、続くなら再帰 *)
  if !is_terminate then () else (
    let print_ret () = if is_main then () else Printf.fprintf oc "\tret\n" in
    match block.succ with
    | Some([x]) when x = max_int -> print_ret ()
    | None -> print_ret ()
    | Some(succs) ->
      List.iter (fun succ ->
        generator_block visited' succ bb_map cfg oc target is_main
      ) succs
  )

let generator_func oc label bb_map cfg =
  let Id.L(x) = label in
  Printf.fprintf oc "%s:\n" x;
  stackset := S.empty;
  stackmap := [];
  generator_block BlockSet.empty 0 bb_map cfg oc max_int false

let f oc (fdata, fundefs, main) =
  Format.eprintf "generating assembly...@.";

  Printf.fprintf oc "\t.text\n";
  Printf.fprintf oc "\tjal\t%s, _min_caml_start\n" reg_zero;

  (* create_arrayをとりあえずハードコーディング *)
  Printf.fprintf oc "min_caml_create_array:\n";
  Printf.fprintf oc "\tmv\tt2, t0\n";
  Printf.fprintf oc "\tmv\tt0, hp\n";
  Printf.fprintf oc "create_array_loop:\n";
  Printf.fprintf oc "\tbne\tt2, x0, create_array_cont\n";
  Printf.fprintf oc "\tret\n";
  Printf.fprintf oc "create_array_cont:\n";
  Printf.fprintf oc "\tsw\tt1, 0(hp)\n";
  Printf.fprintf oc "\tsubi\tt2, t2, 1\n";
  Printf.fprintf oc "\taddi\thp, hp, 4\n";
  Printf.fprintf oc "\tj\tcreate_array_loop\n";
  Printf.fprintf oc "min_caml_create_float_array:\n";
  Printf.fprintf oc "\tmv\tt1, t0\n";
  Printf.fprintf oc "\tmv\tt0, hp\n";
  Printf.fprintf oc "create_float_array_loop:\n";
  Printf.fprintf oc "\tbne\tt1, x0, create_float_array_cont\n";
  Printf.fprintf oc "\tret\n";
  Printf.fprintf oc "create_float_array_cont:\n";
  Printf.fprintf oc "\tfsw\tf0, 0(hp)\n";
  Printf.fprintf oc "\tsubi\tt1, t1, 1\n";
  Printf.fprintf oc "\taddi\thp, hp, 4\n";
  Printf.fprintf oc "\tj\tcreate_float_array_loop\n";

  (* データセクション *)
  if fdata <> [] then
  (* テキストセクション *)
  Printf.fprintf oc "\t.text\n";
  Printf.fprintf oc "\t.global _min_caml_start\n";
  Printf.fprintf oc "\t.align 2\n";

  (* 各関数の生成 *)
  List.iter (fun (label, bb_map, cfg) -> generator_func oc label bb_map cfg) fundefs;

  (* エントリポイント *)
  Printf.fprintf oc "_min_caml_start: # main entry point\n";

  (* 戻りアドレスを一時退避 *)
  Printf.fprintf oc "\tsubi sp, sp, %d\n" 4;
  Printf.fprintf oc "\tsw %s, %d(sp)\n" (reg reg_ra) 0;
  Printf.fprintf oc "#\tmain program starts\n";
  stackset := S.empty;
  stackmap := [];
  let main_bb_map, main_cfg = main in
  generator_block BlockSet.empty 0 main_bb_map main_cfg oc max_int true;
  Printf.fprintf oc "#\tmain program ends\n";

  (* フレーム復元 *)
  Printf.fprintf oc "\tlw %s, %d(sp)\n" (reg reg_ra) 0;
  Printf.fprintf oc "\taddi sp, sp, %d\n" 4;
  Printf.fprintf oc "\tret\n";
