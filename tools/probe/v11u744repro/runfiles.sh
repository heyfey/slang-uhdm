#!/bin/bash
# runfiles.sh <out dir> <case dir>... : the multi-file cells of v11u744
# (cases/HF).  Each case lists its files in command-line order in FILES (an
# `incdir` line names an include directory relative to the case).  Golden is
# Surelog's -parse (and -elabuhdm) on the files in that order, under an 8 GB
# address-space cap and a 180 s limit; ours is the base binary ($PRISTINE) and
# the patched binary ($PATCHED) on the same files with --single-unit (as the
# harness runs a multi-file row).  Prints one line per cell and mode: the exit
# status of both binaries, the verdicts (CMP_FAIL or the strict comparator's
# last line), whether the two databases are byte-identical, and the hoisted
# nets (`logic_net` of the module) golden / base / patched hold.
# Environment: ROOT (the checkout, default: three levels above this script's
# directory), PRISTINE, PATCHED (default $ROOT/build/slang-uhdm).
# Direction: golden = Surelog (LHS), ours (RHS).
set -u
here=$(cd "$(dirname "$0")" && pwd)
ROOT=${ROOT:-$(cd "$here/../../.." && pwd)}
SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=$ROOT/build/uhdm-strictcmp
PATCHED=${PATCHED:-$ROOT/build/slang-uhdm}
PRISTINE=${PRISTINE:-$PATCHED}
out=${1:?usage: runfiles.sh <out dir> <case dir>...}; shift
mkdir -p "$out"; out=$(cd "$out" && pwd)
v() { if "$UB/uhdm-cmp" "$1" "$2" >/dev/null 2>&1; then
          "$ST" "$1" "$2" 2>&1 | tail -n 1; else echo CMP_FAIL; fi; }
nets() { "$UB/uhdm-dump" "$1" 2>/dev/null | grep -c '^  \\_logic_net: (work@'; }
for c in "$@"; do
    c=$(cd "$c" && pwd)
    files=""; sinc=""; oinc=""
    while read -r a b; do
        case "$a" in
            incdir) sinc="$sinc -I$c/$b"; oinc="$oinc -I $c/$b" ;;
            "") ;;
            *) files="$files $c/$a" ;;
        esac
    done < "$c/FILES"
    for m in d e; do
        w=$out/$(basename "$c").$m; mkdir -p "$w"
        sf=""; of=""; [ $m = e ] && { sf=-elabuhdm; of=--elabuhdm; }
        if [ ! -f "$w/g.uhdm" ]; then
            (cd "$w" && ulimit -v 8000000 && timeout 180 "$SL" -parse $sf -nobuiltin -nocache $sinc $files >surelog.log 2>&1
             cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null)
        fi
        [ -f "$w/g.uhdm" ] || { echo "$(basename "$c").$m SURELOG_FAIL"; continue; }
        "$PRISTINE" $files $oinc --single-unit $of --nobuiltin -o "$w/p.uhdm" >"$w/p.log" 2>&1; prc=$?
        "$PATCHED" $files $oinc --single-unit $of --nobuiltin -o "$w/n.uhdm" >"$w/n.log" 2>&1; nrc=$?
        "$UB/uhdm-dump" "$w/n.uhdm" >/dev/null 2>&1; drc=$?
        same=DIFF; cmp -s "$w/p.uhdm" "$w/n.uhdm" && same=SAME
        echo "$(basename "$c").$m rc=$prc/$nrc dump=$drc P=[$(v "$w/g.uhdm" "$w/p.uhdm")] N=[$(v "$w/g.uhdm" "$w/n.uhdm")] pn=$same nets=$(nets "$w/g.uhdm")/$(nets "$w/p.uhdm")/$(nets "$w/n.uhdm")"
    done
done
