let limit = ref 1000

let rec iter n e = (* 最適化処理をくりかえす (caml2html: main_iter) *)
  Format.eprintf "iteration %d@." n;
  if n = 0 then e else
  let e' = Elim.f (ConstFold.f (Inline.f (Assoc.f (Beta.f e)))) in
  if e = e' then e else
  iter (n - 1) e'

(* 出力チャネルの型 *)
type outchans = {
  s : out_channel;
  parsed : out_channel option;
  typed : out_channel option;
  normalized : out_channel option;
  closured: out_channel option;
  virtualed: out_channel option;
  alloced: out_channel option;
 }

let close_all inchan outchans =
  close_in inchan;
  close_out outchans.s;
  (match outchans.parsed with | Some oc -> close_out oc | None -> ());
  (match outchans.typed with | Some oc -> close_out oc | None -> ());
  (match outchans.normalized with | Some oc -> close_out oc | None -> ());
  (match outchans.closured with | Some oc -> close_out oc | None -> ());
  (match outchans.virtualed with | Some oc -> close_out oc | None -> ());
  (match outchans.alloced with | Some oc -> close_out oc | None -> ())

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
  | Some oc -> Syntax.print_syntax 0 parsed oc
  | None -> ());
  let typed = 
    try
      Typing.f parsed
    with
      | Typing.Error (e, t1, t2, (start_pos, end_pos)) ->
        let msg = Printf.sprintf "line %d:%d-%d Type error; expected %s but got %s"
          start_pos.pos_lnum (start_pos.pos_cnum - start_pos.pos_bol) (end_pos.pos_cnum - end_pos.pos_bol)
          (Type.display_type t2) (Type.display_type t1) in
        Printf.eprintf "%s\n" msg;
        exit 1
  in
  let normalized = KNormal.f typed in
  let closured = (Closure.f
       (iter !limit
          (Alpha.f normalized))) in
  let virtualed = Virtual.f closured in
  let alloced = RegAlloc.f
    (Simm.f virtualed) in
  (match outchans.normalized with
  | Some oc -> KNormal.print_knormal 0 normalized oc
  | None -> ());
  (match outchans.closured with
  | Some oc -> Closure.print_prog 0 closured oc
  | None -> ());
  (match outchans.virtualed with
  | Some oc -> Asm.print_prog 0 virtualed oc
  | None -> ());
  (match outchans.alloced with
  | Some oc -> Asm.print_prog 0 alloced oc
  | None -> ());
  Emit.f outchans.s alloced

let string s =
  let outchan = {
      s = stdout;
      parsed = None;
      typed = None;
      normalized = None;
      closured = None;
      virtualed = None;
      alloced = None
    } in
  lexbuf outchan (Lexing.from_string s) (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)

let file f opt = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let inchan = open_in (f ^ ".ml") in
  let outchans = {
    s = open_out (f ^ ".s");
    parsed = if String.contains opt 'p' then Some(open_out (f ^ ".parsed")) else None;
    typed = if String.contains opt 't' then Some(open_out (f ^ ".typed")) else None;
    normalized = if String.contains opt 'n' then Some(open_out (f ^ ".normalized")) else None;
    closured = if String.contains opt 'c' then Some(open_out (f ^ ".closured")) else None;
    virtualed = if String.contains opt 'v' then Some(open_out (f ^ ".virtualed")) else None;
    alloced = if String.contains opt 'a' then Some(open_out (f ^ ".alloced")) else None;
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
