(* sin, cos, atan, sqrt, print_int *)
let pi = 3.1415926535 in
let rec sin_taylor x =
  let s3 = 0.1666666667 in  (* 1/3! *)
  let s5 = 0.0083333333 in  (* 1/5! *)
  let s7 = 0.0001984127 in  (* 1/7! *)
  let x2 = x *. x in
  let x3 = x *. x2 in
  let x5 = x3 *. x2 in
  let x7 = x5 *. x2 in
  x -. (s3 *. x3) +. (s5 *. x5) -. (s7 *. x7)
in
let rec cos_taylor x =
  let c2 = 0.5 in          (* 1/2! *)
  let c4 = 0.0416666667 in (* 1/4! *)
  let c6 = 0.0013888889 in (* 1/6! *)
  let x2 = x *. x in
  let x4 = x2 *. x2 in
  let x6 = x4 *. x2 in
  1.0 -. (c2 *. x2) +. (c4 *. x4) -. (c6 *. x6)
in
let rec atan_taylor x =
  let x2 = x *. x in
  let x3 = x *. x2 in
  let x5 = x3 *. x2 in
  let x7 = x5 *. x2 in
  x -. (x3 /. 3.0) +. (x5 /. 5.0) -. (x7 /. 7.0)
in
(* sin, cosは0<=x<2piの範囲内にnormalize *)
let rec normalize theta =
  if theta < 0.0 then normalize (theta +. 2.0 *. pi)
  else if theta >= 2.0 *. pi then normalize (theta -. 2.0 *. pi)
  else theta
in
let rec sin_reduce_to_pi_quarter theta =
  if theta > (pi /. 4.0) then cos_taylor ( (pi /. 2.0) -. theta )
  else sin_taylor theta
in
let rec sin_reduce_to_pi_half theta =
  if theta > (pi /. 2.0) then sin_reduce_to_pi_quarter (pi -. theta)
  else sin_reduce_to_pi_quarter theta
in
let rec sin_reduce_to_pi theta =
  if theta > pi then sin_reduce_to_pi_half (theta -. pi)
  else sin_reduce_to_pi_half theta
in
let rec sin theta =
  let theta_norm = normalize theta in
  sin_reduce_to_pi theta_norm
in
let rec cos_reduce_to_pi_quarter theta =
  if theta > (pi /. 4.0) then sin_taylor ( (pi /. 2.0) -. theta )
  else cos_taylor theta
in
let rec cos_reduce_to_pi_half theta =
  if theta > (pi /. 2.0) then cos_reduce_to_pi_quarter (pi -. theta)
  else cos_reduce_to_pi_quarter theta
in
let rec cos_reduce_to_pi theta =
  if theta > pi then -. cos_reduce_to_pi_half (theta -. pi)
  else cos_reduce_to_pi_half theta
in
let rec cos theta =
  let theta_norm = normalize theta in
  cos_reduce_to_pi theta_norm
in
let rec atan_reduce x =
  if x > 2.4375 then (pi /. 2.0) -. atan_taylor (1.0 /. x)
  else if x > 0.4375 then (pi /. 4.0) +. atan_taylor ( (x -. 1.0) /. (x +. 1.0) )
  else atan_taylor x
in
let rec atan x =
  if x < 0.0 then -. (atan_reduce (-. x))
  else atan_reduce x
in
(* sqrtはfdivがあるからハードのほうが嬉しいかも? *)
let rec sqrt x =
  let relative_err_target = 0.00000095367431640625 in
  let rec sqrt_iter guess =
    let next_val = guess -. (fsqr guess -. x) /. (2.0 *. guess) in
    let err = abs_float (next_val -. guess) in
    if (err < relative_err_target) then next_val
    else sqrt_iter next_val
  in
  sqrt_iter (x /. 2.0)
in
(* print_intをprint_charで *)
(* 0以上かつ3桁の整数のみ、divやmodは使わないでセルフ実装 *)
let rec print_int n =
  let rec convert_num_to_char n = 48 + n in
  let rec get_hundreds_and_rest n count =
    if n >= 100 then get_hundreds_and_rest (n - 100) (count + 1)
    else (count, n)
  in
  let (hundreds, rest_after_hundreds) = get_hundreds_and_rest n 0 in
  let rec get_tens_and_rest n count =
    if n >= 10 then get_tens_and_rest (n - 10) (count + 1)
    else (count, n)
  in
  let (tens, units) = get_tens_and_rest rest_after_hundreds 0 in
  if hundreds > 0 then (
    print_char (convert_num_to_char hundreds);
    print_char (convert_num_to_char tens)
  ) else if tens > 0 then (
    print_char (convert_num_to_char tens)
  ) else ();
  print_char (convert_num_to_char units)
in ()