#!/usr/bin/env bash
# grid.sh <slang-uhdm binary> <case dir>...: judge each case as the probe
# stage does (Surelog -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0;
# ours dut.sv --single-unit --nobuiltin) and print CASE VERDICT FIRST-DIFF.
# WORK (environment) is the scratch root; goldens are kept there by the md5
# of the case text. LHS = golden (Surelog), RHS = ours.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$(realpath "$1"); shift
UB=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
SURELOG=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
STRICT=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
WORK=${WORK:?set WORK to a scratch directory}
for c in "$@"; do
  c=${c%/}; src=$(realpath "$c/dut.sv")
  key=$(md5sum "$src" | cut -c1-16)
  g=$WORK/golden/$key; mkdir -p "$g"
  if [ ! -f "$g/golden.uhdm" ]; then
    (cd "$g" && cp "$src" dut.sv && "$SURELOG" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 >sl.log 2>&1; cp slpp_all/surelog.uhdm golden.uhdm 2>/dev/null)
  fi
  o=$WORK/ours/$(echo "$c" | tr '/' '_')-$(basename "$BIN"); mkdir -p "$o"
  (cd "$o" && cp "$src" dut.sv && "$BIN" dut.sv --single-unit --nobuiltin -o ours.uhdm >sl.log 2>&1)
  if [ ! -f "$g/golden.uhdm" ]; then echo "$c NO_GOLDEN"; continue; fi
  if [ ! -f "$o/ours.uhdm" ]; then echo "$c NO_OURS"; continue; fi
  if "$UB/uhdm-cmp" "$g/golden.uhdm" "$o/ours.uhdm" >"$o/cmp.log" 2>&1; then
    s=$("$STRICT" "$g/golden.uhdm" "$o/ours.uhdm" 2>&1 | tail -n 1)
    case "$s" in *STRICT_EQUAL*) v=EQUAL ;; *) v="STRICT_NOTEQUAL $s" ;; esac
  else
    v="NOT_EQUAL $(grep -m1 -A12 '^LHS' "$o/cmp.log" | grep -E '\|(vpiDecompile|vpiSize|INT|UINT|BIN|HEX|DEC|STRING)' | tr '\n' ' ')"
  fi
  echo "$c $v"
  echo "$o" > "$o/.dir"
done
