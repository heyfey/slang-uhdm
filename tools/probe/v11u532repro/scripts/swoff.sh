#!/usr/bin/env bash
# swoff.sh <casedir> <mode> <ENV=1|none> <refbin> : runs ref and pat1(+env) at the same output path; prints IDENT/DIFF
# needs SURELOG, UHDM_CMP, UHDM_DUMP, PRIS (pristine binary), PAT / pat1 (patched), V (scratch work root), WT (worktree)
for t in "$SURELOG" "$UHDM_CMP" "$UHDM_DUMP" "$PRIS"; do [ -x "$t" ] || { echo "tool missing: $t"; exit 9; }; done
C=$(realpath "$1"); MODE=$2; E=$3; REF=$4
case $MODE in
 plain) UARGS=("$C/dut.sv" --nobuiltin);;
 top) UARGS=("$C/dut.sv" --nobuiltin --top top);;
 xf) UARGS=(-I"$C" "$C/a.sv" "$C/b.sv" --single-unit --nobuiltin);;
esac
W=$V/sw/$(echo "$C$MODE$E" | md5sum | cut -c1-10); rm -rf $W; mkdir -p $W; cd $W
rm -f o.uhdm; timeout 300 "$REF" "${UARGS[@]}" -o o.uhdm > r.log 2>&1; r1=$?; m1=$(md5sum < o.uhdm 2>/dev/null | cut -c1-32)
rm -f o.uhdm; if [ "$E" = none ]; then timeout 300 $V/pat1.bin "${UARGS[@]}" -o o.uhdm > p.log 2>&1; else timeout 300 env $E $V/pat1.bin "${UARGS[@]}" -o o.uhdm > p.log 2>&1; fi; r2=$?; m2=$(md5sum < o.uhdm 2>/dev/null | cut -c1-32)
[ "$r1" = "$r2" ] && [ "$m1" = "$m2" ] && s=IDENT || s=DIFF
echo "$s $E $1 $MODE rc=$r1/$r2"
