let rec f a =
  let (x1, y1) = a in
  let (x2, y2) = y1 in
  x1 + x2 + y2
in
print_int (f (1, (2, 3)))