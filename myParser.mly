%{
(* parserが利用する変数、関数、型などの定義 *)
open Syntax
let addtyp x = (x, Type.gentyp ())
(* pos: 各exprに位置情報を保持させるための関数 *)
let pos x = Loc(x, Parsing.symbol_start_pos (), Parsing.symbol_end_pos ())
exception MyParseError of int * int

let error_msg add_msg =
    let start_pos = Parsing.symbol_start_pos () in
    let end_pos = Parsing.symbol_end_pos () in
    let line_msg =
        match start_pos.pos_lnum, end_pos.pos_lnum with
        | n1, n2 when n1 = n2 -> Printf.sprintf "line %d" n1
        | n1, n2 -> Printf.sprintf "line %d-%d" n1 n2
    in
    Printf.sprintf "Parse error at %s, characters %d-%d%s"
        line_msg
        (start_pos.pos_cnum - start_pos.pos_bol)
        (end_pos.pos_cnum - end_pos.pos_bol)
        (
            match add_msg with
            | "" -> ""
            | msg -> "\n" ^ msg
        )
%}

/* (* 字句を表すデータ型の定義 (caml2html: parser_token) *) */
%token <bool> BOOL
%token <int> INT
%token <float> FLOAT
%token NOT
%token XOR
%token MINUS
%token PLUS
%token AST
%token SLASH
%token MINUS_DOT
%token PLUS_DOT
%token AST_DOT
%token SLASH_DOT
%token EQUAL
%token LESS_GREATER
%token LESS_EQUAL
%token GREATER_EQUAL
%token LESS
%token GREATER
%token IF
%token THEN
%token ELSE
%token <Id.t> IDENT
%token LET
%token IN
%token REC
%token FUN ARROW
%token COMMA
%token ARRAY_CREATE
%token DOT
%token LESS_MINUS
%token SEMICOLON
%token LPAREN
%token RPAREN
%token EOF

/* (* 優先順位とassociativityの定義（低い方から高い方へ） (caml2html: parser_prior) *) */
%nonassoc IN
%right prec_let
%right SEMICOLON
%right prec_if
%right LESS_MINUS
%nonassoc prec_tuple
%left COMMA
%left EQUAL LESS_GREATER LESS GREATER LESS_EQUAL GREATER_EQUAL
%left PLUS MINUS PLUS_DOT MINUS_DOT
%left AST SLASH AST_DOT SLASH_DOT
%left XOR
%right prec_unary_minus
%left prec_app
%left DOT

/* (* 開始記号の定義 *) */
%type <Syntax.node> exp
%start exp

%%

simple_exp: /* (* 括弧をつけなくても関数の引数になれる式 (caml2html: parser_simple) *) */
| LPAREN exp RPAREN
    { $2 }
| LPAREN RPAREN
    { pos Unit }
| BOOL
    { pos (Bool($1)) }
| INT
    { pos (Int($1)) }
| FLOAT
    { pos (Float($1)) }
| IDENT
    { pos (Var($1)) }
| simple_exp DOT LPAREN exp RPAREN
    { pos (Get($1, $4)) }

exp: /* (* 一般の式 (caml2html: parser_exp) *) */
| simple_exp
    { $1 }
| NOT exp
    %prec prec_app
    { pos (Not($2)) }
| XOR simple_exp simple_exp
    { pos (Xor($2, $3)) }
| MINUS exp
    %prec prec_unary_minus
    { pos (
        match $2 with
        | Loc (Float(f), _, _) -> Float(-.f) (* -1.23などは型エラーではないので別扱い *)
        | e -> Neg(e)
    ) }
| exp PLUS exp /* (* 足し算を構文解析するルール (caml2html: parser_add) *) */
    { pos (Add($1, $3)) }
| exp MINUS exp
    { pos (Sub($1, $3)) }
| exp AST exp
    {
        match $3 with
        | Loc (Int n, _, _) ->
            (match Utility.is_power_of_two n 0 with
            | Some count -> pos (Sll($1, pos (Int count)))
            | None -> failwith (error_msg "The multiplier must be a power of two.")
            )
        | _ -> failwith (error_msg "The multiplier must be an integer constant.")
    }
| exp SLASH exp
    {
        match $3 with
        | Loc (Int n, _, _) ->
            (match Utility.is_power_of_two n 0 with
            | Some count -> pos (Sra($1, pos (Int count)))
            | None -> failwith (error_msg "The divisor must be a power of two.")
            )
        | _ -> failwith (error_msg "The divisor must be an integer constant.")
    }
| exp EQUAL exp
    { pos (Eq($1, $3)) }
| exp LESS_GREATER exp
    { pos (Not(pos (Eq($1, $3)))) }
| exp LESS exp
    { pos (Not(pos (LE($3, $1)))) }
| exp GREATER exp
    { pos (Not(pos (LE($1, $3)))) }
| exp LESS_EQUAL exp
    { pos (LE($1, $3)) }
| exp GREATER_EQUAL exp
    { pos (LE($3, $1)) }
| IF exp THEN exp ELSE exp
    %prec prec_if
    { pos (If($2, $4, $6)) }
| MINUS_DOT exp
    %prec prec_unary_minus
    { pos (FNeg($2)) }
| exp PLUS_DOT exp
    { pos (FAdd($1, $3)) }
| exp MINUS_DOT exp
    { pos (FSub($1, $3)) }
| exp AST_DOT exp
    { pos (FMul($1, $3)) }
| exp SLASH_DOT exp
    { pos (FDiv($1, $3)) }
| LET IDENT EQUAL exp IN exp
    %prec prec_let
    { pos (Let(addtyp $2, $4, $6)) }
| LET REC fundef IN exp
    %prec prec_let
    { pos (LetRec($3, $5)) }
| FUN formal_args ARROW exp
    %prec prec_let
    { pos (EFun($2, $4)) }
| simple_exp actual_args
    %prec prec_app
    { pos (App($1, $2)) }
| elems
    %prec prec_tuple
    { pos (Tuple($1)) }
| LET LPAREN pat RPAREN EQUAL exp IN exp
    { pos (LetTuple($3, $6, $8)) }
| simple_exp DOT LPAREN exp RPAREN LESS_MINUS exp
    { pos (Put($1, $4, $7)) }
| exp SEMICOLON exp
    { pos (Let((Id.gentmp Type.Unit, Type.Unit), $1, $3)) }
| ARRAY_CREATE simple_exp simple_exp
    %prec prec_app
    { pos (Array($2, $3)) }
| error
    { failwith (error_msg "")  }

fundef:
| IDENT formal_args EQUAL exp
    { { name = addtyp $1; args = $2; body = $4 } }

formal_args:
| IDENT formal_args
    { addtyp $1 :: $2 }
| IDENT
    { [addtyp $1] }

actual_args:
| actual_args simple_exp
    %prec prec_app
    { $1 @ [$2] }
| simple_exp
    %prec prec_app
    { [$1] }

elems:
| elems COMMA exp
    { $1 @ [$3] }
| exp COMMA exp
    { [$1; $3] }

pat:
| pat COMMA IDENT
    { $1 @ [addtyp $3] }
| IDENT COMMA IDENT
    { [addtyp $1; addtyp $3] }
