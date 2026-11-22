#!/usr/bin/env bash
# run.sh <outdir> <case-dir>... : golden once, then each binary in BINS ("tag=path ...") with optional env ENVS per tag
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v511/env.sh || exit 1
out=$1; shift
mkdir -p $out
for c in "$@"; do
  n=$(echo $c | sed 's#.*/cases/##; s#/#_#g')
  w=$out/$n; mkdir -p $w; cp $c/dut.sv $w/dut.sv
  ( cd $w
    if [ ! -f g.dump ]; then
      timeout 300 $SURELOG -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 > sl.log 2>&1
      [ -f slpp_all/surelog.uhdm ] && $UHDM_DUMP slpp_all/surelog.uhdm 2>/dev/null | sed 1d > g.dump
    fi
    for bt in $BINS; do
      tag=${bt%%=*}; bin=${bt#*=}
      rm -f $tag.uhdm $tag.dump
      envv=$(eval echo \${ENV_$tag})
      env $envv timeout 300 $bin dut.sv --nobuiltin -o $tag.uhdm > $tag.log 2>&1; rc=$?
      if [ ! -f g.dump ]; then v="SL_FAIL"
      elif [ ! -f $tag.uhdm ]; then v="NO_UHDM rc=$rc"
      else
        $UHDM_DUMP $tag.uhdm 2>/dev/null | sed 1d > $tag.dump
        d=$(diff g.dump $tag.dump | grep -c '^[<>]')
        if $UHDM_CMP slpp_all/surelog.uhdm $tag.uhdm > $tag.cmp 2>&1; then cm=CMP_EQ; else cm=CMP_NE; fi
        v="$cm D$d rc=$rc"
      fi
      echo "$n $tag $v"
    done )
done
