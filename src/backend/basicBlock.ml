open Asm

(* block idをキーとしてbasic_blockを管理するマップ *)
module BlockMap = Map.Make
  (struct
    type t = int
    let compare = compare
  end)

type instr =
  | Subst of (Id.t * Type.t) list * node
  | Beq of Id.t * Id.t
  | Ble of Id.t * Id.t
  | Bge of Id.t * Id.t
  | Basic of node
type sentence = int * instr (* sentence id * instruction *)

type basic_block = {
  sentences : sentence list;
  pred: int list option; (* predecessor block ids *)
  succ : int list option; (* successor block ids *)
}

let display_blockmap block_map =
  BlockMap.bindings block_map
  |> List.map (fun (bid, block) ->
      let sentences_str = block.sentences
        |> List.map (fun (sid, instr) ->
            let instr_str =
              match instr with
              | Subst (xts, n) ->
                  let xts_str = xts
                    |> List.map (fun (x, ty) -> Printf.sprintf "%s:%s" x (Type.display_type ty))
                    |> String.concat ", "
                  in
                  Printf.sprintf "Subst(%s, %s)" xts_str (show_node n)
              | Beq (x, y) -> Printf.sprintf "Beq(%s, %s)" x y
              | Ble (x, y) -> Printf.sprintf "Ble(%s, %s)" x y
              | Bge (x, y) -> Printf.sprintf "Bge(%s, %s)" x y
              | Basic n -> Printf.sprintf "Basic(%s)" (show_node n)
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
      Printf.sprintf "Block ID %d:\n  Predecessors: [%s]\n  Successors: [%s]\n%s\n"
        bid pred_str succ_str sentences_str
    )
  |> String.concat "\n"

(* 各命令のid用カウンター *)
let sid_counter = ref 0
(* 各ブロックのid用カウンター *)
let bid_counter = ref 0

(* 最初のbefore_bidは[0] *)
(* predはいらないかも *)
(* env: blockmap *)
let rec decompose_basic_t before_bids current_body env = function
  | Let ((x, ty), n, t) ->
    let newenv, is_branch, branch_bids = decompose_basic_node before_bids current_body env (Some (x, ty)) n in
    if is_branch then
      decompose_basic_t branch_bids [] newenv t
    else
      (incr sid_counter;
      let instr = Subst([(x, ty)], n) in
      decompose_basic_t before_bids ((!sid_counter, instr) :: current_body) env t)
  | Ans (n) ->
    let newenv, is_branch, _ = decompose_basic_node before_bids current_body env None n in
    if is_branch then
      newenv
    else
      (incr sid_counter;
      let instr = Basic (n) in
      incr bid_counter;
      let block = {
        sentences = List.rev ((!sid_counter, instr) :: current_body);
        pred = Some (before_bids);
        succ = None;
      } in
      BlockMap.add !bid_counter block env)
and decompose_basic_node before_bids current_body env xt = function
  | Loc(e, _, _) ->
      decompose_basic before_bids current_body env xt e
and decompose_basic before_bids current_body env xt = function
  | Asm.IfEq (_, _, t1, t2) | Asm.IfLE (_, _, t1, t2) | Asm.IfGE (_, _, t1, t2) as e ->
    incr sid_counter;
    let instr =
      match e with
      | Asm.IfEq (x, y, _, _) -> Beq (x, y)
      | Asm.IfLE (x, y, _, _) -> Ble (x, y)
      | Asm.IfGE (x, y, _, _) -> Bge (x, y)
      | _ -> failwith "unreachable"
    in
    incr bid_counter;
    let current_bid = !bid_counter in
    let current_sid = !sid_counter in
    let t1, t2 =
      match xt with
      | Some (xt') -> (concat t1 xt' (Ans(Asm.make_node Nop)), concat t2 xt' (Ans(Asm.make_node Nop)))
      | None -> (t1, t2)
    in
    let env1 = decompose_basic_t [current_bid] [] env t1 in
    let block1_bid = !bid_counter in
    let env2 = decompose_basic_t [current_bid] [] env1 t2 in
    let block2_bid = !bid_counter in
    let block = {
      sentences = List.rev ((current_sid, instr) :: current_body);
      pred = Some (before_bids);
      succ = Some([block1_bid; block2_bid]);
    } in
    let newenv = BlockMap.add current_bid block env2 in
    newenv, true, [block1_bid; block2_bid]
  | _ -> env, false, []

module CFG = Graph.Imperative.Digraph.Concrete(Int)

let make_cfg block_map =
  let cfg = ref (CFG.create ()) in
  let entry = {
    sentences = [];
    pred = None;
    succ = Some(
      BlockMap.fold (fun bid block acc ->
        match block.pred with
        | Some([0]) -> bid :: acc
        | _ -> acc
      ) block_map []
    );
  } in
  let exit = {
    sentences = [];
    pred = Some(
      BlockMap.fold (fun bid block acc ->
        match block.succ with
        | None -> bid :: acc
        | _ -> acc
      ) block_map []
    );
    succ = None;
  } in
  CFG.add_vertex !cfg 0; (* entryノード *)
  CFG.add_vertex !cfg (-1); (* exitノード *)
  BlockMap.iter (fun bid block ->
    CFG.add_vertex !cfg bid;
    (match block.succ with
    | Some succs ->
      List.iter (fun succ -> CFG.add_edge !cfg bid succ) succs
    | None -> ())
  ) block_map;
  (* entryから始まるエッジを追加 *)
  (match entry.succ with
  | Some succs ->
    List.iter (fun succ -> CFG.add_edge !cfg 0 succ) succs
  | None -> ());
  (* exitに至るエッジを追加 *)
  (match exit.pred with
  | Some preds ->
    List.iter (fun pred -> CFG.add_edge !cfg pred (-1)) preds
  | None -> ());
  !cfg

let build_basic_block t =
  bid_counter := 0;
  sid_counter := 0;
  let block_map = decompose_basic_t [0] [] BlockMap.empty t in
  (* let cfg = make_cfg block_map in *)
  Printf.eprintf "Basic Block Map:\n%s\n"
    (display_blockmap block_map);
  block_map



let h { name = _; args = _; fargs = _; body = e; ret = _ } =
  build_basic_block e

let f (Prog(data, fundefs, e)) =
  let fundef_blocks = List.map h fundefs in
  let main_blocks = build_basic_block e in
  (data, fundef_blocks, main_blocks)