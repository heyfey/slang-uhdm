#!/usr/bin/env bash
# The regression gate: (1) every tests/probe case judged against its cached
# golden (scripts/check_probe.py) and compared against the committed baseline
# results/golden_probe.csv, then every source under tools/probe in both views
# and every case under tests/probe in the elaborated view, which may not die
# (scripts/evidence_census.py against
# results/known_deaths.txt); (2) both corpora in both modes with
# scripts/verify_golden.py compared against the committed scoreboards in results/;
# (3) the downstream gate: uhdm2rtlil's Yosys plugin must produce the same
# result from slang-uhdm's database as from Surelog's on every uhdm2rtlil test
# except the ones the baseline records otherwise (scripts/downstream_uhdm2rtlil.py,
# verdicts compared against results/downstream_uhdm2rtlil.csv); (4) the sv-tests
# stage: every test in results/golden_svtests.csv through scripts/check_svtests.py
# (Surelog with sv-tests' own recipe, cached; slang-uhdm; uhdm-cmp + uhdm-strictcmp)
# compared against that baseline. The sv-tests checkout is prepared once by
# scripts/setup_svtests.sh (third_party/sv-tests; SVTESTS_ROOT overrides); a
# full gate without it fails, a --corpus run of other stages does not need it.
#
#   tests/sweep.sh [--jobs N] [--workdir DIR] [--filter REGEX] [--corpus probe|surelog|uhdm2rtlil|downstream|svtests]
#
# --corpus takes one stage or a quoted list of stages, run in the order given
# (--corpus "probe surelog uhdm2rtlil svtests": every stage but downstream).
#
# --jobs defaults to one job per core, limited by memory (SWEEP_GB_PER_JOB,
# default 5 GB a job). First run on a machine: Surelog builds every golden
# database (the long part) and the harness caches them under
# ~/.cache/slang-uhdm-goldens (GOLDEN_CACHE=<dir> relocates). Every later run
# is served from the cache. Tool and corpus locations resolve relative to
# this repository (third_party/Surelog, third_party/uhdm2rtlil, build/); the
# variables SURELOG, UHDM_CMP, UHDM_DUMP, SLANG_UHDM, SURELOG_ROOT and
# UHDM2RTLIL_TESTS override them. Since the strict flip (2026-09-24) a row or
# case is equal only when uhdm-cmp AND tools/uhdm-strictcmp read it equal; the
# rows that are judge-equal but not strict-equal are STRICT_NOTEQUAL in the
# baselines (the explicit residue). The baselines record the measured state of
# this branch's pin set, open rows included: on a matrix that has not converged
# a row the baseline records as not equal stays visible in every count and
# does not fail the run. Exit status 1 on any probe case uhdm-cmp does not
# read equal that the baseline does not record so, on a missing stage of a
# full gate, or on any regression against a baseline in any stage
# (scripts/compare_results.py, given the same --filter: a baseline row the run
# did not produce is a regression): do not commit on a nonzero exit.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/.." && pwd)
JOBS=$(python3 -c "import sys; sys.path.insert(0, '$ROOT/scripts'); import verify_golden as vg; print(vg.default_jobs())")
WORKDIR=${TMPDIR:-/tmp}/slang-uhdm-sweep; FILTER=""; CORPORA="probe surelog uhdm2rtlil downstream svtests"; FULL=1
SVTESTS_ROOT=$(python3 -c "import sys; sys.path.insert(0, '$ROOT/scripts'); import verify_golden as vg; print(vg.svtests_root())")
while [ $# -gt 0 ]; do
    case "$1" in
        --jobs) JOBS=$2; shift 2 ;;
        --workdir) WORKDIR=$2; shift 2 ;;
        --filter) FILTER=$2; shift 2 ;;
        --corpus) CORPORA=$2; FULL=""; shift 2 ;;
        *) echo "usage: $0 [--jobs N] [--workdir DIR] [--filter REGEX] [--corpus probe|surelog|uhdm2rtlil|downstream|svtests]"; exit 2 ;;
    esac
done
mkdir -p "$WORKDIR"
rc=0
# The law index (tests/LAWS.md) must be regenerated with
# every landing that adds or renames a law, an case or a pass README.
python3 "$ROOT/scripts/law_index.py" --check || rc=1
for c in $CORPORA; do
    if [ "$c" = probe ]; then
        echo "== probe cases (tests/probe, cached goldens), jobs=$JOBS, out=$WORKDIR/probe.csv"
        rm -f "$WORKDIR/probe.csv"
        python3 "$ROOT/scripts/check_probe.py" --jobs "$JOBS" --workdir "$WORKDIR/probe" \
            --out "$WORKDIR/probe.csv" --baseline "$ROOT/results/golden_probe.csv" \
            ${FILTER:+--filter "$FILTER"} || rc=1
        if [ -f "$WORKDIR/probe.csv" ]; then
            echo "== probe vs golden_probe.csv"
            python3 "$ROOT/scripts/compare_results.py" "$WORKDIR/probe.csv" "$ROOT/results/golden_probe.csv" \
                ${FILTER:+--filter "$FILTER"} || rc=1
        else
            echo "== probe: no csv written"; rc=1
        fi
        # The evidence tree (tools/probe, the sources of earlier passes that
        # are not gate cases) in both views, and the gate's own cases
        # (tests/probe, compared above in the definition view) in the
        # elaborated view: no run may die (a signal, a
        # timeout, exit 5, an exception before the export) except on the
        # cells results/known_deaths.txt lists, and a listed cell must still
        # die (scripts/evidence_census.py). A --filter run skips it.
        if [ -z "$FILTER" ]; then
            echo "== evidence cells (tools/probe in both views, tests/probe in the elaborated view): deaths, jobs=$JOBS, out=$WORKDIR/evidence.txt"
            python3 "$ROOT/scripts/evidence_census.py" --jobs "$JOBS" --workdir "$WORKDIR/evidence" \
                --list "$WORKDIR/evidence.txt" || rc=1
        else
            echo "== evidence cells: skipped (--filter)"
        fi
        continue
    fi
    if [ "$c" = svtests ]; then
        if [ ! -d "$SVTESTS_ROOT/tests" ]; then
            if [ -n "$FULL" ]; then
                echo "== svtests: no sv-tests checkout at $SVTESTS_ROOT: run scripts/setup_svtests.sh (a full gate needs this stage)"; rc=1
            else
                echo "== svtests: no sv-tests checkout at $SVTESTS_ROOT (scripts/setup_svtests.sh), stage skipped"
            fi
            continue
        fi
        echo "== svtests: results/golden_svtests.csv rows through scripts/check_svtests.py, jobs=$JOBS, out=$WORKDIR/svtests.csv"
        python3 "$ROOT/scripts/check_svtests.py" --jobs "$JOBS" --workdir "$WORKDIR/svtests" \
            --out "$WORKDIR/svtests.csv" --svtests "$SVTESTS_ROOT" ${FILTER:+--filter "$FILTER"} || rc=1
        continue
    fi
    if [ "$c" = downstream ]; then
        echo "== downstream: uhdm2rtlil (Yosys plugin) on slang-uhdm's vs Surelog's databases, jobs=$JOBS"
        python3 "$ROOT/scripts/downstream_uhdm2rtlil.py" --jobs "$JOBS" --workdir "$WORKDIR/downstream" \
            --out "$WORKDIR/downstream.csv" --baseline "$ROOT/results/downstream_uhdm2rtlil.csv" \
            ${FILTER:+--filter "$FILTER"} || rc=1
        continue
    fi
    out=$WORKDIR/$c.csv
    echo "== $c: both modes, jobs=$JOBS, out=$out"
    python3 "$ROOT/scripts/verify_golden.py" --corpus "$c" --mode both --jobs "$JOBS" \
        --out "$out" --workdir "$WORKDIR/$c" ${FILTER:+--filter "$FILTER"} || { rc=1; continue; }
    case $c in
        surelog) base=$ROOT/results/golden_surelog.csv ;;
        uhdm2rtlil) base=$ROOT/results/golden_uhdm2rtlil.csv ;;
    esac
    echo "== $c vs $(basename "$base")"
    python3 "$ROOT/scripts/compare_results.py" "$out" "$base" ${FILTER:+--filter "$FILTER"} || rc=1
done
hits=$(grep -rl 'golden cache hit' "$WORKDIR" --include=cmds.txt 2>/dev/null | wc -l)
total=$(find "$WORKDIR" -name cmds.txt | wc -l)
echo "golden cache: $hits of $total runs served from the cache"
exit $rc
