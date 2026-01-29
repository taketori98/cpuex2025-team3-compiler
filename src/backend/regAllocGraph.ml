open Asm
open BasicBlock
open Utility

(* call前後の変数・レジスタ間の移動 *)
let rec insert_reg_moves t =
  let node =
    match t with
    | Let(_, node', _) -> node'
    | Ans(node') -> node'
  in
  let Loc(exp, pos_start, pos_end) = node in
  let wrap exp =
    (* 現在の再帰ではAns(node)とLet(_, node, _)のnodeに対して変換を行っている *)
    let new_node = Loc(exp, pos_start, pos_end) in
    match t with
    | Ans(_) -> Ans(new_node)
    | Let(xt, _, t') -> Let(xt, new_node, insert_reg_moves t')
  in
  (* call後にレジスタに格納された返り値を適切な変数にmove *)
  let move_return_val_from_reg t =
    match t with
    | Ans(node) -> Ans(node)
    | Let((x, ty), node, t') ->
      match ty with
      | Type.Unit -> Let((x, ty), node, insert_reg_moves t')
      | Type.Float ->
        Let((reg_freturn, Type.Float), node, Let((x, ty), make_node (FMr(reg_freturn)), insert_reg_moves t'))
      | _ ->
        Let((reg_return, Type.Int), node, Let((x, ty), make_node (Mr(reg_return)), insert_reg_moves t'))
  in
  (* call前に関数の引数となる変数たちを適切なレジスタにmove *)
  let move_arg_to_reg regs args ty mv_func acc_t =
    try
      let _, result = List.fold_left (fun (i, acc) target ->
        (if ty = Type.Int && i = Array.length regs - 1 then
          raise (Invalid_argument "reg_cl cannot be used")
        else
          (i + 1, Let((regs.(i), ty), make_node (mv_func(target)), acc))
        )
      ) (0, acc_t) (List.rev args)
      in result
    with Invalid_argument _ ->
      (* 引数が多すぎた場合 *)
      let msg = if ty = Type.Float then "float" else "integer" in
      failwith ("insert_arg_move: too many " ^ msg ^ " arguments")
  in
  match exp with
  | IfEq(x, y', t1, t2) -> wrap (IfEq(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | IfLE(x, y', t1, t2) -> wrap (IfLE(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | IfGE(x, y', t1, t2) -> wrap (IfGE(x, y', insert_reg_moves t1, insert_reg_moves t2))
  | CallDir(_, ys, zs) ->
    move_return_val_from_reg t
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | CallCls(x, ys, zs) ->
    (* xをreg_clへ *)
    Let((reg_cl, Type.Int), make_node (Mr(x)), move_return_val_from_reg t)
    |> move_arg_to_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_to_reg arg_fregs zs Type.Float (fun x -> FMr(x))
  | e -> wrap e

(* 関数呼び出し直後・末尾の処理 *)
let insert_reg_moves_fun { name = Id.L(x); args = ys; fargs = zs; body = t; ret = ty } =
  let t' = insert_reg_moves t in
  (* レジスタから関数の仮引数へmove *)
  let rec move_arg_from_reg regs args ty mv_func acc_t =
    let _, result = List.fold_left (fun (i, acc) target ->
      (i + 1, Let((target, ty), make_node (mv_func(regs.(i))), acc))
    ) (0, acc_t) (List.rev args)
    in result
  in
  (* callee-save registerたちを仮変数に退避 *)
  let rec move_store regs ty mv_func acc_t =
    List.fold_left (fun (acc_list, acc_t) reg ->
      let temp = Id.genid "save" in
      ((temp, reg) :: acc_list,
      Let((temp, ty), make_node (mv_func(reg)), acc_t))
    ) ([], acc_t) (Array.to_list regs)
  in
  let store_list, (fstore_list, t'') =
    t'
    |> move_arg_from_reg [|reg_cl|] [x] Type.Int (fun x -> Mr(x))
    |> move_arg_from_reg arg_regs ys Type.Int (fun x -> Mr(x))
    |> move_arg_from_reg arg_fregs zs Type.Float (fun x -> FMr(x))
    |> move_store saved_regs Type.Int (fun x -> Mr(x))
    |> (fun (list, acc_t) ->
       (list, move_store saved_fregs Type.Float (fun x -> FMr(x)) acc_t))
  in
  (* 関数末尾の処理 *)
  let rec move_ret t =
    match t with
    | Let(xt, node, t_next) ->
      Let(xt, node, move_ret t_next)
    | Ans(node) ->
      let Loc(exp, pos_start, pos_end) = node in
      match exp with
      | IfEq(x, y, t1, t2) | IfLE(x, y, t1, t2) | IfGE(x, y, t1, t2) as e ->
        let t1' = move_ret t1 in
        let t2' = move_ret t2 in
        let new_node =
          match e with
          | IfEq(_, _, _, _) -> IfEq(x, y, t1', t2')
          | IfLE(_, _, _, _) -> IfLE(x, y, t1', t2')
          | IfGE(_, _, _, _) -> IfGE(x, y, t1', t2')
          | _ -> failwith "unreachable"
        in
        Ans(Loc(new_node, pos_start, pos_end))
      | _ ->
        (* 返り値を適切なレジスタに格納 *)
        let move_return_val node =
          match ty with
          | Type.Unit -> Ans(node)
          | Type.Float -> Let((reg_freturn, Type.Float), node, Ans(make_node Nop))
          | _ -> Let((reg_return, Type.Int), node, Ans(make_node Nop))
        in
        (* callee-save registerを仮変数から復元 *)
        let rec move_restore store_list ty mv_func node =
          List.fold_left (fun acc (temp, reg) ->
            Let((reg, ty), make_node (mv_func(temp)), acc)
          ) node store_list
        in
        move_return_val node
        |> move_restore store_list Type.Int (fun x -> Mr(x))
        |> move_restore fstore_list Type.Float (fun x -> FMr(x))
  in
  { name = Id.L(x); args = ys; fargs = zs; body = move_ret t''; ret = ty }

let get_def_and_use instr =
  let def, use =
    let non_branch_result subst_target_list n =
      let Loc(exp, _, _) = n in
      match exp with
      | CallCls(x, ys, zs) ->
        let arg = List.mapi (fun i _ -> arg_regs.(i)) (x :: ys) in
        let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
        (* xはa0/fa0:caller-save registerであるはずなので明示的にdefに入れなくて良い。CallDirも同様 *)
        (all_caller_save_regs @ all_caller_save_fregs, reg_cl :: (arg @ farg))
      | CallDir(_, ys, zs) ->
        let arg = List.mapi (fun i _ -> arg_regs.(i)) ys in
        let farg = List.mapi (fun i _ -> arg_fregs.(i)) zs in
        (all_caller_save_regs @ all_caller_save_fregs, arg @ farg)
      | _ ->
        (subst_target_list, fv_node n)
    in
    match instr with
    | Subst((x, _), n) ->
      non_branch_result [x] n
    | Branch(_, x, y) ->
      ([], [x; y])
    | Basic(n) ->
      non_branch_result [] n
  in (S.of_list def, S.of_list use)

(* 各ブロックの(gen, kill) *)
let get_gen_and_kill bb_map =
  BlockMap.map (fun block ->
    List.fold_right (fun (_, instr) (gen_set, kill_set) ->
      let current_kill, current_gen = get_def_and_use instr in
      let gen_set' = S.union current_gen (S.diff gen_set current_kill) in
      let kill_set' = S.union current_kill kill_set in
      (gen_set', kill_set')
    ) block.sentences (S.empty, S.empty)
  ) bb_map

module CFG_dfs = Graph.Traverse.Dfs(CFG)

let reverse_quasi_sort g =
  let order = ref [] in
  let add v = order := v :: !order in
  CFG_dfs.postfix add g;
  List.rev !order

let live_analysis g bb_map ret_ty =
  let gen_kill_map = get_gen_and_kill bb_map in
  let gen_kill_map' =
    match ret_ty with
    | Type.Unit -> gen_kill_map
    | Type.Float -> BlockMap.add max_int (S.singleton reg_freturn, S.empty) gen_kill_map
    | _ -> BlockMap.add max_int (S.singleton reg_return, S.empty) gen_kill_map
  in
  let in_map = BlockMap.empty in
  let worklist = reverse_quasi_sort g in
  let get_live_out block in_map =
    match block.succ with
    | Some succs ->
      List.fold_left (fun acc succ ->
        let succ_in = BlockMap.find_opt succ in_map |> Option.value ~default:S.empty in
        S.union acc succ_in
      ) S.empty succs
    | None -> S.empty
  in
  let rec iter worklist in_map =
    match worklist with
    | [] -> in_map
    | x :: xs ->
      let block = BlockMap.find x bb_map in
      let old_in = BlockMap.find_opt x in_map |> Option.value ~default:S.empty in
      let out = get_live_out block in_map in
      let (gen_set, kill_set) = BlockMap.find x gen_kill_map' in
      let new_in = S.union gen_set (S.diff out kill_set) in
      let in_map' = BlockMap.add x new_in in_map in
      if S.equal old_in new_in then
        iter xs in_map
      else
        let new_target =
          match block.pred with
          | Some preds -> List.fold_left (fun acc pred ->
              if List.mem pred xs then acc else pred :: acc
            ) [] preds
          | None -> []
        in
        iter (xs @ new_target) in_map'
  in
  let in_map' = iter worklist in_map in
  BlockMap.map (fun block ->
    get_live_out block in_map'
  ) bb_map

let print_live_map live_map label =
  let Id.L(x) = label in
  Printf.eprintf "Live Variable Map (%s):\n" (x);
  BlockMap.iter (fun bid varset ->
    let vars = S.elements varset in
    let vars_str = String.concat ", " vars in
    Printf.eprintf "  Block %d: {%s}\n" bid vars_str
  ) live_map

let get_move_src_dest instr =
  match instr with
  | Subst((x, _), n) ->
    let Loc(exp, _, _) = n in
    (match exp with
    | Mr(y) | FMr(y) -> (x, y)
    | _ -> failwith "not a move instruction")
  | _ -> failwith "not a move instruction"

let is_move_instr instr =
  try
    let _ = get_move_src_dest instr in
    true
  with Failure _ ->
    false

(* 以下グラフ彩色本体 *)
let get_initial_and_tyenv bb_map =
  BlockMap.fold (fun _ block (list, env) ->
    List.fold_left (fun (list, env) (_, instr) ->
      match instr with
      | Subst((x, ty), _) ->
        (x :: list ,if M.mem x env then env else M.add x ty env)
      | _ -> (list, env)
    ) (list, env) block.sentences
  ) bb_map ([], M.empty)

let max_regs var varenv =
  let ty = M.find var varenv in
  match ty with
  | Type.Unit -> 0
  | Type.Float -> Array.length fregs
  | _ -> Array.length regs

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

let adj_list : (Id.t, S.t) Hashtbl.t = Hashtbl.create 256
let degree : (Id.t, int) Hashtbl.t = Hashtbl.create 256
let worklist_moves : InstrSet.t ref = ref InstrSet.empty
let move_list : (Id.t, InstrSet.t) Hashtbl.t = Hashtbl.create 256
let adj_set : AdjSet.t ref = ref AdjSet.empty
let simplify_worklist : Id.t list ref = ref []
let freeze_worklist : S.t ref = ref S.empty
let spill_worklist : S.t ref = ref S.empty
let worklist_moves : InstrSet.t ref = ref InstrSet.empty
let active_moves : InstrSet.t ref = ref InstrSet.empty
let coalesced_moves : InstrSet.t ref = ref InstrSet.empty
let constrained_moves : InstrSet.t ref = ref InstrSet.empty
let frozen_moves : InstrSet.t ref = ref InstrSet.empty
let spilled_nodes : S.t ref = ref S.empty
let coalesced_nodes : S.t ref = ref S.empty
let colored_nodes : S.t ref = ref S.empty
let select_stack : Id.t list ref = ref []
let alias : (Id.t, Id.t) Hashtbl.t = Hashtbl.create 256

let add_edge u v precolored varenv =
  let u_ty = M.find u varenv in
  let v_ty = M.find v varenv in
  if not (AdjSet.mem (u, v) !adj_set) && not (u = v) && u_ty = v_ty then
    adj_set := AdjSet.add (u, v) (AdjSet.add (v, u) !adj_set);
    let update_node u v =
      if not (S.mem u precolored) then (
        tbl_update adj_list u (fun s -> S.add v s);
        tbl_update degree u (fun n -> n + 1)
      )
    in
    update_node u v;
    update_node v u

let build precolored bb_map live_map varenv =
  BlockMap.fold (fun bid block (def_map, use_map) ->
    let live = ref (BlockMap.find bid live_map) in
    List.fold_left (fun (def_map, use_map) (sid, instr) ->
      let def, use = get_def_and_use instr in
      if is_move_instr instr then
        live := S.diff !live use;
        let target = S.union def use in
        S.iter (fun var ->
          tbl_update move_list var (fun sentence -> InstrSet.add (sid, instr) sentence)
        ) target;
        worklist_moves := InstrSet.add (sid, instr) !worklist_moves;
      live := S.union !live def;
      S.iter (fun d ->
        S.iter (fun l ->
          add_edge l d precolored varenv
        ) !live;
      ) def;
      live := S.union use (S.diff !live def);
      (* 各変数のdef, useを更新 *)
      (S.fold (fun d acc -> M.safe_counter_incr d acc) def def_map,
      S.fold (fun u acc -> M.safe_counter_incr u acc) use use_map)
    ) (def_map, use_map) (List.rev block.sentences)
  ) bb_map (M.empty, M.empty)

let node_moves var =
  let moves = Hashtbl.find move_list var in
  InstrSet.inter moves (InstrSet.union !active_moves !worklist_moves)

let move_related var =
  not (InstrSet.is_empty (node_moves var))

let make_worklist initial varenv =
  List.iter (fun v ->
    if (Hashtbl.find degree v) >= max_regs v varenv then
      spill_worklist := S.add v !spill_worklist
    else if move_related v then
      freeze_worklist := S.add v !freeze_worklist
    else
      simplify_worklist := v :: !simplify_worklist
  ) initial

let adjacent var =
  let adj = Hashtbl.find adj_list var in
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

let decrement_degree m varenv =
  let d = Hashtbl.find degree m in
  Hashtbl.replace degree m (d - 1);
  if d = max_regs m varenv then
    enable_moves (S.add m (adjacent m));
    spill_worklist := S.remove m !spill_worklist;
    if move_related m then
      freeze_worklist := S.add m !freeze_worklist
    else
      simplify_worklist := m :: !simplify_worklist

let simplify varenv =
  match (!simplify_worklist) with
  | [] -> failwith "simplify_worklist is empty"
  | x :: xs ->
    simplify_worklist := xs;
    select_stack := x :: !select_stack;
    S.iter (fun m ->
      decrement_degree m varenv
    ) (adjacent x)

let add_worklist precolored varenv var =
  if (S.mem var precolored) && (not (move_related var)) && (Hashtbl.find degree var) < max_regs var varenv then
    freeze_worklist := S.remove var !freeze_worklist;
    simplify_worklist := var :: !simplify_worklist

let ok t r precolored varenv =
  ((Hashtbl.find degree t) < max_regs t varenv) ||
  (S.mem t precolored) || (AdjSet.mem (t, r) !adj_set)

let check_is_ok u v precolord varenv =
  S.for_all (fun t ->
    ok t u precolord varenv
  ) (adjacent v)

let combine u v precolored varenv =
  if (S.mem v !freeze_worklist) then (
    freeze_worklist := S.remove v !freeze_worklist
  ) else (
    spill_worklist := S.remove v !spill_worklist
  );
  coalesced_nodes := S.add v !coalesced_nodes;
  Hashtbl.replace alias v u;
  tbl_update move_list u (fun mv -> InstrSet.union mv (Hashtbl.find move_list v));
  S.iter (fun t ->
    add_edge t u precolored varenv;
    decrement_degree t varenv
  ) (adjacent v);
  if (Hashtbl.find degree u) >= max_regs u varenv && (S.mem u !freeze_worklist) then
    freeze_worklist := S.remove u !freeze_worklist;
    spill_worklist := S.add u !spill_worklist

let conservative varset varenv =
  (* varsetはadjacent uとadjacent vのunionで、type(u)=type(v)なのでmax_regsはvarsetで一意なはず *)
  let max_regs = max_regs (S.choose varset) varenv in
  let k = S.fold (fun var acc ->
    if (Hashtbl.find degree var) >= max_regs then acc + 1 else acc
  ) varset 0
  in k < max_regs

let rec get_alias var =
  if S.mem var !coalesced_nodes then
    get_alias (Hashtbl.find alias var)
  else var

let coalesce precolored varenv =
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
    add_worklist precolored varenv u
  ) else if (S.mem v precolored) || (AdjSet.mem (u, v) !adj_set) then (
    constrained_moves := InstrSet.add (sid, instr) !constrained_moves;
    add_worklist precolored varenv u;
    add_worklist precolored varenv v
  ) else if (S.mem u precolored && check_is_ok u v precolored varenv) ||
            (not (S.mem u precolored) && conservative (S.union (adjacent u) (adjacent v)) varenv) then (
    coalesced_moves := InstrSet.add (sid, instr) !coalesced_moves;
    combine u v precolored varenv;
    add_worklist precolored varenv u
  ) else
    active_moves := InstrSet.add (sid, instr) !active_moves

let freeze_moves var varenv =
  InstrSet.iter (fun m ->
    let _, instr = m in
    let x, y = get_move_src_dest instr in
    let y' = get_alias y in
    let v = if y' = get_alias var then get_alias x else y' in
    active_moves := InstrSet.remove m !active_moves;
    frozen_moves := InstrSet.add m !frozen_moves;
    if (InstrSet.is_empty (node_moves v)) && (Hashtbl.find degree v) < max_regs v varenv then (
      freeze_worklist := S.remove v !freeze_worklist;
      simplify_worklist := v :: !simplify_worklist
    )
  ) (node_moves var)

let freeze varenv =
  let var = S.choose !freeze_worklist in
  freeze_worklist := S.remove var !freeze_worklist;
  simplify_worklist := var :: !simplify_worklist;
  freeze_moves var varenv

let spill_priority var def_map use_map =
  let deg = float_of_int (Hashtbl.find degree var) in
  let def = M.find_opt var def_map |> Option.value ~default:0 |> float_of_int in
  let use = M.find_opt var use_map |> Option.value ~default:0 |> float_of_int in
  (def +. use) /. deg

let spill def_map use_map varenv =
  let target =
    S.fold (fun var acc ->
      let priority = spill_priority var def_map use_map in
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
    freeze_moves var varenv

let assign_color precolored color varenv =
  let rec iter () =
    match !select_stack with
    | [] -> ()
    | x :: xs ->
      select_stack := xs;
      let ty = M.find x varenv in
      match ty with
      | Type.Unit -> Hashtbl.replace color x reg_zero;
      | _ ->
        let ok_colors =
          if ty = Type.Float then
            ref (S.of_list (Array.to_list fregs))
          else
            ref (S.of_list (Array.to_list regs))
        in
        let adj = Hashtbl.find adj_list x in
        S.iter (fun w ->
          let w' = get_alias w in
          if S.mem w' !colored_nodes || S.mem w' precolored then
            let c = Hashtbl.find color w' in
            ok_colors := S.remove c !ok_colors
        ) adj;
        if S.is_empty !ok_colors then
          spilled_nodes := S.add x !spilled_nodes
        else (
          colored_nodes := S.add x !colored_nodes;
          let c = S.choose !ok_colors in
          Hashtbl.replace color x c
        );
      iter ()
  in
  iter ();
  S.iter (fun n ->
    let n' = get_alias n in
    Hashtbl.replace color n (Hashtbl.find color n')
  ) !coalesced_nodes

let rewrite_program bb_map varenv =
  let module Local = struct
    type state = {
      subst_map: (Id.t * Type.t) M.t;
      newvar_set: S.t;
      varenv: Type.t M.t;
    }
  end in
  let open Local in
  let initial_state = {
    subst_map = M.empty;
    newvar_set = S.empty;
    varenv = varenv;
  } in
  let process_sentence state (sid, instr) =
    let def, use = get_def_and_use instr in
    let def_target = S.inter def !spilled_nodes in
    let use_target = S.inter use !spilled_nodes in
    (* def pattern *)
    let instr', save_sentence, state_after_def =
      match S.choose_opt def_target with
      | None -> instr, [], state
      | Some var ->
        let ty = M.find var state.varenv in
        let newvar = Id.gentmp ty in
        match instr with
        | Subst((x, _), n) when x = var ->
          let Loc(_, pos_start, pos_end) = n in
          incr sid_counter;
          let save_instr = Basic(Loc(Save(newvar, newvar), pos_start, pos_end)) in
          Subst((newvar, ty), n), [(!sid_counter, save_instr)],
          {
            subst_map = M.add var (newvar, ty) state.subst_map;
            newvar_set = S.add newvar state.newvar_set;
            varenv = M.add newvar ty state.varenv
          }
        | _ -> failwith "not a move instruction"
    in
    (* use pattern *)
    let instr'', restore_sentences, final_state =
      S.fold (fun var (cur_instr, restores, state) ->
        let ty = M.find var state.varenv in
        let newvar = Id.gentmp ty in
        let restore_target, _ = M.find var state.subst_map in
        incr sid_counter;
        (* 本来は適切なposを入れるべきだがpos周りが未整備なので一旦dummyで *)
        let restore_instr = Subst((newvar, ty), make_node (Restore(restore_target))) in
        let use_subst = M.add var newvar M.empty in
        subst_instr use_subst true cur_instr,
        (!sid_counter, restore_instr) :: restores,
        {
          subst_map = state.subst_map;
          newvar_set = S.add newvar state.newvar_set;
          varenv = M.add newvar ty state.varenv
        }
      ) use_target (instr', [], state_after_def)
    in
    (final_state, restore_sentences @ ((sid, instr'') :: save_sentence))
  in
  let bb_map', state = BlockMap.fold (fun key block (bb_map', state) ->
    let next_state, new_sentences =
      List.fold_left_map (fun cur_state sentence ->
        process_sentence cur_state sentence
      ) state block.sentences
    in
    let updated_block =
      BlockMap.add key { block with sentences = List.flatten new_sentences } bb_map'
    in (updated_block, next_state)
  ) bb_map (BlockMap.empty, initial_state)
  in
  spilled_nodes := S.empty;
  let initial = S.union !colored_nodes (S.union (!coalesced_nodes) state.newvar_set) in
  colored_nodes := S.empty;
  coalesced_nodes := S.empty;
  (bb_map', state.varenv, initial)

let h fundef =
  let { name = l; args = xs; fargs = ys; body = t; ret = ty } = insert_reg_moves_fun fundef in
  let bb_map = build_basic_block t l in
  let cfg, bb_map' = make_cfg bb_map in
  let live_map = live_analysis cfg bb_map' ty in
  print_live_map live_map l;
  bb_map'

let f (Prog(data, fundefs, e)) =
  let fundef_blocks = List.map h fundefs in
  let main_blocks = build_basic_block (insert_reg_moves e) (Id.L("main")) in
  let cfg, main_blocks' = make_cfg main_blocks in
  let live_map = live_analysis cfg main_blocks' Type.Unit in
  print_live_map live_map (Id.L("main"));
  (data, fundef_blocks, main_blocks')