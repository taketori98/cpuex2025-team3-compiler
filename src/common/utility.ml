(* 配列を2つに分割する関数 *)
let rec split_at n lst =
  if n <= 0 then ([], lst)
  else match lst with
    | [] -> ([], [])
    | x::xs ->
        let (a, b) = split_at (n - 1) xs in
        (x :: a, b)

(* nが2の指数であるか調べ、そうであればその指数を返す *)
let rec is_power_of_two n count =
  if n = 1 then Some(count)
  else if n mod 2 <> 0 || n = 0 then None
  else is_power_of_two (n / 2) (count + 1)

(* hashtblを更新 *)
let tbl_update table key default f =
  let old_val = Hashtbl.find_opt table key |> Option.value ~default in
  Hashtbl.replace table key (f old_val)

(* GraphColoringをする際にデバッグ情報をprintする関数 *)
let alloc_oc: out_channel option ref = ref None
let print_alloc fmt =
  match !alloc_oc with
  | Some oc -> Printf.fprintf oc fmt
  | None -> Printf.ifprintf stdout fmt

let apply_if_oc fn oc =
  match oc with
  | Some oc -> fn oc
  | None -> ()