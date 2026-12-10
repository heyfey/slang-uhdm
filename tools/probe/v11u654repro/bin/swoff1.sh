#!/bin/bash
# swoff1.sh <case dir> <out dir>: switch-off identity of one cell in both modes.
# PRISTINE (the base binary), IMPL (the implementer's binary), VERIFIED (the verified binary).
# U: R11U654_OFF=1 on VERIFIED against PRISTINE; V: R11V654_OFF=1 on VERIFIED against IMPL.
c=$1; o=$2/$(echo "$c" | tr '/' '_'); mkdir -p "$o"
res="$c"
for m in d e; do
  f=; [ $m = e ] && f=--elabuhdm
  "$PRISTINE" "$c/dut.sv" $f --nobuiltin -o "$o/p$m.uhdm" >/dev/null 2>&1
  R11U654_OFF=1 "$VERIFIED" "$c/dut.sv" $f --nobuiltin -o "$o/u$m.uhdm" >/dev/null 2>&1
  "$IMPL" "$c/dut.sv" $f --nobuiltin -o "$o/r$m.uhdm" >/dev/null 2>&1
  R11V654_OFF=1 "$VERIFIED" "$c/dut.sv" $f --nobuiltin -o "$o/v$m.uhdm" >/dev/null 2>&1
  a=DIFF; cmp -s "$o/p$m.uhdm" "$o/u$m.uhdm" && a=SAME
  b=DIFF; cmp -s "$o/r$m.uhdm" "$o/v$m.uhdm" && b=SAME
  res="$res $m:U=$a,V=$b"
done
echo "$res"
