(* translation into PowerPC assembly with infinite number of virtual registers *)

open Asm

let data = ref [] (* 浮動小数点数の定数テーブル (caml2html: virtual_data) *)

let classify xts ini addf addi =
  List.fold_left
    (fun acc (x, t) ->
      match t with
      | Type.Unit -> acc
      | Type.Float -> addf acc x
      | _ -> addi acc x t)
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
    (fun (offset, acc) x t ->
      (offset + 4, addi x t offset acc))

let rec t_generator_wrapper env = function
  | Closure.Loc(e, pos_start, pos_end) ->
      t_generator env pos_start pos_end e
and t_generator env pos_start pos_end = (* 式の仮想マシンコード生成 (caml2html: virtual_g) *)
  let make_loc e = Loc(e, pos_start, pos_end) in
  function
  | Closure.Unit -> Ans(make_loc (Nop))
  | Closure.Int(i) -> Ans(make_loc (Li(i)))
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
      Ans(make_loc (FLi(l)))
  | Closure.Neg(x) -> Ans(make_loc (Neg(x)))
  | Closure.Add(x, y) -> Ans(make_loc (Add(x, V(y))))
  | Closure.Sub(x, y) -> Ans(make_loc (Sub(x, V(y))))
  | Closure.Sll(x, y) -> Ans(make_loc (Slw(x, V(y))))
  | Closure.Sra(x, y) -> Ans(make_loc (Srw(x, V(y))))
  | Closure.FNeg(x) -> Ans(make_loc (FNeg(x)))
  | Closure.FAdd(x, y) -> Ans(make_loc (FAdd(x, y)))
  | Closure.FSub(x, y) -> Ans(make_loc (FSub(x, y)))
  | Closure.FMul(x, y) -> Ans(make_loc (FMul(x, y)))
  | Closure.FDiv(x, y) ->
    let z = Id.genid "t" in
    Let((z, Type.Float), make_loc (FInv y), Ans(make_loc (FMul(x, z))))
  | Closure.Xor(x, y) -> Ans(make_loc (Xor(x, V(y))))
  | Closure.IfEq(x, y, e1, e2) ->
      (match M.find x env with
      | Type.Bool | Type.Int -> Ans(make_loc (IfEq(x, y, t_generator_wrapper env e1, t_generator_wrapper env e2)))
      (* | Type.Float -> Ans(make_loc (IfFEq(x, y, t_generator_wrapper env e1, t_generator_wrapper env e2))) *)
      | _ -> failwith "equality supported only for bool, int")
  | Closure.IfLE(x, y, e1, e2) ->
      (match M.find x env with
      | Type.Bool | Type.Int -> Ans(make_loc (IfGE(y, x, t_generator_wrapper env e1, t_generator_wrapper env e2)))
      | Type.Float ->
        (* flessでx<yが成り立つか見る。成り立つときは1。 *)
        let z = Id.genid "t" in
        let w = Id.genid "t" in
        Let((z, Type.Int), make_loc (FLess(x, y)),
          Let((w, Type.Int), make_loc (Li(0)), (* これがsimm.mlあたりでzeroになってくれることを期待 *)
            Ans(make_loc (IfEq(z, w, t_generator_wrapper env e2, t_generator_wrapper env e1)))))
      | _ -> failwith "inequality supported only for bool, int, and float")
  | Closure.Let((x, t1), e1, e2) ->
      let e1' = t_generator_wrapper env e1 in
      let e2' = t_generator_wrapper (M.add x t1 env) e2 in
      concat e1' (x, t1) e2'
  | Closure.Var(x) ->
      (match M.find x env with
      | Type.Unit -> Ans(make_loc (Nop))
      | Type.Float -> Ans(make_loc (FMr(x)))
      | _ -> Ans(make_loc (Mr(x))))
  | Closure.MakeCls((x, t), { Closure.entry = l; Closure.actual_fv = ys }, e2) -> (* クロージャの生成 (caml2html: virtual_makecls) *)
      (* Closureのアドレスをセットしてから、自由変数の値をストア *)
      let e2' = t_generator_wrapper (M.add x t env) e2 in
      let offset, store_fv =
        expand
          (List.map (fun y -> (y, M.find y env)) ys)
          (4, e2')
          (fun y offset store_fv -> seq(make_loc (Stfd(y, x, C(offset))), store_fv))
          (fun y _ offset store_fv -> seq(make_loc (Stw(y, x, C(offset))), store_fv)) in
      Let((x, t), make_loc (Mr(reg_hp)),
          Let((reg_hp, Type.Int), make_loc (Add(reg_hp, C(align offset))),
              let z = Id.genid "l" in
              Let((z, Type.Int), make_loc (SetL(l)),
                  seq(make_loc (Stw(z, x, C(0))),
                      store_fv))))
  | Closure.AppCls(x, ys) ->
      let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
      Ans(make_loc (CallCls(x, int, float)))
  | Closure.AppDir(Id.L("min_caml_read_int"), [x]) -> Ans(make_loc (Read))
  | Closure.AppDir(Id.L("min_caml_read_float"), [x]) -> Ans(make_loc (FRead))
  | Closure.AppDir(Id.L("min_caml_print_char"), [x]) -> Ans(make_loc (Print x))
  | Closure.AppDir(Id.L("min_caml_fhalf"), [x]) -> Ans(make_loc (FHalf x))
  | Closure.AppDir(Id.L("min_caml_fsqr"), [x]) -> Ans(make_loc (FSqr x))
  | Closure.AppDir(Id.L("min_caml_sqrt"), [x]) -> Ans(make_loc (FSqrt x))
  | Closure.AppDir(Id.L("min_caml_fabs"), [x]) -> Ans(make_loc (FAbs x))
  | Closure.AppDir(Id.L("min_caml_fless"), [x; y]) -> Ans(make_loc (FLess(x, y)))
  | Closure.AppDir(Id.L("min_caml_fiszero"), [x]) -> Ans(make_loc (FIszero x))
  | Closure.AppDir(Id.L("min_caml_fispos"), [x]) -> Ans(make_loc (FIspos x))
  | Closure.AppDir(Id.L("min_caml_fisneg"), [x]) -> Ans(make_loc (FIsneg x))
  | Closure.AppDir(Id.L("min_caml_floor"), [x]) -> Ans(make_loc (Floor x))
  | Closure.AppDir(Id.L("min_caml_int_of_float"), [x]) -> Ans(make_loc (FToi x))
  | Closure.AppDir(Id.L("min_caml_float_of_int"), [x]) -> Ans(make_loc (ITof x))
  | Closure.AppDir(Id.L("min_caml_fneg"), [x]) -> Ans(make_loc (FNeg x))
  | Closure.AppDir(Id.L(x), ys) ->
      let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
      Ans(make_loc (CallDir(Id.L(x), int, float)))
  | Closure.Tuple(xs) -> (* 組の生成 (caml2html: virtual_tuple) *)
      let y = Id.genid "t" in
      let (offset, store) =
        expand
          (List.map (fun x -> (x, M.find x env)) xs)
          (0, Ans(make_loc (Mr(y))))
          (fun x offset store -> seq(make_loc (Stfd(x, y, C(offset))), store))
          (fun x _ offset store -> seq(make_loc (Stw(x, y, C(offset))), store))  in
      Let((y, Type.Tuple(List.map (fun x -> M.find x env) xs)), make_loc (Mr(reg_hp)),
          Let((reg_hp, Type.Int), make_loc (Add(reg_hp, C(align offset))),
              store))
  | Closure.LetTuple(xts, y, e2) ->
      let s = Closure.fv_node e2 in
      let (offset, load) =
        expand
          xts
          (0, t_generator_wrapper (M.add_list xts env) e2)
          (fun x offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            fletd(x, make_loc (Lfd(y, C(offset))), load))
          (fun x t offset load ->
            if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
            Let((x, t), make_loc (Lwz(y, C(offset))), load)) in
      load
  | Closure.Get(x, y) -> (* 配列の読み出し (caml2html: virtual_get) *)
      let offset = Id.genid "o" in
      (match M.find x env with
      | Type.Array(Type.Unit) -> Ans(make_loc (Nop))
      | Type.Array(Type.Float) ->
          Let((offset, Type.Int), make_loc (Slw(y, C(2))), (* 浮動小数点は単精度 *)
              Ans(make_loc (Lfd(x, V(offset)))))
      | Type.Array(_) ->
          Let((offset, Type.Int), make_loc (Slw(y, C(2))),
              Ans(make_loc (Lwz(x, V(offset)))))
      | _ -> assert false)
  | Closure.Put(x, y, z) ->
      let offset = Id.genid "o" in
      (match M.find x env with
      | Type.Array(Type.Unit) -> Ans(make_loc (Nop))
      | Type.Array(Type.Float) ->
          Let((offset, Type.Int), make_loc (Slw(y, C(2))),
              Ans(make_loc (Stfd(z, x, V(offset)))))
      | Type.Array(_) ->
          Let((offset, Type.Int), make_loc (Slw(y, C(2))),
              Ans(make_loc (Stw(z, x, V(offset)))))
      | _ -> assert false)
  | Closure.ExtArray(Id.L(x)) -> Ans(make_loc (SetL(Id.L("min_caml_" ^ x))))

(* 関数の仮想マシンコード生成 (caml2html: virtual_h) *)
let func_generator { Closure.name = (Id.L(x), t); Closure.args = yts; Closure.formal_fv = zts; Closure.body = e } =
  let make_loc e = Loc(e, Lexing.dummy_pos, Lexing.dummy_pos) in
  let (int, float) = separate yts in
  let (offset, load) =
    expand
      zts
      (4, t_generator_wrapper (M.add x t (M.add_list yts (M.add_list zts M.empty))) e)
      (fun z offset load -> fletd(z, make_loc (Lfd(x, C(offset))), load))
      (fun z t offset load -> Let((z, t), make_loc (Lwz(x, C(offset))), load)) in
  match t with
  | Type.Fun(_, t2) ->
      { name = Id.L(x); args = int; fargs = float; body = load; ret = t2 }
  | _ -> assert false

(* プログラム全体の仮想マシンコード生成 (caml2html: virtual_f) *)
let f (Closure.Prog(fundefs, e)) =
  data := [];
  let fundefs = List.map func_generator fundefs in
  let e = t_generator_wrapper M.empty e in
  Prog(!data, fundefs, e)
