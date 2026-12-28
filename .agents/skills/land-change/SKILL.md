---
name: land-change
description: "How the master integrates a verified slang-uhdm fix into the main tree: apply, build, full gate, byte comparison against the control sweep, promotion of converted rows, law index, one commit with explicit paths, control rotation, scratch pruning. Use for every landing and for any commit that touches src/, results/ or tests/probe/."
---

# Landing a change

One patch at a time, from the main tree at HEAD, every step a gate: stop at
the first red. While a verified patch is applied and its gate runs, the
main tree takes no other commit: a change of the skills, the harness or a
document waits for the landing commit and a clean tree (or is made in a
worktree of its own), so that the head a landing was gated on is the head
it is committed on. Parallelism comes from the machine and the operator
(AGENTS.md, "Machine and operator settings").

A patch is verified against the HEAD it lands on. When another pass landed
after the verifier's base, rebase the patch first (`git apply -3`; a conflict
where two passes appended at the end of `src/law/LawState.h` keeps both
sections, then check the braces balance and regenerate `tests/LAWS.md`), and
`grep` the landed laws for the same rule: two passes that wrote one rule
land the second one hollow.

## 1. Apply

    git status --short | grep -v '^??'                 # must be empty; remove stray ?? files first
    P=/tmp/r11u<N>.verified.patch                       # or r11u<N>.patch when the verifier changed nothing
    git apply -3 $P && git reset -q                     # --3way STAGES; unstage so the commit takes explicit paths
    grep -c '<<<<<<<' $(git diff --name-only -- src include) # 0

Audit the patch: no edits under `results/`; no `.uhdm`, no `.patch`, no header under `src/` other than
the two in `src/law/`; the surface is production files plus
`tools/probe/r11u<N>repro/`, `tools/probe/v11u<N>repro/` and the cases moved
into `tests/probe/`.

## 1a. Check the laws, not only the patch

The gate reads regressions. It does not read whether a law is a general
rule of golden or the shape of its target test (fix-one-test §5,
verify-pass §2). That check is the verifier's, and the master's before
building:

- The verifier's README gives a verdict **per law**. A rejected law is not
  in the patch (`grep` its switch in the applied tree: 0).
- Every clause of every law that lands is listed there as a boundary, with
  the two case paths of its minimal pair, or as an abstention, with its
  residue case, and each law has its coverage on the held-out grid. A law
  without that table does not land: send the patch back.
- Rerun at least one pair per law yourself. `diff` the two sources: the
  diff must show the property the clause names and nothing else. Run both
  cases through `scripts/converge.sh` on the base binary and on the
  verified one: golden must differ across the pair as stated. A pair that
  varies more than its property counts as not measured; write the two
  cells that differ in that property alone, read golden on them, and add
  them and what they show to the verifier's README, or send the law back
  when they do not show the boundary. This step is not a formality: of the
  first thirteen pairs rerun this way, four varied more than one property.
- Sample the axis the verifier's grid varied least (its README lists the
  axes of the grid; the missing one is usually the form of an operand or a
  value). Write twenty held-out cells on it from one base case with the
  one thing changed, and compare what the law ADDS in each (the objects
  the patched output has and the base output lacks) with golden's objects
  at the same place. Do not read the verdict for this: a cell that is not
  equal before and after shows nothing in a verdict, and a law that
  converts no row is judged by this reading alone. A law that adds an
  object golden lacks in a held-out cell goes back for another
  verification round on that axis; do not patch it form by form at
  landing. (On pass 583 this sample found five such cells in 54 after an
  accepting verification with three fixes.)
- Read the held-out cells by the list of ALL objects of the database,
  in both modes, not only by the walk: a law that replaces an object and
  leaves the old one in the serializer writes a file golden does not
  write, and neither comparator nor a dump shows it. Build
  `tools/probe/r11u608repro/idlist.cpp` against the pinned UHDM once;
  `IDLIST=<idlist> python3 tools/probe/v11u608repro/bin/idnew.py
  <golden> <base> <patched>` prints every object key (kind, name, line,
  parent kind) the patched database has more often than golden and the
  base both: it prints nothing, or the patch goes back (the user's
  decision; pass 617 went back for three to five leftover objects in
  every cell its laws fired in).
- What sends a patch back is a cell that is further from golden than the
  base wrote it. A cell the law leaves at the base's bytes, or moves
  toward golden without reaching it, is a residue: name it in the
  verifier's README and in the commit message and land (the user's
  decision: a residue no worse than the base does not hold a landing).
- The commit message says what the held-out grid read (coverage per law,
  cells right before and wrong after: 0) and what the rerun pairs showed.

## 2. Build and freeze

    cmake --build build -j <N> 2>&1 | grep -E ' error |Built target slang_uhdm$'
    md5sum build/slang-uhdm; cp build/slang-uhdm /tmp/land<N>.bin; chmod 555 /tmp/land<N>.bin

A header change rebuilds everything; wait for `Built target`. Never build
while a sweep runs.

## 3. Gate

    SLANG_UHDM=/tmp/land<N>.bin SWEEP_LANDING=1 scripts/sweep_lock.sh tests/sweep.sh --workdir /tmp/int<N> > /tmp/int<N>.log 2>&1; echo rc=$?
    grep -E 'regressions=|CONVERSION|REGRESSION|CHANGE' /tmp/int<N>.log
    python3 scripts/law_index.py --check      # the index is current and every law of the pass has its clause table (CLAUSES)

This is the one full gate of a campaign pass and the only run of its
downstream stage (the implementer ran the stages of its targets, the
verifier every stage but that one): a downstream verdict that moved away
shows here first, and then the patch goes back to its verifier with the
row; it is not repaired at landing.

The probe stage also prints `evidence cells: runs=<n> deaths=<n> ...`: a
`DEATH` or `STALE` line under it fails the gate; a pass that fixes a death
listed in `results/known_deaths.txt` removes its line (or the view it fixed)
in the landing commit.

Required: rc 0, `regressions=0` on all five stages, no downstream verdict
that moved away, the CONVERSION, CHANGE and IMPROVED lines exactly the pass's
predicted movers, and every new probe case judge-equal (a new case that is
not fails the probe stage). On a matrix in convergence the open rows of the
baseline stay open; a landing never adds one. Then compare bytes against the
control (the previous landing's sweep directory; on a machine that has none,
sweep HEAD once first: that sweep is the control):

    for c in surelog uhdm2rtlil downstream; do bash tools/probe/r10oth4repro/byteverify.sh /tmp/int<N>/$c /tmp/<control>/$c | tail -n 2; done

A row whose bytes moved and whose verdict did not (equal before and
after, or open before and after) is read against golden before and after
the patch, by the all-objects list above and by `uhdm-strictcmp --parent
2` (the parent of every object, which the gate does not compare): the
count of differences from golden does not rise in either reading.

Every mover must be one the pass predicted by name. An unpredicted mover is
attributed before anything lands: `uhdm-dump` both databases, strip the work
directory path, sort (order-blind), diff. Scoreboard/default flips order
between runs and is attributed only this way. Re-run the largest rows three
times from their `cmds.txt` command; all hashes agree.

Then the content scan, over all four stages that keep databases (the byte
comparison above does not reach the probe set and sv-tests, and a byte
mover is not yet a content mover):

    SWEEP_LANDING=1 scripts/sweep_lock.sh scripts/content_scan.sh /tmp/int<N> /tmp/<control> /tmp/int<N>.content.txt

It judges our database of every row against our database of the same row
in the control sweep with `uhdm-strictcmp`. A pair that is not
`STRICT_EQUAL` is content the patch moved. In a row that is equal the
gate shows it; in an OPEN row (not equal before and after) nothing else
does, and that is where a law moves an object away from golden unseen.
Every such pair is a row the pass named as a mover, or it is read against
golden (`uhdm-dump` of golden, control and patched at the objects that
moved) before anything lands: toward golden with the law's rule, or the
patch goes back to its verifier with the row. A pass that claims to move
no content (an order fix, a refactor of exporter logic) lands only with
this count at zero. (Pass 608, an order fix, passed the full gate with no
mover and bound six typespec references away from golden in one open
uhdm2rtlil row and in Tnoc; this scan found them, the gate could not.)

## 4. Promote and index

- Converted Surelog or uhdm2rtlil rows: edit the exact row in
  `results/golden_*.csv` (`CMP_EQUAL`, empty detail, strict `equal`). An open
  row that moved toward equal without reaching it (`CMP_NOTEQUAL` to
  `STRICT_NOTEQUAL`, or a changed strict verdict) takes the sweep's row.
- Downstream: a row the gate printed as IMPROVED or as CHANGE (a row that
  had no database of ours before), or that reached IDENTICAL, takes the
  sweep's row in `results/downstream_uhdm2rtlil.csv`.
- Probe: `cp /tmp/int<N>/probe.csv results/golden_probe.csv` (the baseline is
  in the harness's order, so the diff is the promoted rows alone; a diff that
  reorders rows means the copy came from a filtered or different run: stop);
  sv-tests: `check_svtests.py --write` or copy the sweep's csv.
- `python3 scripts/accounting.py --md` (GOLDEN_EQUIVALENCE.md §3.3),
  `python3 scripts/law_index.py` (tests/LAWS.md).
- Documents the landing implies (counts in README.md's table or
  tests/README.md) change in the same commit. Documentation-only work may be
  its own commit.

## 5. Commit with explicit paths

    git add -- src/<files> tests/LAWS.md results/<changed csvs> tools/probe/r11u<N>repro tools/probe/v11u<N>repro tests/probe/r11u<N>repro tests/probe/v11u<N>repro <docs>
    git commit -F <message file>
    python3 scripts/law_index.py && git add tests/LAWS.md && git commit -m 'tests/LAWS.md: the commit column of pass <N>'
    python3 scripts/law_index.py --check      # current
    git status --porcelain | wc -l            # 0

The index records each law's commits by hash, so the landing's own hash can
only be written after the landing exists: the second commit is the rule, not
an amend (an amend changes the hash it just recorded).

Never `git add -A`, never `git stash`. The message names the laws as
`§ name` (the law index reads commits for them); the evidence lives in the
pass README, not in the message.

## 6. Rotate and prune

- The landing's sweep directory becomes the control for the next landing;
  remove the previous control.
- Remove the pass's worktrees (`git worktree remove --force`, `git worktree prune`).
- Prune `/tmp` by an explicit list of this pass's files (never a glob that
  can reach another live pass or a deliverable; copy deliverables to the
  scratchpad first). Never prune the golden cache.
- Refill the agent slot with the next pass at the new HEAD.
