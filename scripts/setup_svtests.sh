#!/usr/bin/env bash
# Prepare the sv-tests checkout that the gate's fifth stage reads
# (tests/sweep.sh --corpus svtests, scripts/check_svtests.py): the
# chipsalliance sv-tests suite at the pinned commit, with the cores and test
# collections its generators read, and the generated tests (tests/generated).
# The checkout is not a submodule of this repository: only the gate needs it,
# and it brings 19 submodules of its own.
#
#   scripts/setup_svtests.sh [DEST]     # default: $SVTESTS_ROOT, else third_party/sv-tests
#
# Needs git, make, python3 and the Python packages of sv-tests'
# conf/requirements.txt (pip install -r DEST/conf/requirements.txt). Run it
# again after the pin below moves: it checks out the pin and regenerates.
# The pin is part of the matrix: results/golden_svtests.csv lists the tests of
# exactly this commit.
set -euo pipefail
PIN=579f64845a77a941f4eb2fee12242adff30aeab7
URL=https://github.com/chipsalliance/sv-tests.git
ROOT=$(cd "$(dirname "$(realpath "$0")")/.." && pwd)
DEST=${1:-${SVTESTS_ROOT:-$ROOT/third_party/sv-tests}}
if [ ! -d "$DEST/.git" ]; then
    git clone "$URL" "$DEST"
fi
cd "$DEST"
if [ "$(git rev-parse HEAD)" != "$PIN" ]; then
    git fetch origin
    git checkout --detach "$PIN"
fi
# The generators read the cores and the test collections; the tools
# (simulators, synthesizers) are not used by this repository. The baseline was
# measured on exactly this set: every core and test collection at its own
# commit, and the nested submodules of black-parrot and tnoc only (the other
# cores' nested submodules are NOT fetched: the generated file lists, and so
# the tests, depend on which of them exist).
git submodule update --init -- third_party/cores third_party/tests
git submodule update --init --recursive -- third_party/cores/black-parrot third_party/cores/tnoc
# One generator (fusesoc) builds more cores than the suite keeps and stops on
# the first it cannot set up; -k lets every other generator run. What counts
# is the check below: every test the baseline lists must exist.
make -k generate-tests || true
missing=$(tail -n +2 "$ROOT/results/golden_svtests.csv" | cut -d, -f1 | while read -r t; do [ -f "tests/$t" ] || echo "$t"; done)
if [ -n "$missing" ]; then
    echo "setup_svtests: $(echo "$missing" | wc -l) tests of results/golden_svtests.csv are missing, first: $(echo "$missing" | head -n 3 | tr '\n' ' ')" >&2
    echo "setup_svtests: a generator failed; install sv-tests' Python packages (pip install -r $DEST/conf/requirements.txt; the fusesoc generator needs fusesoc) and run again" >&2
    exit 1
fi
echo "sv-tests ready at $DEST ($(git rev-parse --short HEAD)): all $(tail -n +2 "$ROOT/results/golden_svtests.csv" | wc -l) tests of the baseline are present; the gate reads it through SVTESTS_ROOT or third_party/sv-tests"
