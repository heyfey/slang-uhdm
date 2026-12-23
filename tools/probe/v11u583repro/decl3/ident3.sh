#!/usr/bin/env bash
# ident3.sh <work dir> <case dir>... — round 3 switch identity of pass 583 on
# single cases (--single-unit, slang-uhdm only), and the cells the round-3
# clauses move:
#   PAT with R11U583_OFF=1                         == PRI  (the base binary)
#   PAT with R11V583_LOCALALIAS_OFF FWDALIAS_OFF SCOPEDREADER_OFF == V2   (the round-2 binary)
#   PAT against V2: MOVED <case> (only where a round-3 clause fires)
#   PRI=<base> PAT=<pass binary> V2=<round-2 binary> ident3.sh <work> <cases>...
set -u
W=$1; shift
mkdir -p "$W"
n=0; bad=0; moved=0
R3SW="R11V583_LOCALALIAS_OFF=1 R11V583_FWDALIAS_OFF=1 R11V583_SCOPEDREADER_OFF=1"
for c in "$@"; do
  n=$((n + 1))
  c=$(cd "$c" && pwd)
  rm -f "$W"/pri.uhdm "$W"/off.uhdm "$W"/v2.uhdm "$W"/r3off.uhdm "$W"/pat.uhdm
  (cd "$W" && "$PRI" "$c/dut.sv" --nobuiltin -o pri.uhdm --single-unit >/dev/null 2>&1
   env R11U583_OFF=1 "$PAT" "$c/dut.sv" --nobuiltin -o off.uhdm --single-unit >/dev/null 2>&1
   "$V2" "$c/dut.sv" --nobuiltin -o v2.uhdm --single-unit >/dev/null 2>&1
   env $R3SW "$PAT" "$c/dut.sv" --nobuiltin -o r3off.uhdm --single-unit >/dev/null 2>&1
   "$PAT" "$c/dut.sv" --nobuiltin -o pat.uhdm --single-unit >/dev/null 2>&1)
  [ -s "$W/pri.uhdm" ] && [ -s "$W/v2.uhdm" ] || { echo "NOOUT $c"; continue; }
  cmp -s "$W/pri.uhdm" "$W/off.uhdm" || { echo "OFFDIFF $c"; bad=$((bad + 1)); }
  cmp -s "$W/v2.uhdm" "$W/r3off.uhdm" || { echo "R3DIFF $c"; bad=$((bad + 1)); }
  cmp -s "$W/v2.uhdm" "$W/pat.uhdm" || { echo "MOVED $c"; moved=$((moved + 1)); }
done
echo "cases=$n differ=$bad moved_vs_v2=$moved"
