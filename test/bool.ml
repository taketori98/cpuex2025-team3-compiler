(* xorとnotを使ういい感じのテスト *)
let rec f x y =
  if x then
    not y
  else
    let a = x xor false in
    let b = a xor y in
    b
in
let p = f true false in ()