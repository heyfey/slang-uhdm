. ${S:?scratch dir}/env.sh
M=/home/heyfey/git-repos/slang-uhdm/scripts
run() { # tag bin envassign...
  tag=$1; bin=$2; shift 2; mkdir -p $S/id/$tag
  while read d; do n=$(echo $d | md5sum | cut -c1-10); w=$S/idrun/$n; mkdir -p $w; cp $d/dut.sv $w/; rm -f $w/o.uhdm
    (cd $w && env "$@" $bin dut.sv --single-unit --nobuiltin -o o.uhdm >/dev/null 2>&1); echo "$(md5sum < $w/o.uhdm 2>/dev/null | cut -c1-32) $d"; done < $S/idcases.txt > $S/id/$tag.md5
  rm -f /tmp/v509_u2rid/*/*/slang.uhdm 2>/dev/null
  env "$@" SLANG_UHDM=$bin python3 $M/verify_golden.py --corpus uhdm2rtlil --jobs 2 --workdir /tmp/v509_u2rid --filter "$(cat $S/u2r20.re)" --out $S/id/$tag.u2r.csv > /dev/null 2>&1
  (cd /tmp/v509_u2rid && find . -name slang.uhdm | sort | xargs md5sum) > $S/id/$tag.u2r.md5
}
run pris $S/pris.bin X=1
run pat $S/pat.bin X=1
run fix $S/fix.bin X=1
run off $S/fix.bin R11U509_OFF=1
run allsw $S/fix.bin R11U509_GENREGIONITEMS_OFF=1 R11U509_CASECALLSPAN_OFF=1 R11V509_NESTEDCALL_OFF=1
run regoff $S/fix.bin R11U509_GENREGIONITEMS_OFF=1
run caseoff $S/fix.bin R11U509_CASECALLSPAN_OFF=1
run nestoff $S/fix.bin R11V509_NESTEDCALL_OFF=1
run v509off $S/fix.bin R11V509_OFF=1
touch $S/id.done
