open Asm
open SimmCommon

(* 即値最適化の結果Lw,Swの即値最適化が出来なかった場合はaddを挟む *)
let rec convert_t t =
  let converter node =
    match node with
    | Loc(exp, pos) ->
      let make_node e = Loc(e, pos) in
      (match make_target_add_and_result exp with
       | Some (target, add_exp, build_res) ->
         Let((target, Type.Int), make_node add_exp,
         Ans(make_node (build_res target)))
       | None -> Ans(convert_node node))
  in
  match t with
  | Ans(node) -> converter node
  | Let(xt, node, t') ->
    let t'' = converter node in
    match t'' with
    | Ans(node') -> Let(xt, node', convert_t t')
    | Let(yt, node1, Ans(node2)) -> Let(yt, node1, Let(xt, node2, convert_t t'))
    | _ -> failwith "unexpected pattern after converting lw/sw"
and convert_node node =
  match node with
  | Loc(exp, pos) ->
      let exp' = convert_exp exp in Loc(exp', pos)
and convert_exp = function
  | If(cond, x, y, t1, t2) -> If(cond, x, y, convert_t t1, convert_t t2)
  | e -> e