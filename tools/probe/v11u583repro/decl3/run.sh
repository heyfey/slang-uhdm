#!/usr/bin/env bash
# run.sh <out dir> <cell dir>... — round 3 (declaration axis) cell runner:
# per cell <c>/dut.sv writes <out>/<name>/{g,p,n}.dump = golden (Surelog, the
# golden cache through scripts/converge.sh --single-unit), the base binary
# (PRI) and the pass's binary (PAT, with the environment it is given), and
# one verdict line; stamps.py <out> judges every stamped constant.
#   PRI=<base binary> PAT=<pass binary> run.sh <out> <cells>...
set -u
export LC_ALL=C
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../../.." && pwd)
export HERE ROOT
export BIN=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
O=$(realpath -m "$1"); shift
mkdir -p "$O"
export O
one() {
  c=$(realpath "$1"); n=$(basename "$c")
  wd=$O/$n; rm -rf "$wd"; mkdir -p "$wd"
  WORK=$wd SLANG_UHDM=$PRI "$ROOT/scripts/converge.sh" "$c/dut.sv" --single-unit >"$wd/conv.log" 2>&1
  [ -f "$wd/slpp_all/surelog.uhdm" ] || { echo "$n NOGOLDEN"; return; }
  (cd "$wd" && $PAT "$c/dut.sv" --nobuiltin -o pat.uhdm --single-unit >pat.log 2>&1)
  "$BIN/uhdm-dump" "$wd/pat.uhdm" 2>/dev/null | sed '1d' >"$wd/n.dump"
  mv "$wd/surelog.dump" "$wd/g.dump"; mv "$wd/slang.dump" "$wd/p.dump"
  v=""
  for side in pri pat; do
    f=$wd/slang.uhdm; [ $side = pat ] && f=$wd/pat.uhdm
    "$BIN/uhdm-cmp" "$wd/slpp_all/surelog.uhdm" "$f" >/dev/null 2>&1; rc=$?
    st=$("$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$f" 2>&1 | tail -n 1 | awk '{print $1}')
    v="$v $side=cmp$rc/$st"
  done
  bytes=same; cmp -s "$wd/slang.uhdm" "$wd/pat.uhdm" || bytes=DIFF
  echo "$n |$v bytes=$bytes"
  rm -rf "$wd/slpp_all" "$wd"/*.uhdm
}
export -f one
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one "$@"' _ {}
