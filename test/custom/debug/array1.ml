let rec f _ = 123 in
let y = Array.make 10 3 in
let x = 456 in
print_int (if y.(0) = 3 then f () + y.(1) + x else 7)
