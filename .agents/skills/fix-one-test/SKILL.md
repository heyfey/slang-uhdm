---
name: fix-one-test
description: "How to make one not-equal slang-uhdm test or probe case EQUAL to Surelog's golden: find the first divergence, decode Surelog's structure and source, prove the rule on a golden grid, land it as a switched law with cases, gate it. Use for any CMP_NOTEQUAL, STRICT_NOTEQUAL, DIFFERENT or NOT_EQUAL row."
---

# Fixing one test

The exporter reproduces Surelog. A fix is a transcription of what Surelog
does, proven on Surelog's own output, never a guess at what it should do.
Direction discipline in every diff and log: **LHS, `-`, golden = Surelog;
RHS, `+` = ours.** Say it in your notes each time.

Parallelism comes from the machine and the operator (AGENTS.md, "Machine and operator settings").

## 1. Reproduce and read the first divergence

Single-file case:

    WORK=$SCRATCH/x scripts/converge.sh <case>/dut.sv       # prints DUMP_MATCH|DUMP_DIFF and PASS_CMP|CMP_FAIL
    head -n 20 $SCRATCH/x/cmp.log                           # the first divergence: LHS: <Surelog object>  RHS: <ours>

Corpus or sv-tests row: run the harness with `--filter` (see claim-equal §3),
then in the row directory `<workdir>/<corpus>/<mode>/<Test>-*/` read
`cmds.txt` (line 1 names the golden cache dir, line 2 the slang-uhdm command)
and rerun the command yourself.

STRICT_NOTEQUAL (uhdm-cmp equal, strict different):

    build/uhdm-strictcmp <golden>.uhdm <ours>.uhdm | head -n 30   # first differing field, lhsPath:/rhsPath: parent chains, per-field tally

Reading `cmp.log` (UHDM's SafeCompare): `RHS: <null>` on a singular field
means ours lacks an object Surelog has at that slot; a vector size mismatch
prints both **containers**, not the element; a `hier_path` on the left with a
full object on the right is a path-element count mismatch. Read the owner
kind's generated `Compare` (`third_party/Surelog/third_party/UHDM/build/generated/src/<kind>.cpp`)
before naming the field. Compare reads VpiType, VpiName, VpiDefName and
per-kind fields, never VpiFullName, VpiFile, line or column; VpiDecompile is
read; no Compare reads VpiParent, so sharing versus copying is invisible to
uhdm-cmp and visible only to the strict comparator.

## 2. Decode Surelog's structure from its dump

    grep -n -A6 '<kind>: (<name>)' $SCRATCH/x/surelog.dump      # every occurrence with context
    awk '/\|uhdmtopModules:/{v="ELAB"} /weaklyReferenced/{v="TAIL"} {print v, $0}' $SCRATCH/x/surelog.dump | less

Both views matter: `allModules` is the definition view, `topModules` the
elaborated view, and the `weaklyReferenced` tail is unreachable to the judge
(never count it). Count what the dump hides: object multiplicity, parent
chains, `vpiInstance` occurrences. The dump synthesizes `vpiFullName` from the
parent chain, so a naming difference is often a parenting difference: check
`vpiParent` first.

## 3. Decode the rule from Surelog's source

Find the Surelog code that writes the object (`third_party/Surelog/src/`,
the UHDM writer and the elaboration listeners), and cite `file:line`. The
rule you land must name that site. If the brief or an earlier note names a
mechanism, treat it as a question: briefs have been wrong about "missing
object" versus "null vector" and "listing" versus "link".

## 4. Prove the rule on a golden grid before coding

Write cases under `tools/probe/r11u<N>repro/cases/<grid>/<case>/dut.sv`, one
axis per case: declaration order, names, scopes (package, module, generate,
function), typedef versus anonymous, parameter versus signal use, single
versus multiple instances, def view versus elab view. Run every case through
`scripts/converge.sh` on the **pristine** binary and record the verdict per
cell. Calibrate: a census or scorer that compares golden to golden must read
0 differences before its reading of ours means anything. The grid names the
predicate; a case that agrees with golden by a different mechanism is not a
case that tests the law.

## 5. The rule is general, not the test's shape

The fix is the smallest correct change for the **root cause**: the general
rule of Surelog's output that the target test is one instance of. It is not
the smallest change that makes the target test equal. The judge is golden:
Surelog's database is the specification, its source is not. Reading
Surelog's source is the fastest way to learn where a rule starts and stops,
and the site comment records what was read; but a law is not right because
it cites a line, nor wrong because it cites none, and reproducing Surelog's
code is not the aim.

Every clause of the predicate is justified by golden cells, as one of:

- **A boundary golden shows**: a minimal pair of cells that differ in that
  property alone, where golden does the thing on one side and not on the
  other.
- **An abstention**: golden does the same just outside the clause, and the
  law does not reproduce it there yet. The cell is kept as a residue case
  and the README names the gap.

A clause with neither, such as "exactly two ranges" or "no nested pattern"
added because another test regressed without it, or copied from the target
test, is not measured: the property that matters may be another one that
varies together with it (three ranges, or two indices?). Add the cells that
separate the candidates (the source says which to try). A law that still
holds such a clause does not land: deliver the README and the cases without
its code. The usual signs are a predicate that spells the target test's
shape and a law whose only mover is its target test.

Draw the grid of §4 from the construct's axes, not from the target test,
and report the law's **coverage**: of the cells where golden shows the
behaviour, in how many the law reproduces it.

The clauses are also written where the gate reads them: the file `CLAUSES`
in the pass directory (`tools/probe/<pass>/CLAUSES`), one line per clause
of every law of the pass,

    <law> | B | <the clause, as in the code> | <case> | <case>
    <law> | A | <the clause> | <residue case> [| <residue case>]

`B` a boundary with its minimal pair, `A` an abstention with its residue
case; a case is a path from the repository root (a case directory or a
file). `scripts/law_index.py --check`, which the sweep runs, fails when a
law with a site in the source has no line, a line names no such law, a
boundary does not name two cases, or a case does not exist. The file says
that every clause has its evidence on disk; whether a pair is minimal and
what golden shows on it is still read by the verifier and at landing.

## 5a. Implement the smallest switched change

At the emitter site:

    // § <lawName><N> — <what Surelog does, Surelog file:line, what the grid measured, what abstains>
    if (<predicate> && lawOn(<N>, "R11U<N>_<LAW>_OFF")) {
        lawTrace(<N>, "§ <lawName><N>", <detail>);     // optional, one line per firing or abstention
        ...
    }

`lawOn`, `fixOn`, `lawFixOn` and `lawTrace` come from `src/law/LawSwitch.h`
(included by every emitter file); per-pass state goes in its own section of
`src/law/LawState.h`, never in a new header. The law name ends in the pass
number; the switch is `R11U<N>_<LAW>_OFF`; `R11U<N>_OFF` drops the whole pass.
With no variable set the output must be the same as if the switch did not
exist. Never change a default silently: anything that changes the database
on sources outside the grid is a mover you must predict.

## 6. Predict, build, gate

1. **Predict movers by name** from the pristine databases before building:
   which corpus rows, probe cases and sv-tests rows contain the shape.
2. Build (`cmake --build build -j <N>`, `Built target`), freeze a copy.
3. Re-run the grid on the new binary: every case moves toward golden, none
   away; residues (cases still wrong on both binaries) are listed, not hidden.
4. Run the gate (claim-equal §4). Working alone, that is the full gate.
   As the implementer of a campaign pass that a verifier follows, run the
   stages your law can reach, not all five: the probe stage always
   (`tests/sweep.sh --corpus probe`, two minutes), the suite stage or
   stages your target rows stand in, and the sv-tests stage only when
   sv-tests rows are among your targets or your law can reach them; say
   in the report which stages you ran, and predict the movers of the
   others by name. The verifier's gate reads every stage but the
   downstream one and the master's landing gate reads all five (the sweep
   lock is what a campaign waits on: AGENTS.md).
   Every mover must be one you predicted; an unpredicted mover means the
   predicate is wider than the law.
5. Boundary: the probe stage of the sweep runs every probe case; only your
   pass's cases may move, and any earlier case that moves must move toward
   golden (re-judge it against its golden by hand).

## 7. Land (the land-change skill has the master's exact steps)

- Cases that judge EQUAL or STRICT_NOTEQUAL on the new binary move to
  `tests/probe/r11u<N>repro/cases/<grid>/<case>/dut.sv` (`git mv`, source
  files only) with a `LAW` file naming the law, one name per line. A test
  exists in one place: a comment names the `tests/probe/` path for a moved
  case and the `tools/probe/` path for a grid whose README and residues stay.
- `tools/probe/r11u<N>repro/README.md`: verdict, the laws (name, switch,
  Surelog file:line, the rule, what abstains), the grid table, the predicted
  and observed movers, the residues with their first differing object, the
  sweep summary. The README is where the next agent learns why the law exists.
- `python3 scripts/law_index.py && python3 scripts/law_index.py --check`.
- Promote converted rows (claim-equal §5) and commit everything in one commit
  whose message names `§ <lawName><N>`.

## Emitter facts that break naive fixes

- `currentScope` is stale throughout `emitInstance`: a name bind during
  elaborated emission reads garbage. Resolve from the instance body instead.
- Never call `getDefaultSpecialization` in a probe or census: it mints objects.
- Do not force AST binding during the definition phase: it changes later emission.
- Surelog's naming is context-dependent (`pkg::pkg::` in one context, not in
  another). Do not "fix" names uniformly; the goldens of earlier passes break.
- `any_cast` in UHDM is IS-A: dispatch on `UhdmType()`.
- A law that helps test Y and regresses test X has found a missing
  distinguisher: X and Y differ in a property the predicate lacks. Two tests
  differ in many properties, so the `diff` of their sources only lists
  candidates: "X has three ranges, Y has two" is a symptom. Find the property
  with minimal pairs on golden (Surelog's source says which to try) before
  writing the clause (§5). Revert-and-refine, never revert-and-abandon.
- Difficulty is layers, not dump lines: a 100-line dump diff has decomposed
  into three rules more than once. Fix the first divergence, re-run, repeat.
