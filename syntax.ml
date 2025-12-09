type node = Loc of expr * Lexing.position * Lexing.position
and expr = (* MinCamlの構文を表現するデータ型 (caml2html: syntax_t) *)
  | Unit
  | Bool of bool
  | Int of int
  | Float of float
  | Not of node
  | Xor of node * node
  | Sll of node * node
  | Sra of node * node
  | Neg of node
  | Add of node * node
  | Sub of node * node
  | FNeg of node
  | FAdd of node * node
  | FSub of node * node
  | FMul of node * node
  | FDiv of node * node
  | Eq of node * node
  | LE of node * node
  | If of node * node * node
  | Let of (Id.t * Type.t) * node * node
  | Var of Id.t
  | LetRec of fundef * node
  | EFun of (Id.t * Type.t) list * node
  | App of node * node list
  | Tuple of node list
  | LetTuple of (Id.t * Type.t) list * node * node
  | Array of node * node
  | Get of node * node
  | Put of node * node * node
and fundef = { name : Id.t * Type.t; args : (Id.t * Type.t) list; body : node }

(* 構文を出力する関数 *)
let rec print_expr indent expr outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match expr with
  | Unit -> Printf.fprintf outchan "%sUnit\n" pad
  | Bool b -> Printf.fprintf outchan "%sBool %b\n" pad b
  | Int i -> Printf.fprintf outchan "%sInt %d\n" pad i
  | Float f -> Printf.fprintf outchan "%sFloat %f\n" pad f
  | Not e ->
      Printf.fprintf outchan "%sNot\n" pad;
      print_node (indent + default_indent) e outchan
  | Xor (e1, e2) ->
      Printf.fprintf outchan "%sXor\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Sll (e1, e2) ->
      Printf.fprintf outchan "%sSll\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Sra (e1, e2) ->
      Printf.fprintf outchan "%sSra\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Neg e ->
      Printf.fprintf outchan "%sNeg\n" pad;
      print_node (indent + default_indent) e outchan
  | Add (e1, e2) ->
      Printf.fprintf outchan "%sAdd\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Sub (e1, e2) ->
      Printf.fprintf outchan "%sSub\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | FNeg e ->
      Printf.fprintf outchan "%sFNeg\n" pad;
      print_node (indent + default_indent) e outchan
  | FAdd (e1, e2) ->
      Printf.fprintf outchan "%sFAdd\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | FSub (e1, e2) ->
      Printf.fprintf outchan "%sFSub\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | FMul (e1, e2) ->
      Printf.fprintf outchan "%sFMul\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | FDiv (e1, e2) ->
      Printf.fprintf outchan "%sFDiv\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Eq (e1, e2) ->
      Printf.fprintf outchan "%sEq\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | LE (e1, e2) ->
      Printf.fprintf outchan "%sLE\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | If (e1, e2, e3) ->
      Printf.fprintf outchan "%sIf\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan;
      print_node (indent + default_indent) e3 outchan
  | Let ((id, ty), e1, e2) ->
      (* Printf.fprintf outchan "%sLet (%s, %s)\n" pad id (Type.display_type ty); *)
      Printf.fprintf outchan "%sLet %s\n" pad id;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Var id ->
      Printf.fprintf outchan "%sVar %s\n" pad id
  | LetRec (fundef, e) ->
      (* Printf.fprintf outchan "%sLetRec (%s, %s)\n" pad (fst fundef.name) (Type.display_type (snd fundef.name)); *)
      Printf.fprintf outchan "%sLetRec %s\n" pad (fst fundef.name);
      List.iter (fun (arg_id, arg_ty) ->
        (* Printf.fprintf outchan "%s  Arg (%s, %s)\n" pad arg_id (Type.display_type arg_ty) *)
        Printf.fprintf outchan "%s  Arg %s\n" pad arg_id
      ) fundef.args;
      print_node (indent + default_indent) fundef.body outchan;
      print_node (indent + default_indent) e outchan
  | EFun (args, body) ->
      Printf.fprintf outchan "%sEFun\n" pad;
      List.iter (fun (arg_id, arg_ty) ->
        (* Printf.fprintf outchan "%s  Arg (%s, %s)\n" pad arg_id (Type.display_type arg_ty) *)
        Printf.fprintf outchan "%s  Arg %s\n" pad arg_id
      ) args;
      print_node (indent + default_indent) body outchan
  | App (e, args) ->
      Printf.fprintf outchan "%sApp\n" pad;
      print_node (indent + default_indent) e outchan;
      List.iter (fun arg -> print_node (indent + default_indent) arg outchan) args
  | Tuple es ->
      Printf.fprintf outchan "%sTuple\n" pad;
      List.iter (fun e -> print_node (indent + default_indent) e outchan) es
  | LetTuple (bindings, e1, e2) ->
      Printf.fprintf outchan "%sLetTuple\n" pad;
      List.iter (fun (id, ty) ->
        (* Printf.fprintf outchan "%s  (%s, %s)\n" pad id (Type.display_type ty) *)
        Printf.fprintf outchan "%s  %s\n" pad id
      ) bindings;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Array (e1, e2) ->
      Printf.fprintf outchan "%sArray\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Get (e1, e2) ->
      Printf.fprintf outchan "%sGet\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan
  | Put (e1, e2, e3) ->
      Printf.fprintf outchan "%sPut\n" pad;
      print_node (indent + default_indent) e1 outchan;
      print_node (indent + default_indent) e2 outchan;
      print_node (indent + default_indent) e3 outchan
and print_node indent node outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match node with
  | Loc (e, _, _) ->
      print_expr indent e outchan
  (* | Loc (e, pos_start, pos_end) ->
      Printf.fprintf outchan "%sLoc (from %d:%d to %d:%d)\n" pad
        pos_start.Lexing.pos_lnum (pos_start.Lexing.pos_cnum - pos_start.Lexing.pos_bol)
        pos_end.Lexing.pos_lnum (pos_end.Lexing.pos_cnum - pos_end.Lexing.pos_bol);
      print_expr (indent + default_indent) e outchan *)

let rec concat_syntax_wrapper n1 n2 =
    match n1 with
    | Loc(e1, pos_start, pos_end) ->
        concat_syntax e1 n2 pos_start pos_end
and concat_syntax e n pos_start pos_end =
    match e with
    | Let(xt, n1, n2) ->
        Loc(Let(xt, n1, concat_syntax_wrapper n2 n), pos_start, pos_end)
    | LetRec(fundef, n1) ->
        Loc(LetRec(fundef, concat_syntax_wrapper n1 n), pos_start, pos_end)
    | Unit -> n
    | _ -> failwith "concat_syntax: not supported syntax"