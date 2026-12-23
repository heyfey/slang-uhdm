#!/bin/bash
# swid.sh <celldir> <ref bin> <bin> [ENV=1 ...]: both modes, the database of
# <bin> under the given switches against <ref bin>'s, byte for byte.
d=$(realpath $1); R=$(realpath $2); B=$(realpath $3); shift 3
cd $d; out="$(basename $(dirname $d))/$(basename $d):"
for m in "" --elabuhdm; do
  $R dut.sv --single-unit --nobuiltin $m -o sw_r.uhdm >/dev/null 2>&1
  env "$@" $B dut.sv --single-unit --nobuiltin $m -o sw_b.uhdm >/dev/null 2>&1
  cmp -s sw_r.uhdm sw_b.uhdm && out="$out SAME" || out="$out DIFF"
  rm -f sw_r.uhdm sw_b.uhdm
done
echo "$out"
