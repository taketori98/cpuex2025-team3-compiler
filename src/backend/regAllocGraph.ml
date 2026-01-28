open Asm
open BasicBlock

(* call前後の変数・レジスタ間の移動 *)
let rec insert_reg_moves t =
  let node =
    match t with
    | Let(_, node', _) -> node'
    | Ans(node') -> node'
  in
  let Loc(exp, pos_start, pos_end) = node in
  let wrap exp =
    (* 現在の再帰ではAns(node)とLet(_, node, _)のnodeに対して変換を行っている *)
    let new_node = Loc(exp, pos_start, pos_end) in
    match t with
    | Ans(_) -> Ans(new_node)
    | Let(xt, _, t') -> Let(xt, new_node, insert_reg_moves t')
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
        (if ty = Type.Int && i = Array.length regs - 1 then
          raise (Invalid_argument "reg_cl cannot be used")
        else
          (i + 1, Let((regs.(i), ty), make_node (mv_func(target)), acc))
        )
      ) (0, acc_t) (List.rev args)
      in result
    with Invalid_argument _ ->
      (* 引数が多すぎた場合 *)
      let msg = if ty = Type.Float then "float" else "integer" in
      failwith ("insert_arg_move: too many " ^ msg ^ " arguments")
  in
  match exp with
  | IfEq(x, y', t1, t2) -> wrap (IfEq(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | IfLE(x, y', t1, t2) -> wrap (IfLE(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | IfGE(x, y', t1, t2) -> wrap (IfGE(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | CallDir(_, ys, zs) ->
    move_return_val_from_reg t
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | CallCls(x, ys, zs) ->
    (* xをreg_clへ *)
    Let((reg_cl, Type.Int), make_node (Mr(x)), move_return_val_from_reg t)
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | e -> wrap e

(* 関数呼び出し直後・末尾の処理 *)
let insert_reg_moves_fun { name = Id.L(x); args = ys; fargs = zs; body = t; ret = ty } =
  let t' = insert_reg_moves t in
  (* レジスタから関数の仮引数へmove *)
  let rec move_arg_from_reg regs args ty mv_func acc_t =
    let _, result = List.fold_left (fun (i, acc) target ->
      (i + 1, Let((target, ty), make_node (mv_func(regs.(i))), acc))
    ) (0, acc_t) (List.rev args)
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
          | Type.Unit -> Ans(node)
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

let get_def_and_use instr =
  let non_branch_result subst_target_list n =
    let Loc(exp, _, _) = n in
    match exp with
    | CallCls(x, ys, zs) ->
      let arg = List.mapi (fun i _ -> arg_regs.(i)) (x :: ys) in
      let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
      (* xはa0/fa0:caller-save registerであるはずなので明示的にdefに入れなくて良い。CallDirも同様 *)
      (all_caller_save_regs @ all_caller_save_fregs, reg_cl :: (arg @ farg))
    | CallDir(_, ys, zs) ->
      let arg = List.mapi (fun i _ -> arg_regs.(i)) ys in
      let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
      (all_caller_save_regs @ all_caller_save_fregs, arg @ farg)
    | _ ->
      (subst_target_list, fv_node n)
  in
  match instr with
  | Subst((x, _), n) ->
    non_branch_result [x] n
  | Branch(_, x, y) ->
    ([], [x; y])
  | Basic(n) ->
    non_branch_result [] n

module VarSet = Set.Make(String)

(* 各ブロックの(gen, kill) *)
let get_gen_and_kill bb_map =
  BlockMap.map (fun block ->
    List.fold_right (fun (_, instr) (gen_set, kill_set) ->
      let current_kill, current_gen = get_def_and_use instr in
      let gen_set' = VarSet.union (VarSet.of_list current_gen) (VarSet.diff gen_set (VarSet.of_list current_kill)) in
      let kill_set' = VarSet.union (VarSet.of_list current_kill) kill_set in
      (gen_set', kill_set')
    ) block.sentences (VarSet.empty, VarSet.empty)
  ) bb_map

module CFG_dfs = Graph.Traverse.Dfs(CFG)

let reverse_quasi_sort g =
  let order = ref [] in
  let add v = order := v :: !order in
  CFG_dfs.postfix add g;
  List.rev !order

let live_analysis g bb_map ret_ty =
  let gen_kill_map = get_gen_and_kill bb_map in
  let gen_kill_map' =
    match ret_ty with
    | Type.Unit -> gen_kill_map
    | Type.Float -> BlockMap.add (-1) (VarSet.singleton reg_freturn, VarSet.empty) gen_kill_map
    | _ -> BlockMap.add (-1) (VarSet.singleton reg_return, VarSet.empty) gen_kill_map
  in
  let in_map = BlockMap.empty in
  let worklist = reverse_quasi_sort g in
  let get_live_out block in_map =
    match block.succ with
    | Some succs ->
      List.fold_left (fun acc succ ->
        let succ_in = BlockMap.find_opt succ in_map |> Option.value ~default:VarSet.empty in
        VarSet.union acc succ_in
      ) VarSet.empty succs
    | None -> VarSet.empty
  in
  let rec iter worklist in_map =
    match worklist with
    | [] -> in_map
    | x :: xs ->
      let block = BlockMap.find x bb_map in
      let old_in = BlockMap.find_opt x in_map |> Option.value ~default:VarSet.empty in
      let out = get_live_out block in_map in
      let (gen_set, kill_set) = BlockMap.find x gen_kill_map' in
      let new_in = VarSet.union gen_set (VarSet.diff out kill_set) in
      let in_map' = BlockMap.add x new_in in_map in
      if VarSet.equal old_in new_in then
        iter xs in_map
      else
        let new_target =
          match block.pred with
          | Some preds -> List.fold_left (fun acc pred ->
              if List.mem pred xs then acc else pred :: acc
            ) [] preds
          | None -> []
        in
        iter (xs @ new_target) in_map'
  in
  let in_map' = iter worklist in_map in
  BlockMap.map (fun block ->
    get_live_out block in_map'
  ) bb_map

let print_live_map live_map label =
  let Id.L(x) = label in
  Printf.eprintf "Live Variable Map (%s):\n" (x);
  BlockMap.iter (fun bid varset ->
    let vars = VarSet.elements varset in
    let vars_str = String.concat ", " vars in
    Printf.eprintf "  Block %d: {%s}\n" bid vars_str
  ) live_map

let h fundef =
  let { name = l; args = xs; fargs = ys; body = t; ret = ty } = insert_reg_moves_fun fundef in
  let bb_map = build_basic_block t l in
  let cfg, bb_map' = make_cfg bb_map in
  let live_map = live_analysis cfg bb_map' ty in
  print_live_map live_map l;
  bb_map'

let f (Prog(data, fundefs, e)) =
  let fundef_blocks = List.map h fundefs in
  let main_blocks = build_basic_block (insert_reg_moves e) (Id.L("main")) in
  let cfg, main_blocks' = make_cfg main_blocks in
  let live_map = live_analysis cfg main_blocks' Type.Unit in
  print_live_map live_map (Id.L("main"));
  (data, fundef_blocks, main_blocks')