(* give names to intermediate values (K-normalization) *)

type node = Loc of expr * Pos.position
and expr =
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
  | Loop of (Id.t * Type.t) list * Id.t list * node (* ループ変数 * 初期値 * 中身  *)
  | Continue of Id.t list (* 次のループに渡す変数 *)
and fundef = { name : Id.t * Type.t; args : (Id.t * Type.t) list; body : node }

type static_value =
  | SInt of int
  | SFloat of float
  | SGlobal of Id.t
  | STuple of static_value list
  | SInit of int * global_init
and global_init =
  | GInt of int
  | GFloat of float
  | GTuple of static_value list
  | GArray of { allocator : Id.t; length : int; init : static_value }

type global_var = { gname : Id.t; gtype : Type.t; ginit : global_init }

type program = { globals : global_var list; main : node }

let find_global_const globs id =
  try
    let g = List.find (fun g -> g.gname = id) globs in
    match g.ginit with
    | GInt i -> Some (Int i)
    | GFloat d -> Some (Float d)
    | _ -> None
  with Not_found -> None

let rec fv_node = function
  | Loc (e, _) -> fv e
and fv = function (* 式に出現する（自由な）変数 (caml2html: knormal_fv) *)
  | Unit | Int(_) | Float(_) | ExtArray(_) -> S.empty
  | Neg(x) | FNeg(x) -> S.singleton x
  | Add(x, y) | Sub(x, y) | Sll(x, y) | Sra(x, y) | FAdd(x, y) | FSub(x, y) | FMul(x, y) | FDiv(x, y) | Xor(x, y) | Get(x, y) -> S.of_list [x; y]
  | IfEq(x, y, n1, n2) | IfLE(x, y, n1, n2) -> S.add x (S.add y (S.union (fv_node n1) (fv_node n2)))
  | Let((x, _), n1, n2) -> S.union (fv_node n1) (S.remove x (fv_node n2))
  | Var(x) -> S.singleton x
  | LetRec({ name = (x, _); args = yts; body = n1 }, n2) ->
      let zs = S.diff (fv_node n1) (S.of_list (List.map fst yts)) in
      S.diff (S.union zs (fv_node n2)) (S.singleton x)
  | Loop(xts, ys, n) ->
      S.diff (S.union (S.of_list ys) (fv_node n)) (S.of_list (List.map fst xts))
  | App(x, ys) -> S.of_list (x :: ys)
  | Tuple(xs) | ExtFunApp(_, xs) | Continue(xs) -> S.of_list xs
  | Put(x, y, z) -> S.of_list [x; y; z]
  | LetTuple(xs, y, n) -> S.add y (S.diff (fv_node n) (S.of_list (List.map fst xs)))

let insert_let pos (node, t) k = (* letを挿入する補助関数 (caml2html: knormal_insert) *)
  match node with
  | Loc(Var(x), _) -> k x
  | _ ->
      let x = Id.gentmp t in
      let e', t' = k x in
      let make_node expr = Loc(expr, pos) in
      Let((x, t), node, make_node e'), t'

let make_snode_base expr pos = Syntax.Loc(expr, pos)
let make_knode_base expr pos = Loc(expr, pos)
let get_kexpr node =
    match node with
    | Loc(e, _) -> e

let rec knormal_wrapper env = function
  | Syntax.Loc(e, pos) ->
    let (expr, ty) = knormal_applier env pos e in
    Loc(expr, pos), ty
and knormal_applier env pos = (* K正規化ルーチン本体 (caml2html: knormal_g) *)
  let make_snode expr = make_snode_base expr pos in
  function
  | Syntax.Unit -> Unit, Type.Unit
  | Syntax.Bool(b) -> Int(if b then 1 else 0), Type.Int (* 論理値true, falseを整数1, 0に変換 (caml2html: knormal_bool) *)
  | Syntax.Int(i) -> Int(i), Type.Int
  | Syntax.Float(d) -> Float(d), Type.Float
  | Syntax.Not(n) ->
      knormal_applier env pos (Syntax.Xor(n, make_snode (Syntax.Bool(true))))
  | Syntax.Xor(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> Xor(x, y), Type.Int)) (* 型検査を通っているから最後はint *)
  | Syntax.Neg(n) ->
      insert_let pos (knormal_wrapper env n)
        (fun x -> Neg(x), Type.Int)
  | Syntax.Add(n1, n2) -> (* 足し算のK正規化 (caml2html: knormal_add) *)
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> Add(x, y), Type.Int))
  | Syntax.Sub(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> Sub(x, y), Type.Int))
  | Syntax.Sll(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> Sll(x, y), Type.Int))
  | Syntax.Sra(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> Sra(x, y), Type.Int))
  | Syntax.FNeg(n) ->
      insert_let pos (knormal_wrapper env n)
        (fun x -> FNeg(x), Type.Float)
  | Syntax.FAdd(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> FAdd(x, y), Type.Float))
  | Syntax.FSub(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> FSub(x, y), Type.Float))
  | Syntax.FMul(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> FMul(x, y), Type.Float))
  | Syntax.FDiv(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> FDiv(x, y), Type.Float))
  | Syntax.Eq _ | Syntax.LE _ as cmp ->
      let new_expr = Syntax.If(make_snode cmp, make_snode (Syntax.Bool(true)), make_snode (Syntax.Bool(false)) ) in
      knormal_applier env pos new_expr
  | Syntax.If(Loc(Syntax.Not(n1), _), n2, n3) ->
      knormal_applier env pos (Syntax.If(n1, n3, n2)) (* notによる分岐を変換 (caml2html: knormal_not) *)
  | Syntax.If(Loc(Syntax.Eq(n1, n2), _), n3, n4) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y ->
              let n3', t3 = knormal_wrapper env n3 in
              let n4', _ = knormal_wrapper env n4 in
              IfEq(x, y, n3', n4'), t3))
  | Syntax.If(Loc(Syntax.LE(n1, n2), _), n3, n4) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y ->
              let n3', t3 = knormal_wrapper env n3 in
              let n4', _ = knormal_wrapper env n4 in
              IfLE(x, y, n3', n4'), t3))
  | Syntax.If(n1, n2, n3) ->
    let new_expr = Syntax.If(make_snode (Syntax.Eq(n1, make_snode (Syntax.Bool(false)))), n3, n2) in
    knormal_applier env pos new_expr
  | Syntax.Let((x, t), n1, n2) ->
      let n1', _ = knormal_wrapper env n1 in
      let n2', t2 = knormal_wrapper (M.add x t env) n2 in
      Let((x, t), n1', n2'), t2
  | Syntax.Var(x) when M.mem x env -> Var(x), M.find x env
  | Syntax.Var(x) -> (* 外部配列の参照 (caml2html: knormal_extarray) *)
      (match M.find x !Typing.extenv with
      | Type.Array(_) as t -> ExtArray x, t
      | t -> failwith (Printf.sprintf "external variable %s does not have an array type: %s" x (Type.display_type t)))
  | Syntax.LetRec({ Syntax.name = (x, t); Syntax.args = yts; Syntax.body = n1 }, n2) ->
      let env' = M.add x t env in
      let n2', t2 = knormal_wrapper env' n2 in
      let n1', _ = knormal_wrapper (M.add_list yts env') n1 in
      LetRec({ name = (x, t); args = yts; body = n1' }, n2'), t2
  | Syntax.App(Loc(Syntax.Var(f), _), n2s) when not (M.mem f env) -> (* 外部関数の呼び出し (caml2html: knormal_extfunapp) *)
      (match M.find f !Typing.extenv with
      | Type.Fun(_, t) ->
          let rec bind xs = function (* "xs" are identifiers for the arguments *)
            | [] -> ExtFunApp(f, xs), t
            | n2 :: n2s ->
                insert_let pos (knormal_wrapper env n2)
                  (fun x -> bind (xs @ [x]) n2s) in
          bind [] n2s (* left-to-right evaluation *)
      | _ -> assert false)
  | Syntax.EFun(_, _) -> assert false (* 本来は除去されているべき *)
  | Syntax.App(n1, n2s) ->
      let (n1_node, n1_ty) = knormal_wrapper env n1 in
      let rec applier n1_node n1_ty n2s =
        (match n2s with
        | [] -> (get_kexpr n1_node), n1_ty
        | _ ->
          (match (n1_node, n1_ty) with
          | _, Type.Fun(param_types, ret_t) as applier_n1 ->
              let param_len = List.length param_types in
              let arg_len = List.length n2s in
              let insert_let_in_args args rest_params =
                insert_let pos applier_n1
                  (fun f ->
                    let rec bind xs = function (* "xs" are identifiers for the arguments *)
                      | [] -> App(f, xs @ rest_params), ret_t
                      | n2 :: n2s ->
                          insert_let pos (knormal_wrapper env n2)
                            (fun x -> bind (xs @ [x]) n2s) in
                    bind [] args) (* left-to-right evaluation *)
              in
              if param_len > arg_len then
                (* 部分適用 *)
                (let (_, remaining_params) = Utility.split_at arg_len param_types in
                let generated_id = List.map (fun t -> (Id.gentmp t, t)) remaining_params in
                let rest_params = List.map (fun (id, _) -> id) generated_id in
                let (app_expr, app_ty) = insert_let_in_args n2s rest_params in
                let fun_type = Type.Fun(remaining_params, app_ty) in
                let fun_var = Id.gentmp fun_type in
                let fun_def = { name = (fun_var, fun_type); args = generated_id; body = Loc(app_expr, pos) } in
                LetRec(fun_def, Loc(Var(fun_var), pos)), fun_type)
              else
                (let (applied_args, remaining_args) = Utility.split_at param_len n2s in
                let (app_expr, _) = insert_let_in_args applied_args [] in
                applier (Loc(app_expr, pos)) ret_t remaining_args)
          | _ -> assert false)
        )
      in applier n1_node n1_ty n2s
  | Syntax.Tuple(ns) ->
      let rec bind xs ts = function (* "xs" and "ts" are identifiers and types for the elements *)
        | [] -> Tuple(xs), Type.Tuple(ts)
        | n :: ns ->
            let _, t as g_e = knormal_wrapper env n in
            insert_let pos g_e
              (fun x -> bind (xs @ [x]) (ts @ [t]) ns) in
      bind [] [] ns
  | Syntax.LetTuple(xts, n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun y ->
          let n2', t2 = knormal_wrapper (M.add_list xts env) n2 in
          LetTuple(xts, y, n2'), t2)
  | Syntax.Array(n1, n2) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x ->
          let _, t2 as applier_n2 = knormal_wrapper env n2 in
          insert_let pos applier_n2
            (fun y ->
              let l =
                match t2 with
                | Type.Float -> "create_float_array"
                | _ -> "create_array" in
              ExtFunApp(l, [x; y]), Type.Array(t2)))
  | Syntax.Get(n1, n2) ->
      (match knormal_wrapper env n1 with
      |        _, Type.Array(t) as applier_n1 ->
          insert_let pos applier_n1
            (fun x -> insert_let pos (knormal_wrapper env n2)
                (fun y -> Get(x, y), t))
      | _ -> assert false)
  | Syntax.Put(n1, n2, n3) ->
      insert_let pos (knormal_wrapper env n1)
        (fun x -> insert_let pos (knormal_wrapper env n2)
            (fun y -> insert_let pos (knormal_wrapper env n3)
                (fun z -> Put(x, y, z), Type.Unit)))

let f n = fst (knormal_wrapper M.empty n)

let print_global outchan { gname; gtype; ginit } =
  let rec print_static_value = function
    | SInt i -> Printf.sprintf "%d" i
    | SFloat f -> Printf.sprintf "%f" f
    | SGlobal x -> x
    | STuple xs ->
        Printf.sprintf "(%s)" (String.concat ", " (List.map print_static_value xs))
    | SInit (obj_id, g) -> Printf.sprintf "#%d:%s" obj_id (print_ginit g)
  and print_ginit = function
    | GInt i -> Printf.sprintf "GInt %d" i
    | GFloat f -> Printf.sprintf "GFloat %f" f
    | GTuple xs ->
        Printf.sprintf "GTuple (%s)" (String.concat ", " (List.map print_static_value xs))
    | GArray { allocator; length; init } ->
        Printf.sprintf "GArray allocator=%s length=%d init=%s" allocator length (print_static_value init)
  in
  Printf.fprintf outchan "Global %s : %s = %s\n" gname (Type.display_type gtype) (print_ginit ginit)

(* K-normal形を出力する関数 *)
let rec print_node indent n outchan =
  match n with
  | Loc(e, _) -> print_expr indent e outchan
  (* | Loc(e, pos_start, pos_end) ->
      Printf.fprintf outchan "%sLoc (from %d:%d to %d:%d)\n" pad
        pos_start.Lexing.pos_lnum (pos_start.Lexing.pos_cnum - pos_start.Lexing.pos_bol)
        pos_end.Lexing.pos_lnum (pos_end.Lexing.pos_cnum - pos_end.Lexing.pos_bol);
      print_expr (indent + default_indent) e outchan *)
and print_expr indent t outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match t with
  | Unit -> Printf.fprintf outchan "%sUnit\n" pad
  | Int i -> Printf.fprintf outchan "%sInt %d\n" pad i
  | Float f -> Printf.fprintf outchan "%sFloat %f\n" pad f
  | Neg x -> Printf.fprintf outchan "%sNeg %s\n" pad x
  | Add (x, y) -> Printf.fprintf outchan "%sAdd (%s, %s)\n" pad x y
  | Sub (x, y) -> Printf.fprintf outchan "%sSub (%s, %s)\n" pad x y
  | Sll (x, y) -> Printf.fprintf outchan "%sMul (%s, %s)\n" pad x y
  | Sra (x, y) -> Printf.fprintf outchan "%sDiv (%s, %s)\n" pad x y
  | FNeg x -> Printf.fprintf outchan "%sFNeg %s\n" pad x
  | FAdd (x, y) -> Printf.fprintf outchan "%sFAdd (%s, %s)\n" pad x y
  | FSub (x, y) -> Printf.fprintf outchan "%sFSub (%s, %s)\n" pad x y
  | FMul (x, y) -> Printf.fprintf outchan "%sFMul (%s, %s)\n" pad x y
  | FDiv (x, y) -> Printf.fprintf outchan "%sFDiv (%s, %s)\n" pad x y
  | Xor (x, y) -> Printf.fprintf outchan "%sXor (%s, %s)\n" pad x y
  | IfEq (x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfEq (%s, %s)\n" pad x y;
      Printf.fprintf outchan "%sthen\n" (pad ^ String.make default_indent ' ');
      print_node (indent + default_indent * 2) e1 outchan;
      Printf.fprintf outchan "%selse\n" (pad ^ String.make default_indent ' ');
      print_node (indent + default_indent * 2) e2 outchan
  | IfLE (x, y, e1, e2) ->
      Printf.fprintf outchan "%sIfLE (%s, %s)\n" pad x y;
      Printf.fprintf outchan "%sthen\n" (pad ^ String.make default_indent ' ');
      print_node (indent + default_indent * 2) e1 outchan;
      Printf.fprintf outchan "%selse\n" (pad ^ String.make default_indent ' ');
      print_node (indent + default_indent * 2) e2 outchan
  | Let ((x, t), e1, e2) ->
      Printf.fprintf outchan "%sLet (%s, %s) =\n" pad x (Type.display_type t);
      print_node (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_node (indent + default_indent) e2 outchan
  | Var x -> Printf.fprintf outchan "%sVar %s\n" pad x
  | LetRec ({ name = (x, t); args = yts; body = e1 }, e2) ->
      let args_str = String.concat ", " (List.map (fun (y, t) -> y ^ ": " ^ Type.display_type t) yts) in
      Printf.fprintf outchan "%sLetRec %s: %s (%s) =\n" pad x (Type.display_type t) args_str;
      print_node (indent + default_indent) e1 outchan;
      Printf.fprintf outchan "%sin\n" pad;
      print_node (indent + default_indent) e2 outchan
  | App (x, ys) ->
      let args_str = String.concat ", " ys in
      Printf.fprintf outchan "%sApp (%s, [%s])\n" pad x args_str
  | Tuple xs ->
      let elems_str = String.concat ", " xs in
      Printf.fprintf outchan "%sTuple [%s]\n" pad elems_str
  | LetTuple (xts, y, e) ->
      let bindings_str = String.concat ", " (List.map (fun (x, t) -> x ^ ": " ^ Type.display_type t) xts) in
      Printf.fprintf outchan "%sLetTuple (%s) = %s in\n" pad bindings_str y;
      print_node (indent + default_indent) e outchan
  | Get (x, y) -> Printf.fprintf outchan "%sGet (%s, %s)\n" pad x y
  | Put (x, y, z) -> Printf.fprintf outchan "%sPut (%s, %s, %s)\n" pad x y z
  | ExtArray x -> Printf.fprintf outchan "%sExtArray %s\n" pad x
  | ExtFunApp (x, ys) ->
      let args_str = String.concat ", " ys in
      Printf.fprintf outchan "%sExtFunApp (%s, [%s])\n" pad x args_str
  | Loop (xts, ys, e) ->
      let loop_vars_str = String.concat ", " (List.map (fun (x, t) -> x ^ ": " ^ Type.display_type t) xts) in
      let initial_values_str = String.concat ", " ys in
      Printf.fprintf outchan "%sLoop (%s) with initial values [%s]\n" pad loop_vars_str initial_values_str;
      print_node (indent + default_indent) e outchan
  | Continue xs ->
      let vars_str = String.concat ", " xs in
      Printf.fprintf outchan "%sContinue with [%s]\n" pad vars_str

let print_program indent { globals; main } outchan =
  List.iter (print_global outchan) globals;
  Printf.fprintf outchan "--- Main ---\n";
  print_node indent main outchan