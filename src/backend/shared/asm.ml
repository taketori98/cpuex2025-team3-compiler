(* RISC-V assembly with a few virtual instructions; original is PowerPC *)

type id_or_imm = V of Id.t | C of int (* V:variable, C:constant *)
[@@deriving show]

type if_cond = Eq | LE | GE (* LEはble, bgtに対応 / isa的に不要だが一旦残しておく *)
[@@deriving show]
type t = (* 命令の列 (caml2html: sparcasm_t) *)
  | Ans of node
  | Let of (Id.t * Type.t) * node * t
and node = Loc of exp * Pos.position
and exp = (* 一つ一つの命令に対応する式 (caml2html: sparcasm_exp) *)
  | Nop
  | Li of int (* load immediate、疑似命令 *)
  | FLi of Id.l (* load float immediate、疑似命令 *)
  | SetL of Id.l (* set label、疑似命令 *)
  | Mv of Id.t (* move register、疑似命令 *)
  | Neg of Id.t (* negate、疑似命令 *)
  | Add of Id.t * id_or_imm (* add *)
  | Sub of Id.t * id_or_imm (* subtract *)
  | Xor of Id.t * id_or_imm (* exclusive or *)
  | Slw of Id.t * id_or_imm (* shift left word *)
  | Srw of Id.t * id_or_imm (* shift right word *)
  | Lw of Id.t * id_or_imm (* load word, オリジナルはLwなので要修正 *)
  | Sw of Id.t * Id.t * id_or_imm (* store word *)
  | FMv of Id.t (* floating move register、疑似命令? *)
  | FNeg of Id.t (* floating negate、疑似命令 *)
  | FAdd of Id.t * Id.t (* floating add *)
  | FSub of Id.t * Id.t (* floating subtract *)
  | FMul of Id.t * Id.t (* floating multiply *)
  | FInv of Id.t (* floating inverse *)
  | FLw of Id.t * id_or_imm (* load floating double *)
  | FSw of Id.t * Id.t * id_or_imm (* store floating double *)
  | Comment of string (* comment *)
  (* virtual instructions *)
  | If of if_cond * Id.t * Id.t * t * t (* beq, bne *)
  (* closure address or label, integer arguments, and float arguments *)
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
  (* ループ関係 *)
  | LoopHeader of Id.l * t
  | Jump of Id.l
[@@deriving show]
type fundef = { name : Id.l; args : Id.t list; fargs : Id.t list; body : t; ret : Type.t }
[@@deriving show]
(* プログラム全体 = 浮動小数点数テーブル + トップレベル関数 + メインの式 (caml2html: sparcasm_prog) *)
type prog = Prog of Utility.global_var list * (Id.l * float) list * fundef list * t

type value = VInt of int | VFloat of float
[@@deriving show]

let fletd(x, e1, e2) = Let((x, Type.Float), e1, e2)
let seq(e1, e2) = Let((Id.gentmp Type.Unit, Type.Unit), e1, e2)

(* register *)
type save_rule = Caller | Callee
[@@deriving show]
type reg_role = Saved | Temp | Arg | Return | Cl | Sw
[@@deriving show]

type reg_info = {
  name: Id.t;
  rule: save_rule;
  roles: reg_role list;
}

(* レジスタ割り当て時の優先順(temp->arg->saved) *)
let all_reg_list =
  List.init 7 (fun i ->
    {
      name = Printf.sprintf "%%t%d" i;
      rule = Caller;
      roles =
        match i with
        | 0 -> [Temp; Arg; Return]
        | 5 -> [Temp; Arg; Sw]
        | 6 -> [Temp; Cl]
        | _ -> [Temp; Arg]
    }
  ) @
  List.init 3 (fun i ->
    {
      name = Printf.sprintf "%%s%d" i;
      rule = Callee;
      roles = [Saved]
    }
  )

let all_freg_list =
  List.init 8 (fun i ->
    {
      name = Printf.sprintf "%%f%d" i;
      rule = Caller;
      roles =
        match i with
        | 0 -> [Temp; Arg; Return]
        | 7 -> [Temp; Arg; Sw]
        | _ -> [Temp; Arg]
    }
  ) @
  List.init 8 (fun i ->
    {
      name = Printf.sprintf "%%f%d" (i + 8);
      rule = Callee;
      roles = [Saved]
    }
  )

let get_name list f =
  list |> List.filter f |> List.map (fun r -> r.name)

let has_roles role reg_info =
  List.mem role reg_info.roles

let saved_regs = Array.of_list (get_name all_reg_list (has_roles Saved))
let temp_regs = Array.of_list (get_name all_reg_list (has_roles Temp))
let arg_regs = Array.of_list (get_name all_reg_list (has_roles Arg))
let all_caller_save_regs = get_name all_reg_list (fun r -> r.rule = Caller)
let all_callee_save_regs = get_name all_reg_list (fun r -> r.rule = Callee)
let allregs = get_name all_reg_list (fun _ -> true)
let regs = Array.of_list allregs
let saved_fregs = Array.of_list (get_name all_freg_list (has_roles Saved))
let temp_fregs = Array.of_list (get_name all_freg_list (has_roles Temp))
let arg_fregs = Array.of_list (get_name all_freg_list (has_roles Arg))
let all_caller_save_fregs = get_name all_freg_list (fun r -> r.rule = Caller)
let all_callee_save_fregs = get_name all_freg_list (fun r -> r.rule = Callee)
let allfregs = get_name all_freg_list (fun _ -> true)
let fregs = Array.of_list allfregs

(* special registers *)
let reg_zero = "%zero" (* zero register *)
let reg_ra = "%ra" (* return address *)
let reg_sp = "%sp" (* stack pointer *)
let reg_hp = "%hp" (* heap pointer (caml2html: sparcasm_reghp) *)
let reg_tmp = "%tmp" (* [XX] ad hoc *)
let special_regs = [reg_zero; reg_ra; reg_sp; reg_hp; reg_tmp]
let reg_cl = get_name all_reg_list (has_roles Cl) |> List.hd (* closure address *)
let reg_sw = get_name all_reg_list (has_roles Sw) |> List.hd (* temporary for swap *)
let reg_fsw = get_name all_freg_list (has_roles Sw) |> List.hd (* temporary for swap *)
let reg_return = get_name all_reg_list (has_roles Return) |> List.hd (* return value *)
let reg_freturn = get_name all_freg_list (has_roles Return) |> List.hd (* floating return value *)
let is_reg x = (x.[0] = '%')

type reg_class =
  | RegUnit
  | RegInt
  | RegFloat
[@@deriving show]

let reg_class_of_ty = function
  | Type.Unit -> RegUnit
  | Type.Float -> RegFloat
  | _ -> RegInt

(* super-tenuki *)
let rec remove_and_uniq xs = function
  | [] -> []
  | x :: ys when S.mem x xs -> remove_and_uniq xs ys
  | x :: ys -> x :: remove_and_uniq (S.add x xs) ys

(* free variables in the order of use (for spilling) (caml2html: sparcasm_fv) *)
let fv_id_or_imm = function V(x) -> [x] | _ -> []

let rec fv_exp = function
  | Nop | Li(_) | FLi(_) | Read | FRead | SetL(_) | Comment(_) | Restore(_) | Jump(_) -> []
  | Mv(x) | Neg(x) | FMv(x) | FNeg(x) | Print(x) | FInv(x) | FHalf(x) | FSqr(x) | FSqrt(x) | FAbs(x) |  FIszero(x) | FIspos(x) | FIsneg(x) | Floor(x) | FToi(x) | ITof(x) | Save(x, _) -> [x]
  | Add(x, y') | Sub(x, y') | Xor(x, y') | Slw(x, y') | Srw(x, y') | Lw(x, y') | FLw(x, y') -> x :: fv_id_or_imm y'
  | Sw(x, y, z') | FSw(x, y, z') -> x :: y :: fv_id_or_imm z'
  | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FLess(x, y) -> [x; y]
  | If(_, x, y, t1, t2) ->  x :: y :: remove_and_uniq S.empty (fv t1 @ fv t2) (* uniq here just for efficiency *)
  | LoopHeader(_, t) -> fv t
  | CallCls(x, ys, zs) -> x :: ys @ zs
  | CallDir(_, ys, zs) -> ys @ zs
and fv_node = function Loc(n, _) -> fv_exp n
and fv = function
  | Ans(node) -> fv_node node
  | Let((x, _), node, t) ->
      fv_node node @ remove_and_uniq (S.singleton x) (fv t)
let fv t = remove_and_uniq S.empty (fv t)

let rec concat e1 xt e2 =
  match e1 with
  | Ans(exp) -> Let(xt, exp, e2)
  | Let(yt, exp, e1') -> Let(yt, exp, concat e1' xt e2)

let align i = (if i mod 8 = 0 then i else i + 4)

let make_dummy_node exp =
  Loc(exp, Pos.make_dummy_pos ())

let rec subst_t subst_map t =
  match t with
  | Ans (node) -> Ans (subst_node subst_map node)
  | Let (xt, node, t) ->
    Let (xt, subst_node subst_map node, subst_t subst_map t)
and subst_node subst_map node =
  let subst target subst_map =
    match M.find_opt target subst_map with
    | Some v -> v
    | None -> target
  in
  let subst_vc_normalized target subst_map =
    match target with
    | V(x) ->
      let x' = subst x subst_map in
      if x' = reg_zero then C(0) else V(x')
    | C(i) -> C(i)
  in
  let Loc(exp, pos) = node in
  let make_node exp = Loc(exp, pos) in
  match exp with
  | Nop | Li (_) | FLi(_) | Read | FRead | SetL(_) | Comment(_) | Jump(_) -> node
  | Mv (x) -> make_node (Mv (subst x subst_map))
  | Neg (x) -> make_node (Neg (subst x subst_map))
  | Add (x, y') ->
    make_node (Add (subst x subst_map, subst_vc_normalized y' subst_map))
  | Sub (x, y') ->
    make_node (Sub (subst x subst_map, subst_vc_normalized y' subst_map))
  | Xor (x, y') ->
    make_node (Xor (subst x subst_map, subst_vc_normalized y' subst_map))
  | Slw (x, y') ->
    make_node (Slw (subst x subst_map, subst_vc_normalized y' subst_map))
  | Srw (x, y') ->
    make_node (Srw (subst x subst_map, subst_vc_normalized y' subst_map))
  | Lw (x, y') ->
    make_node (Lw (subst x subst_map, subst_vc_normalized y' subst_map))
  | Sw (x, y, z') ->
    make_node (Sw (subst x subst_map, subst y subst_map, subst_vc_normalized z' subst_map))
  | FMv (x) -> make_node (FMv (subst x subst_map))
  | FNeg (x) -> make_node (FNeg (subst x subst_map))
  | FAdd (x, y) ->
    make_node (FAdd (subst x subst_map, subst y subst_map))
  | FSub (x, y) ->
    make_node (FSub (subst x subst_map, subst y subst_map))
  | FMul (x, y) ->
    make_node (FMul (subst x subst_map, subst y subst_map))
  | FInv (x) -> make_node (FInv (subst x subst_map))
  | FLw (x, y') ->
    make_node (FLw (subst x subst_map, subst_vc_normalized y' subst_map))
  | FSw (x, y, z') ->
    make_node (FSw (subst x subst_map, subst y subst_map, subst_vc_normalized z' subst_map))
  | If (cond, x, y, t1, t2) ->
    make_node (If (cond, subst x subst_map, subst y subst_map, subst_t subst_map t1, subst_t subst_map t2))
  | CallCls (x, ys, zs) ->
    make_node (CallCls (subst x subst_map, List.map (fun y -> subst y subst_map) ys, List.map (fun z -> subst z subst_map) zs))
  | CallDir (l, ys, zs) ->
    make_node (CallDir (l, List.map (fun y -> subst y subst_map) ys, List.map (fun z -> subst z subst_map) zs))
  | Save (x, y) ->
    (* yをスタック変数のままに *)
    make_node (Save (subst x subst_map, y))
  | Restore (x) ->
    (* xをスタック変数のままに *)
    make_node (Restore (x))
  | Print (x) ->
    make_node (Print (subst x subst_map))
  | FHalf (x) ->
    make_node (FHalf (subst x subst_map))
  | FSqr (x) ->
    make_node (FSqr (subst x subst_map))
  | FSqrt (x) ->
    make_node (FSqrt (subst x subst_map))
  | FAbs (x) ->
    make_node (FAbs (subst x subst_map))
  | FLess (x, y) ->
    make_node (FLess (subst x subst_map, subst y subst_map))
  | FIszero (x) ->
    make_node (FIszero (subst x subst_map))
  | FIspos (x) ->
    make_node (FIspos (subst x subst_map))
  | FIsneg (x) ->
    make_node (FIsneg (subst x subst_map))
  | Floor (x) ->
    make_node (Floor (subst x subst_map))
  | FToi (x) ->
    make_node (FToi (subst x subst_map))
  | ITof (x) ->
    make_node (ITof (subst x subst_map))
  | LoopHeader (l, t) ->
    make_node (LoopHeader (l, subst_t subst_map t))

(* asm出力用の関数 *)
let rec print_t indent t outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match t with
  | Ans(exp) ->
    Printf.fprintf outchan "%sAns\n" pad;
    print_node (indent + default_indent) exp outchan
  | Let((x, ty), exp, t) ->
    Printf.fprintf outchan "%sLet (%s, %s) =\n" pad x (Type.display_type ty);
    print_node (indent + default_indent) exp outchan;
    Printf.fprintf outchan "%sin\n" pad;
    print_t (indent + default_indent) t outchan
and print_node indent (Loc(exp, _)) outchan =
  print_exp indent exp outchan
and print_exp indent exp outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match exp with
  | Nop -> Printf.fprintf outchan "%sNop\n" pad
  | Li(i) -> Printf.fprintf outchan "%sLi %d\n" pad i
  | FLi(Id.L(l)) -> Printf.fprintf outchan "%sFLi %s\n" pad l
  | SetL(Id.L(l)) -> Printf.fprintf outchan "%sSetL %s\n" pad l
  | Mv(x) -> Printf.fprintf outchan "%sMv %s\n" pad x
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
  | Lw(x, V(y)) -> Printf.fprintf outchan "%sLw %s, %s\n" pad x y
  | Lw(x, C(i)) -> Printf.fprintf outchan "%sLw %s, %d\n" pad x i
  | Sw(x, y, V(z)) -> Printf.fprintf outchan "%sSw %s, %s, %s\n" pad x y z
  | Sw(x, y, C(i)) -> Printf.fprintf outchan "%sSw %s, %s, %d\n" pad x y i
  | FMv(x) -> Printf.fprintf outchan "%sFMv %s\n" pad x
  | FNeg(x) -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd(x, y) -> Printf.fprintf outchan "%sFAdd %s, %s\n" pad x y
  | FSub(x, y) -> Printf.fprintf outchan "%sFSub %s, %s\n" pad x y
  | FMul(x, y) -> Printf.fprintf outchan "%sFMul %s, %s\n" pad x y
  | FInv(x) -> Printf.fprintf outchan "%sFInv %s\n" pad x
  | FLw(x, V(y)) -> Printf.fprintf outchan "%sFLw %s, %s\n" pad x y
  | FLw(x, C(i)) -> Printf.fprintf outchan "%sFLw %s, %d\n" pad x i
  | FSw(x, y, V(z)) -> Printf.fprintf outchan "%sFSw %s, %s, %s\n" pad x y z
  | FSw(x, y, C(i)) -> Printf.fprintf outchan "%sFSw %s, %s, %d\n" pad x y i
  | Comment(s) -> Printf.fprintf outchan "%s# %s\n" pad s
  | If(cond, x, y, t1, t2) ->
      let cond_string =
        match cond with
        | Eq -> "Eq"
        | LE -> "LE"
        | GE -> "GE"
      in
      Printf.fprintf outchan "%sIf%s (%s, %s) then\n" pad cond_string x y;
      print_t (indent + default_indent) t1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_t (indent + default_indent) t2 outchan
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
  | LoopHeader(Id.L(l), t) ->
      Printf.fprintf outchan "%sLoopHeader %s:\n" pad l;
      print_t (indent + default_indent) t outchan
  | Jump(Id.L(l)) -> Printf.fprintf outchan "%sJump %s\n" pad l

let print_fundef indent { name = Id.L(l); args = xs; fargs = ys; body = e; ret = t } outchan =
  let pad = String.make indent ' ' in
  Printf.fprintf outchan "%sFunction %s:\n" pad l;
  Printf.fprintf outchan "%s  Args: [%s]\n" pad (String.concat ", " xs);
  Printf.fprintf outchan "%s  FArgs: [%s]\n" pad (String.concat ", " ys);
  Printf.fprintf outchan "%s  Ret: %s\n" pad (Type.display_type t);
  Printf.fprintf outchan "%s  Body:\n" pad;
  print_t (indent + 4) e outchan

let print_prog indent (Prog(globs, data, fundefs, t)) outchan =
  List.iter (fun g -> Utility.print_global outchan g) globs;
  List.iter (fun (Id.L(l), d) -> Printf.fprintf outchan "%sData %s: %f\n" (String.make indent ' ') l d) data;
  List.iter (fun fd -> print_fundef indent fd outchan) fundefs;
  Printf.fprintf outchan "%sMain:\n" (String.make indent ' ');
  print_t (indent + 2) t outchan