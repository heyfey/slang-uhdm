#!/usr/bin/env bash
# run3.sh <out dir> <case dir>... — per case: golden + PRI (scripts/converge.sh,
# --single-unit) and PAT; prints both verdicts and the law's typed-constant
# delta (ctyped.py lists every constant with a ref_typespec: listing path,
# location, value, ref name/full name/parent, actual typespec).
#   PRI=<pristine binary> PAT=<patched binary> run3.sh <out> <cases>...
# Then summ.sh <out>/* lists, value ignored, every reference the law added
# that golden lacks (ADDED-NOT-GOLDEN) and every golden one patched lacks.
set -u
export LC_ALL=C
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
BIN=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
O=$1; shift
for c in "$@"; do
  c=$(realpath "$c"); n=$(basename "$c")
  wd=$O/$n; rm -rf "$wd"; mkdir -p "$wd"
  WORK=$wd SLANG_UHDM=$PRI "$ROOT/scripts/converge.sh" "$c/dut.sv" --single-unit >"$wd/conv.log" 2>&1
  [ -f "$wd/slpp_all/surelog.uhdm" ] || { echo "$n NOGOLDEN"; continue; }
  (cd "$wd" && $PAT "$c/dut.sv" --nobuiltin -o pat.uhdm --single-unit >pat.log 2>&1)
  "$BIN/uhdm-dump" "$wd/pat.uhdm" 2>/dev/null | sed '1d' >"$wd/pat.dump"
  for side in pri pat; do
    f=$wd/slang.uhdm; [ $side = pat ] && f=$wd/pat.uhdm
    "$BIN/uhdm-cmp" "$wd/slpp_all/surelog.uhdm" "$f" >/dev/null 2>&1; rc=$?
    st=$("$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$f" 2>&1 | tail -n 1 | cut -c1-60)
    eval "v_$side=\"cmp=$rc $st\""
  done
  python3 "$HERE/ctyped.py" "$wd/surelog.dump" | sort >"$wd/g.ty"
  python3 "$HERE/ctyped.py" "$wd/slang.dump" | sort >"$wd/pri.ty"
  python3 "$HERE/ctyped.py" "$wd/pat.dump" | sort >"$wd/pat.ty"
  added=$(comm -13 "$wd/pri.ty" "$wd/pat.ty" | wc -l)
  addedok=$(comm -13 "$wd/pri.ty" "$wd/pat.ty" | comm -12 - "$wd/g.ty" | wc -l)
  gmiss=$(comm -23 "$wd/g.ty" "$wd/pat.ty" | wc -l)
  gmisspri=$(comm -23 "$wd/g.ty" "$wd/pri.ty" | wc -l)
  bytes=same; cmp -s "$wd/slang.uhdm" "$wd/pat.uhdm" || bytes=DIFF
  echo "$n | pri: $v_pri | pat: $v_pat | bytes=$bytes added=$added inGolden=$addedok goldenTypedMissing pri=$gmisspri pat=$gmiss"
done
