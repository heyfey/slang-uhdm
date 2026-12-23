#!/bin/bash
# mfrun.sh <dir> <bin> <tag>: multi-file golden vs ours, uhdm-cmp + strictcmp
export SURELOG=${SURELOG:?} UHDM_CMP=${UHDM_CMP:?} STRICT_CMP=${STRICT_CMP:?}
d=$1; b=$2; t=$3; cd $d; files=$(ls *.sv | sort)
if [ ! -f g/slpp_all/surelog.uhdm ]; then mkdir -p g; (cd g; $SURELOG -parse -nobuiltin -nocache -sv $(for f in $files; do echo ../$f; done) -mt 0 -mp 0 > sl.log 2>&1); fi
rm -f o.$t.uhdm; $b $files --single-unit --nobuiltin -o o.$t.uhdm > su.$t.log 2>&1 || echo "SLANG rc=$?"
c=$($UHDM_CMP g/slpp_all/surelog.uhdm o.$t.uhdm > cmp.$t.log 2>&1 && echo CMP_EQUAL || echo CMP_NOTEQUAL)
s=$($STRICT_CMP --max 0 g/slpp_all/surelog.uhdm o.$t.uhdm > strict.$t.log 2>&1 && echo STRICT_EQUAL || echo "STRICT_NE $(head -c 200 strict.$t.log | tr '\n' ' ')")
echo "$(basename $d) $t $c $s"
