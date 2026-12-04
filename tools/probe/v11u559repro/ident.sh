#!/usr/bin/env bash
# ident.sh <root> <pristine bin> <patched bin> <outdir> <env spec>...
# Each env spec is a space-free list like R11U559_OFF=1 or A=1,B=1; for every
# case (dir:args) the patched binary under the env must write the pristine's bytes.
ROOT=$1; P=$2; N=$3; O=$4; shift 4
mkdir -p $O
cases=()
for t in func_local_array packed_func_formal_elem_width func_table_index_var_select func_plane_bitsel; do
  cases+=("$ROOT/third_party/uhdm2rtlil/test/$t|--single-unit")
  cases+=("$ROOT/third_party/uhdm2rtlil/test/$t|--single-unit --nobuiltin")
done
for d in $ROOT/tests/probe/r11u559repro/cases/*/* $ROOT/tools/probe/r11u559repro/cases/*/* $ROOT/tests/probe/r11u148share/cases/E/* $ROOT/tests/probe/v11u559repro/cases/*/*; do
  [ -f $d/dut.sv ] && cases+=("$d|--nobuiltin")
done
same=0; diff=0
for spec in "$@"; do
  for c in "${cases[@]}"; do
    d=${c%%|*}; a=${c#*|}; k=$(echo "$d $a" | md5sum | cut -c1-10)
    [ -f $O/$k.p.uhdm ] || (cd $d && $P dut.sv $a -o $O/$k.p.uhdm >/dev/null 2>&1)
    (cd $d && env $(echo $spec | tr , ' ') $N dut.sv $a -o $O/$k.n.uhdm >/dev/null 2>&1)
    if cmp -s $O/$k.p.uhdm $O/$k.n.uhdm; then same=$((same+1)); else diff=$((diff+1)); echo "DIFF [$spec] $d $a"; fi
  done
  echo "spec $spec: identical=$same different=$diff"; same=0; diff=0
done
