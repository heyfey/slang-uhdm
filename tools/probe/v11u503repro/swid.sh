#!/usr/bin/env bash
# swid.sh <listfile of case dirs with dut.sv> <outA-dir> <binA> <envA> <outB-dir> <binB> <envB>
# Runs both (envX = "VAR=1" or "-"), prints the count of byte-different databases.
L=$1; A=$2; BA=$3; EA=$4; B=$5; BB=$6; EB=$7
rm -rf "$A" "$B"; mkdir -p "$A" "$B"; n=0; d=0
while read -r dir; do
  k=$(echo "$dir" | md5sum | cut -c1-12)
  ( cd "$dir" && if [ "$EA" = - ]; then "$BA" dut.sv --single-unit --nobuiltin -o "$A/$k.uhdm"; else env "$EA" "$BA" dut.sv --single-unit --nobuiltin -o "$A/$k.uhdm"; fi ) >/dev/null 2>&1
  ( cd "$dir" && if [ "$EB" = - ]; then "$BB" dut.sv --single-unit --nobuiltin -o "$B/$k.uhdm"; else env "$EB" "$BB" dut.sv --single-unit --nobuiltin -o "$B/$k.uhdm"; fi ) >/dev/null 2>&1
  n=$((n+1)); cmp -s "$A/$k.uhdm" "$B/$k.uhdm" || { d=$((d+1)); echo "DIFF $dir"; }
done < "$L"
echo "files=$n differ=$d"
