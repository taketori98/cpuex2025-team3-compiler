let limit = ref 1000

let rec iter n e = (* 最適化処理をくりかえす (caml2html: main_iter) *)
  Format.eprintf "iteration %d@." n;
  if n = 0 then e else
  let e' = Elim.f (ConstFold.f (Inline.f (Assoc.f (Beta.f e)))) in
  if e = e' then e else
  iter (n - 1) e'

type outchans = {
  s : out_channel;
  parsed : out_channel option;
  normalized : out_channel option;
}

let lexbuf outchans l =
  Id.counter := 0;
  Typing.extenv := M.empty;
  let parsed = MyParser.exp MyLexer.token l in
  let typed = Typing.f parsed in
  let normalized = KNormal.f typed in
  (match outchans.parsed with
  | Some oc -> Syntax.print_syntax 0 parsed oc
  | None -> ());
  (match outchans.normalized with
  | Some oc -> KNormal.print_knormal 0 normalized oc
  | None -> ());
  Emit.f outchans.s
    (RegAlloc.f
       (Simm.f
          (Virtual.f
             (Closure.f
                (iter !limit
                   (Alpha.f normalized))))))

let string s = lexbuf {s = stdout; parsed = None; normalized = None} (Lexing.from_string s) (* 文字列をコンパイルして標準出力に表示する (caml2html: main_string) *)

let file f = (* ファイルをコンパイルしてファイルに出力する (caml2html: main_file) *)
  let inchan = open_in (f ^ ".ml") in
  let outchans = {
    s = open_out (f ^ ".s");
    parsed = Some(open_out (f ^ ".parsed"));
    normalized = Some(open_out (f ^ ".normalized"));
  } in
  try
    lexbuf outchans (Lexing.from_channel inchan);
    close_in inchan;
    close_out outchans.s;
    (match outchans.parsed with
    | Some oc -> close_out oc
    | None -> ());
    (match outchans.normalized with
    | Some oc -> close_out oc
    | None -> ());
  with e ->
    close_in inchan;
    close_out outchans.s;
    (match outchans.parsed with
    | Some oc -> close_out oc
    | None -> ());
    (match outchans.normalized with
    | Some oc -> close_out oc
    | None -> ());
    raise e

let () = (* ここからコンパイラの実行が開始される (caml2html: main_entry) *)
  let files = ref [] in
  Arg.parse
    [("-inline", Arg.Int(fun i -> Inline.threshold := i), "maximum size of functions inlined");
     ("-iter", Arg.Int(fun i -> limit := i), "maximum number of optimizations iterated")]
    (fun s -> files := !files @ [s])
    ("Mitou Min-Caml Compiler (C) Eijiro Sumii\n" ^
     Printf.sprintf "usage: %s [-inline m] [-iter n] ...filenames without \".ml\"..." Sys.argv.(0));
  List.iter
    (fun f -> ignore (file f))
    !files
