let rec f a b c =
  let (x1, y1) = a in
  if x1 <= y1
    then
      let (x2, y2) = b in
      x1 + x2 + y2
    else
      let (x3, y3) = c in
      y1 + x3 + y3
in print_int (f (1, 2) (3, 4) (5, 6))