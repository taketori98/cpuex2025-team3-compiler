open Asm
open SimmCommon

let rec simm_t env = function (* 命令列の10bit即値最適化 (caml2html: simm10_g) *)
  | Ans(node) -> Ans(simm_node env node)
  | Let((x, _), Loc(Li(0), _), t) ->
    (* 0をロードする場合はxをreg_zeroで置換してLetを削除 *)
    (* Format.eprintf "replaced %s with %%zero@." x; *)
    let t' = subst_t (M.singleton x reg_zero) t in
    simm_t env t'
  | Let((x, ty), Loc(Li(i), pos), t) when in_simm_range i ->
    (* Format.eprintf "found simm10 %s = %d@." x i; *)
    let t' = simm_t (M.add x i env) t in
    (* 使われていなければ削除 *)
    if List.mem x (fv t') then Let((x, ty), Loc(Li(i), pos), t') else
    ((* Format.eprintf "erased redundant Set to %s@." x; *)
     t')
  | Let(xt, Loc(Slw(y, C(i)), pos), t) when can_fold_slw env y -> (* for array access *)
    (* Format.eprintf "erased redundant Slw on %s@." x; *)
    let value = eval_slw env y i in
    simm_t env (Let(xt, Loc(Li(value), pos), t))
  | Let(xt, node, t) -> Let(xt, simm_node env node, simm_t env t)
and simm_node env = function
  | Loc(e, pos) ->
    let e' = simm_exp env e in Loc(e', pos)
and simm_exp env e = (* 各命令の10bit即値最適化 (caml2html: simm13_gprime) *)
  match e with
  | If(cond, x, y, t1, t2) -> If(cond, x, y, simm_t env t1, simm_t env t2)
  | _ -> simm_exp_base env e

(* 即値最適化の結果Lw,Swの即値最適化が出来なかった場合はaddを挟む *)
let rec convert_lw_and_sw_t t =
  let converter node =
    match node with
    | Loc(exp, pos) ->
      let make_node e = Loc(e, pos) in
      match exp with
      | Lw(x, V(y)) when needs_lw_conversion exp ->
          let target = Id.genid "simm_lw" in
          Let((target, Type.Int), make_node (Add(x, V(y))),
          Ans(make_node (Lw(target, C(0)))))
      | Sw(x, y, V(z)) when needs_sw_conversion exp ->
          let target = Id.genid "simm_sw" in
          Let((target, Type.Int), make_node (Add(y, V(z))),
          Ans(make_node (Sw(x, target, C(0)))))
      | FLw(x, V(y)) when needs_flw_conversion exp ->
          let target = Id.genid "simm_lw" in
          Let((target, Type.Int), make_node (Add(x, V(y))),
          Ans(make_node (FLw(target, C(0)))))
      | FSw(x, y, V(z)) when needs_fsw_conversion exp ->
          let target = Id.genid "simm_sw" in
          Let((target, Type.Int), make_node (Add(y, V(z))),
          Ans(make_node (FSw(x, target, C(0)))))
      | _ -> Ans(convert_lw_and_sw_node node)
  in
  match t with
  | Ans(node) -> converter node
  | Let(xt, node, t') ->
    let t'' = converter node in
    match t'' with
    | Ans(node') -> Let(xt, node', convert_lw_and_sw_t t')
    | Let(yt, node1, Ans(node2)) -> Let(yt, node1, Let(xt, node2, convert_lw_and_sw_t t'))
    | _ -> failwith "unexpected pattern after converting lw/sw"
and convert_lw_and_sw_node node =
  match node with
  | Loc(exp, pos) ->
      let exp' = convert_lw_and_sw_exp exp in Loc(exp', pos)
and convert_lw_and_sw_exp = function
  | If(cond, x, y, t1, t2) -> If(cond, x, y, convert_lw_and_sw_t t1, convert_lw_and_sw_t t2)
  | e -> e

let h { name = l; args = xs; fargs = ys; body = t; ret = ty } = (* トップレベル関数の10bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = convert_lw_and_sw_t (simm_t M.empty t); ret = ty }

let f (Prog(data, fundefs, t)) = (* プログラム全体の10bit即値最適化 *)
  Prog(data, List.map h fundefs, convert_lw_and_sw_t (simm_t M.empty t))
