#!/bin/bash
b=$1; pr=$2; rb=$3; c=$4; n=$(echo $c | md5sum | cut -c1-8); w=$(dirname $0)/sw2/$n; mkdir -p $w
for m in d e; do f="--single-unit"; [ $m = e ] && f="--single-unit --elabuhdm"
  $pr $c/dut.sv $f --nobuiltin -o $w/p.uhdm >/dev/null 2>&1
  $rb $c/dut.sv $f --nobuiltin -o $w/r.uhdm >/dev/null 2>&1
  $b $c/dut.sv $f --nobuiltin -o $w/n.uhdm >/dev/null 2>&1
  cmp -s $w/r.uhdm $w/n.uhdm && r1=SAME || r1=DIFF
  R11U635_OFF=1 $b $c/dut.sv $f --nobuiltin -o $w/o.uhdm >/dev/null 2>&1; cmp -s $w/p.uhdm $w/o.uhdm && r2=SAME || r2=DIFF
  R11V635_OFF=1 $b $c/dut.sv $f --nobuiltin -o $w/v.uhdm >/dev/null 2>&1; cmp -s $w/r.uhdm $w/v.uhdm && r3=SAME || r3=DIFF
  echo "$c $m final_vs_rebased=$r1 U635OFF_vs_pristine=$r2 V635OFF_vs_rebased=$r3"
done
