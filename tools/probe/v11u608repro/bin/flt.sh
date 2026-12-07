#!/bin/bash
# flt.sh <db> <out>: every reference to a typespec named like $PAT with the two lines that name its user
D=${REPO:-$(cd "$(dirname "$(readlink -f "$0")")/../../../.." && pwd)}/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
$D $1 2>/dev/null | awk -v pat="${PAT:-tnoc_flit}" '{ l4=l3; l3=l2; l2=l1; l1=$0 } index($0, "_typespec: (" pat ")") && index($0,"line:") { gsub(/^ +/,"",l3); gsub(/^ +/,"",l4); x=$0; gsub(/^ +/,"",x); print NR "\t" l4 "\t" l3 "\t" x }' > $2
