# both.sh TAG case-names... : grid on pris and pat, no-top and TOP=top
. ${S:?scratch dir}/env.sh
T=$1; shift; L=""; for c in "$@"; do L="$L $S/att/$c"; done
for b in ${BINS:-pris pat}; do
  bash $S/tools/grid.sh $S/$b.bin $S/out/att_$b $L > $S/${T}_$b.txt 2>&1
  TOP=top bash $S/tools/grid.sh $S/$b.bin $S/out/attT_$b $L > $S/${T}T_$b.txt 2>&1
done
