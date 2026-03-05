val split_at : int -> 'a list -> 'a list * 'a list
val is_power_of_two : int -> int -> int option
val tbl_update : ('a, 'b) Hashtbl.t -> 'a -> 'b -> ('b -> 'b) -> unit
val alloc_oc : out_channel option ref
val print_alloc : ('a, out_channel, unit) format -> 'a
val apply_if_oc : ('a -> unit) -> 'a option -> unit