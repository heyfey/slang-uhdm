#!/usr/bin/env bash
# run_grid.sh <outroot> <case dir>...  -- Surelog v1.94 golden once per case, then every
# binary of BINS ("tag=path tag=path"; ENVX: environment for them), uhdm-dump and
# uhdm-cmp of each.  Then: TAGS="p v" python3 flags.py <outroot>/*/* reads vpiAutomatic per
# variable object (type, full name) in every view, golden against each tag.
set -u
OUT=$1; shift
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
export SL UB OUT
for c in "$@"; do realpath "$c"; done | xargs -P 2 -I{} bash -c '
  c={}; n=$(basename $(dirname $c))/$(basename $c); w=$OUT/$n; mkdir -p $w; cd $w
  if [ ! -f g.dump ]; then $SL -parse -nobuiltin -nocache $c/dut.sv >sl.log 2>&1
    [ -f slpp_all/surelog.uhdm ] && $UB/uhdm-dump slpp_all/surelog.uhdm 2>/dev/null | sed 1d > g.dump; fi
  for tb in $BINS; do t=${tb%%=*}; b=${tb#*=}
    env ${ENVX:-} $b $c/dut.sv --nobuiltin -o $t.uhdm >$t.log 2>&1
    $UB/uhdm-dump $t.uhdm 2>/dev/null | sed 1d > $t.dump
    [ -f slpp_all/surelog.uhdm ] && { $UB/uhdm-cmp slpp_all/surelog.uhdm $t.uhdm >$t.cmp 2>&1; echo $? > $t.cmprc; }
  done'
