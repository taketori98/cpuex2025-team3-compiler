(* translation into PowerPC assembly with infinite number of virtual registers *)

open Asm
open Utility

let data = ref [] (* 浮動小数点数の定数テーブル (caml2html: virtual_data) *)
let globs_set = ref S.empty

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
  | Closure.Neg(x) -> Ans(make_node (Neg(x)))
  | Closure.Add(x, y) -> Ans(make_node (Add(x, V(y))))
  | Closure.Sub(x, y) -> Ans(make_node (Sub(x, V(y))))
  | Closure.Sll(x, y) -> Ans(make_node (Slw(x, V(y))))
  | Closure.Sra(x, y) -> Ans(make_node (Srw(x, V(y))))
  | Closure.FNeg(x) -> Ans(make_node (FNeg(x)))
  | Closure.FAdd(x, y) -> Ans(make_node (FAdd(x, y)))
  | Closure.FSub(x, y) -> Ans(make_node (FSub(x, y)))
  | Closure.FMul(x, y) -> Ans(make_node (FMul(x, y)))
  | Closure.FDiv(x, y) ->
    let z = Id.genid "t" in
    Let((z, Type.Float), make_node (FInv y), Ans(make_node (FMul(x, z))))
  | Closure.Xor(x, y) -> Ans(make_node (Xor(x, V(y))))
  | Closure.IfEq(x, y, n1, n2) ->
      (match M.find x env with
      | Type.Bool | Type.Int -> Ans(make_node (If(Eq, x, y, t_generator_wrapper env loop_env n1, t_generator_wrapper env loop_env n2)))
      | _ -> failwith "equality supported only for bool, int")
  | Closure.IfLE(x, y, n1, n2) ->
      (match M.find x env with
      | Type.Bool | Type.Int -> Ans(make_node (If(GE, y, x, t_generator_wrapper env loop_env n1, t_generator_wrapper env loop_env n2)))
      | Type.Float ->
        (* flessでx<yが成り立つか見る。成り立つときは1。 *)
        let z = Id.genid "t" in
        Let((z, Type.Int), make_node (FLess(x, y)),
            Ans(make_node (If(Eq, z, reg_zero, t_generator_wrapper env loop_env n2, t_generator_wrapper env loop_env n1))))
      | _ -> failwith "inequality supported only for bool, int, and float")
  | Closure.Let((x, ty), n1, n2) ->
      let t1 = t_generator_wrapper env loop_env n1 in
      let t2 = t_generator_wrapper (M.add x ty env) loop_env n2 in
      concat t1 (x, ty) t2
  | Closure.Var(x) ->
      (let ty_opt = try Some (M.find x env) with Not_found -> None in
       match ty_opt with
       | Some Type.Unit -> Ans(make_node (Nop))
       | Some Type.Float -> Ans(make_node (FMv(x)))
       | Some _ -> Ans(make_node (Mv(x)))
       | None -> (* not in env: if it's a top-level global, load its address via SetL *)
         if S.mem x !globs_set then
           let tmp = Id.genid "la" in
           Let((tmp, Type.Int), make_node (SetL(Id.L(x))), Ans(make_node (Mv(tmp))))
         else
           Ans(make_node (Mv(x))))
  | Closure.MakeCls((x, ty), { Closure.entry = l; Closure.actual_fv = ys }, n2) -> (* クロージャの生成 (caml2html: virtual_makecls) *)
      (* Closureのアドレスをセットしてから、自由変数の値をストア *)
      let n2' = t_generator_wrapper (M.add x ty env) loop_env n2 in
      let offset, store_fv =
        expand
          (List.map (fun y -> (y, M.find y env)) ys)
          (4, n2')
          (fun y offset store_fv -> seq(make_node (FSw(y, x, C(offset))), store_fv))
          (fun y _ offset store_fv -> seq(make_node (Sw(y, x, C(offset))), store_fv)) in
      Let((x, ty), make_node (Mv(reg_hp)),
          Let((reg_hp, Type.Int), make_node (Add(reg_hp, C(align offset))),
              let z = Id.genid "l" in
              Let((z, Type.Int), make_node (SetL(l)),
                  seq(make_node (Sw(z, x, C(0))),
                      store_fv))))
  | Closure.AppCls(x, ys) ->
      let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
      Ans(make_node (CallCls(x, int, float)))
  | Closure.AppDir(Id.L("min_caml_read_int"), [_]) -> Ans(make_node (Read))
  | Closure.AppDir(Id.L("min_caml_read_float"), [_]) -> Ans(make_node (FRead))
  | Closure.AppDir(Id.L("min_caml_print_char"), [x]) -> Ans(make_node (Print x))
  | Closure.AppDir(Id.L("min_caml_fhalf"), [x]) -> Ans(make_node (FHalf x))
  | Closure.AppDir(Id.L("min_caml_fsqr"), [x]) -> Ans(make_node (FSqr x))
  | Closure.AppDir(Id.L("min_caml_sqrt"), [x]) -> Ans(make_node (FSqrt x))
  | Closure.AppDir(Id.L("min_caml_fabs"), [x]) -> Ans(make_node (FAbs x))
  | Closure.AppDir(Id.L("min_caml_fless"), [x; y]) -> Ans(make_node (FLess(x, y)))
  | Closure.AppDir(Id.L("min_caml_fiszero"), [x]) -> Ans(make_node (FIszero x))
  | Closure.AppDir(Id.L("min_caml_fispos"), [x]) -> Ans(make_node (FIspos x))
  | Closure.AppDir(Id.L("min_caml_fisneg"), [x]) -> Ans(make_node (FIsneg x))
  | Closure.AppDir(Id.L("min_caml_floor"), [x]) -> Ans(make_node (Floor x))
  | Closure.AppDir(Id.L("min_caml_int_of_float"), [x]) -> Ans(make_node (FToi x))
  | Closure.AppDir(Id.L("min_caml_float_of_int"), [x]) -> Ans(make_node (ITof x))
  | Closure.AppDir(Id.L("min_caml_fneg"), [x]) -> Ans(make_node (FNeg x))
  | Closure.AppDir(Id.L(x), ys) ->
      let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
      Ans(make_node (CallDir(Id.L(x), int, float)))
  | Closure.Tuple(xs) -> (* 組の生成 (caml2html: virtual_tuple) *)
      let y = Id.genid "t" in
      let (offset, store) =
        expand
          (List.map (fun x -> (x, M.find x env)) xs)
          (0, Ans(make_node (Mv(y))))
          (fun x offset store -> seq(make_node (FSw(x, y, C(offset))), store))
          (fun x _ offset store -> seq(make_node (Sw(x, y, C(offset))), store))  in
      Let((y, Type.Tuple(List.map (fun x -> M.find x env) xs)), make_node (Mv(reg_hp)),
          Let((reg_hp, Type.Int), make_node (Add(reg_hp, C(align offset))),
              store))
  | Closure.LetTuple(xts, y, n2) ->
      let s = Closure.fv_node n2 in
      let (_, load) =
        expand
          xts
          (0, t_generator_wrapper (M.add_list xts env) loop_env n2)
          (fun x offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            fletd(x, make_node (FLw(y, C(offset))), load))
          (fun x ty offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            Let((x, ty), make_node (Lw(y, C(offset))), load)) in
      load
  | Closure.Get(x, y) -> (* 配列の読み出し (caml2html: virtual_get) *)
      let offset = Id.genid "o" in
      (match M.find x env with
      | Type.Array(Type.Unit) -> Ans(make_node (Nop))
      | Type.Array(Type.Float) ->
          Let((offset, Type.Int), make_node (Slw(y, C(2))), (* 浮動小数点は単精度 *)
              Ans(make_node (FLw(x, V(offset)))))
      | Type.Array(_) ->
          Let((offset, Type.Int), make_node (Slw(y, C(2))),
              Ans(make_node (Lw(x, V(offset)))))
      | _ -> assert false)
  | Closure.Put(x, y, z) ->
      let offset = Id.genid "o" in
      (match M.find x env with
      | Type.Array(Type.Unit) -> Ans(make_node (Nop))
      | Type.Array(Type.Float) ->
          Let((offset, Type.Int), make_node (Slw(y, C(2))),
              Ans(make_node (FSw(z, x, V(offset)))))
      | Type.Array(_) ->
          Let((offset, Type.Int), make_node (Slw(y, C(2))),
              Ans(make_node (Sw(z, x, V(offset)))))
      | _ -> assert false)
  | Closure.ExtArray(Id.L(x)) -> Ans(make_node (SetL(Id.L("min_caml_" ^ x))))
  | Closure.Loop(args, inits, body) ->
    if List.length args <> List.length inits then
      failwith "loop arguments and initial values length mismatch";
    let loop_label = Id.L(Id.genid "loop") in
    let body_env = M.add_list args env in
    let body_t = t_generator_wrapper body_env (Some(loop_label, args)) body in
    let loop_node = Ans(make_node (LoopHeader(loop_label, body_t))) in
    List.fold_right2
      (fun (arg, ty) init acc ->
        Let((arg, ty), make_node (if ty = Type.Float then FMv(init) else Mv(init)), acc))
      args inits loop_node
  | Closure.Continue(nexts) ->
    let (loop_label, args) =
      match loop_env with
      | Some loop -> loop
      | None -> failwith "continue used outside of loop"
    in
    if List.length nexts <> List.length args then
      failwith "continue arguments length mismatch";
    let temps = List.map (fun (_, ty) -> (Id.genid "tmp", ty)) args in
    let jump_node = Ans(make_node (Jump(loop_label))) in
    List.fold_right2
      (fun x (temp, ty) acc ->
        Let((temp, ty), make_node (if ty = Type.Float then FMv(x) else Mv(x)), acc))
        nexts temps
      (List.fold_right2
        (fun (arg, ty) (temp, _) acc ->
          Let((arg, ty), make_node (if ty = Type.Float then FMv(temp) else Mv(temp)), acc))
        args temps jump_node)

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
  globs_set := List.fold_left (fun acc g -> S.add g.gname acc) S.empty globs;
  let fundefs = List.map func_generator fundefs in
  let t = t_generator_wrapper M.empty None n in
  Prog(globs, !data, fundefs, t)
