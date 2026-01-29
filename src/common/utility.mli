val split_at : int -> 'a list -> 'a list * 'a list
val is_power_of_two : int -> int -> int option
val tbl_update : ('a, 'b) Hashtbl.t -> 'a -> 'b -> ('b -> 'b) -> unit