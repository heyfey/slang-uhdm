#!/usr/bin/env bash
# grid2.sh golden|judge <work dir> <case dir>...
#   golden: run the pinned Surelog once per case (<work>/<case>/slpp_all/surelog.uhdm)
#   judge : run each binary of BINS (space-separated name=path list) on the case and
#           judge it against the golden: uhdm-cmp rc and the strict verdict.
# One line per case: <case> <name>:<cmp rc>/<strict last line> ...
# JOBS (default 2) the parallelism.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
CMP=${UHDM_CMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}
MODE=$1; W=$2; shift 2
one() {
    c=$1
    n=$(basename "$(dirname "$c")")/$(basename "$c")
    wd=$W/$(echo "$n" | tr / _)
    mkdir -p "$wd"
    if [ "$MODE" = golden ]; then
        (cd "$wd" && "$SL" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1)
        [ -f "$wd/slpp_all/surelog.uhdm" ] && echo "$n golden" || echo "$n NOGOLDEN"
        return
    fi
    out="$n"
    for nb in $BINS; do
        nm=${nb%%=*}; b=${nb#*=}
        "$b" "$c/dut.sv" --nobuiltin -o "$wd/$nm.uhdm" >"$wd/$nm.log" 2>&1; rc=$?
        if [ ! -f "$wd/$nm.uhdm" ]; then out="$out $nm:rc$rc"; continue; fi
        "$CMP" "$wd/slpp_all/surelog.uhdm" "$wd/$nm.uhdm" >"$wd/$nm.cmp" 2>&1; crc=$?
        "$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$wd/$nm.uhdm" >"$wd/$nm.strict" 2>&1
        out="$out $nm:$crc/$(tail -n 1 "$wd/$nm.strict" | awk '{print $1}')"
    done
    echo "$out"
}
export -f one; export W ROOT SL CMP MODE BINS
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' | sort
