let size = 4 in
let pixel = 128 in
let max_iter = 50 in
let version = 3 in

let rec write_ppm_header version =
  (
    print_char 80; (* 'P' *)
    print_char (48 + version); (* 48 = '0' *)
    print_char 10; (* '\n' *)
    print_int pixel;
    print_char 32; (* ' ' *)
    print_int pixel;
    print_char 32;
    print_int 255;
    print_char 10
  )
in

let rec draw version is_white =
  let color = if is_white then 255 else 0 in
  if version = 3 then (
    print_int color;  (* Red   *)
    print_char 32;            (* ' '   *)
    print_int color;  (* Green *)
    print_char 32;            (* ' '   *)
    print_int color;  (* Blue  *)
    print_char 10             (* '\n'  *)
  ) else ( (* version = 6  *)
    print_char color; (* Red   *)
    print_char color; (* Green *)
    print_char color  (* Blue  *)
  )
in

let rec iter k a b x y =
  if k >= max_iter then false else
  let a' = a *. a -. b *. b +. x in
  let b' = 2. *. a *. b +. y in
  if a' *. a' +. b' *. b' > 4.0 then true else
  iter (k + 1) a' b' x y
in

let rec loop_j i j x =
  if j >= pixel then ()
  else
    let y = (float_of_int j *. float_of_int size) /. float_of_int pixel -. float_of_int size /. 2. in
    draw version (iter 0 0.0 0.0 x y);
    loop_j i (j + 1) x
in

let rec loop_i i =
  if i >= pixel then ()
  else
    let x = (float_of_int i *. float_of_int size) /. float_of_int pixel -. float_of_int size /. 2. in
    loop_j i 0 x;
    loop_i (i + 1)
in

write_ppm_header version; loop_i 0