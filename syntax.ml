type t = (* MinCamlの構文を表現するデータ型 (caml2html: syntax_t) *)
  | Unit
  | Bool of bool
  | Int of int
  | Float of float
  | Not of t
  | Neg of t
  | Add of t * t
  | Sub of t * t
  | FNeg of t
  | FAdd of t * t
  | FSub of t * t
  | FMul of t * t
  | FDiv of t * t
  | Eq of t * t
  | LE of t * t
  | If of t * t * t
  | Let of (Id.t * Type.t) * t * t
  | Var of Id.t
  | LetRec of fundef * t
  | App of t * t list
  | Tuple of t list
  | LetTuple of (Id.t * Type.t) list * t * t
  | Array of t * t
  | Get of t * t
  | Put of t * t * t
  | Loc of t * Lexing.position * Lexing.position
and fundef = { name : Id.t * Type.t; args : (Id.t * Type.t) list; body : t }

(* 構文を出力する関数 *)
let rec print_syntax indent expr outchan =
  let pad = String.make indent ' ' in
  let default_indent = 2 in
  match expr with
  | Unit -> Printf.fprintf outchan "%sUnit\n" pad
  | Bool b -> Printf.fprintf outchan "%sBool %b\n" pad b
  | Int i -> Printf.fprintf outchan "%sInt %d\n" pad i
  | Float f -> Printf.fprintf outchan "%sFloat %f\n" pad f
  | Not e ->
      Printf.fprintf outchan "%sNot\n" pad;
      print_syntax (indent + default_indent) e outchan
  | Neg e ->
      Printf.fprintf outchan "%sNeg\n" pad;
      print_syntax (indent + default_indent) e outchan
  | Add (e1, e2) ->
      Printf.fprintf outchan "%sAdd\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Sub (e1, e2) ->
      Printf.fprintf outchan "%sSub\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | FNeg e ->
      Printf.fprintf outchan "%sFNeg\n" pad;
      print_syntax (indent + default_indent) e outchan
  | FAdd (e1, e2) ->
      Printf.fprintf outchan "%sFAdd\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | FSub (e1, e2) ->
      Printf.fprintf outchan "%sFSub\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | FMul (e1, e2) ->
      Printf.fprintf outchan "%sFMul\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | FDiv (e1, e2) ->
      Printf.fprintf outchan "%sFDiv\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Eq (e1, e2) ->
      Printf.fprintf outchan "%sEq\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | LE (e1, e2) ->
      Printf.fprintf outchan "%sLE\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | If (e1, e2, e3) ->
      Printf.fprintf outchan "%sIf\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan;
      print_syntax (indent + default_indent) e3 outchan
  | Let ((id, ty), e1, e2) ->
      Printf.fprintf outchan "%sLet (%s, %s)\n" pad id (Type.display_type ty);
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Var id ->
      Printf.fprintf outchan "%sVar %s\n" pad id
  | LetRec (fundef, e) ->
      Printf.fprintf outchan "%sLetRec (%s, %s)\n" pad (fst fundef.name) (Type.display_type (snd fundef.name));
      List.iter (fun (arg_id, arg_ty) ->
        Printf.fprintf outchan "%s  Arg (%s, %s)\n" pad arg_id (Type.display_type arg_ty)
      ) fundef.args;
      print_syntax (indent + default_indent) fundef.body outchan;
      print_syntax (indent + default_indent) e outchan
  | App (e, args) ->
      Printf.fprintf outchan "%sApp\n" pad;
      print_syntax (indent + default_indent) e outchan;
      List.iter (fun arg -> print_syntax (indent + default_indent) arg outchan) args
  | Tuple es ->
      Printf.fprintf outchan "%sTuple\n" pad;
      List.iter (fun e -> print_syntax (indent + default_indent) e outchan) es
  | LetTuple (bindings, e1, e2) ->
      Printf.fprintf outchan "%sLetTuple\n" pad;
      List.iter (fun (id, ty) ->
        Printf.fprintf outchan "%s  (%s, %s)\n" pad id (Type.display_type ty)
      ) bindings;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Array (e1, e2) ->
      Printf.fprintf outchan "%sArray\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Get (e1, e2) ->
      Printf.fprintf outchan "%sGet\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan
  | Put (e1, e2, e3) ->
      Printf.fprintf outchan "%sPut\n" pad;
      print_syntax (indent + default_indent) e1 outchan;
      print_syntax (indent + default_indent) e2 outchan;
      print_syntax (indent + default_indent) e3 outchan
  (* | Loc (e, _, _) ->
      print_syntax (indent + default_indent) e outchan *)
  | Loc (e, pos_start, pos_end) ->
      Printf.fprintf outchan "%sLoc (from %d:%d to %d:%d)\n" pad
        pos_start.Lexing.pos_lnum (pos_start.Lexing.pos_cnum - pos_start.Lexing.pos_bol)
        pos_end.Lexing.pos_lnum (pos_end.Lexing.pos_cnum - pos_end.Lexing.pos_bol);
      print_syntax (indent + default_indent) e outchan