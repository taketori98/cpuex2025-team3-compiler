open Asm
open BasicBlock
open ReachDefAnalysis
open Utility

(* 定数定義文の集合 *)
let get_all_const_def_s bb_map =
  BlockMap.fold (fun _ block acc ->
    List.fold_left (fun acc sentence ->
      let (sid, instr) = sentence in
      match instr with
      | Subst((x, _), node) ->
        let Loc(exp, _) = node in
        (match exp with
        | Li(_) | FLi(_) ->
          (sid, x) :: acc
        | _ ->
          acc)
      | _ -> acc
    ) acc block.sentences
  ) bb_map []

let constfolder bb_map cfg data =
  let const_def_s = get_all_const_def_s bb_map in
  let _, reach_map, uses_map = get_sentence_reach_and_uses bb_map cfg in
  let sid_to_bid_init =
    BlockMap.fold (fun bid block acc ->
      List.fold_left (fun acc (sid, instr) -> SidMap.add sid (bid, instr) acc) acc block.sentences
    ) bb_map SidMap.empty
  in
  let find_sentence_in_sidmap sidmap sid = SidMap.find_opt sid sidmap in
  let update_sentence_in_block bid sid new_instr bb_map =
    let block = BlockMap.find bid bb_map in
    let sentences' = List.map (fun (s, instr) ->
      if s = sid then (s, new_instr) else (s, instr)
    ) block.sentences in
    let block' = { block with sentences = sentences' } in
    BlockMap.add bid block' bb_map
  in
  let find_float_in_data lbl =
    List.find_opt (fun (Id.L(l), _) -> l = lbl) data |> Option.map snd
  in
  let find_label_of_float f =
    List.find_opt (fun (Id.L(_), v) -> v = f) data |> Option.map (fun (Id.L(l), _) -> l)
  in
  let rec iter worklist bb_map sidmap =
    match worklist with
    | [] -> bb_map
    | (sid, def_var) :: rest ->
      let use_map = SidMap.find_opt sid uses_map |> Option.value ~default:SidSet.empty in
      let worklist_after, bb_map_after =
        SidSet.fold (fun use_sid (acc_list, bb_acc) ->
          let reach =
            SidMap.find_opt use_sid reach_map
            |> Option.value ~default:M.empty
            |> M.find_opt def_var
            |> Option.value ~default:SidSet.empty
          in
          (* reachの各定義文が同じ定数値を定義しているかチェック *)
          let consts =
            SidSet.fold (fun def_sid cs ->
              match find_sentence_in_sidmap sidmap def_sid with
              | None -> cs
              | Some (_, instr) -> (
                match instr with
                | Subst((v, _), Loc(e, _)) when v = def_var -> (match e with
                  | Li(i) -> (Some (`Int i)) :: cs
                  | FLi(Id.L(l)) -> (
                    match find_float_in_data l with
                    | Some f -> (Some (`Float f)) :: cs
                    | None -> (None) :: cs)
                  | _ -> (None) :: cs)
                | _ -> (None) :: cs)
            ) reach []
          in
          if List.exists (function None -> true | _ -> false) consts then
            (acc_list, bb_acc)
          else
            let const_vals = List.map (function Some x -> x | None -> assert false) consts in
            let all_same =
              match const_vals with
              | [] -> false
              | hd :: tl -> List.for_all (fun v -> v = hd) tl
            in
            if not all_same then
              (acc_list, bb_acc)
            else
              let same_const = List.hd const_vals in
              match find_sentence_in_sidmap sidmap use_sid with
              | None -> (acc_list, bb_acc)
              | Some (bid, instr) ->
                let is_replaced, new_instr = (
                  match instr with
                  | Subst(xt, Loc(e, pos)) ->
                    let make_li i = Loc(Li(i), pos) in
                    let make_fli_label l = Loc(FLi(Id.L(l)), pos) in
                    (match e, same_const with
                    | Add(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Add(x, C(i)), pos)))
                    | Sub(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Sub(x, C(i)), pos)))
                    | Xor(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Xor(x, C(i)), pos)))
                    | Slw(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Slw(x, C(i)), pos)))
                    | Srw(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Srw(x, C(i)), pos)))
                    | Lw(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(Lw(x, C(i)), pos)))
                    | FLw(x, V(y)), `Int i when y = def_var -> (true, Subst(xt, Loc(FLw(x, C(i)), pos)))
                    | Mv(x), `Int i when x = def_var -> (true, Subst(xt, make_li i))
                    | Neg(x), `Int i when x = def_var -> (true, Subst(xt, make_li (-i)))
                    | FMv(x), `Float f when x = def_var -> (
                      match find_label_of_float f with
                      | Some l -> (true, Subst(xt, make_fli_label l))
                      | None -> (false, instr))
                    | FNeg(x), `Float f when x = def_var -> (
                      match find_label_of_float f with
                      | Some l -> (true, Subst(xt, make_fli_label l))
                      | None -> (false, instr))
                    | _ -> (false, instr))
                  | _ -> (false, instr)
                ) in
                if not is_replaced then
                  (acc_list, bb_acc)
                else
                  let bb_acc' = update_sentence_in_block bid use_sid new_instr bb_acc in
                  let acc_list' =
                    match new_instr with
                    | Subst((x, _), Loc(Li(_), _)) | Subst((x, _), Loc(FLi(_), _)) -> (use_sid, x) :: acc_list
                    | _ -> acc_list
                  in
                  (acc_list', bb_acc')
        ) use_map (rest, bb_map)
      in
      let sidmap_res =
        BlockMap.fold (fun bid block acc ->
          List.fold_left (fun acc (s, instr) -> SidMap.add s (bid, instr) acc) acc block.sentences
        ) bb_map_after SidMap.empty
      in
      iter worklist_after bb_map_after sidmap_res
  in
  iter const_def_s bb_map sid_to_bid_init

let h data fundef =
  let { name = Id.L(x); args = xs; fargs = ys; body_bb = (bb_map, cfg); ret = ty } = fundef in
  let new_bb_map = constfolder bb_map cfg data in
  print_alloc "Basic Block Map(%s) after constfold:\n%s\n" (x)
    (display_blockmap new_bb_map);
  { name = Id.L(x); args = xs; fargs = ys; body_bb = (new_bb_map, cfg); ret = ty }

let f (ProgBb(data, fundefs, (bb_map, cfg))) =
  let fundef_bb_list = List.map (h data) fundefs in
  let new_bb_map = constfolder bb_map cfg data in
  print_alloc "Basic Block Map(Main) after constfold:\n%s\n"
    (display_blockmap new_bb_map);
  ProgBb(data, fundef_bb_list, (new_bb_map, cfg))