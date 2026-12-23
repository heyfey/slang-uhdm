#!/usr/bin/env bash
# grid.sh <binary> <base binary> <workdir> [case dir ...]
# For every case (default: every cases/*/*/ of this pass) builds Surelog's
# database once per work directory (kept for the next run), runs <binary>
# and <base binary> on the same source, and prints one line per case:
#   <case> <uhdm-cmp verdict of binary> <strict verdict of binary> base=<strict verdict of base> new=<objects binary has more often than both golden and base>
# MODE=elab adds -elabuhdm / --elabuhdm on both sides. IDLIST names the
# object lister (idnew.py of tools/probe/v11u608repro); STRICTCMP the strict
# comparator (default build/uhdm-strictcmp).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$(realpath "$1"); BASE=$(realpath "$2"); WD=$3; shift 3
STRICT=${STRICTCMP:-$ROOT/build/uhdm-strictcmp}
SL=$ROOT/third_party/Surelog/build/bin/surelog
CMP=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
HERE=$(dirname "$(realpath "$0")")
MODE=${MODE:-default}
SA=(); OA=()
[ "$MODE" = elab ] && { SA=(-elabuhdm); OA=(--elabuhdm); }
if [ $# -eq 0 ]; then set -- $(cd "$HERE" && ls -d cases/*/*/ | sed 's#/$##'); fi
mkdir -p "$WD"
for c in "$@"; do
    src=$HERE/$c/dut.sv
    [ -f "$src" ] || src=$ROOT/$c/dut.sv
    w=$WD/$MODE/$(echo "$c" | tr '/' '_')
    mkdir -p "$w"; cd "$w" || exit 9
    if [ ! -f g.uhdm ] || [ "$src" -nt g.uhdm ]; then
        rm -rf slpp_all g.uhdm
        "$SL" -parse -nobuiltin -nocache "${SA[@]}" "$src" >surelog.log 2>&1
        [ -f slpp_all/surelog.uhdm ] && cp slpp_all/surelog.uhdm g.uhdm
    fi
    [ -f g.uhdm ] || { echo "$c SURELOG_FAIL"; continue; }
    "$BIN" "$src" --nobuiltin "${OA[@]}" -o o.uhdm >o.log 2>&1
    "$BASE" "$src" --nobuiltin "${OA[@]}" -o b.uhdm >b.log 2>&1
    [ -f o.uhdm ] || { echo "$c SLANG_FAIL"; continue; }
    if "$CMP" g.uhdm o.uhdm >cmp.log 2>&1; then v=CMP_EQ; else v=CMP_NE; fi
    s=$("$STRICT" g.uhdm o.uhdm 2>/dev/null | head -n 1 | cut -c1-90)
    sb=$("$STRICT" g.uhdm b.uhdm 2>/dev/null | head -n 1 | cut -c1-40)
    n=""
    [ -n "${IDLIST:-}" ] && n=$(python3 "$ROOT/tools/probe/v11u608repro/bin/idnew.py" g.uhdm b.uhdm o.uhdm | wc -l)
    echo "$c $v [$s] base=[$sb] new=$n"
    cd - >/dev/null
done
