(* int, float, bool同士の和をすべて用いる意味のあるプログラム *)
(* 各々の和は++演算子を用いて計算できるとする *)
let rec adhoc i1 i2 f1 f2 =
  let i3 = i1 ++ i2 in
  let f3 = f1 ++ f2 in
  let b1 = i3 > 0 in
  let b2 = f3 > 0.0 in
  if (b1 ++ b2) then 1 else 0
in
let x = adhoc 3 5 2.5 4.5 in
let y = adhoc (-1) 1 (-2.5) 2.5 in
print_int x;
print_int y