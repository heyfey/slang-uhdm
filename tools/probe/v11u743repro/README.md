# Pass 743 (verifier): FuncStructVal

Base 7e30561d5; the implementer's pass is tools/probe/r11u743repro.  Cells were
run in both modes (default `--nobuiltin`; elab `--elabuhdm`), golden built by
the pinned Surelog with the same flag.  "golden / base / patched" below are
counts of objects or of dump diff lines against golden (`gn`).  Every number
here was measured on the binary delivered with this pass; the implementer's
binary is named "implementer".

## Verdict per law

| Law | Verdict |
|---|---|
| § ternaryLeftoverTakenArm743 | holds; fixed: a member written after a `case` (§ caseStopsLeftover743v) and two evaluations with different leaves (§ leftoverStandsAsideOtherCall743v) now abstain |
| § localReadLeftoverStamp743 | holds; fixed: the leftovers it installs no longer summon elabParamLeftoverRefUnnamed174's copy (§ leftover743SummonsNo174Copy743v) |
| § castLeftoverRefNameFromTaggedPattern743 | holds; the bare-name side added (§ castLeftoverRefNameBareArg743v): one rule, the reference names the scope the argument is looked up from |
| § moduleCopyKeepsArmSpan743 | holds; silent in the default mode on all 13 S cells; a one-property pair (S s01/s02) replaces t19/t01 |

FuncStructVal reads CMP_EQUAL / strict equal in both gate modes on the
verified binary (FuncStructValSimple too).

## The master's items

1. Reproduction: the implementer's binary is the tree's build; FuncStructVal
   CMP_NOTEQUAL on the base, equal both modes on the implementer and on the
   verified binary.  The seven held-out cells read as the master measured
   (y01 tot 549/493/489 FLAG, y03 FLAG, y04 FLAG, y07 FLAG, y02 and y06 SAME).
2. The three breaks.
   - y01 / y04, the struct typespec under the parameter: a leftover the law
     installs made elabParamLeftoverRefUnnamed174 build the parameter's own
     copy, so the base's 272 copy under the ref_typespec (golden's place) was
     not made.  With 174 switched off the implementer reached golden on those
     keys (y04 oo 17 to 13).  Fixed by § leftover743SummonsNo174Copy743v:
     y01 oo 10 (base) / 3 (implementer) / 2, go 66 / 63 / 59, no new identity;
     cases Q q01..q04 STRICT_EQUAL both modes (the implementer: a24 STRICT_NOTEQUAL
     fullname, l_la and b_h FLAG).  A formal member READ (not an arm) keeps
     the base's parameter-parented copy: FuncStructVal reads equal that way
     (the parameter parent is the existing 167/174 convention, invisible to
     both comparators; named residue of those laws, not of this pass).
   - y03, two constants golden lacks: golden writes no leftover on members
     written after a `case` statement (K k01_case_local against k02_if_local:
     golden writes `a` only against `a b c`; k05 against k06 with the case
     writing the member).  An if, a loop, a while before the write do not stop
     golden (C c1..c4, A a13 a18 a19 convert).  The implementer wrote the arm
     there; § caseStopsLeftover743v abstains, y03 / d0 / d1 / a14 give the
     base's bytes.
   - y07, the element copy: the copy of the caller's element is parented
     where our pattern listing parents the element (none for an enum element
     and a cast element, golden: an operation).  The same move converts the
     implementer's P p02 and T t06 (STRICT_EQUAL; one reached parentless
     constant golden holds under an operation, invisible to both comparators).
     An abstention I tried here cut p02's conversion and was removed.  y07
     stays the implementer's: residue (parentless element copy, P p02, T t06,
     L l09, y07: one object each, `idnew=1`, go lower than the base).
3. Unmoved cells.
   - y02: the base's leftover recorder bails on a local declared without an
     initializer and assigned later (X x01, pn SAME); a local initialized by
     a package parameter is a stated abstention of § localReadLeftoverStamp743.
   - y06: the base stamps no leftover on a struct whose member is written by
     an element or part select (`r.tab[0] = ...`); golden has `tab` 13:31 and
     `a` 6:41.  The law only replaces a stamp the base made; residue of the
     base recorder.
4. Attack grid A (a01..a25, both modes): converted a01 a02 a03 a12 a13 a16
   a17 a18 a19 a20 a21 a22 a23 a24 a25; silent (base bytes) a04 a06 a07 a09
   a10 a11 a14 (case) a05 a05b a05c (two calls); a08 rejected by slang
   (output argument in a constant function), out of scope.  a05: golden
   writes the LAST call's arm under every holder (a05 14:37 x4; a05b swapped
   14:28 x4); the implementer wrote the first call's arm, a span golden does
   not write there: § leftoverStandsAsideOtherCall743v.  Cost: y04 and y05
   lose the implementer's distance (y04 gn 438 base / 332 implementer / 438;
   y05 1142 / 1075 / 1103; a05 350 / 338 / 350): the implementer's b in y04
   matched golden by drain order, the same order gave a05 the wrong arm.
   The last-writer rule itself is left for a pass of its own (W w01, w02).
5. Arm span (S s01..s13): every cell converts both modes; the law is silent
   in the default mode (`unmoved` on all 13) and fires in elab mode on self
   conditions; on another skeleton (s11..s13) it abstains `not own copy` and
   the cells convert.  Residue X x02 (s05, `cfg.Y = cfg.X`): golden shares
   X's arm object for Y, we mint a fresh constant (STRICT_NOTEQUAL file).
6. Reference name: one rule.  Golden names the reference after the scope the
   argument's name is looked up from: n01 qualified, n07 another package,
   n09 qualified in a child: the package; n02 wildcard, n03 explicit, n10
   file-scope import: `work@top`; n08 a bare read in a child: `work@leaf`
   (the definition, not the instance); n04 a module pattern, n05 / n06 the
   compilation unit: no name.  § castLeftoverRefNameBareArg743v writes the
   bare side: n02 n03 n08 n10 gain exactly golden's name (3 dump lines each,
   no other change; CMP_FAIL for other causes), r11u167 pc/c10 and
   r11u151struct D/e02 convert (STRICT_NOTEQUAL fullname to STRICT_EQUAL).
7. Surelog bug (B b1, b2): `r.X = '1;` on an `int unsigned` member of a
   packed struct built by a constant function: golden C
   `vpiDecompile:64'b...0010000000000000000000000000000000000000000000000000000000000001`
   (X = 1), XV `00000000000000000000000000000001`.  LRM 5.7.1 (an unbased
   unsized `'1` fills every bit) and 10.7 / 11.3.3: X is 32'hFFFFFFFF.  Not
   tied to the conditional (b2 plain).  § ternaryLeftoverTakenArm743 already
   abstains on a fill arm (r11u743 t13).
8. Beside 739 / 741 / 742: none of them touches uhdm_main.cpp or
   StmtEmit.cpp; all three append to the end of src/law/LawState.h (keep every
   block); 741's ParamEmit hunk is far from ours.  Wrong-merge cells:
   FuncStructVal testflags, Q q01.

## The verifier's fixes (switch, pair)

| Fix | Switch | Evidence |
|---|---|---|
| § caseStopsLeftover743v | R11V743_CASESTOP_OFF | K k01/k02, k05/k06 golden; moves 7 cells per mode to the base's bytes |
| § leftover743SummonsNo174Copy743v | R11V743_NO174_OFF | Q q01..q04 STRICT_EQUAL (implementer: q01 STRICT_NOTEQUAL fullname, q03 q04 FLAG); also the clone's reference unnamed as 174's clone |
| § leftoverStandsAsideOtherCall743v | R11V743_CALLS_OFF | W w01/w02 golden (last call's arm); w03 the same argument, law kept, STRICT_EQUAL |
| § castLeftoverRefNameBareArg743v | R11V743_BARENAME_OFF | N grid; pc/c10, D/e02 convert |

Switch-off identity (182 cells x 2 modes = 364): every switch of the pass off
gives the base's bytes on 364 of 364; the verifier's switches off give the
implementer's bytes on 364 of 364.  Cells each switch moves: CASESTOP 14,
NO174 34, CALLS 32, BARENAME 16 (both modes).  Exit status: our binary 0
on every cell but a08 (slang rejects it, base the same).

Neighbouring passes' probe cases (174 272 232 302 v302 570 151struct 167 242
714 v714 736 737 738 497; 525 cells, default mode) against the implementer:
523 the same bytes, 2 moved (pc/c10, D/e02, both to STRICT_EQUAL), no
Surelog failure.

## Residues

- the element copy parented where our listing parents the element (y07,
  P p02, T t06, L l09): one reached constant without a parent.
- a member left by two evaluations from different leaves: golden's last
  writer (W w01, w02; y04, y05 keep the base's constants).
- y06 select writes and y02 a local assigned later: the base recorder (X x01).
- s05 a member copied from a member (X x02); c7 an if / else that holds the
  conditional, golden takes the true branch (X x03); two calls of a plain
  computed or formal member write the first call's value (X x04, x05; base
  convention).
- members after a `case` (K): the base's constant golden does not write.

## Mover prediction

Probe stage: tests/probe/r11u167repro/cases/pc/c10 and
tests/probe/r11u151struct/cases/D/e02_mod_import_call convert in both modes;
the new cases of r11u743repro and v11u743repro are new rows, equal.  Surelog
stage: FuncStructVal converts in default and testflags.  uhdm2rtlil and
sv-tests: no mover.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary: exit 0.

    probe      regressions=0 conversions=12 changes=3 only-fresh=49 only-committed=0
    surelog    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

Movers against the prediction: surelog FuncStructVal default and testflags
as predicted; probe c10 and e02 as predicted; ten more probe conversions
that the implementer's laws made (my neighbour run compared against the
implementer, so it could not see them): r11u169repro ml/m09, r11u218dec
RS/r07_member_reread and RS/r08_both, r11u232repro OL/ol12, r11u242repro F/f03
and F/f05, r11vu3repro vK, v11u232repro LX/lx00, lx01, lx03 (NOT_EQUAL or
STRICT_NOTEQUAL fullname to EQUAL); three changes NOT_EQUAL to
STRICT_NOTEQUAL: r11u210repro M/m03 (depth), r11v169repro ml/mb12 (col),
v11u232repro LX/lx04 (file).  49 new rows, all equal.  Google testflags reads
TIMEOUT, as the baseline records.

## Content scan

Against the control sweep of 7e30561d5: 67 pairs moved, 49 of them the new
rows.  Outside the pass's cases: the 12 probe conversions and FuncStructVal
(now equal); m03, mb12, lx04 and lx02 (open, still NOT_EQUAL) read against
their own golden: object counts go down (lx02 oo 162 to 134, go 699 to 677;
m03 3 to 2; mb12 7 to 5; lx04 164 to 136), no new identity, and no dump line
the verified binary gains beyond golden's count (0 in each).  Two
RAW_STRICT_EQUAL pairs (r11u123canon arms/t07_nested_struct_dag16 and the
sv-tests tnoc row, both open and unchanged in status): no law of this pass
fires in either (trace empty), byte order only.

## Landing check (master, land-change 1a)

The verified patch on the head three landings later (passes 739, 741
and 742 beneath it; one textual conflict, the appended sections of
`src/law/LawState.h`, all kept whole). The master's seven held-out
cells (`landing/y01` to `y07`, the cells of items 2 and 3 above) and
the 14 cells of the first pairs, in the default mode and with
`-elabuhdm`, control binary of the head against the landing binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No cell holds fewer of golden's objects than the control.
- y01, y05 and y07 are nearer (golden's objects ours lacks in y07 109
  to 105). y02, y03 and y06 give the control's bytes; y04 differs in
  bytes only (438 dump lines from golden before and after).
- One key stands above golden's and the control's count, the named
  residue of item 2c: in y07 the parentless `constant` at 8:52 (the
  caller pattern's element `sp: types_pkg::Fast`), golden 1, control
  2, landing 3, one new object. It is the element copy golden parents
  under an operation.
- The pass's own 84 cases (both directories, tests and tools) on the
  landing binary against the verifier's binary: every case that reads
  STRICT_EQUAL on the verifier's binary reads STRICT_EQUAL on the
  landing binary (49 per mode). Two residue cells differ in bytes
  (Y/y02_locals, N/n10_wildcard_file_scope), both nearer golden; on
  y02 the head's control binary gives the landing binary's bytes, so
  the difference is the head's, not this pass's.

### The landing gate

One `tests/sweep.sh` (all five stages) for this pass and pass 740, on
the landing binary of both: exit 0, regressions=0 on every stage. The
movers of this pass are the verifier's and no other: FuncStructVal
CMP_NOTEQUAL to CMP_EQUAL (strictly equal) in both modes; twelve probe
cases NOT_EQUAL or STRICT_NOTEQUAL to EQUAL (r11u151struct D/e02,
r11u167repro pc/c10, r11u169repro ml/m09, r11u218dec RS/r07 and r08,
r11u232repro OL/ol12, r11u242repro F/f03 and f05, r11vu3repro vK,
v11u232repro LX/lx00, lx01, lx03); three NOT_EQUAL to STRICT_NOTEQUAL
(r11u210repro M/m03, r11v169repro ml/mb12, v11u232repro LX/lx04); the
49 new probe cases read EQUAL. Content scan against the control sweep
of the head: those rows, and the open probe case v11u232repro LX/lx02
(toward golden, as the verifier read it); no open suite row moved by
this pass.
