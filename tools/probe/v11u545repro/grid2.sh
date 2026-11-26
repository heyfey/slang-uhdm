#!/usr/bin/env bash
# grid2.sh OUT CASE_DIR... : golden once, then $PRIS and $PAT; prints case pris_cmp/strict pat_cmp/strict first-strict-line
set -u
OUT=$1; shift
for c in "$@"; do
  c=$(realpath "${c%/}"); n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  if [ ! -f "$w/slpp_all/surelog.uhdm" ] || [ "$c/dut.sv" -nt "$w/slpp_all/surelog.uhdm" ]; then
    rm -rf "$w/slpp_all"
    (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1)
    "$UHDM_DUMP" "$w/slpp_all/surelog.uhdm" 2>&1 | sed 1d > "$w/golden.dump"
  fi
  [ -f "$w/slpp_all/surelog.uhdm" ] || { echo "$n NOGOLDEN"; continue; }
  line="$n"
  for tag in pris pat; do
    B=$PRIS; [ $tag = pat ] && B=$PAT
    rm -f "$w/$tag.uhdm"; "$B" "$c/dut.sv" --nobuiltin -o "$w/$tag.uhdm" > "$w/$tag.log" 2>&1 || { line="$line $tag:RC"; continue; }
    "$UHDM_DUMP" "$w/$tag.uhdm" 2>&1 | sed 1d > "$w/$tag.dump"
    "$UHDM_CMP" "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" > "$w/$tag.cmp" 2>&1 && cm=EQ || cm=NE
    "$STRICT_CMP" --max 0 "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" > "$w/$tag.strict" 2>&1 && sc=EQ || sc=NE
    line="$line $tag=$cm/$sc"
  done
  cmp -s "$w/pris.uhdm" "$w/pat.uhdm" && line="$line same" || line="$line diff"
  echo "$line"
done
