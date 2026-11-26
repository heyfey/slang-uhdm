#!/usr/bin/env bash
# grid.sh OUT TAG BIN CASE_DIR...: Surelog (-parse -nobuiltin -nocache) once per case under
# OUT/gold/<grp>_<case>, BIN under OUT/run/<TAG>/<grp>_<case>; prints
# "case cmp strict md5(db) last-strict-line".  Needs SURELOG, UHDM_CMP, UHDM_DUMP, STRICT_CMP.
# Run it under the heavy lock.  Switches (R11U541_*_OFF) pass through the environment.
set -u
OUT=$1; TAG=$2; BIN=$3; shift 3
[ -x "$BIN" ] && [ -x "$UHDM_CMP" ] && [ -x "$UHDM_DUMP" ] && [ -x "$STRICT_CMP" ] || { echo "tools missing"; exit 2; }
for c in "$@"; do
  c=${c%/}; n=$(basename "$(dirname "$c")")_$(basename "$c"); gw=$OUT/gold/$n; w=$OUT/run/$TAG/$n; mkdir -p "$gw" "$w"
  if [ ! -f "$gw/slpp_all/surelog.uhdm" ]; then
    (cd "$gw" && "$SURELOG" -parse -nobuiltin -nocache "$(realpath "$OLDPWD/$c/dut.sv")" > surelog.log 2>&1)
    "$UHDM_DUMP" "$gw/slpp_all/surelog.uhdm" > "$gw/golden.dump" 2>&1
  fi
  rm -f "$w/slang.uhdm"
  "$BIN" "$c/dut.sv" --nobuiltin -o "$w/slang.uhdm" > "$w/slang.log" 2>&1 || { echo "$n RC$?"; continue; }
  "$UHDM_DUMP" "$w/slang.uhdm" > "$w/ours.dump" 2>&1
  "$UHDM_CMP" "$gw/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/cmp.log" 2>&1 && cm=EQ || cm=NE
  "$STRICT_CMP" "$gw/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1 && sc=EQ || sc=NE
  echo "$n $cm $sc $(md5sum < "$w/slang.uhdm" | cut -c1-8) $(tail -n 1 "$w/strict.log" | cut -c1-70)"
done
