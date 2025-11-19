#!/bin/bash

set -e

# 削除対象の拡張子リスト(main.mlに準拠)
INTERMEDIATE_EXT=("parsed" "normalized" "closured" "virtualed" "alloced")

# コンパイル元ファイルを引数で指定
if [ $# -lt 1 ]; then
    echo "Usage: $0 <source-file-without-extension> [--with-asm]"
    exit 1
fi

SRC="$1"

# 各拡張子に対応する中間ファイルを削除
for ext in "${INTERMEDIATE_EXT[@]}"; do
    FILE="${SRC}.${ext}"
    if [ -f "$FILE" ]; then
        echo "Removing $FILE"
        rm -f "$FILE"
    fi
done

# --with-asm オプションがあれば .s も削除
WITH_ASM=0
if [[ "$2" == "--with-asm" ]]; then
    WITH_ASM=1
fi

if [ $WITH_ASM -eq 1 ]; then
    ASM_FILE="${SRC}.s"
    if [ -f "$ASM_FILE" ]; then
        echo "Removing $ASM_FILE"
        rm -f "$ASM_FILE"
    fi
fi

echo "Cleaned intermediate files for $SRC"