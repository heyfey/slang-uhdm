#!/usr/bin/env bash
# vgrid.sh <verified bin> <pristine bin> <implementer bin> <work dir> [case dir...]
# The verifier grid of pass 564: every case (tests/probe/v11u564repro/cases/*/*
# and tools/probe/v11u564repro/cases/*/* by default) through
# scripts/converge.sh (Surelog's golden), then each binary judged against that
# golden with uhdm-cmp and the strict comparator (golden first), and the two
# switch-off identities:
#   OFF_IDENT   R11U564_OFF=1 on the verified binary == the pristine binary
#   VOFF_IDENT  R11V564_OFF=1 on the verified binary == the implementer's binary
# One line per case: <case> pri=<v> impl=<v> ver=<v> <identities> <first diff>.
set -u
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../../.." && pwd)
CMP=${UHDM_CMP:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}
ST=${STRICT:-$ROOT/build/uhdm-strictcmp}
VER=$(realpath "$1"); PRI=$(realpath "$2"); IMPL=$(realpath "$3"); OUT=$4; shift 4
cases=("$@")
[ ${#cases[@]} -eq 0 ] && cases=($(ls -d "$ROOT"/tests/probe/v11u564repro/cases/*/* "$ROOT"/tools/probe/v11u564repro/cases/*/*))
judge() {
    [ -f "$2" ] || { echo NO_DB; return; }
    local c=CMPF
    "$CMP" "$1" "$2" >/dev/null 2>&1 && c=EQ
    echo "$c/$("$ST" "$1" "$2" 2>&1 | tail -n 1 | awk '{print $1}')"
}
for d in "${cases[@]}"; do
    d=$(realpath "$d"); n=$(basename "$d"); w=$OUT/$n
    rm -rf "$w"; mkdir -p "$w"
    SLANG_UHDM=$VER WORK=$w "$ROOT/scripts/converge.sh" "$d/dut.sv" >/dev/null 2>&1
    G=$w/slpp_all/surelog.uhdm
    [ -f "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
    [ -f "$w/slang.uhdm" ] || { echo "$n SLANG_FAIL"; continue; }
    (cd "$w" && "$PRI" "$d/dut.sv" --nobuiltin -o pri.uhdm >/dev/null 2>&1
     "$IMPL" "$d/dut.sv" --nobuiltin -o impl.uhdm >/dev/null 2>&1
     R11U564_OFF=1 "$VER" "$d/dut.sv" --nobuiltin -o off.uhdm >/dev/null 2>&1
     R11V564_OFF=1 "$VER" "$d/dut.sv" --nobuiltin -o voff.uhdm >/dev/null 2>&1)
    id=OFF_DIFFERS; cmp -s "$w/pri.uhdm" "$w/off.uhdm" && id=OFF_IDENT
    vid=VOFF_DIFFERS; cmp -s "$w/impl.uhdm" "$w/voff.uhdm" && vid=VOFF_IDENT
    v=$(judge "$G" "$w/slang.uhdm"); first=""
    [ "$v" = EQ/STRICT_EQUAL ] || first=$("$CMP" "$G" "$w/slang.uhdm" 2>&1 >/dev/null | head -n 3 | tr '\n' ' ' | cut -c1-160)
    echo "$n pri=$(judge "$G" "$w/pri.uhdm") impl=$(judge "$G" "$w/impl.uhdm") ver=$v $id $vid $first"
done | sort
