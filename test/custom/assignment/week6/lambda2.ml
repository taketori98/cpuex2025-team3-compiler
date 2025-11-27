let rec f x =
  (fun z -> x + z)
in
let b = f 1 2 in
()