val split_at : int -> 'a list -> 'a list * 'a list
val is_power_of_two : int -> int -> int option
val tbl_update : ('a, 'b) Hashtbl.t -> 'a -> 'b -> ('b -> 'b) -> unit
val alloc_oc : out_channel option ref
val print_alloc : ('a, out_channel, unit) format -> 'a
val apply_if_oc : ('a -> unit) -> 'a option -> unit

(* Static/global value types reused across frontend/middle/backend *)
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

val print_global : out_channel -> global_var -> unit