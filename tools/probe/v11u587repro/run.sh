#!/usr/bin/env bash
# run.sh <casedir...>: golden, pristine (P), patched (N); strict verdicts and record dumps
WT=${WT:?}; P=${P:?}; N=${N:?}; OUT=${OUT:?}; SC=${SC:?}
SL=$WT/third_party/Surelog/build/bin/surelog
for c in "$@"; do
  c=$(realpath $c); name=$(echo ${c#*/cases/} | tr / _)
  W=$OUT/$name; rm -rf $W; mkdir -p $W; cd $W
  $SL -parse -nobuiltin -nocache $c/dut.sv > surelog.log 2>&1
  [ -f slpp_all/surelog.uhdm ] || { echo "$name SURELOG_FAIL"; continue; }
  $P $c/dut.sv --nobuiltin -o p.uhdm > p.log 2>&1; rp=$?
  $N $c/dut.sv --nobuiltin -o n.uhdm > n.log 2>&1; rn=$?
  [ -f p.uhdm -a -f n.uhdm ] || { echo "$name SLANG_FAIL p=$rp n=$rn"; continue; }
  sp=$($WT/build/uhdm-strictcmp slpp_all/surelog.uhdm p.uhdm 2>&1 | tail -n1)
  sn=$($WT/build/uhdm-strictcmp slpp_all/surelog.uhdm n.uhdm 2>&1 | tail -n1)
  NOSTAGE1=1 $SC --dump-a ga.txt --dump-b pb.txt slpp_all/surelog.uhdm p.uhdm > scp.out 2>&1
  NOSTAGE1=1 $SC --dump-a ga.txt --dump-b nb.txt slpp_all/surelog.uhdm n.uhdm > scn.out 2>&1
  same=$(cmp -s p.uhdm n.uhdm && echo BYTES_SAME || (cmp -s pb.txt nb.txt && echo REC_SAME || echo REC_DIFF))
  dgp=$(diff ga.txt pb.txt | grep -c '^[<>]'); dgn=$(diff ga.txt nb.txt | grep -c '^[<>]')
  printf '%-40s %-9s | P: %-40s | N: %-40s | recdiff %s -> %s\n' "$name" "$same" "$sp" "$sn" "$dgp" "$dgn"
done
