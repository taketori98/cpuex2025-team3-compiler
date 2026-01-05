#!/bin/bash

# 引数: ソースファイル（.mlなしも可）、オプション（-sはコンパイルスキップ）、コンパイラ引数（-や--で始まるもの）、以降は無視
SRC="$1"
shift

# -sオプション判定（コンパイラ引数とは独立）
SKIP_COMPILE=0
for arg in "$@"; do
  if [[ "$arg" == "-s" ]]; then
    SKIP_COMPILE=1
    # -sは引数リストから除去
    set -- "${@/-s/}"
    break
  fi
done

# .ml拡張子がなければ付与
if [[ "$SRC" != *.ml ]]; then
  SRC_ML="${SRC}.ml"
else
  SRC_ML="$SRC"
fi

# コンパイラ引数（-または--で始まるもののみ抽出）
COMPILER_ARGS=()
while [[ "$1" == -* ]]; do
  COMPILER_ARGS+=("$1")
  shift
done

# dune execでコンパイル（-sがなければ実行）
if [[ $SKIP_COMPILE -eq 0 ]]; then
  dune exec -- mincaml "$SRC_ML" "${COMPILER_ARGS[@]}"
fi

# .ml→.sに変換（常に実行）
ASM_FILE="${SRC_ML%.ml}.s"

# シミュレータのパス（例: /path/to/simulator/iss）
SIM_PATH="../cpuex2025-team3-simulator/iss"
DEFAULT_SLD="raytracer/sld/contest.sld"

# cargo run -p iss tui (sld省略) ASM_FILE
cargo run -p iss --manifest-path "$SIM_PATH/Cargo.toml" -- tui "$DEFAULT_SLD" "$ASM_FILE"