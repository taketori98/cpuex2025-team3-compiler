open Asm
open BasicBlock

(* 各変数をキーとする定義文(Subst)のMap *)
let get_all_def_s bb_map =
  (* 変数 -> 定義文 sid のリスト *)
  let rec aux m = function
    | [] -> m
    | (sid, Subst((x, _), _)) :: rest ->
      let m' = M.update x (function
        | Some lst -> Some (sid :: lst)
        | None -> Some [sid]
      ) m in
      aux m' rest
    | _ :: rest -> aux m rest
  in
  BlockMap.fold (fun _ block acc -> block.sentences @ acc) bb_map []
  |> aux M.empty

(* 文単位のgen/kill *)
(* gen: ブロック中の定義文のうち出口で有効なもの *)
(* kill: ブロックの出口で無効になる定義文 *)
let get_gen_and_kill sentence def_s_map =
  let gen, kill =
    match sentence with
    | (sid, Subst((x, _), _)) ->
      let gen = sid in
      let kill = match M.find_opt x def_s_map with
        | Some lst -> List.filter (fun sid' -> sid' <> sid) lst
        | None -> []
      in
      ([gen], kill)
    | _ -> ([], [])
  in gen, kill

let get_gen_and_kill_block bb_map def_s_map =
  BlockMap.map (fun block ->
    let gen, kill =
      List.fold_right (fun sentence (gen_p, kill_p) ->
        let gen_n, kill_n = get_gen_and_kill sentence def_s_map in
        let gen_p_set = SidSet.of_list gen_p in
        let kill_n_set = SidSet.of_list kill_n in
        let gen_n_set = SidSet.of_list gen_n in
        let kill_p_set = SidSet.of_list kill_p in
        let gen_pn = SidSet.union gen_n_set (SidSet.diff gen_p_set kill_n_set) in
        let kill_pn = SidSet.union kill_n_set kill_p_set in
        (SidSet.elements gen_pn, SidSet.elements kill_pn)
      ) block.sentences ([], [])
    in
    (SidSet.of_list gen, SidSet.of_list kill)
  ) bb_map

let quasi_sort g =
  let order = ref [] in
  let add v = order := v :: !order in
  CFG_dfs.postfix add g;
  !order

let reach_def_analysis bb_map cfg def_s_map =
  let gen_kill_map = get_gen_and_kill_block bb_map def_s_map in
  let out_map = BlockMap.empty in
  let worklist = quasi_sort cfg in
  let get_reach_in block out_map =
    match block.pred with
    | Some preds ->
      List.fold_left (fun acc pred ->
        let pred_out = BlockMap.find_opt pred out_map |> Option.value ~default:SidSet.empty in
        SidSet.union acc pred_out
      ) SidSet.empty preds
    | None -> SidSet.empty
  in
  let rec iter worklist out_map =
    match worklist with
    | [] -> out_map
    | x :: xs ->
      let block =
        match BlockMap.find_opt x bb_map with
        | Some b -> b
        | None -> failwith (Printf.sprintf "reach_def_analysis: block %d exists in CFG but not in bb_map" x)
      in
      let gen_set, kill_set =
        match BlockMap.find_opt x gen_kill_map with
        | Some v -> v
        | None -> failwith (Printf.sprintf "reach_def_analysis: gen/kill for block %d not found" x)
      in
      let old_out = BlockMap.find_opt x out_map |> Option.value ~default:SidSet.empty in
      let in_set = get_reach_in block out_map in
      let new_out = SidSet.union gen_set (SidSet.diff in_set kill_set) in
      let out_map' = BlockMap.add x new_out out_map in
      if SidSet.equal old_out new_out then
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

(* 文単位の到達定義解析とuse *)
let get_sentence_reach_and_uses bb_map cfg =
  let def_s_map = get_all_def_s bb_map in
  let reach_def = reach_def_analysis bb_map cfg def_s_map in

  let init_reach = SidMap.empty in
  let init_uses = SidMap.empty in

  let (reach_map, uses_map) =
    BlockMap.fold (fun bid block (reach_acc, use_acc) ->
      (* 現在のブロックに到達する定義文 *)
      let entry_defs = BlockMap.find_opt bid reach_def |> Option.value ~default:SidSet.empty in

      (* 各変数をキーとする、entry_defsに含まれる定義文のMap *)
      let current_defs =
        M.fold (fun var defs acc ->
          let sidset = List.fold_left (fun s sid ->
            if SidSet.mem sid entry_defs then SidSet.add sid s else s
          ) SidSet.empty defs in
          if SidSet.is_empty sidset then acc else M.add var sidset acc
        ) def_s_map M.empty
      in

      let (reach_acc', use_acc', _) =
        List.fold_left (fun (reach_map_acc, use_map_acc, current_defs_acc) sentence ->
          let sid, instr = sentence in
          let _, use_set = LiveAnalysis.get_def_and_use instr false in
          let use_vars = S.elements use_set in

          (* use_varsの各要素をキーとする、到達する定義文(sid集合)のMap *)
          let var_map_for_s =
            List.fold_left (fun vm x ->
              match M.find_opt x current_defs_acc with
              | Some sidset when not (SidSet.is_empty sidset) -> M.add x sidset vm
              | _ -> M.add x SidSet.empty vm  (* 明示的に空集合を記録 *)
            ) M.empty use_vars
          in

          (* 到達定義: var_map_for_sを取得し追加 *)
          let reach_map_acc' =
            SidMap.add sid var_map_for_s reach_map_acc
          in

          (* 定義使用: 現在のbidについて、reach[bid,_]=var_map_for_sに含まれる各def_sidに対し、use[def_sid]にbidを追加 *)
          let use_map_acc' =
            M.fold (fun _ defs use_map_inner ->
              SidSet.fold (fun def_sid acc ->
                SidMap.update def_sid (function
                  | None -> Some (SidSet.singleton sid)
                  | Some s -> Some (SidSet.add sid s)
                ) acc
              ) defs use_map_inner
            ) var_map_for_s use_map_acc
          in

          (* 自身が定義文だったらcurrent_defsを自身のbidのみからなるよう更新 *)
          let current_defs_acc' = match instr with
            | Subst((x, _), _) ->
              M.add x (SidSet.singleton sid) current_defs_acc
            | _ -> current_defs_acc
          in
          (reach_map_acc', use_map_acc', current_defs_acc')
        ) (reach_acc, use_acc, current_defs) block.sentences
      in
      (reach_acc', use_acc')
    ) bb_map (init_reach, init_uses)
  in
  (def_s_map, reach_map, uses_map)

