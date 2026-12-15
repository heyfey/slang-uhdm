#!/bin/bash
# runfiles.sh <out dir> <case dir>... : the multi-file cells of v11u741 (cases/F).
# Each case lists its files in command-line order in FILES.  Golden is
# Surelog's -parse (and -elabuhdm) on the files in that order; ours is the
# binary on the same files with --single-unit (as the harness runs a
# multi-file row).  Prints one line per cell and mode: exit status of ours
# and uhdm-dump, and the verdict (CMP_FAIL or the strict comparator's last
# line).  Environment: ROOT (the checkout, default: two levels above this
# script's directory), SLANG_UHDM (default $ROOT/build/slang-uhdm).
# Direction: golden = Surelog (LHS), ours (RHS).
set -u
here=$(cd "$(dirname "$0")" && pwd)
ROOT=${ROOT:-$(cd "$here/../../.." && pwd)}
SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=$ROOT/build/uhdm-strictcmp
BIN=${SLANG_UHDM:-$ROOT/build/slang-uhdm}
out=${1:?usage: runfiles.sh <out dir> <case dir>...}; shift
mkdir -p "$out"; out=$(cd "$out" && pwd)
for c in "$@"; do
    c=$(cd "$c" && pwd)
    files=""; for f in $(cat "$c/FILES"); do files="$files $c/$f"; done
    for m in d e; do
        w=$out/$(basename "$c").$m; mkdir -p "$w"
        sf=""; of=""; [ $m = e ] && { sf=-elabuhdm; of=--elabuhdm; }
        (cd "$w" && timeout 180 "$SL" -parse $sf -nobuiltin -nocache $files >surelog.log 2>&1
         cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null)
        [ -f "$w/g.uhdm" ] || { echo "$(basename "$c").$m SURELOG_FAIL"; continue; }
        "$BIN" $files --single-unit $of --nobuiltin -o "$w/n.uhdm" >"$w/n.log" 2>&1; rc=$?
        "$UB/uhdm-dump" "$w/n.uhdm" >/dev/null 2>&1; drc=$?
        if "$UB/uhdm-cmp" "$w/g.uhdm" "$w/n.uhdm" >/dev/null 2>&1; then
            v=$("$ST" "$w/g.uhdm" "$w/n.uhdm" 2>&1 | tail -n 1)
        else v=CMP_FAIL; fi
        echo "$(basename "$c").$m rc=$rc dump=$drc [$v]"
    done
done
