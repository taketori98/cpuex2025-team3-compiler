open KNormal

let rec pure node = (* 副作用の有無 (caml2html: elim_pure) *)
  let expr = get_kexpr node in
  match expr with
  | Let(_, n1, n2) | IfEq(_, _, n1, n2) | IfLE(_, _, n1, n2) -> pure n1 && pure n2
  | LetRec(_, n) | LetTuple(_, _, n) | Loop(_, _, n) -> pure n
  | App _ | Put _ | ExtFunApp _ -> false
  | _ -> true

let rec wrapper = function
  | Loc(e, pos) ->
      let e' = elim_reduce e in
      Loc(e', pos)
and elim_reduce = function (* 不要定義削除ルーチン本体 (caml2html: elim_f) *)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, wrapper n1, wrapper n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, wrapper n1, wrapper n2)
  | Let((x, t), n1, n2) -> (* letの場合 (caml2html: elim_let) *)
      let n1' = wrapper n1 in
      let n2' = wrapper n2 in
      if not (pure n1') || S.mem x (fv_node n2') then Let((x, t), n1', n2') else
      (Format.eprintf "eliminating variable %s@." x;
       get_kexpr n2')
  | LetRec({ name = (x, t); args = yts; body = n1 }, n2) -> (* let recの場合 (caml2html: elim_letrec) *)
      let n2' = wrapper n2 in
      if S.mem x (fv_node n2') then
        LetRec({ name = (x, t); args = yts; body = wrapper n1 }, n2')
      else
        (Format.eprintf "eliminating function %s@." x;
         get_kexpr n2')
  | LetTuple(xts, y, n) ->
      let xs = List.map fst xts in
      let n' = wrapper n in
      let live = fv_node n' in
      if List.exists (fun x -> S.mem x live) xs then LetTuple(xts, y, n') else
      (Format.eprintf "eliminating variables %s@." (Id.pp_list xs);
       get_kexpr n')
  | Loop(xts, ys, n) -> Loop(xts, ys, wrapper n)
  | e -> e

let f prog = { globals = prog.globals; main = wrapper prog.main }
