#!/usr/bin/env bash
# rd.sh <case-rel> [pristine-workdir patched-workdir]: golden dump vs both outputs (file paths masked): diff line counts; SHOW=N prints the patched diff head, SHOWP=N the pristine one
. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v512w/env.sh || exit 1
c=$1; PW=${2:-/tmp/v11u512_g_pris}; QW=${3:-/tmp/v11u512_g_pat}
n=$(echo $c | sed 's#/#__#g'); g=$S/gd/$n; mkdir -p $g; cp $W/tests/probe/$c/dut.sv $g/ 2>/dev/null || cp $W/tools/probe/$c/dut.sv $g/
cd $g; [ -f g.dump ] || { timeout 300 $SURELOG -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 > sl.log 2>&1; $UHDM_DUMP slpp_all/surelog.uhdm 2>/dev/null | sed 1d | sed 's|file:[^,]*dut.sv|file:F|' > g.dump; }
$UHDM_DUMP $PW/$n.uhdm 2>/dev/null | sed 1d | sed 's|file:[^,]*dut.sv|file:F|' > p.dump
$UHDM_DUMP $QW/$n.uhdm 2>/dev/null | sed 1d | sed 's|file:[^,]*dut.sv|file:F|' > q.dump
echo "$c pris=$(diff g.dump p.dump | grep -c '^[<>]') pat=$(diff g.dump q.dump | grep -c '^[<>]') pris_vs_pat=$(diff p.dump q.dump | grep -c '^[<>]')"
[ -n "$SHOWP" ] && diff g.dump p.dump | head -${SHOWP}
[ -n "$SHOW" ] && diff g.dump q.dump | head -${SHOW}
true
