#!/bin/bash
# runp.sh <tag> <binary> [ENV=VAL]  : check_probe over S into /tmp/v11u506_p, snapshot dbs to $V/db_<tag>
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v506/env.sh || exit 1
tag=$1; bin=$2; shift 2; RE=${RE:-$V/S.re}
W=/tmp/v11u506_p; rm -rf $W; mkdir -p $W
env "$@" SLANG_UHDM=$bin python3 /tmp/wt_v11u506/scripts/check_probe.py --jobs 2 --workdir $W --filter "$(cat $RE)" --out $V/p_$tag.csv > $V/p_$tag.log 2>&1
rm -rf $V/db_$tag; mkdir -p $V/db_$tag; mv $W/*.uhdm $V/db_$tag/ 2>/dev/null; rm -rf $W
echo done $tag
