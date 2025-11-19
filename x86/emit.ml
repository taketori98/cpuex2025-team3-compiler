open Asm

external gethi : float -> int32 = "gethi"
external getlo : float -> int32 = "getlo"

let stackset = ref S.empty (* すでにSaveされた変数の集合 (caml2html: emit_stackset) *)
let stackmap = ref [] (* Saveされた変数の、スタックにおける位置 (caml2html: emit_stackmap) *)
let save x =
  stackset := S.add x !stackset;
  if not (List.mem x !stackmap) then
    stackmap := !stackmap @ [x]
let savef x =
  stackset := S.add x !stackset;
  if not (List.mem x !stackmap) then
    (let pad =
      if List.length !stackmap mod 2 = 0 then [] else [Id.gentmp Type.Int] in
    stackmap := !stackmap @ pad @ [x; x])
let locate x =
  let rec loc = function
    | [] -> []
    | y :: zs when x = y -> 0 :: List.map succ (loc zs)
    | y :: zs -> List.map succ (loc zs) in
  loc !stackmap
let offset x = 4 * List.hd (locate x)
let stacksize () = align (List.length !stackmap * 4)

let pp_id_or_imm = function
  | V(x) -> x
  | C(i) -> "$" ^ string_of_int i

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
  | dest, Ans(exp) -> generator oc (dest, exp)
  | dest, Let((x, t), exp, e) ->
      generator oc (NonTail(x), exp);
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
    | NonTail(x), Set(i) -> Printf.fprintf oc "\tmovl\t$%d, %s\t%s\n" i x line_msg
    | NonTail(x), SetL(Id.L(y)) -> Printf.fprintf oc "\tmovl\t$%s, %s\t%s\n" y x line_msg
    | NonTail(x), Mov(y) ->
        if x <> y then Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" y x line_msg
    | NonTail(x), Neg(y) ->
        if x <> y then Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" y x line_msg;
        Printf.fprintf oc "\tnegl\t%s\t%s\n" x line_msg
    | NonTail(x), Add(y, z') ->
        if V(x) = z' then
          Printf.fprintf oc "\taddl\t%s, %s\t%s\n" y x line_msg
        else
          (if x <> y then Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\taddl\t%s, %s\t%s\n" (pp_id_or_imm z') x line_msg)
    | NonTail(x), Sub(y, z') ->
        if V(x) = z' then
          (Printf.fprintf oc "\tsubl\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tnegl\t%s\t%s\n" x line_msg)
        else
          (if x <> y then Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tsubl\t%s, %s\t%s\n" (pp_id_or_imm z') x line_msg)
    | NonTail(x), Ld(y, V(z), i) -> Printf.fprintf oc "\tmovl\t(%s,%s,%d), %s\t%s\n" y z i x line_msg
    | NonTail(x), Ld(y, C(j), i) -> Printf.fprintf oc "\tmovl\t%d(%s), %s\t%s\n" (j * i) y x line_msg
    | NonTail(_), St(x, y, V(z), i) -> Printf.fprintf oc "\tmovl\t%s, (%s,%s,%d)\t%s\n" x y z i line_msg
    | NonTail(_), St(x, y, C(j), i) -> Printf.fprintf oc "\tmovl\t%s, %d(%s)\t%s\n" x (j * i) y line_msg
    | NonTail(x), FMovD(y) ->
        if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg
    | NonTail(x), FNegD(y) ->
        if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
        Printf.fprintf oc "\txorpd\tmin_caml_fnegd, %s\t%s\n" x line_msg
    | NonTail(x), FAddD(y, z) ->
        if x = z then
          Printf.fprintf oc "\taddsd\t%s, %s\t%s\n" y x line_msg
        else
          (if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\taddsd\t%s, %s\n" z x)
    | NonTail(x), FSubD(y, z) ->
        if x = z then (* [XXX] ugly *)
          let ss = stacksize () in
          Printf.fprintf oc "\tmovsd\t%s, %d(%s)\t%s\n" z ss reg_sp line_msg;
          if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tsubsd\t%d(%s), %s\t%s\n" ss reg_sp x line_msg
        else
          (if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tsubsd\t%s, %s\t%s\n" z x line_msg)
    | NonTail(x), FMulD(y, z) ->
        if x = z then
          Printf.fprintf oc "\tmulsd\t%s, %s\t%s\n" y x line_msg
        else
          (if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tmulsd\t%s, %s\t%s\n" z x line_msg)
    | NonTail(x), FDivD(y, z) ->
        if x = z then (* [XXX] ugly *)
          let ss = stacksize () in
          Printf.fprintf oc "\tmovsd\t%s, %d(%s)\t%s\n" z ss reg_sp line_msg;
          if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tdivsd\t%d(%s), %s\t%s\n" ss reg_sp x line_msg
        else
          (if x <> y then Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" y x line_msg;
          Printf.fprintf oc "\tdivsd\t%s, %s\t%s\n" z x line_msg)
    | NonTail(x), LdDF(y, V(z), i) -> Printf.fprintf oc "\tmovsd\t(%s,%s,%d), %s\t%s\n" y z i x line_msg
    | NonTail(x), LdDF(y, C(j), i) -> Printf.fprintf oc "\tmovsd\t%d(%s), %s\t%s\n" (j * i) y x line_msg
    | NonTail(_), StDF(x, y, V(z), i) -> Printf.fprintf oc "\tmovsd\t%s, (%s,%s,%d)\t%s\n" x y z i line_msg
    | NonTail(_), StDF(x, y, C(j), i) -> Printf.fprintf oc "\tmovsd\t%s, %d(%s)\t%s\n" x (j * i) y line_msg
    | NonTail(_), Comment(s) -> Printf.fprintf oc "\t# %s\t%s\n" s line_msg
    (* 退避の仮想命令の実装 (caml2html: emit_save) *)
    | NonTail(_), Save(x, y) when List.mem x allregs && not (S.mem y !stackset) ->
        save y;
        Printf.fprintf oc "\tmovl\t%s, %d(%s)\t%s\n" x (offset y) reg_sp line_msg
    | NonTail(_), Save(x, y) when List.mem x allfregs && not (S.mem y !stackset) ->
        savef y;
        Printf.fprintf oc "\tmovsd\t%s, %d(%s)\t%s\n" x (offset y) reg_sp line_msg
    | NonTail(_), Save(x, y) -> assert (S.mem y !stackset); ()
    (* 復帰の仮想命令の実装 (caml2html: emit_restore) *)
    | NonTail(x), Restore(y) when List.mem x allregs ->
        Printf.fprintf oc "\tmovl\t%d(%s), %s\t%s\n" (offset y) reg_sp x line_msg
    | NonTail(x), Restore(y) ->
        assert (List.mem x allfregs);
        Printf.fprintf oc "\tmovsd\t%d(%s), %s\t%s\n" (offset y) reg_sp x line_msg
    (* 末尾だったら計算結果を第一レジスタにセットしてret (caml2html: emit_tailret) *)
    | Tail, (Nop | St _ | StDF _ | Comment _ | Save _) ->
      generator oc (NonTail(Id.gentmp Type.Unit), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (Set _ | SetL _ | Mov _ | Neg _ | Add _ | Sub _ | Ld _ ) ->
      generator oc (NonTail(regs.(0)), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (FMovD _ | FNegD _ | FAddD _ | FSubD _ | FMulD _ | FDivD _ | LdDF _) ->
      generator oc (NonTail(fregs.(0)), node);
        Printf.fprintf oc "\tret\n";
    | Tail, (Restore(x)) ->
        (match locate x with
    | [i] -> generator oc (NonTail(regs.(0)), node)
    | [i; j] when i + 1 = j -> generator oc (NonTail(fregs.(0)), node)
        | _ -> assert false);
        Printf.fprintf oc "\tret\n";
    | Tail, IfEq(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_tail_if oc e1 e2 line_msg "je" "jne"
    | Tail, IfLE(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_tail_if oc e1 e2 line_msg "jle" "jg"
    | Tail, IfGE(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_tail_if oc e1 e2 line_msg "jge" "jl"
    | Tail, IfFEq(x, y, e1, e2) ->
    Printf.fprintf oc "\tcomisd\t%s, %s\t%s\n" y x line_msg;
    generator_tail_if oc e1 e2 line_msg "je" "jne"
    | Tail, IfFLE(x, y, e1, e2) ->
    Printf.fprintf oc "\tcomisd\t%s, %s\t%s\n" y x line_msg;
    generator_tail_if oc e1 e2 line_msg "jbe" "ja"
    | NonTail(z), IfEq(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_non_tail_if oc (NonTail(z)) e1 e2 line_msg "je" "jne"
    | NonTail(z), IfLE(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_non_tail_if oc (NonTail(z)) e1 e2 line_msg "jle" "jg"
    | NonTail(z), IfGE(x, y', e1, e2) ->
      Printf.fprintf oc "\tcmpl\t%s, %s\t%s\n" (pp_id_or_imm y') x line_msg;
      generator_non_tail_if oc (NonTail(z)) e1 e2 line_msg "jge" "jl"
    | NonTail(z), IfFEq(x, y, e1, e2) ->
      Printf.fprintf oc "\tcomisd\t%s, %s\t%s\n" y x line_msg;
      generator_non_tail_if oc (NonTail(z)) e1 e2 line_msg "je" "jne"
    | NonTail(z), IfFLE(x, y, e1, e2) ->
      Printf.fprintf oc "\tcomisd\t%s, %s\t%s\n" y x line_msg;
      generator_non_tail_if oc (NonTail(z)) e1 e2 line_msg "jbe" "ja"
    (* 関数呼び出しの仮想命令の実装 (caml2html: emit_call) *)
    | Tail, CallCls(x, ys, zs) -> (* 末尾呼び出し (caml2html: emit_tailcall) *)
      generator_args oc [(x, reg_cl)] ys zs line_msg;
      Printf.fprintf oc "\tjmp\t*(%s)\t%s\n" reg_cl line_msg;
    | Tail, CallDir(Id.L(x), ys, zs) -> (* 末尾呼び出し *)
      generator_args oc [] ys zs line_msg;
      Printf.fprintf oc "\tjmp\t%s\t%s\n" x line_msg;
    | NonTail(a), CallCls(x, ys, zs) ->
      generator_args oc [(x, reg_cl)] ys zs line_msg;
        let ss = stacksize () in
        if ss > 0 then Printf.fprintf oc "\taddl\t$%d, %s\t%s\n" ss reg_sp line_msg;
        Printf.fprintf oc "\tcall\t*(%s)\t%s\n" reg_cl line_msg;
        if ss > 0 then Printf.fprintf oc "\tsubl\t$%d, %s\t%s\n" ss reg_sp line_msg;
        if List.mem a allregs && a <> regs.(0) then
          Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" regs.(0) a line_msg
        else if List.mem a allfregs && a <> fregs.(0) then
          Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" fregs.(0) a line_msg
    | NonTail(a), CallDir(Id.L(x), ys, zs) ->
      generator_args oc [] ys zs line_msg;
        let ss = stacksize () in
        if ss > 0 then Printf.fprintf oc "\taddl\t$%d, %s\t%s\n" ss reg_sp line_msg;
        Printf.fprintf oc "\tcall\t%s\t%s\n" x line_msg;
        if ss > 0 then Printf.fprintf oc "\tsubl\t$%d, %s\t%s\n" ss reg_sp line_msg;
        if List.mem a allregs && a <> regs.(0) then
          Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" regs.(0) a line_msg
        else if List.mem a allfregs && a <> fregs.(0) then
          Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" fregs.(0) a line_msg
and generator_tail_if oc e1 e2 line_msg b bn =
  let b_else = Id.genid (b ^ "_else") in
  Printf.fprintf oc "\t%s\t%s\t%s\n" bn b_else line_msg;
  let stackset_back = !stackset in
  generator_all oc (Tail, e1);
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_all oc (Tail, e2)
and generator_non_tail_if oc dest e1 e2 line_msg b bn =
  let b_else = Id.genid (b ^ "_else") in
  let b_cont = Id.genid (b ^ "_cont") in
  Printf.fprintf oc "\t%s\t%s\t%s\n" bn b_else line_msg;
  let stackset_back = !stackset in
  generator_all oc (dest, e1);
  let stackset1 = !stackset in
  Printf.fprintf oc "\tjmp\t%s\t%s\n" b_cont line_msg;
  Printf.fprintf oc "%s:\n" b_else;
  stackset := stackset_back;
  generator_all oc (dest, e2);
  Printf.fprintf oc "%s:\n" b_cont;
  let stackset2 = !stackset in
  stackset := S.inter stackset1 stackset2
and generator_args oc x_reg_cl ys zs line_msg =
  assert (List.length ys <= Array.length regs - List.length x_reg_cl);
  assert (List.length zs <= Array.length fregs);
  let sw = Printf.sprintf "%d(%s)" (stacksize ()) reg_sp in
  let (i, yrs) =
    List.fold_left
      (fun (i, yrs) y -> (i + 1, (y, regs.(i)) :: yrs))
      (0, x_reg_cl)
      ys in
  List.iter
    (fun (y, r) -> Printf.fprintf oc "\tmovl\t%s, %s\t%s\n" y r line_msg)
    (shuffle sw yrs);
  let (d, zfrs) =
    List.fold_left
      (fun (d, zfrs) z -> (d + 1, (z, fregs.(d)) :: zfrs))
      (0, [])
      zs in
  List.iter
    (fun (z, fr) -> Printf.fprintf oc "\tmovsd\t%s, %s\t%s\n" z fr line_msg)
    (shuffle sw zfrs)

let generator_func oc { name = Id.L(x); args = _; fargs = _; body = e; ret = _ } =
  Printf.fprintf oc "%s:\n" x;
  stackset := S.empty;
  stackmap := [];
  generator_all oc (Tail, e)

let f oc (Prog(data, fundefs, e)) =
  Format.eprintf "generating assembly...@.";
  Printf.fprintf oc ".data\n";
  Printf.fprintf oc ".balign\t8\n";
  List.iter
    (fun (Id.L(x), d) ->
      Printf.fprintf oc "%s:\t# %f\n" x d;
      Printf.fprintf oc "\t.long\t0x%lx\n" (gethi d);
      Printf.fprintf oc "\t.long\t0x%lx\n" (getlo d))
    data;
  Printf.fprintf oc ".text\n";
  List.iter (fun fundef -> generator_func oc fundef) fundefs;
  Printf.fprintf oc ".globl\tmin_caml_start\n";
  Printf.fprintf oc "min_caml_start:\n";
  Printf.fprintf oc ".globl\t_min_caml_start\n";
  Printf.fprintf oc "_min_caml_start: # for cygwin\n";
  Printf.fprintf oc "\tpushl\t%%eax\n";
  Printf.fprintf oc "\tpushl\t%%ebx\n";
  Printf.fprintf oc "\tpushl\t%%ecx\n";
  Printf.fprintf oc "\tpushl\t%%edx\n";
  Printf.fprintf oc "\tpushl\t%%esi\n";
  Printf.fprintf oc "\tpushl\t%%edi\n";
  Printf.fprintf oc "\tpushl\t%%ebp\n";
  Printf.fprintf oc "\tmovl\t32(%%esp),%s\n" reg_sp;
  Printf.fprintf oc "\tmovl\t36(%%esp),%s\n" regs.(0);
  Printf.fprintf oc "\tmovl\t%s,%s\n" regs.(0) reg_hp;
  stackset := S.empty;
  stackmap := [];
  generator_all oc (NonTail(regs.(0)), e);
  Printf.fprintf oc "\tpopl\t%%ebp\n";
  Printf.fprintf oc "\tpopl\t%%edi\n";
  Printf.fprintf oc "\tpopl\t%%esi\n";
  Printf.fprintf oc "\tpopl\t%%edx\n";
  Printf.fprintf oc "\tpopl\t%%ecx\n";
  Printf.fprintf oc "\tpopl\t%%ebx\n";
  Printf.fprintf oc "\tpopl\t%%eax\n";
  Printf.fprintf oc "\tret\n";
