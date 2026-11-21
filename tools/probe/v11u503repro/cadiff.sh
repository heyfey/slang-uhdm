#!/usr/bin/env bash
# cadiff.sh <tagA> <tagB> <case-rel-under-attack>: golden vs <tagB> dump diff (and tagA vs tagB).
cd "$(dirname "$0")/../../.." || exit 9
D=/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
r=v11u503repro/attack/$3; f=${r//\//__}.uhdm
g=$(SURELOG=/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/build/bin/surelog python3 tools/probe/v11u503repro/gold.py $r)
$D $g | sed 1d > /tmp/v503_g.d; $D /tmp/v503_$2/$f | sed 1d > /tmp/v503_b.d
echo "== $3 golden vs $2"; diff /tmp/v503_g.d /tmp/v503_b.d | head -${N:-40}
if [ -n "$1" ] && [ "$1" != - ]; then $D /tmp/v503_$1/$f | sed 1d > /tmp/v503_a.d; echo "== $1 vs $2"; diff /tmp/v503_a.d /tmp/v503_b.d | head -${N:-40}; fi
