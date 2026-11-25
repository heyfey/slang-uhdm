#!/usr/bin/env bash
# vcell.sh <casedir> <mode: plain|top|xf> -> prints "case pris=<v> pat=<v> [rc]"
# verdict: EQ (cmp+strict equal), SN (cmp eq strict ne), NE (cmp ne), RC<n> (slang rc), SF (surelog no db)
# needs SURELOG, UHDM_CMP, UHDM_DUMP, PRIS (pristine binary), PAT / pat1 (patched), V (scratch work root), WT (worktree)
for t in "$SURELOG" "$UHDM_CMP" "$UHDM_DUMP" "$PRIS"; do [ -x "$t" ] || { echo "tool missing: $t"; exit 9; }; done
C=$(realpath "$1"); MODE=$2; PAT=${PAT:-$WT/build/slang-uhdm}; SC=${STRICT_CMP:-$WT/build/uhdm-strictcmp}
W=$V/work/$(echo "$C" | md5sum | cut -c1-10)_$MODE; rm -rf "$W"; mkdir -p "$W"; cd "$W"
case $MODE in
 plain) SARGS=("$C/dut.sv"); UARGS=("$C/dut.sv" --nobuiltin);;
 top) SARGS=(--top-module top "$C/dut.sv"); UARGS=("$C/dut.sv" --nobuiltin --top top);;
 xf) SARGS=(-I"$C" "$C/a.sv" "$C/b.sv"); UARGS=(-I"$C" "$C/a.sv" "$C/b.sv" --single-unit --nobuiltin);;
esac
timeout 300 "$SURELOG" -parse -nobuiltin -nocache "${SARGS[@]}" > sl.log 2>&1
[ -f slpp_all/surelog.uhdm ] || { echo "$1 SF"; exit 0; }
"$UHDM_DUMP" slpp_all/surelog.uhdm 2>/dev/null | sed 1d > g.dump
out=""
for b in pris pat; do
  [ $b = pris ] && BIN=$PRIS || BIN=$PAT
  rm -f $b.uhdm; timeout 300 env ${XENV:-} "$BIN" "${UARGS[@]}" -o $b.uhdm > $b.log 2>&1; rc=$?
  if [ $rc -ne 0 ] || [ ! -f $b.uhdm ]; then out="$out $b=RC$rc"; continue; fi
  "$UHDM_DUMP" $b.uhdm 2>/dev/null | sed 1d > $b.dump
  if "$UHDM_CMP" slpp_all/surelog.uhdm $b.uhdm > $b.cmp 2>&1; then
    if "$SC" slpp_all/surelog.uhdm $b.uhdm > $b.scmp 2>&1; then v=EQ; else v=SN; fi
  else v=NE; fi
  d=$(diff g.dump $b.dump | grep -c '^[<>]')
  out="$out $b=$v/$d"
done
cmp -s pris.dump pat.dump && same=same || same=moved
echo "$1$out $same"
