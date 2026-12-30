# Pass 859 (verifier): the literal at a target, three laws, three fixes and one site merge

Verdict: **ACCEPT WITH FIXES**, per law:

| law | verdict | why |
|---|---|---|
| `§ genNdaAsModuleNda859` | accept with fix | its abstention was too wide (an unsized `'sh80000000` at a 40-bit generate net kept the base's UINT where the module net's arm writes golden's HEX) and too narrow (a negative signed binary literal at a signed, narrower or scalar net copied the module arm's re-encode, INT:-16 / INT:0, which neither golden nor the base writes): fixed by `§ genNdaAbstainsAsNdaDoes859v` |
| `§ varInitAsNda859` | accept with fix | clause (2) re-encoded a negative signed hex/oct literal at a variable of its OWN width to INT (`logic signed [3:0] v = 4'shA` INT:-6, golden HEX:A size 4): fixed by `§ sgnHexOctOwnWidthKept859v` |
| `§ xzBinWidensAtTarget859` | accept | no break on 17 net contexts x 18 literals and 9 variable contexts x 18 literals |

And the site merge the brief asked for (item (c), Gvar): golden is the same at a generate
block's variable and the module body's (T section, 648 of 648 attack rows, both views), so
the generate variable asks the variable-initializer arm: `§ genVarAsModuleVar859v`.

Base: the pushed head 830417dbdc (passes up to 857). The implementer's patch was moved onto
it by the master (`git apply -3`, no marker). Direction everywhere: golden = Surelog v2.3.

## 1. The merge with the head (item f)

- `emitGenScopes`, the generate net declaration (pass 854 put § genDeclAttrs854 and
  § genDeclStmtAllGroups854v in the same loop): the merged call site sets `q855.name` and
  takes `rhs = q855.rhs` after the arm, before the attribute and statement-group code of 854;
  `rhs104g` is not read after it. Right.
- `emitInstance`, the variable initializer (pass 857's § splitPortBodyInitNoInitial857 is
  the output-port arm beside it): the merged line `e = q855.rhs;` stands after the VarInit
  call, the 857 arm reads `e` after it. Case `B/b10_split_out_init` (`output [7:0] q; reg [7:0]
  q = 'b1z;`, both laws on one cell) is STRICT_EQUAL in both views (it was before the pass).

## 2. Switch identity

3293 cells (the cells of passes 414 424 503 529 533 546 585 592 835 843 855 859, tests/probe
and tools/probe, plus my 48 + 14 cases and the 552 attack cells), both views, 6586 runs per
setting:

- every switch of the pass off (`R11U859_OFF=1 R11V859_OFF=1`) = the base (pristine.bin):
  6586 of 6586 databases;
- my switches off (`R11V859_OFF=1`) = the implementer's binary (rebased.bin): 6586 of 6586;
- exit status: the same in every setting (4 runs exit 4 in every binary: v11u546
  C/c01b_bitsel_direct and C/c03_cond, both views).
- no gated case of passes 414 424 503 529 533 546 585 592 835 843 855 moves (tests/probe);
  the only tests/probe directory that moves is the pass's own.
- liveness (runs where the switch moves bytes against the default): GENNDA 504, VARINIT 236,
  XZWIDEN 194, GENABST 62, GENVAR 152 (+32 by the sign kept), HEXOWNW 32.

## 3. The grid (item b): tools/probe/v11u855repro G, 280 cells, the head, verified binary

Section A (the elaborated constant at the target), cells not equal on the base and equal
after / equal on the base and not equal after, each view:

| site | d: NE->eq | d: eq->NE | e: NE->eq | e: eq->NE |
|---|---|---|---|---|
| Gnda | 42 | 0 | 42 | 0 |
| Fnda | 42 | 0 | 42 | 0 |
| Mnda | 4 | 0 | 4 | 0 |
| Mvar | 29 | 0 | 29 | 0 |
| Gvar | 63 | 0 | 63 | 0 |
| Gcao, Gcai, Mca, Pt, Mpd | 0 | 0 | 0 | 0 |

The implementer's numbers (Gnda 84, Fnda 84, Mnda 8, Mvar 58 over both views) are reproduced;
Gvar 126 is the site merge. Not equal on both: Gnda 10, Fnda 10, Mnda 8, Mvar 37/38, Gvar
117/118, Gcao 136/127, Gcai 4/16, Mca 27/28 (d/e).

## 4. Attack grid (item c)

`agen` (scratch): 17 net contexts (if, nested if, case, for, two-iteration for, an instance
array's module, interface, program (no constant in golden), struct net, tri, wand, a net with
a delay, attributes in if/case/for blocks (pass 854), several names, implicit scalar, module
body) and 9 variable contexts (module body, instance, split output, if, for, two-level if/for,
package, interface, a block's local, a function's static) x 18 literal forms (unsized based,
sized signed bin/hex/oct, sign bit set or not, x/z digits, `'0`/`'1`, decimals, strings), every
target type of item (c): 552 cells, both views.

- right before, wrong after (the constant at the target, per object): **0** (T and D sections).
- strict equality: 9 cells per view base-not-equal -> STRICT_EQUAL; 0 cells lost.
- constants at targets converted: 1435 per view. Object surplus against golden and the base
  (idlist23): 0 in every moved cell; new parentless objects: 0.
- generate-variable residue context: Vpkg (203 not equal) and Vifc (231): golden equals the
  module body's on all 648 rows but they are other call sites (package, interface): named for
  a next merge pass.

## 5. Fixes

| law | switch | rule | pair |
|---|---|---|---|
| `§ genNdaAbstainsAsNdaDoes859v` | `R11V859_GENABST_OFF` | the generate net abstains exactly where the module net's arm is not golden's: (a) a negative UNSIZED signed hex/oct literal asks the arm (its 529 clause), (b) a negative signed BINARY literal abstains unless sized at an unsigned net of its own width | A a01 vs a03 (width), a08; abstentions a04 a05 a06 |
| `§ sgnHexOctOwnWidthKept859v` | `R11V859_HEXOWNW_OFF` | VarInit (2): a signed sized hex/oct literal at a variable of its own width keeps its HEX/OCT constant (golden), not the INT re-encode | H h01 vs h04 (narrower), h08, h02, h03 vs h10, h07; abstention h05 (wider: 843v) |
| `§ genVarAsModuleVar859v` | `R11V859_GENVAR_OFF` | the elaborated generate variable's bare-literal initializer asks `litAtTarget(VarInit)`; abstains at a negative signed literal golden widens by its quirk (sized at a wider non-signedLhs target, unsized binary) and at a variable typed by a type parameter (v11u424 VT/vt07); the literal's int_typespec keeps its sign at a generate variable (golden; the module body's arm clears it) | G g01 vs g12, g13, g02, g03, g11 vs g14, g16 vs g17, g18, g19, g20; abstentions g07 g08 g09, vt07 |

`adjustSignedLhs859` moved from a lambda inside `litAtTarget` to a file-static function of
the same name and meaning (before `emitGenScopes`), so the generate loop can ask it.

## 6. Residues (tools/probe/v11u859repro/cases, and the implementer's)

| case | golden's lines at the first difference | mechanism |
|---|---|---|
| A a02 `wire signed [39:0] w = 'sh80000000` (gen) | `|vpiSigned:1` on the constant's typespec | value right; neither arm writes the sign of a signed net's literal typespec |
| A a04/a05/a06 | golden INT:240 / BIN at net size | abstention (b): the module net's re-encode is not golden's at a signed / narrower net or an unsized literal |
| G g05/g06 | `\_ref_typespec` to `\_int_typespec` `vpiSigned:1` on the definition constant | value right; the definition listing's constant has no typespec (the base's too) |
| G g07/g08/g09 | INT:191 / HEX:A size 32 / BIN at size | the widening quirk, abstention |
| G g15 | the definition constant's ref_typespec | as g05 |
| H h05 `logic [7:0] v = 4'shA` | `HEX:A` size 8 | 843v abstains (IEEE sign extension) |
| N n09 | `\_int_typespec:` + `vpiSigned:1` placement | value right (INT:240); the literal's int_typespec keeps vpiSigned where golden clears it at a net |
| N n10 | `INT:1035087118335 size 40` | widening quirk, abstention |
| N n11 | `\_constant: , line:2:22` UINT:44 | a parameter read in a generate block stays a ref_obj: `substNdaParamRefs` runs at the module body only (a rule written for one site) |
| N n15 | `vpiSize:8` (HEX:A) | IEEE abstention |
| V v06 | `vpiSize:64` | real target, abstention |
| V v16 | `INT:191 size 8` | widening quirk, abstention |
| V v18 | -- | STRICT_EQUAL by genVarAsModuleVar859v |
| X x05 | the int_typespec's sign and place | value right; the literal's typespec sign |
| X x08 | `vpiNetType:1`, the struct typespec's ranges | the struct net's own listing, not the literal |
| Gcao 263 | the instance view's fresh cont_assign (S7) | another object, not a resize |

## 7. IEEE 1800-2017 (item d)

- `wire [7:0] w = 4'shA`: 11.8.2 / 10.7: a signed operand of a context-determined
  assignment is sign-extended to the target's width: 4'b1010 -> 8'b11111010 (-6, 250 unsigned).
  Golden writes HEX:A size 8 (value 10). A wrong value of Surelog: not copied (843v, N n15, h05).
- the widening quirk: `logic [7:0] v = 2'sb10`: IEEE gives 8'b11111110 (254); golden INT:191 =
  8'b10111111 (the digits `10` then six ones appended on the RIGHT). `wire [39:0] w =
  8'sb11110000`: IEEE 40'hFFFFFFFFF0; golden 1035087118335 = 0xF0FFFFFFFF. Not copied by any
  law of this pass (switch-off runs: every abstention cell is the base's bytes with each
  switch off and default).
- the base writes it: no `§` name and no switch. Three unswitched texts:
  `slAdjustBinConst` (src/EmitHelpers.h, the `!signedLhs` arm, `v.append(size - orig, '1')`,
  from commit f6e3a8a719 "block-2: adjustSize port"), the ModuleNda arm's signed-binary
  re-encode (`(pat7 << k7) | ones`, commit a4cf76902c "block-2: module param value folds") and
  ParamEmit's parameter twin (`(pat6 << k6) | ones`), at
  src/ModuleEmit.cpp (the ModuleNda arm of `litAtTarget`), src/ParamEmit.cpp and
  src/EmitHelpers.h. Count, with a temporary scratch build
  where the three are IEEE sign extension (reverted; the delivered sources do not hold it),
  against the verified binary, both modes:
  - gated probe cases holding a signed binary literal (187): **1** changes, in both modes:
    tests/probe/r11u843repro/cases/N/n19 (`wire [7:0] w = 4'sb1010`, golden INT:175 = the
    quirk, IEEE 250); its LAW names litAdjustAtTarget843 but `R11U843_LITADJ_OFF` and
    `R11U843_OFF` leave its bytes: the quirk there is the unswitched ModuleNda re-encode.
  - suite rows: **0**: the 7 Surelog tests that hold `'sb` (CaseExpression, FuncReturnRange,
    GenCase, GenCaseStmt, ParamUnsignedLiteralSignext, SignedBin, SignedBinConst), the 15
    uhdm2rtlil tests (10 top, 5 nested) and the 17 batch sources (Google 2, Icarus 1,
    Verilator 10, Yosys 2, YosysTestSuite 2, wav-lpddr-hw 1; 12 compile alone, 5 need the
    batch's options and were not read): no database changes. Scr1 (one core source) not run.
  - tools/probe evidence cells holding `'sb` (246): 20 change per mode (v11u843 12, v11u855 5,
    r11u853 1, r11u855 1, v11u503 1).

## 8. Is a rule written twice? (item a)

- `unszBasedAtTarget529`, `sgnHexOct843`: each written once inside `litAtTarget`. But the 529
  rule has a second text outside: S7's `§ caUnsizedBasedLitLhsWidth529` (the instance view's
  continuous assignment), without the 533 mask or the negativity test.
- 414: two copies in the base (ModuleNda and VarInit), not merged by this pass.
- `signedLhs`: three decisions: `adjustSignedLhs859` (int / logic / bit typespec that is
  signed; agrees with golden at variables), S7's `isSigned()` (wrong for `integer`), the
  ModuleNda arm's `isSigned()` (at a net golden reads a signed net as unsigned: INT:240 at
  `wire signed [7:0] w = 8'sb11110000`). Not one decision.
- the three size models are complementary arms of Surelog's adjustSize split by constant type;
  where two apply on the grid they agree. A merge is possible only as a byte-identical
  refactor (next pass), not done here.

## 8b. Cases

tests/probe/v11u859repro/cases (32, every one STRICT_EQUAL in both views on the verified
binary): A (the generate net's abstention, 3), B (boundaries one step beyond the implementer's
pairs: several names, `tri`, scalar, a split output with an initializer (pass 857), `byte`,
`longint`, `shortint`, `shortreal`, an interface's and an instance array's generate block,
10), G (the generate variable, 12), H (the hex/oct literal at its own width, 7). One of them
(B b10, both laws of 857 and 859 on one cell) was equal before the pass; 31 convert.
tools/probe/v11u859repro/cases (11): the residues of section 6.

The implementer's residue V v18 is STRICT_EQUAL on the verified binary (both views).
Neighbour cells my fixes move (against the implementer's binary): r11u855 D5/v and v11u414
VV/vv07 to STRICT_EQUAL; v11u855 G L19/L33 Gvar, v11u843 T/v01_logic and T/v03_bit, v11u424
VT/vt07 (back to the base's bytes by the type-parameter abstention): none further from golden
(object keys and the constant per target).

## 9. Prediction of the gate's movers (written before the gate)

- probe: new EQUAL rows only: tests/probe/r11u859repro (39) and tests/probe/v11u859repro (32);
  no row leaves EQUAL; evidence cells of tools/probe move but are not rows.
- surelog, uhdm2rtlil, sv-tests: no conversion, no regression. Content may move on open rows
  whose generate blocks hold variables or nets initialised by based literals.

## 10. Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified binary (md5
674c470bfc7572b64d5dcf597af116e7), through heavy.sh: **exit 0**.

| stage | line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=71 only-committed=0 |
| evidence | runs=143172 deaths=4 exit5=4 exit4=268: the four KNOWN slang `std::get` deaths (r11u853 TU/tu03_packed_fn, v11u511 slfail/CQ/cq04_param, both views), the control's four; new deaths 0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1952 of 2346; TIMEOUT=1) |

Movers against the prediction: the 71 fresh probe cases (r11u859 39, v11u859 32), as written;
no suite row moved status.

Content scan (`scripts/content_scan.sh`, strictcmp.bin) of the gate against control/base857:
75098 pairs with different bytes: 75025 STRICT_EQUAL, 71 ONLY_SWEEP (the 71 fresh probe cases
of the two pass directories), 2 RAW_STRICT_EQUAL (probe r11u123canon t07 and sv-tests tnoc,
in every scan). No suite row's content moved (item h): no surelog, uhdm2rtlil or sv-tests
database other than the two known RAW rows differs from the control in content.

## Landing check (master, land-change 1a)

The pass on the head that holds passes 861, 862 and 858, the landing
binary against the head's, both views, the accept options on every run.

Held-out cells of the master (`landing/z01` to `z04`, written without
the pass's cases in view):

- `z03` (binary literals with x and z at wider nets and variables):
  not equal on the head, STRICT_EQUAL on the landing binary in both
  views.
- `z01` (declaration assignments of nets in a generate loop): nearer
  (dump distance 18 to 6 in the definition view, 378 to 366 in the
  elaborated view), every object key golden's. What is left is the
  verifier's residue a02: golden's `vpiSigned` on the typespec of the
  literal at a signed net.
- `z04` (a net, a signed variable and an `int` in a nested generate
  block, a signed variable of the module): nearer (20 to 14, 186 to
  180). Left: the ref_typespec of the constant `4'shA` at the signed
  variable and the sign of two int_typespecs (two keys only golden
  has, on the head too).
- `z02` (variables with an initializer in the module and in a generate
  `if`): the head's bytes in both views. One field is not golden's on
  either binary: `logic [15:0] w1 = 8'hF0` in the generate block has
  size 8 where golden has 16, and the module's `v1` of the same
  declaration has 16. The resize of a sized literal at a variable is
  written for the module body and not asked by the generate variable:
  a later pass's ground.

No held-out cell has an object key golden lacks.

The landing cells of the earlier passes (266): 265 give the head's
bytes in the definition view and 263 in the elaborated view. The
others: Surelog dies on v11u771 `z02` and v11u793 `z03` in the
elaborated view (as on every landing), and v11u844 `z04` gives no
database on either binary.

The pass's own cells (93): the 71 gated cases are STRICT_EQUAL in both
views (12 were on the head), and of the 22 evidence cells none is
further from golden. By object keys 11 cell-views are nearer, 175 the
same, none further. One cell is flagged: `cases/G/g15` of the
verifier's evidence in the elaborated view. The head wrote a constant
under the generate variable that golden does not write, with a
ref_typespec. The landing binary writes neither. The count of
`ref_typespec` under a constant is now one short of golden's, which
is the verifier's residue g05/g15 (the definition's constant lacks its
ref_typespec, on the head too) no longer hidden by the extra object.
No run died.

### The landing gate

One gate for passes 859 and 863, on the landing binary of the two,
all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=209 only-committed=0
    evidence    runs=144062 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=32 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 71 of the fresh probe cases (39 of the implementer,
32 of the verifier), all EQUAL. No row of a suite moves with this
pass: the literals it resizes stand in generate blocks and variable
initializers of probe cases and of rows that have another difference
first. A row belongs to the pass whose verifier's gate read it as
this gate does: every moved row of the gate has one such pass.
Content scan against the control sweep of the head before the two
passes: 270 databases moved (209 new cases, 61 rows of the suites),
the union of the two verifiers' scans (the 71 new cases of this
pass).
