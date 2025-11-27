let rec f x =
  (print_int x; fun z -> x + z)
in
let b = f 1 2 in
()

(* (f 1) 2としなくてもOK *)