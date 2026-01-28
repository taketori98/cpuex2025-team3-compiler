(* PowerPC assembly with a few virtual instructions *)

type id_or_imm = V of Id.t | C of int
[@@deriving show]
type if_cond = Eq | LE | GE
[@@deriving show]
type t = (* 命令の列 (caml2html: sparcasm_t) *)
  | Ans of node
  | Let of (Id.t * Type.t) * node * t
and node = Loc of exp * (Lexing.position [@opaque]) * (Lexing.position [@opaque])
and exp = (* 一つ一つの命令に対応する式 (caml2html: sparcasm_exp) *)
  | Nop
  | Li of int (* load immediate、疑似命令 *)
  | FLi of Id.l (* load float immediate、疑似命令 *)
  | SetL of Id.l (* set label、疑似命令 *)
  | Mr of Id.t (* move register、疑似命令 *)
  | Neg of Id.t (* negate、疑似命令 *)
  | Add of Id.t * id_or_imm (* add *)
  | Sub of Id.t * id_or_imm (* subtract *)
  | Xor of Id.t * id_or_imm (* exclusive or *)
  | Slw of Id.t * id_or_imm (* shift left word *)
  | Srw of Id.t * id_or_imm (* shift right word *)
  | Lwz of Id.t * id_or_imm (* load word, オリジナルはlwzなので要修正 *)
  | Stw of Id.t * Id.t * id_or_imm (* store word *)
  | FMr of Id.t (* floating move register、疑似命令? *)
  | FNeg of Id.t (* floating negate、疑似命令 *)
  | FAdd of Id.t * Id.t (* floating add *)
  | FSub of Id.t * Id.t (* floating subtract *)
  | FMul of Id.t * Id.t (* floating multiply *)
  | FInv of Id.t (* floating inverse *)
  | Lfd of Id.t * id_or_imm (* load floating double *)
  | Stfd of Id.t * Id.t * id_or_imm (* store floating double *)
  | Comment of string (* コメント *)
  (* virtual instructions *)
  | IfEq of Id.t * Id.t * t * t (* beq, bne *)
  | IfLE of Id.t * Id.t * t * t (* ble, bgt / isa的に不要だが一旦残しておく *)
  | IfGE of Id.t * Id.t * t * t (* bge, blt *)
  (* | IfFEq of Id.t * Id.t * t * t (* feq *)
  | IfFLE of Id.t * Id.t * t * t fle *)
  (* closure address, integer arguments, and float arguments *)
  | CallCls of Id.t * Id.t list * Id.t list
  | CallDir of Id.l * Id.t list * Id.t list
  | Save of Id.t * Id.t (* レジスタ変数の値をスタック変数へ保存 (caml2html: sparcasm_save) *)
  | Restore of Id.t (* スタック変数から値を復元 (caml2html: sparcasm_restore) *)
  (* 新たにハードウェア実装する命令たち *)
  | Read
  | FRead
  | Print of Id.t (* 即値最適化は一旦しない *)
  | FHalf of Id.t
  | FSqr of Id.t
  | FSqrt of Id.t
  | FAbs of Id.t
  | FLess of Id.t * Id.t
  | FIszero of Id.t
  | FIspos of Id.t
  | FIsneg of Id.t
  | Floor of Id.t
  | FToi of Id.t
  | ITof of Id.t
[@@deriving show]
type fundef = { name : Id.l; args : Id.t list; fargs : Id.t list; body : t; ret : Type.t }
[@@deriving show]
(* プログラム全体 = 浮動小数点数テーブル + トップレベル関数 + メインの式 (caml2html: sparcasm_prog) *)
type prog = Prog of (Id.l * float) list * fundef list * t
[@@deriving show]

let fletd(x, e1, e2) = Let((x, Type.Float), e1, e2)
let seq(e1, e2) = Let((Id.gentmp Type.Unit, Type.Unit), e1, e2)

let saved_regs = Array.init 3 (fun i -> Printf.sprintf "%%s%d" i)  (* callee-saved registers *)
let temp_regs = Array.init 7 (fun i -> Printf.sprintf "%%t%d" i)  (* caller-saved registers *)
(* let arg_regs = Array.init 6 (fun i -> Printf.sprintf "%%a%d" i)  (* argument passing registers *) *)
let arg_regs = temp_regs
let all_caller_save_regs = Array.to_list temp_regs
let regs = Array.concat [saved_regs; temp_regs]
let saved_fregs = Array.init 8 (fun i -> Printf.sprintf "%%fs%d" i)
let temp_fregs = Array.init 8 (fun i -> Printf.sprintf "%%ft%d" i)
let arg_fregs = temp_fregs
let all_caller_save_fregs = Array.to_list temp_fregs
let fregs = Array.concat [saved_fregs; temp_fregs]
let allregs = Array.to_list regs
let allfregs = Array.to_list fregs
let reg_zero = "%zero" (* zero register *)
let reg_ra = "%ra" (* return address *)
let reg_sp = "%sp" (* stack pointer *)
let reg_hp = "%hp" (* heap pointer (caml2html: sparcasm_reghp) *)
let reg_tmp = "%tmp" (* [XX] ad hoc *)
let reg_cl = arg_regs.(Array.length arg_regs - 1) (* closure address (caml2html: sparcasm_regcl) *)
let reg_sw = temp_regs.(Array.length temp_regs - 2) (* temporary for swap *)
let reg_fsw = temp_fregs.(Array.length temp_fregs - 1) (* temporary for swap *)
let reg_return = arg_regs.(0) (* return value *)
let reg_freturn = arg_fregs.(0) (* floating return value *)
let is_reg x = (x.[0] = '%')

(* super-tenuki *)
let rec remove_and_uniq xs = function
  | [] -> []
  | x :: ys when S.mem x xs -> remove_and_uniq xs ys
  | x :: ys -> x :: remove_and_uniq (S.add x xs) ys

(* free variables in the order of use (for spilling) (caml2html: sparcasm_fv) *)
let fv_id_or_imm = function V(x) -> [x] | _ -> []

let rec fv_exp = function
  | Nop | Li(_) | FLi(_) | Read | FRead | SetL(_) | Comment(_) | Restore(_) -> []
  | Mr(x) | Neg(x) | FMr(x) | FNeg(x) | Print(x) | FInv(x) | FHalf(x) | FSqr(x) | FSqrt(x) | FAbs(x) |  FIszero(x) | FIspos(x) | FIsneg(x) | Floor(x) | FToi(x) | ITof(x) | Save(x, _) -> [x]
  | Add(x, y') | Sub(x, y') | Xor(x, y') | Slw(x, y') | Srw(x, y') | Lfd(x, y') | Lwz(x, y') -> x :: fv_id_or_imm y'
  | Stw(x, y, z') | Stfd(x, y, z') -> x :: y :: fv_id_or_imm z'
  | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FLess(x, y) -> [x; y]
  | IfEq(x, y, e1, e2) | IfLE(x, y, e1, e2) | IfGE(x, y, e1, e2) ->  x :: y :: remove_and_uniq S.empty (fv e1 @ fv e2) (* uniq here just for efficiency *)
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

let make_node exp =
  let pos = Lexing.dummy_pos in
  Loc(exp, pos, pos)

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
  | Xor(x, V(y)) -> Printf.fprintf outchan "%sXor %s, %s\n" pad x y
  | Xor(x, C(i)) -> Printf.fprintf outchan "%sXor %s, %d\n" pad x i
  | Slw(x, V(y)) -> Printf.fprintf outchan "%sSlw %s, %s\n" pad x y
  | Slw(x, C(i)) -> Printf.fprintf outchan "%sSlw %s, %d\n" pad x i
  | Srw(x, V(y)) -> Printf.fprintf outchan "%sSrw %s, %s\n" pad x y
  | Srw(x, C(i)) -> Printf.fprintf outchan "%sSrw %s, %d\n" pad x i
  | Lwz(x, V(y)) -> Printf.fprintf outchan "%sLwz %s, %s\n" pad x y
  | Lwz(x, C(i)) -> Printf.fprintf outchan "%sLwz %s, %d\n" pad x i
  | Stw(x, y, V(z)) -> Printf.fprintf outchan "%sStw %s, %s, %s\n" pad x y z
  | Stw(x, y, C(i)) -> Printf.fprintf outchan "%sStw %s, %s, %d\n" pad x y i
  | FMr(x) -> Printf.fprintf outchan "%sFMr %s\n" pad x
  | FNeg(x) -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd(x, y) -> Printf.fprintf outchan "%sFAdd %s, %s\n" pad x y
  | FSub(x, y) -> Printf.fprintf outchan "%sFSub %s, %s\n" pad x y
  | FMul(x, y) -> Printf.fprintf outchan "%sFMul %s, %s\n" pad x y
  | FInv(x) -> Printf.fprintf outchan "%sFInv %s\n" pad x
  | Lfd(x, V(y)) -> Printf.fprintf outchan "%sLfd %s, %s\n" pad x y
  | Lfd(x, C(i)) -> Printf.fprintf outchan "%sLfd %s, %d\n" pad x i
  | Stfd(x, y, V(z)) -> Printf.fprintf outchan "%sStfd %s, %s, %s\n" pad x y z
  | Stfd(x, y, C(i)) -> Printf.fprintf outchan "%sStfd %s, %s, %d\n" pad x y i
  | Comment(s) -> Printf.fprintf outchan "%s# %s\n" pad s
  | IfEq(x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfEq (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfLE(x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfLE (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | IfGE(x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfGE (%s, %s) then\n" pad x y;
      print_t (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) e2 outchan
  | CallCls(x, ys, zs) ->
      Printf.fprintf outchan "%sCallCls (%s, [%s], [%s])\n" pad x (Id.pp_list ys) (Id.pp_list zs)
  | CallDir(Id.L(l), ys, zs) ->
      Printf.fprintf outchan "%sCallDir (%s, [%s], [%s])\n" pad l (Id.pp_list ys) (Id.pp_list zs)
  | Save(x, y) -> Printf.fprintf outchan "%sSave %s, %s\n" pad x y
  | Restore(x) -> Printf.fprintf outchan "%sRestore %s\n" pad x
  | Read -> Printf.fprintf outchan "%sRead\n" pad
  | FRead -> Printf.fprintf outchan "%sFRead\n" pad
  | Print(x) -> Printf.fprintf outchan "%sPrint %s\n" pad x
  | FHalf(x) -> Printf.fprintf outchan "%sFHalf %s\n" pad x
  | FSqr(x) -> Printf.fprintf outchan "%sFSqr %s\n" pad x
  | FSqrt(x) -> Printf.fprintf outchan "%sFSqrt %s\n" pad x
  | FAbs(x) -> Printf.fprintf outchan "%sFAbs %s\n" pad x
  | FLess(x, y) -> Printf.fprintf outchan "%sFLess (%s, %s)\n" pad x y
  | FIszero(x) -> Printf.fprintf outchan "%sFIszero %s\n" pad x
  | FIspos(x) -> Printf.fprintf outchan "%sFIspos %s\n" pad x
  | FIsneg(x) -> Printf.fprintf outchan "%sFIsneg %s\n" pad x
  | Floor(x) -> Printf.fprintf outchan "%sFloor %s\n" pad x
  | FToi(x) -> Printf.fprintf outchan "%sFToi %s\n" pad x
  | ITof(x) -> Printf.fprintf outchan "%sITof %s\n" pad x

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