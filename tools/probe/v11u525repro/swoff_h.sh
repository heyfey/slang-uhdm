#!/bin/bash
V=/tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v525/v
. $V/env.sh || exit 1
M=/home/heyfey/git-repos/slang-uhdm
FIX=$1; PRIS=$2; OUT=$3; mkdir -p $OUT
SW="R11U525_PKGUNPWIRE_OFF R11U525_PKGALIASNOWIRE_OFF R11U525_GENPKGWIRE_OFF R11U525_GENSTRUCTUNBOUND_OFF R11U525_DEFVARKW_OFF R11U525_NETKWPA_OFF R11U525_TDCHAINTP_OFF R11U525_TDCHAINORDER_OFF R11U525_TDREFNAME_OFF R11U525_TDTPWRAP_OFF R11V525_PKGUNPVAR_OFF R11V525_PKGUNPKW_OFF R11V525_LATERDECL_OFF"
ALL=$(for s in $SW; do printf '%s=1 ' $s; done)
W=/tmp/v11u525_swh
one() { # tag envstr bin
  rm -rf $W/probe/*.uhdm
  env $2 SLANG_UHDM=$3 python3 $M/scripts/check_probe.py --jobs 3 --workdir $W/probe --filter "$(cat $V/rprobe.re)" --out $OUT/$1.probe.csv >/dev/null 2>&1
  env $2 SLANG_UHDM=$3 python3 $M/scripts/verify_golden.py --corpus uhdm2rtlil --mode both --jobs 3 --workdir $W/u2r --filter "$(cat $V/ru2r.re)" --out $OUT/$1.u2r.csv >/dev/null 2>&1
  (cd $W && { find probe -maxdepth 1 -name '*.uhdm' -newer $OUT/stamp.$1 -type f; find u2r -name slang.uhdm -newer $OUT/stamp.$1 -type f; } | sort | xargs md5sum) > $OUT/$1.md5
}
for c in pris law R11U525_OFF ALL $SW; do
  touch $OUT/stamp.$c
  case $c in pris) one pris "" $PRIS;; law) one law "" $FIX;; ALL) one ALL "$ALL" $FIX;; *) one $c "$c=1" $FIX;; esac
done
echo DONE > $OUT/DONE
