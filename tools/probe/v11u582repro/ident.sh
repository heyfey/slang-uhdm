#!/usr/bin/env bash
# ident.sh <outdir> <case dir> <pristine binary> <implementer binary> <verified binary>
# The switch-off identity of one case: R11U582_OFF and all four switches
# against the pristine binary, R11V582_FLOATLHS_OFF and R11V582_OFF against
# the implementer's binary (md5 of the databases).
c=$2; o=$1/$(basename "$c"); P=$3; I=$4; V=$5; mkdir -p "$o"
m(){ rm -f "$o/$1.uhdm"; env $2 "$3" "$c/dut.sv" --nobuiltin -o "$o/$1.uhdm" >/dev/null 2>&1; md5sum < "$o/$1.uhdm" | cut -c1-8; }
p=$(m p X=1 "$P"); i=$(m i X=1 "$I")
off=$(m off R11U582_OFF=1 "$V")
all=$(m all "R11U582_WHOLEREAL_OFF=1 R11U582_OVREAL_OFF=1 R11U582_CAWHOLEREAL_OFF=1 R11V582_FLOATLHS_OFF=1" "$V")
vf=$(m vf R11V582_FLOATLHS_OFF=1 "$V"); voff=$(m voff R11V582_OFF=1 "$V")
echo "$(basename "$c") OFF$([ $p = $off ] && echo = || echo !=)P ALL$([ $p = $all ] && echo = || echo !=)P FLOATOFF$([ $i = $vf ] && echo = || echo !=)I VOFF$([ $i = $voff ] && echo = || echo !=)I"
