#!/usr/bin/env bash
# run.sh <out> <cell-dir>... : golden once, then pri / pat (+ variants via VARIANTS="tag:ENV=1 ...")
set -u
ROOT=${ROOT:?the repository root}

SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
PRI=${PRI:?the pristine binary}
PAT=${PAT:?the patched binary}
OUT=$1; shift
for c in "$@"; do
  n=$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  src=$(realpath "$c/dut.sv")
  if [ ! -f "$w/g.dump" ]; then
    (cd "$w" && "$SL" -parse -nobuiltin -nocache "$src" >surelog.log 2>&1)
    "$UB/uhdm-dump" "$w/slpp_all/surelog.uhdm" 2>/dev/null | sed 1d >"$w/g.dump"
  fi
  for spec in pri pat ${VARIANTS:-}; do
    tag=${spec%%:*}; env=""
    case $tag in pri) bin=$PRI;; pat) bin=$PAT;; *) bin=$PAT; env="${spec#*:}=1";; esac
    env $env "$bin" "$src" --nobuiltin -o "$w/$tag.uhdm" >"$w/$tag.log" 2>&1
    if [ ! -f "$w/$tag.uhdm" ]; then echo "NOUHDM" >"$w/$tag.verdict"; continue; fi
    "$UB/uhdm-dump" "$w/$tag.uhdm" 2>/dev/null | sed 1d >"$w/$tag.dump"
    if "$UB/uhdm-cmp" "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" >"$w/$tag.cmp" 2>&1; then
      if "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/$tag.uhdm" >"$w/$tag.strict" 2>&1; then v=STRICT_EQUAL; else v=STRICT_NOTEQUAL; fi
    else v=CMP_FAIL; fi
    echo "$v" >"$w/$tag.verdict"
  done
done
