. /tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v511/env.sh
export R11U511_TAGGEDTS_OFF=1 R11U511_ANYPAT_OFF=1 R11U511_TAGCONST_OFF=1 R11U511_PATVARNOBIND_OFF=1 R11U511_MATCHCOND_OFF=1 R11U511_COMPAND_OFF=1 R11U511_PATCASEITEMS_OFF=1 R11U511_TAGVALNAME_OFF=1 R11U511_CAPATCONST_OFF=1
ok=0; bad=0
for w in $S/sw/*/; do cd $w; rm -f nine.uhdm; timeout 300 $S/law_v4.bin dut.sv --nobuiltin -o nine.uhdm >/dev/null 2>&1; rm -f out.uhdm; timeout 300 $PRIS dut.sv --nobuiltin -o out.uhdm >/dev/null 2>&1; if cmp -s nine.uhdm out.uhdm; then ok=$((ok+1)); else bad=$((bad+1)); echo "NINE!=PRIS $w"; fi; done
echo nine_ok=$ok bad=$bad
