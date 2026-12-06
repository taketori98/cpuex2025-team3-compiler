(* sin, cos, atan, sqrt, print_int *)
let pi = 3.1415926535 in
let two_pi = 6.283185307 in
let inv_two_pi = 0.1591549431 in

let rec sin_taylor x =
  let x2 = x *. x in
  let x3 = x *. x2 in
  let x5 = x3 *. x2 in
  let x7 = x5 *. x2 in
  x -. (x3 /. 6.0) +. (x5 /. 120.0) -. (x7 /. 5040.0)
in
let rec cos_taylor x =
  let x2 = x *. x in
  let x4 = x2 *. x2 in
  let x6 = x4 *. x2 in
  let x8 = x4 *. x4 in
  1.0 -. (x2 /. 2.0) +. (x4 /. 24.0) -. (x6 /. 720.0) +. (x8 /. 40320.0)
in
let rec atan_taylor x =
  let x2 = x *. x in
  let x3 = x *. x2 in
  let x5 = x3 *. x2 in
  let x7 = x5 *. x2 in
  let x9 = x7 *. x2 in
  let x11 = x9 *. x2 in
  let x13 = x11 *. x2 in
  x -. (x3 /. 3.0) +. (x5 /. 5.0) -. (x7 /. 7.0) +. (x9 /. 9.0) -. (x11 /. 11.0) +. (x13 /. 13.0)
in

(* sin, cosは0<=x<2piの範囲内にnormalize *)
let rec normalize theta =
  if theta < 0.0 then
    let q = floor (theta *. inv_two_pi) in
    normalize (theta -. (q *. two_pi))
  else if theta >= two_pi then
    let q = floor (theta *. inv_two_pi) in
    normalize (theta -. (q *. two_pi))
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
  if theta > pi then -. sin_reduce_to_pi_half (theta -. pi)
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
  if theta > (pi /. 2.0) then -. cos_reduce_to_pi_quarter (pi -. theta)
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

(* print_int、0以上かつ3桁の整数のみ *)
let rec print_int n =
  let rec convert_num_to_char n = n + 48 in
  let rec rest cnt n flag =
    if n >= 10 then rest (cnt + 1) (n - 10) flag
    else
      ((if flag then print_char (convert_num_to_char cnt)
      else (if cnt > 0 then print_char (convert_num_to_char cnt) else ()));
      print_char (convert_num_to_char n))
  in
  let rec hundred cnt n flag =
    if n >= 100 then hundred (cnt + 1) (n - 100) true
    else
      ((if cnt > 0 then print_char (convert_num_to_char cnt) else ());
      rest 0 n flag)
  in hundred 0 n false
  (*
in
  let rec print_int n =
  let rec convert_num_to_char n = n + 48 in
  let rec hundred cnt m =
    if m >= 100 then hundred (cnt + 1) (m - 100)
    else
      (print_char (convert_num_to_char cnt);
        let rec ten cnt2 m2 =
          if m2 >= 10 then ten (cnt2 + 1) (m2 - 10)
          else (print_char (convert_num_to_char cnt2);
                print_char (convert_num_to_char m2))
        in
        ten 0 m)
  in
  hundred 0 n *)
in ()