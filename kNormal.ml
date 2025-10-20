(* give names to intermediate values (K-normalization) *)

type node = Loc of expr * Lexing.position * Lexing.position
and expr =
  | Unit
  | Int of int
  | Float of float
  | Neg of Id.t
  | Add of Id.t * Id.t
  | Sub of Id.t * Id.t
  | FNeg of Id.t
  | FAdd of Id.t * Id.t
  | FSub of Id.t * Id.t
  | FMul of Id.t * Id.t
  | FDiv of Id.t * Id.t
  | IfEq of Id.t * Id.t * node * node (* 比較 + 分岐 (caml2html: knormal_branch) *)
  | IfLE of Id.t * Id.t * node * node (* 比較 + 分岐 *)
  | Let of (Id.t * Type.t) * node * node
  | Var of Id.t
  | LetRec of fundef * node
  | App of Id.t * Id.t list
  | Tuple of Id.t list
  | LetTuple of (Id.t * Type.t) list * Id.t * node
  | Get of Id.t * Id.t
  | Put of Id.t * Id.t * Id.t
  | ExtArray of Id.t
  | ExtFunApp of Id.t * Id.t list
and fundef = { name : Id.t * Type.t; args : (Id.t * Type.t) list; body : node }

let rec fv_node = function
  | Loc (e, _, _) -> fv e
and fv = function (* 式に出現する（自由な）変数 (caml2html: knormal_fv) *)
  | Unit | Int(_) | Float(_) | ExtArray(_) -> S.empty
  | Neg(x) | FNeg(x) -> S.singleton x
  | Add(x, y) | Sub(x, y) | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FDiv(x, y) | Get(x, y) -> S.of_list [x; y]
  | IfEq(x, y, e1, e2) | IfLE(x, y, e1, e2) -> S.add x (S.add y (S.union (fv_node e1) (fv_node e2)))
  | Let((x, t), e1, e2) -> S.union (fv_node e1) (S.remove x (fv_node e2))
  | Var(x) -> S.singleton x
  | LetRec({ name = (x, t); args = yts; body = e1 }, e2) ->
      let zs = S.diff (fv_node e1) (S.of_list (List.map fst yts)) in
      S.diff (S.union zs (fv_node e2)) (S.singleton x)
  | App(x, ys) -> S.of_list (x :: ys)
  | Tuple(xs) | ExtFunApp(_, xs) -> S.of_list xs
  | Put(x, y, z) -> S.of_list [x; y; z]
  | LetTuple(xs, y, e) -> S.add y (S.diff (fv_node e) (S.of_list (List.map fst xs)))

let insert_let_node pos_start pos_end (e, t) k = (* letを挿入する補助関数 (caml2html: knormal_insert) *)
  match e with
  | Var(x) -> k x
  | _ ->
      let x = Id.gentmp t in
      let e', t' = k x in
      let node_e = Loc(e, pos_start, pos_end) in
      Let((x, t), node_e, e'), t'

let pos expr pos_start pos_end = Syntax.Loc(expr, pos_start, pos_end)

let rec knormal_wrapper env = function
  | Syntax.Loc(e, pos_start, pos_end) -> knormal_applier env pos_start pos_end e
and knormal_applier env pos_start pos_end = (* K正規化ルーチン本体 (caml2html: knormal_g) *)
  let make_pos expr = pos expr pos_start pos_end in
  function
  | Syntax.Unit -> Unit, Type.Unit
  | Syntax.Bool(b) -> Int(if b then 1 else 0), Type.Int (* 論理値true, falseを整数1, 0に変換 (caml2html: knormal_bool) *)
  | Syntax.Int(i) -> Int(i), Type.Int
  | Syntax.Float(d) -> Float(d), Type.Float
  | Syntax.Not(e) ->
      let node = make_pos (Syntax.If(e, make_pos (Syntax.Bool(false)), make_pos (Syntax.Bool(true)))) in
      knormal_wrapper env node
  | Syntax.Neg(e) ->
      insert_let_node pos_start pos_end (knormal_wrapper env e)
        (fun x -> Neg(x), Type.Int)
  | Syntax.Add(e1, e2) -> (* 足し算のK正規化 (caml2html: knormal_add) *)
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> Add(x, y), Type.Int))
  | Syntax.Sub(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> Sub(x, y), Type.Int))
  | Syntax.FNeg(e) ->
      insert_let_node pos_start pos_end (knormal_applier env e)
        (fun x -> FNeg(x), Type.Float)
  | Syntax.FAdd(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> FAdd(x, y), Type.Float))
  | Syntax.FSub(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> FSub(x, y), Type.Float))
  | Syntax.FMul(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> FMul(x, y), Type.Float))
  | Syntax.FDiv(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y -> FDiv(x, y), Type.Float))
  | Syntax.Eq _ | Syntax.LE _ as cmp ->
      knormal_applier env pos_start pos_end (Syntax.If(cmp, Syntax.Bool(true), Syntax.Bool(false)))
  | Syntax.If(Syntax.Not(e1), e2, e3) -> knormal_applier env pos_start pos_end (Syntax.If(e1, e3, e2)) (* notによる分岐を変換 (caml2html: knormal_not) *)
  | Syntax.If(Syntax.Eq(e1, e2), e3, e4) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y ->
              let e3', t3 = knormal_applier env pos_start pos_end e3 in
              let e4', t4 = knormal_applier env pos_start pos_end e4 in
              IfEq(x, y, e3', e4'), t3))
  | Syntax.If(Syntax.LE(e1, e2), e3, e4) ->
      insert_let_node pos_start pos_end (knormal_applier env e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env e2)
            (fun y ->
              let e3', t3 = knormal_applier env pos_start pos_end e3 in
              let e4', t4 = knormal_applier env pos_start pos_end e4 in
              IfLE(x, y, e3', e4'), t3))
  | Syntax.If(e1, e2, e3) -> knormal_applier env pos_start pos_end (Syntax.If(Syntax.Eq(e1, Syntax.Bool(false)), e3, e2)) (* 比較のない分岐を変換 (caml2html: knormal_if) *)
  | Syntax.Let((x, t), e1, e2) ->
      let e1', t1 = knormal_applier env pos_start pos_end e1 in
      let e2', t2 = knormal_applier (M.add x t env) pos_start pos_end e2 in
      Let((x, t), e1', e2'), t2
  | Syntax.Var(x) when M.mem x env -> Var(x), M.find x env
  | Syntax.Var(x) -> (* 外部配列の参照 (caml2html: knormal_extarray) *)
      (match M.find x !Typing.extenv with
      | Type.Array(_) as t -> ExtArray x, t
      | _ -> failwith (Printf.sprintf "external variable %s does not have an array type" x))
  | Syntax.LetRec({ Syntax.name = (x, t); Syntax.args = yts; Syntax.body = e1 }, e2) ->
      let env' = M.add x t env in
      let e2', t2 = knormal_applier env' pos_start pos_end e2 in
      let e1', t1 = knormal_applier (M.add_list yts env') pos_start pos_end e1 in
      LetRec({ name = (x, t); args = yts; body = e1' }, e2'), t2
  | Syntax.App(Syntax.Var(f), e2s) when not (M.mem f env) -> (* 外部関数の呼び出し (caml2html: knormal_extfunapp) *)
      (match M.find f !Typing.extenv with
      | Type.Fun(_, t) ->
          let rec bind xs = function (* "xs" are identifiers for the arguments *)
            | [] -> ExtFunApp(f, xs), t
            | e2 :: e2s ->
                insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e2)
                  (fun x -> bind (xs @ [x]) e2s) in
          bind [] e2s (* left-to-right evaluation *)
      | _ -> assert false)
  | Syntax.App(e1, e2s) ->
      (match knormal_applier env pos_start pos_end e1 with
      | _, Type.Fun(_, t) as g_e1 ->
          insert_let_node pos_start pos_end g_e1
            (fun f ->
              let rec bind xs = function (* "xs" are identifiers for the arguments *)
                | [] -> App(f, xs), t
                | e2 :: e2s ->
                    insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e2)
                      (fun x -> bind (xs @ [x]) e2s) in
              bind [] e2s) (* left-to-right evaluation *)
      | _ -> assert false)
  | Syntax.Tuple(es) ->
      let rec bind xs ts = function (* "xs" and "ts" are identifiers and types for the elements *)
        | [] -> Tuple(xs), Type.Tuple(ts)
        | e :: es ->
            let _, t as g_e = knormal_applier env pos_start pos_end e in
            insert_let_node pos_start pos_end g_e
              (fun x -> bind (xs @ [x]) (ts @ [t]) es) in
      bind [] [] es
  | Syntax.LetTuple(xts, e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e1)
        (fun y ->
          let e2', t2 = knormal_applier (M.add_list xts env) pos_start pos_end e2 in
          LetTuple(xts, y, e2'), t2)
  | Syntax.Array(e1, e2) ->
      insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e1)
        (fun x ->
          let _, t2 as g_e2 = knormal_applier env pos_start pos_end e2 in
          insert_let_node pos_start pos_end g_e2
            (fun y ->
              let l =
                match t2 with
                | Type.Float -> "create_float_array"
                | _ -> "create_array" in
              ExtFunApp(l, [x; y]), Type.Array(t2)))
  | Syntax.Get(e1, e2) ->
      (match knormal_applier env pos_start pos_end e1 with
      |        _, Type.Array(t) as g_e1 ->
          insert_let_node pos_start pos_end g_e1
            (fun x -> insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e2)
                (fun y -> Get(x, y), t))
      | _ -> assert false)
  | Syntax.Put(e1, e2, e3) ->
      insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e1)
        (fun x -> insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e2)
            (fun y -> insert_let_node pos_start pos_end (knormal_applier env pos_start pos_end e3)
                (fun z -> Put(x, y, z), Type.Unit)))

let f e = fst (knormal_applier M.empty e)

(* K-normal形を出力する関数 *)
let rec print_knormal indent t outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match t with
  | Unit -> Printf.fprintf outchan "%sUnit\n" pad
  | Int i -> Printf.fprintf outchan "%sInt %d\n" pad i
  | Float f -> Printf.fprintf outchan "%sFloat %f\n" pad f
  | Neg x -> Printf.fprintf outchan "%sNeg %s\n" pad x
  | Add (x, y) -> Printf.fprintf outchan "%sAdd (%s, %s)\n" pad x y
  | Sub (x, y) -> Printf.fprintf outchan "%sSub (%s, %s)\n" pad x y
  | FNeg x -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd (x, y) -> Printf.fprintf outchan "%sFAdd (%s, %s)\n" pad x y
  | FSub (x, y) -> Printf.fprintf outchan "%sFSub (%s, %s)\n" pad x y
  | FMul (x, y) -> Printf.fprintf outchan "%sFMul (%s, %s)\n" pad x y
  | FDiv (x, y) -> Printf.fprintf outchan "%sFDiv (%s, %s)\n" pad x y
  | IfEq (x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfEq (%s, %s)\n" pad x y;
      Printf.fprintf outchan "%sthen\n" (pad ^ String.make default_indent ' ');
      print_knormal (indent + default_indent * 2) e1 outchan;
      Printf.fprintf outchan "%selse\n" (pad ^ String.make default_indent ' ');
      print_knormal (indent + default_indent * 2) e2 outchan
  | IfLE (x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfLE (%s, %s)\n" pad x y;
      Printf.fprintf outchan "%sthen\n" (pad ^ String.make default_indent ' ');
      print_knormal (indent + default_indent * 2) e1 outchan;
      Printf.fprintf outchan "%selse\n" (pad ^ String.make default_indent ' ');
      print_knormal (indent + default_indent * 2) e2 outchan
  | Let ((x, t), e1, e2) ->
      Printf.fprintf outchan "%sLet (%s, %s) =\n" pad x (Type.display_type t);
      print_knormal (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_knormal (indent + default_indent) e2 outchan
  | Var x -> Printf.fprintf outchan "%sVar %s\n" pad x
  | LetRec ({ name = (x, t); args = yts; body = e1 }, e2) ->
      let args_str = String.concat ", " (List.map (fun (y, t) -> y ^ ": " ^ Type.display_type t) yts) in
      Printf.fprintf outchan "%sLetRec %s: %s (%s) =\n" pad x (Type.display_type t) args_str;
      print_knormal (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_knormal (indent + default_indent) e2 outchan
  | App (x, ys) ->
      let args_str = String.concat ", " ys in
      Printf.fprintf outchan "%sApp (%s, [%s])\n" pad x args_str
  | Tuple xs ->
      let elems_str = String.concat ", " xs in
      Printf.fprintf outchan "%sTuple [%s]\n" pad elems_str
  | LetTuple (xts, y, e) ->
      let bindings_str = String.concat ", " (List.map (fun (x, t) -> x ^ ": " ^ Type.display_type t) xts) in
      Printf.fprintf outchan "%sLetTuple (%s) = %s in\n" pad bindings_str y;
      print_knormal (indent + default_indent) e outchan
  | Get (x, y) -> Printf.fprintf outchan "%sGet (%s, %s)\n" pad x y
  | Put (x, y, z) -> Printf.fprintf outchan "%sPut (%s, %s, %s)\n" pad x y z
  | ExtArray x -> Printf.fprintf outchan "%sExtArray %s\n" pad x
  | ExtFunApp (x, ys) ->
      let args_str = String.concat ", " ys in
      Printf.fprintf outchan "%sExtFunApp (%s, [%s])\n" pad x args_str