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

(* Static/global value printing used by frontend and other passes *)
type static_value =
  | SInt of int
  | SFloat of float
  | SGlobal of Id.t
  | STuple of static_value list
  | SInit of int * global_init
and global_init =
  | GInt of int
  | GFloat of float
  | GTuple of static_value list
  | GArray of { allocator : Id.t; length : int; init : static_value }

type global_var = { gname : Id.t; gtype : Type.t; ginit : global_init }

let print_global outchan { gname; gtype; ginit } =
  let rec print_static_value = function
    | SInt i -> Printf.sprintf "%d" i
    | SFloat f -> Printf.sprintf "%f" f
    | SGlobal x -> x
    | STuple xs ->
        Printf.sprintf "(%s)" (String.concat ", " (List.map print_static_value xs))
    | SInit (obj_id, g) -> Printf.sprintf "#%d:%s" obj_id (print_ginit g)
  and print_ginit = function
    | GInt i -> Printf.sprintf "GInt %d" i
    | GFloat f -> Printf.sprintf "GFloat %f" f
    | GTuple xs -> Printf.sprintf "GTuple (%s)" (String.concat ", " (List.map print_static_value xs))
    | GArray { allocator; length; init } ->
        Printf.sprintf "GArray allocator=%s length=%d init=%s" allocator length (print_static_value init)
  in
  Printf.fprintf outchan "Global %s : %s = %s\n" gname (Type.display_type gtype) (print_ginit ginit)