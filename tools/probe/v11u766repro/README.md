# Pass 766, verifier (v11u766repro): ACCEPT-WITH-FIX

Base 8af2698e1 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch, moved onto the base by the master, is applied
uncommitted (its build is rebased.bin). The verifier adds two switched laws
and one ordering fix (`R11V766_CONSTRHS_OFF`, `R11V766_TWOPATHS_OFF`,
`R11V766_ORDER_OFF`; all three `R11V766_OFF`). Every cell was run in both
modes (default, `-elabuhdm` / `--elabuhdm`) on the base binary, rebased.bin
and the verified binary. Each run was read against golden by object identity
(`idnew.py`, reachable keys above golden and the base) and by the
`--parent 3` count, not by verdict alone. Surelog was never run on ibex,
Earlgrey_0_1, Tnoc, BlackBePipeInt or a UVM row; those rows were read against
their cached goldens.

## Verdict per law

| law | verdict | what was measured |
|---|---|---|
| § tdEndStretchKeepsFile766 | ACCEPT | F grid: f02, f04, f05, f06 and the verifier's fa1, fa2, fa3 (three file orders) convert in both modes; f01 and f03 unchanged and equal |
| § pkgCopyWriterSnapshot766 | ACCEPT-WITH-FIX | A, B grids: the model holds on golden for rename pairs (a01 between, a02 after, a03 before), three writers (a04), a writer that imports (a06), a task formal (a08), an interface importer (a12) and struct, enum and union typedefs. Function return types, variables and ports are not writers (a09, a10, a11, golden alike). A program importer (a14) is unchanged. A definition that imports the package both directly and through another package (a17) moved two holders to a state golden does not write there: fixed by § twoPathCopyAbstains766v |
| § viaPkgImportCopyAtPkg766 | ACCEPT | a16 (through a package only): the declaration state, unchanged and golden's; s06/s07 hold |
| § elabCopyFollowsOutsideMove766 | ACCEPT | m02: every param_assign op copy reads golden's 28:30; S s02, s03 hold. The parentless 28:30 struct above golden's count in m02 is the base's own parentless object, re-spanned (no new object) |
| § preStretchCopy766 | ACCEPT-WITH-FIX | m02: element refs golden 28, base 26, patched 32. The 6 added are exactly golden's 6 param_assign-op holders; the surplus is the base's own definition-level sharing. ibex_top gave two different databases in two runs of rebased.bin (12 clones took their ids in object-table order): fixed by the ordering fix (`R11V766_ORDER_OFF`, not a law). The verified binary gives one database in 3 of 3 runs per row and mode |
| § defGenCaConcatLhsAtFirst766 | ACCEPT | E grid: e01, e03, e05, e08, e09 convert, e07 in elab mode. e06 (procedural) is unchanged and equal. Residue e02 (nested concatenation, inner one column early) |
| § memberReadOwnDef766 | ACCEPT | Q grid (two import paths): q01, q04, q10, q12 convert. q05 and q11 move toward golden but stay CMP_FAIL for another cause. R grid (one path) and the 252 cells do not move. The cited pair r02 / i16 varies more than one property; q01 / q02 is the minimal pair (q02 is not equal on another cause) |
| § genCaOwnLocalLhsParamNoBind766 | ACCEPT | D grid: d14, d15, d16 (module, port, ancestor targets) unchanged and equal; d13 (net target) and d17 (select target) are gaps (not equal before and after) |
| § genCaOwnLocalUnaryFoldHangs766 | ACCEPT-WITH-FIX | the master's m01 `assign n = ~(\|Rounds);`: a right side of parameters only is folded WHOLE by golden, and the law hung a constant at a param_assign that golden never writes (d02, d03, d08, g05): fixed by § genCaConstRhsNoHang766v |
| § genCaConstRhsNoHang766v (fix) | new | d02, d03, d08 and g05 give the base's bytes in both modes; d01, d07 (a signal beside) still convert; m01 loses the extra constants |
| § twoPathCopyAbstains766v (fix) | new | a17: the two MOVED-WRONG holders go back to the base's copies; the FIXED param_assign op copy stays fixed; a18 (direct import alone) still moves |

## 1. The merge and the rows (master's item 1)

ibex rows, uhdm2rtlil stage, cached goldens, both comparators:

| row | mode | base.bin | rebased.bin | verified.bin |
|---|---|---|---|---|
| ibex_top | default | NOT_EQUAL (uhdm-cmp) | STRICT_EQUAL 213581 | STRICT_EQUAL 213581 |
| ibex_top | testflags | NOT_EQUAL (uhdm-cmp) | STRICT_EQUAL 213491 | STRICT_EQUAL 213491 |
| ibex_top_tracing | default | STRICT_NOTEQUAL file | STRICT_EQUAL 260269 | STRICT_EQUAL 260269 |
| ibex_top_tracing | testflags | STRICT_NOTEQUAL file | STRICT_EQUAL 260179 | STRICT_EQUAL 260179 |

uhdm-cmp exits 0 on every patched run, and the binary exits 0. The four
lines convert.

- `R11U766_OFF=1` on rebased.bin gives base.bin's bytes on 4 of 4 rows.
- Each switch alone was turned off on rebased.bin. No switch is dead code on
  the rows. Verdicts (ibex_top / ibex_top_tracing, default mode):
  - STRETCHFILE: file=54 / file=60
  - COPYSNAP: 25 / 25 differing objects
  - VIAPKG: equal / file=3
  - ELABCOPY: 9 / 9
  - PRESTRETCH: 21 / 25
  - GENCATLHS: line=1 / line=1
  - MEMREADOWN: equal / fullname=1
  - OWNLHSPARAM: uhdm-cmp fails / fullname=1
  - OWNLHSHANG: fullname=1 / fullname=1
- Guarded rows read STRICT_EQUAL in both modes on base, rebased and verified:
  - Earlgrey_0_1, BlackBePipeInt and genvar_param_slice_by_struct_array_member
    give the same bytes as the base.
  - rp32_r5p_alu and rp32_r5p_wbu moved. The `riscv_isa_pkg::isa_t` spans now
    match golden's counts. `--parent 3` drops 3293 to 3261 (alu) and 3281 to
    3249 (wbu).
- The implementer's 33 cases under tests/probe read STRICT_EQUAL in both modes.

Switch-off identity on the verified binary covers 178 cells, each in both
modes and at its final path. The cells are the implementer's 41, the
verifier's 117, the master's m01, m02 and m03, and the 21 older cells the pass
moves. Results:

- `R11U766_OFF=1 R11V766_OFF=1` gives base.bin's bytes on 356 of 356 runs.
- All twelve switches set gives base.bin's bytes on 356 of 356 runs.
- `R11V766_OFF=1` gives rebased.bin's bytes on 356 of 356 runs.
- Every run exits 0.

The verified binary differs from rebased.bin on these cells only:

- the fold cells (d02, d03, d08, g05) and m01: CONSTRHS;
- a17: TWOPATHS;
- s05 and s08: clone id order.

## 2. The copy-state model (master's item 2)

Surelog's compile order is:

1. Packages compile first.
2. Definitions compile in name order, with programs last.
3. Each writer moves the shared listing at its own compile: a writer is a
   function or task formal of the package typedef, outside the package.

From that order:

- An importer clones the state of the last writer whose name sorts strictly
  before its own. With no such writer, it clones the declaration state.
- A unit that reaches the package only through another package holds the
  declaration state.
- param_assign values take the last writer's state before the stretch.
- A parameter's own typespec takes the final state.
- The end stretch takes the end node's file.

On m02, golden holds this state per holder:

| holder | golden state |
|---|---|
| m_a | 3:11 (declaration) |
| m_c, m_d | 16:30 |
| m_e | 22:30 |
| m_g, top | 28:30 |
| param_assign op copies | 28:30 |

How the patched binary's holders compare with golden on m02:

| class | count |
|---|---|
| SAME-WRONG | 46 |
| OK | 12 |
| MOVED-WRONG | 7 |
| FIXED | 6 |
| BREAK | 0 |

- Every MOVED-WRONG holder now holds golden's state. Only the base's structure
  still differs: an array directly under the parameter, where golden writes a
  ref.
- Gap: the scalar RST import copies stay at 3:11.

Pairs:

| grid | cells | result |
|---|---|---|
| A, renames | a01, a02, a03 | follow the model; a01 converts |
| A | a04 (three writers), a06, a08, a12, a13, a15 | convert in default mode |
| A | a09, a10, a11 (not writers) | unchanged |
| A | a14 (program importer) | unchanged, CMP_FAIL on another cause |
| A | a16 (through a package only) | unchanged, golden's state |
| A | a17 (both paths) | the verifier's fix |
| A | a18 (direct only, with a second package) | moves one holder to golden (FIXED) |
| F, multi-file | fa1, fa2, fa3 | STRICT_EQUAL in both modes, whatever the file order |
| B | b01 struct, b02 enum, b03 union | follow the model |
| B | b04 (packed logic typedef), b07 (packed-array parameter) | gaps, untouched |

No grid shows a BREAK class. In elab mode, a02, a05, a06, a07 and c01–c08
keep the base's walk residues.

## 3. opArr766 objects (master's item 3)

On m02, the element refs `ref_typespec ^array_typespec` count:

| binary | count |
|---|---|
| golden | 28 |
| base | 26 |
| patched | 32 |

- The law adds 6 refs, at golden's 6 param_assign-op holders (ua, uc, ud, ue,
  ug, top).
- The excess comes from the base's own sharing: 12 refs on the definition-level
  TAB where golden has 6, and 2 per instance on ua, uc, ud, ue.
- In a01, p01 and c01, the range, operation and constant counts rise exactly to
  golden's.
- No `--parent 3` count rises on any cell (217 runs).

## 4. The hang law (master's item 4)

On m01 line 23, golden folds the whole right side (parameters only) into one
constant at the cont_assign. The law hung a constant at a param_assign. Golden
writes none there, and neither does the base.

Fixed by § genCaConstRhsNoHang766v. The rule: a right side that reads no signal
(parameters and enum values only) leaves the hang abstaining.

D grid in default mode:

| cells | result |
|---|---|
| d01, d05, d07, d09, d10, d11, d18, d22, d23, d24, d25 | convert |
| d02, d03, d08 (and g05) | base bytes |
| d04, d06, d12, d14, d15, d16, d19, d20, d21 | unchanged and equal |
| d13, d17 | gaps (net and select targets) |

On m01, uhdm-dump diff lines drop from 121 to 93 in default mode and from 568
to 540 in elab mode. No key is above golden or the base.

## 5. Concatenation targets (master's item 5)

- e01, e03, e05, e08, e09 convert; e07 converts in elab mode.
- e02 (nested) is a residue: the inner concatenation is written at 6:22 where
  golden writes 6:23.
- e04 (streaming target): Surelog writes no golden, so the cell was dropped.

## 6. memberReadOwnDef766 (master's item 6)

- Q grid (`import hp::*; import ip::*;`):
  - convert: q01 (child), q04 (sibling), q10 (two readers), q12 (child
    generate block);
  - move toward golden but stay CMP_FAIL for another cause: q05 (parent),
    q11 (qualified);
  - unchanged: q02, q07, q08, q09 (own reads).
- R grid (one path): no cell moves.
- Pass 252 cells: no cell moves.
- Pass 215 cells: v215 IP p07 converts. p08 is the one doubtful move. Its
  dut's EA op ref goes from a parented `(work@dut)` ref to a bare ref, where
  golden writes no typespec at all. The cell is CMP_FAIL before and after
  (dump-diff lines 1463 to 1455). Residue.
- A gap of the base's 215v rule, not of this law: a read inside a function of
  the own module (q08) does not count in golden.

## 7. Older cells (master's item 7)

Conversions, default mode:

- 23 grid: c15, c16, c17, c18, c23, c24, e05, h01, h05.
- 193 PM: pm01.
- 433: gc10 (both modes); vw31 (elab mode).
- v215: p07.
- v257: vg07.

Other moves:

- 193 elab mode: p11, pm01, pm02 go from "walk diverged" to fullname=1.
- c14: the new `enum_const ^ref_obj` is golden's form; golden folds the whole
  ternary there (a base cause).
- t15 exits 3 on both binaries, so it is not usable.

Neighbour passes 760 to 765 (920 cells x 2 modes, verified binary):

- 0 runs differ from rebased.bin.
- 88 runs over 44 cells differ from base.bin: all equal before and after,
  except r11u764repro U u27, u29, u30, u31, u32, u33, u34 and u36, which
  convert in default mode.

## 8. Gate and content scan

Prediction, written before the gate (verified binary, stages probe, surelog,
uhdm2rtlil, svtests, against the committed baselines):

- probe: regressions=0; conversions=6 (r11u23 e05_untaken_bare_partsel,
  r11u433 gc10, v11u158 g01, v11u193 pm01, v11u215 p07, v11u257 vg07) and
  the implementer's changes=4; the 93 new cases of r11u766repro (33) and
  v11u766repro (60) read EQUAL.
- surelog: regressions=0, no mover.
- uhdm2rtlil: regressions=0, conversions=4 (ibex_top and ibex_top_tracing,
  default and testflags).
- svtests: regressions=0, no mover.
- Content scan against the control of 8af2698e1: the probe rows above, the
  new cases, r11u761repro G g04 (equal before and after), r11v163repro ip
  e04 (not equal before and after), uhdm2rtlil ibex_top and ibex_top_tracing,
  rp32_r5p_alu and rp32_r5p_wbu (equal before and after, both modes).

The gate, verified binary (md5 7c9dd18d8589), `tests/sweep.sh --corpus
"probe surelog uhdm2rtlil svtests"`, exit 0:

- probe: `regressions=0 conversions=6 changes=4 only-fresh=93
  only-committed=0`. The six conversions are the six predicted. The four
  changes are concatenation targets one column nearer golden: r11u173verify
  gp g03, r11u264 N n22 and v11u255 E ve06 (col -1 each), and v11u303 VE ve27
  (col(3) to endcol(2)). All 93 fresh cases read EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`: ibex_top default and
  testflags (CMP_NOTEQUAL to equal), ibex_top_tracing default and testflags
  (STRICT_NOTEQUAL file(125) to equal).
- svtests: `regressions=0 conversions=0 changes=0`.

All movers are as predicted.

Content scan of the gate against the control sweep of 8af2698e1 (60162 rows):

| class | rows |
|---|---|
| ONLY_SWEEP (the 93 new cases) | 93 |
| STRICT_EQUAL (bytes only) | 60046 |
| RAW_STRICT_EQUAL | 2 |
| moved | 21 |

The 21 moved rows are all predicted:

- The 6 probe conversions and the 4 probe changes.
- r11u761repro G g04: equal before and after.
- r11v163repro ip e04: not equal before and after. The second top-level
  param_assign listing's op ref goes from bare to `(work@top)`, golden's form
  at that holder. The copies at u stay bare where golden parents them (a base
  cause). Dump-diff lines go 338 to 333; no other object moves.
- uhdm2rtlil ibex_top and ibex_top_tracing, both modes: they convert.
- uhdm2rtlil rp32_r5p_alu and rp32_r5p_wbu, both modes: equal before and
  after.

The two RAW_STRICT_EQUAL rows are not this pass's:

- r11u123canon arms t07: the verified binary gives base.bin's bytes (two runs
  each). No 766 trace line.
- sv-tests tnoc: the verified binary gives base.bin's bytes in the same
  directory (one run each, 85 s, 2 GB). The 1297 trace lines of
  § memberReadOwnDef766 there move nothing: one import path.

Both rows differ from the control in bytes alone.

## Residues

- a17: the second, declaration-state copy that golden writes through the
  other package.
- e02: nested concatenation.
- d02, d03, d08, g05: the whole-side fold.
- d13, d17: net and select targets.
- b04, b07: packed typedefs.
- The scalar RST import copies of m02.
- q05, q11: other causes.
- v215 p08.
- The elab-mode walk residues of A and C (as on the base).

## Surelog bugs

None decided by the LRM. The two-copy holding of a17 and the whole-side fold
are Surelog's object sharing and constant folding, not a language question.

## Paths

- Cells: tests/probe/v11u766repro/cases (60 equal cells, LAW files);
  tools/probe/v11u766repro/cases (30 residue cells, the F multi-file cells).
- Clauses: tools/probe/v11u766repro/CLAUSES.

## Landing check (master, land-change 1a)

The verified patch is landed together with pass 762 (verified on
the same head; class code, no common hunk): it applies on the head
with pass 762 without a conflict and the three sources' change
equals the verifier's tree line for line. On the landing binary,
against the landing binary of the head with pass 762, both modes,
every run of our binary exits 0 and no Surelog log of a cell holds
an error:

- The 93 equal cases of this pass (implementer's 33, verifier's
  60): the landing binary gives the verified binary's bytes on
  every one in both modes; all read STRICT_EQUAL in the parse view,
  the view the gate reads a probe case in. Elaborated, six of the
  verifier's cases (A a02, a05, a06, a07; C c06, c07) read
  STRICT_NOTEQUAL `name` on the verified and on the landing binary
  alike.
- Three held-out cells of the master, `landing/z01` to `z03`; all
  stay not equal and move nearer golden in both modes. z01 (a
  generate-if with block-local and module-level targets, reductions
  of two parameters, a concatenation target, a generate-for):
  order-free distance 105 to 77 and 250 to 226; the constant the
  delivered patch hung at a param_assign for `~(|Rounds)` (golden
  and the base hold none) is gone with the verifier's
  § genCaConstRhsNoHang766v. z03 (member reads in sibling modules,
  a unit reaching the package through another package): 491 to 485
  in both modes, nothing above golden's count. z02 (three writers
  of a package struct through function formals, importers sorting
  before, between and after them, a struct-array parameter relayed
  as a typed module parameter): 5219 to 3117 and 5265 to 3163;
  golden's objects we lack fall from 683 to 330. NAMED RESIDUE on
  z02, two keys above golden's and the control's count: element
  references of array typespecs (golden 28, control 26, landed 32:
  the law adds the six golden holds at its param_assign holders;
  four references of the control at holders golden gives none were
  hidden in the count before and are the control's own), and one
  copy of the struct at the last writer's span written without a
  parent (golden holds 24 copies at that span, 23 of them under a
  holder's ref_typespec; the control 1; landed 8, two of them
  without a parent). No golden object is lost.
- A held-out cell of pass 761 (a package struct typedef written by
  formals in several modules) reads STRICT_EQUAL before and after
  with other bytes. 55 further held-out cells of passes 745 to 765
  and seven pair cells of pass 750: the control's bytes in both
  modes.

### The landing gate

One full gate for passes 762 and 766 together, on the landing
binary that holds both, exit 0, `regressions=0` on all five stages.
This pass's movers: ibex_top (CMP_NOTEQUAL) and ibex_top_tracing
(STRICT_NOTEQUAL `differ:file(125)`) of the uhdm2rtlil suite read
equal by both comparators in default and testflags: four baseline
lines promoted; their downstream verdicts stay IDENTICAL. Six
probe cases of older passes convert (23 e05, 433 gc10, v158 g01,
v193 pm01, v215 p07, v257 vg07) and four concatenation-target
cases move one column nearer (173 g03, 264 n22, v255 ve06, v303
ve27), as the verifier predicted. The 93 new probe cases read
EQUAL. Content scan against the control sweep of the head, rows
outside the movers and the new cases:

- rp32_r5p_alu and rp32_r5p_wbu (both modes) stay equal with a
  strict `file` difference against the control's database: nearer
  golden by the verifier's parent counts (3293 to 3261, 3281 to
  3249). ibex_cs_registers and ibex_pmp (both modes) and 18 probe
  cases of passes 193 and 199 (a package struct written by a
  formal) stay equal and move nearer golden in the part of the
  database the comparators do not read: sorted dump lines against
  golden 6768 to 6328 and 3151 to 2937 on the two rows (parent
  differences 517 to 503 and 148 to 141), 310 to 241 up to 946 to
  743 on the cases. r11u761 G g04 the same (1138 to 1028; parents
  40 to 36).
- r11v163 ip e04 stays not equal at the same first divergence; its
  top op ref takes golden's parent.
- 249 equal rows and cases (among them FuncStructVal,
  FuncStructValSimple, Rggen, rp32_r5p_bru, rp32_r5p_mdu and 229
  probe cases) hold other bytes with identical dumps: object ids
  and order only. Seven sv-tests rows differ in one byte, a digit
  of the sweep's work directory in a stored path.
