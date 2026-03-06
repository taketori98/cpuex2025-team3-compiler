open Asm
open BasicBlock

(* def: ブロック中の定義文のうち出口で有効なもの *)
(* kill: ブロックの出口で無効になる定義文 *)
(* 定義文: substケース *)
let get_all_subst bb_map =
  (* 変数名->sentence listのMapをMでつくり更新 *)
  let rec aux m = function
    | [] -> m
    | (sid, Subst((x, ty), n)) :: rest ->
      let m' = M.update x (function
        | Some lst -> Some ((sid, ty, n) :: lst)
        | None -> Some [(sid, ty, n)]
      ) m in
      aux m' rest
    | _ :: rest -> aux m rest
  in
  BlockMap.fold (fun _ block acc -> block.sentences @ acc) bb_map []
  |> aux M.empty

let get_def_and_kill sentence subst_map =
  (*substの場合defはsentenceそのもの、killはsubst_mapでdestを探してそこから自身を引いたもの *)
  let def, kill =
    match sentence with
    | (sid, Subst((x, ty), n)) ->
      let def = (sid, ty, n) in
      let kill = match M.find_opt x subst_map with
        | Some lst -> List.filter (fun (sid', _, _) -> sid' <> sid) lst
        | None -> []
      in
      ([def], kill)
    | _ -> ([], [])
  in def, kill

module SentSet = Set.Make(struct
  type t = int * Type.t * node
  let compare = compare
end)

let get_def_and_kill_block bb_map =
  let subst_map = get_all_subst bb_map in
  BlockMap.map (fun block ->
    let def, kill =
      List.fold_right (fun sentence (def_p, kill_p) ->
        let def_n, kill_n = get_def_and_kill sentence subst_map in
        let def_p_set = SentSet.of_list def_p in
        let kill_n_set = SentSet.of_list kill_n in
        let def_n_set = SentSet.of_list def_n in
        let kill_p_set = SentSet.of_list kill_p in
        let def_pn = SentSet.union def_n_set (SentSet.diff def_p_set kill_n_set) in
        let kill_pn = SentSet.union kill_n_set kill_p_set in
        (SentSet.elements def_pn, SentSet.elements kill_pn)
      ) block.sentences ([], [])
    in
    (SentSet.of_list def, SentSet.of_list kill)
  ) bb_map

module CFG_dfs = Graph.Traverse.Dfs(CFG)

let quasi_sort g =
  let order = ref [] in
  let add v = order := v :: !order in
  CFG_dfs.postfix add g;
  !order

let reach_def_analysis g bb_map =
  let gen_kill_map = get_def_and_kill_block bb_map in
  let out_map = BlockMap.empty in
  let worklist = quasi_sort g in
  let get_reach_in block out_map =
    match block.pred with
    | Some preds ->
      List.fold_left (fun acc pred ->
        let pred_out = BlockMap.find_opt pred out_map |> Option.value ~default:SentSet.empty in
        SentSet.union acc pred_out
      ) SentSet.empty preds
    | None -> SentSet.empty
  in
  let rec iter worklist out_map =
    match worklist with
    | [] -> out_map
    | x :: xs ->
      let block = BlockMap.find x bb_map in
      let old_out = BlockMap.find_opt x out_map |> Option.value ~default:SentSet.empty in
      let in_set = get_reach_in block out_map in
      let (gen_set, kill_set) = BlockMap.find x gen_kill_map in
      let new_out = SentSet.union gen_set (SentSet.diff in_set kill_set) in
      let out_map' = BlockMap.add x new_out out_map in
      if SentSet.equal old_out new_out then
        iter xs out_map
      else
        let new_target =
          match block.succ with
          | Some succs -> List.fold_left (fun acc succ ->
              if List.mem succ xs then acc else succ :: acc
            ) [] succs
          | None -> []
        in
        iter (xs @ new_target) out_map'
  in
  let out_map' = iter worklist out_map in
  BlockMap.map (fun block ->
    get_reach_in block out_map'
  ) bb_map