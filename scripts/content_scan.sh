#!/usr/bin/env bash
# content_scan.sh <sweep dir> <control sweep dir> <out file> [jobs]
#
# What a landing moved that no verdict shows. A gate reads a row's status
# against golden: a row that is not equal before and after a change reads the
# same, whatever the change did to it. This scan compares OUR database of every
# row of one sweep with OUR database of the same row in a control sweep (the
# sweep of the head the change stands on): for every pair whose bytes differ,
# uhdm-strictcmp judges control against sweep, and the verdict is written as
#
#     <verdict> <stage>/<path of the database>
#
# STRICT_EQUAL is a pair that differs in bytes only (ids, the symbol table's
# order). The comparator runs with --canon-fullname 2: the excuses of its
# default mode are made for the copies golden holds of a typespec, and two
# databases of ours hold none; with them a reference that moved from one of
# two same-named typespecs to the other read equal (pass 608). A pair too
# large for the re-expanded walk is read by the raw walk instead and written
# RAW_<verdict>: the raw walk lists a shared object once, so RAW_STRICT_EQUAL
# is weaker than STRICT_EQUAL and such a row is also read by hand where a law
# fires in it. Any other verdict is content the change moved: in an equal row the
# gate shows it too; in an open row only this scan does, and each such pair is
# read against golden before the change lands (land-change, step 3). A pair
# whose comparator run ended without a verdict is read a second time alone.
#
# PATH_ONLY is a pair that is byte-identical once the name of each sweep's
# own directory is masked: an sv-tests row's database holds the path of a
# file the harness writes into the row's work directory, so two sweeps of one
# binary differ in those bytes on every such row. It is not content and no
# comparator runs on it. The mask replaces `/<name of the sweep directory>/`
# in the stored bytes, so the two names must have one length (a database is
# a packed stream: a longer string shifts everything behind it); a pair the
# mask does not make identical goes to the comparator as before.
#
# Both arguments are --workdir directories of tests/sweep.sh runs that kept
# their databases (probe, surelog, uhdm2rtlil, svtests). The scan is a
# harness run over every row: start it through scripts/sweep_lock.sh. Fenced
# tests are left out by scripts/fence.py.
set -u
[ $# -ge 3 ] || { echo "usage: $0 <sweep dir> <control sweep dir> <out file> [jobs]" >&2; exit 2; }
A=$(realpath "$1"); B=$(realpath "$2"); OUT=$3; JOBS=${4:-6}
ROOT=$(cd "$(dirname "$(realpath "$0")")/.." && pwd)
S=${UHDM_STRICTCMP:-$ROOT/build/uhdm-strictcmp}
[ -x "$S" ] || { echo "content_scan: no uhdm-strictcmp at $S" >&2; exit 2; }
one() {
    r=$1
    [ -f "$B/$r" ] || { echo "ONLY_SWEEP $r"; return; }
    cmp -s "$A/$r" "$B/$r" && return
    if [ ${#NA} = ${#NB} ] && python3 -c '
import sys
a, b, na, nb = sys.argv[1:5]
x = open(a, "rb").read().replace(("/" + na + "/").encode(), b"/" + b"#" * len(na) + b"/")
y = open(b, "rb").read().replace(("/" + nb + "/").encode(), b"/" + b"#" * len(nb) + b"/")
sys.exit(0 if x == y else 1)' "$A/$r" "$B/$r" "$NA" "$NB"; then
        echo "PATH_ONLY $r"; return
    fi
    v=$(timeout 1800 "$S" --canon-fullname 2 "$B/$r" "$A/$r" 2>&1 | tail -n 1 | cut -c1-60)
    case "$v" in *"canon overflow"*)
        # Too large for the re-expanded walk: the raw walk still reads it.
        w=$(timeout 1800 "$S" --no-canon "$B/$r" "$A/$r" 2>&1 | tail -n 1 | cut -c1-60)
        v="RAW_${w:-NO_VERDICT}" ;;
    esac
    echo "${v:-NO_VERDICT} $r"
}
NA=$(basename "$A"); NB=$(basename "$B")
export -f one; export A B S NA NB
stages=$(cd "$A" && ls -d probe surelog uhdm2rtlil svtests 2>/dev/null)
(cd "$A" && find $stages -name '*.uhdm' ! -path '*/slpp_all/*' ! -name 'surelog.uhdm' ! -name 'golden.uhdm') \
    | python3 "$ROOT/scripts/fence.py" | xargs -P "$JOBS" -I{} bash -c 'one "$1"' _ {} > "$OUT"
# A pair that ended without a verdict line (the comparator was killed: two
# large databases beside other work is the machine's memory, not content) is
# read once more, alone. What has no verdict then stays NO_VERDICT and counts
# as moved.
if grep -qE '^(RAW_)?NO_VERDICT ' "$OUT"; then
    grep -E '^(RAW_)?NO_VERDICT ' "$OUT" | awk '{print $2}' > "$OUT.retry"
    grep -vE '^(RAW_)?NO_VERDICT ' "$OUT" > "$OUT.kept"
    while read -r r; do one "$r"; done < "$OUT.retry" >> "$OUT.kept"
    echo "read again alone: $(wc -l < "$OUT.retry")"
    mv "$OUT.kept" "$OUT"; rm -f "$OUT.retry"
fi
echo "pairs with different bytes: $(wc -l < "$OUT")"
awk '{print $1}' "$OUT" | sort | uniq -c
n=$(grep -cvE '^((RAW_)?STRICT_EQUAL|PATH_ONLY) ' "$OUT")
echo "content moved: $n"
[ "$n" = 0 ]
