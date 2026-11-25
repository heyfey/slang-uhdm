#!/usr/bin/env bash
# swoff.sh <listfile of case dirs> <bin> <tag> [VAR=1 ...]: md5 of uhdm-dump per case -> $W/sw/<tag>.md5
. "${V533_ENV:?set V533_ENV to an env file exporting SURELOG UHDM_CMP UHDM_DUMP STRICT_CMP PRIS W}" || exit 1
L=$1; BIN=$2; TAG=$3; shift 3
[ -x "$BIN" ] || exit 1
mkdir -p $W/sw; out=$W/sw/$TAG.md5; : > $out
while read d; do
  [ -f "$d/dut.sv" ] || { echo "$d MISSING" >> $out; continue; }
  o=$W/sw/work.uhdm; rm -f $o
  ( cd "$d" && env "$@" "$BIN" dut.sv --single-unit --nobuiltin -o $o > /dev/null 2>&1 )
  if [ -f $o ]; then echo "$d $("$UHDM_DUMP" $o 2>/dev/null | sed 1d | md5sum | cut -c1-32)" >> $out; else echo "$d NOOUT" >> $out; fi
done < "$L"
