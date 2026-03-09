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
  | Loop of (Id.t * Type.t) list * Id.t list * node
  | Continue of Id.t list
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

val fv_node : node -> S.t
val fv : expr -> S.t

val f : Syntax.node -> node
val print_node : int -> node -> out_channel -> unit
val print_program : int -> program -> out_channel -> unit

val make_snode_base : Syntax.expr -> Pos.position -> Syntax.node
val make_knode_base : expr -> Pos.position -> node
val get_kexpr : node -> expr

val find_global_const : global_var list -> Id.t -> expr option