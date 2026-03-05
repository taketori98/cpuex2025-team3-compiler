open KNormal

(* インライン展開する関数の最大サイズ (caml2html: inline_threshold) *)
let threshold = ref 0 (* Mainで-inlineオプションによりセットされる *)

let rec size = function
  | IfEq(_, _, e1, e2) | IfLE(_, _, e1, e2)
  | Let(_, e1, e2) | LetRec({ name = _; args = _; body = e1; _ }, e2) -> 1 + size (get_expr e1) + size (get_expr e2)
  | LetTuple(_, _, e) -> 1 + size (get_expr e)
  | _ -> 1

let rec inline_wrapper env = function
  | Loc(e, pos_start, pos_end) ->
      let e' = inline_expander env e in
      Loc(e', pos_start, pos_end)
and inline_expander env = function (* インライン展開ルーチン本体 (caml2html: inline_g) *)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, inline_wrapper env e1, inline_wrapper env e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, inline_wrapper env e1, inline_wrapper env e2)
  | Let(xt, e1, e2) -> Let(xt, inline_wrapper env e1, inline_wrapper env e2)
  | LetRec({ name = (x, t); args = yts; body = e1 }, e2) -> (* 関数定義の場合 (caml2html: inline_letrec) *)
      let env = if size (get_expr e1) > !threshold then env else M.add x (yts, e1) env in
      LetRec({ name = (x, t); args = yts; body = inline_wrapper env e1}, inline_wrapper env e2)
  | App(x, ys) when M.mem x env -> (* 関数適用の場合 (caml2html: inline_app) *)
      let (zs, e) = M.find x env in
      Format.eprintf "inlining %s@." x;
      let env' =
        List.fold_left2
          (fun env' (z, _) y -> M.add z y env')
          M.empty
          zs
          ys in
      get_expr (Alpha.alpha_wrapper env' e)
  | LetTuple(xts, y, e) -> LetTuple(xts, y, inline_wrapper env e)
  | e -> e

let f e = inline_wrapper M.empty e
