#!/usr/bin/env bash
# run_grid.sh <binary> <workdir> <case dir>...  -- one line per case:
#   <case> <uhdm-cmp verdict> <strict verdict>   (LHS = golden Surelog, RHS = ours)
# Run under the heavy lock.  Needs UHDM_CMP, UHDM_DUMP, STRICT_CMP.
set -u
BIN=$1; WD=$2; shift 2
ROOT=/home/heyfey/git-repos/slang-uhdm
[ -x "$UHDM_CMP" ] && [ -x "$UHDM_DUMP" ] && [ -x "$STRICT_CMP" ] || { echo "tools missing"; exit 2; }
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c")
  w=$WD/${n//\//_}; rm -rf "$w"; mkdir -p "$w"
  out=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1)
  v=$(echo "$out" | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL[^ ]*' | head -1)
  st=-
  if [ "$v" = PASS_CMP ]; then
    if "$STRICT_CMP" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1; then st=equal; else st=$(grep -m1 -oE 'field[: ]+[A-Za-z/_]+' "$w/strict.log" || echo diff); fi
  fi
  echo "$n ${v:-?} $st"
done
