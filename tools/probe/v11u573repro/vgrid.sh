#!/usr/bin/env bash
# vgrid.sh <work dir> <case dir>... — per case: Surelog's golden once, then the
# binaries PRISTINE and PATCHED (environment) and PATCHED with each switch in
# SWITCHES (space-separated, default "R11U573_OFF"; join switches set together with +); prints per case:
#   <case> pristine=<cmp rc>/<strict> patched=<cmp rc>/<strict> <switch>=<same|DIFF>...
# A <switch>=same means the switched patched database is byte-identical to
# pristine's.  LHS is Surelog's golden.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
SURELOG=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
SWITCHES=${SWITCHES:-R11U573_OFF}
W=$1; shift
judge() { # golden ours
    "$UB/uhdm-cmp" "$1" "$2" >/dev/null 2>&1; local rc=$?
    local st; st=$("$ROOT/build/uhdm-strictcmp" "$1" "$2" 2>&1 | tail -n 1 | awk '{print $1}')
    echo "$rc/$st"
}
for c in "$@"; do
    n=$(basename "$c")
    wd=$W/$n; rm -rf "$wd"; mkdir -p "$wd"; cd "$wd" || exit 9
    "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1
    G=$wd/slpp_all/surelog.uhdm
    [ -f "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
    "$PRISTINE" "$c/dut.sv" --nobuiltin -o p.uhdm >p.log 2>&1; prc=$?
    "$PATCHED" "$c/dut.sv" --nobuiltin -o n.uhdm >n.log 2>&1; nrc=$?
    line="$n pristine=$( [ -f p.uhdm ] && judge "$G" p.uhdm || echo rc$prc) patched=$( [ -f n.uhdm ] && judge "$G" n.uhdm || echo rc$nrc)"
    for sw in $SWITCHES; do
        # shellcheck disable=SC2046
        env $(echo "$sw" | tr + '\n' | sed 's/$/=1/') "$PATCHED" "$c/dut.sv" --nobuiltin -o "s_$sw.uhdm" >/dev/null 2>&1
        if cmp -s p.uhdm "s_$sw.uhdm"; then line="$line $sw=same"; else line="$line $sw=DIFF"; fi
    done
    echo "$line"
done
