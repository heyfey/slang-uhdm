#!/usr/bin/env bash
# grid.sh OUT CASE_DIR... (env PRIS, NEW, SURELOG, UHDM_CMP, UHDM_DUMP, STRICT_CMP): golden once; pristine (P), patched (N), patched+R11U553_SELBIN_OFF (S), patched+R11U553_OFF (O)
# prints case P:cmp/strict N:cmp/strict S==P? O==P? first strict line of N
: "${SURELOG:?}" "${UHDM_CMP:?}" "${UHDM_DUMP:?}" "${STRICT_CMP:?}" "${PRIS:?pristine binary}" "${NEW:?patched binary}"

OUT=$1; shift
for c in "$@"; do
  c=$(realpath "${c%/}"); n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  if [ ! -f "$w/slpp_all/surelog.uhdm" ] || [ "$c/dut.sv" -nt "$w/slpp_all/surelog.uhdm" ]; then
    rm -rf "$w/slpp_all"; (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1)
    "$UHDM_DUMP" "$w/slpp_all/surelog.uhdm" 2>&1 | sed 1d > "$w/golden.dump"
  fi
  line="$n"
  for v in P N S O; do
    case $v in P) B=$PRIS; E=;; N) B=$NEW; E=;; S) B=$NEW; E=R11U553_SELBIN_OFF=1;; O) B=$NEW; E=R11U553_OFF=1;; esac
    rm -f "$w/$v.uhdm"; env $E "$B" "$c/dut.sv" --nobuiltin -o "$w/$v.uhdm" > "$w/$v.log" 2>&1 || { line="$line $v:RC"; continue; }
    if [ $v = P ] || [ $v = N ]; then
      "$UHDM_DUMP" "$w/$v.uhdm" 2>&1 | sed 1d > "$w/$v.dump"
      "$UHDM_CMP" "$w/slpp_all/surelog.uhdm" "$w/$v.uhdm" > "$w/$v.cmp" 2>&1 && cm=EQ || cm=NE
      "$STRICT_CMP" --max 0 "$w/slpp_all/surelog.uhdm" "$w/$v.uhdm" > "$w/$v.strict" 2>&1 && sc=EQ || sc=NE
      line="$line $v:$cm/$sc"
    else
      cmp -s "$w/$v.uhdm" "$w/P.uhdm" && line="$line $v:=P" || line="$line $v:DIFF"
    fi
  done
  echo "$line | $(tail -n 2 "$w/N.strict" | head -n 1 | cut -c1-160)"
done
