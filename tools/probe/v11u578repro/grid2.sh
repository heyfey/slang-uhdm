#!/usr/bin/env bash
# grid2.sh <work dir> <case dir>... — judge each case's dut.sv against
# Surelog's golden with two binaries: PRISTINE (the base) and PATCHED (this
# pass).  One line per case:
#   <case> base=<verdict> new=<verdict> off=<same|DIFF> [BREAK]
# where a verdict is EQ (uhdm-cmp 0 and STRICT_EQUAL), SN (uhdm-cmp 0, strict
# not equal), NE (uhdm-cmp not equal) or a failure tag, and `off` compares
# the patched binary run with R11U578_OFF=1 against the base byte for byte.
# BREAK marks a cell that is EQ on the base and not EQ on this pass.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
UHDM_BIN=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
SURELOG=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
: "${PRISTINE:?base binary}" "${PATCHED:?pass binary}"
W=$1; shift
judge() {  # <golden> <ours>
    [ -f "$2" ] || { echo NORUN; return; }
    "$UHDM_BIN/uhdm-cmp" "$1" "$2" >/dev/null 2>&1; local rc=$?
    local st; st=$("$ROOT/build/uhdm-strictcmp" "$1" "$2" 2>&1 | tail -n 1)
    if [ $rc -ne 0 ]; then echo NE
    elif [ "${st%% *}" = STRICT_EQUAL ]; then echo EQ
    else echo SN; fi
}
for c in "$@"; do
    n=$(basename "$(dirname "$c")")/$(basename "$c")
    wd=$W/$(echo "$n" | tr / _)
    rm -rf "$wd"; mkdir -p "$wd"
    ( cd "$c" && "$SURELOG" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 -o "$wd/gold" >"$wd/surelog.log" 2>&1 )
    G=$(find "$wd/gold" -name '*.uhdm' | head -n 1)
    [ -n "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
    A=(dut.sv --single-unit --nobuiltin)
    (cd "$c" && "$PRISTINE" "${A[@]}" -o "$wd/base.uhdm" >"$wd/base.log" 2>&1); rb=$?
    (cd "$c" && "$PATCHED" "${A[@]}" -o "$wd/new.uhdm" >"$wd/new.log" 2>&1); rn=$?
    (cd "$c" && env ${OFFVAR:-R11U578_OFF}=1 "$PATCHED" "${A[@]}" -o "$wd/off.uhdm" >/dev/null 2>&1)
    vb=$(judge "$G" "$wd/base.uhdm"); vn=$(judge "$G" "$wd/new.uhdm")
    [ $rb -gt 4 ] && vb="RC$rb"; [ $rn -gt 4 ] && vn="RC$rn"
    off=same; cmp -s "$wd/base.uhdm" "$wd/off.uhdm" || off=DIFF
    chg=same; cmp -s "$wd/base.uhdm" "$wd/new.uhdm" || chg=moved
    flag=; [ "$vb" = EQ ] && [ "$vn" != EQ ] && flag=BREAK
    echo "$n base=$vb new=$vn $chg off=$off $flag"
done
