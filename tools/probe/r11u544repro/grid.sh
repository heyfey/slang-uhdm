#!/usr/bin/env bash
# grid.sh BIN OUT CASE_DIR...: Surelog (-parse -nobuiltin -nocache, as scripts/converge.sh)
# and BIN on each CASE_DIR/dut.sv; prints "case cmp strict" (EQ/NE) and keeps both dumps
# under OUT/<grid>_<case>/.  Needs SURELOG, UHDM_CMP, UHDM_DUMP, STRICT_CMP.  Run it
# under the heavy lock.  slang-uhdm -o does not truncate: the output is deleted first.
set -u
BIN=$1; OUT=$2; shift 2
[ -x "$BIN" ] && [ -x "$UHDM_CMP" ] && [ -x "$UHDM_DUMP" ] && [ -x "$STRICT_CMP" ] || { echo "tools missing"; exit 2; }
for c in "$@"; do
  c=${c%/}; n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  if [ ! -f "$w/slpp_all/surelog.uhdm" ]; then
    (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$(realpath "$OLDPWD/$c/dut.sv")" > surelog.log 2>&1)
    "$UHDM_DUMP" "$w/slpp_all/surelog.uhdm" > "$w/golden.dump" 2>&1
  fi
  rm -f "$w/slang.uhdm"
  "$BIN" "$c/dut.sv" --nobuiltin -o "$w/slang.uhdm" > "$w/slang.log" 2>&1 || { echo "$n RC$?"; continue; }
  "$UHDM_DUMP" "$w/slang.uhdm" > "$w/ours.dump" 2>&1
  "$UHDM_CMP" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/cmp.log" 2>&1 && cm=EQ || cm=NE
  "$STRICT_CMP" --max 0 "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1 && sc=EQ || sc=NE
  echo "$n $cm $sc"
done
