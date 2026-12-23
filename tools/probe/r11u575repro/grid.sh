#!/usr/bin/env bash
# grid.sh <work dir> <case dir>... — judge each case dut.sv against Surelog's
# golden (scripts/converge.sh, then tools/uhdm-strictcmp); prints one line per
# case: <case> cmp=<uhdm-cmp rc> <strict verdict line>.  SLANG_UHDM names the
# binary under test; JOBS (default 2) cases run at once.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
W=$1; shift
one() {
    c=$1
    n=$(basename "$(dirname "$c")")/$(basename "$c")
    wd=$W/$(echo "$n" | tr / _)
    rm -rf "$wd"; mkdir -p "$wd"
    WORK=$wd "$ROOT/scripts/converge.sh" "$c/dut.sv" >"$wd/converge.log" 2>&1
    if [ ! -f "$wd/slang.uhdm" ] || [ ! -f "$wd/slpp_all/surelog.uhdm" ]; then
        echo "$n NORUN"; return
    fi
    "${UHDM_CMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}" \
        "$wd/slpp_all/surelog.uhdm" "$wd/slang.uhdm" >/dev/null 2>&1; rc=$?
    st=$("$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$wd/slang.uhdm" 2>&1 | tail -n 1)
    echo "$n cmp=$rc $st"
}
export -f one; export W ROOT
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' | sort
