#!/usr/bin/env bash
# ident4.sh <work dir> <case dir>... — round 4 switch identity of pass 583 on
# single cases (--single-unit, slang-uhdm only):
#   PAT with R11U583_OFF=1                 == PRI  (the base binary)
#   PAT with the round-4 switch (SW)       == PREV (the round-3 binary)
#   PAT against PREV: MOVED <case> (only where a round-4 clause fires)
#   PRI=<base> PAT=<pass binary> PREV=<round-3 binary> [SW="R11V583_IMPORTCOPY_OFF=1"] ident4.sh <work> <cases>...
set -u
W=$1; shift
mkdir -p "$W"
n=0; bad=0; moved=0
SW=${SW:-R11V583_IMPORTCOPY_OFF=1}
for c in "$@"; do
  n=$((n + 1))
  c=$(cd "$c" && pwd)
  rm -f "$W"/pri.uhdm "$W"/off.uhdm "$W"/prev.uhdm "$W"/swoff.uhdm "$W"/pat.uhdm
  (cd "$W" && "$PRI" "$c/dut.sv" --nobuiltin -o pri.uhdm --single-unit >/dev/null 2>&1
   env R11U583_OFF=1 "$PAT" "$c/dut.sv" --nobuiltin -o off.uhdm --single-unit >/dev/null 2>&1
   "$PREV" "$c/dut.sv" --nobuiltin -o prev.uhdm --single-unit >/dev/null 2>&1
   env $SW "$PAT" "$c/dut.sv" --nobuiltin -o swoff.uhdm --single-unit >/dev/null 2>&1
   "$PAT" "$c/dut.sv" --nobuiltin -o pat.uhdm --single-unit >/dev/null 2>&1)
  [ -s "$W/pri.uhdm" ] && [ -s "$W/prev.uhdm" ] || { echo "NOOUT $c"; continue; }
  cmp -s "$W/pri.uhdm" "$W/off.uhdm" || { echo "OFFDIFF $c"; bad=$((bad + 1)); }
  cmp -s "$W/prev.uhdm" "$W/swoff.uhdm" || { echo "SWDIFF $c"; bad=$((bad + 1)); }
  cmp -s "$W/prev.uhdm" "$W/pat.uhdm" || { echo "MOVED $c"; moved=$((moved + 1)); }
done
echo "cases=$n differ=$bad moved_vs_prev=$moved"
