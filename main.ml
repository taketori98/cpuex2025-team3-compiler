(* 出力チャネルの型 *)
type outchans = {
  s : out_channel;
  others : (string * out_channel) list;
}

let dump_targets = [
  ('p', "parsed");
  ('n', "normalized");
  ('i', "itered");
  ('c', "closured");
  ('v', "virtualed");
  ('a', "alloced")
]

let dump_opt outchans name f =
  match List.assoc_opt name outchans.others with
  | Some oc -> f oc
  | None -> ()

let iter_targets =
  [
    ("beta", Beta.f);
    ("assoc", Assoc.wrapper);
    ("inline", Inline.f);
    ("constfold", ConstFold.f);
    ("elim", Elim.wrapper);
    ("cse", Cse.f);
    ("argflat", ArgFlat.f)
  ]

let limit = ref 1000

let rec iter n iter_is_enabled e = (* 最適化処理をくりかえす (caml2html: main_iter) *)
  Format.eprintf "iteration %d@." n;
  if n = 0 then e else
  let e' = List.fold_left
    (fun acc (name, func) ->
      if !(List.assoc name iter_is_enabled) then
        func acc
      else
        acc
    ) e iter_targets in
  if e = e' then e else
  iter (n - 1) iter_is_enabled e'

let lexbuf outchans l iter_is_enabled =
  let lib = open_in "lib/lib.ml" in
  let global = open_in "raytracer/globals.ml" in
  Id.counter := 0;
  Typing.extenv := M.empty;
  let lex_and_parse l =
    try
      MyParser.exp MyLexer.token l
    with
      | Failure msg ->
        Printf.eprintf "%s\n" msg;
        exit 1
    in
  let input_parsed = lex_and_parse l in
  let lib_parsed = lex_and_parse (Lexing.from_channel lib) in
  let global_parsed = lex_and_parse (Lexing.from_channel global) in
  let concat_parsed =
    Syntax.concat_syntax_wrapper
      lib_parsed
      (Syntax.concat_syntax_wrapper
        global_parsed
        input_parsed) in
  dump_opt outchans "parsed" (Syntax.print_node 0 concat_parsed);
  let preprocessed = Pre.pre_wrapper concat_parsed in
  let typed =
    try
      Typing.f preprocessed
    with
      | Typing.TyErr (_, msg) ->
        Printf.eprintf "%s\n" msg;
        exit 1
  in
  let normalized = KNormal.f typed in
  dump_opt outchans "normalized" (KNormal.print_node 0 normalized);
  let alphaed = Alpha.f normalized in
  let itered = iter !limit iter_is_enabled (alphaed) in
  dump_opt outchans "itered" (KNormal.print_node 0 itered);
  let closured =
    try
      Closure.f itered
    with
      | Failure msg ->
        Printf.eprintf "%s\n" msg;
        exit 1
  in
  dump_opt outchans "closured" (Closure.print_prog 0 closured);
  let virtualed = Virtual.f closured in
  dump_opt outchans "virtualed" (Asm.print_prog 0 virtualed);
  let simmed = Simm.f virtualed in
  let alloced = RegAlloc.f simmed in
  dump_opt outchans "alloced" (Asm.print_prog 0 alloced);
  Emit.f outchans.s alloced

let string s =
  let outchan = {
    s = stdout;
    others = [];
  } in
  lexbuf outchan (Lexing.from_string s) (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)

let close_all inchan outchans =
  close_in inchan;
  close_out outchans.s;
  List.iter (fun (_, oc) ->
    close_out oc
  ) outchans.others

let file f dump_option iter_is_enabled = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let filename =
    if Filename.check_suffix f ".ml" then
      Filename.chop_suffix f ".ml"
    else
      f
  in
  let inchan = open_in (filename ^ ".ml") in
  let outchans = {
    s = open_out (filename ^ ".s");
    others = List.filter_map (fun (symbol, name) ->
      if String.contains dump_option symbol
        then Some (name, open_out (filename ^ "." ^ name))
        else None
    ) dump_targets
  } in
  try
    lexbuf outchans (Lexing.from_channel inchan) iter_is_enabled;
    close_all inchan outchans;
  with
  | e ->
      close_all inchan outchans;
      raise e

let () = (* ここからコンパイラの実行が開始される (caml2html: main_entry) *)
  Printf.printf "\n";
  let files = ref [] in
  let dump_option = ref "pn" in
  let iter_is_enabled =
    List.map
      (fun (name, _) -> (name, ref true)) iter_targets in
  let iter_specs =
    List.map
      (fun (name, _) ->
        let flag = "--no-" ^ name in
        (flag,
        Arg.Unit (fun () ->
          match List.assoc_opt name iter_is_enabled with
          | Some r -> r := false
          | None -> ()),
        "disable " ^ name ^ " optimization"))
      iter_targets in
  let static_specs = [
    ("-inline", Arg.Int(fun i -> Inline.threshold := i), "maximum size of functions inlined");
    ("-iter", Arg.Int(fun i -> limit := i), "maximum number of optimizations iterated");
    ("-dump", Arg.String(fun s -> dump_option := s),
    Printf.sprintf "output stages: " ^
      (String.concat "" (List.map (fun (c, name) -> Printf.sprintf "%c=%s " c name) dump_targets)))
  ] in
  Arg.parse
    (static_specs @ iter_specs)
    (fun s -> files := !files @ [s])
    ("Mitou Min-Caml Compiler (C) Eijiro Sumii\n" ^
     Printf.sprintf "usage:
      %s [-inline m] [-iter n] [-dump %s] ...filenames without \".ml\"...\n"
      Sys.argv.(0)
      (String.concat "" (List.map (fun (c, _) -> Printf.sprintf "%c" c) dump_targets)));
  List.iter
    (fun f -> ignore (file f !dump_option iter_is_enabled))
    !files
