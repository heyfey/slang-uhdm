#!/bin/bash
# flag.sh <case dir> <folded|elab>: the --nogc / --gc flag and the switch on one case.
# Environment: P (the base binary), F (the pass's binary before the flag), V (the
# verified binary), OUT (a scratch directory). Prints SAME or DIFF (bytes and exit
# status) per variant against its reference:
#   v=f      V without a flag  against F
#   vgc=v    V --gc            against V
#   vnogc=p  V --nogc          against P
#   voff=p   R11U669_OFF=1 V   against P
#   voffgc=p R11U669_OFF=1 V --gc against P
c=$(cd "$1" && pwd); m=$2; of=""; [ "$m" = elab ] && of="--elabuhdm"
O=$OUT/${SLOT:-0}; mkdir -p "$O"
run() { local tag=$1; shift; (cd "$c" && env "$@" $of --nobuiltin -o "$O/x.uhdm" > /dev/null 2>&1); echo $? > "$O/$tag.rc"; mv -f "$O/x.uhdm" "$O/$tag.uhdm" 2>/dev/null; }
run p X=1 "$P" dut.sv
run f X=1 "$F" dut.sv
run v X=1 "$V" dut.sv
run vgc X=1 "$V" dut.sv --gc
run vno X=1 "$V" dut.sv --nogc
run voff R11U669_OFF=1 "$V" dut.sv
run voffgc R11U669_OFF=1 "$V" dut.sv --gc
same() { cmp -s "$O/$1.uhdm" "$O/$2.uhdm" && cmp -s "$O/$1.rc" "$O/$2.rc" && echo SAME || echo DIFF; }
echo "$1 $m v=f:$(same v f) vgc=v:$(same vgc v) vnogc=p:$(same vno p) voff=p:$(same voff p) voffgc=p:$(same voffgc p)"
