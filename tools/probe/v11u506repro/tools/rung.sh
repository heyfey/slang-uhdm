#!/bin/bash
# rung.sh <tag> <binary> <corpus> <namesfile> [ENV=VAL]
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v506/env.sh || exit 1
tag=$1; bin=$2; corpus=$3; nf=$4; shift 4
RE="^($(paste -sd'|' $nf))\$"
W=/tmp/v11u506_g; rm -rf $W; mkdir -p $W
env "$@" SLANG_UHDM=$bin python3 /home/heyfey/git-repos/slang-uhdm/scripts/verify_golden.py --corpus $corpus --mode both --jobs 2 --workdir $W --filter "$RE" --out $V/g_$tag.csv > $V/g_$tag.log 2>&1
rm -rf $V/gdb_$tag; mkdir -p $V/gdb_$tag
( cd $W && find . -name slang.uhdm | while read f; do d=$(dirname $f | tr / _); cp $f $V/gdb_$tag/$d.uhdm; done )
rm -rf $W; echo done $tag
