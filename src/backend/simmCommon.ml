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

let simm_exp = simm_exp_base

let simm_node env (Loc(exp, pos)) =
  Loc(simm_exp env exp, pos)

(* Slwの定数畳み込み評価 *)
let eval_slw env y i =
  if y = reg_zero then 0 lsl i
  else if M.mem y env then (M.find y env) lsl i
  else raise Not_found

(* 定数畳み込みができるか *)
let can_fold_slw env y =
  y = reg_zero || M.mem y env

(* 環境に関する関数たち *)
let add_if_in_range env x i =
  if in_simm_range i then M.add x i env
  else env

let remove_var env x = M.remove x env

(* Lw/Sw変換の判定関数 *)

let needs_lw_conversion = function
  | Lw(_, V(_)) -> true
  | _ -> false

let needs_sw_conversion = function
  | Sw(_, _, V(_)) -> true
  | _ -> false

let needs_flw_conversion = function
  | FLw(_, V(_)) -> true
  | _ -> false

let needs_fsw_conversion = function
  | FSw(_, _, V(_)) -> true
  | _ -> false

let needs_conversion exp =
  needs_lw_conversion exp || needs_sw_conversion exp ||
  needs_flw_conversion exp || needs_fsw_conversion exp

(* デバッグ用の環境表示 *)
let show_env env =
  M.bindings env
  |> List.map (fun (var, value) -> Printf.sprintf "%s=%d" var value)
  |> String.concat ", "
  |> Printf.sprintf "{%s}"
