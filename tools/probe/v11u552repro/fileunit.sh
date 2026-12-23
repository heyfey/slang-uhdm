#!/usr/bin/env bash
# fileunit.sh <case dir> <pristine slang-uhdm> <patched slang-uhdm>
# The -fileunit form of a probe case: Surelog `-fileunit`, slang-uhdm WITHOUT
# --single-unit (verify_golden.py's translation of the flag).  Needs SURELOG,
# UHDM_CMP and STRICT_CMP in the environment.  Prints pristine and patched
# verdicts: EQ (uhdm-cmp and uhdm-strictcmp equal), ST:<field>, NE.
set -u
c=$(realpath "$1"); w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
(cd "$c" && "$SURELOG" -parse -nobuiltin -nocache -sv -fileunit dut.sv -mt 0 -mp 0 -o "$w/g" >/dev/null 2>&1)
g=$(find "$w/g" -name '*.uhdm' | head -1); [ -n "$g" ] || { echo "$1 SURELOG_FAIL"; exit 1; }
v() { (cd "$c" && "$1" dut.sv --nobuiltin -o "$2" >/dev/null 2>&1); [ -s "$2" ] || { echo SLANG_FAIL; return; }
  "$UHDM_CMP" "$g" "$2" >/dev/null 2>&1 || { echo NE; return; }
  r=$("$STRICT_CMP" --max 0 "$g" "$2" | grep -m1 '^STRICT_'); case "$r" in STRICT_EQUAL*) echo EQ;; *) echo "ST:${r#STRICT_NOTEQUAL }";; esac; }
echo "$1 pristine=$(v "$2" "$w/p.uhdm") patched=$(v "$3" "$w/a.uhdm")"
