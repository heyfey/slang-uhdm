#!/bin/bash
# grid.sh <mode d|e|n> <base binary> <new binary> <cell dir>...: golden (Surelog,
# cached in the cell as g_<mode>.uhdm), base P and new N databases; prints
# uhdm-cmp / uhdm-strictcmp verdicts, whether N's bytes moved from P, and with
# IDLIST=<object lister> set, the count of object keys N has more of than both
# golden and P (tools/probe/v11u608repro/bin/idnew.py).  Work files go into each
# cell: run it on a copy.  d = default (-parse), e = -elabuhdm, n = -elabuhdm
# --disable-feature=parametersubstitution (the cells of cases/NS).
W=$(cd "$(dirname "$0")/../../.." && pwd)
SL=$W/third_party/Surelog/build/bin/surelog
C=$W/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
S=$W/build/uhdm-strictcmp
m=$1; P=$(realpath "$2"); N=$(realpath "$3"); shift 3
case $m in d) sf=""; of="";; e) sf="-elabuhdm"; of="--elabuhdm";;
  n) sf="-elabuhdm --disable-feature=parametersubstitution"; of="--elabuhdm --disable-feature=parametersubstitution";; esac
for c in "$@"; do c=$(realpath "$c"); cd "$c" || continue
  g=g_$m.uhdm
  if [ ! -f $g ]; then rm -rf gw; mkdir gw; (cd gw && "$SL" -parse -nobuiltin -nocache $sf ../dut.sv > ../sl_$m.log 2>&1)
    [ -f gw/slpp_all/surelog.uhdm ] && cp gw/slpp_all/surelog.uhdm $g; rm -rf gw; fi
  line="$(basename "$c") [$m]"
  for t in P N; do b=$P; [ $t = N ] && b=$N
    "$b" dut.sv --nobuiltin $of -o ${t}_$m.uhdm > ${t}_$m.log 2>&1
    [ -f ${t}_$m.uhdm ] && [ -f $g ] || { line="$line $t=NODB"; continue; }
    "$C" $g ${t}_$m.uhdm >/dev/null 2>&1 && cv=cmpEQ || cv=cmpNE
    line="$line $t=$cv/$("$S" $g ${t}_$m.uhdm 2>&1 | tail -1 | awk '{print $1}')"
  done
  cmp -s P_$m.uhdm N_$m.uhdm && line="$line same" || line="$line moved"
  [ -n "$IDLIST" ] && line="$line idnew=$(python3 "$W/tools/probe/v11u608repro/bin/idnew.py" $g P_$m.uhdm N_$m.uhdm | wc -l)"
  echo "$line"
done
