let rec f x =
  (print_int x; fun z -> x + z)
in
let b = f 1 2 in
()

(* 今は(f 1) 2としないと落ちる *)