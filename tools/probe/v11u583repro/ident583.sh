#!/usr/bin/env bash
# ident583.sh <work dir> <case dir>... — switch-off identity of pass 583 on
# single cases (--single-unit, slang-uhdm only):
#   PAT with R11U583_OFF=1             == PRI   (the base binary)
#   PAT with the round-2 switches set  == R2    (the binary before round 2)
#   PRI=<base> PAT=<pass binary> R2=<round-1 binary> ident583.sh <work> <cases>...
# Prints one line per case that differs and a count.
set -u
W=$1; shift
mkdir -p "$W"
n=0; bad=0
R2SW="R11V583_VALUEFORM_OFF=1 R11V583_ALIASMEMBER_OFF=1 R11V583_ELABFORM_OFF=1 R11V583_INSTFLAT_OFF=1 R11V583_INSTWALK_OFF=1"
for c in "$@"; do
  n=$((n + 1))
  c=$(cd "$c" && pwd)
  rm -f "$W"/pri.uhdm "$W"/off.uhdm "$W"/r2.uhdm "$W"/r2off.uhdm
  (cd "$W" && "$PRI" "$c/dut.sv" --nobuiltin -o pri.uhdm --single-unit >/dev/null 2>&1
   env R11U583_OFF=1 "$PAT" "$c/dut.sv" --nobuiltin -o off.uhdm --single-unit >/dev/null 2>&1
   "$R2" "$c/dut.sv" --nobuiltin -o r2.uhdm --single-unit >/dev/null 2>&1
   env $R2SW "$PAT" "$c/dut.sv" --nobuiltin -o r2off.uhdm --single-unit >/dev/null 2>&1)
  [ -s "$W/pri.uhdm" ] && [ -s "$W/r2.uhdm" ] || { echo "NOOUT $c"; bad=$((bad + 1)); continue; }
  cmp -s "$W/pri.uhdm" "$W/off.uhdm" || { echo "OFFDIFF $c"; bad=$((bad + 1)); }
  cmp -s "$W/r2.uhdm" "$W/r2off.uhdm" || { echo "R2DIFF $c"; bad=$((bad + 1)); }
done
echo "cases=$n differ=$bad"
