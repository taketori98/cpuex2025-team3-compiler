let ml_name = ref ""
type position = Pos of string * (Lexing.position [@opaque]) * (Lexing.position [@opaque])
[@@deriving show]

let calculate_line pos =
  let Pos (_, pos_start, pos_end) = pos in
  pos_start.Lexing.pos_lnum, pos_end.Lexing.pos_lnum

let calculate_char_pos pos =
  let Pos (_, pos_start, pos_end) = pos in
  pos_start.Lexing.pos_cnum - pos_start.Lexing.pos_bol,
  pos_end.Lexing.pos_cnum - pos_end.Lexing.pos_bol

let make_dummy_pos () =
  let dummy_lex_pos = Lexing.dummy_pos in
  Pos ("", dummy_lex_pos, dummy_lex_pos)