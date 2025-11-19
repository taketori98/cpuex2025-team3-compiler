let rec f x y =
  if x then
    not y
  else
    let a = xor x false in
    let b = xor a y in
    b
in
let p = f true false in ()