open KNormal

let find x env = try M.find x env with Not_found -> x (* 置換のための関数 (caml2html: beta_find) *)

let rec beta_wrapper env = function
    | Loc(e, pos) ->
        let e' = beta_reducer env e in
        Loc(e', pos)
and beta_reducer env = function (* β簡約ルーチン本体 (caml2html: beta_g) *)
  | Unit -> Unit
  | Int(i) -> Int(i)
  | Float(d) -> Float(d)
  | Neg(x) -> Neg(find x env)
  | Add(x, y) -> Add(find x env, find y env)
  | Sub(x, y) -> Sub(find x env, find y env)
  | Sll(x, y) -> Sll(find x env, find y env)
  | Sra(x, y) -> Sra(find x env, find y env)
  | FNeg(x) -> FNeg(find x env)
  | FAdd(x, y) -> FAdd(find x env, find y env)
  | FSub(x, y) -> FSub(find x env, find y env)
  | FMul(x, y) -> FMul(find x env, find y env)
  | FDiv(x, y) -> FDiv(find x env, find y env)
  | Xor(x, y) -> Xor(find x env, find y env)
  | IfEq(x, y, n1, n2) -> IfEq(find x env, find y env, beta_wrapper env n1, beta_wrapper env n2)
  | IfLE(x, y, n1, n2) -> IfLE(find x env, find y env, beta_wrapper env n1, beta_wrapper env n2)
  | Let((x, t), n1, n2) -> (* letのβ簡約 (caml2html: beta_let) *)
      (match beta_wrapper env n1 with
      | Loc(Var(y), _) ->
          Format.eprintf "beta-reducing %s = %s@." x y;
          get_kexpr (beta_wrapper (M.add x y env) n2)
      | Loc(_, _) as n1' ->
          let n2' = beta_wrapper env n2 in
          Let((x, t), n1', n2'))
  | LetRec({ name = xt; args = yts; body = n1 }, n2) ->
      LetRec({ name = xt; args = yts; body = beta_wrapper env n1 }, beta_wrapper env n2)
  | Var(x) -> Var(find x env) (* 変数を置換 (caml2html: beta_var) *)
  | Tuple(xs) -> Tuple(List.map (fun x -> find x env) xs)
  | LetTuple(xts, y, n) -> LetTuple(xts, find y env, beta_wrapper env n)
  | Get(x, y) -> Get(find x env, find y env)
  | Put(x, y, z) -> Put(find x env, find y env, find z env)
  | App(g, xs) -> App(find g env, List.map (fun x -> find x env) xs)
  | ExtArray(x) -> ExtArray(x)
  | ExtFunApp(x, ys) -> ExtFunApp(x, List.map (fun y -> find y env) ys)
  | Loop(xts, ys, n) ->
      Loop(xts, List.map (fun y -> find y env) ys, beta_wrapper env n)
  | Continue(xs) -> Continue(List.map (fun x -> find x env) xs)

let f = beta_wrapper M.empty
