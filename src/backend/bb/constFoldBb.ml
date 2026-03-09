open Asm
open BasicBlock
open ReachDefAnalysis
open Utility
open SimmCommon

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

let constfolder globs bb_map data =
  (* branch命令が常に真/偽の場合は片方を削除 *)
  let branch_simplify bb_map =
    BlockMap.fold (fun bid block acc ->
      let local_consts =
        List.fold_left (fun m (_, instr) ->
          match instr with
          | Subst((v, _), Loc(Li(i), _)) -> M.add v (VInt i) m
          | _ -> m
        ) M.empty block.sentences
      in
      let sentences', succ' =
        List.fold_left (fun (sent_acc, succ_acc) (sid, instr) ->
          match instr with
          | Branch(cond, x, y) ->
            (match block.succ with
            | Some succs ->
              if List.length succs <> 2 then failwith (Printf.sprintf "constFoldBb: expected 2 successors for branch in block %d" bid);
              let v_x = M.find_opt x local_consts in
              let v_y = M.find_opt y local_consts in
              (match v_x, v_y with
              | Some (VInt i), Some (VInt j) ->
                let cond_true =
                  match cond with
                  | Eq -> i = j
                  | GE -> i >= j
                  | LE -> i <= j
                in
                let chosen = if cond_true then List.hd succs else List.nth succs 1 in
                ((sid, Basic(make_dummy_node Nop)) :: sent_acc, Some [chosen])
              | _ -> ((sid, instr) :: sent_acc, succ_acc)
              )
            | None -> failwith (Printf.sprintf "constFoldBb: branch in block %d has no succ" bid)
            )
          | _ -> ((sid, instr) :: sent_acc, succ_acc)
        ) ([], None) block.sentences
      in
      let sentences'' = List.rev sentences' in
      let new_block = { block with sentences = sentences''; succ = (match succ' with Some s -> Some s | None -> block.succ) } in
      BlockMap.add bid new_block acc
    ) bb_map BlockMap.empty
  in
  let bb_map_after_branch = branch_simplify bb_map in
  let cfg', bb_map' = rebuild_cfg bb_map_after_branch in
  let const_def_s = get_all_const_def_s bb_map' in
  let _, reach_map, uses_map = get_sentence_reach_and_uses bb_map' cfg' in
  let sid_to_bid_init =
    BlockMap.fold (fun bid block acc ->
      List.fold_left (fun acc (sid, instr) -> SidMap.add sid (bid, instr) acc) acc block.sentences
    ) bb_map' SidMap.empty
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
    match List.find_opt (fun (Id.L(l), _) -> l = lbl) data with
    | Some (_, v) -> Some v
    | None -> (
      match List.find_opt (fun g -> g.gname = lbl) globs with
      | Some g -> (match g.ginit with GFloat f -> Some f | _ -> None)
      | None -> None)
  in
  let find_label_of_float f =
    match List.find_opt (fun (_, v) -> v = f) data with
    | Some (Id.L(l), _) -> Some l
    | None -> (
      match List.find_opt (fun g -> match g.ginit with GFloat v -> v = f | _ -> false) globs with
      | Some g -> Some g.gname
      | None -> None)
  in
  let rec iter worklist bb_map sidmap env =
    match worklist with
    | [] -> cfg', bb_map
    | (sid, def_var) :: rest ->
      let use_map = SidMap.find_opt sid uses_map |> Option.value ~default:SidSet.empty in
      let worklist_after, bb_map_after, new_env =
        SidSet.fold (fun use_sid (acc_list, bb_acc, env_acc) ->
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
                | Subst((v, _), Loc(e, _)) when v = def_var -> (
                  match e with
                  | Li(i) -> (Some (VInt i)) :: cs
                  | FLi(Id.L(l)) -> (
                    match find_float_in_data l with
                    | Some f -> (Some (VFloat f)) :: cs
                    | None -> (None) :: cs)
                  | _ -> (None) :: cs)
                | _ -> (None) :: cs)
            ) reach []
          in
          if List.exists (function None -> true | _ -> false) consts then
            (* 定義文がない *)
            (acc_list, bb_acc, env_acc)
          else
            let const_vals = List.map (function Some x -> x | None -> assert false) consts in
            let all_same =
              match const_vals with
              | [] -> false
              | hd :: tl -> List.for_all (fun v -> v = hd) tl
            in
            if not all_same then
              (* 定義文で定義している値が異なる場合: IfEqなどには使えるが一旦何もしない *)
              (acc_list, bb_acc, env_acc)
            else
              let same_const = List.hd const_vals in
              match find_sentence_in_sidmap sidmap use_sid with
              | None -> (acc_list, bb_acc, env_acc)
              | Some (bid, instr) ->
                let env_acc' = M.add def_var same_const env_acc in
                let is_replaced, new_instr = (
                  let converter_exp make_instr exp =
                    let converter op_constr calc_constr x y' is_commutative =
                      let x_val = M.find_opt x env_acc' in
                      let y_val =
                        match y' with
                        | C(j) -> Some (VInt j)
                        | V(y) -> M.find_opt y env_acc'
                      in
                      let is_replaced, new_exp =
                        (match x_val, y_val with
                        | Some (VInt i), Some (VInt j) -> (true, Li(calc_constr i j))
                        | Some (VInt i), None when is_commutative ->
                          let y_var =
                            match y' with
                            | V(y) -> y
                            | _ -> assert false
                          in
                          (true, op_constr y_var (C(i)))
                        | None, Some (VInt j) when in_simm_range j -> (true, op_constr x (C(j)))
                        | Some (VFloat _), _ | _, Some (VFloat _) -> failwith "constFoldBb: expected int but float found"
                        | _ -> (false, op_constr x y'))
                      in is_replaced, make_instr new_exp
                    in
                    let converter_lw_and_sw op_constr y' =
                      let y_val =
                        match y' with
                        | C(j) -> Some (VInt j)
                        | V(y) -> M.find_opt y env_acc'
                      in
                      match y_val with
                      | Some (VInt i) when in_simm_range i -> (true, make_instr (op_constr (C(i))))
                      | Some (VFloat _) -> failwith "constFoldBb: expected int but float found"
                      | _ -> (false, instr)
                    in
                    (match same_const with
                    | VInt i ->
                      (match exp with
                      | Add(x, y') -> converter (fun x y' -> Add(x, y')) (fun i j -> i + j) x y' true
                      | Sub(x, y') -> converter (fun x y' -> Sub(x, y')) (fun i j -> i - j) x y' false
                      | Xor(x, y') -> converter (fun x y' -> Xor(x, y')) (fun i j -> i lxor j) x y' true
                      | Slw(x, y') -> converter (fun x y' -> Slw(x, y')) (fun i j -> i lsl j) x y' false
                      | Srw(x, y') -> converter (fun x y' -> Srw(x, y')) (fun i j -> i lsr j) x y' false
                      | Lw(x, y') -> converter_lw_and_sw (fun y' -> Lw(x, y')) y'
                      | Sw(x, y, z') -> converter_lw_and_sw (fun z' -> Sw(x, y, z')) z'
                      | FLw(x, y') -> converter_lw_and_sw (fun y' -> FLw(x, y')) y'
                      | FSw(x, y, z') -> converter_lw_and_sw (fun z' -> FSw(x, y, z')) z'
                      | Mv(x) when x = def_var -> (true, make_instr (Li(i)))
                      | Neg(x) when x = def_var -> (true, make_instr (Li(-i)))
                      | _ -> (false, instr))
                    | VFloat f ->
                      (match exp with
                      | FMv(x) when x = def_var -> (
                        match find_label_of_float f with
                        | Some l -> (true, make_instr (FLi(Id.L(l))))
                        | None -> (false, instr))
                      | FNeg(x) when x = def_var -> (
                        match find_label_of_float (-.f) with
                        | Some l -> (true, make_instr (FLi(Id.L(l))))
                        | None -> (false, instr))
                      | _ -> (false, instr)))
                  in
                  match instr with
                  | Subst(xt, Loc(exp, pos)) ->
                    let make_instr exp = Subst(xt, Loc(exp, pos)) in
                    converter_exp make_instr exp
                  | Basic(Loc(exp, pos)) ->
                    let make_instr exp = Basic(Loc(exp, pos)) in
                    converter_exp make_instr exp
                  | Branch(cond, x, y) ->
                    (match same_const with
                    | VInt 0 ->
                      (* reg_zeroに置換 *)
                      let is_x_zero, x' = if x = def_var then (true, reg_zero) else (false, x) in
                      let is_y_zero, y' = if y = def_var then (true, reg_zero) else (false, y) in
                      (is_x_zero || is_y_zero, Branch(cond, x', y'))
                    | _ -> (false, instr))
                  | _ -> (false, instr)
                ) in
                if not is_replaced then
                  (acc_list, bb_acc, env_acc')
                else
                  let bb_acc' = update_sentence_in_block bid use_sid new_instr bb_acc in
                  let acc_list' =
                    match new_instr with
                    | Subst((x, _), Loc(Li(_), _))
                    | Subst((x, _), Loc(FLi(_), _)) ->
                      (use_sid, x) :: acc_list
                    | _ -> acc_list
                  in
                  (acc_list', bb_acc', env_acc')
        ) use_map (rest, bb_map, env)
      in
      let sidmap_res =
        BlockMap.fold (fun bid block acc ->
          List.fold_left (fun acc (s, instr) -> SidMap.add s (bid, instr) acc) acc block.sentences
        ) bb_map_after SidMap.empty
      in
      iter worklist_after bb_map_after sidmap_res new_env
  in
  iter const_def_s bb_map' sid_to_bid_init M.empty

let h globs data fundef =
  let { name = Id.L(x); args = xs; fargs = ys; body_bb = (bb_map, _); ret = ty } = fundef in
  let cfg', new_bb_map = constfolder globs bb_map data in
  print_alloc "Basic Block Map(%s) after constfold:\n%s\n" x (display_blockmap new_bb_map);
  { name = Id.L(x); args = xs; fargs = ys; body_bb = (new_bb_map, cfg'); ret = ty }

let f (ProgBb(globs, data, fundefs, (bb_map, _))) =
  let fundef_bb_list = List.map (h globs data) fundefs in
  let cfg', new_bb_map = constfolder globs bb_map data in
  print_alloc "Basic Block Map(Main) after constfold:\n%s\n" (display_blockmap new_bb_map);
  ProgBb(globs, data, fundef_bb_list, (new_bb_map, cfg'))