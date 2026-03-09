open KNormal

(* インライン展開する関数の最大サイズ (caml2html: inline_threshold) *)
let threshold = ref 0 (* Mainで-inlineオプションによりセットされる *)

let rec size = function
  | IfEq(_, _, n1, n2) | IfLE(_, _, n1, n2)
  | Let(_, n1, n2) | LetRec({ name = _; args = _; body = n1; _ }, n2) -> 1 + size (get_kexpr n1) + size (get_kexpr n2)
  | LetTuple(_, _, n) | Loop(_, _, n) -> 1 + size (get_kexpr n)
  | _ -> 1

let rec inline_wrapper env = function
  | Loc(e, pos) ->
      let e' = inline_expander env e in
      Loc(e', pos)
and inline_expander env = function (* インライン展開ルーチン本体 (caml2html: inline_g) *)
  | IfEq(x, y, n1, n2) -> IfEq(x, y, inline_wrapper env n1, inline_wrapper env n2)
  | IfLE(x, y, n1, n2) -> IfLE(x, y, inline_wrapper env n1, inline_wrapper env n2)
  | Let(xt, n1, n2) -> Let(xt, inline_wrapper env n1, inline_wrapper env n2)
  | LetRec({ name = (x, t); args = yts; body = n1 }, n2) -> (* 関数定義の場合 (caml2html: inline_letrec) *)
      let env = if size (get_kexpr n1) > !threshold then env else M.add x (yts, n1) env in
      LetRec({ name = (x, t); args = yts; body = inline_wrapper env n1}, inline_wrapper env n2)
  | App(x, ys) when M.mem x env -> (* 関数適用の場合 (caml2html: inline_app) *)
      let (zs, n) = M.find x env in
      Format.eprintf "inlining %s@." x;
      let env' =
        List.fold_left2
          (fun env' (z, _) y -> M.add z y env')
          M.empty
          zs
          ys in
      get_kexpr (Alpha.alpha_wrapper env' n)
  | LetTuple(xts, y, n) -> LetTuple(xts, y, inline_wrapper env n)
  | Loop(xts, ys, n) -> Loop(xts, ys, inline_wrapper env n)
  | e -> e

let f prog = { globals = prog.globals; main = inline_wrapper M.empty prog.main }
