#!/bin/bash
# usage: id.sh <workdir> <pristine> <patched> <extra slang-uhdm flags> <case dirs...>
W=$1; P=$2; A=$3; X=$4; shift 4
for c in "$@"; do
  k=$(basename $(dirname $c))_$(basename $c); d=$W/$k; mkdir -p $d; cp $c/dut.sv $d/
  (cd $d && $P dut.sv --single-unit --nobuiltin $X -o p.uhdm >/dev/null 2>&1)
  line="$k"
  for e in R11U566_OFF R11U566_LEADEMPTYARG_OFF R11U566_CFGREFMOD_OFF R11U566_CFGUNBOUNDDEF_OFF; do
    (cd $d && env $e=1 $A dut.sv --single-unit --nobuiltin $X -o $e.uhdm >/dev/null 2>&1)
    if cmp -s $d/p.uhdm $d/$e.uhdm; then r=same; else r=DIFF; fi
    line="$line $e=$r"
  done
  echo "$line"
done
