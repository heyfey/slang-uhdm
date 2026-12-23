#!/usr/bin/env bash
# vrun.sh <outdir> <dut.sv>... -- per case: Surelog's golden, the pristine
# binary (PRI) and the patched binary (PAT), the three uhdm-dumps (g, p, q)
# and uhdm-strictcmp golden against each.  Then judge.py <outdir>/<case>
# (the interface instance's param_assign Rhs, golden / pristine / patched)
# and lines.py <outdir>/<case> (dump lines the patched binary moved away
# from golden).  PRI and PAT are required; JOBS (default 2).
set -u
OUT=$(realpath -m "$1"); shift
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=${UHDM_BIN:-$ROOT/third_party/Surelog/build/third_party/UHDM/bin}
ST=${STRICT:-$ROOT/build/uhdm-strictcmp}
: "${PRI:?set PRI to the pristine binary}" "${PAT:?set PAT to the patched binary}"
mkdir -p "$OUT"
export SL UB PRI PAT ST OUT
printf '%s\n' "$@" | xargs -P "${JOBS:-2}" -I{} bash -c '
 c=$(realpath {}); n=$(basename "$(dirname "$c")")
 w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"; cd "$w" || exit 1
 "$SL" -parse -nobuiltin -nocache "$c" > sl.log 2>&1
 g=$w/slpp_all/surelog.uhdm
 "$PRI" "$c" --nobuiltin --single-unit -o p.uhdm > p.log 2>&1
 "$PAT" "$c" --nobuiltin --single-unit -o q.uhdm > q.log 2>&1
 for x in p q; do [ -f $x.uhdm ] && "$UB/uhdm-dump" $x.uhdm 2>/dev/null | sed 1d > $x.dump; done
 [ -f "$g" ] && "$UB/uhdm-dump" "$g" 2>/dev/null | sed 1d > g.dump
 rp=NOGOLD; rq=NOGOLD
 if [ -f "$g" ]; then
  [ -f p.uhdm ] && { "$ST" "$g" p.uhdm > sp.txt 2>&1; rp=$(tail -n1 sp.txt | tr " " _); }
  [ -f q.uhdm ] && { "$ST" "$g" q.uhdm > sq.txt 2>&1; rq=$(tail -n1 sq.txt | tr " " _); }
 fi
 echo "$n P=$rp Q=$rq $(cmp -s p.uhdm q.uhdm && echo SAMEBYTES || echo MOVED)"' | sort
