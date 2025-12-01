let rec f x y =
  x + y
in
let a = f 1 in
let b = a 2 in
print_int b