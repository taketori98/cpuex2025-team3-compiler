open KNormal

module CseMap = Map.Make
    (struct
      type t = KNormal.expr
      let compare = compare
    end)

let rec normalize_node = function
    | Loc(e, pos_start, pos_end) ->
        let e' = normalize_expr e in
        Loc(e', pos_start, pos_end)
and normalize_expr = function
  | Add(x, y) when x > y -> Add(y, x)
  | FAdd(x, y) when x > y -> FAdd(y, x)
  | FMul(x, y) when x > y -> FMul(y, x)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, normalize_node e1, normalize_node e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, normalize_node e1, normalize_node e2)
  | Let((x, t), e1, e2) ->
      Let((x, t), normalize_node e1, normalize_node e2)
  | LetRec({ name = xt; args = yts; body = e1 }, e2) ->
      LetRec({ name = xt; args = yts; body = normalize_node e1 }, normalize_node e2)
  | LetTuple(xts, y, e) ->
      LetTuple(xts, y, normalize_node e)
  | e -> e

 (* 一旦elimのものを流用 *)
let rec pure node = (* 副作用の有無 (caml2html: elim_pure) *)
  let expr = get_expr node in
  match expr with
  | Let(_, e1, e2) | IfEq(_, _, e1, e2) | IfLE(_, _, e1, e2) -> pure e1 && pure e2
  | LetRec(_, e) | LetTuple(_, _, e) -> pure e
  | App _ | Put _ | ExtFunApp _ -> false
  | _ -> true

let rec cse_wrapper env = function
    | Loc(e, pos_start, pos_end) ->
        let e' = cse_reducer env e in
        Loc(e', pos_start, pos_end)
and cse_reducer env = function
  | Let((x, t), e1, e2) -> (* letの場合 (caml2html: cse_let) *)
      let node = cse_wrapper env e1 in
      let norm_node = normalize_node node in
      if pure norm_node then
        let Loc(expr, pos_start, pos_end) = norm_node in
        match CseMap.find_opt expr env with
        | Some y ->
            Let((x, t), Loc(Var(y), pos_start, pos_end), cse_wrapper env e2)
        | None ->
            let new_env = CseMap.add expr x env in
            Let((x, t), Loc(expr, pos_start, pos_end), cse_wrapper new_env e2)
      else
        Let((x, t), node, cse_wrapper CseMap.empty e2)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, cse_wrapper env e1, cse_wrapper env e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, cse_wrapper env e1, cse_wrapper env e2)
  | LetRec({ name = xt; args = yts; body = e1 }, e2) ->
      LetRec({ name = xt; args = yts; body = cse_wrapper env e1 }, cse_wrapper env e2)
  | LetTuple(xts, y, e) ->
      LetTuple(xts, y, cse_wrapper env e)
  | e -> e

let f = cse_wrapper CseMap.empty