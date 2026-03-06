let rec outer acc n =
  let rec inner acc m =
    let rec mod2 x = x - (x / 2) * 2 in
    if m <= 0 then acc
    else
      let next = if mod2 m = 0 then m else m + 1 in
      inner (acc + next) (m - 1)
  in
  if n <= 0 then acc
  else
    let inner_sum = inner 0 n in
    outer (acc + inner_sum) (n - 1)
in
let x = outer 0 10
in
print_int x