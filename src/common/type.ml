type t = (* MinCamlの型を表現するデータ型 (caml2html: type_t) *)
  | Unit
  | Bool
  | Int
  | Float
  | Fun of t list * t (* arguments are uncurried *)
  | Tuple of t list
  | Array of t
  | Var of t option ref
[@@deriving show]

let gentyp () = Var(ref None) (* 新しい型変数を作る *)

(* 型を表示する関数 *)
let rec display_type ty =
  match ty with
  | Unit -> "Unit"
  | Bool -> "Bool"
  | Int -> "Int"
  | Float -> "Float"
  | Fun(t1s, t2) ->
      let args = String.concat " * " (List.map display_type t1s) in
      "(" ^ args ^ " -> " ^ display_type t2 ^ ")"
  | Tuple(t1s) ->
      let elems = String.concat " * " (List.map display_type t1s) in
      "(" ^ elems ^ ")"
  | Array(t) -> display_type t ^ " array"
  | Var({ contents = None }) -> "'a"  (* 未定義の型変数は'aと表示 *)
  | Var({ contents = Some(t) }) -> display_type t  (* 定義済みの型変数はその型を表示 *)