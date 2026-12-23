#!/bin/bash
# posdiff.sh <celldir> <A> <B>: per position, typespec bindings that differ A vs B, with golden's
D=${REPO:-$(cd "$(dirname "$(readlink -f "$0")")/../../../.." && pwd)}/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
c=$1; for x in golden $2 $3; do [ -f $c/$x.dump ] && [ $c/$x.dump -nt $c/$x.uhdm ] || $D $c/$x.uhdm 2>/dev/null | sed 1d > $c/$x.dump; done
ex(){ grep -oE '_(struct|enum|logic|packed_array)_typespec: \([A-Za-z0-9_]*\), line:[0-9]+:[0-9]+' $1 | sed 's/_typespec: //'; }
paste -d'|' <(ex $c/$2.dump) <(ex $c/$3.dump) <(ex $c/golden.dump) | awk -F'|' -v n=$(basename $c) '$1!=$2{d++; if($3==$2)t++; else if($3==$1)a++; else o++} END{printf "%s moved=%d toward=%d away=%d other=%d\n", n, d, t, a, o}'
