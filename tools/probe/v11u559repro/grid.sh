#!/usr/bin/env bash
# grid.sh <root> <outdir> <tag=bin>... -- <case dirs>
ROOT=$1; OUT=$2; shift 2
H=$(dirname "$(realpath "$0")")
tags=()
while [ "$1" != "--" ]; do tags+=("$1"); shift; done; shift
for c in "$@"; do for t in "${tags[@]}"; do echo "$ROOT ${t%%=*} ${t#*=} $OUT $c"; done; done |
  xargs -P 2 -L 1 "$H/run1.sh"
