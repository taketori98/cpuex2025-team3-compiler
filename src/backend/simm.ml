open Asm

let rec simm_t env = function (* 命令列の10bit即値最適化 (caml2html: simm13_g) *)
  | Ans(node) -> Ans(simm_node env node)
  | Let((x, t), Loc(Li(i), pos), e) when -512 <= i && i < 512 ->
      (* TODO: Li(0)を見たらxは以後zeroレジスタに置き換える? *)
      (* Format.eprintf "found simm10 %s = %d@." x i; *)
      let e' = simm_t (M.add x i env) e in
      if List.mem x (fv e') then Let((x, t), Loc(Li(i), pos), e') else
      ((* Format.eprintf "erased redundant Set to %s@." x; *)
       e')
  | Let(xt, Loc(Slw(y, C(i)), pos), e) when M.mem y env -> (* for array access *)
      (* Format.eprintf "erased redundant Slw on %s@." x; *)
      simm_t env (Let(xt, Loc(Li((M.find y env) lsl i), pos), e))
  | Let(xt, node, e) -> Let(xt, simm_node env node, simm_t env e)
and simm_node env = function
  | Loc(e, pos) ->
      let e' = simm_exp env e in Loc(e', pos)
and simm_exp env = function (* 各命令の10bit即値最適化 (caml2html: simm13_gprime) *)
  | Add(x, V(y)) when M.mem y env -> Add(x, C(M.find y env))
  | Add(x, V(y)) when M.mem x env -> Add(y, C(M.find x env))
  | Sub(x, V(y)) when M.mem y env -> Sub(x, C(M.find y env))
  | Xor(x, V(y)) when M.mem y env -> Xor(x, C(M.find y env))
  | Xor(x, V(y)) when M.mem x env -> Xor(y, C(M.find x env))
  | Slw(x, V(y)) when M.mem y env -> Slw(x, C(M.find y env))
  | Lw(x, V(y)) when M.mem y env -> Lw(x, C(M.find y env))
  | Sw(x, y, V(z)) when M.mem z env -> Sw(x, y, C(M.find z env))
  | FLw(x, V(y)) when M.mem y env -> FLw(x, C(M.find y env))
  | FSw(x, y, V(z)) when M.mem z env -> FSw(x, y, C(M.find z env))
  | If(cond, x, y', t1, t2) -> If(cond, x, y', simm_t env t1, simm_t env t2)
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
  | If(cond, x, y', t1, t2) -> If(cond, x, y', convert_lw_and_sw_t t1, convert_lw_and_sw_t t2)
  | e -> e

let h { name = l; args = xs; fargs = ys; body = t; ret = ty } = (* トップレベル関数の10bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = convert_lw_and_sw_t (simm_t M.empty t); ret = ty }

let f (Prog(data, fundefs, t)) = (* プログラム全体の10bit即値最適化 *)
  Prog(data, List.map h fundefs, convert_lw_and_sw_t (simm_t M.empty t))
