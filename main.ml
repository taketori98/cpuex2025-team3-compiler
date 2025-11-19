let limit = ref 1000

let rec iter n e = (* 最適化処理をくりかえす (caml2html: main_iter) *)
  Format.eprintf "iteration %d@." n;
  if n = 0 then e else
  let e' = ArgFlat.f (Elim.wrapper (ConstFold.f (Inline.f (Assoc.wrapper (Beta.f e))))) in
  if e = e' then e else
  iter (n - 1) e'

(* 出力チャネルの型 *)
type outchans = {
  s : out_channel;
  others : (string * out_channel) list;
}

let output_files = ["parsed"; "normalized"; "itered"; "closured"; "virtualed"; "alloced"]

let close_all inchan outchans =
  close_in inchan;
  close_out outchans.s;
  List.iter (fun (_, oc) ->
    close_out oc
  ) outchans.others

let output_opt outchans name f =
  match List.assoc_opt name outchans.others with
  | Some oc -> f oc
  | None -> ()

let lexbuf outchans l =
  Id.counter := 0;
  Typing.extenv := M.empty;
  (* 以下中間出力に対応 *)
  let parsed =
    try
      MyParser.exp MyLexer.token l
    with
      | Failure msg ->
        Printf.eprintf "%s\n" msg;
        exit 1
    in
  output_opt outchans "parsed" (Syntax.print_node 0 parsed);
  let typed =
    try
      Typing.f parsed
    with
      | Typing.TyErr (_, msg) ->
        Printf.eprintf "%s\n" msg;
        exit 1
  in
  let normalized = KNormal.f typed in
  output_opt outchans "normalized" (KNormal.print_node 0 normalized);
  let alphaed = Alpha.f normalized in
  let cseed = Cse.f alphaed in
  let aflatterned = ArgFlat.f cseed in
  let itered =
    iter !limit
      (aflatterned) in
  output_opt outchans "itered" (KNormal.print_node 0 itered);
  let closured = Closure.f itered in
  output_opt outchans "closured" (Closure.print_prog 0 closured);
  let virtualed = Virtual.f closured in
  output_opt outchans "virtualed" (Asm.print_prog 0 virtualed);
  let alloced = RegAlloc.f
    (Simm.f virtualed) in
  output_opt outchans "alloced" (Asm.print_prog 0 alloced);
  Emit.f outchans.s alloced

let string s =
  let outchan = {
    s = stdout;
    others = [];
  } in
  lexbuf outchan (Lexing.from_string s) (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)

let file f outopt = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let inchan = open_in (f ^ ".ml") in
  let outchans = {
    s = open_out (f ^ ".s");
    others = List.filter_map (fun name ->
      if String.contains outopt (String.get name 0)
        then Some (name, open_out (f ^ "." ^ name))
        else None
    ) output_files
  } in
  try
    lexbuf outchans (Lexing.from_channel inchan);
    close_all inchan outchans;
  with
  | e ->
      close_all inchan outchans;
      raise e

let () = (* ここからコンパイラの実行が開始される (caml2html: main_entry) *)
  Printf.printf "\n";
  let files = ref [] in
  let outopt = ref "pn" in
  Arg.parse
    [("-inline", Arg.Int(fun i -> Inline.threshold := i), "maximum size of functions inlined");
     ("-iter", Arg.Int(fun i -> limit := i), "maximum number of optimizations iterated");
     ("-out", Arg.String(fun s -> outopt := s), "output stages: p=parsed n=normalized i=itered c=closured v=virtualed a=alloced")]
    (fun s -> files := !files @ [s])
    ("Mitou Min-Caml Compiler (C) Eijiro Sumii\n" ^
     Printf.sprintf "usage: %s [-inline m] [-iter n] [-out pnicva] ...filenames without \".ml\"..." Sys.argv.(0));
  List.iter
    (fun f -> ignore (file f !outopt))
    !files
