#!/bin/bash
# cell.sh <out> <casedir>: both modes; golden, pristine (p), patched (n); rc, verdicts, object accounting.
# env: ROOT_DIR (worktree), PRISTINE, PATCHED, IDLIST, UNREACH
ROOT=${ROOT_DIR:?}; HERE=$(dirname "$(readlink -f "$0")")
SL=$ROOT/third_party/Surelog/build/bin/surelog; UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=$ROOT/build/uhdm-strictcmp
P=${PRISTINE:?}; N=${PATCHED:-$ROOT/build/slang-uhdm}
out=$1; c=$2; src=$(realpath "$c")/dut.sv; nm=$(basename "$c")
for m in d e; do
  w=$out/$nm/$m; mkdir -p $w
  sf=""; of=""; [ $m = e ] && { sf=-elabuhdm; of=--elabuhdm; }
  if [ ! -f $w/g.uhdm ]; then (cd $w && $SL -parse $sf -nobuiltin -nocache "$src" > surelog.log 2>&1; cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null); fi
  [ -f $w/g.uhdm ] || { echo "$nm $m SURELOG_FAIL"; continue; }
  for b in p n; do bin=$P; [ $b = n ] && bin=$N
    "$bin" "$src" $of --nobuiltin -o $w/$b.uhdm > $w/$b.log 2>&1; echo $? > $w/$b.rc
    "$UB/uhdm-dump" $w/$b.uhdm > $w/$b.dump 2>&1; echo $? > $w/$b.dumprc
  done
  "$UB/uhdm-dump" $w/g.uhdm > $w/g.dump 2>&1
  v() { if "$UB/uhdm-cmp" $w/g.uhdm $1 > /dev/null 2>&1; then "$ST" $w/g.uhdm $1 2>&1 | tail -n 1; else echo CMP_FAIL; fi; }
  same=DIFF; cmp -s $w/p.uhdm $w/n.uhdm && same=SAME
  o=$(python3 $HERE/objs.py $w/g.uhdm $w/p.uhdm $w/n.uhdm)
  echo "$nm $m rc=$(cat $w/p.rc)/$(cat $w/n.rc) dump=$(cat $w/p.dumprc)/$(cat $w/n.dumprc) P=[$(v $w/p.uhdm)] N=[$(v $w/n.uhdm)] $same $o"
done
