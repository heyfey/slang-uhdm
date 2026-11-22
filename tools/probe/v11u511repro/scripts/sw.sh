#!/usr/bin/env bash
# sw.sh <outroot> <list-of-case-dirs-file> : md5 of the output per switch config
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v511/env.sh || exit 1
LAW=${LAW:-$S/law_v4.bin}
out=$1; list=$2; mkdir -p $out
CFGS="law: off:R11U511_OFF=1 offv:R11V511_OFF=1 ts:R11U511_TAGGEDTS_OFF=1 ap:R11U511_ANYPAT_OFF=1 tc:R11U511_TAGCONST_OFF=1 pv:R11U511_PATVARNOBIND_OFF=1 mc:R11U511_MATCHCOND_OFF=1 ca:R11U511_COMPAND_OFF=1 pc:R11U511_PATCASEITEMS_OFF=1 tn:R11U511_TAGVALNAME_OFF=1 cp:R11U511_CAPATCONST_OFF=1 vg:R11V511_GENCA_OFF=1 vt:R11V511_TAGVALPKG_OFF=1 vn:R11V511_NESTTAG_OFF=1 v2ref:"
while read c; do
  n=$(echo $c | sed 's#^.*/\(tests\|tools\)/probe/##; s#/#_#g')
  w=$out/$n; mkdir -p $w; cp $c/dut.sv $w/dut.sv; cd $w
  rm -f out.uhdm; timeout 300 $PRIS dut.sv --nobuiltin -o out.uhdm >/dev/null 2>&1; line="$n pris=$(md5sum < out.uhdm 2>/dev/null | cut -c1-8)"
  rm -rf tr; mkdir tr
  for cf in $CFGS; do
    tag=${cf%%:*}; ev=${cf#*:}
    rm -f out.uhdm
    if [ "$tag" = v2ref ]; then timeout 300 $S/law_v3.bin dut.sv --nobuiltin -o out.uhdm >/dev/null 2>&1
    elif [ "$tag" = law ]; then R11U511_TRACE=$w/tr timeout 300 $LAW dut.sv --nobuiltin -o out.uhdm >/dev/null 2>&1
    else env $ev timeout 300 $LAW dut.sv --nobuiltin -o out.uhdm >/dev/null 2>&1; fi
    line="$line $tag=$(md5sum < out.uhdm 2>/dev/null | cut -c1-8)"
  done
  laws=$(cat tr/* 2>/dev/null | grep -o '§ *[A-Za-z0-9]*511\|[A-Za-z]*511' | sed 's/§ *//' | sort -u | tr '\n' ',')
  echo "$line laws=$laws"
done < $list
