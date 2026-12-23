#!/usr/bin/env bash
# ident.sh <binA> "<envA>" <binB> "<envB>" <dut.sv>... : md5 of both outputs written to one path; prints counts + mismatches
A=$1; EA=$2; B=$3; EB=$4; shift 4
T=$(mktemp -d "${SCRATCH:-${TMPDIR:-/tmp}}/idt.XXXX")
same=0; diffc=0
for c in "$@"; do
  env $EA $A $c --nobuiltin -o $T/o.uhdm >/dev/null 2>&1; ma=$(md5sum < $T/o.uhdm 2>/dev/null); rm -f $T/o.uhdm
  env $EB $B $c --nobuiltin -o $T/o.uhdm >/dev/null 2>&1; mb=$(md5sum < $T/o.uhdm 2>/dev/null); rm -f $T/o.uhdm
  if [ "$ma" = "$mb" ]; then same=$((same+1)); else diffc=$((diffc+1)); echo "DIFF $c"; fi
done
rm -rf $T
echo "same=$same diff=$diffc"
