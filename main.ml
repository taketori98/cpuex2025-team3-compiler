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
  parsed : out_channel option;
  normalized : out_channel option;
  closured: out_channel option;
  virtualed: out_channel option;
  alloced: out_channel option;
  before_cse : out_channel option;
  before_tace : out_channel option;
  after_tace: out_channel option;
  after_iter: out_channel option
 }

let close_all inchan outchans =
  close_in inchan;
  close_out outchans.s;
  (match outchans.parsed with | Some oc -> close_out oc | None -> ());
  (match outchans.normalized with | Some oc -> close_out oc | None -> ());
  (match outchans.closured with | Some oc -> close_out oc | None -> ());
  (match outchans.virtualed with | Some oc -> close_out oc | None -> ());
  (match outchans.alloced with | Some oc -> close_out oc | None -> ());
  (match outchans.before_cse with | Some oc -> close_out oc | None -> ());
  (match outchans.before_tace with | Some oc -> close_out oc | None -> ());
  (match outchans.after_tace with | Some oc -> close_out oc | None -> ());
  (match outchans.after_iter with | Some oc -> close_out oc | None -> ())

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
  (match outchans.parsed with
  | Some oc -> Syntax.print_node 0 parsed oc
  | None -> ());
  let typed =
    try
      Typing.f parsed
    with
      | Typing.TyErr (_, msg) ->
        Printf.eprintf "%s\n" msg;
        exit 1
  in
  let normalized = KNormal.f typed in
  (match outchans.normalized with
  | Some oc -> KNormal.print_node 0 normalized oc
  | None -> ());
  let alphaed = Alpha.f normalized in
  (match outchans.before_cse with
  | Some oc -> KNormal.print_node 0 alphaed oc
  | None -> ());
  let cseed = Cse.f alphaed in
  (match outchans.before_tace with
  | Some oc -> KNormal.print_node 0 cseed oc
  | None -> ());
  let aflatterned = ArgFlat.f cseed in
  (match outchans.after_tace with
  | Some oc -> KNormal.print_node 0 aflatterned oc
  | None -> ());
  let itered =
    iter !limit
      (aflatterned) in
  (match outchans.after_iter with
  | Some oc -> KNormal.print_node 0 itered oc
  | None -> ());
  let closured = Closure.f itered in
  (match outchans.closured with
  | Some oc -> Closure.print_prog 0 closured oc
  | None -> ());
  let virtualed = Virtual.f closured in
  (match outchans.virtualed with
  | Some oc -> Asm.print_prog 0 virtualed oc
  | None -> ());
  let alloced = RegAlloc.f
    (Simm.f virtualed) in
  (match outchans.alloced with
  | Some oc -> Asm.print_prog 0 alloced oc
  | None -> ());
  Emit.f outchans.s alloced

let string s =
  let outchan = {
      s = stdout;
      parsed = None;
      normalized = None;
      closured = None;
      virtualed = None;
      alloced = None;
      before_cse = None;
      before_tace = None;
      after_tace = None;
      after_iter = None
    } in
  lexbuf outchan (Lexing.from_string s) (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)

let file f opt = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let inchan = open_in (f ^ ".ml") in
  let outchans = {
    s = open_out (f ^ ".s");
    parsed = if String.contains opt 'p' then Some(open_out (f ^ ".parsed")) else None;
    normalized = if String.contains opt 'n' then Some(open_out (f ^ ".normalized")) else None;
    closured = if String.contains opt 'c' then Some(open_out (f ^ ".closured")) else None;
    virtualed = if String.contains opt 'v' then Some(open_out (f ^ ".virtualed")) else None;
    alloced = if String.contains opt 'a' then Some(open_out (f ^ ".alloced")) else None;
    (* before_cse = Some(open_out (f ^ ".before_CSE"));
    after_cse = Some(open_out (f ^ ".after_CSE")); *)
    before_cse = None;
    before_tace = Some(open_out (f ^ ".before_TACE"));
    after_tace = Some(open_out (f ^ ".after_TACE"));
    after_iter = Some(open_out (f ^ ".after_ITER"))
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
  let opt = ref "pn" in
  Arg.parse
    [("-inline", Arg.Int(fun i -> Inline.threshold := i), "maximum size of functions inlined");
     ("-iter", Arg.Int(fun i -> limit := i), "maximum number of optimizations iterated");
     ("-opt", Arg.String(fun s -> opt := s), "output stages: p=parsed t=typed n=normalized c=closured v=virtualed a=alloced")]
    (fun s -> files := !files @ [s])
    ("Mitou Min-Caml Compiler (C) Eijiro Sumii\n" ^
     Printf.sprintf "usage: %s [-inline m] [-iter n] [-opt ptncva] ...filenames without \".ml\"..." Sys.argv.(0));
  List.iter
    (fun f -> ignore (file f !opt))
    !files
