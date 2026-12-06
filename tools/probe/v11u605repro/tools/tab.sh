#!/usr/bin/env bash
# tab.sh <outdir>: per cell: changed?, verdicts pri/pat, switch identity, objcmp summary
V=$(dirname "$(realpath "$0")")
O=$1
for w in $O/*/; do n=$(basename $w)
  [ -f $w/pri.uhdm ] && [ -f $w/pat.uhdm ] || { echo "$n REJECT"; continue; }
  [ -s $w/g.dump ] || { echo "$n NOGOLD"; continue; }
  idoff=$(cmp -s $w/pri.uhdm $w/off.uhdm && echo off=same || echo off=DIFF)
  idpw=$(cmp -s $w/pri.uhdm $w/pw.uhdm && echo pwVsPri=same || echo pwVsPri=DIFF)
  idbb=$(cmp -s $w/pri.uhdm $w/bb.uhdm && echo bbVsPri=same || echo bbVsPri=DIFF); lx=$(cmp -s $w/pat.uhdm $w/lx.uhdm && echo lx=nop || echo lx=ACT); rc=$(cmp -s $w/pat.uhdm $w/rc.uhdm && echo rc=nop || echo rc=ACT); v5=$(cmp -s $w/pat.uhdm $w/v5.uhdm && echo v5=nop || echo v5=ACT)
  ch=$(cmp -s $w/pri.uhdm $w/pat.uhdm && echo nochange || echo changed)
  r=$(python3 $V/objcmp.py $w/g.dump $w/pri.dump $w/pat.dump | head -1)
  echo "$n $ch $(cat $w/pri.verdict) $(cat $w/pat.verdict) $idoff $idpw $idbb $lx $rc $v5 $r"
done
