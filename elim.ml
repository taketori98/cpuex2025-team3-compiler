open KNormal

let rec pure node = (* 副作用の有無 (caml2html: elim_pure) *)
  let expr = get_expr node in
  match expr with
  | Let(_, e1, e2) | IfEq(_, _, e1, e2) | IfLE(_, _, e1, e2) -> pure e1 && pure e2
  | LetRec(_, e) | LetTuple(_, _, e) -> pure e
  | App _ | Put _ | ExtFunApp _ -> false
  | _ -> true

let rec wrapper = function
  | Loc(e, pos_start, pos_end) ->
      let e' = f e in
      Loc(e', pos_start, pos_end)
and f = function (* 不要定義削除ルーチン本体 (caml2html: elim_f) *)
  | IfEq(x, y, e1, e2) -> IfEq(x, y, wrapper e1, wrapper e2)
  | IfLE(x, y, e1, e2) -> IfLE(x, y, wrapper e1, wrapper e2)
  | Let((x, t), e1, e2) -> (* letの場合 (caml2html: elim_let) *)
      let e1' = wrapper e1 in
      let e2' = wrapper e2 in
      if not (pure e1') || S.mem x (fv_node e2') then Let((x, t), e1', e2') else
      (Format.eprintf "eliminating variable %s@." x;
       get_expr e2')
  | LetRec({ name = (x, t); args = yts; body = e1 }, e2) -> (* let recの場合 (caml2html: elim_letrec) *)
      let e2' = wrapper e2 in
      if S.mem x (fv_node e2') then
        LetRec({ name = (x, t); args = yts; body = wrapper e1 }, e2')
      else
        (Format.eprintf "eliminating function %s@." x;
         get_expr e2')
  | LetTuple(xts, y, e) ->
      let xs = List.map fst xts in
      let e' = wrapper e in
      let live = fv_node e' in
      if List.exists (fun x -> S.mem x live) xs then LetTuple(xts, y, e') else
      (Format.eprintf "eliminating variables %s@." (Id.pp_list xs);
       get_expr e')
  | e -> e
