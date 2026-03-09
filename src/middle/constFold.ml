open KNormal
open Utility

let memi x env =
  try (match M.find x env with Int(_) -> true | _ -> false)
  with Not_found -> false
let memf x env =
  try (match M.find x env with Float(_) -> true | _ -> false)
  with Not_found -> false
let memt x env =
  try (match M.find x env with Tuple(_) -> true | _ -> false)
  with Not_found -> false

let findi x env = (match M.find x env with Int(i) -> i | _ -> raise Not_found)
let findf x env = (match M.find x env with Float(d) -> d | _ -> raise Not_found)
let findt x env = (match M.find x env with Tuple(ys) -> ys | _ -> raise Not_found)

let rec const_wrapper env = function
  | Loc(e, pos) ->
      let e' = const_folder env e in
      Loc(e', pos)
and const_folder env = function (* 定数畳み込みルーチン本体 (caml2html: constfold_g) *)
  | Var(x) when memi x env -> Int(findi x env)
  (* | Var(x) when memf x env -> Float(findf x env) *)
  (* | Var(x) when memt x env -> Tuple(findt x env) *)
  | Neg(x) when memi x env -> Int(-(findi x env))
  | Add(x, y) when memi x env && memi y env -> Int(findi x env + findi y env) (* 足し算のケース (caml2html: constfold_add) *)
  | Sub(x, y) when memi x env && memi y env -> Int(findi x env - findi y env)
  | Sll(x, y) when memi x env && memi y env -> Int(findi x env * findi y env)
  | Sra(x, y) when memi x env && memi y env -> Int(findi x env / findi y env)
  | FNeg(x) when memf x env -> Float(-.(findf x env))
  | FAdd(x, y) when memf x env && memf y env -> Float(findf x env +. findf y env)
  | FSub(x, y) when memf x env && memf y env -> Float(findf x env -. findf y env)
  | FMul(x, y) when memf x env && memf y env -> Float(findf x env *. findf y env)
  | FDiv(x, y) when memf x env && memf y env -> Float(findf x env /. findf y env)
  | Xor(x, y) when memi x env && memi y env -> Int(findi x env lxor findi y env)
  | IfEq(x, y, n1, n2) when memi x env && memi y env ->
    if findi x env = findi y env then get_kexpr (const_wrapper env n1) else get_kexpr (const_wrapper env n2)
  | IfEq(x, y, n1, n2) when memf x env && memf y env ->
    if findf x env = findf y env then get_kexpr (const_wrapper env n1) else get_kexpr (const_wrapper env n2)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, const_wrapper env n1, const_wrapper env n2)
  | IfLE(x, y, n1, n2) when memi x env && memi y env ->
    if findi x env <= findi y env then get_kexpr (const_wrapper env n1) else get_kexpr (const_wrapper env n2)
  | IfLE(x, y, n1, n2) when memf x env && memf y env ->
    if findf x env <= findf y env then get_kexpr (const_wrapper env n1) else get_kexpr (const_wrapper env n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, const_wrapper env n1, const_wrapper env n2)
  | Let((x, t), n1, n2) -> (* letのケース (caml2html: constfold_let) *)
      let n1' = const_wrapper env n1 in
      let n2' = const_wrapper (M.add x (get_kexpr n1') env) n2 in
      Let((x, t), n1', n2')
  | LetRec({ name = x; args = ys; body = n1 }, n2) ->
      LetRec({ name = x; args = ys; body = const_wrapper env n1 }, const_wrapper env n2)
  | LetTuple(xts, y, n) when memt y env ->
      let temp_node = const_wrapper env n in
      let Loc(_, pos) = n in
      let result_node = List.fold_left2
        (fun e' xt z -> Loc(Let(xt, Loc(Var(z), pos), e'), pos))
        (temp_node)
        xts
        (findt y env)
      in get_kexpr result_node
  | LetTuple(xts, y, n) -> LetTuple(xts, y, const_wrapper env n)
  | Loop(xts, ys, n) -> Loop(xts, ys, const_wrapper env n)
  | e -> e

let f prog =
  let build_global_env globs =
    List.fold_left
      (fun acc g ->
        match g.ginit with
        | GInt i -> M.add g.gname (Int i) acc
        | GFloat d -> M.add g.gname (Float d) acc
        | _ -> acc)
      M.empty globs
  in
  let env0 = build_global_env prog.globals in
  { globals = prog.globals; main = const_wrapper env0 prog.main }
