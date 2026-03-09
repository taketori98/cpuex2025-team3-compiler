open Asm
open BasicBlock
open Utility

let h fundef =
  let { name = Id.L(x); args = xs; fargs = ys; body = t; ret = ty } = fundef in
  let bb_map = build_basic_block t in
  let cfg, bb_map' = make_cfg bb_map in
  (* TODO:どこかに書き出す *)
  print_alloc "Basic Block Map(%s):\n%s\n" (x)
    (display_blockmap bb_map');
  { name = Id.L(x); args = xs; fargs = ys; body_bb = (bb_map', cfg); ret = ty }

let f (Prog(globs, data, fundefs, t)) =
  Format.eprintf "building basic block maps and cfg...@.";
  let fundef_bb_list = List.map h fundefs in
  let bb_map = build_basic_block t in
  let cfg, bb_map' = make_cfg bb_map in
  print_alloc "Basic Block Map(Main):\n%s\n"
    (display_blockmap bb_map');
  ProgBb(globs, data, fundef_bb_list, (bb_map', cfg))