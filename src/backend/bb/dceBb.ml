open Asm
open BasicBlock
open LiveAnalysis
open Utility

(* 命令が副作用を持つかどうか *)
let is_effectful_exp = function
  | Read | FRead | Print(_) | Save(_, _) -> true
  | Sw(_, _, _) | FSw(_, _, _) -> true
  | CallCls(_, _, _) | CallDir(_, _, _) -> true
  | _ -> false

let is_effectful_instr = function
  | Subst(_, Loc(exp, _)) ->
    is_effectful_exp exp
  | Basic(Loc(exp, _)) ->
    is_effectful_exp exp
  | Branch(_, _, _) -> true
  | Jump(_) -> true

let remove_dead_in_block bid bb live_out =
  let sentences_rev = List.rev bb.sentences in
  let _, kept_rev =
    List.fold_left (fun (cur_live, acc) (sid, instr) ->
      let defs, uses =
        match instr with
        | Subst((x, _), _) -> ([x], fv_instr instr)
        | Basic _ -> ([], fv_instr instr)
        | Branch(_, x, y) -> ([], [x; y])
        | Jump _ -> ([], [])
      in
      let can_remove =
        match defs, instr with
        | [d], Subst(_, _) -> (not (S.mem d cur_live)) && (not (is_effectful_instr instr))
        | _ -> false
      in
      if can_remove then (
        print_alloc "DCE removing SID %d from block %d\n" sid bid;
        (cur_live, acc)
      ) else (
        let cur_live' = List.fold_left (fun s d -> S.remove d s) cur_live defs in
        let cur_live'' = List.fold_left (fun s u -> S.add u s) cur_live' uses in
        (cur_live'', (sid, instr) :: acc)
      )
    ) (live_out, []) sentences_rev
  in
  { bb with sentences = kept_rev }

let remove_dead_with_live bb_map live_map =
  BlockMap.fold (fun bid block acc ->
    let live_out = BlockMap.find_opt bid live_map |> Option.value ~default:S.empty in
    BlockMap.add bid (remove_dead_in_block bid block live_out) acc
  ) bb_map BlockMap.empty

(* 不動点に達するまで繰り返す *)
let rec fixpoint_remove bb_map cfg ret_ty =
  let rec loop bb_map =
    let live_map = live_analysis bb_map cfg ret_ty false in
    let bb_map' = remove_dead_with_live bb_map live_map in
    if bb_map = bb_map' then bb_map else loop bb_map'
  in
  loop bb_map

let h fundef =
  let { name = Id.L(x); args = xs; fargs = ys; body_bb = (bb_map, cfg); ret = ty } = fundef in
  let new_bb_map = fixpoint_remove bb_map cfg ty in
  print_alloc "Basic Block Map(%s) after dce:\n%s\n" (x) (display_blockmap new_bb_map);
  { name = Id.L(x); args = xs; fargs = ys; body_bb = (new_bb_map, cfg); ret = ty }

let f (ProgBb(globs, data, fundefs, (bb_map, cfg))) =
  let fundef_bb_list = List.map h fundefs in
  let new_bb_map = fixpoint_remove bb_map cfg Type.Unit in
  print_alloc "Basic Block Map(Main) after dce:\n%s\n" (display_blockmap new_bb_map);
  ProgBb(globs, data, fundef_bb_list, (new_bb_map, cfg))
