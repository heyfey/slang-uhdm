#!/bin/bash
# cell.sh <celldir> <tag=binary[:ENV=1,...]>...: golden (once), each binary's db, verdicts
W=${REPO:-$(cd "$(dirname "$(readlink -f "$0")")/../../../.." && pwd)}
SL=$W/third_party/Surelog/build/bin/surelog
S=$W/build/uhdm-strictcmp
d=$(realpath $1); shift; cd $d
if [ ! -f golden.uhdm ] && [ ! -f golden.none ]; then
  mkdir -p gw; (cd gw && timeout 300 $SL -parse -nobuiltin -nocache ../dut.sv > ../surelog.log 2>&1)
  if [ -f gw/slpp_all/surelog.uhdm ]; then cp gw/slpp_all/surelog.uhdm golden.uhdm; else touch golden.none; fi; rm -rf gw
fi
line="$(basename $d):"
for spec in "$@"; do
  tag=${spec%%=*}; rest=${spec#*=}; bin=${rest%%:*}; envs=""; [[ $rest == *:* ]] && envs=$(echo ${rest#*:} | tr ',' ' ')
  rm -f $tag.uhdm; env $envs $bin dut.sv --nobuiltin -o $tag.uhdm > $tag.log 2>&1
  if [ ! -f $tag.uhdm ]; then line="$line $tag=NODB"; continue; fi
  if [ -f golden.uhdm ]; then v=$($S golden.uhdm $tag.uhdm 2>&1 | tail -1 | awk '{print $1}'); else v=NOGOLD; fi
  line="$line $tag=$v"
done
echo "$line"
