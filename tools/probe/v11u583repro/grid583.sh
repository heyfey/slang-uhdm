#!/usr/bin/env bash
# grid583.sh <out dir> <case dir>... — per case: golden + the base binary
# (scripts/converge.sh, --single-unit) and the pass's binary; keeps the three
# dumps, the element listing of DER and BASE (elem583.py) and one line of
# judge583.py: both verdicts, the references the pass ADDS under constants,
# how many of those golden lacks, golden's still missing.  Two cases at a time.
#   PRI=<base binary> PAT=<pass binary> grid583.sh <out> <cases>...
set -u
export LC_ALL=C
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
export HERE ROOT
export BIN=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
O=$(realpath -m "$1"); shift
mkdir -p "$O"
export O
one() {
  c=$(realpath "$1"); n=$(basename "$(dirname "$c")")_$(basename "$c")
  wd=$O/$n; rm -rf "$wd"; mkdir -p "$wd"
  cp "$c/dut.sv" "$wd/src.sv"
  WORK=$wd SLANG_UHDM=$PRI "$ROOT/scripts/converge.sh" "$c/dut.sv" --single-unit >"$wd/conv.log" 2>&1
  [ -f "$wd/slpp_all/surelog.uhdm" ] || { echo "$n NOGOLDEN"; return; }
  (cd "$wd" && $PAT "$c/dut.sv" --nobuiltin -o pat.uhdm --single-unit >pat.log 2>&1)
  "$BIN/uhdm-dump" "$wd/pat.uhdm" 2>/dev/null | sed '1d' >"$wd/pat.dump"
  v=""
  for side in pri pat; do
    f=$wd/slang.uhdm; [ $side = pat ] && f=$wd/pat.uhdm
    "$BIN/uhdm-cmp" "$wd/slpp_all/surelog.uhdm" "$f" >/dev/null 2>&1; rc=$?
    st=$("$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$f" 2>&1 | tail -n 1 | awk '{print $1}')
    v="$v $side=cmp$rc/$st"
  done
  bytes=same; cmp -s "$wd/slang.uhdm" "$wd/pat.uhdm" || bytes=DIFF
  for k in surelog:g slang:p pat:l; do
    python3 "$HERE/elem583.py" "$wd/${k%%:*}.dump" >"$wd/${k##*:}.el"
  done
  echo "$n |$v bytes=$bytes | $(python3 "$HERE/judge583.py" "$wd")"
  rm -rf "$wd/slpp_all/"*.uhdm.* "$wd"/*.uhdm "$wd/slpp_all"
}
export -f one
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one "$@"' _ {}
