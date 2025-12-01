(* 配列を2つに分割する関数 *)
let rec split_at n lst =
  if n <= 0 then ([], lst)
  else match lst with
    | [] -> ([], [])
    | x::xs ->
        let (a, b) = split_at (n - 1) xs in
        (x :: a, b)