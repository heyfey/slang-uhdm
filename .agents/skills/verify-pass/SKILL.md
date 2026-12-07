---
name: verify-pass
description: "How to adversarially verify another agent's slang-uhdm fix before it lands: rebuild both binaries, reproduce every number, attack the law with new cases on legal SystemVerilog, fix what breaks, ship the verified patch and a verdict. Use when you are the verifier of a pass."
---

# Verifying a pass

The implementer's report is a claim. Your job is to break it. About half of
the campaign's landings needed a verifier fix, and several verifiers found
segfaults on legal SystemVerilog that no gate would have shown. Work in your
own worktree at the same base commit, under `tools/probe/v11u<N>repro/`.
Parallelism comes from the machine and the operator (AGENTS.md, "Machine and operator settings").

## 1. Rebuild and reproduce

1. `git worktree add /tmp/wt_v11u<N> <base>`; apply the implementer's patch
   with `git apply -3`; build both the pristine and the patched binary
   (`cmake --build build -j <N>`, `Built target`); freeze copies; record md5s.
2. Reproduce **every** headline number of the implementer's README with your
   own binaries: the grid verdicts per cell, the predicted movers, the gate
   counts. A number you cannot reproduce is a finding, not a typo.
3. Audit the patch for collateral: edits to `results/*.csv`, stray files,
   drivers hard-coding another pass's paths, `rm -rf` on shared scratch, any
   command that dispatches a fenced test (tests/FENCED.md; names only from
   the `FENCED=` line of `tools/probe/r11u107repro/canaudit.sh`).

## 2. Attack the law

Write new cases along axes the implementer's grid did not vary: declaration
order, names (a grid that names everything `a_t`, `b_t` over `A`, `B` is
self-confirming), scopes (package, module, interface, generate, function,
class), one versus several instances or importers, typedef'd versus anonymous,
def view versus elab view, the law's abstain conditions at their boundary.
Run each case through `scripts/converge.sh` on **both** binaries and classify
every cell:

| pristine | patched | meaning |
|---|---|---|
| wrong | right | the law works here |
| wrong | wrong | residue: record the first differing object |
| right | right | not a test of the law unless the mechanism is the law's |
| right | wrong | **a break**: fix it |

A right-to-wrong cell finds a law that is too wide. It does not find a law
shaped on its target test, which is right wherever it fires and fires almost
nowhere else. So audit the predicate too (fix-one-test §5). The judge is
golden, not Surelog's source: a cited line is a lead to check on cells, and
a missing citation is not a fault. Classify every clause of the predicate:

| the clause | what you establish on golden | result |
|---|---|---|
| a boundary | a minimal pair: golden differs across it, nothing else varies | kept |
| narrower than golden: golden does the same just outside it | the cell outside | a gap: named, its case kept as a residue; extend the law when the same code covers it |
| not measured: no pair, or the pair varies two properties at once | write the pairs that separate the candidates | kept, moved to where the pairs put it, or, when you cannot pin it, **the law is rejected** |
| wider than golden | a right-to-wrong cell, or an object golden lacks | a break: fix it |

Build your grid from the construct's axes without looking at the target
tests or the implementer's cases (a held-out grid), and report the coverage:
of the cells where golden shows the behaviour, in how many the law
reproduces it. A law that fires only on its target test and its own cases
is examined clause by clause before anything else.

List the axes of your grid in the README, and vary each: where the
construct stands, how its parts are named, and the FORM of every operand
or value the law reads (every literal form, the operators, the casts, the
system functions, a reference, a nested construct). The axis left out is
where a law is wrong unseen.

Then read your own grid for what it never varies. A grid grows from one
or two templates, and what the template fixes is fixed in every cell
without anyone having chosen it: an optional qualifier that is always
there (pass 606: every port of every pass-through cell was a modport port
`chan.snd c`; golden's boundary was the plain port `chan c`, and the
master's landing check met it by accident), an output that is always
connected, a name that is the same at every level, a default that is
always overridden, one instance, one file. List what ALL your cells have
in common, syntax element by syntax element of the template, and for each
item write the cell that flips it. A property every cell shares is an
axis you did not vary, whether or not it looks related to the law. Judge a cell by what the law ADDS there (the
objects the patched output has and the pristine output lacks) against
golden's objects at the same place, not by the cell's verdict: a cell
that is not equal before and after has the same verdict whether the added
object is golden's or not, and for a law that converts no row this reading
is the only evidence. An added object golden lacks, or has with another
name or pointing elsewhere, is a wider-than-golden cell even when the
cell was wrong before.

Also run the implementer's own cases with the law switched off
(`R11U<N>_<LAW>_OFF=1`): the output must equal the pristine binary's byte for
byte, or the switch does not cover the change.

## 3. Fix breaks yourself

A pristine-right, patched-wrong cell on legal SystemVerilog is fixed by you:
the smallest switched change, the implementer's law name kept, your fix
under the same switch or a `fixOn(<N>, "R11V<N>_<X>_OFF")` of its own. Re-run
the whole battery (the implementer's grid, your attack grid, the gate with
claim-equal §4). Working alone, the gate is the full gate. As the verifier
of a campaign pass, run every stage but the downstream one:

    tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests" --workdir <dir>

Yours is the first run of the pass over the stages the implementer left
out (it ran the probe stage and the stages of its targets). The downstream
stage runs once a pass, in the master's landing gate: the target is the
equal database, and a downstream verdict can move only on a uhdm2rtlil
row whose database bytes moved. When the pass moves the bytes of rows
that stay not equal, name them in your report and read each against
golden (toward or away, line by line on the dumps): that is where a
downstream verdict could move, and where a law moves an object away from
golden with no verdict showing it. `scripts/content_scan.sh <your gate's
directory> <a sweep directory of the base binary> <out>` (through the
sweep lock) lists them: every row whose database differs in CONTENT from
the base binary's; the master keeps a sweep of the base (the control).
Every listed row that the pass did not name as a mover is read against
golden; a pass that claims to move no content needs the list empty. Regenerate `tests/LAWS.md` after your last README
edit and before the run (a stale index fails it for nothing). Ship `/tmp/r11u<N>.verified.patch` = `git diff <base>`
of the fixed tree.

## 4. Verdict

`tools/probe/v11u<N>repro/README.md`: ACCEPT, ACCEPT-WITH-FIX (what broke,
the fix, the re-run numbers) or REJECT (what could not be reproduced, what
breaks without a fix, or a clause that could not be pinned on golden); the verdict is
given **per law**, and a rejected law is taken out of the verified patch
(its code, its switch, its cases under `tests/probe/`; its grid and what was
measured stay under `tools/probe/` for the next pass) so the other laws can
land; the clause table per law with the coverage, and the same table as
the `CLAUSES` file the gate reads (fix-one-test §5: the implementer's file
with your verdicts applied, a rejected law's lines taken out, your fixes'
clauses added with their pairs); the attack grid table; the
residues ranked; the switch-off identity check. The final text of the report is the numbers, not
prose. Your cases that judge EQUAL or STRICT_NOTEQUAL on the verified binary
move to `tests/probe/v11u<N>repro/...` with a `LAW` file, like the
implementer's.
