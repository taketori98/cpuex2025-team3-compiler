(* translation into assembly with infinite number of virtual registers *)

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
      (offset + 8, addf x offset acc))
    (fun (offset, acc) x t ->
      (offset + 4, addi x t offset acc))

let rec t_generator_wrapper env = function
  | Closure.Loc(e, pos_start, pos_end) ->
    t_generator env pos_start pos_end e
and t_generator env pos_start pos_end = (* 式の仮想マシンコード生成 (caml2html: virtual_g) *)
  let make_loc e = Loc(e, pos_start, pos_end) in
  function
  | Closure.Unit -> Ans(make_loc (Nop))
  | Closure.Int(i) -> Ans(make_loc (Set(i)))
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
      let x = Id.genid "l" in
        Let((x, Type.Int), make_loc (SetL(l)), Ans(make_loc (LdDF(x, C(0), 1))))
  | Closure.Neg(x) -> Ans(make_loc (Neg(x)))
  | Closure.Add(x, y) -> Ans(make_loc (Add(x, V(y))))
  | Closure.Sub(x, y) -> Ans(make_loc (Sub(x, V(y))))
  | Closure.FNeg(x) -> Ans(make_loc (FNegD(x)))
  | Closure.FAdd(x, y) -> Ans(make_loc (FAddD(x, y)))
  | Closure.FSub(x, y) -> Ans(make_loc (FSubD(x, y)))
  | Closure.FMul(x, y) -> Ans(make_loc (FMulD(x, y)))
  | Closure.FDiv(x, y) -> Ans(make_loc (FDivD(x, y)))
  | Closure.IfEq(x, y, e1, e2) ->
    (match M.find x env with
    | Type.Bool | Type.Int -> Ans(make_loc (IfEq(x, V(y), t_generator_wrapper env e1, t_generator_wrapper env e2)))
    | Type.Float -> Ans(make_loc (IfFEq(x, y, t_generator_wrapper env e1, t_generator_wrapper env e2)))
    | _ -> failwith "equality supported only for bool, int, and float")
  | Closure.IfLE(x, y, e1, e2) ->
    (match M.find x env with
    | Type.Bool | Type.Int -> Ans(make_loc (IfLE(x, V(y), t_generator_wrapper env e1, t_generator_wrapper env e2)))
    | Type.Float -> Ans(make_loc (IfFLE(x, y, t_generator_wrapper env e1, t_generator_wrapper env e2)))
    | _ -> failwith "inequality supported only for bool, int, and float")
  | Closure.Let((x, t1), e1, e2) ->
    let e1' = t_generator_wrapper env e1 in
    let e2' = t_generator_wrapper (M.add x t1 env) e2 in
    concat e1' (x, t1) e2'
  | Closure.Var(x) ->
    (match M.find x env with
    | Type.Unit -> Ans(make_loc (Nop))
    | Type.Float -> Ans(make_loc (FMovD(x)))
    | _ -> Ans(make_loc (Mov(x))))
  | Closure.MakeCls((x, t), { Closure.entry = l; Closure.actual_fv = ys }, e2) -> (* クロージャの生成 (caml2html: virtual_makecls) *)
    (* Closureのアドレスをセットしてから、自由変数の値をストア *)
    let e2' = t_generator_wrapper (M.add x t env) e2 in
    let offset, store_fv =
    expand
      (List.map (fun y -> (y, M.find y env)) ys)
      (4, e2')
      (fun y offset store_fv -> seq(make_loc (StDF(y, x, C(offset), 1)), store_fv))
      (fun y _ offset store_fv -> seq(make_loc (St(y, x, C(offset), 1)), store_fv)) in
    Let((x, t), make_loc (Mov(reg_hp)),
      Let((reg_hp, Type.Int), make_loc (Add(reg_hp, C(align offset))),
        let z = Id.genid "l" in
        Let((z, Type.Int), make_loc (SetL(l)),
          seq(make_loc (St(z, x, C(0), 1)),
            store_fv))))
  | Closure.AppCls(x, ys) ->
    let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
    Ans(make_loc (CallCls(x, int, float)))
  | Closure.AppDir(Id.L(x), ys) ->
    let (int, float) = separate (List.map (fun y -> (y, M.find y env)) ys) in
    Ans(make_loc (CallDir(Id.L(x), int, float)))
  | Closure.Tuple(xs) -> (* 組の生成 (caml2html: virtual_tuple) *)
    let y = Id.genid "t" in
    let (offset, store) =
    expand
      (List.map (fun x -> (x, M.find x env)) xs)
      (0, Ans(make_loc (Mov(y))))
      (fun x offset store -> seq(make_loc (StDF(x, y, C(offset), 1)), store))
      (fun x _ offset store -> seq(make_loc (St(x, y, C(offset), 1)), store)) in
    Let((y, Type.Tuple(List.map (fun x -> M.find x env) xs)), make_loc (Mov(reg_hp)),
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
      fletd(x, make_loc (LdDF(y, C(offset), 1)), load))
      (fun x t offset load ->
      if not (S.mem x s) then load else (* [XX] a little ad hoc optimization *)
      Let((x, t), make_loc (Ld(y, C(offset), 1)), load)) in
    load
  | Closure.Get(x, y) -> (* 配列の読み出し (caml2html: virtual_get) *)
    (match M.find x env with
    | Type.Array(Type.Unit) -> Ans(make_loc (Nop))
    | Type.Array(Type.Float) -> Ans(make_loc (LdDF(x, V(y), 8)))
    | Type.Array(_) -> Ans(make_loc (Ld(x, V(y), 4)))
    | _ -> assert false)
  | Closure.Put(x, y, z) ->
    (match M.find x env with
    | Type.Array(Type.Unit) -> Ans(make_loc (Nop))
    | Type.Array(Type.Float) -> Ans(make_loc (StDF(z, x, V(y), 8)))
    | Type.Array(_) -> Ans(make_loc (St(z, x, V(y), 4)))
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
      (fun z offset load -> fletd(z, make_loc (LdDF(x, C(offset), 1)), load))
      (fun z t offset load -> Let((z, t), make_loc (Ld(x, C(offset), 1)), load)) in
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
