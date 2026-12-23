#!/bin/bash
# grid2.sh <cases-root> <workdir> <binA> [binB]
# For every <cases-root>/**/dut.sv: Surelog once (golden; the case's sources
# are dut.sv, or the files listed in a `files` file beside it, in that order),
# then each binary on the same sources; uhdm-cmp and uhdm-strictcmp (golden
# first) per binary.  One line per case: <case> <verdict A> [<verdict B>],
# verdict EQUAL | STRICT_NE | NOT_EQUAL | FAIL.
# Environment: SURELOG_ROOT (default third_party/Surelog of this checkout);
# EXTRA: more slang-uhdm arguments (the probe gate passes --single-unit).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SURELOG_ROOT=${SURELOG_ROOT:-$ROOT/third_party/Surelog}
SURELOG=$SURELOG_ROOT/build/bin/surelog
CMP=$SURELOG_ROOT/build/third_party/UHDM/bin/uhdm-cmp
DUMP=$SURELOG_ROOT/build/third_party/UHDM/bin/uhdm-dump
STRICT=$ROOT/build/uhdm-strictcmp
CASES=$(realpath "$1"); WR=$2; shift 2
mkdir -p "$WR"
for d in $(find "$CASES" -name dut.sv -printf '%h\n' | sort); do
    rel=${d#$CASES/}; w=$WR/$(echo "$rel" | tr / _)
    rm -rf "$w"; mkdir -p "$w"
    if [ -f "$d/files" ]; then srcs=$(sed "s|^|$d/|" "$d/files" | tr '\n' ' ')
    else srcs="$d/dut.sv"; fi
    (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache $srcs >surelog.log 2>&1)
    G=$w/slpp_all/surelog.uhdm
    line="$rel"
    if [ ! -f "$G" ]; then echo "$rel SURELOG_FAIL"; continue; fi
    "$DUMP" "$G" 2>/dev/null | sed 1d >"$w/g.dump"
    i=0
    for b in "$@"; do
        i=$((i+1)); o=$w/o$i.uhdm
        "$b" $srcs --nobuiltin ${EXTRA:-} -o "$o" >"$w/o$i.log" 2>&1; rc=$?
        if [ ! -f "$o" ]; then line="$line FAIL(rc=$rc)"; continue; fi
        "$DUMP" "$o" 2>/dev/null | sed 1d >"$w/o$i.dump"
        diff -u "$w/g.dump" "$w/o$i.dump" >"$w/d$i.diff"
        if "$CMP" "$G" "$o" >"$w/cmp$i.log" 2>&1; then
            if "$STRICT" "$G" "$o" 2>/dev/null | tail -n 1 | grep -q STRICT_EQUAL; then v=EQUAL; else v=STRICT_NE; fi
        else v=NOT_EQUAL; fi
        line="$line $v"
    done
    echo "$line"
done
