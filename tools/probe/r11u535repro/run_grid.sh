#!/usr/bin/env bash
# grid.sh <binary> <workdir> <case dir>...  one line per case:
#   <case> DUMP(DM|DDn) CMP(=|!) STRICT(=|!) YS(YS_IDENT|YS_DIFF|YS_STAT:<g>/<o>)
# LHS = golden Surelog, RHS = ours. Run under the heavy lock.
set -u
BIN=$1; WD=$2; shift 2
U2R=/home/heyfey/git-repos/slang-uhdm/third_party/uhdm2rtlil
YOSYS=$U2R/out/current/bin/yosys; PLUGIN=$U2R/build/uhdm2rtlil.so
GC=${GCACHE:-/tmp/r535-grid-goldens}
mkdir -p "$GC"
[ -x "$UHDM_CMP" ] && [ -x "$UHDM_DUMP" ] && [ -x "$STRICT_CMP" ] && [ -x "$SURELOG" ] || { echo "tools missing"; exit 2; }
ys() { # db outdir
  local d=$2; mkdir -p $d; cp "$1" $d/in.uhdm
  printf 'plugin -i %s\nread_uhdm in.uhdm\nwrite_rtlil nohier.il\nhierarchy -check -auto-top\nproc\nopt\nwrite_rtlil post.il\nsynth -auto-top\nwrite_verilog -noexpr synth.v\n' "$PLUGIN" > $d/run.ys
  ( cd $d && timeout 300 "$YOSYS" -q run.ys > yosys.log 2>&1 ); local rc=$?
  if [ $rc -ne 0 ] || [ ! -f $d/synth.v ]; then echo FAIL; return; fi
  if grep -q '\$_' $d/synth.v; then echo OK; else echo NOGATES; fi
}
for c in "$@"; do
  c=${c%/}; n=$(basename "$(dirname "$c")")/$(basename "$c")
  w=$WD/${n//\//_}; rm -rf "$w"; mkdir -p "$w"
  src=$(realpath "$c/dut.sv"); h=$(md5sum < "$src" | cut -c1-16)
  if [ ! -s "$GC/$h.uhdm" ]; then
    ( cd $w && "$SURELOG" -parse -nobuiltin -nocache "$src" > surelog.log 2>&1 )
    [ -f $w/slpp_all/surelog.uhdm ] && cp $w/slpp_all/surelog.uhdm "$GC/$h.uhdm"
  fi
  if [ ! -s "$GC/$h.uhdm" ]; then echo "$n SURELOG_FAIL"; continue; fi
  G=$GC/$h.uhdm
  "$BIN" "$src" --nobuiltin -o $w/slang.uhdm > $w/slang.log 2>&1
  if [ ! -s $w/slang.uhdm ]; then echo "$n SLANG_FAIL"; continue; fi
  "$UHDM_DUMP" $G 2>/dev/null | sed 1d > $w/g.dump; "$UHDM_DUMP" $w/slang.uhdm 2>/dev/null | sed 1d > $w/o.dump
  if diff -u $w/g.dump $w/o.dump > $w/dump.diff; then dd=DM; else dd=DD$(grep -c '^[-+][^-+]' $w/dump.diff); fi
  if "$UHDM_CMP" $G $w/slang.uhdm > $w/cmp.log 2>&1; then cm='CMP='; else cm='CMP!'; fi
  if "$STRICT_CMP" $G $w/slang.uhdm > $w/strict.log 2>&1; then st='S='; else st='S!'; fi
  a=$(ys $G $w/ysg); b=$(ys $w/slang.uhdm $w/yso)
  if [ "$a" != "$b" ]; then yv="YS_STAT:$a/$b"
  elif [ "$a" = FAIL ]; then yv=YS_BOTHFAIL
  elif cmp -s $w/ysg/nohier.il $w/yso/nohier.il && cmp -s $w/ysg/post.il $w/yso/post.il && diff -q <(grep -v '^ *//' $w/ysg/synth.v) <(grep -v '^ *//' $w/yso/synth.v) >/dev/null; then yv=YS_IDENT
  else yv=YS_DIFF; fi
  echo "$n $dd $cm $st $yv"
done
