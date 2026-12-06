open Asm
open BasicBlock
open LiveAnalysis
open Utility

module LevelMap = Map.Make(struct type t = int let compare = compare end)

module InstrSet = Set.Make(
  struct
    type t = sentence
    let compare a b = compare (fst a) (fst b)
  end
)

module AdjSet = Set.Make(
  struct
    type t = Id.t * Id.t
    let compare (a1, b1) (a2, b2) =
      let c = compare a1 a2 in
      if c <> 0 then c else compare b1 b2
  end
)

(* グラフ彩色に必要な各種データ構造 *)
let adj_list : (Id.t, S.t) Hashtbl.t = Hashtbl.create 256
let degree : (Id.t, int) Hashtbl.t = Hashtbl.create 256
let worklist_moves : InstrSet.t ref = ref InstrSet.empty
let move_list : (Id.t, InstrSet.t) Hashtbl.t = Hashtbl.create 256
let adj_set : AdjSet.t ref = ref AdjSet.empty
let simplify_worklist : Id.t list ref = ref []
let freeze_worklist : S.t ref = ref S.empty
let spill_worklist : S.t ref = ref S.empty
let active_moves : InstrSet.t ref = ref InstrSet.empty
let coalesced_moves : InstrSet.t ref = ref InstrSet.empty
let constrained_moves : InstrSet.t ref = ref InstrSet.empty
let frozen_moves : InstrSet.t ref = ref InstrSet.empty
let spilled_nodes : S.t ref = ref S.empty
let coalesced_nodes : S.t ref = ref S.empty
let colored_nodes : S.t ref = ref S.empty
let select_stack : Id.t list ref = ref []
let alias : (Id.t, Id.t) Hashtbl.t = Hashtbl.create 256

let reset () =
  Hashtbl.clear adj_list;
  Hashtbl.clear degree;
  worklist_moves := InstrSet.empty;
  Hashtbl.clear move_list;
  adj_set := AdjSet.empty;
  simplify_worklist := [];
  freeze_worklist := S.empty;
  spill_worklist := S.empty;
  worklist_moves := InstrSet.empty;
  active_moves := InstrSet.empty;
  coalesced_moves := InstrSet.empty;
  constrained_moves := InstrSet.empty;
  frozen_moves := InstrSet.empty;
  spilled_nodes := S.empty;
  coalesced_nodes := S.empty;
  colored_nodes := S.empty;
  select_stack := [];
  Hashtbl.clear alias

let get_move_src_dest instr =
  match instr with
  | Subst((x, _), n) ->
    let Loc(exp, _) = n in
    (match exp with
    | Mv(y) | FMv(y) -> (x, y)
    | _ -> failwith "not a move instruction")
  | _ -> failwith "not a move instruction"

let is_move_instr instr =
  try
    let _ = get_move_src_dest instr in
    true
  with Failure _ ->
    false

let get_reg_ty reg =
  if List.mem reg (allregs @ [reg_hp; reg_sp; reg_tmp; reg_ra]) then Type.Int
  else if List.mem reg allfregs then Type.Float
  else Type.Unit

let find_ty var tyenv ~prefix =
  match M.find_opt var tyenv with
  | Some t -> t
  | None ->
    (try
       let i = String.index var '.' in
       let base = String.sub var 0 i in
       match M.find_opt base tyenv with
       | Some t -> t
       | None -> raise (Failure (Printf.sprintf "%s: type for %s not found" prefix var))
     with Not_found -> raise (Failure (Printf.sprintf "%s: type for %s not found" prefix var)))

let max_regs var tyenv =
  let ty = if is_reg var then get_reg_ty var else find_ty var tyenv ~prefix:"max_regs" in
  match ty with
  | Type.Unit -> 0
  | Type.Float -> Array.length fregs
  | _ -> Array.length regs

let add_edge u v precolored tyenv =
  let u_ty_raw = if is_reg u then get_reg_ty u else find_ty u tyenv ~prefix:"add_edge" in
  let v_ty_raw = if is_reg v then get_reg_ty v else find_ty v tyenv ~prefix:"add_edge" in
  let u_ty = reg_class_of_ty u_ty_raw in
  let v_ty = reg_class_of_ty v_ty_raw in
  if not (AdjSet.mem (u, v) !adj_set) && not (u = v) && u_ty = v_ty && not (is_reg u && is_reg v) then (
    adj_set := AdjSet.add (u, v) (AdjSet.add (v, u) !adj_set);
    let update_node u v =
      if not (S.mem u precolored) then (
        tbl_update adj_list u S.empty (fun s -> S.add v s);
        tbl_update degree u 0 (fun n -> n + 1)
      )
    in
    update_node u v;
    update_node v u
  )

let build precolored bb_map live_map tyenv =
  BlockMap.fold (fun bid block (def_map, use_map) ->
    let live = ref (BlockMap.find_opt bid live_map |> Option.value ~default:S.empty) in
    List.fold_left (fun (def_map, use_map) (sid, instr) ->
      let def, use = get_def_and_use instr true in
      if is_move_instr instr then (
        live := S.diff !live use;
        let target = S.union def use in
        S.iter (fun var ->
          tbl_update move_list var InstrSet.empty (fun sentence ->
            InstrSet.add (sid, instr) sentence
          )
        ) target;
        worklist_moves := InstrSet.add (sid, instr) !worklist_moves
      );
      live := S.union !live def;
      S.iter (fun d ->
        S.iter (fun l ->
          add_edge l d precolored tyenv
        ) !live;
      ) def;
      live := S.union use (S.diff !live def);
      (* 各変数のdef, useを更新 *)
      (* collect def/use counts per loop level; actual weighting is applied in spill_priority *)
      let incr_level key lvl m =
        let lm = M.find_opt key m |> Option.value ~default:LevelMap.empty in
        let cur = LevelMap.find_opt lvl lm |> Option.value ~default:0 in
        let lm' = LevelMap.add lvl (cur + 1) lm in
        M.add key lm' m
      in
      (S.fold (fun d acc -> incr_level d block.level acc) def def_map,
      S.fold (fun u acc -> incr_level u block.level acc) use use_map)
    ) (def_map, use_map) (List.rev block.sentences)
  ) bb_map (M.empty, M.empty)

let node_moves var =
  let moves = Hashtbl.find_opt move_list var |> Option.value ~default:InstrSet.empty in
  InstrSet.inter moves (InstrSet.union !active_moves !worklist_moves)

let move_related var =
  not (InstrSet.is_empty (node_moves var))

let get_degree precolored var =
  if S.mem var precolored then max_int
  else Hashtbl.find_opt degree var |> Option.value ~default:0

let make_worklist initial tyenv precolored =
  List.iter (fun v ->
    if (get_degree precolored v) >= max_regs v tyenv then
      spill_worklist := S.add v !spill_worklist
    else if move_related v then
      freeze_worklist := S.add v !freeze_worklist
    else
      simplify_worklist := v :: !simplify_worklist
  ) initial

let adjacent var =
  let adj = Hashtbl.find_opt adj_list var |> Option.value ~default:S.empty in
  S.diff adj (S.union (S.of_list !select_stack) !coalesced_nodes)

let enable_moves varset =
  S.iter (fun n ->
    InstrSet.iter (fun m ->
      if InstrSet.mem m !active_moves then (
        active_moves := InstrSet.remove m !active_moves;
        worklist_moves := InstrSet.add m !worklist_moves
      )
    ) (node_moves n)
  ) varset

let decrement_degree m tyenv precolored =
  let d = get_degree precolored m in
  Hashtbl.replace degree m (d - 1);
  if d = max_regs m tyenv then (
    enable_moves (S.add m (adjacent m));
    spill_worklist := S.remove m !spill_worklist;
    if move_related m then
      freeze_worklist := S.add m !freeze_worklist
    else
      simplify_worklist := m :: !simplify_worklist
  )

let simplify tyenv precolored =
  (* simplify worklistをeprintf *)
    (* print_alloc "simplify worklist:\n";
    List.iter (fun n ->
      print_alloc "  %s\n" n
    ) !simplify_worklist; *)
  match (!simplify_worklist) with
  | [] -> failwith "simplify_worklist is empty"
  | x :: xs ->
    simplify_worklist := xs;
    select_stack := x :: !select_stack;
    S.iter (fun m ->
      decrement_degree m tyenv precolored
    ) (adjacent x)

let add_worklist precolored tyenv var =
  if not (S.mem var precolored) && (not (move_related var)) && (get_degree precolored var) < max_regs var tyenv then (
    freeze_worklist := S.remove var !freeze_worklist;
    simplify_worklist := var :: !simplify_worklist
  )

let ok t r precolored tyenv =
  (get_degree precolored t) < max_regs t tyenv ||
  (S.mem t precolored) || (AdjSet.mem (t, r) !adj_set)

let check_is_ok u v precolored tyenv =
  S.for_all (fun t ->
    ok t u precolored tyenv
  ) (adjacent v)

let combine u v precolored tyenv =
  if (S.mem v !freeze_worklist) then (
    freeze_worklist := S.remove v !freeze_worklist
  ) else (
    spill_worklist := S.remove v !spill_worklist
  );
  coalesced_nodes := S.add v !coalesced_nodes;
  Hashtbl.replace alias v u;
  tbl_update move_list u InstrSet.empty (fun mv ->
    InstrSet.union mv (Hashtbl.find_opt move_list v |> Option.value ~default:InstrSet.empty)
  );
  S.iter (fun t ->
    add_edge t u precolored tyenv;
    decrement_degree t tyenv precolored
  ) (adjacent v);
  if (get_degree precolored u) >= max_regs u tyenv && (S.mem u !freeze_worklist) then (
    freeze_worklist := S.remove u !freeze_worklist;
    spill_worklist := S.add u !spill_worklist
  )

let conservative varset tyenv precolored =
  if S.is_empty varset then
    true
  else
    (* varsetはadjacent uとadjacent vのunionで、type(u)=type(v)なのでmax_regsはvarsetで一意なはず *)
    let sample = S.choose varset in
    let max_regs = max_regs sample tyenv in
    let k = S.fold (fun var acc ->
      if (get_degree precolored var) >= max_regs then acc + 1 else acc
    ) varset 0
    in k < max_regs

let rec get_alias var =
  if S.mem var !coalesced_nodes then
    get_alias (Hashtbl.find alias var)
  else var

let coalesce precolored tyenv =
  let (sid, instr) = InstrSet.choose !worklist_moves in
  let x, y = get_move_src_dest instr in
  let x' = get_alias x in
  let y' = get_alias y in
  let (u, v) =
    if S.mem y' precolored then (y', x') else (x', y')
  in
  worklist_moves := InstrSet.remove (sid, instr) !worklist_moves;
  if u = v then (
    coalesced_moves := InstrSet.add (sid, instr) !coalesced_moves;
    add_worklist precolored tyenv u
  ) else if (S.mem v precolored) || (AdjSet.mem (u, v) !adj_set) then (
    constrained_moves := InstrSet.add (sid, instr) !constrained_moves;
    add_worklist precolored tyenv u;
    add_worklist precolored tyenv v
  ) else if (S.mem u precolored && check_is_ok u v precolored tyenv) ||
            (not (S.mem u precolored)
             && conservative (S.union (adjacent u) (adjacent v)) tyenv precolored)
            then (
    coalesced_moves := InstrSet.add (sid, instr) !coalesced_moves;
    combine u v precolored tyenv;
    add_worklist precolored tyenv u
  ) else
    active_moves := InstrSet.add (sid, instr) !active_moves

let freeze_moves var tyenv precolored =
  InstrSet.iter (fun m ->
    let _, instr = m in
    let x, y = get_move_src_dest instr in
    let y' = get_alias y in
    let v = if y' = get_alias var then get_alias x else y' in
    active_moves := InstrSet.remove m !active_moves;
    frozen_moves := InstrSet.add m !frozen_moves;
    if (InstrSet.is_empty (node_moves v)) && (get_degree precolored v) < max_regs v tyenv then (
      freeze_worklist := S.remove v !freeze_worklist;
      simplify_worklist := v :: !simplify_worklist
    )
  ) (node_moves var)

let freeze tyenv precolored =
  let var = S.choose !freeze_worklist in
  freeze_worklist := S.remove var !freeze_worklist;
  simplify_worklist := var :: !simplify_worklist;
  freeze_moves var tyenv precolored

let spill_priority var def_map_levels use_map_levels =
  (* varが"spilltmp"から始まるものはspill変数への対応で生じた一時変数なので極力spillしない *)
  if String.starts_with ~prefix:"spilltmp" var || String.starts_with ~prefix:"callee-save" var then infinity
  else (
    let deg = float_of_int (Hashtbl.find_opt degree var |> Option.value ~default:1) in
    let lm_def = M.find_opt var def_map_levels |> Option.value ~default:LevelMap.empty in
    let lm_use = M.find_opt var use_map_levels |> Option.value ~default:LevelMap.empty in
    let sum_weighted lm =
      LevelMap.fold (fun lvl cnt acc ->
        let w = if lvl = 0 then 1.0 else 10.0 in
        acc +. (float_of_int cnt) *. w
      ) lm 0.0
    in
    let def = sum_weighted lm_def in
    let use = sum_weighted lm_use in
    (def +. use) /. deg
  )

let spill def_map_levels use_map_levels tyenv precolored =
  let target =
    S.fold (fun var acc ->
      let priority = spill_priority var def_map_levels use_map_levels in
      match acc with
      | None -> Some (var, priority)
      | Some (_, p) ->
        if priority < p then Some (var, priority) else acc
    ) !spill_worklist None
  in
  match target with
  | None -> failwith "spill_worklist is empty"
  | Some (var, _) ->
    spill_worklist := S.remove var !spill_worklist;
    simplify_worklist := var :: !simplify_worklist;
    freeze_moves var tyenv precolored

let assign_colors precolored color tyenv =
  let rec iter () =
    match !select_stack with
    | [] -> ()
    | x :: xs ->
      select_stack := xs;
      let ty = if is_reg x then get_reg_ty x else find_ty x tyenv ~prefix:"assign_colors" in
      (match ty with
      | Type.Unit -> Hashtbl.replace color x reg_zero;
      | _ ->
        let ok_colors =
          if ty = Type.Float then
            ref (S.of_list allfregs)
          else
            ref (S.of_list allregs)
        in
        let adj = Hashtbl.find_opt adj_list x |> Option.value ~default:S.empty in
        S.iter (fun w ->
          let w' = get_alias w in
          if S.mem w' !colored_nodes || S.mem w' precolored then (
            let c = Hashtbl.find_opt color w' in
            match c with
            | None -> ()
            | Some c ->
              ok_colors := S.remove c !ok_colors
          )
        ) adj;
        if S.is_empty !ok_colors then
          spilled_nodes := S.add x !spilled_nodes
        else (
          colored_nodes := S.add x !colored_nodes;
          let candidates = if ty = Type.Float then allfregs else allregs in
          let c =
            try
              List.find (fun r -> S.mem r !ok_colors) candidates
            with Not_found ->
              failwith (Printf.sprintf "No available color for %s" x)
          in
          Hashtbl.replace color x c
        ));
      iter ()
  in
  iter ();
  S.iter (fun n ->
    let n' = get_alias n in
    print_alloc "Coalesced node %s, alised to %s\n" n n';
    Hashtbl.replace color n (Hashtbl.find color n')
  ) !coalesced_nodes

let rewrite_program bb_map tyenv tyenv_init =
  let module Local = struct
    type state = {
      save_map: Id.t M.t; (* spillされた変数をキーとしその仮変数(ない場合は元の変数)を値とするmap *)
      newvar_set: S.t; (* 新たに生成された仮変数の集合 *)
      tyenv: Type.t M.t; (* 変数の型環境 *)
    }
  end in
  let open Local in
  let initial_state = {
    save_map = M.empty;
    newvar_set = S.empty;
    tyenv = tyenv;
  } in
  let process_sentence state (sid, instr) =
    let def, use = get_def_and_use instr true in
    (* Exclude global variables (provided in tyenv_init) from spilling/restore logic *)
    let is_global v = M.mem v tyenv_init in
    let def_target = S.filter (fun v -> (not (is_global v)) && S.mem v !spilled_nodes) def in
    let use_target = S.filter (fun v -> (not (is_global v)) && S.mem v !spilled_nodes) use in
    if not (S.is_empty def_target) then (
      print_alloc "Spilling def in instruction %d: " sid;
      S.iter (fun v -> print_alloc "%s " v) def_target;
      print_alloc "\n"
    );
    if not (S.is_empty use_target) then (
      print_alloc "Spilling use in instruction %d: " sid;
      S.iter (fun v -> print_alloc "%s " v) use_target;
      print_alloc "\n"
    );
    (* def pattern *)
    let instr', save_sentence, state_after_def =
      match S.choose_opt def_target with
      | None -> instr, [], state
      | Some var ->
        (match instr with
        | Subst((x, _), n) when x = var ->
          let ty = match M.find_opt var state.tyenv with
            | Some t -> t
            | None -> (
              print_alloc "rewrite_program warning: type for %s not found, defaulting to Unit\n" var;
              Type.Unit
            ) in
          (* 後に命令が続く=Substの形で挿入するためにunit型のダミー変数を挿入 *)
          let dummy_var = Id.gentmp Type.Unit in
          let Loc(exp, pos) = n in
          (match exp with
          | Mv(y) | FMv(y) ->
            (* 現在の命令をsaveに置き換え *)
            let save_target =
              match M.find_opt var state.save_map with
              | Some(v) -> v
              | None -> Id.genid "spillsave"
            in
            (* yをsave_targetとしてsaveしたことをprint *)
            (* print_alloc "save_map updated: key %s, data %s at sid %d\n" save_target y sid; *)
            let save_instr = Subst((dummy_var, Type.Unit), Loc(Save(y, save_target), pos)) in
            save_instr, [],
            {
              save_map = M.add var save_target state.save_map;
              newvar_set = S.add dummy_var state.newvar_set;
              tyenv = M.add dummy_var Type.Unit state.tyenv
            }
          | _ ->
            let newvar = Id.genid "spilltmp" in
            let save_target =
              match (M.find_opt var state.save_map) with
              | Some(v) -> v
              | None -> Id.genid "spillsave"
            in
            incr sid_counter;
            let save_instr = Subst((dummy_var, Type.Unit), Loc(Save(newvar, save_target), pos)) in
            Subst((newvar, ty), n), [(!sid_counter, save_instr)],
            {
              save_map = M.add var save_target state.save_map;
              newvar_set = S.add_list [newvar; dummy_var] state.newvar_set;
              tyenv = M.add_list2 [newvar; dummy_var] [ty; Type.Unit] state.tyenv
            })
        | _ -> failwith "not a subst instruction")
    in
    (* use pattern *)
    (* sidをprint *)
    print_alloc "Processing instruction %d for use pattern\n" sid;
    (* state.save_mapをprint *)
    M.iter (fun var saved_var ->
      print_alloc "save_map: %s -> %s\n" var saved_var
    ) state.save_map;
    let instr'', restore_sentences, final_state =
      S.fold (fun var (cur_instr, restores, state) ->
        print_alloc "Processing use of variable %s\n" var;
        let restore_target_opt = M.find_opt var state.save_map in
        match restore_target_opt with
            | None -> (
            if M.mem var tyenv_init then (
              (* global: skip restore without warning *)
              (cur_instr, restores, state)
            ) else (
              print_alloc "rewrite_program warning: no save_map entry for %s, skipping restore\n" var;
              (cur_instr, restores, state)
            )
          )
        | Some restore_target ->
        match cur_instr with
        | Subst((x, ty), Loc(Mv(y), pos))
        | Subst((x, ty), Loc(FMv(y), pos)) when y = var ->
          (* 現在の命令をrestoreに置き換え *)
          let restore_instr = Subst((x, ty), Loc(Restore(restore_target), pos)) in
          restore_instr, restores,
          {
            save_map = state.save_map;
            newvar_set = state.newvar_set;
            tyenv = state.tyenv
          }
        | _ ->
          let pos =
            match cur_instr with
            | Subst(_, Loc(_, pos)) -> pos
            | Basic(Loc(_, pos)) -> pos
            | _ -> Pos.make_dummy_pos ()
          in
          let ty = match M.find_opt var state.tyenv with
            | Some t -> t
            | None -> (
              print_alloc "rewrite_program warning: type for %s not found when restoring, defaulting to Unit\n" var;
              Type.Unit
            ) in
          let newvar = Id.gentmp ty in
          (* print_alloc "Inserting restore for %s as %s\n" var newvar; *)
          incr sid_counter;
          let restore_instr = Subst((newvar, ty), Loc(Restore(restore_target), pos)) in
          let use_subst = M.add var newvar M.empty in
          subst_instr use_subst false cur_instr,
          (!sid_counter, restore_instr) :: restores,
          {
            save_map = state.save_map;
            newvar_set = S.add newvar state.newvar_set;
            tyenv = M.add newvar ty state.tyenv
          }
      ) use_target (instr', [], state_after_def)
    in
    (final_state, restore_sentences @ ((sid, instr'') :: save_sentence))
  in
  let bb_map', state = BlockMap.fold (fun key block (bb_map', state) ->
    let next_state, new_sentences =
      List.fold_left_map (fun cur_state sentence ->
        let sid, instr = sentence in
        (* let instr' = subst_instr cur_state.save_map true instr in *)
        process_sentence cur_state (sid, instr)
      ) state block.sentences
    in
    (* state.save_mapをprint *)
    (* M.iter (fun var saved_var ->
      print_alloc "In block %d, variable %s is saved in %s\n" key var saved_var
    ) state.save_map; *)
    let updated_block =
      BlockMap.add key { block with sentences = List.flatten new_sentences } bb_map'
    in (updated_block, next_state)
  ) bb_map (BlockMap.empty, initial_state)
  in
  spilled_nodes := S.empty;
  let initial = S.union !colored_nodes (S.union (!coalesced_nodes) state.newvar_set) in
  colored_nodes := S.empty;
  coalesced_nodes := S.empty;
  (bb_map', state.tyenv, S.to_list initial)

let get_color bb_map cfg ret_ty name tyenv_init =
  reset ();
  let precolored = Array.concat [regs; fregs] |> Array.to_list |> List.append special_regs |> S.of_list in
  let initial, tyenv =
    BlockMap.fold (fun _ block (list, env) ->
      List.fold_left (fun (list, env) (_, instr) ->
        match instr with
        | Subst((x, ty), _) ->
          (if is_reg x then (list, env)
          else (x :: list, if M.mem x env then env else M.add x ty env))
        | _ -> (list, env)
      ) (list, env) block.sentences
    ) bb_map ([], M.empty)
  in
  (* merge provided initial tyenv (globals) into tyenv if absent *)
  let tyenv = M.fold (fun k v acc -> if M.mem k acc then acc else M.add k v acc) tyenv_init tyenv in
  let initialize_color () =
    let color = Hashtbl.create 256 in
    Array.iter (fun r -> Hashtbl.replace color r r) regs;
    Array.iter (fun r -> Hashtbl.replace color r r) fregs;
    List.iter (fun r -> Hashtbl.replace color r r) special_regs;
    color
  in
  let color = initialize_color () in
  let rec iter precolored color bb_map tyenv initial =
    (* print_alloc "initial_nodes:\n";
    List.iter (fun n ->
      if is_reg n then print_alloc "  %s\n" n
    ) initial; *)
    let live_map = live_analysis bb_map cfg ret_ty true in
    print_live_map live_map (Id.L(""));
    let def_map_levels, use_map_levels =
      try
        build precolored bb_map live_map tyenv
      with e ->
        Failure (Printf.sprintf "build failed: %s" (Printexc.to_string e)) |> raise
    in
    (* Print def/use maps per loop level for debugging *)
    print_alloc "Def map levels:\n";
    M.iter (fun var lm ->
      LevelMap.iter (fun lvl cnt ->
        print_alloc "  %s level %d: %d\n" var lvl cnt
      ) lm
    ) def_map_levels;
    print_alloc "Use map levels:\n";
    M.iter (fun var lm ->
      LevelMap.iter (fun lvl cnt ->
        print_alloc "  %s level %d: %d\n" var lvl cnt
      ) lm
    ) use_map_levels;
    (* adjsetをprint *)
    print_alloc "Adjacency Set:\n";
    AdjSet.iter (fun (u, v) ->
      print_alloc "  %s -- %s\n" u v
    ) !adj_set;
    (try
      make_worklist initial tyenv precolored
    with e ->
      Failure (Printf.sprintf "make_worklist failed: %s" (Printexc.to_string e)) |> raise);
    let error = ref "" in
    let rec loop () =
      if !simplify_worklist <> [] then (
        (* print_alloc "Simplify phase\n"; *)
        try
          simplify tyenv precolored;
          (* simplify worklistをprint *)
          (* print_alloc "simplify worklist:\n";
          List.iter (fun n ->
            print_alloc "  %s\n" n
          ) !simplify_worklist; *)
          (* select stackをprint *)
          (* print_alloc "Select Stack after simplify:\n";
          List.iter (fun n ->
            print_alloc "  %s\n" n
          ) !select_stack; *)
          loop ()
        with e ->
          error := "simplify failed: " ^ Printexc.to_string e; ()
      ) else if not (InstrSet.is_empty !worklist_moves) then (
        (* print_alloc "Coalesce phase\n"; *)
        try
          coalesce precolored tyenv;
          (* simplify worklistをprint *)
          (* print_alloc "simplify worklist after coalesce:\n";
          List.iter (fun n ->
            print_alloc "  %s\n" n
          ) !simplify_worklist; *)
          loop ()
        with e ->
          error := "coalesce failed: " ^ Printexc.to_string e; ()
      ) else if not (S.is_empty !freeze_worklist) then (
        (* print_alloc "Freeze phase\n"; *)
        try
          freeze tyenv precolored; loop ()
        with e ->
          error := "freeze failed: " ^ Printexc.to_string e; ()
      ) else if not (S.is_empty !spill_worklist) then (
        (* print_alloc "Spill phase\n"; *)
        (* spill worklistをprint *)
        (* print_alloc "spill worklist:\n";
        S.iter (fun n ->
          print_alloc "  %s\n" n
        ) !spill_worklist; *)
        try
          spill def_map_levels use_map_levels tyenv precolored; loop ()
        with e ->
          error := "spill failed: " ^ Printexc.to_string e; ()
      ) else (
        ()
      )
    in
    loop ();
    if !error <> "" then
      raise (Failure !error);
    (try
      assign_colors precolored color tyenv;
    with e ->
      Failure (Printf.sprintf "assign_colors failed: %s" (Printexc.to_string e)) |> raise);
    if not (S.is_empty !spilled_nodes) then (
      (* print_alloc "Colored Nodes:\n";
      S.iter (fun n ->
        print_alloc "  %s\n" n
      ) !colored_nodes;
      print_alloc "Coalesced Nodes:\n";
      S.iter (fun n ->
        print_alloc "  %s\n" n
      ) !coalesced_nodes; *)
      print_alloc "Spilled Nodes:\n";
      S.iter (fun n ->
        print_alloc "  %s\n" n
      ) !spilled_nodes;
      let bb_map', tyenv', initial' =
        try
          rewrite_program bb_map tyenv tyenv_init
        with e ->
          Failure (Printf.sprintf "rewrite_program failed: %s" (Printexc.to_string e)) |> raise
      in
      print_alloc "Rewritten Basic Block Map(%s):\n%s\n" name (display_blockmap bb_map');
      let color' = initialize_color () in
      reset ();
      iter precolored color' bb_map' tyenv' initial'
    ) else
      (bb_map, color)
  in
  iter precolored color bb_map tyenv initial

let coloring bb_map cfg ret_ty name tyenv_init =
  let bb_map', color = get_color bb_map cfg ret_ty name tyenv_init in
  let subst_map =
    Hashtbl.fold (fun var c acc ->
      if not (is_reg var) then
      M.add var c acc
      else acc
    ) color M.empty
  in
  let bb_map'' = BlockMap.map (fun block ->
    let new_sentences = List.map (fun (sid, instr) ->
      (sid, subst_instr subst_map true instr)
    ) block.sentences in
    { block with sentences = new_sentences }
  ) bb_map' in
  bb_map''