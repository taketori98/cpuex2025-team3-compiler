(* flatten let-bindings (just for prettier printing) *)

open KNormal

let rec wrapper = function
  | Loc(e, pos_start, pos_end) ->
      let e' = f e in
      Loc(e', pos_start, pos_end)
and f = function (* ネストしたletの簡約 (caml2html: assoc_f) *)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, wrapper e1, wrapper e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, wrapper e1, wrapper e2)
  | Let(xt, e1, e2) -> (* letの場合 (caml2html: assoc_let) *)
      let Loc(_, pos_s, pos_e) = e1 in
      let rec insert_wrapper = function
        | Loc(expr, pos_s, pos_e) -> Loc(insert expr, pos_s, pos_e)
      and insert = function
        | Let(yt, e3, e4) -> Let(yt, e3, insert_wrapper e4)
        | LetRec(fundefs, e) -> LetRec(fundefs, insert_wrapper e)
        | LetTuple(yts, z, e) -> LetTuple(yts, z, insert_wrapper e)
        | e -> Let(xt, Loc(e, pos_s, pos_e), wrapper e2)
      in
      get_expr (insert_wrapper (wrapper e1))
  | LetRec({ name = xt; args = yts; body = e1 }, e2) ->
      LetRec({ name = xt; args = yts; body = wrapper e1 }, wrapper e2)
  | LetTuple(xts, y, e) -> LetTuple(xts, y, wrapper e)
  | e -> e
