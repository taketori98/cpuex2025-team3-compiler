open Asm
open BasicBlock
open GraphColoring
open Utility

(* call前後の変数・レジスタ間の移動 *)
let rec insert_reg_moves t =
  let node =
    match t with
    | Let(_, node', _) -> node'
    | Ans(node') -> node'
  in
  let Loc(exp, pos_start, pos_end) = node in
  let wrap exp is_rec =
    (* 現在の再帰ではAns(node)とLet(_, node, _)のnodeに対して変換を行っている *)
    let new_node = Loc(exp, pos_start, pos_end) in
    match t with
    | Ans(_) -> Ans(new_node)
    | Let(xt, _, t') -> Let(xt, new_node, insert_reg_moves t')
  in
  let subst_arg_by_reg exp =
    match exp with
    | CallDir(x, ys, zs) ->
      let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
      let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
      CallDir(x, ys', zs')
    | CallCls(_, ys, zs) ->
      let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
      let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
      CallCls(reg_cl, ys', zs')
    | _ -> exp
  in
  (* call後にレジスタに格納された返り値を適切な変数にmove *)
  let move_return_val_from_reg t =
    match t with
    | Ans(node) -> Ans(node)
    | Let((x, ty), node, t') ->
      match ty with
      | Type.Unit -> Let((x, ty), node, insert_reg_moves t')
      | Type.Float ->
        Let((reg_freturn, Type.Float), node, Let((x, ty), make_node (FMr(reg_freturn)), insert_reg_moves t'))
      | _ ->
        Let((reg_return, Type.Int), node, Let((x, ty), make_node (Mr(reg_return)), insert_reg_moves t'))
  in
  (* call前に関数の引数となる変数たちを適切なレジスタにmove *)
  let move_arg_to_reg regs args ty mv_func acc_t =
    try
      let _, result = List.fold_left (fun (i, acc) target ->
        i + 1, Let((regs.(i), ty), make_node (mv_func(target)), acc)
      ) (0, acc_t) args
      in result
    with Invalid_argument _ ->
      (* 引数が多すぎた場合 *)
      let msg = if ty = Type.Float then "float" else "integer" in
      failwith ("insert_arg_move: too many " ^ msg ^ " arguments")
  in
  match exp with
  | IfEq(x, y', t1, t2) -> wrap (IfEq(x, y', insert_reg_moves t1, insert_reg_moves t2)) true
  | IfLE(x, y', t1, t2) -> wrap (IfLE(x, y', insert_reg_moves t1, insert_reg_moves t2)) true
  | IfGE(x, y', t1, t2) -> wrap (IfGE(x, y', insert_reg_moves t1, insert_reg_moves t2)) true
  | CallDir(_, ys, zs) ->
    wrap (subst_arg_by_reg exp) false
    |> move_return_val_from_reg
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | CallCls(x, ys, zs) ->
    (* xをreg_clへ *)
    wrap (subst_arg_by_reg exp) false
    |> (fun t -> Let((reg_cl, Type.Int), make_node (Mr(x)), move_return_val_from_reg t))
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | e -> wrap e true

(* 関数呼び出し直後・末尾の処理 *)
let insert_reg_moves_fun { name = Id.L(x); args = ys; fargs = zs; body = t; ret = ty } =
  let t' = insert_reg_moves t in
  (* レジスタから関数の仮引数へmove *)
  let rec move_arg_from_reg regs args ty mv_func acc_t =
    let _, result = List.fold_left (fun (i, acc) target ->
      (i + 1, Let((target, ty), make_node (mv_func(regs.(i))), acc))
    ) (0, acc_t) args
    in result
  in
  (* callee-save registerたちを仮変数に退避 *)
  let rec move_store regs ty mv_func acc_t =
    List.fold_left (fun (acc_list, acc_t) reg ->
      let temp = Id.genid "save" in
      ((temp, reg) :: acc_list,
      Let((temp, ty), make_node (mv_func(reg)), acc_t))
    ) ([], acc_t) (Array.to_list regs)
  in
  let store_list, (fstore_list, t'') =
    t'
    |> move_arg_from_reg [|reg_cl|] [x] Type.Int (fun x -> Mr(x))
    |> move_arg_from_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_from_reg arg_fregs zs Type.Float (fun x -> FMr(x))
    |> move_store saved_regs Type.Int (fun x -> Mr(x))
    |> (fun (list, acc_t) ->
       (list, move_store saved_fregs Type.Float (fun x -> FMr(x)) acc_t))
  in
  (* 関数末尾の処理 *)
  let rec move_ret t =
    match t with
    | Let(xt, node, t_next) ->
      Let(xt, node, move_ret t_next)
    | Ans(node) ->
      let Loc(exp, pos_start, pos_end) = node in
      match exp with
      | IfEq(x, y, t1, t2) | IfLE(x, y, t1, t2) | IfGE(x, y, t1, t2) as e ->
        let t1' = move_ret t1 in
        let t2' = move_ret t2 in
        let new_node =
          match e with
          | IfEq(_, _, _, _) -> IfEq(x, y, t1', t2')
          | IfLE(_, _, _, _) -> IfLE(x, y, t1', t2')
          | IfGE(_, _, _, _) -> IfGE(x, y, t1', t2')
          | _ -> failwith "unreachable"
        in
        Ans(Loc(new_node, pos_start, pos_end))
      | _ ->
        (* 返り値を適切なレジスタに格納 *)
        let move_return_val node =
          match ty with
          | Type.Unit -> Let((Id.gentmp Type.Unit, Type.Unit), node, Ans(make_node Nop))
          | Type.Float -> Let((reg_freturn, Type.Float), node, Ans(make_node Nop))
          | _ -> Let((reg_return, Type.Int), node, Ans(make_node Nop))
        in
        (* callee-save registerを仮変数から復元 *)
        let rec move_restore store_list ty mv_func node =
          List.fold_left (fun acc (temp, reg) ->
            Let((reg, ty), make_node (mv_func(temp)), acc)
          ) node store_list
        in
        move_return_val node
        |> move_restore store_list Type.Int (fun x -> Mr(x))
        |> move_restore fstore_list Type.Float (fun x -> FMr(x))
  in
  { name = Id.L(x); args = ys; fargs = zs; body = move_ret t''; ret = ty }


let h fundef =
  let { name = l; args = xs; fargs = ys; body = t; ret = ty } = insert_reg_moves_fun fundef in
  let bb_map = build_basic_block t in
  let cfg, _ = make_cfg bb_map in
  let Id.L(x) = l in
  Format.eprintf "Basic Block Map(%s):\n%s\n" (x)
    (display_blockmap bb_map);
  let bb_map' = coloring bb_map ty in
  Format.eprintf "Basic Alloced Block Map(%s):\n%s\n" (x)
    (display_blockmap bb_map');
  (l, bb_map', cfg)

let f (Prog(data, fundefs, e)) =
  let fundef_blocks = List.map h fundefs in
  let bb_map = build_basic_block (insert_reg_moves e) in
  let cfg, _ = make_cfg bb_map in
  Format.eprintf "Basic Block Map(Main):\n%s\n" (display_blockmap bb_map);
  let bb_map' = coloring bb_map Type.Unit in
  Format.eprintf "Basic Alloced Block Map(Main):\n%s\n" (display_blockmap bb_map');
  (data, fundef_blocks, (bb_map', cfg))