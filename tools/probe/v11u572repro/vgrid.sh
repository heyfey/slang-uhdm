#!/usr/bin/env bash
# vgrid.sh <workdir> <case dir>...   env PRIS (pristine), PAT (implementer), optional FIX (verified) binaries
# per case: surelog once, then pristine and patched; prints cmp/strict per binary and md5 equality
set -u
ROOT=${ROOT:-$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)}
S=$ROOT/third_party/Surelog
UB=$S/build/third_party/UHDM/bin
WD=$1; shift
for c in "$@"; do
  n=$(basename "$c"); w=$(realpath -m $WD/$n); rm -rf "$w"; mkdir -p "$w"; SV=$(realpath $c/dut.sv)
  (cd "$w" && "$S/build/bin/surelog" -parse -nobuiltin -nocache "$SV" >surelog.log 2>&1)
  G=$w/slpp_all/surelog.uhdm
  if [ ! -f "$G" ]; then echo "$n SURELOG_FAIL"; continue; fi
  out="$n"
  for tag in pri pat ${FIX:+fix}; do
    B=$PRIS; [ $tag = pat ] && B=$PAT; [ $tag = fix ] && B=$FIX
    "$B" "$SV" --nobuiltin -o $w/$tag.uhdm >$w/$tag.log 2>&1; rc=$?
    if [ ! -f $w/$tag.uhdm ]; then out="$out $tag:rc$rc"; continue; fi
    "$UB/uhdm-cmp" $G $w/$tag.uhdm >$w/$tag.cmp 2>&1; cr=$?
    st=$("$ROOT/build/uhdm-strictcmp" $G $w/$tag.uhdm 2>&1 | tail -n1)
    [ $cr = 0 ] && cv=EQ || cv=NE
    out="$out $tag:$cv/$(echo $st | awk '{print $1}')"
  done
  if cmp -s $w/pri.uhdm $w/pat.uhdm; then out="$out SAME"; else out="$out DIFF"; fi
  if [ -n "${FIX:-}" ]; then if cmp -s $w/pri.uhdm $w/fix.uhdm; then out="$out fix=PRI"; elif cmp -s $w/pat.uhdm $w/fix.uhdm; then out="$out fix=PAT"; else out="$out fix=NEW"; fi; fi
  echo "$out"
done
