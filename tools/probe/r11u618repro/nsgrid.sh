#!/bin/bash
# nsgrid.sh <cells dir> <base binary> <new binary>: every <cell>/dut.sv in the
# no-substitution mode (Surelog -elabuhdm --disable-feature=parametersubstitution,
# slang-uhdm --elabuhdm --disable-feature=parametersubstitution), base P and new N
# against golden: uhdm-cmp verdict and uhdm-strictcmp's last line.  Work files go
# under each cell (P/, N/, G/): run it on a copy of cases/NS.  The probe stage runs default mode only, so the
# cells of § noSubstOpTsAnyOp618 are judged here (cases/NS).
W=$(cd "$(dirname "$0")/../../.." && pwd)
SL=$W/third_party/Surelog/build/bin/surelog
D=$W/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
C=$W/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
d=$(realpath "$1"); P=$(realpath "$2"); N=$(realpath "$3")
for c in "$d"/*/; do c=${c%/}; mkdir -p "$c/G" "$c/P" "$c/N"
  (cd "$c/G" && "$SL" -parse -nobuiltin -nocache -elabuhdm --disable-feature=parametersubstitution "$c/dut.sv" > sl.log 2>&1)
  out=$(basename "$c")
  for b in P N; do bin=$P; [ $b = N ] && bin=$N
    "$bin" "$c/dut.sv" --nobuiltin --elabuhdm --disable-feature=parametersubstitution -o "$c/$b/slang.uhdm" > "$c/$b/log" 2>&1
    "$D" "$c/G/slpp_all/surelog.uhdm" 2>/dev/null | sed 1d > "$c/$b/surelog.dump"
    "$D" "$c/$b/slang.uhdm" 2>/dev/null | sed 1d > "$c/$b/slang.dump"
    "$C" "$c/G/slpp_all/surelog.uhdm" "$c/$b/slang.uhdm" > "$c/$b/cmp.log" 2>&1 && v=PASS_CMP || v=CMP_FAIL
    s=$("$W/build/uhdm-strictcmp" "$c/G/slpp_all/surelog.uhdm" "$c/$b/slang.uhdm" 2>&1 | tail -1 | cut -c1-24)
    out="$out | $b: $v $s"; done
  echo "$out"
done
