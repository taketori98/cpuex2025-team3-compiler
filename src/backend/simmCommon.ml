(* 即値最適化の共通ロジック *)
open Asm

type env = int M.t

(* 10bit *)
let simm_min = -512
let simm_max = 512
let in_simm_range i = simm_min <= i && i < simm_max

(* 変数を即値へ *)
let convert_id_or_imm env y =
  if y = reg_zero then C(0)
  else if M.mem y env then C(M.find y env)
  else V(y)

(* 可換演算子の場合 *)
let convert_commutative_op env op_constructor x y =
  match convert_id_or_imm env y with
  | C(_) as c -> op_constructor x c
  | V(_) ->
    (match convert_id_or_imm env x with
    | C(_) as c -> op_constructor y c
    | V(_) -> op_constructor x (V y))

(* expの即値最適化 *)
let simm_exp_base env = function
  | Add(x, V(y)) -> convert_commutative_op env (fun a b -> Add(a, b)) x y
  | Sub(x, V(y)) -> Sub(x, convert_id_or_imm env y)
  | Xor(x, V(y)) -> convert_commutative_op env (fun a b -> Xor(a, b)) x y
  | Slw(x, V(y)) -> Slw(x, convert_id_or_imm env y)
  | Srw(x, V(y)) -> Srw(x, convert_id_or_imm env y)
  | Lw(x, V(y)) -> Lw(x, convert_id_or_imm env y)
  | Sw(x, y, V(z)) -> Sw(x, y, convert_id_or_imm env z)
  | FLw(x, V(y)) -> FLw(x, convert_id_or_imm env y)
  | FSw(x, y, V(z)) -> FSw(x, y, convert_id_or_imm env z)
  | e -> e

(* 簡単な定数畳み込み評価 *)
let eval_slw env y i =
  if y = reg_zero then 0 lsl i
  else if M.mem y env then (M.find y env) lsl i
  else raise Not_found

let can_fold_slw env y =
  y = reg_zero || M.mem y env

(* 環境に関する関数たち *)

(* lw/sw系の変換要、target/add_exp/final_exp_builderを返す *)
let make_target_add_and_result = function
  | Lw(x, V(y)) -> Some (Id.genid "simm_lw", Add(x, V(y)), (fun target -> Lw(target, C(0))))
  | Sw(x, y, V(z)) -> Some (Id.genid "simm_sw", Add(y, V(z)), (fun target -> Sw(x, target, C(0))))
  | FLw(x, V(y)) -> Some (Id.genid "simm_flw", Add(x, V(y)), (fun target -> FLw(target, C(0))))
  | FSw(x, y, V(z)) -> Some (Id.genid "simm_fsw", Add(y, V(z)), (fun target -> FSw(x, target, C(0))))
  | _ -> None

type exp_rewriter = (env -> t -> t) -> env -> exp -> exp

let rec simm_t_with rewrite_exp env = function
  | Ans(node) -> Ans(simm_node_with rewrite_exp env node)
  | Let((x, _), Loc(Li(0), _), t) ->
    let t' = subst_t (M.add x reg_zero M.empty) t in
    simm_t_with rewrite_exp env t'
  | Let((x, ty), Loc(Li(i), pos), t) when in_simm_range i ->
    let t' = simm_t_with rewrite_exp (M.add x i env) t in
    if List.mem x (fv t') then Let((x, ty), Loc(Li(i), pos), t') else t'
  | Let(xt, Loc(Slw(y, C(i)), pos), t) when can_fold_slw env y ->
    let value = eval_slw env y i in
    simm_t_with rewrite_exp env (Let(xt, Loc(Li(value), pos), t))
  | Let(xt, node, t) ->
    Let(xt, simm_node_with rewrite_exp env node, simm_t_with rewrite_exp env t)

and simm_node_with rewrite_exp env (Loc(exp, pos)) =
  Loc(rewrite_exp (simm_t_with rewrite_exp) env exp, pos)

let rewrite_if rec_simm_t env = function
  | If(cond, x, y, t1, t2) -> If(cond, x, y, rec_simm_t env t1, rec_simm_t env t2)
  | e -> simm_exp_base env e

let rewrite_if_and_loopheader rec_simm_t env = function
  | If(cond, x, y, t1, t2) -> If(cond, x, y, rec_simm_t env t1, rec_simm_t env t2)
  | LoopHeader(label, body) -> LoopHeader(label, rec_simm_t env body)
  | e -> simm_exp_base env e

let simm_t_if env t = simm_t_with rewrite_if env t
let simm_node_if env node = simm_node_with rewrite_if env node

let simm_t_if_and_loopheader env t = simm_t_with rewrite_if_and_loopheader env t
let simm_node_if_and_loopheader env node = simm_node_with rewrite_if_and_loopheader env node