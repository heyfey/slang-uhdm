#!/usr/bin/env bash
# grid2.sh <pristine bin> <patched bin> <workdir> <case dir>...
# One line per case and mode (d = default, e = -elabuhdm):
#   <grid>/<case> <mode> <pristine verdict> <patched verdict> <cell>
# verdict = EQUAL | STRICT:<first strict field> | NOT_EQUAL | SLANG_FAIL | SURELOG_FAIL;
# cell = law (wrong->right) | residue | same | BREAK (right->wrong) | moved.
# Golden = Surelog (LHS).  Run under the heavy lock.  Needs SURELOG UHDM_CMP STRICT_CMP.
set -u
P=$1; Q=$2; WD=$3; shift 3
for t in "$SURELOG" "$UHDM_CMP" "$STRICT_CMP" "$P" "$Q"; do [ -x "$t" ] || { echo "missing $t"; exit 2; }; done
one() { # bin golden src out mode
  rm -rf "$4"; mkdir -p "$4"
  local OF=(--nobuiltin); [ "$5" = e ] && OF+=(--elabuhdm)
  "$1" "$3" "${OF[@]}" -o "$4/slang.uhdm" > "$4/slang.log" 2>&1 || { echo SLANG_FAIL; return; }
  "$UHDM_CMP" "$2" "$4/slang.uhdm" > "$4/cmp.log" 2>&1 || { echo NOT_EQUAL; return; }
  if "$STRICT_CMP" "$2" "$4/slang.uhdm" > "$4/strict.log" 2>&1; then echo EQUAL
  else echo "STRICT:$(head -1 "$4/strict.log" | awk '{print $2}')"; fi
}
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c"); k=${n//\//_}; src=$(realpath "$c/dut.sv")
  for m in d e; do
    g=$WD/golden/$m/$k
    if [ ! -f "$g/slpp_all/surelog.uhdm" ]; then
      rm -rf "$g"; mkdir -p "$g"; SF=(-parse -nobuiltin -nocache); [ $m = e ] && SF+=(-elabuhdm)
      (cd "$g" && "$SURELOG" "${SF[@]}" "$src" > surelog.log 2>&1)
    fi
    [ -f "$g/slpp_all/surelog.uhdm" ] || { echo "$n $m SURELOG_FAIL"; continue; }
    a=$(one "$P" "$g/slpp_all/surelog.uhdm" "$src" "$WD/p/$m/$k" $m)
    b=$(one "$Q" "$g/slpp_all/surelog.uhdm" "$src" "$WD/q/$m/$k" $m)
    if [ "$a" = "$b" ]; then cell=same; [ "$a" != EQUAL ] && cell=residue
    elif [ "$b" = EQUAL ]; then cell=law
    elif [ "$a" = EQUAL ]; then cell=BREAK
    elif [ "${a%%:*}" = STRICT ] && [ "$b" = NOT_EQUAL ]; then cell=BREAK
    else cell=moved; fi
    echo "$n $m $a $b $cell"
  done
done
