(* sin 0からsin 2 pi近くまで *)
let rec test_sin x =
  let pi = 3.1415926535897932384626433832795 in
  let step = 0.1 in
  let rec loop theta =
    if theta >= (2.0 *. pi) then ()
    else
      let sin_val = sin theta in
      print_int (int_of_float ((sin_val +. 1.0) *. 100.0)); (* 小数点以下3桁まで表示 *)
      print_char 10;
      loop (theta +. step)
  in
  loop x
in test_sin 0.0