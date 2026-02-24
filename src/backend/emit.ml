open Asm

(* external gethi : float -> int32 = "gethi"
external getlo : float -> int32 = "getlo" *)

let stackset = ref S.empty (* すでにSaveされた変数の集合 (caml2html: emit_stackset) *)
let stackmap = ref [] (* Saveされた変数の、スタックにおける位置 (caml2html: emit_stackmap) *)
let save x =
  stackset := S.add x !stackset;
  if not (List.mem x !stackmap) then
    stackmap := !stackmap @ [x]
(* let savef x =
  stackset := S.add x !stackset;
  if not (List.mem x !stackmap) then
    (let pad =
      if List.length !stackmap mod 2 = 0 then [] else [Id.gentmp Type.Int] in
    stackmap := !stackmap @ pad @ [x; x]) *)
let locate x =
  let rec loc = function
    | [] -> []
    | y :: zs when x = y -> 0 :: List.map succ (loc zs)
    | y :: zs -> List.map succ (loc zs) in
  loc !stackmap
let offset x = 4 * List.hd (locate x)
let stacksize () = align ((List.length !stackmap + 1) * 4)

let reg r =
  if is_reg r
  then String.sub r 1 (String.length r - 1)
  else r

let load_label r label =
  let r' = reg r in
  (* 本来はラベルが32bitなので分割を行うが、一旦考慮せずアセンブリに検知を任せる *)
  (* Printf.sprintf
    "\tlis\t%s, ha16(%s)\n\taddi\t%s, %s, lo16(%s)\n"
    r' label r' r' label *)
  Printf.sprintf
    "\tla\t%s, %s\n"
    r' label

(* 関数呼び出しのために引数を並べ替える(register shuffling) (caml2html: emit_shuffle) *)
let rec shuffle sw xys =
  (* remove identical moves *)
  let _, xys = List.partition (fun (x, y) -> x = y) xys in
  (* find acyclic moves *)
  match List.partition (fun (_, y) -> List.mem_assoc y xys) xys with
  | [], [] -> []
  | (x, y) :: xys, [] -> (* no acyclic moves; resolve a cyclic move *)
      (y, sw) :: (x, y) :: shuffle sw (List.map
                                         (function
                                           | (y', z) when y = y' -> (sw, z)
                                           | yz -> yz)
                                         xys)
  | xys, acyc -> acyc @ shuffle sw xys

type dest = Tail | NonTail of Id.t (* 末尾かどうかを表すデータ型 (caml2html: emit_dest) *)
let rec generator_all oc = function (* 命令列のアセンブリ生成 (caml2html: emit_g) *)
  | dest, Ans(node) -> generator oc (dest, node)
  | dest, Let((x, t), node, e) ->
      generator oc (NonTail(x), node);
      generator_all oc (dest, e)
and generator oc = function (* 各命令のアセンブリ生成 (caml2html: emit_gprime) *)
  (* 末尾でなかったら計算結果をdestにセット (caml2html: emit_nontail) *)
  | dest, node ->
    let Loc(exp, pos_start, pos_end) = node in
    let start_line = pos_start.pos_lnum in
    let end_line = pos_end.pos_lnum in
    let line_msg =
    match (start_line, end_line) with
    | (s, e) when s = e ->
        Printf.sprintf "! line %d" s
    | (s, e) ->
        Printf.sprintf "! line %d-%d" start_line end_line
    in
    match dest, exp with
    | NonTail(_), Nop -> ()
    | NonTail(x), Li(i) when -512 <= i && i < 512 -> (* 取り敢えずmincamlのppcに倣ってここで場合分け *)
        Printf.fprintf oc "\tli\t%s, %d\t%s\n" (reg x) i line_msg
    | NonTail(x), Li(i) when -8388608 <= i && i < 8388608 -> (* 即値が10bitを超えたが24bit以内 *)
        let middle = (i lsr 10) land 0x3fff in
        let lower  = i land 0x3ff in
        let r = reg x in
        Printf.fprintf oc "\tli\t%s, %d\t%s\n" r lower line_msg;
        Printf.fprintf oc "\tlmi\t%s, %d\t%s\n" r middle line_msg
    | NonTail(x), Li(i) -> (* 即値が24bitを超えた場合 *)
        let upper  = (i lsr 24) land 0xff in
        let middle = (i lsr 10) land 0x3fff in
        let lower  = i land 0x3ff in
        let r = reg x in
        Printf.fprintf oc "\tli\t%s, %d\t%s\n"  r lower line_msg;
        Printf.fprintf oc "\tlmi\t%s, %d\t%s\n" r middle line_msg;
        Printf.fprintf oc "\tlui\t%s, %d\t%s\n" r upper line_msg
    | NonTail(x), FLi(Id.L(l)) ->
        let s = load_label (reg reg_tmp) l in
        Printf.fprintf oc "%s\tflw\t%s, 0(%s)\t%s\n" s (reg x) (reg reg_tmp) line_msg
    | NonTail(x), SetL(Id.L(y)) ->
        let s = load_label x y in
        Printf.fprintf oc "%s" s
    | NonTail(x), Mr(y) when x = y -> ()
    | NonTail(x), Mr(y) -> Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), Neg(y) -> Printf.fprintf oc "\tneg\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), Add(y, V(z)) -> Printf.fprintf oc "\tadd\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), Add(y, C(z)) -> Printf.fprintf oc "\taddi\t%s, %s, %d\t%s\n" (reg x) (reg y) z line_msg
    | NonTail(x), Sub(y, V(z)) -> Printf.fprintf oc "\tsub\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), Sub(y, C(z)) -> Printf.fprintf oc "\tsubi\t%s, %s, %d\t%s\n" (reg x) (reg y) z line_msg
    | NonTail(x), Xor(y, V(z)) -> Printf.fprintf oc "\txor\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), Xor(y, C(z)) -> Printf.fprintf oc "\txori\t%s, %s, %d\t%s\n" (reg x) (reg y) z line_msg
    | NonTail(x), Slw(y, V(z)) -> Printf.fprintf oc "\tsll\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), Slw(y, C(z)) -> Printf.fprintf oc "\tslli\t%s, %s, %d\t%s\n" (reg x) (reg y) z line_msg
    | NonTail(x), Srw(y, V(z)) -> Printf.fprintf oc "\tsrl\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), Srw(y, C(z)) -> Printf.fprintf oc "\tsrli\t%s, %s, %d\t%s\n" (reg x) (reg y) z line_msg
    | NonTail(x), Lwz(y, V(z)) -> failwith "unimplemented lwz with V" () (* simm.mlの変換で消えているはず *)
    | NonTail(x), Lwz(y, C(z)) -> Printf.fprintf oc "\tlw\t%s, %d(%s)\t%s\n" (reg x) z (reg y) line_msg
    | NonTail(_), Stw(x, y, V(z)) -> failwith "unimplemented stw with V" () (* simm.mlの変換で消えているはず *)
    | NonTail(_), Stw(x, y, C(z)) -> Printf.fprintf oc "\tsw\t%s, %d(%s)\t%s\n" (reg x) z (reg y) line_msg
    | NonTail(x), FMr(y) when x = y -> ()
    | NonTail(x), FMr(y) -> Printf.fprintf oc "\tfmv\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FNeg(y) -> Printf.fprintf oc "\tfneg\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FAdd(y, z) -> Printf.fprintf oc "\tfadd\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), FSub(y, z) -> Printf.fprintf oc "\tfsub\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), FMul(y, z) -> Printf.fprintf oc "\tfmul\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), FInv(y) -> Printf.fprintf oc "\tfinv\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), Lfd(y, V(z)) -> failwith "unimplemented lfd with V" () (* simm.mlの変換で消えているはず *)
    | NonTail(x), Lfd(y, C(z)) -> Printf.fprintf oc "\tflw\t%s, %d(%s)\t%s\n" (reg x) z (reg y) line_msg
    | NonTail(_), Stfd(x, y, V(z)) -> failwith "unimplemented stfd with V" () (* simm.mlの変換で消えているはず *)
    | NonTail(_), Stfd(x, y, C(z)) -> Printf.fprintf oc "\tfsw\t%s, %d(%s)\t%s\n" (reg x) z (reg y) line_msg
    | NonTail(x), Read -> Printf.fprintf oc "\tread_int %s\t%s\n" (reg x) line_msg
    | NonTail(x), FRead -> Printf.fprintf oc "\tread_float %s\t%s\n" (reg x) line_msg
    | NonTail(_), Print x -> Printf.fprintf oc "\tprint_char %s\t%s\n" (reg x) line_msg
    | NonTail(x), FHalf y -> Printf.fprintf oc "\tfhalf\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FSqr y -> Printf.fprintf oc "\tfsqr\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FSqrt y -> Printf.fprintf oc "\tfsqrt\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FAbs y -> Printf.fprintf oc "\tfabs\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FLess(y, z) -> Printf.fprintf oc "\tfless\t%s, %s, %s\t%s\n" (reg x) (reg y) (reg z) line_msg
    | NonTail(x), FIszero y -> Printf.fprintf oc "\tfiszero\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FIspos y -> Printf.fprintf oc "\tfispos\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FIsneg y -> Printf.fprintf oc "\tfisneg\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), Floor y -> Printf.fprintf oc "\tfloor\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), FToi y -> Printf.fprintf oc "\tftoi\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(x), ITof y -> Printf.fprintf oc "\titof\t%s, %s\t%s\n" (reg x) (reg y) line_msg
    | NonTail(_), Comment(s) -> Printf.fprintf oc "#\t%s\n" s
    (* 退避の仮想命令の実装 (caml2html: emit_save) *)
    | NonTail(_), Save(x, y) when List.mem x allregs && not (S.mem y !stackset) ->
        save y;
        Printf.fprintf oc "\tsw\t%s, %d(%s)\t%s\n" (reg x) (-4-offset y) (reg reg_sp) line_msg
    | NonTail(_), Save(x, y) when List.mem x allfregs && not (S.mem y !stackset) ->
        save y;
        Printf.fprintf oc "\tfsw\t%s, %d(%s)\t%s\n" (reg x) (-4-offset y) (reg reg_sp) line_msg
    | NonTail(_), Save(x, y) -> assert (S.mem y !stackset); ()
    (* 復帰の仮想命令の実装 (caml2html: emit_restore) *)
    | NonTail(x), Restore(y) when List.mem x allregs ->
        Printf.fprintf oc "\tlw\t%s, %d(%s)\t%s\n" (reg x) (-4-offset y) (reg reg_sp) line_msg
    | NonTail(x), Restore(y) ->
        assert (List.mem x allfregs);
        Printf.fprintf oc "\tflw\t%s, %d(%s)\t%s\n" (reg x) (-4-offset y) (reg reg_sp) line_msg
    (* 末尾だったら計算結果を第一レジスタにセットしてリターン (caml2html: emit_tailret) *)
    | Tail, (Nop | Stw _ | Stfd _ | Read | FRead | Comment _ | Save _) ->
        generator oc (NonTail(Id.gentmp Type.Unit), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (Li _ | SetL _ | Mr _ | Neg _ | Add _ | Sub _ | Xor _ | Slw _ | Lwz _ | Print _ | FLess _ | FIszero _ | FIspos _ | FIsneg _ | FToi _) ->
        generator oc (NonTail(regs.(0)), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (FLi _ | FMr _ | FNeg _ | FAdd _ | FSub _ | FMul _ | FInv _ | Lfd _ | FHalf _ | FSqr _ | FSqrt _ | FAbs _ | ITof _ | Floor _ ) ->
        generator oc (NonTail(fregs.(0)), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (Restore(x)) ->
        (match locate x with
        | [i] -> generator oc (NonTail(regs.(0)), node)
        | [i; j] when i + 1 = j -> generator oc (NonTail(fregs.(0)), node)
        | _ -> assert false);
        Printf.fprintf oc "\tret\n";
    | Tail, IfEq(x, y, e1, e2) ->
        generator_tail_if oc (reg x) (reg y) e1 e2 line_msg "beq" "bne"
    | Tail, IfLE(x, y, e1, e2) ->
        generator_tail_if oc (reg x) (reg y) e1 e2 line_msg "ble" "bgt"
    | Tail, IfGE(x, y, e1, e2) ->
        generator_tail_if oc (reg x) (reg y) e1 e2 line_msg "bge" "blt"
    | NonTail(z), IfEq(x, y, e1, e2) ->
        generator_non_tail_if oc (reg x) (reg y) (NonTail(z)) e1 e2 line_msg "beq" "bne"
    | NonTail(z), IfLE(x, y, e1, e2) ->
        generator_non_tail_if oc (reg x) (reg y) (NonTail(z)) e1 e2 line_msg "ble" "bgt"
    | NonTail(z), IfGE(x, y, e1, e2) ->
        generator_non_tail_if oc (reg x) (reg y) (NonTail(z)) e1 e2 line_msg "bge" "blt"
    (* 関数呼び出しの仮想命令の実装 (caml2html: emit_call) *)
    | Tail, CallCls(x, ys, zs) -> (* 末尾呼び出し (caml2html: emit_tailcall) *)
        generator_args oc [(x, reg_cl)] ys zs line_msg;
        Printf.fprintf oc "\tlw\t%s, 0(%s)\t%s\n" (reg reg_tmp) (reg reg_cl) line_msg;
        Printf.fprintf oc "\tjalr\tx0, %s, 0\t%s\n" (reg reg_tmp) line_msg;
    | Tail, CallDir(Id.L(x), ys, zs) -> (* 末尾呼び出し *)
        generator_args oc [] ys zs line_msg;
        Printf.fprintf oc "\tjal\tx0, \t%s\t%s\n" x line_msg;
    | NonTail(a), CallCls(x, ys, zs) ->
        Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg reg_tmp) (reg reg_ra) line_msg;
        generator_args oc [(x, reg_cl)] ys zs line_msg;
        let ss = stacksize () in
        Printf.fprintf oc "\tsubi\t%s, %s, %d\t%s\n" (reg reg_sp) (reg reg_sp) ss line_msg;
        Printf.fprintf oc "\tsw\t%s, %d(%s)\t%s\n" (reg reg_tmp) 0 (reg reg_sp) line_msg;
        Printf.fprintf oc "\tlw\t%s, 0(%s)\t%s\n" (reg reg_tmp) (reg reg_cl) line_msg;
        Printf.fprintf oc "\tjalr\t%s, %s, 0\t%s\n" (reg reg_ra) (reg reg_tmp) line_msg;
        Printf.fprintf oc "\tlw\t%s, %d(%s)\t%s\n" (reg reg_tmp) 0 (reg reg_sp) line_msg;
        Printf.fprintf oc "\taddi\t%s, %s, %d\t%s\n" (reg reg_sp) (reg reg_sp) ss line_msg;
        if List.mem a allregs && a <> regs.(0) then
          Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg a) (reg regs.(0)) line_msg
        else if List.mem a allfregs && a <> fregs.(0) then
          Printf.fprintf oc "\tfmv\t%s, %s\t%s\t\n" (reg a) (reg fregs.(0)) line_msg;
        Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg reg_ra) (reg reg_tmp) line_msg
    | (NonTail(a), CallDir(Id.L(x), ys, zs)) ->
        Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg reg_tmp) (reg reg_ra) line_msg;
        generator_args oc [] ys zs line_msg;
        let ss = stacksize () in
        Printf.fprintf oc "\tsubi\t%s, %s, %d\t%s\n" (reg reg_sp) (reg reg_sp) ss line_msg;
        Printf.fprintf oc "\tsw\t%s, %d(%s)\t%s\n" (reg reg_tmp) 0 (reg reg_sp) line_msg;
        Printf.fprintf oc "\tjal\t%s, %s\t%s\n" (reg reg_ra) x line_msg;
        Printf.fprintf oc "\tlw\t%s, %d(%s)\t%s\n" (reg reg_tmp) 0 (reg reg_sp    ) line_msg;
        Printf.fprintf oc "\taddi\t%s, %s, %d\t%s\n" (reg reg_sp) (reg reg_sp) ss line_msg;
        if List.mem a allregs && a <> regs.(0) then
          Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg a) (reg regs.(0)) line_msg
        else if List.mem a allfregs && a <> fregs.(0) then
          Printf.fprintf oc "\tfmv\t%s, %s\t%s\n" (reg a) (reg fregs.(0)) line_msg;
        Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg reg_ra) (reg reg_tmp) line_msg
and generator_tail_if oc x y e1 e2 line_msg b bn =
  let b_else = Id.genid (b ^ "_else") in
  Printf.fprintf oc "\t%s\t%s, %s, %s\t%s\n" bn x y b_else line_msg;
  let stackset_back = !stackset in
  generator_all oc (Tail, e1);
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_all oc (Tail, e2)
and generator_non_tail_if oc x y dest e1 e2 line_msg b bn =
  let b_else = Id.genid (b ^ "_else") in
  let b_cont = Id.genid (b ^ "_cont") in
  Printf.fprintf oc "\t%s\t%s, %s, %s\t%s\n" bn x y b_else line_msg;
  let stackset_back = !stackset in
  generator_all oc (dest, e1);
  let stackset1 = !stackset in
  Printf.fprintf oc "\tjal\tx0, %s\t%s\n" b_cont line_msg;
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_all oc (dest, e2);
  Printf.fprintf oc "%s:\n" b_cont;
  let stackset2 = !stackset in
  stackset := S.inter stackset1 stackset2
and generator_args oc x_reg_cl ys zs line_msg =
  let (i, yrs) =
    List.fold_left
      (fun (i, yrs) y -> (i + 1, (y, regs.(i)) :: yrs))
      (0, x_reg_cl)
      ys
  in
  List.iter
    (fun (y, r) -> Printf.fprintf oc "\tmv\t%s, %s\t%s\n" (reg r) (reg y) line_msg)
    (shuffle reg_sw yrs);
  let (d, zfrs) =
    List.fold_left
      (fun (d, zfrs) z -> (d + 1, (z, fregs.(d)) :: zfrs))
      (0, [])
      zs
  in
  List.iter
    (fun (z, fr) -> Printf.fprintf oc "\tfmv\t%s, %s\t%s\n" (reg fr) (reg z) line_msg)
    (shuffle reg_fsw zfrs)

let generator_func oc { name = Id.L(x); args = _; fargs = _; body = e; ret = _ } =
  Printf.fprintf oc "%s:\n" x;
  stackset := S.empty;
  stackmap := [];
  generator_all oc (Tail, e)

let f oc (Prog(fdata, fundefs, e)) =
  let frame_size = 32 in (* 仮のspのサイズ、多分後で変更する *)
  Format.eprintf "generating assembly...@.";

  Printf.fprintf oc "\t.text\n";
  Printf.fprintf oc "\tjal\tx0, _min_caml_start\n";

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
    (Printf.fprintf oc "\t.data\n";
    List.iter
      (fun (Id.L(x), d) ->
        Printf.fprintf oc "\t.align 2\n";
        Printf.fprintf oc "%s:\t # %f\n" x d;
        Printf.fprintf oc "\t.word\t%ld\n" (Int32.bits_of_float d))
      fdata);

  (* テキストセクション *)
  Printf.fprintf oc "\t.text\n";
  Printf.fprintf oc "\t.global _min_caml_start\n";
  Printf.fprintf oc "\t.align 2\n";

  (* 各関数の生成 *)
  List.iter (fun fundef -> generator_func oc fundef) fundefs;

  (* エントリポイント *)
  Printf.fprintf oc "_min_caml_start: # main entry point\n";

  (* 戻りアドレスを一時退避 *)
  Printf.fprintf oc "\tsubi sp, sp, %d\n" frame_size;
  Printf.fprintf oc "\tsw %s, %d(sp)\n" (reg reg_ra) (frame_size - 4);

  (* callee-save registerは一旦なしと扱う *)
  (* Printf.fprintf oc "\tsw s0, %d(sp)\n" (frame_size - 8);
  Printf.fprintf oc "\tsw s1, %d(sp)\n" (frame_size - 12);
  Printf.fprintf oc "\tsw s2, %d(sp)\n" (frame_size - 16); *)

  Printf.fprintf oc "#\tmain program starts\n";
  stackset := S.empty;
  stackmap := [];
  generator_all oc (NonTail("_R_0"), e);
  Printf.fprintf oc "#\tmain program ends\n";

  (* フレーム復元 *)
  Printf.fprintf oc "\tlw %s, %d(sp)\n" (reg reg_ra) (frame_size - 4);
  (* Printf.fprintf oc "\tlw s0, %d(sp)\n" (frame_size - 8);
  Printf.fprintf oc "\tlw s1, %d(sp)\n" (frame_size - 12);
  Printf.fprintf oc "\tlw s2, %d(sp)\n" (frame_size - 16); *)
  Printf.fprintf oc "\taddi sp, sp, %d\n" frame_size;
  Printf.fprintf oc "\tret\n";
