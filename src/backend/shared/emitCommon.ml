open Asm
open Utility

let rec lines_of_static sv =
  match sv with
  | SInt i -> [Printf.sprintf "\t.word\t%d\n" i]
  | SFloat d -> [Printf.sprintf "\t.word\t%ld\n" (Int32.bits_of_float d)]
  | SGlobal l -> [Printf.sprintf "\t.word\t%s\n" l]
  | STuple xs -> List.flatten (List.map lines_of_static xs)
  | SInit (id, _g) -> [Printf.sprintf "\t.word\t%s\n" ("sinit_" ^ string_of_int id)]

let emit_static oc sv = List.iter (fun l -> Printf.fprintf oc "%s" l) (lines_of_static sv)

let all_equal lst =
  match lst with
  | [] -> false
  | hd :: tl -> List.for_all (fun x -> x = hd) tl

let emit_data_section oc globs fdata =
  if globs <> [] || fdata <> [] then begin
    Printf.fprintf oc "\t.data\n";
    let sinit_table = Hashtbl.create 32 in
    let rec collect_sinits_in_static sv =
      match sv with
      | SInit (id, g) -> [(id, g)]
      | STuple xs -> List.flatten (List.map collect_sinits_in_static xs)
      | _ -> []
    in
    let rec collect_sinits_in_ginit = function
      | GInt _ | GFloat _ -> []
      | GTuple xs -> List.flatten (List.map collect_sinits_in_static xs)
      | GArray { init; _ } -> collect_sinits_in_static init
    in
    let rec emit_sinit id ginit =
      if Hashtbl.mem sinit_table id then () else begin
        (* emit nested sinits first *)
        List.iter (fun (id2, g2) -> emit_sinit id2 g2) (collect_sinits_in_ginit ginit);
        let label = "sinit_" ^ string_of_int id in
        Hashtbl.add sinit_table id label;
        Printf.fprintf oc "\t.align 2\n";
        Printf.fprintf oc "%s:\n" label;
        (match ginit with
        | GInt i -> Printf.fprintf oc "\t.word\t%d\n" i
        | GFloat f -> Printf.fprintf oc "\t.word\t%ld\n" (Int32.bits_of_float f)
        | GTuple xs -> List.iter (fun sv -> emit_static oc sv) xs
        | GArray { allocator = _; length; init } ->
            if length = 0 then () else (
              match init with
              | STuple elems ->
                  if all_equal elems && List.length elems = length then
                    let element_lines = lines_of_static (List.hd elems) in
                    Printf.fprintf oc "\t.rept %d\n" length;
                    List.iter (fun l -> Printf.fprintf oc "%s" l) element_lines;
                    Printf.fprintf oc "\t.endr\n"
                  else
                    List.iter (fun sv -> emit_static oc sv) elems
              | _ ->
                  let element_lines = lines_of_static init in
                  if element_lines = [] then () else (
                    Printf.fprintf oc "\t.rept %d\n" length;
                    List.iter (fun l -> Printf.fprintf oc "%s" l) element_lines;
                    Printf.fprintf oc "\t.endr\n"
                  )
            )
        )
      end
    in
    List.iter (fun g ->
      (* emit any nested SInit objects first, so labels exist for references *)
      List.iter (fun (id, git) -> emit_sinit id git) (collect_sinits_in_ginit g.ginit);
      Printf.fprintf oc "\t.align 2\n";
      Printf.fprintf oc "%s:\t # %s\n" g.gname (Type.display_type g.gtype);
      match g.ginit with
      | GInt i -> Printf.fprintf oc "\t.word\t%d\n" i
      | GFloat f -> Printf.fprintf oc "\t.word\t%ld\n" (Int32.bits_of_float f)
      | GTuple xs -> List.iter (fun sv -> emit_static oc sv) xs
      | GArray { allocator = _; length; init } ->
          if length = 0 then () else (
            match init with
            | STuple elems ->
                if all_equal elems && List.length elems = length then
                  let element_lines = lines_of_static (List.hd elems) in
                  Printf.fprintf oc "\t.rept %d\n" length;
                  List.iter (fun l -> Printf.fprintf oc "%s" l) element_lines;
                  Printf.fprintf oc "\t.endr\n"
                else
                  List.iter (fun sv -> emit_static oc sv) elems
            | _ ->
                (* scalar init: repeat the element length times *)
                let element_lines = lines_of_static init in
                if element_lines = [] then () else (
                  Printf.fprintf oc "\t.rept %d\n" length;
                  List.iter (fun l -> Printf.fprintf oc "%s" l) element_lines;
                  Printf.fprintf oc "\t.endr\n"
                )
          )
    ) globs;
    List.iter (fun (Id.L(x), d) ->
      Printf.fprintf oc "\t.align 2\n";
      Printf.fprintf oc "%s:\t # %f\n" x d;
      Printf.fprintf oc "\t.word\t%ld\n" (Int32.bits_of_float d)
    ) fdata;
  end
