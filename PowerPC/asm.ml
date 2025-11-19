(* PowerPC assembly with a few virtual instructions *)

type id_or_imm = V of Id.t | C of int
type t = (* 命令の列 (caml2html: sparcasm_t) *)
  | Ans of node
  | Let of (Id.t * Type.t) * node * t
and node = Loc of exp * Lexing.position * Lexing.position
and exp = (* 一つ一つの命令に対応する式 (caml2html: sparcasm_exp) *)
  | Nop
  | Li of int
  | FLi of Id.l
  | SetL of Id.l
  | Mr of Id.t
  | Neg of Id.t
  | Add of Id.t * id_or_imm
  | Sub of Id.t * id_or_imm
  | Slw of Id.t * id_or_imm
  | Lwz of Id.t * id_or_imm
  | Stw of Id.t * Id.t * id_or_imm
  | FMr of Id.t
  | FNeg of Id.t
  | FAdd of Id.t * Id.t
  | FSub of Id.t * Id.t
  | FMul of Id.t * Id.t
  | FDiv of Id.t * Id.t
  | Lfd of Id.t * id_or_imm
  | Stfd of Id.t * Id.t * id_or_imm
  | Comment of string
  (* virtual instructions *)
  | IfEq of Id.t * id_or_imm * t * t
  | IfLE of Id.t * id_or_imm * t * t
  | IfGE of Id.t * id_or_imm * t * t (* 左右対称ではないので必要 *)
  | IfFEq of Id.t * Id.t * t * t
  | IfFLE of Id.t * Id.t * t * t
  (* closure address, integer arguments, and float arguments *)
  | CallCls of Id.t * Id.t list * Id.t list
  | CallDir of Id.l * Id.t list * Id.t list
  | Save of Id.t * Id.t (* レジスタ変数の値をスタック変数へ保存 (caml2html: sparcasm_save) *)
  | Restore of Id.t (* スタック変数から値を復元 (caml2html: sparcasm_restore) *)
type fundef = { name : Id.l; args : Id.t list; fargs : Id.t list; body : t; ret : Type.t }
(* プログラム全体 = 浮動小数点数テーブル + トップレベル関数 + メインの式 (caml2html: sparcasm_prog) *)
type prog = Prog of (Id.l * float) list * fundef list * t

let fletd(x, e1, e2) = Let((x, Type.Float), e1, e2)
let seq(e1, e2) = Let((Id.gentmp Type.Unit, Type.Unit), e1, e2)

let regs = (* Array.init 27 (fun i -> Printf.sprintf "_R_%d" i) *)
  [| "%r2"; "%r5"; "%r6"; "%r7"; "%r8"; "%r9"; "%r10";
     "%r11"; "%r12"; "%r13"; "%r14"; "%r15"; "%r16"; "%r17"; "%r18";
     "%r19"; "%r20"; "%r21"; "%r22"; "%r23"; "%r24"; "%r25"; "%r26";
     "%r27"; "%r28"; "%r29"; "%r30" |]
let fregs = Array.init 32 (fun i -> Printf.sprintf "%%f%d" i)
let allregs = Array.to_list regs
let allfregs = Array.to_list fregs
let reg_cl = regs.(Array.length regs - 1) (* closure address (caml2html: sparcasm_regcl) *)
let reg_sw = regs.(Array.length regs - 2) (* temporary for swap *)
let reg_fsw = fregs.(Array.length fregs - 1) (* temporary for swap *)
let reg_sp = "%r3" (* stack pointer *)
let reg_hp = "%r4" (* heap pointer (caml2html: sparcasm_reghp) *)
let reg_tmp = "%r31" (* [XX] ad hoc *)
let is_reg x = (x.[0] = '%')

(* super-tenuki *)
let rec remove_and_uniq xs = function
  | [] -> []
  | x :: ys when S.mem x xs -> remove_and_uniq xs ys
  | x :: ys -> x :: remove_and_uniq (S.add x xs) ys

(* free variables in the order of use (for spilling) (caml2html: sparcasm_fv) *)
let fv_id_or_imm = function V(x) -> [x] | _ -> []

let rec fv_exp = function
  | Nop | Li(_) | FLi(_) | SetL(_) | Comment(_) | Restore(_) -> []
  | Mr(x) | Neg(x) | FMr(x) | FNeg(x) | Save(x, _) -> [x]
  | Add(x, y') | Sub(x, y') | Slw(x, y') | Lfd(x, y') | Lwz(x, y') -> x :: fv_id_or_imm y'
  | Stw(x, y, z') | Stfd(x, y, z') -> x :: y :: fv_id_or_imm z'
  | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FDiv(x, y) -> [x; y]
  | IfEq(x, y', e1, e2) | IfLE(x, y', e1, e2) | IfGE(x, y', e1, e2) ->  x :: fv_id_or_imm y' @ remove_and_uniq S.empty (fv e1 @ fv e2) (* uniq here just for efficiency *)
  | IfFEq(x, y, e1, e2) | IfFLE(x, y, e1, e2) -> x :: y :: remove_and_uniq S.empty (fv e1 @ fv e2) (* uniq here just for efficiency *)
  | CallCls(x, ys, zs) -> x :: ys @ zs
  | CallDir(_, ys, zs) -> ys @ zs
and fv_node = function Loc(t, _, _) -> fv_exp t
and fv = function
  | Ans(node) -> fv_node node
  | Let((x, t), node, e) ->
      fv_node node @ remove_and_uniq (S.singleton x) (fv e)
let fv e = remove_and_uniq S.empty (fv e)

let rec concat e1 xt e2 =
  match e1 with
  | Ans(exp) -> Let(xt, exp, e2)
  | Let(yt, exp, e1') -> Let(yt, exp, concat e1' xt e2)

let align i = (if i mod 8 = 0 then i else i + 4)

(* asm出力用の関数 *)
let rec print_t indent t outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match t with
  | Ans(exp) ->
      Printf.fprintf outchan "%sAns\n" pad;
      print_node (indent + default_indent) exp outchan
  | Let((x, t), exp, e) ->
      Printf.fprintf outchan "%sLet (%s, %s) =\n" pad x (Type.display_type t);
      print_node (indent + default_indent) exp outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_t (indent + default_indent) e outchan
and print_node indent (Loc(exp, _, _)) outchan =
  print_exp indent exp outchan
and print_exp indent exp outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match exp with
  | Nop -> Printf.fprintf outchan "%sNop\n" pad
  | Li(i) -> Printf.fprintf outchan "%sLi %d\n" pad i
  | FLi(Id.L(l)) -> Printf.fprintf outchan "%sFLi %s\n" pad l
  | SetL(Id.L(l)) -> Printf.fprintf outchan "%sSetL %s\n" pad l
  | Mr(x) -> Printf.fprintf outchan "%sMr %s\n" pad x
  | Neg(x) -> Printf.fprintf outchan "%sNeg %s\n" pad x
  | Add(x, V(y)) -> Printf.fprintf outchan "%sAdd %s, %s\n" pad x y
  | Add(x, C(i)) -> Printf.fprintf outchan "%sAdd %s, %d\n" pad x i
  | Sub(x, V(y)) -> Printf.fprintf outchan "%sSub %s, %s\n" pad x y
  | Sub(x, C(i)) -> Printf.fprintf outchan "%sSub %s, %d\n" pad x i
  | Slw(x, V(y)) -> Printf.fprintf outchan "%sSlw %s, %s\n" pad x y
  | Slw(x, C(i)) -> Printf.fprintf outchan "%sSlw %s, %d\n" pad x i
  | Lwz(x, V(y)) -> Printf.fprintf outchan "%sLwz %s, %s\n" pad x y
  | Lwz(x, C(i)) -> Printf.fprintf outchan "%sLwz %s, %d\n" pad x i
  | Stw(x, y, V(z)) -> Printf.fprintf outchan "%sStw %s, %s, %s\n" pad x y z
  | Stw(x, y, C(i)) -> Printf.fprintf outchan "%sStw %s, %s, %d\n" pad x y i
  | FMr(x) -> Printf.fprintf outchan "%sFMr %s\n" pad x
  | FNeg(x) -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd(x, y) -> Printf.fprintf outchan "%sFAdd %s, %s\n" pad x y
  | FSub(x, y) -> Printf.fprintf outchan "%sFSub %s, %s\n" pad x y
  | FMul(x, y) -> Printf.fprintf outchan "%sFMul %s, %s\n" pad x y
  | FDiv(x, y) -> Printf.fprintf outchan "%sFDiv %s, %s\n" pad x y
  | Lfd(x, V(y)) -> Printf.fprintf outchan "%sLfd %s, %s\n" pad x y
  | Lfd(x, C(i)) -> Printf.fprintf outchan "%sLfd %s, %d\n" pad x i
  | Stfd(x, y, V(z)) -> Printf.fprintf outchan "%sStfd %s, %s, %s\n" pad x y z
  | Stfd(x, y, C(i)) -> Printf.fprintf outchan "%sStfd %s, %s, %d\n" pad x y i
  | Comment(s) -> Printf.fprintf outchan "%s# %s\n" pad s
  | IfEq(x, V(y), e1, e2) ->
      Printf.fprintf outchan "%sIfEq (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfEq(x, C(i), e1, e2) ->
      Printf.fprintf outchan "%sIfEq (%s, %d) then\n" pad x i;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfLE(x, V(y), e1, e2) ->
      Printf.fprintf outchan "%sIfLE (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfLE(x, C(i), e1, e2) ->
      Printf.fprintf outchan "%sIfLE (%s, %d) then\n" pad x i;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfGE(x, V(y), e1, e2) ->
      Printf.fprintf outchan "%sIfGE (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfGE(x, C(i), e1, e2) ->
      Printf.fprintf outchan "%sIfGE (%s, %d) then\n" pad x i;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfFEq(x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfFEq (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfFLE(x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfFLE (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | CallCls(x, ys, zs) ->
      Printf.fprintf outchan "%sCallCls (%s, [%s], [%s])\n" pad x (Id.pp_list ys) (Id.pp_list zs)
  | CallDir(Id.L(l), ys, zs) ->
      Printf.fprintf outchan "%sCallDir (%s, [%s], [%s])\n" pad l (Id.pp_list ys) (Id.pp_list zs)
  | Save(x, y) -> Printf.fprintf outchan "%sSave %s, %s\n" pad x y
  | Restore(x) -> Printf.fprintf outchan "%sRestore %s\n" pad x

let print_fundef indent { name = Id.L(l); args = xs; fargs = ys; body = e; ret = t } outchan =
  let pad = String.make indent ' ' in
  Printf.fprintf outchan "%sFunction %s:\n" pad l;
  Printf.fprintf outchan "%s  Args: [%s]\n" pad (String.concat ", " xs);
  Printf.fprintf outchan "%s  FArgs: [%s]\n" pad (String.concat ", " ys);
  Printf.fprintf outchan "%s  Ret: %s\n" pad (Type.display_type t);
  Printf.fprintf outchan "%s  Body:\n" pad;
  print_t (indent + 4) e outchan

let print_prog indent (Prog(data, fundefs, e)) outchan =
  List.iter (fun (Id.L(l), d) -> Printf.fprintf outchan "%sData %s: %f\n" (String.make indent ' ') l d) data;
  List.iter (fun fd -> print_fundef indent fd outchan) fundefs;
  Printf.fprintf outchan "%sMain:\n" (String.make indent ' ');
  print_t (indent + 2) e outchan