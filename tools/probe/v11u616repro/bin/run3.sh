#!/usr/bin/env bash
# run3.sh OUT CASEDIR... : golden vs pristine (p) vs patched (n); BI=1 builtins mode (no -nobuiltin either side)
# prints: cell P=[..] N=[..] pn=SAME|DIFF gn gp new=<idnew keys>
set -u
# Environment: ROOT_DIR (the worktree), PRISTINE, PATCHED (binaries), IDLIST (an
# object lister, see tools/probe/v11u608repro/bin/idnew.py).
ROOT=${ROOT_DIR:?}
OUT=$1; shift; mkdir -p "$OUT"
SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=$ROOT/build/uhdm-strictcmp
PRISTINE=${PRISTINE:?}
PATCHED=${PATCHED:?}
: ${IDLIST:?}
NB=-nobuiltin; ONB=--nobuiltin
[ "${BI:-0}" = 1 ] && { NB=; ONB=; }
one() {
    c=$1
    src=$(realpath "$c")/dut.sv
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    w=$OUT/$n; mkdir -p "$w"
    if [ ! -f "$w/g.uhdm" ]; then
        (cd "$w" && "$SL" -parse $NB -nocache "$src" >surelog.log 2>&1
         cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null; rm -rf slpp_all)
    fi
    [ -f "$w/g.uhdm" ] || { echo "$n SURELOG_FAIL"; return; }
    "$UB/uhdm-dump" "$w/g.uhdm" 2>/dev/null | sed 1d >"$w/g.dump"
    for b in p n; do
        bin=$PRISTINE; [ $b = n ] && bin=$PATCHED
        rm -f "$w/$b.uhdm"
        "$bin" "$src" $ONB -o "$w/$b.uhdm" >"$w/$b.log" 2>&1
        "$UB/uhdm-dump" "$w/$b.uhdm" 2>/dev/null | sed 1d >"$w/$b.dump"
    done
    v() { [ -f "$1" ] || { echo NO_DB; return; }
          if "$UB/uhdm-cmp" "$w/g.uhdm" "$1" >/dev/null 2>&1; then
              "$ST" "$w/g.uhdm" "$1" 2>&1 | tail -n 1 | cut -c1-60; else echo CMP_FAIL; fi; }
    same=DIFF; cmp -s "$w/p.uhdm" "$w/n.uhdm" && same=SAME
    diff "$w/g.dump" "$w/n.dump" >"$w/gn.diff"
    diff "$w/g.dump" "$w/p.dump" >"$w/gp.diff"
    python3 $ROOT/tools/probe/v11u608repro/bin/idnew.py "$w/g.uhdm" "$w/p.uhdm" "$w/n.uhdm" >"$w/new.txt" 2>&1
    echo "$n P=[$(v "$w/p.uhdm")] N=[$(v "$w/n.uhdm")] pn=$same" \
         "gn=$(grep -c '^[<>]' "$w/gn.diff") gp=$(grep -c '^[<>]' "$w/gp.diff") new=$(wc -l <"$w/new.txt")"
}
export -f one; export OUT SL UB ST PRISTINE PATCHED NB ONB ROOT IDLIST
printf '%s\n' "$@" | xargs -P "${PJOBS:-4}" -I{} bash -c 'one {}' | sort
