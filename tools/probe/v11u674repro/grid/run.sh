#!/bin/bash
# run.sh <cell runner> <out dir> [elab]: the verifier grid of pass 674, every cell under
# tests/probe/v11u674repro/cases and tools/probe/v11u674repro/cases, through the
# campaign's cell runner (PRISTINE / PATCHED / ROOT_DIR in the environment, as
# the runner's header says).  With a third argument the --elabuhdm mode.
# One line per cell: <grid>_<cell> P=[base verdict] N=[patched verdict] ...
set -u
runner=${1:?usage: run.sh <cell runner> <out dir> [elab]}
out=${2:?usage: run.sh <cell runner> <out dir> [elab]}
cd "$(dirname "$0")/../../../.." || exit 9
if [ $# -ge 3 ]; then export SLFLAGS=-elabuhdm OURFLAGS=--elabuhdm; fi
"$runner" "$out" tests/probe/v11u674repro/cases/*/* tools/probe/v11u674repro/cases/*/*
