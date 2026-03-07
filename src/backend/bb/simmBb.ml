open Asm
open BasicBlock
open SimmCommon

type env = int M.t

(* 環境のマージ：全predで一致する即値のみ残す *)
let merge_envs envs =
  match envs with
  | [] -> M.empty
  | first :: rest ->
    M.fold (fun var value acc ->
      if List.for_all (fun env' ->
        match M.find_opt var env' with
        | Some v -> v = value
        | None -> false
      ) rest then
        M.add var value acc
      else
        acc
    ) first M.empty

(* 命令に対する即値最適化 *)
let simm_instr env instr =
  match instr with
  | Subst((x, ty), node) -> Subst((x, ty), simm_node_if_and_loopheader env node)
  | Branch(cond, x, y) -> Branch(cond, x, y)
  | Basic(node) -> Basic(simm_node_if_and_loopheader env node)
  | Jump(l) -> Jump(l)

let update_env env instr =
  match instr with
  | Subst((x, _), Loc(Li(i), _)) when in_simm_range i ->
    M.add x i env
  | Subst((x, _), Loc(Slw(y, C(i)), _)) when can_fold_slw env y ->
    let value = eval_slw env y i in
    M.add x value env
  | Subst((x, _), _) ->
    (* conservative *)
    M.remove x env
  | _ -> env

(* 変数をreg_zeroへ *)
let subst_zero_in_sentences subst_map sentences =
  List.map (fun (sid, instr) ->
    (sid, subst_instr subst_map false instr)
  ) sentences

let subst_map_of_zero_env env =
  M.fold (fun x v acc ->
    if v = 0 then M.add x reg_zero acc else acc
  ) env M.empty

let optimize_sentences env sentences =
  let sentences = subst_zero_in_sentences (subst_map_of_zero_env env) sentences in
  let fv_of_instr = function
    | Subst(_, Loc(exp, _)) -> fv_node (Loc(exp, Pos.make_dummy_pos ()))
    | Basic(Loc(exp, _)) -> fv_node (Loc(exp, Pos.make_dummy_pos ()))
    | Branch(_, x, y) -> [x; y]
    | Jump(_) -> []

  in

  let used_in_rest x rest =
    List.exists (fun (_, instr) -> List.mem x (fv_of_instr instr)) rest

  in

  let rec process env sentences acc subst_map =
    match sentences with
    | [] -> (List.rev acc, env, subst_map)
    | (_, Subst((x, _), Loc(Li(0), _))) :: rest ->
      let subst_map' = M.add x reg_zero subst_map in
      let env' = M.add x 0 env in
      let rest' = subst_zero_in_sentences subst_map' rest in
      process env' rest' acc subst_map'
    | (sid, Subst((x, ty), Loc(Li(i), pos))) :: rest when in_simm_range i ->
      (* omit the assignment if the defined var is never used later *)
      if not (used_in_rest x rest) then
        process env rest acc subst_map
      else (
        let instr' = Subst((x, ty), Loc(Li(i), pos)) in
        let env' = M.add x i env in
        process env' rest ((sid, instr') :: acc) subst_map
      )
    | (sid, Subst((x, ty), Loc(Slw(y, C(i)), pos))) :: rest when can_fold_slw env y ->
      let value = eval_slw env y i in
      (* fold slw into immediate; drop if unused *)
      if not (used_in_rest x rest) then
        process env rest acc subst_map
      else (
        let instr' = Subst((x, ty), Loc(Li(value), pos)) in
        let env' = M.add x value env in
        process env' rest ((sid, instr') :: acc) subst_map
      )
    | (sid, instr) :: rest ->
      let instr' = simm_instr env instr in
      let env' = update_env env instr' in
      process env' rest ((sid, instr') :: acc) subst_map
  in
  process env sentences [] M.empty

(* basic_blockに対する最適化 *)
let optimize_block env block =
  let (optimized_sentences, out_env, _) = optimize_sentences env block.sentences in
  ({ block with sentences = optimized_sentences }, out_env)

let optimize_blocks block_map =
  let in_envs = ref (BlockMap.map (fun _ -> M.empty) block_map) in
  let out_envs = ref (BlockMap.map (fun _ -> M.empty) block_map) in
  let changed = ref true in

  (* ループが収束するまで繰り返す *)
  let max_iterations = 100 in
  let iteration = ref 0 in

  while !changed && !iteration < max_iterations do
    changed := false;
    incr iteration;

    BlockMap.iter (fun bid block ->
      (* predecessorsの出口環境をマージして入口環境を計算 *)
      let pred_out_envs =
        match block.pred with
        | Some preds ->
            List.filter_map (fun pred_id ->
              BlockMap.find_opt pred_id !out_envs
            ) preds
        | None -> []
      in
      let new_in_env =
        if bid = 0 then M.empty  (* entry block *)
        else merge_envs pred_out_envs
      in

      (* ループブロック（level > 0）の場合は保守的に空環境を使用 *)
      (* ループバックエッジ: pred_id >= bid となるpredecessorが存在 *)
      let actual_in_env =
        if block.level > 0 && List.exists (fun pred_id -> pred_id >= bid) (Option.value block.pred ~default:[])
        then M.empty  (* ループバックエッジがある場合は保守的に空環境 *)
        else new_in_env
      in

      (* ブロックを最適化 *)
      let (_, new_out_env) = optimize_block actual_in_env block in

      (* 環境が変わったかチェック *)
      let old_in_env = BlockMap.find bid !in_envs in
      let old_out_env = BlockMap.find bid !out_envs in
      if not (M.equal (=) old_in_env actual_in_env) || not (M.equal (=) old_out_env new_out_env) then
        changed := true;

      in_envs := BlockMap.add bid actual_in_env !in_envs;
      out_envs := BlockMap.add bid new_out_env !out_envs;
    ) block_map
  done;

  (* 最終的な最適化結果を生成 *)
  BlockMap.mapi (fun bid block ->
    let in_env = BlockMap.find bid !in_envs in
    let (optimized_block, _) = optimize_block in_env block in
    optimized_block
  ) block_map

let convert_lw_sw_instr instr =
  match instr with
  | Subst(xt, Loc(exp, pos)) ->
      (match make_target_add_and_result exp with
      | Some (target, add_exp, build_res) ->
        let first = Subst((target, Type.Int), Loc(add_exp, pos)) in
        let second = Subst(xt, Loc(build_res target, pos)) in
        Some [ first; second ]
      | None -> None)
  | _ -> None

let convert_lw_sw_block block =
  let rec process sentences acc =
    match sentences with
    | [] -> { block with sentences = List.rev acc }
    | (sid, instr) :: rest ->
        match convert_lw_sw_instr instr with
        | Some new_instrs ->
            let new_sentences = List.map (fun instr' ->
              (* allocate a globally-unique sid using sid_counter from BasicBlock (open BasicBlock) *)
              sid_counter := !sid_counter + 1;
              (!sid_counter, instr')
            ) new_instrs in
            process rest (List.rev_append new_sentences acc)
        | None ->
            process rest ((sid, instr) :: acc)
  in
  process block.sentences []

(* BlockMap全体に対してLw/Sw変換を適用 *)
let convert_lw_sw_blocks block_map =
  BlockMap.map convert_lw_sw_block block_map

let f block_map =
  let optimized_map = optimize_blocks block_map in
  convert_lw_sw_blocks optimized_map
