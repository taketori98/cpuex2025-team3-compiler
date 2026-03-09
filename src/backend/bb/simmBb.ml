open Asm
open BasicBlock
open SimmCommon
open AddressBb

(* ブロック単位の即値最適化 *)
let process_block block =
  let rec loop sentences env subst_map acc =
    match sentences with
    | [] -> { block with sentences = List.rev acc }
    | (sid, instr) :: rest ->
      (* まず既知のreg_zeroへの置換を適用 *)
      let instr' =
        match instr with
        | Subst(xt, node) -> Subst(xt, subst_node subst_map node)
        | Basic node -> Basic (subst_node subst_map node)
        | Branch (cond, x, y) ->
          let x' = M.find_opt x subst_map |> Option.value ~default:x in
          let y' = M.find_opt y subst_map |> Option.value ~default:y in
          Branch(cond, x', y')
        | _ -> instr
      in
      match instr' with
      | Subst((x, ty), Loc(exp, pos)) ->
        (match exp with
        | Li(0) ->
          let subst_map' = M.add x reg_zero subst_map in
          let env' = M.add x 0 env in
          (* 他のブロックで使われている可能性があるのでここでは削除しない *)
          loop rest env' subst_map' ((sid, instr') :: acc)
        | Slw(y, C(i)) when can_fold_slw env y ->
          (* 基本的にこれ以降のケースはconstfoldで最適化されているはず *)
          let v = eval_slw env y i in
          let env' = if in_simm_range v then M.add x v env else env in
          let new_instr = Subst((x, ty), Loc(Li(v), pos)) in
          loop rest env' subst_map ((sid, new_instr) :: acc)
        | _ ->
          let e' = simm_exp_base env exp in
          let env' =
            match e' with
            | Li(i) when in_simm_range i -> M.add x i env
            | _ -> env
          in
          let new_instr = Subst((x, ty), Loc(e', pos)) in
          loop rest env' subst_map ((sid, new_instr) :: acc)
        )
      | Basic node ->
        let node' = simm_node_if env node in
        loop rest env subst_map ((sid, Basic node') :: acc)
      | _ ->
        loop rest env subst_map ((sid, instr') :: acc)
  in
  loop block.sentences M.empty M.empty []

let h fundef =
  let { name = l; args = xs; fargs = ys; body_bb = (bb_map, cfg); ret = ty } = fundef in
  let new_bb_map = BlockMap.map process_block bb_map in
  let new_bb_map' = convert_lw_sw_blocks new_bb_map in
  { name = l; args = xs; fargs = ys; body_bb = (new_bb_map', cfg); ret = ty }

let f (ProgBb(globs, data, fundefs, (bb_map, cfg))) =
  let fundefs' = List.map h fundefs in
  let bb_map' = BlockMap.map process_block bb_map in
  let bb_map'' = convert_lw_sw_blocks bb_map' in
  ProgBb(globs, data, fundefs', (bb_map'', cfg))
