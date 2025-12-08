open Syntax

let rec pre_wrapper = function
  | Loc(e, pos_start, pos_end) ->
      let e' = pre_processor pos_start pos_end e in
      Loc(e', pos_start, pos_end)
and pre_processor pos_start pos_end = function
  | Unit -> Unit
  | Bool(b) -> Bool(b)
  | Int(i) -> Int(i)
  | Float(d) -> Float(d)
  | Not(e) -> Not(pre_wrapper e)
  | Xor(e1, e2) -> Xor(pre_wrapper e1, pre_wrapper e2)
  | Neg(e) -> Neg(pre_wrapper e)
  | Add(e1, e2) -> Add(pre_wrapper e1, pre_wrapper e2)
  | Sub(e1, e2) -> Sub(pre_wrapper e1, pre_wrapper e2)
  | Mul(e1, e2) -> Mul(pre_wrapper e1, pre_wrapper e2)
  | Div(e1, e2) -> Div(pre_wrapper e1, pre_wrapper e2)
  | FNeg(e) -> FNeg(pre_wrapper e)
  | FAdd(e1, e2) -> FAdd(pre_wrapper e1, pre_wrapper e2)
  | FSub(e1, e2) -> FSub(pre_wrapper e1, pre_wrapper e2)
  | FMul(e1, e2) -> FMul(pre_wrapper e1, pre_wrapper e2)
  | FDiv(e1, e2) -> FDiv(pre_wrapper e1, pre_wrapper e2)
  | Eq(e1, e2) -> Eq(pre_wrapper e1, pre_wrapper e2)
  | LE(e1, e2) -> LE(pre_wrapper e1, pre_wrapper e2)
  | If(e1, e2, e3) -> If(pre_wrapper e1, pre_wrapper e2, pre_wrapper e3)
  | Let((x, ty), e1, e2) ->
      Let((x, ty), pre_wrapper e1, pre_wrapper e2)
  | Var(x) -> Var(x)
  | LetRec(fundef, e) ->
    let old_body = fundef.body in
    (match old_body with
    | Loc(EFun(args, body), pos_s, pos_e) ->  (* LetRecの中にEFunがある場合の前処理 *)
        (* argsをlet recのargsの後ろにくっつける *)
        let new_args = fundef.args @ args in
        let new_fundef = { name = fundef.name; args = new_args; body = pre_wrapper body } in
        LetRec(new_fundef, pre_wrapper e)
    | _ ->  (* 通常のLetRecの前処理 *)
      LetRec({ name = fundef.name;
               args = fundef.args;
               body = pre_wrapper fundef.body },
             pre_wrapper e)
    )
  | EFun (args, body) -> (* 無名関数の前処理 *)
      let ty = Type.Fun(List.map snd args, Type.Var(ref None)) in
      let newvar = Id.gentmp ty in
      let fundef = { name = (newvar, ty); args = args; body = pre_wrapper body } in
      LetRec(fundef, Loc(Var(newvar), pos_start, pos_end))
  | App(e, args) ->
      App(pre_wrapper e, List.map pre_wrapper args)
  | Tuple(es) ->
      Tuple(List.map pre_wrapper es)
  | LetTuple(xts, e1, e2) ->
      LetTuple(xts, pre_wrapper e1, pre_wrapper e2)
  | Array(e1, e2) ->
      Array(pre_wrapper e1, pre_wrapper e2)
  | Get(e1, e2) ->
      Get(pre_wrapper e1, pre_wrapper e2)
  | Put(e1, e2, e3) ->
      Put(pre_wrapper e1, pre_wrapper e2, pre_wrapper e3)