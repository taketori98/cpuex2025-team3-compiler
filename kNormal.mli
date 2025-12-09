type node = Loc of expr * Lexing.position * Lexing.position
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
  | IfEq of Id.t * Id.t * node * node
  | IfLE of Id.t * Id.t * node * node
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

val fv_node : node -> S.t
val fv : expr -> S.t

val f : Syntax.node -> node

val print_node : int -> node -> out_channel -> unit

val make_node_base : Syntax.expr -> Lexing.position -> Lexing.position -> Syntax.node
val get_expr : node -> expr