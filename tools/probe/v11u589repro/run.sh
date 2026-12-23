#!/usr/bin/env bash
# run.sh OUTDIR [CASE_DIR...] -- the verifier grid of pass 589.  For each case
# directory (default: every dut.sv under tests/probe/v11u589repro and
# tools/probe/v11u589repro) build golden once with Surelog, run $PRISTINE and
# $PATCHED (default build/slang-uhdm for both), and print one line per cell:
#   <cell> P=[pristine verdict] N=[patched verdict] pn=SAME|DIFF gn=<lines> gp=<lines>
# where a verdict is CMP_FAIL or the strict comparator's last line, pn says
# whether the two databases are byte-identical, and gn / gp count the
# golden-vs-patched / golden-vs-pristine uhdm-dump diff lines.
# Direction in every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=${1:?usage: run.sh OUTDIR [CASE_DIR...]}
shift
mkdir -p "$OUT"
cd "$ROOT" || exit 9
if [ $# -eq 0 ]; then
    set -- $(find tests/probe/v11u589repro tools/probe/v11u589repro -name dut.sv \
                 -printf '%h\n' | sort)
fi
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
PRISTINE=${PRISTINE:-$ROOT/build/slang-uhdm}
PATCHED=${PATCHED:-$ROOT/build/slang-uhdm}
for c in "$@"; do
    src=$(realpath "$c")/dut.sv
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    w=$OUT/$n
    mkdir -p "$w"
    if [ ! -f "$w/g.uhdm" ]; then
        (cd "$w" && "$SL" -parse -nobuiltin -nocache "$src" >surelog.log 2>&1
         cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null; rm -rf slpp_all)
    fi
    [ -f "$w/g.uhdm" ] || { echo "$n SURELOG_FAIL"; continue; }
    "$UB/uhdm-dump" "$w/g.uhdm" 2>/dev/null | sed 1d >"$w/g.dump"
    for b in p n; do
        bin=$PRISTINE; [ $b = n ] && bin=$PATCHED
        rm -f "$w/$b.uhdm"
        "$bin" "$src" --nobuiltin -o "$w/$b.uhdm" >"$w/$b.log" 2>&1
        "$UB/uhdm-dump" "$w/$b.uhdm" 2>/dev/null | sed 1d >"$w/$b.dump"
    done
    v() { if "$UB/uhdm-cmp" "$w/g.uhdm" "$1" >/dev/null 2>&1; then
              "$ST" "$w/g.uhdm" "$1" 2>&1 | tail -n 1; else echo CMP_FAIL; fi; }
    same=DIFF; cmp -s "$w/p.uhdm" "$w/n.uhdm" && same=SAME
    diff "$w/g.dump" "$w/n.dump" >"$w/gn.diff"
    diff "$w/g.dump" "$w/p.dump" >"$w/gp.diff"
    diff "$w/p.dump" "$w/n.dump" >"$w/pn.diff"
    echo "$n P=[$(v "$w/p.uhdm")] N=[$(v "$w/n.uhdm")] pn=$same" \
         "gn=$(grep -c '^[<>]' "$w/gn.diff") gp=$(grep -c '^[<>]' "$w/gp.diff")"
done
