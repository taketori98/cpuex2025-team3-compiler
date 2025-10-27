open Asm

let rec simm_t env = function (* 命令列の16bit即値最適化 (caml2html: simm13_g) *)
  | Ans(node) -> Ans(simm_node env node)
  | Let((x, t), Loc(Li(i), pos_start, pos_end), e) when -32768 <= i && i < 32768 ->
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
and simm_exp env = function (* 各命令の16bit即値最適化 (caml2html: simm13_gprime) *)
  | Add(x, V(y)) when M.mem y env -> Add(x, C(M.find y env))
  | Add(x, V(y)) when M.mem x env -> Add(y, C(M.find x env))
  | Sub(x, V(y)) when M.mem y env -> Sub(x, C(M.find y env))
  | Slw(x, V(y)) when M.mem y env -> Slw(x, C(M.find y env))
  | Lwz(x, V(y)) when M.mem y env -> Lwz(x, C(M.find y env))
  | Stw(x, y, V(z)) when M.mem z env -> Stw(x, y, C(M.find z env))
  | Lfd(x, V(y)) when M.mem y env -> Lfd(x, C(M.find y env))
  | Stfd(x, y, V(z)) when M.mem z env -> Stfd(x, y, C(M.find z env))
  | IfEq(x, V(y), e1, e2) when M.mem y env -> IfEq(x, C(M.find y env), simm_t env e1, simm_t env e2)
  | IfLE(x, V(y), e1, e2) when M.mem y env -> IfLE(x, C(M.find y env), simm_t env e1, simm_t env e2)
  | IfGE(x, V(y), e1, e2) when M.mem y env -> IfGE(x, C(M.find y env), simm_t env e1, simm_t env e2)
  | IfEq(x, V(y), e1, e2) when M.mem x env -> IfEq(y, C(M.find x env), simm_t env e1, simm_t env e2)
  | IfLE(x, V(y), e1, e2) when M.mem x env -> IfGE(y, C(M.find x env), simm_t env e1, simm_t env e2)
  | IfGE(x, V(y), e1, e2) when M.mem x env -> IfLE(y, C(M.find x env), simm_t env e1, simm_t env e2)
  | IfEq(x, y', e1, e2) -> IfEq(x, y', simm_t env e1, simm_t env e2)
  | IfLE(x, y', e1, e2) -> IfLE(x, y', simm_t env e1, simm_t env e2)
  | IfGE(x, y', e1, e2) -> IfGE(x, y', simm_t env e1, simm_t env e2)
  | IfFEq(x, y, e1, e2) -> IfFEq(x, y, simm_t env e1, simm_t env e2)
  | IfFLE(x, y, e1, e2) -> IfFLE(x, y, simm_t env e1, simm_t env e2)
  | e -> e

let h { name = l; args = xs; fargs = ys; body = e; ret = t } = (* トップレベル関数の16bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = simm_t M.empty e; ret = t }

let f (Prog(data, fundefs, e)) = (* プログラム全体の16bit即値最適化 *)
  Prog(data, List.map h fundefs, simm_t M.empty e)
