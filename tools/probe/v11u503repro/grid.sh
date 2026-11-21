#!/usr/bin/env bash
# grid.sh <tag> <binary> [filter]: check_probe over the attack cases into /tmp/v503_<tag>.
cd "$(dirname "$0")/../../.." || exit 9
export SURELOG=${SURELOG:-/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/build/bin/surelog}
export UHDM_CMP=${UHDM_CMP:-/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp}
export STRICT_CMP=${STRICT_CMP:-/home/heyfey/git-repos/slang-uhdm/build/uhdm-strictcmp}
[ -x "$UHDM_CMP" ] || { echo "no uhdm-cmp"; exit 9; }
rm -rf /tmp/v503_$1
SLANG_UHDM=$2 python3 scripts/check_probe.py --jobs ${JOBS:-1} --filter "${3:-^v11u503repro/attack/}" --workdir /tmp/v503_$1 --out /tmp/v503_$1.csv | tail -2
