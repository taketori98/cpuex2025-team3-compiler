val limit : int ref

(** 文字列をコンパイルして標準出力に表示する *)
val string : string -> (string * bool ref) list -> unit

(** ファイルをコンパイルしてファイルに出力する *)
val file : string -> string -> (string * bool ref) list -> unit
