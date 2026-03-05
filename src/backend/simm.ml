open Asm

let rec simm_t env = function (* 命令列の10bit即値最適化 (caml2html: simm10_g) *)
  | Ans(node) -> Ans(simm_node env node)
  | Let((x, _), Loc(Li(0), _), t) ->
    (* 0をロードする場合はxをreg_zeroで置換してLetを削除 *)
    (* Format.eprintf "replaced %s with %%zero@." x; *)
    let t' = subst_t (M.singleton x reg_zero) t in
    simm_t env t'
  | Let((x, ty), Loc(Li(i), pos), t) when -512 <= i && i < 512 ->
    (* Format.eprintf "found simm10 %s = %d@." x i; *)
    let t' = simm_t (M.add x i env) t in
    (* 使われていなければ削除 *)
    if List.mem x (fv t') then Let((x, ty), Loc(Li(i), pos), t') else
    ((* Format.eprintf "erased redundant Set to %s@." x; *)
     t')
  | Let(xt, Loc(Slw(y, C(i)), pos), t) when (M.mem y env || y = reg_zero) -> (* for array access *)
    (* Format.eprintf "erased redundant Slw on %s@." x; *)
    let i' = if y = reg_zero then 0 else M.find y env in
    simm_t env (Let(xt, Loc(Li(i' lsl i), pos), t))
  | Let(xt, node, t) -> Let(xt, simm_node env node, simm_t env t)
and simm_node env = function
  | Loc(e, pos) ->
    let e' = simm_exp env e in Loc(e', pos)
and simm_exp env e = (* 各命令の10bit即値最適化 (caml2html: simm13_gprime) *)
  let convert_id_or_imm y =
    if y = reg_zero then C(0)
    else if M.mem y env then C(M.find y env)
    else V(y)
  in
  let convert_commutative_op op_constructor x y =
    match convert_id_or_imm y with
    | C(_) as c -> op_constructor x c
    | V(_) ->
      (* yが即値にならなかった場合、xを試す *)
      (match convert_id_or_imm x with
      | C(_) as c -> op_constructor y c
      | V(_) -> op_constructor x (V y))
  in
  match e with
  | Add(x, V(y)) -> convert_commutative_op (fun a b -> Add(a, b)) x y
  | Sub(x, V(y)) -> Sub(x, convert_id_or_imm y)
  | Xor(x, V(y)) -> convert_commutative_op (fun a b -> Xor(a, b)) x y
  | Slw(x, V(y)) -> Slw(x, convert_id_or_imm y)
  | Lw(x, V(y)) -> Lw(x, convert_id_or_imm y)
  | Sw(x, y, V(z)) -> Sw(x, y, convert_id_or_imm z)
  | FLw(x, V(y)) -> FLw(x, convert_id_or_imm y)
  | FSw(x, y, V(z)) -> FSw(x, y, convert_id_or_imm z)
  | If(cond, x, y, t1, t2) -> If(cond, x, y, simm_t env t1, simm_t env t2)
  | e -> e

(* 即値最適化の結果Lw,Swの即値最適化が出来なかった場合はaddを挟む *)
let rec convert_lw_and_sw_t t =
  let converter node =
    match node with
    | Loc(exp, pos) ->
      let make_node e = Loc(e, pos) in
      match exp with
      | Lw(x, V(y)) ->
          let target = Id.genid "simm_lw" in
          Let((target, Type.Int), make_node (Add(x, V(y))),
          Ans(make_node (Lw(target, C(0)))))
      | Sw(x, y, V(z)) ->
          let target = Id.genid "simm_sw" in
          Let((target, Type.Int), make_node (Add(y, V(z))),
          Ans(make_node (Sw(x, target, C(0)))))
      | FLw(x, V(y)) ->
          let target = Id.genid "simm_lw" in
          Let((target, Type.Int), make_node (Add(x, V(y))),
          Ans(make_node (FLw(target, C(0)))))
      | FSw(x, y, V(z)) ->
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
