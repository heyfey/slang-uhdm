#!/usr/bin/env bash
# grid.sh <work-root> <case-dir>...  — runs every case through
# scripts/converge.sh with $SLANG_UHDM (default build/slang-uhdm) and prints
# one line per case: the verdict, then golden's and ours' range-bound
# objects (kind@line:col[op type / value]) in dump order (rb.py).
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
W=$1; shift
for c in "$@"; do
  n=$(basename "$c")
  r=$(WORK="$W/$n" "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1 |
      grep -oE 'DUMP_[A-Z]+|PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL' | tr '\n' ' ')
  echo "== $n $r"
  [ -f "$W/$n/surelog.dump" ] && python3 "$HERE/rb.py" "$W/$n/surelog.dump" "$W/$n/slang.dump"
done
