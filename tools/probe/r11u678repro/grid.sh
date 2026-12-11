#!/bin/bash
# grid.sh <out dir> <case dir>...: pass 678's grids (D, T, G) through the
# campaign's cell runner, named by PRUN (a prun-style runner taking
# <out dir> <case dirs...>). Environment: ROOT_DIR (the checkout), PRISTINE
# and PATCHED (the two binaries), STRICT_CMP (uhdm-strictcmp); for the
# elaborated mode SLFLAGS=-elabuhdm OURFLAGS=--elabuhdm and another out dir.
# Example, from the checkout root:
#   grid.sh <out> tests/probe/r11u678repro/cases/*/* tools/probe/r11u678repro/cases/*/*
set -eu
: "${PRUN:?set PRUN to the cell runner}"
exec "$PRUN" "$@"
