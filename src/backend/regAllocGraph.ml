open Asm
open BasicBlock
open GraphColoring
open Utility

(* letを逆順に展開しリスト化 *)
let rec flatten t =
  let rec aux acc = function
  | Ans(n) -> (List.rev acc), Ans(n)
  | Let((x, ty), n, t') -> aux (((x, ty), n) :: acc) t'
  in aux [] t

let rec embed bindings ans =
  List.fold_left (fun acc (xt, n) -> Let(xt, n, acc)) ans (List.rev bindings)

(* call前後の変数・レジスタ間の移動 *)
let rec gen_call_component ty new_exp pos_start pos_end =
  let ret_reg, ret_ty =
    match ty with
    | Type.Float -> (reg_freturn, Type.Float)
    | _ -> (reg_return, Type.Int)
  in
  let call_binding = ((ret_reg, ret_ty), Loc(new_exp, pos_start, pos_end)) in
  let mv_node =
    if ty = Type.Float then Loc(FMr(ret_reg), pos_start, pos_end)
    else Loc(Mr(ret_reg), pos_start, pos_end)
  in
  call_binding, mv_node
and insert_reg_moves dest t =
  let bindings, ans = flatten t in
  let new_bindings = List.concat_map (fun ((x, ty), node) ->
    let Loc(exp, pos_start, pos_end) = node in
    let bs, new_exp = expand_exp (Some(x, ty)) exp pos_start pos_end in
    match new_exp with
    | CallDir(_, _, _) | CallCls(_, _, _) when ty <> Type.Unit ->
      let call_binding, mv_node = gen_call_component ty new_exp pos_start pos_end in
      bs @ (call_binding :: [((x, ty), mv_node)])
    | _ ->
      bs @ [((x, ty), Loc(new_exp, pos_start, pos_end))]
  ) bindings
  in
  let additional_bindings, new_ans =
    match ans with
    | Ans(node) ->
      let Loc(exp, pos_start, pos_end) = node in
      let bs, new_exp = expand_exp dest exp pos_start pos_end in
      (match dest, new_exp with
      | Some(_, ty), (CallCls _ | CallDir _) when ty <> Type.Unit ->
        let call_binding, mv_node = gen_call_component ty new_exp pos_start pos_end in
        bs @ [call_binding], Ans(mv_node)
      | _, _ ->
        bs, Ans(Loc(new_exp, pos_start, pos_end)))
    | _ -> failwith "insert_reg_moves: expected Ans at the end"
  in
  embed (new_bindings @ additional_bindings) new_ans
and generate_arg_moves ys zs pos_start pos_end =
  let move_arg_to_reg regs args ty mv_func =
    try
      List.mapi (fun i target ->
        ((regs.(i), ty), (Loc(mv_func(target), pos_start, pos_end)))
      ) args
    with Invalid_argument _ ->
      (* 引数が多すぎた場合 *)
      let msg = if ty = Type.Float then "float" else "integer" in
      failwith ("insert_arg_move: too many " ^ msg ^ " arguments")
  in
  let int_moves = move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x)) in
  let float_moves = move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x)) in
  int_moves @ float_moves
and expand_exp dest exp pos_start pos_end =
  match exp with
  | IfEq(x, y, t1, t2) -> [], IfEq(x, y, insert_reg_moves dest t1, insert_reg_moves dest t2)
  | IfLE(x, y, t1, t2) -> [], IfLE(x, y, insert_reg_moves dest t1, insert_reg_moves dest t2)
  | IfGE(x, y, t1, t2) -> [], IfGE(x, y, insert_reg_moves dest t1, insert_reg_moves dest t2)
  | CallDir(x, ys, zs) ->
    let arg_moves = generate_arg_moves ys zs pos_start pos_end in
    let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
    let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
    let new_exp = CallDir(x, ys', zs') in
    arg_moves, new_exp
  | CallCls(x, ys, zs) ->
    let cl_move =
      if x = reg_cl then [] else [((reg_cl, Type.Int), Loc(Mr(x), pos_start, pos_end))]
    in
    let arg_moves = cl_move @ generate_arg_moves ys zs pos_start pos_end in
    let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
    let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
    let new_exp = CallCls(reg_cl, ys', zs') in
    arg_moves, new_exp
  | _ -> [], exp

(* 関数呼び出し直後・末尾の処理 *)
let insert_reg_moves_fun { name = Id.L(x); args = ys; fargs = zs; body = t; ret = ty } =
  let t' = insert_reg_moves None t in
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
      let temp = Id.genid "callee-save" in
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
  (* callee-save registerを仮変数から復元 *)
  let rec move_restore store_list ty mv_func acc_t =
    List.fold_left (fun acc (temp, reg) ->
      Let((reg, ty), make_node (mv_func(temp)), acc)
    ) acc_t store_list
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
      | CallDir(_, _, _) | CallCls(_, _, _) ->
        (* 末尾呼び出し *)
        Ans(node)
        |> move_restore store_list Type.Int (fun x -> Mr(x))
        |> move_restore fstore_list Type.Float (fun x -> FMr(x))
      | _ ->
        (* 返り値を適切なレジスタに格納 *)
        let move_return_val node acc_t =
          match ty with
          | Type.Unit -> Let((Id.gentmp Type.Unit, Type.Unit), node, acc_t)
          | Type.Float -> Let((reg_freturn, Type.Float), node, acc_t)
          | _ -> Let((reg_return, Type.Int), node, acc_t)
        in
        Ans(make_node (Nop))
        |> move_restore store_list Type.Int (fun x -> Mr(x))
        |> move_restore fstore_list Type.Float (fun x -> FMr(x))
        |> move_return_val node
  in
  { name = Id.L(x); args = ys; fargs = zs; body = move_ret t''; ret = ty }


let h fundef =
  let { name = l; args = xs; fargs = ys; body = t; ret = ty } = insert_reg_moves_fun fundef in
  let Id.L(x) = l in
  print_alloc "After insert_reg_moves_fun(%s):\n" x;
  apply_if_oc (print_t 0 t) !alloc_oc;
  let bb_map = build_basic_block t in
  let cfg, _ = make_cfg bb_map in
  print_alloc "Basic Block Map(%s):\n%s\n" (x)
    (display_blockmap bb_map);
  let bb_map' = coloring bb_map ty x in
  print_alloc "Basic Alloced Block Map(%s):\n%s\n" (x)
    (display_blockmap bb_map');
  (l, bb_map', cfg)

let f (Prog(data, fundefs, e)) =
  Format.eprintf "register allocation by graph coloring...@.";
  let fundef_blocks = List.map h fundefs in
  let bb_map = build_basic_block (insert_reg_moves None e) in
  let cfg, _ = make_cfg bb_map in
  print_alloc "Basic Block Map(Main):\n%s\n" (display_blockmap bb_map);
  let bb_map' = coloring bb_map Type.Unit "main" in
  print_alloc "Basic Alloced Block Map(Main):\n%s\n" (display_blockmap bb_map');
  (data, fundef_blocks, (bb_map', cfg))