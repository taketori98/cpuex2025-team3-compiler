let rec f x y =
  (print_int x; fun z -> x + y + z)
in let a = f 1 in
let b = a 2 3 in
print_int b