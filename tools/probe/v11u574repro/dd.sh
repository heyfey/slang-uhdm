#!/usr/bin/env bash
# dd.sh <judge case workdir> — uhdm-dump lines differing from golden's dump,
# pristine (P) and patched (N), in file order and sorted.
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
D=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
w=$1
$D $w/slpp_all/surelog.uhdm 2>/dev/null | sed 1d > $w/g.dump
for t in P N; do $D $w/$t.uhdm 2>/dev/null | sed 1d > $w/$t.dump; done
gp=$(diff $w/g.dump $w/P.dump | grep -c '^[<>]'); gn=$(diff $w/g.dump $w/N.dump | grep -c '^[<>]')
gps=$(diff <(sort $w/g.dump) <(sort $w/P.dump) | grep -c '^[<>]'); gns=$(diff <(sort $w/g.dump) <(sort $w/N.dump) | grep -c '^[<>]')
echo "$(basename $w) G-P=$gp G-N=$gn sorted G-P=$gps G-N=$gns"
