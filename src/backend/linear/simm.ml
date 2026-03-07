open Asm
open SimmCommon

(* 即値最適化ルーチンはSimmCommonに統合 *)
let simm_t = simm_t_if

(* 即値最適化の結果Lw,Swの即値最適化が出来なかった場合はaddを挟む *)
let rec convert_lw_and_sw_t t =
  let converter node =
    match node with
    | Loc(exp, pos) ->
      let make_node e = Loc(e, pos) in
      (match make_target_add_and_result exp with
       | Some (target, add_exp, build_res) ->
         Let((target, Type.Int), make_node add_exp,
         Ans(make_node (build_res target)))
       | None -> Ans(convert_lw_and_sw_node node))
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
  | If(cond, x, y, t1, t2) -> If(cond, x, y, convert_lw_and_sw_t t1, convert_lw_and_sw_t t2)
  | e -> e

let h { name = l; args = xs; fargs = ys; body = t; ret = ty } = (* トップレベル関数の10bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = convert_lw_and_sw_t (simm_t M.empty t); ret = ty }

let f (Prog(data, fundefs, t)) = (* プログラム全体の10bit即値最適化 *)
  Prog(data, List.map h fundefs, convert_lw_and_sw_t (simm_t M.empty t))
