#!/bin/bash

set -e

# 削除対象の拡張子リスト(main.mlに準拠)
INTERMEDIATE_EXT=("parsed" "normalized" "closured" "virtualed" "alloced")
ASSEMBLY_EXT="s"

# ヘルプ表示
if [ $# -lt 1 ] || [[ "$1" == --help ]] || [[ "$1" == -h ]] || [[ "$1" == -help ]]; then
    echo "Usage: $0 source-file [source-file ...] [--with-asm]"
    echo
    echo "Arguments:"
    echo "  source-file:"
    echo "    - May be specified either without extension (e.g. foo)"
    echo "      or with the .ml extension (e.g. foo.ml)."
    echo "    - If the provided name already has an intermediate-file"
    echo "      or assembly-file extension, only that file is removed."
    echo "    - Multiple source files can be specified."
    echo
    echo "Options:"
    echo "  --with-asm"
    echo "    - Also remove the corresponding assembly (.s) file(s)."
    echo "    - This option is only effective when source-file is given"
    echo "      without extension or with the .ml extension."
    echo
    exit 0
fi

WITH_ASM=0
for arg in "$@"; do
    if [[ "$arg" == "--with-asm" ]]; then
        WITH_ASM=1
        break
    fi
done

# --with-asm を除いた引数リスト
FILES=()
for arg in "$@"; do
    if [[ "$arg" != "--with-asm" ]]; then
        FILES+=("$arg")
    fi
done

for SRC in "${FILES[@]}"; do
    # 拡張子が中間ファイル名orアセンブリファイル名の場合はそのまま削除
    if [[ " ${INTERMEDIATE_EXT[*]} " == *" ${SRC##*.} "* ]] || [[ "$SRC" == *.$ASSEMBLY_EXT ]]; then
        FILE="$SRC"
        if [ -f "$FILE" ]; then
            echo "Removing $FILE"
            rm -f "$FILE"
        else
            echo "$FILE does not exist."
        fi
        continue
    fi

    # 拡張子が.mlの場合は.mlを除去
    BASE="$SRC"
    if [[ "$BASE" == *.ml ]]; then
        BASE="${BASE%.ml}"
    fi

    # 各拡張子に対応する中間ファイルを削除
    for ext in "${INTERMEDIATE_EXT[@]}"; do
        FILE="${BASE}.${ext}"
        if [ -f "$FILE" ]; then
            echo "Removing $FILE"
            rm -f "$FILE"
        fi
    done

    # --with-asm オプションがあれば .s も削除
    if [ $WITH_ASM -eq 1 ]; then
        ASM_FILE="${BASE}.s"
        if [ -f "$ASM_FILE" ]; then
            echo "Removing $ASM_FILE"
            rm -f "$ASM_FILE"
        fi
    fi

    echo "Cleaned intermediate files for $BASE"
done