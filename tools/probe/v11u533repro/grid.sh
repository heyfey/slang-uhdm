#!/usr/bin/env bash
# grid.sh <casesdir> <outcsv> : for each <casesdir>/**/dut.sv: golden, pristine, patched; cmp, strict, dump-diff lines
. "${V533_ENV:?set V533_ENV to an env file exporting SURELOG UHDM_CMP UHDM_DUMP STRICT_CMP PRIS W}" || exit 1
CD=$(realpath "$1"); OUT=$2; PAT=${PATCHED:-/tmp/wt_v11u533/build/slang-uhdm}
[ -x "$PAT" ] && [ -x "$PRIS" ] || { echo BIN_BAD; exit 1; }
: > "$OUT"
for f in $(find "$CD" -name dut.sv | sort); do
  d=$(dirname "$f"); rel=${d#$CD/}
  wd=$W/gw/$rel; rm -rf "$wd"; mkdir -p "$wd"; cp "$f" "$wd/dut.sv"; cd "$wd"
  timeout 120 "$SURELOG" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 >sl.log 2>&1
  G=$wd/slpp_all/surelog.uhdm
  if [ ! -f "$G" ]; then echo "$rel,SURELOG_FAIL" >> "$OUT"; continue; fi
  "$UHDM_DUMP" "$G" 2>/dev/null | sed 1d > g.dump
  row="$rel"
  for b in P:$PRIS N:$PAT; do
    t=${b%%:*}; bin=${b#*:}
    timeout 120 "$bin" dut.sv --single-unit --nobuiltin -o $t.uhdm > $t.log 2>&1
    if [ ! -f $t.uhdm ]; then row="$row,$t:FAIL($?)"; continue; fi
    "$UHDM_DUMP" $t.uhdm 2>/dev/null | sed 1d > $t.dump
    n=$(diff g.dump $t.dump | grep -c '^[<>]')
    if "$UHDM_CMP" "$G" $t.uhdm > $t.cmp 2>&1; then c=CE; else c=NE; fi
    if [ $c = CE ]; then "$STRICT_CMP" --max 0 "$G" $t.uhdm > $t.strict 2>&1; grep -q "^STRICT_EQUAL " $t.strict && s=SE || s=SNE; else s=-; fi
    row="$row,$t:$c/$s/$n"
  done
  m=$(md5sum P.dump N.dump 2>/dev/null | awk '{print $1}' | uniq | wc -l)
  [ "$m" = 1 ] && row="$row,same" || row="$row,moved"
  echo "$row" >> "$OUT"
done
cat "$OUT"
