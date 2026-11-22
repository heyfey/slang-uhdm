#!/usr/bin/env bash
# sw.sh <outroot> <list-of-case-dirs-file> : md5 of the output per switch config (probe argv)
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v512w/env.sh || exit 1
LAW=${LAW:-$W/build/slang-uhdm}
out=$1; list=$2; mkdir -p $out
CFGS=${CFGS:-"law: off:R11U512_OFF=1 offv:R11V512_OFF=1 iff:R11U512_IFFOP_OFF=1 ae:R11U512_ASGEXPR_OFF=1 ss:R11U512_STRUCTSIGNED_OFF=1 ik:R11U512_IDXKEYNAME_OFF=1 er:R11U512_ENUMRANGED_OFF=1 ex:R11U512_ENUMXZREPL_OFF=1 ux:R11U512_UNITXZWIDEN_OFF=1 cs:R11U512_CATSEL_OFF=1 vk:R11V512_TICKKEY_OFF=1 vs:R11V512_KEYSPACE_OFF=1 vc:R11V512_CATSELCONST_OFF=1 imp:"}
while read c; do
  [ -z "$c" ] && continue
  n=$(echo $c | sed 's#^.*/\(tests\|tools\)/probe/##; s#/#_#g')
  w=$out/$n; mkdir -p $w; cp $c/dut.sv $w/dut.sv; cd $w
  rm -f out.uhdm; timeout 300 $PRIS dut.sv --single-unit --nobuiltin -o out.uhdm >/dev/null 2>&1; line="$n pris=$(md5sum < out.uhdm 2>/dev/null | cut -c1-8)"
  rm -rf tr; mkdir tr
  for cf in $CFGS; do
    tag=${cf%%:*}; ev=${cf#*:}
    rm -f out.uhdm
    if [ "$tag" = imp ]; then timeout 300 $LAWBIN dut.sv --single-unit --nobuiltin -o out.uhdm >/dev/null 2>&1
    elif [ "$tag" = law ]; then R11U512_TRACE=$w/tr timeout 300 $LAW dut.sv --single-unit --nobuiltin -o out.uhdm >/dev/null 2>&1
    else env $ev timeout 300 $LAW dut.sv --single-unit --nobuiltin -o out.uhdm >/dev/null 2>&1; fi
    line="$line $tag=$(md5sum < out.uhdm 2>/dev/null | cut -c1-8)"
  done
  laws=$(cat tr/* 2>/dev/null | grep -o '§ [A-Za-z0-9]*512' | sed 's/§ //' | sort -u | tr '\n' ',')
  echo "$line laws=$laws"
done < $list
