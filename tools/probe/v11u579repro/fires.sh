#!/usr/bin/env bash
# fires.sh <work dir> <case dir>... — which pass-579 law fires on a case and
# whether the elaborated continuous assignments' Rhs then equal golden's.
# Needs <work>/<grp>_<case>/slpp_all/surelog.uhdm (grid2.sh golden) and
# SLANG_UHDM.  One line per case:
#   <case> fired:<switches|none> rhs:<golden|DIFF> verdict:<strict last line>
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
D=${UHDM_DUMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump}
W=$1; shift
SW="R11U579_ELEMSELVAL_OFF R11U579_MEMBERPS_OFF R11U579_MEMBERBS_OFF R11U579_BITCALLWORD_OFF"
one() {
    c=$1
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    wd=$W/$n
    "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$wd/f.on.uhdm" >/dev/null 2>&1
    on=$(md5sum < "$wd/f.on.uhdm")
    fired=""
    for s in $SW; do
        env "$s=1" "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$wd/f.sw.uhdm" >/dev/null 2>&1
        [ "$(md5sum < "$wd/f.sw.uhdm")" != "$on" ] && fired="$fired,${s#R11U579_}"
    done
    "$D" "$wd/f.on.uhdm" 2>/dev/null > "$wd/f.on.dump"
    [ -f "$wd/g.dump" ] || "$D" "$wd/slpp_all/surelog.uhdm" 2>/dev/null > "$wd/g.dump"
    python3 "$ROOT/tools/probe/v11u579repro/carhs.py" "$wd/f.on.dump" | sed -E 's/, id:[0-9]+//g' > "$wd/f.on.rhs"
    python3 "$ROOT/tools/probe/v11u579repro/carhs.py" "$wd/g.dump" | sed -E 's/, id:[0-9]+//g' > "$wd/g.rhs"
    r=golden; cmp -s "$wd/f.on.rhs" "$wd/g.rhs" || r=DIFF
    "$ROOT/build/uhdm-strictcmp" "$wd/slpp_all/surelog.uhdm" "$wd/f.on.uhdm" > "$wd/f.strict" 2>&1
    echo "$(basename "$(dirname "$c")")/$(basename "$c") fired:${fired:-none} rhs:$r verdict:$(tail -n 1 "$wd/f.strict" | awk '{print $1}')"
}
export -f one; export W ROOT D SW
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' | sort
