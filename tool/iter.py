import itertools
import subprocess
import sys

# 最適化オプション(main.mlに準拠)
ITER_TARGET = ["beta", "assoc", "inline", "constfold", "elim", "cse", "argflat"]
PREFIX = "--no-"

if len(sys.argv) < 3:
    print(f"Usage: {sys.argv[0]} disable-num source-file")
    sys.exit(0)

num = int(sys.argv[1])
source = sys.argv[2]

YELLOW = "\033[33m"
RESET = "\033[0m"

# disable-num個の最適化を無効化した場合の動作確認
for comb in itertools.combinations(ITER_TARGET, num):
    options = [PREFIX + x for x in comb]
    print(f"{YELLOW}Options:{RESET} {' '.join(options)}")

    result = subprocess.run(
        ["dune", "exec", "--", "mincaml", *options, source],
        check=False,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
        text=True,
    )

    # file:から始まる行が存在すればそれ以降はエラーメッセージなのでそれを表示
    if result.stderr:
        lines = result.stderr.splitlines()
        for i, line in enumerate(lines):
            if line.startswith("file:"):
                print("\n".join(lines[i:]))
                break

    print(f"{YELLOW}Exit code:{RESET} {result.returncode}\n")
