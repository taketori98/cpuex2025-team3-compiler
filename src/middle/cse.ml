open KNormal

module CseMap = Map.Make
    (struct
      type t = KNormal.expr
      let compare = compare
    end)

let rec normalize_node globs = function
    | Loc(e, pos) ->
        let e' = normalize_expr globs e in
        Loc(e', pos)
and normalize_expr globs = function
  | Add(x, y) when x > y -> Add(y, x)
  | FAdd(x, y) when x > y -> FAdd(y, x)
  | FMul(x, y) when x > y -> FMul(y, x)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, normalize_node globs n1, normalize_node globs n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, normalize_node globs n1, normalize_node globs n2)
  | Let((x, t), n1, n2) ->
      Let((x, t), normalize_node globs n1, normalize_node globs n2)
  | LetRec({ name = xt; args = yts; body = n1 }, n2) ->
      LetRec({ name = xt; args = yts; body = normalize_node globs n1 }, normalize_node globs n2)
  | LetTuple(xts, y, n) ->
      LetTuple(xts, y, normalize_node globs n)
  | Loop(xts, ys, n) ->
      Loop(xts, ys, normalize_node globs n)
    | Var x -> (
            match find_global_const globs x with
            | Some v -> v
            | None -> Var x
        )
    | e -> e

let rec cse_wrapper globs env = function
    | Loc(e, pos) ->
        let e' = cse_reducer globs env e in
        Loc(e', pos)
and cse_reducer globs env = function
  | Let((x, t), n1, n2) -> (* letの場合 (caml2html: cse_let) *)
    let node = cse_wrapper globs env n1 in
    let norm_node = normalize_node globs node in
      if Elim.pure norm_node then
        let Loc(expr, pos) = norm_node in
        match CseMap.find_opt expr env with
        | Some y ->
            Let((x, t), Loc(Var(y), pos), cse_wrapper globs env n2)
        | None ->
            let new_env = CseMap.add expr x env in
            Let((x, t), Loc(expr, pos), cse_wrapper globs new_env n2)
      else
        Let((x, t), node, cse_wrapper globs CseMap.empty n2)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, cse_wrapper globs env n1, cse_wrapper globs env n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, cse_wrapper globs env n1, cse_wrapper globs env n2)
  | LetRec({ name = xt; args = yts; body = n1 }, n2) ->
      LetRec({ name = xt; args = yts; body = cse_wrapper globs env n1 }, cse_wrapper globs env n2)
  | LetTuple(xts, y, n) ->
      LetTuple(xts, y, cse_wrapper globs env n)
  | Loop(xts, ys, n) ->
      Loop(xts, ys, cse_wrapper globs env n)
  | e -> e

let f prog = { globals = prog.globals; main = cse_wrapper prog.globals CseMap.empty prog.main }