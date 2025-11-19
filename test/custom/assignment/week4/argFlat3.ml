let rec f a b =
  let (x, y) = a in
  let rec g c =
    let rec h d e =
      let (u, v) = b in
      let (s, t) = d in
      (u + s, v - t, e)
    in h (c + 1, c - 1) (3, 4)
  in
  let (p, q, r) = g x in p
in
print_int (f (1, 2) (5, 6))