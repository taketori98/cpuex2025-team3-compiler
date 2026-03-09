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

(* 最適化の各種名称とそれらが有効かどうか *)
type opt_middle_target = {
  name : string;
  func : KNormal.program -> KNormal.program;
  enabled: bool ref;
}

type opt_back_target = {
  name : string;
  func_bb : BasicBlock.prog_bb -> BasicBlock.prog_bb;
  enabled: bool ref;
}

let opt_middle_targets = [
  {name = "beta"; func = Beta.f; enabled = ref true};
  {name = "assoc"; func = Assoc.f; enabled = ref true};
  {name = "inline"; func = Inline.f; enabled = ref true};
  {name = "constfold"; func = ConstFold.f; enabled = ref true};
  {name = "elim"; func = Elim.f; enabled = ref true};
  {name = "cse"; func = Cse.f; enabled = ref true};
  {name = "argflat"; func = ArgFlat.f; enabled = ref true};
]

let opt_back_targets : opt_back_target list = [
  {name = "constfold-bb"; func_bb = ConstFoldBb.f; enabled = ref true};
  (* {name = "cse-bb"; func_bb = CseBb.f; enabled = ref true}; *)
  {name = "dce-bb"; func_bb = DceBb.f; enabled = ref true};
]

let opt_middle_iter_limit = ref 1000
let opt_back_iter_limit = ref 5

(* lib/globalsといった追加ファイルの情報とそれらが有効かどうか *)
type additional_file = {
  name : string;
  path : string;
  enabled: bool ref;
}

let additional_files = [
  {
    name = "globals";
    path = "raytracer/globals.ml";
    enabled = ref true;
  };
  {
    name = "lib";
    path = "src/lib/lib.ml";
    enabled = ref true;
  };
]

let rec opt_middle_iter n e = (* 最適化処理をくりかえす (caml2html: main_iter) *)
  Format.eprintf "iteration %d@." n;
  if n = 0 then e else
  let e' = List.fold_left
    (fun acc (target: opt_middle_target) ->
      if !(target.enabled) then
        target.func acc
      else
        acc
    ) e opt_middle_targets in
  if e = e' then e else
  opt_middle_iter (n - 1) e'

let rec opt_back_iter n e =
  Format.eprintf "backend iteration %d@." n;
  if n = 0 then e else
  let e' = List.fold_left
    (fun acc (target: opt_back_target) ->
      if !(target.enabled) then
        target.func_bb acc
      else
        acc
    ) e opt_back_targets in
  if e = e' then e else
  opt_back_iter (n - 1) e'

let alloc_by_graph = ref true
let does_convert_loop = ref true
let no_gvar = ref false

let lexbuf outchans l ml_name =
  Id.counter := 0;
  Typing.extenv := M.empty;
  Pos.ml_name := ml_name;
  let lex_and_parse l ml_name =
    try
      MyParser.exp MyLexer.token l
    with
    | Failure msg ->
      Printf.eprintf "file: %s\n%s\n" ml_name msg;
      exit 1
    in
  let input_parsed = lex_and_parse l ml_name in
  let concat_parsed =
    List.fold_right
      (fun af acc ->
        if !(af.enabled) then (
          Pos.ml_name := af.path;
          let inchan = open_in af.path in
          let parsed = lex_and_parse (Lexing.from_channel inchan) af.path in
          close_in inchan;
          Syntax.concat_syntax_wrapper parsed acc
        ) else
          acc
      ) additional_files input_parsed in
  dump_opt outchans "parsed" (Syntax.print_node 0 concat_parsed);
  let preprocessed = Pre.pre_wrapper concat_parsed in
  let typed =
    try
      Typing.f preprocessed
    with
    | Typing.TyErr (_, msg) ->
      Printf.eprintf "file: %s\n%s\n" ml_name msg;
      exit 1
  in
  let normalized = KNormal.f typed in
  let loop_converted = if !does_convert_loop then LoopConvert.f normalized else normalized in
  let alphaed = Alpha.f loop_converted in
  let globals =
    if !no_gvar then { KNormal.globals = []; KNormal.main = alphaed }
    else GlobalVar.f alphaed in
  dump_opt outchans "normalized" (KNormal.print_program 0 globals);
  let itered = opt_middle_iter !opt_middle_iter_limit globals in
  dump_opt outchans "itered" (KNormal.print_program 0 itered);
  let closured =
    try
      Closure.f itered.main
    with
    | Failure msg ->
      Printf.eprintf "file: %s\n%s\n" ml_name msg;
      exit 1
  in
  dump_opt outchans "closured" (Closure.print_prog 0 closured);
  let virtualed = Virtual.f closured in
  dump_opt outchans "virtualed" (Asm.print_prog 0 virtualed);
  if !alloc_by_graph then (
    Utility.alloc_oc := List.assoc_opt "alloced" outchans.others;
    let block_data = BuildBlock.f (virtualed) in
    let itered = opt_back_iter !opt_back_iter_limit (block_data) in
    let simmed = DceBb.f (SimmBb.f itered) in
    let allocdata = RegAllocGraph.f simmed in
    EmitBb.f outchans.s allocdata
  ) else (
    let simmed = Simm.f virtualed in
    let alloced = RegAlloc.f simmed in
    dump_opt outchans "alloced" (Asm.print_prog 0 alloced);
    Emit.f outchans.s alloced
  )

let string s = (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)
  let outchan = {
    s = stdout;
    others = [];
  } in
  lexbuf outchan (Lexing.from_string s) "input_string"

let close_all inchan outchans =
  close_in inchan;
  close_out outchans.s;
  List.iter (fun (_, oc) ->
    close_out oc
  ) outchans.others

let file f dump_option suffix = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let filename =
    if Filename.check_suffix f ".ml" then
      Filename.chop_suffix f ".ml"
    else
      f
  in
  let output_filename = filename ^ suffix in
  let inchan = open_in (filename ^ ".ml") in
  let outchans = {
    s = open_out (output_filename ^ ".s");
    others = List.filter_map (fun (symbol, name) ->
      if String.contains dump_option symbol
        then Some (name, open_out (output_filename ^ "." ^ name))
        else None
    ) dump_targets
  } in
  try
    lexbuf outchans (Lexing.from_channel inchan) (filename ^ ".ml");
    close_all inchan outchans;
  with
  | e ->
    close_all inchan outchans;
    raise e

let () = (* ここからコンパイラの実行が開始される (caml2html: main_entry) *)
  Printf.printf "\n";
  let files = ref [] in
  let dump_option = ref "pn" in
  let suffix = ref "" in
  let iter_specs =
    List.map
      (fun (target: opt_middle_target) ->
        let flag = "--no-" ^ target.name in
        (flag,
        Arg.Unit (fun () -> if !(target.enabled) then target.enabled := false else ()),
        "disable " ^ target.name ^ " optimization"))
      opt_middle_targets
  in
  let additional_files_specs =
    List.map
      (fun af ->
        let flag = "--without-" ^ af.name in
        (flag,
         Arg.Unit (fun () -> af.enabled := false),
         "disable including additional file " ^ af.name))
      additional_files
  in
  let static_specs = [
    ("-inline", Arg.Int(fun i -> Inline.threshold := i), "maximum size of functions inlined");
    ("-maxiter", Arg.Int(fun i -> opt_middle_iter_limit := i), "maximum number of optimizations iterated");
    ("-dump", Arg.String(fun s -> dump_option := s),
    Printf.sprintf "output stages: " ^
      (String.concat "" (List.map (fun (c, name) -> Printf.sprintf "%c=%s " c name) dump_targets)));
    ("-suffix", Arg.String(fun s -> suffix := s), "set output filename suffix");
    ("--no-iter", Arg.Unit (fun () ->
      List.iter (fun (target: opt_middle_target) -> target.enabled := false) opt_middle_targets), "disable all optimizations");
    ("--naive-alloc", Arg.Unit (fun () -> alloc_by_graph := false), "register allocation by naive method, not graph coloring");
    ("--no-loop", Arg.Unit (fun () -> does_convert_loop := false), "disable loop conversion");
    ("--no-gvar", Arg.Unit (fun () -> no_gvar := true), "disable global variable extraction (globals will be empty)");
  ] in
  Arg.parse
    (static_specs @ iter_specs @ additional_files_specs)
    (fun s -> files := !files @ [s])
    ("Mitou Min-Caml Compiler (C) Eijiro Sumii\n" ^
     Printf.sprintf "usage:
      dune exec -- mincaml [-inline m] [-maxiter n] [-dump %s] [-suffix s] filenames\n"
      (String.concat "" (List.map (fun (c, _) -> Printf.sprintf "%c" c) dump_targets)));
  List.iter
    (fun f -> ignore (file f !dump_option !suffix))
    !files
