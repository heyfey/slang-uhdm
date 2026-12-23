#!/bin/bash
# run1.sh <bin> <out.uhdm> [wrapper...]: run the row in $ROW (id \t cwd \t json args) with -o <out>,
# from the row's directory (CWD_OVERRIDE replaces it); prints the exit status.
bin=$1; out=$2; shift 2
cwd=$(printf '%s' "$ROW" | cut -f2)
mapfile -t args < <(printf '%s' "$ROW" | cut -f3 | python3 -c 'import json,sys; [print(a) for a in json.load(sys.stdin)]')
mkdir -p "$(dirname "$out")"; rm -f "$out"
cd "${CWD_OVERRIDE:-$cwd}" && "$@" "$bin" "${args[@]}" -o "$out" >/dev/null 2>&1
echo $?
