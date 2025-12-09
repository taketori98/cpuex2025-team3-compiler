open Asm

let rec simm_t env = function (* 命令列の10bit即値最適化 (caml2html: simm13_g) *)
  | Ans(node) -> Ans(simm_node env node)
  | Let((x, t), Loc(Li(i), pos_start, pos_end), e) when -512 <= i && i < 512 ->
      (* Format.eprintf "found simm16 %s = %d@." x i; *)
      let e' = simm_t (M.add x i env) e in
      if List.mem x (fv e') then Let((x, t), Loc(Li(i), pos_start, pos_end), e') else
      ((* Format.eprintf "erased redundant Set to %s@." x; *)
       e')
  | Let(xt, Loc(Slw(y, C(i)), pos_start, pos_end), e) when M.mem y env -> (* for array access *)
      (* Format.eprintf "erased redundant Slw on %s@." x; *)
      simm_t env (Let(xt, Loc(Li((M.find y env) lsl i), pos_start, pos_end), e))
  | Let(xt, node, e) -> Let(xt, simm_node env node, simm_t env e)
and simm_node env = function
  | Loc(e, pos_start, pos_end) ->
      let e' = simm_exp env e in
      Loc(e', pos_start, pos_end)
and simm_exp env = function (* 各命令の10bit即値最適化 (caml2html: simm13_gprime) *)
  | Add(x, V(y)) when M.mem y env -> Add(x, C(M.find y env))
  | Add(x, V(y)) when M.mem x env -> Add(y, C(M.find x env))
  | Sub(x, V(y)) when M.mem y env -> Sub(x, C(M.find y env))
  | Xor(x, V(y)) when M.mem y env -> Xor(x, C(M.find y env))
  | Xor(x, V(y)) when M.mem x env -> Xor(y, C(M.find x env))
  | Slw(x, V(y)) when M.mem y env -> Slw(x, C(M.find y env))
  | Lwz(x, V(y)) when M.mem y env -> Lwz(x, C(M.find y env))
  | Stw(x, y, V(z)) when M.mem z env -> Stw(x, y, C(M.find z env))
  | Lfd(x, V(y)) when M.mem y env -> Lfd(x, C(M.find y env))
  | Stfd(x, y, V(z)) when M.mem z env -> Stfd(x, y, C(M.find z env))
  | IfEq(x, y', e1, e2) -> IfEq(x, y', simm_t env e1, simm_t env e2)
  | IfLE(x, y', e1, e2) -> IfLE(x, y', simm_t env e1, simm_t env e2)
  | IfGE(x, y', e1, e2) -> IfGE(x, y', simm_t env e1, simm_t env e2)
  | IfFEq(x, y, e1, e2) -> IfFEq(x, y, simm_t env e1, simm_t env e2)
  | IfFLE(x, y, e1, e2) -> IfFLE(x, y, simm_t env e1, simm_t env e2)
  | e -> e

(* 即値最適化の結果Lw,Swの即値最適化が出来なかった場合はaddを挟む *)
let rec convert_lw_and_sw_t t =
  let converter node =
    match node with
    | Loc(exp, pos_start, pos_end) ->
        let make_loc e = Loc(e, pos_start, pos_end) in
        match exp with
        | Lwz(x, V(y)) ->
            let target = Id.genid "simm_lw" in
            Let((target, Type.Int), make_loc (Add(x, V(y))),
            Ans(make_loc (Lwz(target, C(0)))))
        | Stw(x, y, V(z)) ->
            let target = Id.genid "simm_sw" in
            Let((target, Type.Int), make_loc (Add(y, V(z))),
            Ans(make_loc (Stw(x, target, C(0)))))
        | Lfd(x, V(y)) ->
            let target = Id.genid "simm_lw" in
            Let((target, Type.Int), make_loc (Add(x, V(y))),
            Ans(make_loc (Lfd(target, C(0)))))
        | Stfd(x, y, V(z)) ->
            let target = Id.genid "simm_sw" in
            Let((target, Type.Int), make_loc (Add(y, V(z))),
            Ans(make_loc (Stfd(x, target, C(0)))))
        | _ -> Ans(convert_lw_and_sw_node node)
  in
  match t with
  | Ans(node) -> converter node
  | Let(xt, node, e) ->
    let t' = converter node in
    match t' with
    | Ans(node) -> Let(xt, node, convert_lw_and_sw_t e)
    | Let(yt, node', e') -> Let(xt, node', (Let(yt, node', convert_lw_and_sw_t e)))
and convert_lw_and_sw_node node =
  match node with
  | Loc(exp, pos_start, pos_end) ->
      let exp' = convert_lw_and_sw_exp exp in
      Loc(exp', pos_start, pos_end)
and convert_lw_and_sw_exp = function
  | IfEq(x, y', e1, e2) -> IfEq(x, y', convert_lw_and_sw_t e1, convert_lw_and_sw_t e2)
  | IfLE(x, y', e1, e2) -> IfLE(x, y', convert_lw_and_sw_t e1, convert_lw_and_sw_t e2)
  | IfGE(x, y', e1, e2) -> IfGE(x, y', convert_lw_and_sw_t e1, convert_lw_and_sw_t e2)
  | IfFEq(x, y, e1, e2) -> IfFEq(x, y, convert_lw_and_sw_t e1, convert_lw_and_sw_t e2)
  | IfFLE(x, y, e1, e2) -> IfFLE(x, y, convert_lw_and_sw_t e1, convert_lw_and_sw_t e2)
  | e -> e

let h { name = l; args = xs; fargs = ys; body = e; ret = t } = (* トップレベル関数の10bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = convert_lw_and_sw_t (simm_t M.empty e); ret = t }

let f (Prog(data, fundefs, e)) = (* プログラム全体の10bit即値最適化 *)
  Prog(data, List.map h fundefs, convert_lw_and_sw_t (simm_t M.empty e))
