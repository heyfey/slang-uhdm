#!/usr/bin/env bash
# grid3.sh <root> <workdir> <pristine> <patched> <case dir>...
# Surelog once per case; pristine, patched, patched+R11U567_OFF; verdict per binary; md5 of OFF vs pristine.
set -u
ROOT=$1; WD=$2; P=$3; N=$4; shift 4
SL=$ROOT/third_party/Surelog/build/bin/surelog
CMP=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
SC=$ROOT/build/uhdm-strictcmp
judge(){ local g=$1 o=$2; [ -f "$o" ] || { echo NOUHDM; return; }
  if "$CMP" "$g" "$o" >/dev/null 2>&1; then r=$("$SC" "$g" "$o" 2>&1 | tail -n1); echo "${r%% *}"; else echo CMP_NE; fi; }
for c in "$@"; do
  n=$(basename "$c"); w=$WD/$n; rm -rf "$w"; mkdir -p "$w"; cd "$w"
  "$SL" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1
  G=$w/slpp_all/surelog.uhdm
  [ -f "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
  "$P" "$c/dut.sv" --nobuiltin -o p.uhdm >p.log 2>&1; rp=$?
  "$N" "$c/dut.sv" --nobuiltin -o n.uhdm >n.log 2>&1; rn=$?
  R11U567_OFF=1 "$N" "$c/dut.sv" --nobuiltin -o off.uhdm >off.log 2>&1
  R11U567_ASSERTACTIONSCOPE_OFF=1 "$N" "$c/dut.sv" --nobuiltin -o off2.uhdm >off2.log 2>&1
  id=same; cmp -s p.uhdm off.uhdm || id=DIFF; cmp -s p.uhdm off2.uhdm || id="$id/DIFF2"
  echo "$n rc=$rp/$rn pristine=$(judge $G p.uhdm) patched=$(judge $G n.uhdm) off=$id"
done
