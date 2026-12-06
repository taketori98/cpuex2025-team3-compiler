open Asm
open BasicBlock
open GraphColoring
open Utility

(* Basic Block Mapに対してレジスタ移動を挿入する *)

(* Call前後の処理 *)
(* 引数移動のsentencesを生成 *)
let generate_arg_moves_bb ys zs pos =
  let move_arg_to_reg regs args ty mv_func =
    try
      List.mapi (fun i target ->
        let sid = gen_sid () in
        let node = Loc(mv_func(target), pos) in
        (sid, Subst((regs.(i), ty), node))
      ) args
    with Invalid_argument _ ->
      let msg = if ty = Type.Float then "float" else "integer" in
      failwith ("generate_arg_moves_bb: too many " ^ msg ^ " arguments")
  in
  let int_moves = move_arg_to_reg arg_regs ys Type.Int (fun x -> Mv(x)) in
  let float_moves = move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMv(x)) in
  int_moves @ float_moves

(* CallDir/CallClsを正規化し、必要な事前moveを返す *)
let expand_call_exp_bb exp pos =
  match exp with
  | CallDir(label, ys, zs) ->
    let arg_moves = generate_arg_moves_bb ys zs pos in
    let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
    let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
    arg_moves, CallDir(label, ys', zs')
  | CallCls(func, ys, zs) ->
    let cl_move =
      if func = reg_cl then []
      else [(gen_sid (), Subst((reg_cl, Type.Int), Loc(Mv(func), pos)))]
    in
    let arg_moves = cl_move @ generate_arg_moves_bb ys zs pos in
    let ys' = List.mapi (fun i _ -> arg_regs.(i)) ys in
    let zs' = List.mapi (fun i _ -> arg_fregs.(i)) zs in
    arg_moves, CallCls(reg_cl, ys', zs')
  | _ -> [], exp

(* call命令のdestを適切な物理レジスタにし末尾でMv *)
let gen_call_component ty new_exp pos =
  let ret_reg, ret_ty =
    match ty with
    | Type.Float -> (reg_freturn, Type.Float)
    | _ -> (reg_return, Type.Int)
  in
  let call_instr = Subst((ret_reg, ret_ty), Loc(new_exp, pos)) in
  let mv_node =
    if ty = Type.Float then Loc(FMv(ret_reg), pos)
    else Loc(Mv(ret_reg), pos)
  in
  call_instr, mv_node

(* call命令前での引数の移動と後での返り値移動 *)
let process_call_instr sid instr =
  match instr with
  | Subst((x, ty), Loc(exp, pos)) ->
    let pre_moves, new_exp = expand_call_exp_bb exp pos in
    (match new_exp with
    | CallDir(_, _, _) | CallCls(_, _, _) when ty <> Type.Unit ->
      let call_instr, mv_node = gen_call_component ty new_exp pos in
      let ret_reg = match ty with Type.Float -> reg_freturn | _ -> reg_return in
      (* Skip redundant move if x is already the return register *)
      if x = ret_reg then
        pre_moves @ [(gen_sid (), call_instr)]
      else
        let mv_instr = Subst((x, ty), mv_node) in
        pre_moves @ [(gen_sid (), call_instr); (gen_sid (), mv_instr)]
    | CallDir(_, _, _) | CallCls(_, _, _) ->
      pre_moves @ [(gen_sid (), Subst((x, ty), Loc(new_exp, pos)))]
    | _ ->
      [(sid, instr)])
  | Basic(Loc(exp, pos)) ->
    let pre_moves, new_exp = expand_call_exp_bb exp pos in
    (match new_exp with
    | CallDir(_, _, _) | CallCls(_, _, _) ->
      pre_moves @ [(gen_sid (), Basic(Loc(new_exp, pos)))]
    | _ ->
      [(sid, instr)])
  | _ -> [(sid, instr)]

(* Block内のすべてのcall命令を処理 *)
let process_sentences_for_calls sentences =
  List.concat_map (fun (sid, instr) -> process_call_instr sid instr) sentences

(* Basic Block Map全体のcall命令を処理 *)
let process_bb_map_for_calls bb_map =
  BlockMap.mapi (fun _bid block ->
    let new_sentences = process_sentences_for_calls block.sentences in
    { block with sentences = new_sentences }
  ) bb_map

(* 関数全体の処理 *)
(* callee-save regsをsave *)
let make_save_maps_and_sents pos =
  let save_regs_map = Array.to_list saved_regs |> List.map (fun reg -> (reg, Id.genid "callee-save", Type.Int)) in
  let save_regs_sent = List.map (fun (reg, temp, ty) -> (gen_sid (), Subst((temp, ty), Loc(Mv(reg), pos)))) save_regs_map in
  let save_fregs_map = Array.to_list saved_fregs |> List.map (fun freg -> (freg, Id.genid "callee-save", Type.Float)) in
  let save_fregs_sent = List.map (fun (freg, temp, ty) -> (gen_sid (), Subst((temp, ty), Loc(FMv(freg), pos)))) save_fregs_map in
  (save_regs_map @ save_fregs_map, save_regs_sent @ save_fregs_sent)

(* regs配列からtargetsへ一括でmoveする *)
let make_move_from_regs regs targets ty mv_func pos =
  let _, result =
    List.fold_left (fun (i, acc) target ->
      (i + 1, acc @ [(gen_sid (), Subst((target, ty), Loc(mv_func(regs.(i)), pos)))])
    ) (0, []) targets
  in result

(* 仮変数への引数の移動とcallee-save regsの退避 *)
let make_prologue_and_save_map func_name args fargs pos =
  let (save_map, save_sents) = make_save_maps_and_sents pos in
  let cl_recv = make_move_from_regs [|reg_cl|] [func_name] Type.Int (fun x -> Mv(x)) pos in
  let arg_recv = make_move_from_regs arg_regs args Type.Int (fun x -> Mv(x)) pos in
  let farg_recv = make_move_from_regs arg_fregs fargs Type.Float (fun x -> FMv(x)) pos in
  let prologue_sentences = save_sents @ cl_recv @ arg_recv @ farg_recv in
  (prologue_sentences, save_map)

let insert_function_prologue_bb bb_map func_name args fargs =
  let pos = Pos.make_dummy_pos () in
  let prologue_sentences, save_map = make_prologue_and_save_map func_name args fargs pos in
  (* block 1に追加 *)
  let bb_map' = match BlockMap.find_opt 1 bb_map with
  | Some block ->
    let new_block = { block with sentences = prologue_sentences @ block.sentences } in
    BlockMap.add 1 new_block bb_map
  | None ->
    failwith "insert_function_prologue_bb: block 1 not found"
  in
  (bb_map', save_map)

let extract_tail_call_rev rev =
  match rev with
  | (c, i) :: rest -> (
      match i with
      | Subst(_, Loc(CallDir(_, _, _), _))
      | Subst(_, Loc(CallCls(_, _, _), _))
      | Basic(Loc(CallDir(_, _, _), _))
      | Basic(Loc(CallCls(_, _, _), _))
        -> Some ((c, i), List.rev rest)
      | _ -> None
    )
  | [] -> None

(* 関数末尾: callee-save復元と返り値設定 *)
let insert_function_epilogue_bb bb_map ret_ty save_map =
  let pos = Pos.make_dummy_pos () in
  let restore_sentences =
    List.map (fun (reg, temp, ty) ->
      let mv_func = if ty = Type.Float then (fun x -> FMv(x)) else (fun x -> Mv(x)) in
      (gen_sid (), Subst((reg, ty), Loc(mv_func(temp), pos)))
    ) save_map
  in
  (* entryのpredを辿る *)
  let pred_bids =
    match (BlockMap.find max_int bb_map).pred with
    | Some preds -> preds
    | None -> []
  in
  let process_pred acc_bb_map pred_bid =
    match BlockMap.find_opt pred_bid acc_bb_map with
    | None -> acc_bb_map
    | Some pred_block ->
      let rev = List.rev pred_block.sentences in
      match extract_tail_call_rev rev with
      | Some (call_pair, sentences_without_call) ->
        (* 末尾呼び出しの場合はrestoreしてからcall *)
        let new_sentences = sentences_without_call @ restore_sentences @ [call_pair] in
        BlockMap.add pred_bid { pred_block with sentences = new_sentences } acc_bb_map
      | None ->
        let last_instr =
          match rev with
          | (_, i) :: _ -> Some i
          | [] -> None
        in
        let get_ret_reg ty =
          match ty with
          | Type.Unit -> Id.gentmp Type.Unit
          | Type.Float -> reg_freturn
          | _ -> reg_return
        in
        let ret_sentences =
          match last_instr with
          | Some (Subst((x, ty), _)) ->
            let mv_node =
              match ty with
              | Type.Unit -> Loc(Nop, pos)
              | Type.Float -> Loc(FMv(x), pos)
              | _ -> Loc(Mv(x), pos)
            in
            [(gen_sid (), Subst((get_ret_reg ty, ty), mv_node))]
          | Some (Basic node) ->
            [(gen_sid (), Subst((get_ret_reg ret_ty, ret_ty), node))]
          | None ->
            (* 再帰的にpredを辿っても良いがdead code eliminationなどで消しておきたいので一旦例外で *)
            failwith "insert_function_epilogue_bb: empty block before exit"
          | _ ->
            (* basic blockの作り方からpredの直前がbranch or jumpにはならないはず *)
            failwith "insert_function_epilogue_bb: instr before exit must be subst or basic"
        in
        let epilogue = restore_sentences @ ret_sentences in
        let new_sentences = match rev with
          | (_, Basic _) :: rest_rev -> List.rev rest_rev @ epilogue
          | _ -> pred_block.sentences @ epilogue
        in
        BlockMap.add pred_bid { pred_block with sentences = new_sentences } acc_bb_map
  in
  List.fold_left process_pred bb_map pred_bids

let insert_prologue_and_epilogue_bb bb_map func_name args fargs ret_ty =
  let bb_map', save_map = insert_function_prologue_bb bb_map func_name args fargs in
  insert_function_epilogue_bb bb_map' ret_ty save_map

let h fundef tyenv_init =
  let { name = Id.L(x); args = ys; fargs = zs; body_bb = (bb_map, cfg); ret = ty } = fundef in
  let bb_call = process_bb_map_for_calls bb_map in
  print_alloc "Basic Block Map(%s) after call:\n%s\n" x
    (display_blockmap bb_call);
  let bb_map' = insert_prologue_and_epilogue_bb bb_call x ys zs ty in
  (* let simmed = SimmBb.f bb_map'' in *)
  print_alloc "Basic Block Map(%s) before coloring:\n%s\n" x
    (display_blockmap bb_map');
  let bb_map_after_coloring = coloring bb_map' cfg ty x tyenv_init in
  print_alloc "Basic Alloced Block Map(%s):\n%s\n" x
    (display_blockmap bb_map_after_coloring);
  { name = Id.L(x); args = ys; fargs = zs; body_bb = (bb_map_after_coloring, cfg); ret = ty }

(* プログラム全体を処理 *)
let f (ProgBb(globs, data, fundefs, (bb_map, cfg))) =
  Format.eprintf "register allocation by graph coloring...@.";
  (* Debug: print global names to verify types are included in tyenv_globs *)
  let () =
    let names = String.concat ", " (List.map (fun g -> g.gname) globs) in
    print_alloc "regAllocGraph: globs = %s\n" names
  in
  let tyenv_globs = List.fold_left (fun acc g -> M.add g.gname g.gtype acc) M.empty globs in
  let fundef_blocks = List.map (fun fundef -> h fundef tyenv_globs) fundefs in
  let bb_map' = process_bb_map_for_calls bb_map in
  (* let simmed = SimmBb.f bb_map'' in *)
  print_alloc "Basic Block Map(Main) before coloring:\n%s\n"
    (display_blockmap bb_map');
  let bb_map_after_coloring = coloring bb_map' cfg Type.Unit "main" tyenv_globs in
  print_alloc "Basic Alloced Block Map(Main):\n%s\n"
    (display_blockmap bb_map_after_coloring);
  ProgBb(globs, data, fundef_blocks, (bb_map_after_coloring, cfg))