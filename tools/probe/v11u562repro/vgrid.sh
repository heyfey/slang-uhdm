#!/usr/bin/env bash
# vgrid.sh <out-dir> <case-dir>... — Surelog's golden once per case, then the
# pristine binary ($PRISTINE) and the pass binary ($SLANG_UHDM), each judged
# by uhdm-cmp and uhdm-strictcmp (EQ, SNE = strict only, NE, REJ = no
# database), and the pass binary with R11U562_OFF=1 compared byte for byte
# with the pristine output (off=ID).  A pristine EQ, pass not-EQ cell prints
# BREAK.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=$(realpath -m "$1"); shift
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
CMP=${UHDM_CMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}
STR=${STRICTCMP:-$ROOT/build/uhdm-strictcmp}
PB=${PRISTINE:?set PRISTINE to the pristine binary}
NB=${SLANG_UHDM:?set SLANG_UHDM to the pass binary}
verdict() {
  [ -f "$2" ] || { echo REJ; return; }
  if "$CMP" "$1" "$2" >/dev/null 2>&1; then
    s=$("$STR" "$1" "$2" 2>/dev/null | tail -n 1 | awk '{print $1}')
    [ "$s" = STRICT_EQUAL ] && echo EQ || echo SNE
  else echo NE; fi
}
CASES=()
for c in "$@"; do CASES+=("$(realpath "$c")"); done
for c in "${CASES[@]}"; do
  n=$(basename "$c"); w=$OUT/$n
  rm -rf "$w"; mkdir -p "$w"; cd "$w" || exit 9
  "$SL" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1
  G=$w/slpp_all/surelog.uhdm
  if [ ! -f "$G" ]; then printf '%-30s SURELOG_FAIL\n' "$n"; continue; fi
  "$PB" "$c/dut.sv" --nobuiltin -o p.uhdm >p.log 2>&1; prc=$?
  "$NB" "$c/dut.sv" --nobuiltin -o n.uhdm >n.log 2>&1; nrc=$?
  R11U562_OFF=1 "$NB" "$c/dut.sv" --nobuiltin -o off.uhdm >off.log 2>&1
  id=-; if [ -f p.uhdm ]; then cmp -s p.uhdm off.uhdm && id=ID || id=NOTID; fi
  pv=$(verdict "$G" p.uhdm); nv=$(verdict "$G" n.uhdm)
  cls=""; [ "$pv" = EQ ] && [ "$nv" != EQ ] && cls=BREAK
  printf '%-30s P=%-4s(rc%s) N=%-4s(rc%s) off=%s %s\n' "$n" "$pv" "$prc" "$nv" "$nrc" "$id" "$cls"
done
