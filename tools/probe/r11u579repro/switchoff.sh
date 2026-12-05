#!/usr/bin/env bash
# switchoff.sh <work dir> <case dir>... — switch-off identity on cases: runs
# PRISTINE (the base binary) and SLANG_UHDM (this pass) on each case's dut.sv;
# prints, per case, whether R11U579_OFF=1 gives the base bytes and which single
# law switch changes this pass's bytes, and whether the four law switches
# set together give the base bytes (v11u579 added the verifier's switch).  slang-uhdm only, no Surelog.
set -u
W=$1; shift
SW="R11U579_ELEMSELVAL_OFF R11U579_MEMBERPS_OFF R11U579_MEMBERBS_OFF R11U579_BITCALLWORD_OFF R11V579_CALLWORDNARROW_OFF"
mkdir -p "$W"
for c in "$@"; do
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    "$PRISTINE" "$c/dut.sv" --nobuiltin -o "$W/$n.base.uhdm" >/dev/null 2>&1
    "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$W/$n.on.uhdm" >/dev/null 2>&1
    R11U579_OFF=1 "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$W/$n.off.uhdm" >/dev/null 2>&1
    R11U579_ELEMSELVAL_OFF=1 R11U579_MEMBERPS_OFF=1 R11U579_MEMBERBS_OFF=1 R11U579_BITCALLWORD_OFF=1 \
        "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$W/$n.all.uhdm" >/dev/null 2>&1
    b=$(md5sum < "$W/$n.base.uhdm"); on=$(md5sum < "$W/$n.on.uhdm"); off=$(md5sum < "$W/$n.off.uhdm")
    all=$(md5sum < "$W/$n.all.uhdm")
    moved=""
    for s in $SW; do
        env "$s=1" "$SLANG_UHDM" "$c/dut.sv" --nobuiltin -o "$W/$n.sw.uhdm" >/dev/null 2>&1
        [ "$(md5sum < "$W/$n.sw.uhdm")" != "$on" ] && moved="$moved ${s#R11U579_}"
        if [ "$(md5sum < "$W/$n.sw.uhdm")" != "$on" ] && [ "$(md5sum < "$W/$n.sw.uhdm")" != "$b" ]; then
            moved="$moved(not-base)"
        fi
    done
    echo "$n off==base:$([ "$off" = "$b" ] && echo yes || echo NO) on==base:$([ "$on" = "$b" ] && echo yes || echo no) all4==base:$([ "$all" = "$b" ] && echo yes || echo NO) laws:${moved:- none}"
done
