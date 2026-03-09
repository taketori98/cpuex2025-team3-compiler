open KNormal
open Utility

let find_env_opt env x =
  try Some (M.find x env) with Not_found -> None

(* static valueを取得 *)
let resolve_value local_env global_env x =
  match find_env_opt local_env x with
  | Some v -> Some v
  | None when M.mem x global_env -> Some (SGlobal x)
  | None -> None

let static_obj_counter = ref 0

let fresh_static_obj_id () =
  let id = !static_obj_counter in
  static_obj_counter := id + 1;
  id

let get_uniform_array_init global_env local_env arr_id idx_id =
  let array_init_of_value = function
    | SInit (_, GArray { length; init; _ }) -> Some (length, init)
    | SGlobal gname when M.mem gname global_env ->
      (match (M.find gname global_env).ginit with
      | GArray { length; init; _ } -> Some (length, init)
      | _ -> None)
    | _ -> None
  in
  match resolve_value local_env global_env idx_id with
  | Some (SInt idx) when idx >= 0 ->
    let arr_info =
      match find_env_opt local_env arr_id with
      | Some v -> array_init_of_value v
      | None when M.mem arr_id global_env ->
        array_init_of_value (SGlobal arr_id)
      | None -> None
    in
    (match arr_info with
    | Some (length, init) when idx < length -> Some init
    | _ -> None)
  | _ -> None

(* nodeを評価し静的に値を決定できるか検証 *)
let rec analyze_static_value_node global_env local_env = function
  | Loc(e, _) -> analyze_static_value_expr global_env local_env e
and analyze_static_value_expr global_env local_env = function
  | Int(i) -> Some (SInt i)
  | Float(f) -> Some (SFloat f)
  | Var(x) -> resolve_value local_env global_env x
  | Neg(x) ->
    (match resolve_value local_env global_env x with
    | Some (SInt i) -> Some (SInt (-i))
    | _ -> None)
  | FNeg(x) ->
    (match resolve_value local_env global_env x with
    | Some (SFloat f) -> Some (SFloat (-. f))
    | _ -> None)
  | Add(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SInt a), Some (SInt b) -> Some (SInt (a + b))
    | _ -> None)
  | Sub(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SInt a), Some (SInt b) -> Some (SInt (a - b))
    | _ -> None)
  | FAdd(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SFloat a), Some (SFloat b) -> Some (SFloat (a +. b))
    | _ -> None)
  | FSub(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SFloat a), Some (SFloat b) -> Some (SFloat (a -. b))
    | _ -> None)
  | FMul(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SFloat a), Some (SFloat b) -> Some (SFloat (a *. b))
    | _ -> None)
  | FDiv(x, y) ->
    (match resolve_value local_env global_env x, resolve_value local_env global_env y with
    | Some (SFloat a), Some (SFloat b) -> Some (SFloat (a /. b))
    | _ -> None)
  | Tuple(xs) ->
    let rec gather acc = function
      | [] -> Some (STuple (List.rev acc))
      | x :: rest ->
        (match resolve_value local_env global_env x with
        | Some v -> gather (v :: acc) rest
        | None -> None)
    in
    gather [] xs
  | ExtFunApp(("create_array" as allocator), [len_id; init_id]) ->
    (match resolve_value local_env global_env len_id, resolve_value local_env global_env init_id with
    | Some (SInt len), Some init when len >= 0 ->
      Some (SInit (fresh_static_obj_id (), GArray { allocator; length = len; init }))
    | _ -> None)
  | ExtFunApp(("create_float_array" as allocator), [len_id; init_id]) ->
    (match resolve_value local_env global_env len_id, resolve_value local_env global_env init_id with
    | Some (SInt len), Some (SFloat _ as init) when len >= 0 ->
      Some (SInit (fresh_static_obj_id (), GArray { allocator; length = len; init }))
    | _ -> None)
  | Get(arr_id, idx_id) -> get_uniform_array_init global_env local_env arr_id idx_id
  | Let((x, _), n1, n2) ->
    (match analyze_static_value_node global_env local_env n1 with
    | Some v -> analyze_static_value_node global_env (M.add x v local_env) n2
    | None -> None)
  | _ -> None

let global_init_of_static_value = function
  | SInt i -> Some (GInt i)
  | SFloat f -> Some (GFloat f)
  | STuple xs -> Some (GTuple xs)
  | SInit (_, g) -> Some g
  | SGlobal _ -> None

(* global変数かどうかとその初期値を決定: 静的に決定可能でなければglobalではない *)
let rec analyze_global_init_node global_env local_env = function
  | Loc(e, _) -> analyze_global_init_expr global_env local_env e
and analyze_global_init_expr global_env local_env = function
  | Int(i) -> Some (GInt i)
  | Float(f) -> Some (GFloat f)
  | Tuple(xs) ->
    let rec gather acc = function
      | [] -> Some (GTuple (List.rev acc))
      | x :: rest ->
        (match resolve_value local_env global_env x with
        | Some v -> gather (v :: acc) rest
        | None -> None)
    in
    gather [] xs
  | Var(x) ->
    (match resolve_value local_env global_env x with
    | Some (SInt i) -> Some (GInt i)
    | Some (SFloat f) -> Some (GFloat f)
    | Some (STuple xs) -> Some (GTuple xs)
    | Some (SInit (_, g)) -> Some g
    | _ -> None)
  | Let((x, _), n1, n2) ->
    (match analyze_static_value_node global_env local_env n1 with
    | Some v -> analyze_global_init_node global_env (M.add x v local_env) n2
    | None -> None)
  | ExtFunApp(("create_array" as allocator), [len_id; init_id]) ->
    (match resolve_value local_env global_env len_id, resolve_value local_env global_env init_id with
    | Some (SInt len), Some init when len >= 0 ->
      Some (GArray { allocator; length = len; init })
    | _ -> None)
  | ExtFunApp(("create_float_array" as allocator), [len_id; init_id]) ->
    (match resolve_value local_env global_env len_id, resolve_value local_env global_env init_id with
    | Some (SInt len), Some ((SFloat _) as init) when len >= 0 ->
      Some (GArray { allocator; length = len; init })
    | _ -> None)
  | e ->
    (match analyze_static_value_expr global_env local_env e with
    | Some sv -> global_init_of_static_value sv
    | None -> None)

let extract_globals n =
  let rec walk global_env acc = function
    | Loc(Let((x, t), n1, n2), pos) ->
      (match analyze_global_init_node global_env M.empty n1 with
      | Some ginit ->
        let g = { gname = x; gtype = t; ginit } in
        walk (M.add x g global_env) (g :: acc) n2
      | None ->
        let globals, rest = walk global_env acc n2 in
        globals, Loc(Let((x, t), n1, rest), pos))
    | n' -> List.rev acc, n'
  in
  walk M.empty [] n

let f node =
  let globals, new_node = extract_globals node in
  { globals = globals; main = new_node }