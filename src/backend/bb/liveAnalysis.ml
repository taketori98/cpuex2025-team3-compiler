open Asm
open BasicBlock
open Utility

let get_def_and_use instr is_regalloc =
  let def, use =
    let non_branch_result subst_target_list n =
      let Loc(exp, _) = n in
      match exp, is_regalloc with
      | CallCls(x, ys, zs), true ->
        let arg = List.mapi (fun i _ -> arg_regs.(i)) ys in
        let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
        (all_caller_save_regs @ all_caller_save_fregs @ subst_target_list, x :: (reg_cl :: (arg @ farg)))
      | CallDir(_, ys, zs), true ->
        let arg = List.mapi (fun i _ -> arg_regs.(i)) ys in
        let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
        (all_caller_save_regs @ all_caller_save_fregs @ subst_target_list, arg @ farg)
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
    | Jump(_) ->
      ([], [])
  in (S.of_list def, S.of_list use)

(* 各ブロックの(gen, kill) *)
let get_gen_and_kill bb_map is_regalloc =
  BlockMap.map (fun block ->
    List.fold_right (fun (_, instr) (gen_set, kill_set) ->
      let current_kill, current_gen = get_def_and_use instr is_regalloc in
      let gen_set' = S.union current_gen (S.diff gen_set current_kill) in
      let kill_set' = S.union current_kill kill_set in
      (gen_set', kill_set')
    ) block.sentences (S.empty, S.empty)
  ) bb_map

let reverse_quasi_sort g =
  let order = ref [] in
  let add v = order := v :: !order in
  CFG_dfs.postfix add g;
  List.rev !order

let live_analysis bb_map cfg ret_ty is_regalloc =
  let gen_target =
    match ret_ty with
    | Type.Unit -> special_regs
    | Type.Float -> reg_freturn :: special_regs
    | _ -> reg_return :: special_regs
    (* |> List.append all_caller_save_regs
    |> List.append all_caller_save_fregs *)
  in
  let gen_kill_map =
    get_gen_and_kill bb_map is_regalloc
    |> BlockMap.add max_int (S.of_list gen_target, S.empty)
  in
  let in_map = BlockMap.empty in
  let worklist = reverse_quasi_sort cfg in
  let get_live_out block in_map =
    match block.succ with
    | Some succs ->
      List.fold_left (fun acc succ ->
        let succ_in = BlockMap.find_opt succ in_map |> Option.value ~default:S.empty in
        S.union acc succ_in
      ) S.empty succs
    | None -> S.empty
  in
  let rec iter worklist in_map =
    match worklist with
    | [] -> in_map
    | x :: xs ->
      let block =
        match BlockMap.find_opt x bb_map with
        | Some b -> b
        | None -> failwith (Printf.sprintf "live_analysis: block %d exists in CFG but not in bb_map" x)
      in
      let gen_set, kill_set =
        match BlockMap.find_opt x gen_kill_map with
        | Some v -> v
        | None -> failwith (Printf.sprintf "live_analysis: gen/kill for block %d not found" x)
      in
      let old_in = BlockMap.find_opt x in_map |> Option.value ~default:S.empty in
      let out = get_live_out block in_map in
      let new_in = S.union gen_set (S.diff out kill_set) in
      let in_map' = BlockMap.add x new_in in_map in
      if S.equal old_in new_in then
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
  print_alloc "Live Variable Map (%s):\n" (x);
  BlockMap.iter (fun bid varset ->
    let vars = S.elements varset in
    let vars_str = String.concat ", " vars in
    print_alloc "  Block %d: {%s}\n" bid vars_str
  ) live_map