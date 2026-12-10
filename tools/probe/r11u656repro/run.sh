#!/usr/bin/env bash
# run.sh <out dir> <binary> [case dir...] -- the golden grid of pass 656.
# Every case is run in the four modes the grid reads: default, -elabuhdm,
# and each of them with --disable-feature=parametersubstitution (the mode of
# § noSubstImportReadTs656).  Per case and mode: golden (the pinned Surelog
# of this checkout), ours (<binary>), the uhdm-cmp verdict, the strict
# comparator's last line, and the reachable ref_typespecs parented at an
# operation and named by an instance (`ref_typespec: (work@...)`), golden
# and ours.  Direction: golden = Surelog = LHS.
# Default cases: every case directory of this pass (tools/probe/r11u656repro/
# cases and tests/probe/r11u656repro/cases).
set -u
OUT=${1:?usage: run.sh <out dir> <binary> [case dir...]}
BIN=${2:?usage: run.sh <out dir> <binary> [case dir...]}
shift 2
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
[ $# -eq 0 ] && set -- $(find "$HERE/cases" "$ROOT/tests/probe/r11u656repro/cases" -name dut.sv -printf '%h\n' | sort)
cnt() { awk '/weaklyReferenced/{exit} 1' "$1" | grep -A2 '\\_ref_typespec: (work@' | grep -c '\\_operation'; }
for c in "$@"; do
    src=$(realpath "$c")/dut.sv
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    for mode in d e dn en; do
        case $mode in
            d)  sf=""; of="";;
            e)  sf="-elabuhdm"; of="--elabuhdm";;
            dn) sf="--disable-feature=parametersubstitution"; of="$sf";;
            en) sf="-elabuhdm --disable-feature=parametersubstitution"; of="--elabuhdm --disable-feature=parametersubstitution";;
        esac
        w=$OUT/$mode/$n
        mkdir -p "$w"
        (cd "$w" && "$SL" -parse $sf -nobuiltin -nocache "$src" >surelog.log 2>&1
         cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null)
        "$BIN" "$src" $of --nobuiltin -o "$w/o.uhdm" >"$w/o.log" 2>&1
        if [ ! -f "$w/g.uhdm" ] || [ ! -f "$w/o.uhdm" ]; then
            echo "$mode $n NO_DB"; continue
        fi
        "$UB/uhdm-dump" "$w/g.uhdm" 2>/dev/null | sed 1d >"$w/g.dump"
        "$UB/uhdm-dump" "$w/o.uhdm" 2>/dev/null | sed 1d >"$w/o.dump"
        if "$UB/uhdm-cmp" "$w/g.uhdm" "$w/o.uhdm" >/dev/null 2>&1; then
            v=$("$ST" "$w/g.uhdm" "$w/o.uhdm" 2>&1 | tail -n 1)
        else
            v=CMP_FAIL
        fi
        echo "$mode $n [$v] opts g=$(cnt "$w/g.dump") o=$(cnt "$w/o.dump")"
    done
done
