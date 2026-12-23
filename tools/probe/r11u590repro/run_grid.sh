#!/usr/bin/env bash
# run_grid.sh <workdir> <case dir>... — runs every case (dut.sv) through
# scripts/converge.sh with $SLANG_UHDM and the strict comparator and prints
# one line per case: verdict, then golden's def-view generate-block
# declaration statements (assignment Lhs kind and its typespec), then ours.
# Direction: golden = Surelog first.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
W=$1; shift
mkdir -p "$W"
for c in "$@"; do
  n=$(echo "${c%/}" | sed 's#.*/cases/##; s#/#_#g')
  d=$W/$n
  rm -rf "$d"
  WORK=$d "$ROOT/scripts/converge.sh" "$c/dut.sv" >"$d.out" 2>&1
  v=ERR
  if grep -q PASS_CMP "$d.out"; then
    if "$ROOT/build/uhdm-strictcmp" "$d/slpp_all/surelog.uhdm" "$d/slang.uhdm" 2>&1 | grep -q '^STRICT_EQUAL'; then v=EQUAL; else v=STRICT_NOTEQUAL; fi
  elif grep -q CMP_FAIL "$d.out"; then v=CMP_FAIL
  else v=$(head -1 "$d.out" | cut -c1-30); fi
  sum() { python3 "$ROOT/tools/probe/r11u590repro/defstmts.py" "$1"; }
  printf '%-16s %-40s G[%s] O[%s]\n' "$v" "$n" "$(sum "$d/surelog.dump" 2>/dev/null)" "$(sum "$d/slang.dump" 2>/dev/null)"
done
