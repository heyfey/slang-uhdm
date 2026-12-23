#!/usr/bin/env bash
# Env: SURELOG UHDM_CMP UHDM_DUMP STRICT_CMP, PRIS (pristine binary), PAT (patched binary); run under the heavy lock.
# grid2.sh <workdir> <case dir>...: Surelog once, then pristine ($PRIS) and patched ($PAT) binaries.
set -u
OUT=$1; shift
[ -x "$UHDM_CMP" ] && [ -x "$UHDM_DUMP" ] && [ -x "$STRICT_CMP" ] || { echo NO_TOOLS; exit 9; }
v() { # golden db -> verdict string
  local G=$1 D=$2
  [ -f "$D" ] || { echo NO_DB; return; }
  if "$UHDM_CMP" "$G" "$D" > "$D.cmp" 2>&1; then c=CMP_EQUAL; else c=CMP_FAIL; fi
  "$STRICT_CMP" "$G" "$D" > "$D.strict" 2>&1
  s=$(tail -n 1 "$D.strict" | cut -c1-80)
  echo "$c[$s]"
}
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c")
  w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  ( cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1 )
  G=$w/slpp_all/surelog.uhdm
  [ -f "$G" ] || { echo "$n NO_GOLDEN"; continue; }
  "$PRIS" "$c/dut.sv" --nobuiltin -o "$w/p.uhdm" > "$w/p.log" 2>&1; pr=$?
  "$PAT" "$c/dut.sv" --nobuiltin -o "$w/n.uhdm" > "$w/n.log" 2>&1; nr=$?
  vp=$(v "$G" "$w/p.uhdm"); vn=$(v "$G" "$w/n.uhdm")
  same=$(cmp -s "$w/p.uhdm" "$w/n.uhdm" && echo SAME || echo MOVED)
  "$UHDM_DUMP" "$G" 2>/dev/null | sed 1d > "$w/g.dump"
  "$UHDM_DUMP" "$w/n.uhdm" 2>/dev/null | sed 1d > "$w/n.dump"
  "$UHDM_DUMP" "$w/p.uhdm" 2>/dev/null | sed 1d > "$w/p.dump"
  dp=$(diff "$w/g.dump" "$w/p.dump" | grep -c '^[<>]'); dn=$(diff "$w/g.dump" "$w/n.dump" | grep -c '^[<>]')
  echo "$n | rc $pr/$nr | P $vp d=$dp | N $vn d=$dn | $same"
done
