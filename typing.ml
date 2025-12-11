(* type inference/reconstruction *)

open Syntax

(* TyErrはnodeとエラーメッセージを保持する例外に変更 *)
exception UnifyErr of Type.t * Type.t
exception TyErr of node * string

let extenv = ref M.empty


(* for pretty printing (and type normalization) *)
let rec deref_typ = function (* 型変数を中身でおきかえる関数 (caml2html: typing_deref) *)
  | Type.Fun(t1s, t2) -> Type.Fun(List.map deref_typ t1s, deref_typ t2)
  | Type.Tuple(ts) -> Type.Tuple(List.map deref_typ ts)
  | Type.Array(t) -> Type.Array(deref_typ t)
  | Type.Var({ contents = None } as r) ->
      Format.eprintf "uninstantiated type variable detected; assuming int@.";
      r := Some(Type.Int);
      Type.Int
  | Type.Var({ contents = Some(t) } as r) ->
      let t' = deref_typ t in
      r := Some(t');
      t'
  | t -> t
let rec deref_id_typ (x, t) = (x, deref_typ t)

let rec deref_node = function
  | Loc(e, pos1, pos2, ty) -> Loc(deref_term e, pos1, pos2, ty), ty
and deref_term = function
  | Not(e) -> Not(fst (deref_node e))
  | Neg(e) -> Neg(fst (deref_node e))
  | Add(e1, e2) -> Add(fst (deref_node e1), fst (deref_node e2))
  | Sub(e1, e2) -> Sub(fst (deref_node e1), fst (deref_node e2))
  | Eq(e1, e2) -> Eq(fst (deref_node e1), fst (deref_node e2))
  | LE(e1, e2) -> LE(fst (deref_node e1), fst (deref_node e2))
  | FNeg(e) -> FNeg(fst (deref_node e))
  | FAdd(e1, e2) -> FAdd(fst (deref_node e1), fst (deref_node e2))
  | FSub(e1, e2) -> FSub(fst (deref_node e1), fst (deref_node e2))
  | FMul(e1, e2) -> FMul(fst (deref_node e1), fst (deref_node e2))
  | FDiv(e1, e2) -> FDiv(fst (deref_node e1), fst (deref_node e2))
  | AAdd(e1, e2) ->
    (* adhoc; int+intはadd, float+floatはfadd, bool+boolはorとして扱う *)
    let e1', t1 = deref_node e1 in
    let e2', t2 = deref_node e2 in
    let rec type_check t1 t2 =
      match (t1, t2) with
      | (Some (Type.Int), Some (Type.Int)) ->
          Add(e1', e2')
      | (Some (Type.Float), Some (Type.Float)) ->
          FAdd(e1', e2')
      | (Some (Type.Bool), Some (Type.Bool)) ->
          (* OrがないのでKNormalではAAddをあたかもOrとして扱う *)
          AAdd(e1', e2')
      | (Some (Type.Var({contents = Some(t1')})), _) ->
          type_check (Some t1') (t2)
      | (_, Some (Type.Var({contents = Some(t2')}))) ->
          type_check (t1) (Some t2')
      | _ -> failwith "Ad-hoc addition between incompatible types"
    in type_check (!t1) (!t2)
  | If(e1, e2, e3) -> If(fst (deref_node e1), fst (deref_node e2), fst (deref_node e3))
  | Let(xt, e1, e2) -> Let(deref_id_typ xt, fst (deref_node e1), fst (deref_node e2))
  | LetRec({ name = xt; args = yts; body = e1 }, e2) ->
      LetRec({ name = deref_id_typ xt;
               args = List.map deref_id_typ yts;
               body = fst (deref_node e1) },
             fst (deref_node e2))
  | App(e, es) -> App(fst (deref_node e), List.map (fun x -> fst (deref_node x)) es)
  | Tuple(es) -> Tuple(List.map (fun x -> fst (deref_node x)) es)
  | LetTuple(xts, e1, e2) -> LetTuple(List.map deref_id_typ xts, fst (deref_node e1), fst (deref_node e2))
  | Array(e1, e2) -> Array(fst (deref_node e1), fst (deref_node e2))
  | Get(e1, e2) -> Get(fst (deref_node e1), fst (deref_node e2))
  | Put(e1, e2, e3) -> Put(fst (deref_node e1), fst (deref_node e2), fst (deref_node e3))
  | e -> e

let rec occur r1 = function (* occur check (caml2html: typing_occur) *)
  | Type.Fun(t2s, t2) -> List.exists (occur r1) t2s || occur r1 t2
  | Type.Tuple(t2s) -> List.exists (occur r1) t2s
  | Type.Array(t2) -> occur r1 t2
  | Type.Var(r2) when r1 == r2 -> true
  | Type.Var({ contents = None }) -> false
  | Type.Var({ contents = Some(t2) }) -> occur r1 t2
  | _ -> false

let rec unify t1 t2 = (* 型が合うように、型変数への代入をする (caml2html: typing_unify) *)
  match t1, t2 with
  | Type.Unit, Type.Unit | Type.Bool, Type.Bool | Type.Int, Type.Int | Type.Float, Type.Float -> ()
  | Type.Fun(t1s, t1'), Type.Fun(t2s, t2') ->
      (try List.iter2 unify t1s t2s
    with Invalid_argument(_) -> raise (UnifyErr(t1, t2)));
      unify t1' t2'
  | Type.Tuple(t1s), Type.Tuple(t2s) ->
      (try List.iter2 unify t1s t2s
    with Invalid_argument(_) -> raise (UnifyErr(t1, t2)))
  | Type.Array(t1), Type.Array(t2) -> unify t1 t2
  | Type.Var(r1), Type.Var(r2) when r1 == r2 -> ()
  | Type.Var({ contents = Some(t1') }), _ -> unify t1' t2
  | _, Type.Var({ contents = Some(t2') }) -> unify t1 t2'
  | Type.Var({ contents = None } as r1), _ -> (* 一方が未定義の型変数の場合 (caml2html: typing_undef) *)
    if occur r1 t2 then raise (UnifyErr(t1, t2));
      r1 := Some(t2)
  | _, Type.Var({ contents = None } as r2) ->
    if occur r2 t1 then raise (UnifyErr(t1, t2));
      r2 := Some(t1)
    | _, _ -> raise (UnifyErr(t1, t2))

(* トップレベルではこれを用いて各々の値をunifyに渡し、UnifyErrが生じたら詳細なエラーメッセージを提供する *)
let unify_with_context (t1, pos1) (t2, pos2) error_target node error_msg =
    try unify t1 t2
    with UnifyErr(a,b) ->
    let pos = match (error_target, pos1, pos2) with
    | (1, Some(pos1_start, pos1_end), _) -> (pos1_start, pos1_end)
    | (2, _, Some(pos2_start, pos2_end)) -> (pos2_start, pos2_end)
    | _ -> assert false
    in
    let start_line = (fst pos).Lexing.pos_lnum in
    let end_line = (snd pos).Lexing.pos_lnum in
    let pos_msg = match (start_line, end_line) with
    (* 同じだったら3:1-2のように、異なれば3:1-4:2のように *)
    | (s, e) when s = e -> Format.sprintf "line %d:%d-%d; " s ((fst pos).Lexing.pos_cnum - (fst pos).Lexing.pos_bol) ((snd pos).Lexing.pos_cnum - (fst pos).Lexing.pos_bol)
    | (s, e) -> Format.sprintf "line %d:%d-%d:%d; " s ((fst pos).Lexing.pos_cnum - (fst pos).Lexing.pos_bol) e ((snd pos).Lexing.pos_cnum - (snd pos).Lexing.pos_bol)
    in
    let base_msg =
        (* Expected (targetが1ならt2) but got (targetが1ならt1) *)
        match error_target with
        | 1 -> Format.sprintf "Expected %s but got %s" (Type.display_type (deref_typ b)) (Type.display_type (deref_typ a))
        | 2 -> Format.sprintf "Expected %s but got %s" (Type.display_type (deref_typ a)) (Type.display_type (deref_typ b))
        | _ -> assert false
    in
    let additional_msg = match error_msg with
    | Some(m) -> " (" ^ m ^ ")"
    | None -> ""
    in
    let full_msg = pos_msg ^ base_msg ^ additional_msg in
    raise (TyErr(fst (deref_node node), full_msg))

(* node対応 *)
let rec type_wrapper env node =
    match node with
    | Loc(e, pos_start, pos_end, old_ty) ->
        let ty = type_infer env e pos_start pos_end old_ty in
        old_ty := Some(ty);
        (ty, Some(pos_start, pos_end))
and type_infer env expr pos_start pos_end old_ty = (* 型推論ルーチン (caml2html: typing_g) *)
    let node = Loc(expr, pos_start, pos_end, old_ty) in
    match expr with
    | Unit -> Type.Unit
    | Bool(_) -> Type.Bool
    | Int(_) -> Type.Int
    | Float(_) -> Type.Float
    | Not(e) ->
        unify_with_context (Type.Bool, None) (type_wrapper env e) 2 e None;
        Type.Bool
    | Neg(e) ->
        unify_with_context (Type.Int, None) (type_wrapper env e) 2 e None;
        Type.Int
    | Add(e1, e2) | Sub(e1, e2) -> (* 足し算（と引き算）の型推論 (caml2html: typing_add) *)
        unify_with_context (type_wrapper env e1) (type_wrapper env e2) 2 e1 None;
        Type.Int
    | FNeg(e) ->
        unify_with_context (Type.Float, None) (type_wrapper env e) 2 e None;
        Type.Float
    | FAdd(e1, e2) | FSub(e1, e2) | FMul(e1, e2) | FDiv(e1, e2) ->
        unify_with_context (Type.Float, None) (type_wrapper env e1) 2 e1 None;
        unify_with_context (Type.Float, None) (type_wrapper env e2) 2 e2 None;
        Type.Float
    | AAdd(e1, e2) ->
        let t1 = type_wrapper env e1 in
        let t2 = type_wrapper env e2 in
        (* ここでは一旦array同士とかも許容する *)
        unify_with_context t1 t2 2 node (Some("ad-hoc addition between different types"));
        fst t1
    | Eq(e1, e2) | LE(e1, e2) ->
        unify_with_context (type_wrapper env e1) (type_wrapper env e2) 2 node (Some("equality/inequality between different types"));
        Type.Bool
    | If(e1, e2, e3) ->
        unify_with_context (type_wrapper env e1) (Type.Bool, None) 1 e1 (Some("condition of if must be bool"));
        let t2 = type_wrapper env e2 in
        let t3 = type_wrapper env e3 in
        unify_with_context t2 t3 2 node (Some("then and else branches must have the same type"));
        fst t2
    | Let((x, t), e1, e2) -> (* letの型推論 (caml2html: typing_let) *)
        (* parserが正しければ、xに対応するt:Var(hoge)がe1の型には現れないため、ここでエラーは起きない。
        よってここではparser側のエラーを疑う。 *)
        unify_with_context (t, None) (type_wrapper env e1) 2 node (Some("let binding type mismatch; maybe parse error"));
        fst (type_wrapper (M.add x t env) e2)
    | Var(x) when M.mem x env -> M.find x env (* 変数の型推論 (caml2html: typing_var) *)
    | Var(x) when M.mem x !extenv -> M.find x !extenv
    | Var(x) -> (* 外部変数の型推論 (caml2html: typing_extvar) *)
        Format.eprintf "free variable %s assumed as external@." x;
        let t = Type.gentyp () in
        extenv := M.add x t !extenv;
        t
    | LetRec({ name = (x, t); args = yts; body = e1 }, e2) -> (* let recの型推論 (caml2html: typing_letrec) *)
        let env = M.add x t env in
        let (ty, pos) = type_wrapper (M.add_list yts env) e1 in
        unify_with_context (t, None) (Type.Fun(List.map snd yts, ty), pos) 2 node (Some("let rec function type mismatch; maybe occurr check failed"));
        fst (type_wrapper env e2)
    | EFun(args, body) -> assert false (* 本来は除去されているべき *)
    | App(e, es) -> (* 関数適用の型推論 *)
        let args_types = List.map (fun arg -> fst (type_wrapper env arg)) es in
        let (fun_types, fun_pos) = type_wrapper env e in
        (* 再帰的に関数引数を見ていく *)
        let rec apply_fun_type pos fun_types args_types =
        (match (fun_types, args_types) with
        | t, [] -> t (* 引数を全て見たら終了 *)
        | Type.Var({contents = Some(t)}) , _ -> apply_fun_type pos t args_types
        | Type.Fun(param_types, ret_type), _ ->
            let param_len = List.length param_types in
            let args_len = List.length args_types in
            if param_len > args_len then
              (* 部分適用 *)
              let (applied_param_types, remaining_param_types) = Utility.split_at args_len param_types in
              let new_ret_type = Type.Fun(remaining_param_types, ret_type) in
              let new_t = Type.gentyp () in
              unify_with_context (Type.Fun(applied_param_types, new_ret_type), None) (Type.Fun(args_types, new_t), None) 1 e (Some("under application type mismatch; invalid argument type"));
              new_ret_type
            else
              (* argsの方が多い場合はparamの分だけ適用して残りを再帰にかける *)
              (* 同数の場合はargs_typesが[]になるのでどのみち終了 *)
              let (applied_args_types, remaining_args_types) = Utility.split_at param_len args_types in
              unify_with_context (fun_types, fun_pos) (Type.Fun(applied_args_types, ret_type), None) 1 e (Some("over application type mismatch; invalid argument type"));
              apply_fun_type pos ret_type remaining_args_types
        | t, _ ->
          (* tは型変数かもしれないのでunifyしてみる *)
          let new_t = Type.gentyp () in
          unify_with_context (t, pos) (Type.Fun(args_types, new_t), None) 1 e (Some("apply type mismatch; invalid argument type"));
          new_t)
        in apply_fun_type fun_pos fun_types args_types
    | Tuple(es) -> Type.Tuple(List.map (fun arg -> fst (type_wrapper env arg)) es)
    | LetTuple(xts, e1, e2) ->
        unify_with_context (Type.Tuple(List.map snd xts), None) (type_wrapper env e1) 2 e1 (Some("let tuple function type mismatch"));
        fst (type_wrapper (M.add_list xts env) e2)
    | Array(e1, e2) -> (* must be a primitive for "polymorphic" typing *)
        unify_with_context (type_wrapper env e1) (Type.Int, None) 1 e1 (Some("index of array must be int"));
        Type.Array(fst (type_wrapper env e2))
    | Get(e1, e2) ->
        let t = Type.gentyp () in
        unify_with_context (Type.Array(t), None) (type_wrapper env e1) 2 e1 (Some("cannot get from a non-array type"));
        unify_with_context (Type.Int, None) (type_wrapper env e2) 2 e2 (Some("index of array must be int"));
        t
    | Put(e1, e2, e3) ->
        let (t, _) = type_wrapper env e3 in
        unify_with_context (Type.Array(t), None) (type_wrapper env e1) 2 e1 (Some("array assignment type mismatch"));
        unify_with_context (Type.Int, None) (type_wrapper env e2) 2 e2 (Some("index of array must be int"));
        Type.Unit

let f node =
  extenv := M.empty;
(*
  (match deref_typ (g M.empty e) with
  | Type.Unit -> ()
  | _ -> Format.eprintf "warning: final result does not have type unit@.");
*)
  (try unify Type.Unit (fst (type_wrapper M.empty node))
  with UnifyErr _ -> failwith "top level does not have type unit");
  extenv := M.map deref_typ !extenv;
  fst (deref_node node)
