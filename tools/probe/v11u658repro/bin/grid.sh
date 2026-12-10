#!/bin/bash
# grid.sh <tag> <case dir>...: run the cells in both modes (pristine against
# the worktree's build/slang-uhdm), then the object analysis.  Writes
# <scratch>/g_<tag>_{d,e}/ and <scratch>/g_<tag>.txt
S=${SCRATCH:?}
: "${PRUN:?the four-at-a-time cell runner} ${ROOT_DIR:?the worktree} ${PRISTINE:?} ${PATCHED:?}"
tag=$1; shift



export STRICT_CMP=$ROOT_DIR/build/uhdm-strictcmp
{
echo "### default"
PJOBS=4 $PRUN $S/g_${tag}_d "$@"
python3 $(dirname "$0")/ana.py $S/g_${tag}_d/*
echo "### elab"
SLFLAGS=-elabuhdm OURFLAGS=--elabuhdm PJOBS=4 $PRUN $S/g_${tag}_e "$@"
python3 $(dirname "$0")/ana.py $S/g_${tag}_e/*
} > $S/g_${tag}.txt 2>&1
