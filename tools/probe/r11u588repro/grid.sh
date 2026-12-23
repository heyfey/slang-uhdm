#!/usr/bin/env bash
# grid.sh <out dir> <bin>... — run every case under cases/ (or the case dirs
# given in $CASES) through Surelog (the probe stage's arguments) and each
# slang-uhdm binary; print per case and binary the uhdm-cmp verdict, the strict
# verdict, and (lvread.py) every foreach loop-variable read: golden vs ours.
# Environment: SURELOG, UHDM_BIN (uhdm-cmp, uhdm-dump), STRICT (uhdm-strictcmp).
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
SURELOG=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UHDM_BIN=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
OUT=$1; shift
mkdir -p "$OUT"
CASES=${CASES:-$(cd "$HERE/cases" && find . -name dut.sv | sed 's#^\./##; s#/dut.sv$##' | sort)}
for c in $CASES; do
  d=$HERE/cases/$c; [ -d "$d" ] || d=$c
  w=$OUT/$(echo "$c" | tr / _); mkdir -p "$w"
  (cd "$d" && "$SURELOG" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 -o "$w/g" >/dev/null 2>&1)
  G=$(find "$w/g" -name '*.uhdm' | head -n 1)
  [ -n "$G" ] || { echo "$c SURELOG_FAIL"; continue; }
  "$UHDM_BIN/uhdm-dump" "$G" 2>/dev/null | sed 1d | sed 's#file:[^,]*,#file:F,#' > "$w/g.dump"
  python3 "$HERE/lvread.py" "$w/g.dump" | cut -d' ' -f2- > "$w/g.lv"
  n=0
  for b in "$@"; do
    n=$((n+1))
    (cd "$d" && "$b" dut.sv --single-unit --nobuiltin -o "$w/o$n.uhdm" >/dev/null 2>&1)
    if [ ! -s "$w/o$n.uhdm" ]; then echo "$c bin$n SLANG_FAIL"; continue; fi
    if "$UHDM_BIN/uhdm-cmp" "$G" "$w/o$n.uhdm" >"$w/cmp$n.log" 2>&1; then
      v=CMP_EQ; s=$("$STRICT" "$G" "$w/o$n.uhdm" 2>&1 | tail -n 1 | awk '{print $1}')
    else v=CMP_NE; s=-; fi
    "$UHDM_BIN/uhdm-dump" "$w/o$n.uhdm" 2>/dev/null | sed 1d | sed 's#file:[^,]*,#file:F,#' > "$w/o$n.dump"
    python3 "$HERE/lvread.py" "$w/o$n.dump" | cut -d' ' -f2- > "$w/o$n.lv"
    lvd=$(diff "$w/g.lv" "$w/o$n.lv" >/dev/null && echo LV_SAME || echo LV_DIFF)
    echo "$c bin$n $v $s $lvd"
  done
  sed 's/^/    golden: /' "$w/g.lv"
done
