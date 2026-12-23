#!/usr/bin/env bash
# run_grid.sh <binary> <workdir> <mode> <case dir>...   (mode: d = default, e = -elabuhdm)
# One line per case: <grid>/<case> <uhdm-cmp verdict> <strict verdict>
# (LHS = golden Surelog, RHS = ours).  Surelog's database is built once per case and
# mode under <workdir>/golden.  Run under the heavy lock.  Needs SURELOG, UHDM_CMP,
# STRICT_CMP.
set -u
BIN=$1; WD=$2; MODE=$3; shift 3
[ -x "$SURELOG" ] && [ -x "$UHDM_CMP" ] && [ -x "$STRICT_CMP" ] && [ -x "$BIN" ] || { echo "tools missing"; exit 2; }
SF=(-parse -nobuiltin -nocache); OF=(--nobuiltin)
[ "$MODE" = e ] && { SF+=(-elabuhdm); OF+=(--elabuhdm); }
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c")
  g=$WD/golden/$MODE/${n//\//_}
  if [ ! -f "$g/slpp_all/surelog.uhdm" ]; then
    rm -rf "$g"; mkdir -p "$g"
    (cd "$g" && "$SURELOG" "${SF[@]}" "$(realpath "$c/dut.sv")" > surelog.log 2>&1)
  fi
  w=$WD/run/$MODE/${n//\//_}; rm -rf "$w"; mkdir -p "$w"
  if [ ! -f "$g/slpp_all/surelog.uhdm" ]; then echo "$n SURELOG_FAIL -"; continue; fi
  if ! "$BIN" "$(realpath "$c/dut.sv")" "${OF[@]}" -o "$w/slang.uhdm" > "$w/slang.log" 2>&1; then echo "$n SLANG_FAIL -"; continue; fi
  if "$UHDM_CMP" "$g/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/cmp.log" 2>&1; then v=PASS_CMP; else v=CMP_FAIL; fi
  st=-
  if [ $v = PASS_CMP ]; then
    if "$STRICT_CMP" "$g/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1; then st=equal
    else st=$(grep -m1 -oE 'field[: ]+[A-Za-z/_]+' "$w/strict.log" || echo diff); fi
  fi
  echo "$n $v $st"
done
