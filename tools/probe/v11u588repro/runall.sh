#!/usr/bin/env bash
# runall.sh <bin> <outdir> <caselist> : run slang-uhdm on every probe case (probe args), keep the .uhdm
BIN=$1; OUT=$2; LIST=$3; ROOT=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$OUT"
run() { c=$1; o="$OUT/$(echo "$c" | sed 's#/#__#g').uhdm"; (cd "$PROBE/$c" && "$BIN" dut.sv --single-unit --nobuiltin -o "$o" >/dev/null 2>&1; echo "$c $?") ; }
export -f run; export BIN OUT PROBE
xargs -P 2 -I{} bash -c 'run {}' < "$LIST" > "$OUT.rc"
