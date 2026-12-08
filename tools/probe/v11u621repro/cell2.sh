#!/bin/bash
# cell2.sh <celldir> <pristine bin> <patched bin>: both modes (default, elab):
# golden once per mode; pristine (b), patched (p), patched with R11U621_OFF=1 (o).
# Prints per mode: b and p strict verdicts, OFF identity (md5 o==b), the object
# list identity of b and p (idlist), new objects (idnew), and whether the
# param_assign constants of p equal golden's / base's.  LHS = golden.
W=${REPO:-$(cd "$(dirname "$(readlink -f "$0")")/../../.." && pwd)}
SL=$W/third_party/Surelog/build/bin/surelog
UB=$W/third_party/Surelog/build/third_party/UHDM/bin
S=$W/build/uhdm-strictcmp
IL=${IDLIST:?set IDLIST}
H=$(dirname "$(readlink -f "$0")")
d=$(realpath $1); B=$(realpath $2); P=$(realpath $3)
cd $d
line="$(basename $(dirname $d))/$(basename $d):"
for mode in def elab; do
  sf=""; of=""; [ $mode = elab ] && { sf=-elabuhdm; of=--elabuhdm; }
  if [ ! -f g.$mode.uhdm ] && [ ! -f g.$mode.none ]; then
    mkdir -p gw.$mode; (cd gw.$mode && cp ../dut.sv . && timeout 300 $SL -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 $sf > sl.log 2>&1)
    if [ -f gw.$mode/slpp_all/surelog.uhdm ]; then cp gw.$mode/slpp_all/surelog.uhdm g.$mode.uhdm; else touch g.$mode.none; fi; rm -rf gw.$mode
  fi
  $B dut.sv --single-unit --nobuiltin $of -o b.$mode.uhdm > b.$mode.log 2>&1
  $P dut.sv --single-unit --nobuiltin $of -o p.$mode.uhdm > p.$mode.log 2>&1
  R11U621_OFF=1 $P dut.sv --single-unit --nobuiltin $of -o o.$mode.uhdm > o.$mode.log 2>&1
  [ -f g.$mode.uhdm ] || { line="$line [$mode NOGOLD]"; continue; }
  [ -f p.$mode.uhdm ] && [ -f b.$mode.uhdm ] || { line="$line [$mode NODB]"; continue; }
  vb=$($S g.$mode.uhdm b.$mode.uhdm 2>&1 | tail -1 | awk '{print $1}')
  vp=$($S g.$mode.uhdm p.$mode.uhdm 2>&1 | tail -1 | awk '{print $1}')
  off=$(cmp -s o.$mode.uhdm b.$mode.uhdm && echo OFFOK || echo OFFDIFF)
  ids=$(cmp -s <($IL b.$mode.uhdm | cut -d' ' -f2- | sort) <($IL p.$mode.uhdm | cut -d' ' -f2- | sort) && echo IDS= || echo IDSDIFF)
  nw=$(IDLIST=$IL python3 $W/tools/probe/v11u608repro/bin/idnew.py g.$mode.uhdm b.$mode.uhdm p.$mode.uhdm | wc -l)
  for t in g b p; do $UB/uhdm-dump $t.$mode.uhdm 2>/dev/null | sed 1d > $t.$mode.dump; python3 $H/pconst.py $t.$mode.dump > $t.$mode.pc; done
  pc=$(paste -d'|' g.$mode.pc b.$mode.pc p.$mode.pc | awk -F'|' '{if($3==$1&&$2!=$1)t++; else if($3!=$1&&$2==$1)a++; else if($3!=$1&&$3!=$2)n++; else if($3!=$1)w++} END{printf "toward=%d away=%d neither=%d wrongboth=%d",t,a,n,w}')
  [ $(wc -l < g.$mode.pc) = $(wc -l < p.$mode.pc) ] || pc="$pc PCLEN"
  line="$line [$mode b=$vb p=$vp $off $ids new=$nw $pc]"
done
echo "$line"
