---
name: bump-matrix
description: "How to move a slang-uhdm dependency pin (slang, Surelog with its UHDM, uhdm2rtlil) or cut a release row: update the submodule, rebuild, let the golden cache rebuild, measure against the old baselines, converge every row the pin moved, then re-baseline and record the matrix. Use when a tool version changes or a release is prepared."
---

# Moving a pin or cutting a release

The equivalence result is a property of the exact pin set. Moving one pin
invalidates the claim until the gate is clean again on the new set. A pin
move happens on a `dev/<matrix>` branch, named after the four versions; the
branch records what the pin moved and converges it; a release is cut only
when no row is open.

## 0. Choose the pin set

- **The anchor is a Surelog release with the UHDM release it carries.** The
  tool's claim is "the database of Surelog version X"; UHDM is Surelog's
  submodule and moves with it.
- **uhdm2rtlil is the prover: take its newest release whose UHDM schema is
  the schema of the anchor.** Its plugin reads both databases of the
  downstream stage, and UHDM's reader does not detect a schema mismatch
  (its version check compares a constant). A uhdm2rtlil release pins a
  Surelog commit between two Surelog releases, so compare schemas, not
  version numbers:

      U=third_party/Surelog/third_party/UHDM      # after fetching both commits
      git -C $U diff --stat <UHDM of the anchor> <UHDM the uhdm2rtlil release pins> -- model templates/UHDM.capnp scripts

  No output: the pair is safe. Any change under `model/` or in the capnp
  template: that uhdm2rtlil release cannot prove this anchor; take an older
  uhdm2rtlil release, or a newer anchor.
- **slang: its newest release.** Move slang alone first when you can: with
  Surelog fixed, every golden stays valid and the sweep shows only slang's
  effect.
- The sv-tests pin (`scripts/setup_svtests.sh`) is part of the matrix and
  moves only on the user's decision.

## 1. Move the submodule

    cd third_party/<slang|Surelog|uhdm2rtlil> && git fetch && git checkout <tag or commit> && cd -
    git submodule update --init --recursive      # Surelog carries UHDM; uhdm2rtlil carries its Yosys fork
    git add third_party/<name>

Surelog and UHDM move together: UHDM is Surelog's submodule, and a `.uhdm`
file interops only with the UHDM commit that wrote it. A UHDM schema change
makes every old database unreadable; the cache handles that (below), but any
`.uhdm` kept outside the cache is garbage after the bump.

## 2. Rebuild everything that links the moved tool

    cmake --build build -j <N>                                  # slang-uhdm and tools/uhdm-strictcmp (both link UHDM)
    make -C third_party/Surelog release CPU_CORES=<N>         # when Surelog/UHDM moved: producer, uhdm-cmp, uhdm-dump
    (cd third_party/uhdm2rtlil && make CPU_CORES=<N>)         # when uhdm2rtlil moved: its Yosys, its Surelog, the plugin

`slang-uhdm --version` must print the new versions. After a UHDM move, build
from clean directories (`rm -rf build third_party/Surelog/build
third_party/Surelog/dist`): UHDM generates its headers, and an incremental
build keeps the old ones (the compile fails on a name the new schema added,
or Surelog still prints the old version).

## 3. Let the golden cache rebuild

The cache key holds Surelog's version line. After a Surelog or UHDM move the
first full sweep rebuilds every golden (the long part: both corpora in
two modes, every probe case, every sv-tests row); nothing to
do by hand, and the old entries stay valid for the old matrix (a different
`GOLDEN_CACHE=<dir>` per matrix keeps them apart). A slang-only move leaves
every golden valid: only our side changes.

The long part need not wait for the old matrix's last landings. A second
worktree at the branch head, its submodules checked out at the new pins and
built there, runs the stages against the new Surelog while the main checkout
still lands on the old pins; the goldens it builds go into the shared cache
(the key holds the producer's version and commit, not the checkout), so the
recording sweep of step 4, taken in the main checkout on the final head, is
a cached one. Its counts are a preview, not the record: the record is the
sweep on the head the pin-move commit stands on. The goldens of a matrix
nobody builds any more are the one thing in the cache that may be removed,
on the user's word.

## 4. Measure and record what the pin moved

    tests/sweep.sh --workdir /tmp/bump > /tmp/bump.log 2>&1
    grep -E 'regressions=|CONVERSION|REGRESSION|CHANGE' /tmp/bump.log

The compare lines are the whole effect of the pin:

- slang moved: differences come from slang's model (a changed fold, a changed
  diagnostic making a test `SLANG_REJECT`, a changed location). Each is a
  convergence target (converge-group) or a scope decision for the user
  (rejects are out of scope by rule).
- Surelog or UHDM moved: the goldens changed. A row that regressed means
  Surelog now writes something else; decode the new behaviour from the new
  Surelog source and land it as a law, switched like every other, so the
  older matrix stays reproducible with the switch off.
- uhdm2rtlil moved: new tests appear as rows absent from the baseline (a
  regression unless EQUAL); the downstream verdicts may change with its Yosys.

This sweep exits nonzero: that is the measurement. Record it in the commit
that moves the pin, so the branch carries its own truth and the gate works
again from a fresh clone:

    cp /tmp/bump/surelog.csv results/golden_surelog.csv;  cp /tmp/bump/uhdm2rtlil.csv results/golden_uhdm2rtlil.csv
    cp /tmp/bump/probe.csv results/golden_probe.csv;      cp /tmp/bump/svtests.csv results/golden_svtests.csv
    cp /tmp/bump/downstream.csv results/downstream_uhdm2rtlil.csv
    grep -c '/home/\|/tmp/' results/golden_{surelog,uhdm2rtlil,probe,svtests}.csv results/downstream_uhdm2rtlil.csv   # 0 in each: the harness writes no machine path
    grep -E '^(REGRESSION|CONVERSION|CHANGE|ONLY-FRESH)' /tmp/bump.log > results/moved_by_<pin>.txt   # what the pin moved, row by row

(`ONLY-FRESH` rows are tests the new Surelog pin added. The downstream stage
prints no compare lines of that form: add the rows whose verdict differs
between the old and the new `results/downstream_uhdm2rtlil.csv`.)

The baselines now say `CMP_NOTEQUAL`, `NOT_EQUAL`, `DIFFERENT` or `DIVERGENT`
for every row the pin opened. Nothing is hidden and nothing is green that was
not measured equal: an open row is a row of the baseline that is not equal.
A second sweep on the recorded baselines must exit 0 with `regressions=0`.

## 4b. Converge the open rows

From here every landing is the ordinary one (land-change): the gate holds
every equal row, a pass may only move rows toward equal, and each conversion
is promoted by the commit that earned it. Census the open rows
(`scripts/census.py`), cluster them and drive the count down
(converge-group). The count of open rows is the state of the matrix:

    for f in results/golden_surelog.csv results/golden_uhdm2rtlil.csv; do awk -F, '$3=="CMP_NOTEQUAL"||$3=="STRICT_NOTEQUAL"' $f | wc -l; done
    awk -F, '$2=="NOT_EQUAL"' results/golden_probe.csv | wc -l;  awk -F, '$2=="DIFFERENT"' results/golden_svtests.csv | wc -l

A release needs every both-compile row equal, or listed with its cause in
results/README.md ("Tests that are not equal": the cause lies in slang or in
Surelog, not in the exporter). Until then the branch stays `dev/`,
the README says the matrix is in convergence and gives the measured rates.

## 5. Cut the release

When no row is open: one commit with the documents that state versions:
README.md (the test-status table and a new row in the Versions table),
results/README.md (the versions in its title, the row counts, the tests
that are not equal), GOLDEN_EQUIVALENCE.md §3.3
(`scripts/accounting.py --md`). The tag is the matrix name,
`slang-v<A>-surelog-v<B>-uhdm-v<B>-uhdm2rtlil-v<C>`, on that commit; the
branch is `dev/<the same name>`. The row names the four tool versions;
commits are not listed, the version pins them. Merging to `main`, tagging
and pushing happen on the user's instruction.
