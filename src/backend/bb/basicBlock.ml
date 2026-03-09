open Asm

(* block idをキーとしてbasic_blockを管理するマップ *)
module BlockMap = Map.Make
  (struct
    type t = int
    let compare = compare
  end)

module BlockSet = Set.Make
  (struct
    type t = int
    let compare = compare
  end)

module LoopHeaderMap = Map.Make
  (struct
    type t = Id.l
    let compare = compare
  end)

module CFG = Graph.Imperative.Digraph.Concrete(Int)
module CFG_dfs = Graph.Traverse.Dfs(CFG)

type instr =
  | Subst of (Id.t * Type.t) * node
  | Branch of if_cond * Id.t * Id.t
  | Basic of node
  | Jump of Id.l (* unconditional jump to loop header *)
[@@ deriving show]
type sentence = int * instr (* sentence id * instruction *)
[@@ deriving show]

type basic_block = {
  sentences : sentence list;
  pred: int list option; (* predecessor block ids *)
  succ : int list option; (* successor block ids *)
  join : int option; (* join block id for non-tail If, if any *)
  level: int; (* loop nesting level: 0 for non-loop, 1+ for inside loop *)
  label: Id.l option; (* loop headerのlabel *)
}
[@@ deriving show]

module SidMap = Map.Make(struct type t = int let compare = compare end)
module SidSet = Set.Make(struct type t = int let compare = compare end)

type bb_body = basic_block BlockMap.t * CFG.t

type fundef_bb = { name : Id.l; args : Id.t list; fargs : Id.t list; body_bb : bb_body; ret : Type.t }

type prog_bb = ProgBb of Utility.global_var list * (Id.l * float) list * fundef_bb list * bb_body

let subst_instr subst_map is_regalloc instr =
  let subst target subst_map =
    match M.find_opt target subst_map with
    | Some v -> v
    | None -> target
  in
  match instr with
  | Subst ((x, ty), n) ->
    Subst (
      (if is_regalloc then (subst x subst_map, ty) else (x, ty)),
      subst_node subst_map n
    )
  | Branch (cond, x, y) ->
    Branch (
      cond,
      subst x subst_map,
      subst y subst_map
    )
  | Basic n -> Basic (subst_node subst_map n)
  | Jump(l) -> Jump(l)

let display_blockmap block_map =
  BlockMap.bindings block_map
  |> List.map (fun (bid, block) ->
      let sentences_str = block.sentences
        |> List.map (fun (sid, instr) ->
            let instr_str =
              match instr with
              | Subst (xt, n) ->
                  let xt_str = Printf.sprintf "%s:%s" (fst xt) (Type.display_type (snd xt)) in
                  Printf.sprintf "Subst(%s, %s)" xt_str (show_node n)
              | Branch (cond, x, y) -> Printf.sprintf "Branch(%s, %s, %s)" (show_if_cond cond) x y
              | Basic n -> Printf.sprintf "Basic(%s)" (show_node n)
              | Jump (Id.L(l)) -> Printf.sprintf "Jump(%s)" l
            in
            Printf.sprintf "    SID %d: %s" sid instr_str
          )
        |> String.concat "\n"
      in
      let pred_str = match block.pred with
        | Some preds -> preds |> List.map string_of_int |> String.concat ", "
        | None -> "None"
      in
      let succ_str = match block.succ with
        | Some succs -> succs |> List.map string_of_int |> String.concat ", "
        | None -> "None"
      in
      let join_str = match block.join with
        | Some join_bid -> string_of_int join_bid
        | None -> "None"
      in
      let label_str = match block.label with
        | Some (Id.L(l)) -> l
        | None -> "None"
      in
      Printf.sprintf "Block ID %d (Level %d):\n  Predecessors: [%s]\n  Successors: [%s]\n  Join: [%s]\n  Label: [%s]\n  Sentences:\n%s"
        bid block.level pred_str succ_str join_str label_str sentences_str
    )
  |> String.concat "\n"

(* 命令の自由変数を返すユーティリティ *)
let fv_instr = function
  | Subst(_, node) -> fv_node node
  | Basic(node) -> fv_node node
  | Branch(_, x, y) -> [x; y]
  | Jump(_) -> []

(* 各命令のid用カウンター、グローバル *)
let sid_counter = ref 0
(* 各ブロックのid用カウンター、関数毎にリセット *)
let bid_counter = ref 1

let gen_sid () =
  sid_counter := !(sid_counter) + 1;
  !(sid_counter)

(* predとsuccの整合性を保つ *)
let add_block_with_pred_updates env bid block =
  let preds_from_env =
    BlockMap.fold (fun other_bid other_block acc ->
      match other_block.succ with
      | Some succs -> if List.exists ((=) bid) succs then other_bid :: acc else acc
      | None -> acc
    ) env []
  in
  let explicit_preds = match block.pred with Some lst -> lst | None -> [] in
  let merged_preds = List.fold_left (fun acc p -> if List.mem p acc then acc else p :: acc) preds_from_env explicit_preds in
  let block_with_preds = { block with pred = (if merged_preds = [] then None else Some (List.rev merged_preds)) } in
  let env' = BlockMap.add bid block_with_preds env in
  match block.succ with
  | Some succs ->
    List.fold_left (fun acc s ->
      match BlockMap.find_opt s acc with
      | Some target ->
        let current_preds = match target.pred with Some l -> l | None -> [] in
        let new_preds = if List.mem bid current_preds then current_preds else bid :: current_preds in
        BlockMap.add s { target with pred = Some new_preds } acc
      | None -> acc
    ) env' succs
  | None -> env'

(* 最初のbefore_bidは[0]、最後のafter_bidは[max_int] *)
let rec decompose_basic_t pred_bids current_bid current_body env loop_headers current_level current_label = function
  | Let ((x, ty), n, t) ->
    let newenv, is_block_terminated, branch_bids, last_bids, loop_headers' =
      decompose_basic_node pred_bids current_bid current_body env loop_headers current_level current_label (Some (x, ty)) n
    in
    if is_block_terminated then (
      (* 後続がなかった場合は終了 *)
      if last_bids = [] then
        [], newenv, loop_headers'
      else (
        incr bid_counter;
        let join_bid = !bid_counter in
        let newenv' = List.fold_left (fun newenv' last_bid ->
          let target_block = BlockMap.find last_bid newenv' in
          let updated_block = {
            target_block with
            succ = Some([join_bid]);
          } in
          BlockMap.add last_bid updated_block newenv'
        ) newenv last_bids in
        let newenv'' =
          match branch_bids with
          | [_; _] ->
            let branch_block = BlockMap.find current_bid newenv' in
            BlockMap.add current_bid { branch_block with join = Some join_bid } newenv'
          | _ -> newenv'
        in
        decompose_basic_t last_bids join_bid [] newenv'' loop_headers' current_level None t
      )
    ) else (
      incr sid_counter;
      let instr = Subst((x, ty), n) in
      decompose_basic_t pred_bids current_bid ((!sid_counter, instr) :: current_body) env loop_headers' current_level current_label t
    )
  | Ans (n) ->
    let newenv, is_block_terminated, _, last_bids, loop_headers' =
      decompose_basic_node pred_bids current_bid current_body env loop_headers current_level current_label None n
    in
    if is_block_terminated then
      last_bids, newenv, loop_headers'
    else (
      incr sid_counter;
      let instr = Basic (n) in
      let block = {
        sentences = List.rev ((!sid_counter, instr) :: current_body);
        pred = Some (pred_bids);
        succ = Some ([max_int]);
        join = None;
        level = current_level;
        label = current_label;
      } in
      [current_bid], (add_block_with_pred_updates env current_bid block), loop_headers'
    )
and decompose_basic_node pred_bids current_bid current_body env loop_headers current_level current_label xt = function
  | Loc(e, _) ->
      decompose_basic pred_bids current_bid current_body env loop_headers current_level current_label xt e
and decompose_basic pred_bids current_bid current_body env loop_headers current_level current_label xt = function
  | Asm.If(cond, x, y, t1, t2) ->
    incr sid_counter;
    let instr = Branch (cond, x, y) in
    let current_sid = !sid_counter in
    let t1, t2 =
      match xt with
      | Some (xt') -> (concat t1 xt' (Ans(make_dummy_node Nop)), concat t2 xt' (Ans(make_dummy_node Nop)))
      | None -> (t1, t2)
    in
    let branch1_bid = incr bid_counter; !bid_counter in
    let branch2_bid = incr bid_counter; !bid_counter in
    let last_bids1, env1, loop_headers1 = decompose_basic_t [current_bid] branch1_bid [] env loop_headers current_level None t1 in
    let last_bids2, env2, loop_headers2 = decompose_basic_t [current_bid] branch2_bid [] env1 loop_headers1 current_level None t2 in
    let block = {
      sentences = List.rev ((current_sid, instr) :: current_body);
      pred = Some (pred_bids);
      succ = Some([branch1_bid; branch2_bid]);
      join = None;
      level = current_level;
      label = current_label;
    } in
    let newenv = add_block_with_pred_updates env2 current_bid block in
    newenv, true, [branch1_bid; branch2_bid], last_bids1 @ last_bids2, loop_headers2
  | Asm.LoopHeader(loop_label, body_t) ->
    let body_t =
      match xt with
      | Some xt' -> concat body_t xt' (Ans(make_dummy_node Nop))
      | None -> body_t
    in
    let loop_bid = incr bid_counter; !bid_counter in
    let loop_headers' = LoopHeaderMap.add loop_label loop_bid loop_headers in
    let last_bids, env', loop_headers'' =
      decompose_basic_t [current_bid] loop_bid [] env loop_headers' (current_level + 1) (Some (loop_label)) body_t
    in
    let block = {
      sentences = List.rev current_body;
      pred = Some (pred_bids);
      succ = Some([loop_bid]);
      join = None;
      level = current_level;
      label = current_label;
    } in
    let newenv = add_block_with_pred_updates env' current_bid block in
    newenv, true, [loop_bid], last_bids, loop_headers''
  | Asm.Jump(loop_label) ->
    incr sid_counter;
    let jump_instr = Jump(loop_label) in
    let current_sid = !sid_counter in
    let current_body' = (current_sid, jump_instr) :: current_body in
    let target_bid =
      match LoopHeaderMap.find_opt loop_label loop_headers with
      | Some bid -> bid
      | None -> failwith "decompose_basic: jump target loop header not found"
    in
    let block = {
      sentences = List.rev current_body';
      pred = Some (pred_bids);
      succ = Some([target_bid]);
      join = None;
      level = current_level;
      label = current_label;
    } in
    let newenv = add_block_with_pred_updates env current_bid block in
    newenv, true, [], [], loop_headers
  | _ -> env, false, [], [], loop_headers

(* 制御フローグラフとentry, exitを追加したBasic BlockのMap *)
let make_cfg bb_map =
  let cfg = ref (CFG.create ()) in
  let entry = {
    sentences = [];
    pred = None;
    succ = Some(
      BlockMap.fold (fun bid block acc ->
        match block.pred with
        | Some([0]) -> bid :: acc
        | _ -> acc
      ) bb_map []
    );
    join = None;
    level = 0;
    label = None;
  } in
  let exit = {
    sentences = [];
    pred = Some(
      BlockMap.fold (fun bid block acc ->
        match block.succ with
        | Some([x]) when x = max_int -> bid :: acc
        | _ -> acc
      ) bb_map []
    );
    succ = None;
    join = None;
    level = 0;
    label = None;
  } in
  CFG.add_vertex !cfg 0; (* entryノード *)
  CFG.add_vertex !cfg max_int; (* exitノード *)
  BlockMap.iter (fun bid block ->
    CFG.add_vertex !cfg bid;
    (match block.succ with
    | Some succs ->
      List.iter (fun succ -> CFG.add_edge !cfg bid succ) succs
    | None -> ())
  ) bb_map;
  (* entryから始まるエッジを追加 *)
  (match entry.succ with
  | Some succs ->
    List.iter (fun succ -> CFG.add_edge !cfg 0 succ) succs
  | None -> ());
  (* exitに至るエッジを追加 *)
  (match exit.pred with
  | Some preds ->
    List.iter (fun pred -> CFG.add_edge !cfg pred max_int) preds
  | None -> ());
  let bb_map' =
    bb_map
    |> BlockMap.add 0 entry
    |> BlockMap.add max_int exit
  in
  !cfg, bb_map'

(* entryからsuccをもとにcfgを再構築し、entryから辿れないブロックを削除する関数 *)
let rebuild_cfg bb_map =
  let start_nodes = [0] in

  (* nop-only(空ブロック含む) or jump-onlyかつsuccがexitでないブロックは通過 *)
  let simplify_once bb_map =
    let changed = ref false in
    let exception Found of int * basic_block in
    try
      BlockMap.iter (fun bid blk ->
        if bid = 0 || bid = max_int then ()
        else if blk.label <> None || blk.join <> None then ()
        else
          match blk.succ with
          | Some [s] when s <> max_int ->
            let is_all_nop = List.for_all (fun (_, instr) ->
              match instr with
              | Basic(Loc(Nop, _)) -> true
              | _ -> false
            ) blk.sentences in
            let is_all_jump = List.for_all (fun (_, instr) ->
              match instr with
              | Jump(_) -> true
              | _ -> false
            ) blk.sentences in
            if (is_all_nop || is_all_jump) then raise (Found (bid, blk))
          | _ -> ()
      ) bb_map;
      (false, bb_map)
    with Found (bid, blk) ->
      let s = match blk.succ with Some [s] -> s | _ -> failwith "impossible" in
      let acc2 =
        BlockMap.fold (fun obid oblk accm ->
          let new_succ =
            match oblk.succ with
            | Some succs ->
              let replaced = List.map (fun x -> if x = bid then s else x) succs in
              let rec dedup = function
                | [] -> []
                | [x] -> [x]
                | x :: (y :: _ as ys) when x = y -> dedup ys
                | x :: ys -> x :: dedup ys
              in
              let filtered = dedup replaced in
              if filtered = succs then oblk.succ else Some filtered
            | None -> None
          in
          let new_join =
            match oblk.join with
            | Some j when j = bid -> Some s
            | _ -> oblk.join
          in
          let oblk' = { oblk with succ = new_succ; join = new_join } in
          BlockMap.add obid oblk' accm
        ) bb_map BlockMap.empty
      in
      changed := true;
      (true, BlockMap.remove bid acc2)
  in

  (* iterate simplification to a fixed point (no reachable recomputation here) *)
  let rec fixed bb_map =
    let (ch, bb_map') = simplify_once bb_map in
    if not ch then bb_map' else fixed bb_map'
  in

  let bb_map = fixed bb_map in

  (* compute reachable once from entry *)
  let rec visit queue visited =
    match queue with
    | [] -> visited
    | x :: xs ->
      if BlockSet.mem x visited then visit xs visited
      else
        let visited' = BlockSet.add x visited in
        let succs =
          match BlockMap.find_opt x bb_map with
          | Some blk -> (match blk.succ with Some s -> s | None -> [])
          | None -> []
        in
        visit (xs @ succs) visited'
  in
  let reachable = visit start_nodes BlockSet.empty in

  let cfg = ref (CFG.create ()) in
  BlockSet.iter (fun bid -> CFG.add_vertex !cfg bid) reachable;
  CFG.add_vertex !cfg 0;
  CFG.add_vertex !cfg max_int;
  BlockSet.iter (fun bid ->
    match BlockMap.find_opt bid bb_map with
    | Some blk -> (match blk.succ with
      | Some succs ->
        List.iter (fun s ->
          if s = max_int || BlockSet.mem s reachable then CFG.add_edge !cfg bid s
        ) succs
      | None -> ())
    | None -> ()
  ) reachable;
  let bb_map_filtered =
    BlockMap.fold (fun bid blk acc ->
      if BlockSet.mem bid reachable || bid = 0 || bid = max_int then (
        let succ' =
          match blk.succ with
          | Some succs ->
            let succs' = List.filter (fun s -> s = max_int || BlockSet.mem s reachable) succs in
            Some succs'
          | None -> None
        in
        BlockMap.add bid { blk with succ = succ' } acc
      ) else acc
    ) bb_map BlockMap.empty
  in
  let pred_map =
    BlockMap.fold (fun bid blk acc ->
      match blk.succ with
      | Some succs ->
        List.fold_left (fun accm sid ->
          if BlockMap.mem sid bb_map_filtered then (
            let cur = BlockMap.find_opt sid accm |> Option.value ~default:[] in
            let cur' = if List.mem bid cur then cur else bid :: cur in
            BlockMap.add sid cur' accm
          ) else accm
        ) acc succs
      | None -> acc
    ) bb_map_filtered BlockMap.empty
  in
  let bb_map'' =
    BlockMap.mapi (fun bid blk ->
      let pred =
        if bid = 0 then None
        else
          let preds = BlockMap.find_opt bid pred_map |> Option.value ~default:[] in
          let preds' = List.rev preds in
          if preds' = [] then None else Some preds'
      in
      { blk with pred }
    ) bb_map_filtered
  in
  !cfg, bb_map''

let build_basic_block t =
  bid_counter := 1;
  let _, block_map, _ = decompose_basic_t [0] 1 [] BlockMap.empty LoopHeaderMap.empty 0 None t in
  block_map