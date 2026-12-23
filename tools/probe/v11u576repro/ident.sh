#!/usr/bin/env bash
# ident.sh <workroot> <binA> <binB> <envB> <case dir> -> SAME|DIFF ; binA without env, binB with envB
set -u
W=$1; BA=$2; BB=$3; EB=$4; c=$5
n=$(echo "$c" | sed 's#.*/probe/##; s#.*/cases/##' | tr / _)
d=$W/$n; rm -rf "$d"; mkdir -p "$d"
if ls "$c" | grep -qv '^dut.sv$\|^LAW$'; then cp -r "$c"/. "$d"/; else cp "$c/dut.sv" "$d/dut.sv"; fi
cd "$d" || exit 1
timeout 300 "$BA" dut.sv --single-unit --nobuiltin -o A.uhdm >A.log 2>&1; ra=$?
env $EB timeout 300 "$BB" dut.sv --single-unit --nobuiltin -o B.uhdm >B.log 2>&1; rb=$?
if [ -f A.uhdm ] && [ -f B.uhdm ] && cmp -s A.uhdm B.uhdm; then echo "SAME $c"; rm -rf "$d"
elif [ ! -f A.uhdm ] && [ ! -f B.uhdm ]; then echo "NONE $c rc=$ra/$rb"; rm -rf "$d"
else echo "DIFF $c rc=$ra/$rb"; fi
