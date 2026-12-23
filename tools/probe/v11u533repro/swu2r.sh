#!/usr/bin/env bash
# swu2r.sh <bin> <tag> [VAR=1]: run 20 uhdm2rtlil rows (both modes) in one fixed workdir, md5 each slang.uhdm dump
. "${V533_ENV:?set V533_ENV to an env file exporting SURELOG UHDM_CMP UHDM_DUMP STRICT_CMP PRIS W}" || exit 1
BIN=$1; TAG=$2; shift 2; [ -x "$BIN" ] || exit 1
WD=/tmp/v11u533sw/u2r; rm -rf $WD; mkdir -p $WD $W/sw
F="^($(paste -sd'|' $W/sw_u2r.txt))\$"
( cd /home/heyfey/git-repos/slang-uhdm && env "$@" SLANG_UHDM=$BIN python3 scripts/verify_golden.py --corpus uhdm2rtlil --mode both --jobs 3 --workdir $WD --out $WD/out.csv --filter "$F" > $WD/log 2>&1 )
: > $W/sw/u2r_$TAG.md5
for f in $(find $WD -name slang.uhdm | sort); do echo "${f#$WD/} $("$UHDM_DUMP" $f 2>/dev/null | sed 1d | md5sum | cut -c1-32)" >> $W/sw/u2r_$TAG.md5; done
wc -l < $W/sw/u2r_$TAG.md5
