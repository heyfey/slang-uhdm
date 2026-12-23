#!/usr/bin/env bash
# grid.sh OUT PRISTINE PATCHED CASE_DIR... -- the grid of pass 684, both modes.
# For each case directory (dut.sv) build golden once per mode with the pinned
# Surelog (default: -parse; elaborated: -parse -elabuhdm), run PRISTINE and
# PATCHED (with --elabuhdm in the elaborated mode), and print one line per cell:
#   <mode> <grid>_<case> P=[pristine verdict] N=[patched verdict] pn=SAME|DIFF
# A verdict is CMP_FAIL (uhdm-cmp) or the strict comparator's last line.
# Direction: LHS / golden = Surelog; RHS = ours.
set -u
OUT=${1:?usage: grid.sh OUT PRISTINE PATCHED CASE_DIR...}
PRISTINE=${2:?}
PATCHED=${3:?}
shift 3
ROOT=$(cd "$(dirname "$0")/../../.." && pwd)
SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
for mode in d t; do
    slf=""; ourf=""
    [ $mode = t ] && slf=-elabuhdm && ourf=--elabuhdm
    for c in "$@"; do
        src=$(cd "$c" && pwd)/dut.sv
        n=$(basename "$(dirname "$c")")_$(basename "$c")
        w=$OUT/$mode/$n
        mkdir -p "$w"
        if [ ! -f "$w/g.uhdm" ]; then
            (cd "$w" && "$SL" -parse $slf -nobuiltin -nocache "$src" >surelog.log 2>&1
             cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null)
        fi
        [ -f "$w/g.uhdm" ] || { echo "$mode $n SURELOG_FAIL"; continue; }
        "$PRISTINE" "$src" $ourf --nobuiltin -o "$w/p.uhdm" >"$w/p.log" 2>&1
        "$PATCHED" "$src" $ourf --nobuiltin -o "$w/n.uhdm" >"$w/n.log" 2>&1
        v() { if [ ! -f "$1" ]; then echo NO_DB;
              elif "$UB/uhdm-cmp" "$w/g.uhdm" "$1" >/dev/null 2>&1; then
                  "$ST" "$w/g.uhdm" "$1" 2>&1 | tail -n 1; else echo CMP_FAIL; fi; }
        same=DIFF; cmp -s "$w/p.uhdm" "$w/n.uhdm" && same=SAME
        echo "$mode $n P=[$(v "$w/p.uhdm")] N=[$(v "$w/n.uhdm")] pn=$same"
    done
done
