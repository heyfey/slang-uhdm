#!/usr/bin/env bash
# judge.sh <workdir> <case dir>...  — per case: Surelog once, then pristine (P),
# patched (N), patched with R11U575_OFF (O), CONDPARAM_OFF (C), PARAMBIN_OFF (B).
# prints: <case> P=<verdict> N=<verdict> offid=<O==P C==? B==?>
# Env: PRIS, PAT (binaries), ROOT (worktree), JOBS.
set -u
W=$1; shift
one() {
    c=$1
    n=$(echo "$c" | sed 's#.*/cases/##; s#.*/cells/##')
    wd=$W/$(echo "$n" | tr / _)
    rm -rf "$wd"; mkdir -p "$wd"; cd "$wd" || return
    SB=$ROOT/third_party/Surelog/build
    "$SB/bin/surelog" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1
    G=$wd/slpp_all/surelog.uhdm
    [ -f "$G" ] || { echo "$n NOGOLDEN"; return; }
    v() {  # binary tag env...
        b=$1; t=$2; shift 2
        env "$@" "$b" "$c/dut.sv" --nobuiltin -o "$wd/$t.uhdm" >"$wd/$t.log" 2>&1; rc=$?
        [ -f "$wd/$t.uhdm" ] || { echo "RC$rc"; return; }
        "$SB/third_party/UHDM/bin/uhdm-cmp" "$G" "$wd/$t.uhdm" >/dev/null 2>&1; cr=$?
        st=$("$ROOT/build/uhdm-strictcmp" "$G" "$wd/$t.uhdm" 2>&1 | tail -n 1 | awk '{print $1"_"$2}')
        if [ $cr -ne 0 ]; then echo NOT_EQUAL; elif [ "$st" = "STRICT_EQUAL_" ] || [[ "$st" == STRICT_EQUAL* ]]; then echo EQUAL; else echo "SNE:$st"; fi
    }
    P=$(v "$PRIS" P); N=$(v "$PAT" N)
    if [ -n "${NOOFF:-}" ]; then echo "$n P=$P N=$N"; return; fi
    env R11U575_OFF=1 "$PAT" "$c/dut.sv" --nobuiltin -o O.uhdm >/dev/null 2>&1
    env R11U575_CONDPARAM_OFF=1 R11U575_PARAMBIN_OFF=1 ${EXTRAOFF:-} "$PAT" "$c/dut.sv" --nobuiltin -o C.uhdm >/dev/null 2>&1
    m() { md5sum "$1" 2>/dev/null | cut -c1-32; }
    o=$([ "$(m O.uhdm)" = "$(m P.uhdm)" ] && echo id || echo DIFF)
    cc=$([ "$(m C.uhdm)" = "$(m P.uhdm)" ] && echo id || echo DIFF)
    ch=$([ "$(m N.uhdm)" = "$(m P.uhdm)" ] && echo same || echo changed)
    echo "$n P=$P N=$N bytes=$ch off=$o sw=$cc"
}
export -f one; export W
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' | sort
