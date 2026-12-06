(* translation into PowerPC assembly with infinite number of virtual registers *)

open Asm
open Utility

let data = ref [] (* 浮動小数点数の定数テーブル (caml2html: virtual_data) *)
let globs_map = ref M.empty

let find_type env x =
  try M.find x env
  with Not_found ->
    if M.mem x !globs_map then (M.find x !globs_map).gtype
    else raise Not_found

let classify xts ini addf addi =
  List.fold_left
    (fun acc (x, ty) ->
      match ty with
      | Type.Unit -> acc
      | Type.Float -> addf acc x
      | _ -> addi acc x ty)
    ini
    xts

let separate xts =
  classify
    xts
    ([], [])
    (fun (int, float) x -> (int, float @ [x]))
    (fun (int, float) x _ -> (int @ [x], float))

let expand xts ini addf addi =
  classify
    xts
    ini
    (fun (offset, acc) x ->
      let offset = align offset in
      (offset + 4, addf x offset acc))
    (fun (offset, acc) x ty ->
      (offset + 4, addi x ty offset acc))

(* 変数リストからグローバル変数を検出し、setl チェーン + subst map を返す *)
let prep_global_vars vars =
  let global_vars = List.filter (fun v -> M.mem v !globs_map) vars in
  if global_vars = [] then
    ([], M.empty)
  else
    let setl_chain = ref [] in
    let subst_map = ref M.empty in
    List.iter (fun gvar ->
      let tmp = Id.genid "gload" in
      subst_map := M.add gvar tmp !subst_map;
      setl_chain := (tmp, gvar) :: !setl_chain
    ) global_vars;
    (List.rev !setl_chain, !subst_map)

(* SetL チェーン + expr を構築。expr に subst_map を適用。 *)
let apply_setl_and_subst make_node setl_list subst_map expr =
  let expr_with_subst = Asm.subst_t subst_map expr in
  List.fold_right (fun (tmp, gvar) expr ->
    match M.find_opt gvar !globs_map with
    | Some { gtype = Type.Float; ginit = Utility.GFloat _; _ } ->
        (* Float constant: load directly with FLi *)
        Let((tmp, Type.Float), make_node (FLi(Id.L(gvar))), expr)
    | _ ->
        (* Other cases: use SetL to get the address (always returns Int) *)
        Let((tmp, Type.Int), make_node (SetL(Id.L(gvar))), expr)
  ) setl_list expr_with_subst

let rec t_generator_wrapper env loop_env = function
  | Closure.Loc(e, pos) ->
      t_generator env loop_env pos e
and t_generator env loop_env pos = (* 式の仮想マシンコード生成 (caml2html: virtual_g) *)
  let make_node e = Loc(e, pos) in
  function
  | Closure.Unit -> Ans(make_node (Nop))
  | Closure.Int(i) -> Ans(make_node (Li(i)))
  | Closure.Float(d) ->
      let l =
        try
          (* すでに定数テーブルにあったら再利用 Cf. https://github.com/esumii/min-caml/issues/13 *)
          let (l, _) = List.find (fun (_, d') -> d = d') !data in
          l
        with Not_found ->
          let l = Id.L(Id.genid "l") in
          data := (l, d) :: !data;
          l in
      Ans(make_node (FLi(l)))
  | Closure.Neg(x) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (Neg(x))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.Add(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (Add(x, V(y)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.Sub(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (Sub(x, V(y)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.Sll(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (Slw(x, V(y)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.Sra(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (Srw(x, V(y)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.FNeg(x) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FNeg(x))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.FAdd(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (FAdd(x, y))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.FSub(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (FSub(x, y))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.FMul(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (FMul(x, y))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.FDiv(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let z = Id.genid "t" in
      let expr = Let((z, Type.Float), make_node (FInv y), Ans(make_node (FMul(x, z)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.Xor(x, y) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (Xor(x, V(y)))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.IfEq(x, y, n1, n2) ->
      (try
         let (setls, subst_map) = prep_global_vars [x; y] in
         let ty = find_type env x in
         (match ty with
         | Type.Bool | Type.Int ->
             let expr = Ans(make_node (If(Eq, x, y, t_generator_wrapper env loop_env n1, t_generator_wrapper env loop_env n2))) in
             apply_setl_and_subst make_node setls subst_map expr
         | _ -> failwith "equality supported only for bool, int")
       with Not_found -> failwith ("unknown variable in IfEq: " ^ Id.show x))
  | Closure.IfLE(x, y, n1, n2) ->
      (try
         let (setls, subst_map) = prep_global_vars [x; y] in
         let ty = find_type env x in
         match ty with
         | Type.Bool | Type.Int ->
             let expr = Ans(make_node (If(GE, y, x, t_generator_wrapper env loop_env n1, t_generator_wrapper env loop_env n2))) in
             apply_setl_and_subst make_node setls subst_map expr
         | Type.Float ->
             let z = Id.genid "t" in
             let expr = Let((z, Type.Int), make_node (FLess(x, y)),
                 Ans(make_node (If(Eq, z, reg_zero, t_generator_wrapper env loop_env n2, t_generator_wrapper env loop_env n1)))) in
             apply_setl_and_subst make_node setls subst_map expr
         | _ -> failwith "inequality supported only for bool, int, and float"
       with Not_found -> failwith ("unknown variable in IfLE: " ^ Id.show x))
  | Closure.Let((x, ty), n1, n2) ->
      let t1 = t_generator_wrapper env loop_env n1 in
      let t2 = t_generator_wrapper (M.add x ty env) loop_env n2 in
      concat t1 (x, ty) t2
  | Closure.Var(x) ->
      (if M.mem x !globs_map then
         let g = M.find x !globs_map in
         (* If the global is a float constant, emit FLi to load it as a float literal.
            Otherwise emit SetL to get the address/value as before. *)
         (match g.ginit, g.gtype with
         | Utility.GFloat _, Type.Float -> Ans(make_node (FLi(Id.L(x))))
         | _, _ ->
           let tmp = Id.genid "la" in
           Let((tmp, Type.Int), make_node (SetL(Id.L(x))), Ans(make_node (Mv(tmp)))))
       else
         try
           let ty = find_type env x in
           match ty with
           | Type.Unit -> Ans(make_node (Nop))
           | Type.Float -> Ans(make_node (FMv(x)))
           | _ -> Ans(make_node (Mv(x)))
         with Not_found -> Ans(make_node (Mv(x))))
  | Closure.MakeCls((x, ty), { Closure.entry = l; Closure.actual_fv = ys }, n2) -> (* クロージャの生成 (caml2html: virtual_makecls) *)
      (* Closureのアドレスをセットしてから、自由変数の値をストア *)
      let n2' = t_generator_wrapper (M.add x ty env) loop_env n2 in
      let (setls, subst_map) = prep_global_vars ys in
      let offset, store_fv =
        expand
          (List.map (fun y -> (y, find_type env y)) ys)
          (4, n2')
          (fun y offset store_fv -> seq(make_node (FSw(y, x, C(offset))), store_fv))
          (fun y _ offset store_fv -> seq(make_node (Sw(y, x, C(offset))), store_fv)) in
      let closure_setup =
        Let((x, ty), make_node (Mv(reg_hp)),
          Let((reg_hp, Type.Int), make_node (Add(reg_hp, C(align offset))),
              let z = Id.genid "l" in
              Let((z, Type.Int), make_node (SetL(l)),
                  seq(make_node (Sw(z, x, C(0))),
                      store_fv))))
      in
      apply_setl_and_subst make_node setls subst_map closure_setup
  | Closure.AppCls(x, ys) ->
      let ys_types_conv = List.map (fun y ->
        let ty = find_type env y in
        if M.mem y !globs_map then
          let tmp = Id.genid "gload" in
          (tmp, ty, Let((tmp, Type.Int), make_node (SetL(Id.L(y))), Ans(make_node (Mv(tmp)))))
        else
          (y, ty, Ans(make_node (Mv(y))))
      ) ys in
      let (int, float) = separate (List.map (fun (y, ty, _) -> (y, ty)) ys_types_conv) in
      let call = Ans(make_node (CallCls(x, int, float))) in
      List.fold_right (fun (_, _, wrap_t) acc ->
        concat wrap_t (Id.gentmp Type.Unit, Type.Unit) acc
      ) ys_types_conv call
  | Closure.AppDir(Id.L("min_caml_read_int"), [_]) -> Ans(make_node (Read))
  | Closure.AppDir(Id.L("min_caml_read_float"), [_]) -> Ans(make_node (FRead))
  | Closure.AppDir(Id.L("min_caml_print_char"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (Print x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fhalf"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FHalf x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fsqr"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FSqr x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_sqrt"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FSqrt x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fabs"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FAbs x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fless"), [x; y]) ->
      let (setls, subst_map) = prep_global_vars [x; y] in
      let expr = Ans(make_node (FLess(x, y))) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fiszero"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FIszero x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fispos"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FIspos x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fisneg"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FIsneg x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_floor"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (Floor x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_int_of_float"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FToi x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_float_of_int"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (ITof x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L("min_caml_fneg"), [x]) ->
      let (setls, subst_map) = prep_global_vars [x] in
      let expr = Ans(make_node (FNeg x)) in
      apply_setl_and_subst make_node setls subst_map expr
  | Closure.AppDir(Id.L(fname), ys) ->
      let ys_types_conv = List.map (fun y ->
        let ty = find_type env y in
        if M.mem y !globs_map then
          let tmp = Id.genid "gload" in
          (tmp, ty, Let((tmp, Type.Int), make_node (SetL(Id.L(y))), Ans(make_node (Mv(tmp)))))
        else
          (y, ty, Ans(make_node (Mv(y))))
      ) ys in
      let (int, float) = separate (List.map (fun (y, ty, _) -> (y, ty)) ys_types_conv) in
      let call = Ans(make_node (CallDir(Id.L(fname), int, float))) in
      List.fold_right (fun (_, _, wrap_t) acc ->
        concat wrap_t (Id.gentmp Type.Unit, Type.Unit) acc
      ) ys_types_conv call
  | Closure.Tuple(xs) -> (* 組の生成 (caml2html: virtual_tuple) *)
      let y = Id.genid "t" in
      let (offset, store) =
        expand
          (List.map (fun x -> (x, find_type env x)) xs)
          (0, Ans(make_node (Mv(y))))
          (fun x offset store ->
            if M.mem x !globs_map then
              let tmp = Id.genid "gload" in
              Let((tmp, Type.Int), make_node (SetL(Id.L(x))),
                  seq(make_node (FSw(tmp, y, C(offset))), store))
            else
              seq(make_node (FSw(x, y, C(offset))), store))
          (fun x _ offset store ->
            if M.mem x !globs_map then
              let tmp = Id.genid "gload" in
              Let((tmp, Type.Int), make_node (SetL(Id.L(x))),
                  seq(make_node (Sw(tmp, y, C(offset))), store))
            else
              seq(make_node (Sw(x, y, C(offset))), store)) in
      Let((y, Type.Tuple(List.map (fun x -> find_type env x) xs)), make_node (Mv(reg_hp)),
          Let((reg_hp, Type.Int), make_node (Add(reg_hp, C(align offset))),
              store))
  | Closure.LetTuple(xts, y, n2) ->
      let (setls, subst_map) = prep_global_vars [y] in
      let y_resolved = match M.find_opt y subst_map with Some tmp -> tmp | None -> y in
      let s = Closure.fv_node n2 in
      let (_, load) =
        expand
          xts
          (0, t_generator_wrapper (M.add_list xts env) loop_env n2)
          (fun x offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            fletd(x, make_node (FLw(y_resolved, C(offset))), load))
          (fun x ty offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            Let((x, ty), make_node (Lw(y_resolved, C(offset))), load)) in
      apply_setl_and_subst make_node setls subst_map load
  | Closure.Get(x, y) -> (* 配列の読み出し (caml2html: virtual_get) *)
      let (setls, subst_map) = prep_global_vars [x; y] in
      let x_resolved = match M.find_opt x subst_map with Some tmp -> tmp | None -> x in
      let y_resolved = match M.find_opt y subst_map with Some tmp -> tmp | None -> y in
      let offset = Id.genid "o" in
      (let arr_ty =
        try
          match find_type env x with
          | Type.Array t -> Some (Type.Array t)
          | _ -> None
        with Not_found -> None in
       let expr = match arr_ty with
       | Some (Type.Array(Type.Unit)) -> Ans(make_node (Nop))
        | Some (Type.Array(Type.Float)) ->
          Let((offset, Type.Int), make_node (Slw(y_resolved, C(2))),
            Ans(make_node (FLw(x_resolved, V(offset))))) (* 浮動小数点は単精度 *)
        | Some (Type.Array(_)) ->
          Let((offset, Type.Int), make_node (Slw(y_resolved, C(2))),
            Ans(make_node (Lw(x_resolved, V(offset)))))
       | _ -> assert false in
       apply_setl_and_subst make_node setls subst_map expr)
  | Closure.Put(x, y, z) ->
      let (setls, subst_map) = prep_global_vars [x; y; z] in
      let x_resolved = match M.find_opt x subst_map with Some tmp -> tmp | None -> x in
      let y_resolved = match M.find_opt y subst_map with Some tmp -> tmp | None -> y in
      let z_resolved = match M.find_opt z subst_map with Some tmp -> tmp | None -> z in
      let offset = Id.genid "o" in
      (let arr_ty =
        try
          match find_type env x with
          | Type.Array t -> Some (Type.Array t)
          | _ -> None
        with Not_found -> None in
       let expr = match arr_ty with
       | Some (Type.Array(Type.Unit)) -> Ans(make_node (Nop))
        | Some (Type.Array(Type.Float)) ->
          Let((offset, Type.Int), make_node (Slw(y_resolved, C(2))),
            Ans(make_node (FSw(z_resolved, x_resolved, V(offset)))))
        | Some (Type.Array(_)) ->
          Let((offset, Type.Int), make_node (Slw(y_resolved, C(2))),
            Ans(make_node (Sw(z_resolved, x_resolved, V(offset)))))
       | _ -> assert false in
       apply_setl_and_subst make_node setls subst_map expr)

  | Closure.ExtArray(Id.L(x)) -> Ans(make_node (SetL(Id.L("min_caml_" ^ x))))
  | Closure.Loop(args, inits, body) ->
    if List.length args <> List.length inits then
      failwith "loop arguments and initial values length mismatch";
    let (setls, subst_map) = prep_global_vars (List.map fst args) in
    let loop_label = Id.L(Id.genid "loop") in
    let body_env = M.add_list args env in
    let body_t = t_generator_wrapper body_env (Some(loop_label, args)) body in
    let loop_node = Ans(make_node (LoopHeader(loop_label, body_t))) in
    let expr = List.fold_right2
      (fun (arg, ty) init acc ->
        Let((arg, ty), make_node (if ty = Type.Float then FMv(init) else Mv(init)), acc))
      args inits loop_node in
    apply_setl_and_subst make_node setls subst_map expr
  | Closure.Continue(nexts) ->
    let (setls, subst_map) = prep_global_vars nexts in
    let (loop_label, args) =
      match loop_env with
      | Some loop -> loop
      | None -> failwith "continue used outside of loop"
    in
    if List.length nexts <> List.length args then
      failwith "continue arguments length mismatch";
    let temps = List.map (fun (_, ty) -> (Id.genid "tmp", ty)) args in
    let jump_node = Ans(make_node (Jump(loop_label))) in
    let expr = List.fold_right2
      (fun x (temp, ty) acc ->
        Let((temp, ty), make_node (if ty = Type.Float then FMv(x) else Mv(x)), acc))
      nexts temps
      (List.fold_right2
        (fun (arg, ty) (temp, _) acc ->
          Let((arg, ty), make_node (if ty = Type.Float then FMv(temp) else Mv(temp)), acc))
        args temps jump_node) in
    apply_setl_and_subst make_node setls subst_map expr
(* 関数の仮想マシンコード生成 (caml2html: virtual_h) *)
let func_generator { Closure.name = (Id.L(x), ty); Closure.args = yts; Closure.formal_fv = zts; Closure.body = n } =
  let (int, float) = separate yts in
  let (_, load) =
    expand
      zts
      (4, t_generator_wrapper (M.add x ty (M.add_list yts (M.add_list zts M.empty))) None n)
      (fun z offset load -> fletd(z, make_dummy_node (FLw(x, C(offset))), load))
      (fun z ty offset load -> Let((z, ty), make_dummy_node (Lw(x, C(offset))), load)) in
  match ty with
  | Type.Fun(_, ty2) ->
      { name = Id.L(x); args = int; fargs = float; body = load; ret = ty2 }
  | _ -> assert false

(* プログラム全体の仮想マシンコード生成 (caml2html: virtual_f) *)
let f (Closure.Prog(globs, fundefs, n)) =
  data := [];
  (* record global names for Var-case handling *)
  globs_map := List.fold_left (fun acc g -> M.add g.gname g acc) M.empty globs;
  let fundefs = List.map func_generator fundefs in
  let t = t_generator_wrapper M.empty None n in
  Prog(globs, !data, fundefs, t)
