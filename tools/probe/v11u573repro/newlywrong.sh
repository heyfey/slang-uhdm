#!/usr/bin/env bash
# newlywrong.sh <golden.uhdm> <pristine.uhdm> <patched.uhdm> — golden dump lines
# that the pristine dump matches and the patched dump does not (a line diff
# alignment, LHS golden): a crude per-line "newly wrong" detector.  Prints the
# counts and the first such golden lines with their numbers.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
D=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
T=$(mktemp -d "${SCRATCH:-/tmp}/nw.XXXXXX")
"$D" "$1" 2>/dev/null | sed 1d >"$T/g"; "$D" "$2" 2>/dev/null | sed 1d >"$T/p"; "$D" "$3" 2>/dev/null | sed 1d >"$T/n"
um() { diff --unchanged-line-format= --old-line-format='%dn
' --new-line-format= "$T/g" "$1" | sort -n; }
um "$T/p" >"$T/up"; um "$T/n" >"$T/un"
comm -13 <(sort "$T/up") <(sort "$T/un") | sort -n >"$T/newly"
comm -23 <(sort "$T/up") <(sort "$T/un") | sort -n >"$T/fixed"
echo "golden_lines=$(wc -l <"$T/g") unmatched_pristine=$(wc -l <"$T/up") unmatched_patched=$(wc -l <"$T/un") newly_unmatched=$(wc -l <"$T/newly") newly_matched=$(wc -l <"$T/fixed")"
head -n "${SHOW:-15}" "$T/newly" | while read -r l; do printf '%s: %s\n' "$l" "$(sed -n "${l}p" "$T/g")"; done
rm -rf "$T"
