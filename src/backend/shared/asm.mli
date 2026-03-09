type id_or_imm = V of Id.t | C of int
[@@deriving show]
type if_cond = Eq | LE | GE
[@@deriving show]
type t =
  | Ans of node
  | Let of (Id.t * Type.t) * node * t
and node = Loc of exp * Pos.position
and exp =
  | Nop
  | Li of int
  | FLi of Id.l
  | SetL of Id.l
  | Mv of Id.t
  | Neg of Id.t
  | Add of Id.t * id_or_imm
  | Sub of Id.t * id_or_imm
  | Xor of Id.t * id_or_imm
  | Slw of Id.t * id_or_imm
  | Srw of Id.t * id_or_imm
  | Lw of Id.t * id_or_imm
  | Sw of Id.t * Id.t * id_or_imm
  | FMv of Id.t
  | FNeg of Id.t
  | FAdd of Id.t * Id.t
  | FSub of Id.t * Id.t
  | FMul of Id.t * Id.t
  | FInv of Id.t
  | FLw of Id.t * id_or_imm
  | FSw of Id.t * Id.t * id_or_imm
  | Comment of string
  | If of if_cond * Id.t * Id.t * t * t
  | CallCls of Id.t * Id.t list * Id.t list
  | CallDir of Id.l * Id.t list * Id.t list
  | Save of Id.t * Id.t
  | Restore of Id.t
  | Read
  | FRead
  | Print of Id.t
  | FHalf of Id.t
  | FSqr of Id.t
  | FSqrt of Id.t
  | FAbs of Id.t
  | FLess of Id.t * Id.t
  | FIszero of Id.t
  | FIspos of Id.t
  | FIsneg of Id.t
  | Floor of Id.t
  | FToi of Id.t
  | ITof of Id.t
  | LoopHeader of Id.l * t
  | Jump of Id.l
[@@deriving show]
type fundef = { name : Id.l; args : Id.t list; fargs : Id.t list; body : t; ret : Type.t }
[@@deriving show]
type prog = Prog of Utility.global_var list * (Id.l * float) list * fundef list * t

type value = VInt of int | VFloat of float
[@@deriving show]

val fletd : Id.t * node * t -> t (* shorthand of Let for float *)
val seq : node * t -> t (* shorthand of Let for unit *)

val saved_regs : Id.t array
val temp_regs : Id.t array
val arg_regs : Id.t array
val all_caller_save_regs : Id.t list
val all_callee_save_regs : Id.t list
val regs : Id.t array
val saved_fregs : Id.t array
val temp_fregs : Id.t array
val arg_fregs : Id.t array
val all_caller_save_fregs : Id.t list
val all_callee_save_fregs : Id.t list
val fregs : Id.t array
val allregs : Id.t list
val allfregs : Id.t list
val reg_zero : Id.t
val reg_ra : Id.t
val reg_sp : Id.t
val reg_hp : Id.t
val reg_tmp : Id.t
val special_regs : Id.t list
val reg_cl : Id.t
val reg_sw : Id.t
val reg_fsw : Id.t
val reg_return : Id.t
val reg_freturn : Id.t
val is_reg : Id.t -> bool

type reg_class =
  | RegUnit
  | RegInt
  | RegFloat
[@@deriving show]

val reg_class_of_ty : Type.t -> reg_class

val fv : t -> Id.t list
val fv_node: node -> Id.t list
val concat : t -> Id.t * Type.t -> t -> t

val align : int -> int

val make_dummy_node : exp -> node

val subst_t : string M.t -> t -> t
val subst_node : string M.t -> node -> node

val print_t : int -> t -> out_channel -> unit
val print_prog : int -> prog -> out_channel -> unit

val show_node : node -> string