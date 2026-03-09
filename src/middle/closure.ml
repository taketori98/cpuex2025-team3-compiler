type closure = { entry : Id.l; actual_fv : Id.t list }
open Utility
type node = Loc of expr * Pos.position
and expr = (* クロージャ変換後の式 (caml2html: closure_t) *)
  | Unit
  | Int of int
  | Float of float
  | Neg of Id.t
  | Add of Id.t * Id.t
  | Sub of Id.t * Id.t
  | Sll of Id.t * Id.t
  | Sra of Id.t * Id.t
  | FNeg of Id.t
  | FAdd of Id.t * Id.t
  | FSub of Id.t * Id.t
  | FMul of Id.t * Id.t
  | FDiv of Id.t * Id.t
  | Xor of Id.t * Id.t
  | IfEq of Id.t * Id.t * node * node
  | IfLE of Id.t * Id.t * node * node
  | Let of (Id.t * Type.t) * node * node
  | Var of Id.t
  | MakeCls of (Id.t * Type.t) * closure * node
  | AppCls of Id.t * Id.t list
  | AppDir of Id.l * Id.t list
  | Tuple of Id.t list
  | LetTuple of (Id.t * Type.t) list * Id.t * node
  | Get of Id.t * Id.t
  | Put of Id.t * Id.t * Id.t
  | ExtArray of Id.l
  | Loop of (Id.t * Type.t) list * Id.t list * node
  | Continue of Id.t list
type fundef = { name : Id.l * Type.t;
                args : (Id.t * Type.t) list;
                formal_fv : (Id.t * Type.t) list;
                body : node }
type prog = Prog of global_var list * fundef list * node

let rec fv_node = function
  | Loc(e, _) -> fv e
and fv = function
  | Unit | Int(_) | Float(_) | ExtArray(_) -> S.empty
  | Neg(x) | FNeg(x) -> S.singleton x
  | Add(x, y) | Sub(x, y) | Sll(x, y) | Sra(x, y) | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FDiv(x, y) | Xor(x, y) | Get(x, y) -> S.of_list [x; y]
  | IfEq(x, y, n1, n2)| IfLE(x, y, n1, n2) -> S.add x (S.add y (S.union (fv_node n1) (fv_node n2)))
  | Let((x, _), n1, n2) -> S.union (fv_node n1) (S.remove x (fv_node n2))
  | Var(x) -> S.singleton x
  | MakeCls((x, _), { entry = _; actual_fv = ys }, n) -> S.remove x (S.union (S.of_list ys) (fv_node n))
  | AppCls(x, ys) -> S.of_list (x :: ys)
  | AppDir(_, xs) | Tuple(xs) -> S.of_list xs
  | LetTuple(xts, y, n) -> S.add y (S.diff (fv_node n) (S.of_list (List.map fst xts)))
  | Put(x, y, z) -> S.of_list [x; y; z]
  | Loop(xts, ys, n) ->
      S.diff (S.union (S.of_list ys) (fv_node n)) (S.of_list (List.map fst xts))
  | Continue(xs) -> S.of_list xs

let toplevel : fundef list ref = ref []

let get_expr node =
    match node with
    | Loc(e, _) -> e

let rec closure_wrapper globs env known = function
  | KNormal.Loc(e, pos) ->
      let e' = closure_converter globs env known e in
      Loc(e', pos)
and closure_converter globs env known = function (* クロージャ変換ルーチン本体 (caml2html: closure_g) *)
  | KNormal.Unit -> Unit
  | KNormal.Int(i) -> Int(i)
  | KNormal.Float(d) -> Float(d)
  | KNormal.Neg(x) -> Neg(x)
  | KNormal.Add(x, y) -> Add(x, y)
  | KNormal.Sub(x, y) -> Sub(x, y)
  | KNormal.Sll(x, y) -> Sll(x, y)
  | KNormal.Sra(x, y) -> Sra(x, y)
  | KNormal.FNeg(x) -> FNeg(x)
  | KNormal.FAdd(x, y) -> FAdd(x, y)
  | KNormal.FSub(x, y) -> FSub(x, y)
  | KNormal.FMul(x, y) -> FMul(x, y)
  | KNormal.FDiv(x, y) -> FDiv(x, y)
  | KNormal.Xor(x, y) -> Xor(x, y)
  | KNormal.IfEq(x, y, n1, n2) -> IfEq(x, y, closure_wrapper globs env known n1, closure_wrapper globs env known n2)
  | KNormal.IfLE(x, y, n1, n2) -> IfLE(x, y, closure_wrapper globs env known n1, closure_wrapper globs env known n2)
  | KNormal.Let((x, t), n1, n2) -> Let((x, t), closure_wrapper globs env known n1, closure_wrapper globs (M.add x t env) known n2)
  | KNormal.Var(x) -> Var(x)
  | KNormal.LetRec({ KNormal.name = (x, t); KNormal.args = yts; KNormal.body = n1 }, n2) -> (* 関数定義の場合 (caml2html: closure_letrec) *)
      (* 関数定義let rec x y1 ... yn = e1 in e2の場合は、
         xに自由変数がない(closureを介さずdirectに呼び出せる)
         と仮定し、knownに追加してe1をクロージャ変換してみる *)
      let toplevel_backup = !toplevel in
      let env' = M.add x t env in
      let known' = S.add x known in
      let n1' = closure_wrapper globs (M.add_list yts env') known' n1 in
      (* 本当に自由変数がなかったか、変換結果n1'を確認する *)
      (* 注意: n1'にx自身が変数として出現する場合はclosureが必要!
         (thanks to nuevo-namasute and azounoman; test/cls-bug2.ml参照) *)
      let zs = S.diff (fv_node n1') (S.of_list (List.map fst yts)) in
      let gnames = S.of_list (List.map (fun g -> g.gname) globs) in
      let zs = S.diff zs gnames in
      let known', n1' =
        if S.is_empty zs then known', n1' else
        (* 駄目だったら状態(toplevelの値)を戻して、クロージャ変換をやり直す *)
        (Format.eprintf "free variable(s) %s found in function %s@." (Id.pp_list (S.elements zs)) x;
         Format.eprintf "function %s cannot be directly applied in fact@." x;
         toplevel := toplevel_backup;
         let n1' = closure_wrapper globs (M.add_list yts env') known n1 in
         known, n1') in
      let zs = S.elements (S.diff (fv_node n1') (S.add x (S.of_list (List.map fst yts)))) in (* 自由変数のリスト *)
      let zs = List.filter (fun z -> not (S.mem z (S.of_list (List.map (fun g -> g.gname) globs)))) zs in
      let zts = List.map (fun z ->
        try
          (z, M.find z env')
        with Not_found ->
          failwith (Printf.sprintf "closure: free variable %s not found in env (function %s)@." z x)
      ) zs in (* ここで自由変数zの型を引くために引数envが必要 *)
      toplevel := { name = (Id.L(x), t); args = yts; formal_fv = zts; body = n1' } :: !toplevel; (* トップレベル関数を追加 *)
      let n2' = closure_wrapper globs env' known' n2 in
      if S.mem x (fv_node n2') then (* xが変数としてn2'に出現するか *)
        MakeCls((x, t), { entry = Id.L(x); actual_fv = zs }, n2') (* 出現していたら削除しない *)
      else
        (Format.eprintf "eliminating closure(s) %s@." x;
         get_expr n2') (* 出現しなければMakeClsを削除 *)
  | KNormal.App(x, ys) when S.mem x known -> (* 関数適用の場合 (caml2html: closure_app) *)
      Format.eprintf "directly applying %s@." x;
      AppDir(Id.L(x), ys)
  | KNormal.App(f, xs) -> AppCls(f, xs)
  | KNormal.Tuple(xs) -> Tuple(xs)
  | KNormal.LetTuple(xts, y, n) -> LetTuple(xts, y, closure_wrapper globs (M.add_list xts env) known n)
  | KNormal.Get(x, y) -> Get(x, y)
  | KNormal.Put(x, y, z) -> Put(x, y, z)
  | KNormal.ExtArray(x) -> ExtArray(Id.L(x))
  | KNormal.ExtFunApp(x, ys) -> AppDir(Id.L("min_caml_" ^ x), ys)
    | KNormal.Loop(xts, ys, n) ->
      Loop(xts, ys, closure_wrapper globs (M.add_list xts env) known n)
  | KNormal.Continue(xs) -> Continue(xs)

let f (prog : KNormal.program) =
  toplevel := [];
  let n' = closure_wrapper prog.globals M.empty S.empty prog.main in
  Prog(prog.globals, List.rev !toplevel, n')

(* クロージャ変換後の式を出力する関数 *)
let rec print_node indent (Loc(expr, _)) outchan =
  print_expr indent expr outchan
and print_expr indent expr outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match expr with
  | Unit -> Printf.fprintf outchan "%sUnit\n" pad
  | Int(i) -> Printf.fprintf outchan "%sInt %d\n" pad i
  | Float(d) -> Printf.fprintf outchan "%sFloat %f\n" pad d
  | Neg(x) -> Printf.fprintf outchan "%sNeg %s\n" pad x
  | Add(x, y) -> Printf.fprintf outchan "%sAdd %s, %s\n" pad x y
  | Sub(x, y) -> Printf.fprintf outchan "%sSub %s, %s\n" pad x y
  | Sll(x, y) -> Printf.fprintf outchan "%sMul %s, %s\n" pad x y
  | Sra(x, y) -> Printf.fprintf outchan "%sDiv %s, %s\n" pad x y
  | FNeg(x) -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd(x, y) -> Printf.fprintf outchan "%sFAdd %s, %s\n" pad x y
  | FSub(x, y) -> Printf.fprintf outchan "%sFSub %s, %s\n" pad x y
  | FMul(x, y) -> Printf.fprintf outchan "%sFMul %s, %s\n" pad x y
  | FDiv(x, y) -> Printf.fprintf outchan "%sFDiv %s, %s\n" pad x y
  | Xor(x, y) -> Printf.fprintf outchan "%sXor %s, %s\n" pad x y
  | IfEq(x, y, n1, n2) ->
      Printf.fprintf outchan "%sIfEq (%s, %s) then\n" pad x y;
      print_node (indent + default_indent) n1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_node (indent + default_indent) n2 outchan
  | IfLE(x, y, n1, n2) ->
      Printf.fprintf outchan "%sIfLE (%s, %s) then\n" pad x y;
      print_node (indent + default_indent) n1 outchan;
      Printf.fprintf outchan "%selse\n" pad;
      print_node (indent + default_indent) n2 outchan
  | Let((x, t), n1, n2) ->
      Printf.fprintf outchan "%sLet (%s, %s) =\n" pad x (Type.display_type t);
      print_node (indent + default_indent) n1 outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_node (indent + default_indent) n2 outchan
  | Var(x) -> Printf.fprintf outchan "%sVar %s\n" pad x
  | MakeCls((x, t), { entry = Id.L(l); actual_fv = ys }, n) ->
      Printf.fprintf outchan "%sMakeCls (%s, %s, {%s, [%s]}) in\n"
        pad x (Type.display_type t) l (Id.pp_list ys);
      print_node (indent + default_indent) n outchan
  | AppCls(x, ys) -> Printf.fprintf outchan "%sAppCls (%s, [%s])\n" pad x (Id.pp_list ys)
  | AppDir(Id.L(x), ys) -> Printf.fprintf outchan "%sAppDir (%s, [%s])\n" pad x (Id.pp_list ys)
  | Tuple(xs) -> Printf.fprintf outchan "%sTuple [%s]\n" pad (Id.pp_list xs)
  | LetTuple(xts, y, n) ->
      Printf.fprintf outchan "%sLetTuple ([%s], %s) in\n" pad (String.concat ", " (List.map (fun (x, t) -> x ^ ":" ^ Type.display_type t) xts)) y;
      print_node (indent + default_indent) n outchan
  | Get(x, y) -> Printf.fprintf outchan "%sGet (%s, %s)\n" pad x y
  | Put(x, y, z) -> Printf.fprintf outchan "%sPut (%s, %s, %s)\n" pad x y z
  | ExtArray(Id.L(x)) -> Printf.fprintf outchan "%sExtArray %s\n" pad x
  | Loop(xts, ys, n) ->
    let loop_vars_str = String.concat ", " (List.map (fun (x, t) -> x ^ ": " ^ Type.display_type t) xts) in
    let initial_values_str = String.concat ", " ys in
    Printf.fprintf outchan "%sLoop (%s) with initial values [%s]\n" pad loop_vars_str initial_values_str;
    print_node (indent + default_indent) n outchan
  | Continue(xs) ->
    let vars_str = String.concat ", " xs in
    Printf.fprintf outchan "%sContinue with [%s]\n" pad vars_str

let print_fundef indent { name = (Id.L(fname), typ); args; formal_fv; body } outchan =
  let pad = String.make indent ' ' in
  Printf.fprintf outchan "%sFun %s : %s\n" pad fname (Type.display_type typ);
  Printf.fprintf outchan "%s  Args: [%s]\n" pad (String.concat ", " (List.map (fun (x, t) -> x ^ ":" ^ Type.display_type t) args));
  Printf.fprintf outchan "%s  FVs: [%s]\n" pad (String.concat ", " (List.map (fun (x, t) -> x ^ ":" ^ Type.display_type t) formal_fv));
  Printf.fprintf outchan "%s  Body:\n" pad;
  print_node (indent + 4) body outchan

let print_prog indent (Prog(globs, fundefs, main)) outchan =
  List.iter (fun g -> Utility.print_global outchan g) globs;
  List.iter (fun fd -> print_fundef indent fd outchan) fundefs;
  Printf.fprintf outchan "%sMain:\n" (String.make indent ' ');
  print_node (indent + 2) main outchan