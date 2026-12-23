# Pass 639 verifier (v11u639repro): ACCEPT-WITH-FIX

Verifier of r11u639repro (slot D, base 972721929, Surelog and UHDM v1.96;
the implementer's patch applied and rebuilt on the base).  Direction
everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.  Every grid cell is
run in both modes (Surelog `-parse -sv -nobuiltin -nocache [-elabuhdm]`,
ours `--single-unit --nobuiltin [--elabuhdm]`) and judged by uhdm-cmp, the
strict comparator and the list of all objects (`tools/probe/v11u608repro/bin/idnew.py`:
an object of ours that neither golden nor the base has, unreachable ones
included).

## Verdict per law

| law | verdict |
|---|---|
| castPatternUnderCastOp639 (implementer) | ACCEPT-WITH-FIX: eight verifier laws below |
| castPatAbstain639v | new (R11V639_ABSTAIN_OFF) |
| castPatTsKnown639v | new (R11V639_TSKNOWN_OFF), a guard: no cell moves with it alone |
| castPatVecFold639v | new (R11V639_VECFOLD_OFF) |
| castPatInstallAbstain639v | new (R11V639_INSTALL_OFF) |
| castPatHoldCa639v | new (R11V639_HOLDCA_OFF) |
| castPatCallArgByPort639v | new (R11V639_CALLARGPAT_OFF) |
| castPatStampRef639v | new (R11V639_STAMPREF_OFF) |
| castPatIndexCloneCollected639v | new (R11V639_IDXGC_OFF) |

`R11V639_OFF=1` turns all eight off and gives the implementer's binary's
bytes; `R11U639_CASTPAT_OFF=1` or `R11U639_OFF=1` gives the base's bytes
(measured on every case below, both modes: 332 of 332 byte-identical each).

## Reproduced

- The implementer's grid (39 cases C, 11 residues R), both modes: 39
  STRICT_EQUAL, the 11 residues as the implementer reports them (unchanged by
  every verifier law: the verdict lists are identical).
- Surelog suite, CastAssignmentPattern default and testflags:
  CMP_NOTEQUAL to CMP_EQUAL (filtered surelog stage, regressions=0
  conversions=2).

## What broke and the fixes

Attack grid: cases V (v01 to v69), H (a keyed vector typedef cast under
every holder kind), F (the elaborated continuous-assignment fold), I (a
cast in a select index), under `tests/probe/v11u639repro/cases` (strictly
equal, 50) and `tools/probe/v11u639repro/cases` (open, 61).

1. **§ castPatAbstain639v** (EmitHelpers.h castPatExprCtx639).  Four forms
   where golden does not write the law's tree, or writes one the law cannot
   type, and the implementer's binary added objects:
   a keyword-type key under a cast (`ti_t'{int: 7, ...}`; golden:
   unsupported_expr; bare it is a pattern, v46 equal on both binaries);
   a `type(o)'{...}` target (golden: unsupported_expr; v52 against v52b);
   a type-parameter target (golden types the cast through the parameter,
   `work@dut.T`; ExprEmit abstained but the ModuleEmit arms fired, adding
   an object; v23, v55 against v62); a class-scope typedef target (golden:
   unsupported_typespec `C::cs_t`; the two views disagreed; v50 against v63).
   All now at the base's bytes.
2. **§ castPatTsKnown639v** (EmitHelpers.h castPatTsKnown639, used by the
   three ModuleEmit arms): an arm fires only where the ExprEmit site finds
   the target's typespec by the same lookup.  With castPatAbstain639v on it
   moves nothing; with both off v23 and v55 differ.  Kept as the invariant
   between the two sites (the class of v50's break).
3. **§ castPatVecFold639v** (ModuleEmit.cpp, the elaborated continuous
   assignment fold).  The implementer folded every vector target.  Golden
   folds a keyed pattern only for an unsigned 4-state target with a
   `default` key alone (f01, f03, f20; a value that is not constant does
   not fold, f15); a 2-state target (f02, f09, h17), a signed one (f04),
   an index key (f11) keep the tree.  A
   positional pattern folds; to a 2-state target it folds to its LAST bit:
   `BIN:<0|1>`, size 1, constant type binary, no decompile (f07, f19;
   UHDM's adjuster casts the value to the bit typespec).
4. **§ castPatInstallAbstain639v** (ExprEmit.cpp at the law, helpers in
   EmitHelpers.h).  A keyed vector cast under a holder
   updateParentWithReducedExpression installs into (operation, part or bit
   select, return, case, case item): golden installs the folded constant
   (UINT located at the cast); ours installed it too, but left the replaced
   op75 copy, its constants, a logic_typespec and its references attached
   nowhere (h01 elaborated).  The law abstains there: base bytes (h01, h02,
   h05, h06, h07, h09, h14, h18, h19, f12).  Under an `if` condition and a
   function argument golden installs nothing and the law fires (h03, h04).
5. **§ castPatHoldCa639v** (uhdm_main.cpp, the hold).  With the fold of 3,
   every cast the law leaves under an elaborated continuous assignment is
   one whose reduction fails; the adjuster minted a constant for it that is
   attached nowhere (f02 elaborated).  The hold now covers that parent.
6. **§ castPatCallArgByPort639v** (ModuleEmit.cpp, § connCallOpArgByPort636's
   walk): a cast over a keyed pattern in a call argument of a port actual
   names its typespec references through the formal, as golden (v38, v38b).
7. **§ castPatStampRef639v** (ExprEmit.cpp, the call-argument stamp): the
   formal's stamp replaced the cast's reference and left it attached nowhere
   (v38, v38b, v68: a `ref_typespec ^operation` neither golden nor the base
   has).  The replaced one is erased.
8. **§ castPatIndexCloneCollected639v** (uhdm_main.cpp, around the
   elaborator).  UHDM's bit_select clone reduces the index to bind the
   element (`eval.reduceExpr(VpiIndex())`, classes.py); a cast over a
   pattern there reaches foldPatternToConstant, which mints a constant (and
   a logic_typespec and range for an int keyed target) attached nowhere.
   Surelog's save collects it; ours does not.  When such a cast exists, the
   objects the elaborator created that the design does not reach and whose
   parent chain ends unparented are erased (v26, i01, i03, i04, i05, i06
   elaborated; an indexed part-select base is not reduced, i02).

## Coverage of the master's list

Every attack form, verdict on v3 (both modes):
nested casts (v32, v33), concatenation (v03, v04), conditional arm (v27),
function argument (v05; v06 continuous: base residue), return (v44), case
item (v07), index (v26, I), package / `$unit` targets (v40, v59, v63, v01),
type parameter (v22, v23, v55 abstain; v62), class (v24 member: equal; v50,
v51 abstain), signed targets (v12, f04, f17), a type key (v14, v47, v60
abstain), `'{default: ...}` (v41), function body (v44), `initial` (v25),
`always_ff` (v41), generate (v43: abstains like c18; v54), a child twice
with overrides (v39, v45), interface port (v58), 636's ground (v38, v38b,
v67, v68), 629's ground (v65, v66, v64), integer, longint, byte, int,
enum targets (v15 to v19, v36).  Unions are rejected by slang (out of scope).

## Residues (each at the base's bytes or nearer by the list of all objects)

- Typedef'd vector targets: golden refers to an alias copy of the typedef
  (the implementer's c33/c41): F cells, h03, h04, h08, h12, h13, h17, v42,
  v56, v57, i06.  The cast tree, the values and the folds are golden's.
- Abstentions at base bytes: v14, v47, v60, v52, v22, v23, v55, v50, v51,
  v53, v54, and the install holders of 4.
- Open on the base's differences: v06 (function evaluation fold), v34, v35
  (unpacked arrays), v43 (generate-if), v48, v49, v61 (typedef-name key),
  v64 (size cast fold), v38, v38b, v67 (§ connCallImplicitNet636 makes the
  key name an implicit net).
- Parent field only (no extra object): v33 and v43 key string_typespecs,
  f11's index-key integer_typespec in the elaborated view.
- v37, v68 elaborated: the base writes a second copy of the port actual
  (golden one); the law's objects appear in both copies.

## Predicted movers (written before the gate)

- probe: the 50 cases under `tests/probe/v11u639repro` and the 39 under
  `tests/probe/r11u639repro` read EQUAL; no other row.
- surelog: CastAssignmentPattern, default and testflags, to EQUAL.
- uhdm2rtlil: none.
- svtests: none.

## Gate (stages probe, surelog, uhdm2rtlil, svtests; the frozen verified binary)

Exit 0.
- probe: regressions=0 conversions=0 changes=0 only-fresh=89 (the 50 + 39
  new cases, all EQUAL).
- surelog: regressions=0 conversions=2 (CastAssignmentPattern default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL).
- uhdm2rtlil: regressions=0 conversions=0.
- svtests: regressions=0 conversions=0 changes=0.

The movers are the predicted ones, no other.

## Content scan (against the base's control sweep)

293 rows read moved: CastAssignmentPattern (both modes, the conversion);
the 89 new probe cases (only in this sweep); and 203 rows that embed a
checkout path (the control ran in another checkout): the probe case
r11u123canon arms/t07, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave
(a column), Tnoc, 34 ibex rows and prim_lfsr_perm, and 158 sv-tests rows
(the UVM rows, the chapter-18 constraint rows, tnoc, rsd).  Every one was
run again with the base binary in this checkout: 47 byte-identical, 156
STRICT_EQUAL under `uhdm-strictcmp --canon-fullname 2`, tnoc (sv-tests)
and rsd STRICT_EQUAL under `--no-canon` (rsd has no golden: Surelog
crashes on it in the baseline and here), t07 byte-identical in both modes.
No open row's content moved.

## Landing check (master, land-change 1a)

26 cells `landing/k*`, default and elaborated mode, on the landing
binary against goldens of Surelog v1.96, read by verdict, by
`idnew.py golden base patched` and by the list of all objects. They
vary the place and the statement, which the grid varied least:
signals as the values (k01, k02, k05, k21), a child instantiated
twice (k03), a generate-if (k04), a task body (k06), both branches
of an `if` (k07), a case item's body (k08), `always_latch` and
`always @(*)` (k09, k10), three members with a named key and
`default` (k11), a cast nested in a cast and a bare pattern nested
in a cast (k12, k13), a net declaration assignment (k14), a
concatenation on the left (k15), a `for` body writing an array
element (k16), an unpacked struct target (k17), a package-qualified
and an imported target (k18, k19), the cast in the top and in its
child (k20), a local of a function (k22), both arms of a conditional
in a continuous assignment (k23), a port actual of a child
instantiated twice (k24), a lone `default` key (k25), a continuous
assignment in a for-generate (k26).

Result, both modes alike: 23 cells convert from CMP_FAIL to
STRICT_EQUAL; k24 and k26 stay not equal and move toward golden
(golden's objects missing 30 to 24 and 59 to 49 in default mode, no
count rising); k14 stays at the base's bytes. No cell is right
before and wrong after; idnew prints nothing in any of the 52 runs.

Three of the verifier's pairs vary more than the named property
(h01 / h03: the ports and the statement; v68 / v37: the struct and
the module; i03 / i02: the vector's width). Minimal pairs written
and read on golden, `landing/m*`:

- m1a / m1b (castPatInstallAbstain639v): `if (x | b8_t'{default:
  1'b1})` against `if (b8_t'{default: 1'b1})`, nothing else
  changed. Golden, elaborated mode: the direct condition holds the
  cast in both views (two cast operations), the one under the
  operation holds it in the definition view only (one): the
  adjuster installed its constant in the elaborated copy. The law
  fires on m1b (the cast operations are golden's) and abstains on
  m1a in both views, at the base's bytes. Residue: under an
  installing holder the definition view's cast tree is not written,
  as on the base.
- m2a / m2b (castPatStampRef639v): `.i(fix(l2_t'{x, 4'd0}))`
  against `.i(l2_t'{x, 4'd0})`. With the switch set the call
  argument leaves one `ref_typespec` under an operation that golden
  lacks (both modes); the whole actual leaves none. Both cells are
  STRICT_EQUAL on the landing binary.
- m3a / m3b (castPatIndexCloneCollected639v): `w[cast]` against
  `w[cast +: 2]`, same vector. With the switch set the bit select
  leaves a constant and its typespec reference attached nowhere in
  the elaborated mode; the part-select base leaves nothing. Both
  cells are STRICT_EQUAL on the landing binary.

One reading that rises, and why it lands: in the elaborated mode a
positional cast as a port actual (m2a, m2b, the verifier's v37 and
v68) has 17 or 18 objects beyond golden where the base has 15 or 16;
idnew prints two keys (an operation under an operation, a
`ref_typespec` under an operation). They stand in the second copy of
the port actual that the base writes and golden does not (the ports
and references of that copy are beyond golden on the base already):
the law's tree appears in both copies, as the verifier named. The
verdict is STRICT_EQUAL; the surplus copy is the base's, and its
removal is not this pass's.

Other clause pairs rerun on the landing binary, sources diffed: p01
/ p02 (the pattern under a cast or bare), v47 / v46 (a keyword-type
key under a cast or bare), f01 / f02 (a `logic` or a `bit` vector
target), i03 / i02: each reads as its clause says.

### The landing gate

Full gate on the landing binary (Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4): exit 0, regressions=0 on five stages. Surelog suite:
CastAssignmentPattern converts in both modes; probe: 89 new cases,
no conversion; uhdm2rtlil and sv-tests: no mover; downstream: no
verdict moved. The movers are the ones the verifier predicted.

Bytes against the control sweep of the base: the converted row in
both modes, nothing else in the Surelog suite, uhdm2rtlil or the
downstream stage. Content scan: 2 pairs moved, the converted row in
both modes; no open row moved, and no other database of any stage
changed its content, so the hold before the adjuster and the
collection of unreached objects act on no row but the target.
