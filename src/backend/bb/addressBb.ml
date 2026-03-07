open Asm
open BasicBlock
open SimmCommon

(* Block単位のLw/Sw変換 *)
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
              sid_counter := !sid_counter + 1;
              (!sid_counter, instr')
            ) new_instrs in
            process rest (List.rev_append new_sentences acc)
        | None ->
            process rest ((sid, instr) :: acc)
  in
  process block.sentences []

let convert_lw_sw_blocks block_map =
  BlockMap.map convert_lw_sw_block block_map
