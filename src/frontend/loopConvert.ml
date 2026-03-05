open KNormal

let convert_to_loop args n =
  let arg_ids = List.map fst args in
  let Loc(_, pos) = n in
  Loc(Loop (args, arg_ids, n), pos)

let rec convert_node_with_flag fname tail node =
	match node with
	| Loc(e, pos) ->
		let e', flag = convert_expr_with_flag fname tail e in
		Loc(e', pos), flag

and convert_expr_with_flag fname tail e =
	match e with
	| IfEq (x, y, n1, n2) ->
		let n1', f1 = convert_node_with_flag fname tail n1 in
		let n2', f2 = convert_node_with_flag fname tail n2 in
		IfEq (x, y, n1', n2'), f1 || f2
	| IfLE (x, y, n1, n2) ->
		let n1', f1 = convert_node_with_flag fname tail n1 in
		let n2', f2 = convert_node_with_flag fname tail n2 in
		IfLE (x, y, n1', n2'), f1 || f2
	| Let (xt, n1, n2) ->
		let n1', f1 = convert_node_with_flag fname false n1 in
		let n2', f2 = convert_node_with_flag fname tail n2 in
		Let (xt, n1', n2'), f1 || f2
	| LetRec ({ name = (x, ty); args = yts; body = n1 }, n2) ->
    let n1', f1 = convert_node_with_flag x true n1 in
    let n2', f2 = convert_node_with_flag fname tail n2 in
    let new_expr =
      if f1 then
        LetRec ({ name = (x, ty); args = yts; body = convert_to_loop yts n1' }, n2')
      else
        LetRec ({ name = (x, ty); args = yts; body = n1' }, n2')
    in new_expr, f2
	| App (x, ys) ->
    if tail && x = fname then (Continue ys, true) else (App (x, ys), false)
	| LetTuple (xts, y, n) ->
		let n', f = convert_node_with_flag fname tail n in
		LetTuple (xts, y, n'), f
	| Loop (xts, ys, n) ->
    let n', f = convert_node_with_flag fname tail n in
    Loop (xts, ys, n'), f
  | e -> e, false

(* Top-level traversal: convert LetRec bodies when appropriate *)
let rec loop_wrapper = function
  | Loc (e, pos) -> Loc (loop_expander e, pos)

and loop_expander = function
	| IfEq (x, y, n1, n2) -> IfEq (x, y, loop_wrapper n1, loop_wrapper n2)
	| IfLE (x, y, n1, n2) -> IfLE (x, y, loop_wrapper n1, loop_wrapper n2)
	| Let (xt, n1, n2) -> Let (xt, loop_wrapper n1, loop_wrapper n2)
	| LetRec ({ name = (x, t); args = yts; body = n1 }, n2) ->
    let n1_converted, has_continue = convert_node_with_flag x true n1 in
    if has_continue then
      LetRec ({ name = (x, t); args = yts; body = convert_to_loop yts n1_converted }, loop_wrapper n2)
    else
      LetRec ({ name = (x, t); args = yts; body = loop_wrapper n1 }, loop_wrapper n2)
	| LetTuple (xts, y, n) -> LetTuple (xts, y, loop_wrapper n)
	| Loop (xts, ys, n) -> Loop (xts, ys, loop_wrapper n)
  | e -> e

let f e =
	match e with
	| Loc (expr, pos) -> Loc (loop_expander expr, pos)


