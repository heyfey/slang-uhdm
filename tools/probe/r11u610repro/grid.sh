#!/bin/bash
# grid.sh <repo> <bin> <outdir> <case dir>...   (case dir holds dut.sv)
# per case: verdicts (cmp, strict) and every reference whose target differs (A golden, B ours),
# and with GRID_ALL=1 every golden reference with its target.
R=$1; B=$2; O=$3; shift 3
for c in "$@"; do
  n=$(basename "$c")
  w=$O/$n; rm -rf $w; mkdir -p $w
  v=$(SLANG_UHDM=$B WORK=$w $R/scripts/converge.sh $c/dut.sv $GRID_ARGS 2>&1 | grep -E 'PASS_CMP|CMP_FAIL|FAIL' | tr '\n' ' ')
  s=$($R/build/uhdm-strictcmp --dump-a $w/a.txt --dump-b $w/b.txt $w/slpp_all/surelog.uhdm $w/slang.uhdm 2>/dev/null | tail -1)
  echo "== $n | $v| $s"
  [ -f $w/a.txt ] || { $R/build/uhdm-strictcmp --dump-a $w/a.txt --dump-b $w/g2.txt $w/slpp_all/surelog.uhdm $w/slpp_all/surelog.uhdm >/dev/null 2>&1; rm -f $w/b.txt; echo "   (golden only)"; }
  python3 - $w/a.txt $w/b.txt <<'PY'
import sys, os
def refs(f):
    out=[]
    for l in open(f):
        t=l.rstrip('\n').split('\t')
        if len(t)>5 and t[-1] and t[1] in ('ref_obj','bit_select','part_select','indexed_part_select','ref_var','ref_module','var_select'):
            out.append((t[1],t[2],t[4],t[6]+':'+t[7],t[-1]))
    return out
a=refs(sys.argv[1]); b=refs(sys.argv[2]) if os.path.exists(sys.argv[2]) else []
allm=os.environ.get('GRID_ALL')
if not b:
    for x in a:
        if x[4] != '-': print('   gold %s %s %s  %s' % (x[0],x[2],x[3],x[4]))
elif len(a)!=len(b): print('   COUNT', len(a), len(b))
for x,y in zip(a,b):
    if x!=y: print('   DIFF %s %s %s  A=%s  B=%s' % (x[0],x[2],x[3],x[4],y[4]))
    elif allm and x[4] != '-': print('   same %s %s %s  %s' % (x[0],x[2],x[3],x[4]))
PY
done
