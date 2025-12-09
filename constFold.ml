open KNormal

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
  | Loc(e, pos_start, pos_end) ->
      let e' = const_folder env e in
      Loc(e', pos_start, pos_end)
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
  | IfEq(x, y, e1, e2) when memi x env && memi y env -> if findi x env = findi y env then get_expr (const_wrapper env e1) else get_expr (const_wrapper env e2)
  | IfEq(x, y, e1, e2) when memf x env && memf y env -> if findf x env = findf y env then get_expr (const_wrapper env e1) else get_expr (const_wrapper env e2)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, const_wrapper env e1, const_wrapper env e2)
  | IfLE(x, y, e1, e2) when memi x env && memi y env -> if findi x env <= findi y env then get_expr (const_wrapper env e1) else get_expr (const_wrapper env e2)
  | IfLE(x, y, e1, e2) when memf x env && memf y env -> if findf x env <= findf y env then get_expr (const_wrapper env e1) else get_expr (const_wrapper env e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, const_wrapper env e1, const_wrapper env e2)
  | Let((x, t), e1, e2) -> (* letのケース (caml2html: constfold_let) *)
      let e1' = const_wrapper env e1 in
      let e2' = const_wrapper (M.add x (get_expr e1') env) e2 in
      Let((x, t), e1', e2')
  | LetRec({ name = x; args = ys; body = e1 }, e2) ->
      LetRec({ name = x; args = ys; body = const_wrapper env e1 }, const_wrapper env e2)
  | LetTuple(xts, y, e) when memt y env ->
      let temp_node = const_wrapper env e in
      let pos_s, pos_e =
        match e with
        | Loc(_, s, e) -> s, e
      in
      let result_node = List.fold_left2
        (fun e' xt z -> Loc(Let(xt, Loc(Var(z), pos_s, pos_e), e'), pos_s, pos_e))
        (temp_node)
        xts
        (findt y env)
      in get_expr result_node
  | LetTuple(xts, y, e) -> LetTuple(xts, y, const_wrapper env e)
  | e -> e

let f = const_wrapper M.empty
