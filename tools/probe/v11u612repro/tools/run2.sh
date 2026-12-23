#!/bin/bash
# run2.sh <casedir> [slang-uhdm args]: Surelog golden plus five databases of one cell:
#   b = $PRISTINE, p = $IMPL (the implementer's binary), v = $VER (the verified binary),
#   f = $VER with R11U612_OFF=1, q = $VER with R11V612_OFF=1.
# Prints: <cell> base=<EQ|SN|NE> impl=.. ver=.. <same|MOVED: v vs b> <offid: f==b> <vofid: q==p> <v=p|v!=p>
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../../.." && pwd)
C=$ROOT/tools/probe/r11u612repro/cell.sh
c=$1; shift; d=$c/w${MODE:+_$MODE}
b=$(BIN=$PRISTINE TAG=b $C $d $c/dut.sv "$@" | cut -d' ' -f1)
p=$(BIN=$IMPL TAG=p $C $d $c/dut.sv "$@" | cut -d' ' -f1)
v=$(BIN=$VER TAG=v $C $d $c/dut.sv "$@" | cut -d' ' -f1)
R11U612_OFF=1 BIN=$VER TAG=f $C $d $c/dut.sv "$@" >/dev/null
R11V612_OFF=1 BIN=$VER TAG=q $C $d $c/dut.sv "$@" >/dev/null
m(){ cmp -s $d/$1.uhdm $d/$2.uhdm && echo "$3" || echo "$4"; }
echo "$(basename $c) base=$b impl=$p ver=$v $(m b v same MOVED) $(m b f offid OFFDIFF) $(m p q vofid VOFFDIFF) $(m p v v=p v!=p)"
