#!/bin/bash
# swoff.sh BIN PRIS OUTCSV : md5 of each grid case db under each switch config vs pristine and vs law
V=/tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v525/v
BIN=$1; PRIS=$2; OUT=$3
SW="R11U525_PKGUNPWIRE_OFF R11U525_PKGALIASNOWIRE_OFF R11U525_GENPKGWIRE_OFF R11U525_GENSTRUCTUNBOUND_OFF R11U525_DEFVARKW_OFF R11U525_NETKWPA_OFF R11U525_TDCHAINTP_OFF R11U525_TDCHAINORDER_OFF R11U525_TDREFNAME_OFF R11U525_TDTPWRAP_OFF R11V525_PKGUNPVAR_OFF R11V525_PKGUNPKW_OFF R11V525_LATERDECL_OFF"
ALL=$(for s in $SW; do printf '%s=1 ' $s; done)
run() { # cfg envstring bin case
  local d=$4; local o=$V/swrun/out.uhdm; rm -f $o
  (cd $d && env $2 $3 dut.sv --single-unit --nobuiltin -o $o >/dev/null 2>&1); [ -f $o ] && md5sum < $o | cut -c1-32 || echo NONE
}
mkdir -p $V/swrun; echo "case,cfg,eqpris,eqlaw" > $OUT
for d in $(find $V/atk $V/atk2 $V/atk3 $V/impl -name dut.sv -printf '%h\n' | sort); do
  p=$(run pris "" $PRIS $d); l=$(run law "" $BIN $d)
  for c in R11U525_OFF R11V525_OFF $SW ALL; do
    if [ $c = ALL ]; then e="$ALL"; else e="$c=1"; fi
    m=$(run $c "$e" $BIN $d)
    echo "${d#$V/},$c,$([ $m = $p ] && echo 1 || echo 0),$([ $m = $l ] && echo 1 || echo 0)" >> $OUT
  done
done
