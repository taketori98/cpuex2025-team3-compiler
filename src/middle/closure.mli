type closure = { entry : Id.l; actual_fv : Id.t list }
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
type prog = Prog of Utility.global_var list * fundef list * node

val fv_node : node -> S.t
val f : KNormal.program -> prog

val print_prog : int -> prog -> out_channel -> unit