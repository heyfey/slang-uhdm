#!/usr/bin/env bash
# grid2.sh OUT CASE...: golden once; PRIS and PATCH (=$PATCHBIN or $SLANG_UHDM); prints case pris(cmp/strict) patched(cmp/strict) first-diff
set -u
OUT=$1; shift
P2=${PATCHBIN:-$SLANG_UHDM}
for c in "$@"; do
  c=$(realpath "${c%/}"); n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  if [ ! -f "$w/slpp_all/surelog.uhdm" ] || [ "$c/dut.sv" -nt "$w/slpp_all/surelog.uhdm" ]; then
    rm -rf "$w/slpp_all"
    (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1)
    [ -f "$w/slpp_all/surelog.uhdm" ] || { echo "$n SURELOG_FAIL"; continue; }
    "$UHDM_DUMP" "$w/slpp_all/surelog.uhdm" 2>&1 | sed 1d > "$w/golden.dump"
  fi
  res=""
  for tag in pris pat; do
    B=$PRIS; [ $tag = pat ] && B=$P2
    rm -f "$w/$tag.uhdm"
    "$B" "$c/dut.sv" --nobuiltin -o "$w/$tag.uhdm" > "$w/$tag.log" 2>&1 || { res="$res $tag=RC$?"; continue; }
    "$UHDM_DUMP" "$w/$tag.uhdm" 2>&1 | sed 1d > "$w/$tag.dump"
    "$UHDM_CMP" "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" > "$w/$tag.cmp" 2>&1 && cm=EQ || cm=NE
    "$STRICT_CMP" --max 0 "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" > "$w/$tag.strict" 2>&1 && sc=EQ || sc=NE
    res="$res $tag=$cm/$sc"
  done
  same=$(cmp -s "$w/pris.uhdm" "$w/pat.uhdm" && echo SAME || echo DIFF)
  echo "$n$res $same | $(tail -n 2 "$w/pat.strict" | head -n 1 | cut -c1-150)"
done
