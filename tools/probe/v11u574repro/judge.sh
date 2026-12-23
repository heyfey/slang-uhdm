#!/usr/bin/env bash
# judge.sh <workdir> <case dir>... — Surelog's golden once per case, then the
# pristine (PRIS) and the patched (PAT) binary; prints one line per case:
#   <axis/case> P=c<uhdm-cmp rc>/<strict verdict> N=c<rc>/<verdict> bytes=same|DIFF | <N strict tail>
# PRIS and PAT name the two binaries; the case dirs must be absolute paths.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
P=${PRIS:?PRIS binary}; N=${PAT:?PAT binary}
SL=$ROOT/third_party/Surelog/build/bin/surelog
CMP=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
SC=$ROOT/build/uhdm-strictcmp
W=$1; shift
for c in "$@"; do
  n=$(echo "$c" | sed 's|.*/cases/||; s|/$||')
  wd=$W/$(echo "$n" | tr / _)
  rm -rf "$wd"; mkdir -p "$wd"; echo "$c/dut.sv" > "$wd/case"
  (cd "$wd" && "$SL" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1)
  G=$wd/slpp_all/surelog.uhdm
  [ -f "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
  out="$n"; nst=""
  for t in P N; do
    b=$P; [ $t = N ] && b=$N
    (cd "$wd" && "$b" "$c/dut.sv" --nobuiltin -o $t.uhdm >$t.log 2>&1); rc=$?
    if [ ! -f "$wd/$t.uhdm" ]; then out="$out $t=rc$rc"; continue; fi
    "$CMP" "$G" "$wd/$t.uhdm" >"$wd/$t.cmp" 2>&1; cr=$?
    st=$("$SC" "$G" "$wd/$t.uhdm" 2>&1 | tail -n 1 | cut -c1-90)
    out="$out $t=c$cr/$(echo $st | awk '{print $1}')"
    [ $t = N ] && nst="$st"
  done
  if cmp -s "$wd/P.uhdm" "$wd/N.uhdm"; then out="$out bytes=same"; else out="$out bytes=DIFF"; fi
  echo "$out | $nst"
done
