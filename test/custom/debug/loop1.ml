let rec sum acc n =
  if n <= 0 then acc
  else sum (acc + n) (n - 1)
in
let x = sum 0 10
in
print_int x