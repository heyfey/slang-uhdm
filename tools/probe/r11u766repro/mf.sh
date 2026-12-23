#!/bin/bash
# mf.sh <out dir> <case dir>... : the multi-file cells of pass 766 (cases/F).
# A case dir holds FILES (one source name per line, command-line order).
# Both modes: Surelog -parse -nobuiltin -nocache [-elabuhdm] <files> under
# (ulimit -v 8000000; timeout 180); ours <files> --single-unit --nobuiltin
# [--elabuhdm].  ROOT_DIR is the checkout (its Surelog build, its strict
# comparator); PRISTINE / PATCHED name the two binaries.  Prints
#   <cell> <d|e> P=[verdict] N=[verdict] pn=SAME|DIFF rc=<p>/<n>
set -u
ROOT=${ROOT_DIR:?}
SL=${SURELOG:-$ROOT/third_party/Surelog/build/bin/surelog}
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
ST=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
PRISTINE=${PRISTINE:?}
PATCHED=${PATCHED:?}
out=${1:?usage: mf.sh OUTDIR CASE_DIR...}
shift
for c in "$@"; do
  c=$(realpath "$c"); n=$(basename "$(dirname "$c")")_$(basename "$c")
  files=$(sed "s#^#$c/#" "$c/FILES" | tr '\n' ' ')
  for m in d e; do
    w=$out/${n}_$m; mkdir -p "$w"; slf=""; of=""
    [ $m = e ] && { slf=-elabuhdm; of=--elabuhdm; }
    if [ ! -f "$w/g.uhdm" ]; then
      (cd "$w" && ulimit -v 8000000 && timeout 180 "$SL" -parse -nobuiltin -nocache $slf $files > surelog.log 2>&1
       cp slpp_all/surelog.uhdm g.uhdm 2>/dev/null)
    fi
    [ -f "$w/g.uhdm" ] || { echo "$n $m SURELOG_FAIL"; continue; }
    sl=""; grep -q 'ERR:\|SNT:' "$w/surelog.log" && sl=SLERR
    for b in p n; do
      bin=$PRISTINE; [ $b = n ] && bin=$PATCHED
      "$bin" $files --single-unit --nobuiltin $of -o "$w/$b.uhdm" > "$w/$b.log" 2>&1; echo $? > "$w/$b.rc"
    done
    v() { if "$UB/uhdm-cmp" "$w/g.uhdm" "$1" >/dev/null 2>&1; then "$ST" "$w/g.uhdm" "$1" 2>&1 | tail -n 1; else echo CMP_FAIL; fi; }
    same=DIFF; cmp -s "$w/p.uhdm" "$w/n.uhdm" && same=SAME
    echo "$n $m P=[$(v "$w/p.uhdm")] N=[$(v "$w/n.uhdm")] pn=$same rc=$(cat "$w/p.rc")/$(cat "$w/n.rc") $sl"
  done
done
