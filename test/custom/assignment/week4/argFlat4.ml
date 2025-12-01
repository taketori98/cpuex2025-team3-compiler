let rec f a =
  let (x, y) = a in
  (x, y, a)
in
let (p, q, r) = f (1, 2)
in (print_int p)