let x = 1 in
let y = 2 in
let z = Array.make 3 0 in
let a = x + y in
let b = z.(0) in
z.(1) <- x + y;
if b <= y then
  let c = x + y in
  let d = (x + y) + y in
  print_int (c + d)
else
  let c = (x + y) + y in
  print_int (a + c)