(* flatten let-bindings (just for prettier printing) *)

open KNormal

let rec wrapper = function
  | Loc(e, pos) ->
      let e' = assoc_reduce e in
      Loc(e', pos)
and assoc_reduce = function (* ネストしたletの簡約 (caml2html: assoc_f) *)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, wrapper n1, wrapper n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, wrapper n1, wrapper n2)
  | Let(xt, n1, n2) -> (* letの場合 (caml2html: assoc_let) *)
      let Loc(_, pos) = n1 in
      let rec insert_wrapper = function
        | Loc(expr, pos) -> Loc(insert expr, pos)
      and insert = function
        | Let(yt, n3, n4) -> Let(yt, n3, insert_wrapper n4)
        | LetRec(fundefs, n) -> LetRec(fundefs, insert_wrapper n)
        | LetTuple(yts, z, n) -> LetTuple(yts, z, insert_wrapper n)
        | e -> Let(xt, Loc(e, pos), wrapper n2)
      in
      get_kexpr (insert_wrapper (wrapper n1))
  | LetRec({ name = xt; args = yts; body = n1 }, n2) ->
      LetRec({ name = xt; args = yts; body = wrapper n1 }, wrapper n2)
  | LetTuple(xts, y, n) -> LetTuple(xts, y, wrapper n)
  | Loop(xts, ys, n) -> Loop(xts, ys, wrapper n)
  | e -> e

let f prog = { globals = prog.globals; main = wrapper prog.main }
