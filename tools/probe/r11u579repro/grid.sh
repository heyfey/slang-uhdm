#!/usr/bin/env bash
# grid.sh <work dir> <case dir>... — judge each case's dut.sv against Surelog's
# golden (scripts/converge.sh, then build/uhdm-strictcmp); one line per case:
# <case> cmp=<uhdm-cmp rc> <strict verdict>.  SLANG_UHDM names the binary under
# test; JOBS (default 2) the parallelism.  The work dir keeps cmp.log,
# dump.diff (file paths normalised) and strict.log per case.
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
    sed -i 's,file:[^ ,]*/,file:,g' "$wd/surelog.dump" "$wd/slang.dump"
    diff -u "$wd/surelog.dump" "$wd/slang.dump" >"$wd/dump.diff"
    "${UHDM_CMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}" \
        "$wd/slpp_all/surelog.uhdm" "$wd/slang.uhdm" >"$wd/cmp.log" 2>&1; rc=$?
    "$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$wd/slang.uhdm" >"$wd/strict.log" 2>&1
    echo "$n cmp=$rc $(tail -n 1 "$wd/strict.log") diff=$(grep -c '^[-+][^-+]' "$wd/dump.diff")"
}
export -f one; export W ROOT
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' | sort
