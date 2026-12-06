# 2025 年度 CPU 実験第 3 班コンパイラ

## はじめに

最終発表会まで開発をしていたため、動作の保証はしていません。そのかわり適度な粒度でcommitがされているので適宜遡ってください。

## 改造部分について

### 使い方

#### コンパイル

1. OCaml と dune が実行可能な環境を用意する。
2. `ppx_deriving`パッケージを入れていない場合、以下のコマンドで導入する。
   ```bash
   opam install ppx_deriving
   ```
3. トップディレクトリで以下のコマンドを実行する。

   ```bash
   dune exec mincaml (sourcefile)
   ```

- sourcefile は `cpuex.ml` のように拡張子つき、または `cpuex` のように拡張子なしで指定できる。
- 複数ファイルを並べて指定することも可能。ただしコンパイルは独立に行われる。

4. 問題がなければアセンブリファイルが出力される。オプションで指定した場合(後述)は各種中間ファイルも出力される。

- ファイル名はコンパイル時の ml ファイルの名称に準じる。

#### 対応アセンブリ言語

自班のアーキテクチャのみに対応している。ISA については後日記載予定。

デフォルトでは自班のアーキテクチャへの出力を行う。オリジナルの MinCaml では x86, PowerPC, SPARC へのコンパイルができるが、改造版 MinCaml ではサポートしていない。

#### オプション

オリジナルの MinCaml に加えて以下のオプションに対応している。詳細は`--help`を参照していただきたい。

- 中間ファイル名を出力するかどうか
- 各種最適化を行うかどうか
- レジスタ割り当ての方法(MinCaml実装のものとグラフ彩色のもの)
- 出力ファイルにつける名前のsuffixを設定

なお、オプションをつけて実行する場合は、以下のように`mincaml`の前に`--`を入れる必要がある。

```bash
dune exec -- mincaml --help
```

デフォルトではコンテスト用に必要な機能が搭載されているが、一般には不要であることも多い。以下のオプションをつけることで無効化することが可能である。

- `without-lib`
  - デフォルトではsin,cos,atan,print_intといったライブラリ関数が実装されているが、それを無効化するためのオプション。
  - 各関数の実装は`src/lib.ml`にある。
- `without-globals`
  - コンテスト用レイトレプログラムでは`globals.ml`というファイルが必要であるため、デフォルトではこのファイルが`raytracer/`直下に置かれていることを要求した上で、そのファイルをコンパイル対象の前につけてからコンパイルを行う。これを無効化するためのオプション。
  - 東大CPU実験で配布されているレイトレファイルのプログラムをコンパイルする場合を除き、このオプションが必要である(近々改善予定)。

#### 生成されたファイルの削除

以下のコマンドを実行することで生成された中間ファイル等を削除できる。

```bash
bash tool/clean.sh (sourcefile)
```

- sourcefile を`cpuex.ml`または`cpuex`という形式で指定した場合は中間ファイルすべてを削除する。
  - この場合、`--with-asm`オプションをつけることで`*.s`も併せて削除できる。
- sourcefile に個別の中間ファイル名(ないしアセンブリファイル名)を指定した場合はそのファイルのみを削除する。
- sourcefile は複数指定可。

### ディレクトリ構成

- `bytemark/`: bytemark
- `docs/`: mincamlオリジナルのドキュメントなど
- `min-rt/`: mincamlオリジナルのレイトレプログラム一式
- `raytracer/`: 開発時にレイトレプログラムのコンパイル後コード(`minrt.s`)を保管していた場所
- `shootout/`: shootout
- `src/`: コンパイルファイル一式
  - `backend/`: 自班アーキテクチャのISAに対応した処理一式
  - `common/`: frontend, middle, backendで共通して用いるモジュール一式
  - `frontend/`: 字句解析～α変換
  - `lib/`: ライブラリ関数
  - `main/`: main関数及び`stub.c`(リンク時に必要)と`float.c`
  - `middle/`: 各種最適化+クロージャ変換
- `test/`: テストファイル
  - `custom/`: 開発者が新しく追加したもの
    - `assignment/`: コンパイラ実験課題用
    - `contest/`: コンテスト関連のファイル(コンパイル後のコードを除きgitignore)
    - `debug/`: その他デバッグに用いたテスト
  - `default`: mincamlオリジナルのテストファイル
- `tool/`: 各種ツール

### 最適化について

<!-- TODO: ここに最適化をまとめた表をかく -->

### ブランチ

- `main`: メインブランチ。
  - `ocaml/base`: MinCaml 改造版のベースブランチ。
    - `ocaml/feature/xxx`: 機能開発用ブランチ。
    - `ocaml/assignment/base`: コンパイラ実験課題用ブランチ。`~/weekxx/public` に各週の提出物を保管。

※Ocaml 以外の言語(Rust など)で開発する可能性を考慮しプレフィックス`ocaml/`をつけている。

### ベース

課題の都合でforkせずにリポジトリを作成し開発を進めたため、ベースとなっているコードを以下に記載している。

- MinCaml
  - https://github.com/esumii/min-caml
- dune 対応版(非公式、東大講義用)
  - https://github.com/KenSakayori/min-caml/tree/ce2025
  - 開発においては基本的にこちらをベースに用いている

## original readme

以下は MinCaml の readme の引用です。

> An educational compiler for a minimal subset of OCaml, written in
> ~2000 lines of OCaml. For details, see:
>
> http://esumii.github.io/min-caml/ (Japanese Web page)
> http://esumii.github.io/min-caml/jpaper.pdf (Japanese academic paper)
> http://esumii.github.io/min-caml/index-e.html (English Web page)
> http://esumii.github.io/min-caml/paper.pdf (English academic paper)
>
> 1. Install OCaml (http://caml.inria.fr/) if you haven't
> 2. Download (and expand) MinCaml, e.g.
>    git clone https://github.com/esumii/min-caml.git
> 3. cd min-caml/
> 4. Execute ./to_x86 for x86
>    (or ./to_sparc for SPARC, ./to_ppc for PowerPC)
> 5. make
> 6. If you like, try the ray tracer
>
>    cd min-rt/ ; make
>
>    though it takes time because of OCaml bytecode (for testing by
>    comparison), not MinCaml
>
> [FAQ 1] Is there an x86_64 version?
>
> [A] There is, but it is left as an exercise for students and _not_
> included in this distribution.
>
> [FAQ 2] Is there a version that emits C code?
>
> [A] See above.
>
> [Updates on October 9, 2013]
>
> - Moved from SourceForge https://sourceforge.net/p/min-caml/code/ to
>   GitHub https://github.com/esumii/min-caml
> - Merged the Mac OS patch by shinh
>   https://twitter.com/shinh/status/322043108021907458
>
> [Update on July 24, 2012]
>
> - 32-bit x86 (with SSE2, that is, Pentium IV or later) is now
>   supported (on Linux and Cygwin); execute ./to_x86 before make.
>
> [Updates on September 17, 2008]
>
> - PowerPC is now supported (in addition to SPARC), thanks to
>   Ms. Masuko and Prof. Asai in Ochanomizu University. You _must_
>   execute either ./to*ppc or ./to_sparc \_before* make.
> - The register allocator now uses a simpler algorithm. It omits the
>   backtracking (ToSpill and NoSpill) in previous versions.
