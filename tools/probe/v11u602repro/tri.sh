#!/usr/bin/env bash
# tri.sh <dut.sv> <workdir>: golden (Surelog), pristine and patched databases of
# one case; prints the two uhdm-cmp/strict verdicts (S strict equal, s judge
# equal with a strict difference, x not equal), whether the patch moved the
# bytes, and bnd.py's reading of every range bound against golden.
#   PRISTINE=<binary of the base>  PATCHED=<binary under test> (default
#   build/slang-uhdm of this checkout)
set -u
HERE=$(cd "$(dirname "$0")" && pwd); ROOT=$(cd "$HERE/../../.." && pwd)
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
SC=$ROOT/build/uhdm-strictcmp
PAT=${PATCHED:-$ROOT/build/slang-uhdm}; PRI=${PRISTINE:?set PRISTINE}
SRC=$(realpath "$1"); W=$2; mkdir -p "$W"; cd "$W" || exit 9
if [ ! -f g.uhdm ] || [ "$SRC" -nt g.uhdm ]; then
  rm -rf slpp_all; "$SL" -parse -nobuiltin -nocache "$SRC" >surelog.log 2>&1
  [ -f slpp_all/surelog.uhdm ] || { echo SURELOG_FAIL; exit 5; }
  cp slpp_all/surelog.uhdm g.uhdm; "$UB/uhdm-dump" g.uhdm 2>/dev/null | sed '1d' >g.dump
fi
"$PRI" "$SRC" --nobuiltin -o p.uhdm >p.log 2>&1 || { echo SLANG_FAIL; exit 6; }
"$PAT" "$SRC" --nobuiltin -o n.uhdm >n.log 2>&1
for x in p n; do "$UB/uhdm-dump" $x.uhdm 2>/dev/null | sed '1d' >$x.dump; done
v() { "$UB/uhdm-cmp" g.uhdm $1 >/dev/null 2>&1 || { echo x; return; }; "$SC" g.uhdm $1 >/dev/null 2>&1 && echo S || echo s; }
echo "verdict pristine=$(v p.uhdm) patched=$(v n.uhdm) bytes=$(cmp -s p.uhdm n.uhdm && echo same || echo moved)"
python3 "$HERE/bnd.py" g.dump p.dump n.dump
