#!/usr/bin/env bash
# stages.sh <tag> <binary> [stages...]: whole-corpus stages under the shared lock; outputs in $S/st_<tag>/
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v512w/env.sh || exit 1
tag=$1; export SLANG_UHDM=$2; shift 2; export STRICT_CMP=$W/build/uhdm-strictcmp
o=$S/st_$tag; mkdir -p $o
for st in "$@"; do
  case $st in
    probe) flock /tmp/slang-uhdm-heavy.lock python3 $W/scripts/check_probe.py --jobs 2 --workdir /tmp/v11u512_$tag/probe --out $o/probe.csv > $o/probe.log 2>&1 ;;
    svtests) flock /tmp/slang-uhdm-heavy.lock python3 $M/scripts/check_svtests.py --jobs 2 --workdir /tmp/v11u512_$tag/svtests --out $o/svtests.csv --svtests $SVTESTS_ROOT > $o/svtests.log 2>&1 ;;
    uhdm2rtlil) flock /tmp/slang-uhdm-heavy.lock python3 $M/scripts/verify_golden.py --corpus uhdm2rtlil --mode both --jobs 2 --workdir /tmp/v11u512_$tag/uhdm2rtlil --out $o/uhdm2rtlil.csv > $o/uhdm2rtlil.log 2>&1 ;;
    surelog) flock /tmp/slang-uhdm-heavy.lock python3 $M/scripts/verify_golden.py --corpus surelog --mode both --jobs 2 --workdir /tmp/v11u512_$tag/surelog --out $o/surelog.csv --filter "$(cat $S/lists/surelog_rows.re)" > $o/surelog.log 2>&1 ;;
  esac
  echo "$st done rc=$?" >> $o/done.txt
done
echo ALL >> $o/done.txt
