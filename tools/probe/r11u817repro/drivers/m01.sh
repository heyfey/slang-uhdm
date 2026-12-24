#!/bin/bash
# m01.sh <out dir>: the two-file cell M/m01_two_files (dut.sv b.sv), which
# the probe harness cannot run (one dut.sv a case).  Environment: SURELOG,
# UHDM_DUMP (the pinned tools of the tree) and SLANG_UHDM (the binary).
# Prints the design listing's parameters of golden and of ours.
set -u
out=${1:?usage: m01.sh <out dir>}
here=$(cd "$(dirname "$0")/../cases/M/m01_two_files" && pwd)
mkdir -p "$out"
(cd "$out" && ulimit -v 8000000 && timeout 180 "${SURELOG:?}" -parse -nobuiltin -nocache \
     "$here/dut.sv" "$here/b.sv" > surelog.log 2>&1 && cp slpp_all/surelog.uhdm g.uhdm)
"${SLANG_UHDM:?}" "$here/dut.sv" "$here/b.sv" --nobuiltin -o "$out/n.uhdm" > "$out/n.log" 2>&1
for f in g n; do
    echo "== $f"
    "${UHDM_DUMP:?}" "$out/$f.uhdm" | grep -A1 '^|vpiParameter' | grep '^\\_'
done
