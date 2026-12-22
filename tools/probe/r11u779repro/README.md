# Pass 779 (r11u779repro): an XOR reduces its operands; the reducer's invalid flag; the whole-fold pre-scan

Implementer pass on the probe census of pass 776 (tools/probe/r11u776repro/census.tsv). Direction everywhere: LHS,
`-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the pushed head ad386dbd7e (passes 769, 771, 772, 773, 776);
base binary = the landing build of pass 776. No independent verifier has run yet (the campaign's verifier follows).

## 0. Heads taken and left

The brief named heads 3, 7, 6 and 8. Head 3 went to pass 778 before this pass edited a source. This pass took
**head 7** (20 cases). Head 7 needed three rules, and three laws is the brief's limit, so heads 6 and 8 are not
taken (section 5).

Head 7 has one shape. r11u427repro XO/xo01 to xo24 (19 cases) share the `sub` header
`parameter R = 4'b0 ... assign o = a ^ P[0] ^ R[0] ^ N[0] ^ Q[0] ^ ...`. OT/ot11 is `a ^ A[0] ^ B[0]` with
`B = 4'b0`. Both views are CMP_FAIL on the base. The first divergence is the param_assign Rhs `4'b0` of every
elaborated instance that does not override R. Golden types it with a location-less `logic_typespec [3:0]`, which is
CompileHelper::setRange's object. Ours types it with the declaration's int_typespec.

Pass 427 left nothing open on this object. The cases read NOT_EQUAL now because UHDM v1.96 added an XOR arm to
ExprEval::reduceExpr (below), and that changed golden.

## 1. The rule

Surelog reduces a continuous assignment's right side (UHDM templates/ExprEval.cpp `reduceExpr`). Pass 49, pass 50 and
pass 276 transcribed that reduction as srlgCaOperandScan49 and harvest276 (src/ParamEmit.cpp). A bit-select whose base
reaches getObject has its parameter's value retyped by CompileHelper::setRange (CompileHelper.cpp:6457). The v1.96
reducer differs from what those laws transcribed in three ways, one law each.

### § xorReduceRecurses779 (switch R11U779_XORREDUCE_OFF)

ExprEval.cpp:4967 now has a `vpiBitXorOp` arm ("Bitwise XOR had NO case here at all"). Like `&` and `|`, it reduces
both operands. XNOR still takes `default:`. § caReduceOpKindGate276 listed XOR among the operators that are not
reduced. This law takes XOR out of that list.
- Example: `(a ^ a) ^ R[0]` types R (G7/g01); `(a ^ a) ~^ R[0]` does not (G7/g16).
- The net-operand stop of the pre-scan is unchanged: `a ^ R[0]` (x15), `R[0] ^ a` (g02) and `a ^ (a ^ R[0])` (g07)
  keep the declaration typespec, in golden and in ours.

### § reduceInvalidStopsLaterSelects779 (switch R11U779_REDUCEINVALID_OFF)

reduceExpr threads one `invalidValue` flag through the whole reduction:
- A listed binary arm reduces operand 0, then operand 1, and only then reads both values (`get_value(invalidValue,
  ...)`). So an operand subtree that was reduced and does not fold raises the flag.
- An unlisted operator raises it (`default: invalidValue = true`).
- A bit-select index that does not fold raises it.
- A ternary raises it for a condition that does not fold, but not for its taken branch. A raised flag stops the
  ternary before its branch.
- The bit_select arm (ExprEval.cpp:7057) calls getObject only `if (invalidValue == false)`.

The base's scan read every reachable select. This law threads the flag through srlgCaOperandScan49, and through
harvest276 for the unlisted-operator raise.

Head 7 needs this law. In `a ^ P[0] ^ R[0] ^ N[0] ^ Q[0] ^ ...` only R, at the first level whose left operand is
reduced, reaches getObject. The level above raises the flag before `N[0]`, `Q[0]` and `B[0]`.

The same holds for `&` and `|`. `a & a & R[0] & Q[0]` types R and not Q (G7/g27); it was STRICT_NOTEQUAL on the base,
which typed both.

### § foldPreScanStop779 (switch R11U779_FOLDPRESCAN_OFF)

The whole-fold harvest (harvest276, for a right side slang folds to a constant) is the same reduceExpr. A listed
operator's pre-scan (ExprEval.cpp:4684-4708) clears `constantOperands` at a part-select or at a name with no value.
When it does, none of the operands is reduced, and only the direct names before the stop are read. The base
harvested every name below a listed operator.
- Golden: `P[3:0] & Q[3:0]` keeps both declaration typespecs (P7/p04; the base typed both, STRICT_NOTEQUAL).
  `P[3] & Q[3]` types both (p06). `P & Q[7:0]` types P only (p08). `Q[7:0] & P` types neither (p13).
- An explicit cast is a vpiCastOp operation that the scan steps over: `8'(P) & Q` types both (p11). Only the
  part-select and the name with no value stop the scan here. The first draft also stopped at the classifier's other
  `Stop` kinds and lost r10earl49repro g1 (`W'(G1) & G2`). That was fixed before the numbers below.
- A user subroutine call that is an operand of the reduced tree is reduced by evalFunc. Its argument reads retype
  nothing:
  - golden `g(P) & 8'd1` keeps P's declaration typespec (P7/p15); `(P) & 8'd1` types it (p16);
  - a package call `q::g(P) ^ 8'd1` keeps it too (p17; v11u503repro XA a61);
  - a system call `$bits(P) & 8'd1` types it (p18);
  - a call that IS the right side keeps § caUserCallRhsNotReduced276's rule (p19).
- This law is needed beside the XOR law. Without it, XOR recursing in the whole fold moved these off STRICT_EQUAL:
  - v11u520repro O/o10 (`{P[3:0] ^ Q[3:0], 4'h0}`) and v11u276repro VR/vr09 (`P[3:2] ^ P[1:0]`), at the part-select
    stop;
  - 14 cases of v11u503repro XA, XC and XD (`g(A) ^ 8'd1`), at the call operand. A first gate on that draft read
    `regressions=14` in the probe stage and was stopped there.
  The same shapes under `&` and `+` (v11u503repro XA a58, XC k10, XD m12, P7/p15) were wrong on the base, which read
  the argument. They now have golden's typing; the cont_assign fold, pass 503's residue, still differs.

Clauses with their pairs: `CLAUSES` (15 lines). Every pair differs in the named property only.

## 2. Grid (tests/probe/r11u779repro/cases/G7 and P7; tools/probe/r11u779repro/cases for the residues)

The cells vary these axes:
- operand forms: net, net bit-select, literal, concatenation, select index expression, part-select, cast, bare name;
- operators: `^`, `~^`, `&`, `|`, ternary;
- operand position;
- parameter form: untyped sized binary, hex or decimal, unsized int, typed logic, localparam, override present;
- scope: module body, generate-if, for-generate with three iterations, two instances, always_comb.

Both views were run against golden, on the base binary and on the final binary (cell runner, PJOBS=2). The 396
cells are:
- this pass's 62 cells;
- pass 778's 15 X cells (read only);
- the 20 head-7 cases;
- the held-out neighbours: every probe case of the laws at this site (49, 50, 276 and its verifier, 512, 520 and its
  verifier, 578), 172 tests/probe and 127 tools/probe cells.

The 503 call shapes (XA a41, a58, a61; XC k01, k03, k04, k10; XD m01, m07, m12; XE n04) were run as a separate set.

- parse view: 69 cells move to STRICT_EQUAL; 0 cells leave STRICT_EQUAL.
- elaborated view: 69 cells move to STRICT_EQUAL; 0 cells leave it.
- Cells that move but stay not equal, all toward golden in dump lines:
  - v11u520repro O/o04 and o07: the cont_assign fold, pass 520's;
  - r11u520repro PB/b19;
  - G7/g31 and P7/p15 (residues).
- Object keys: no cell has a reached object that neither golden nor the base has. The only new objects are setRange's
  loc-less typespec, its range and its two parentless UINT constants, and golden has them at the same place.
- Switch identity: with `R11U779_OFF=1` the final binary writes the base's bytes on 394 of 396 cells in each view. The
  other two are v11u512repro VK/vk03, which slang rejects on both binaries, and v11u512repro VE/ve19, where Surelog
  fails under the cell runner.
- Surelog logs of every evidence cell are free of `ERR:` and `SNT:`; slang logs are free of `error`.

Coverage, parse view: golden shows the retyping in 62 cells (this pass's, pass 778's X and head 7). The pass
reproduces all 62 at STRICT_EQUAL. In G7/g31 golden types nothing, and neither does the pass binary.

## 3. Probe cases converted (from the gate; see section 6)

Predicted:
- head 7's 20: r11u427repro XO/xo01, xo02, xo03, xo04, xo05, xo06, xo08, xo09, xo10, xo12, xo13, xo14, xo15, xo16,
  xo17, xo18, xo19, xo22, xo24 and OT/ot11;
- r11u276repro RK/rk04, rk10, rk27, rk29, rk33, rk34, rk36;
- v11u276repro VR/vr01, vr10, vr21, vr29, vr31.

The census heads these leave are 7 and 11.

Measured on the final binary, probe stage: `regressions=0 conversions=36 changes=0 only-fresh=57`. The 36 CONVERSION
lines are exactly the 32 predicted plus r10earl_repro ss, tl, ud and ue. These are Earlgrey-derived cells with XOR
chains over parameter bit-selects; pass 276's README names ss and tl. The 57 only-fresh rows are this pass's
tests/probe cases.

## 4. Residues

- G7/g31 `(R[1] ~^ R[0]) & Q[0]` (tools/probe). The typing is now golden's (neither R nor Q). Golden keeps the
  XNOR operation unfolded in the cont_assign; ours folds it to a constant. That is the cont_assign fold's site, not
  this law's.
- P7/p15 `g(P) & 8'd1`, P7/p17 `q::g(P) ^ 8'd1` and P7/p19 `q::g(P)` (tools/probe).
  - p15 now has golden's typing. Golden keeps the `&` operation, while ours folds it: § xorReduces503's
    `&`/`+` residue.
  - p17 and p19 are CMP_FAIL on both binaries, at the call's own objects, and do not move.
- P7/p09 (tools/probe): `P[3:0] & Q[3:0]` inside a generate-if. The generate-scope fold harvest
  (§ selectReadNeedsReduce50's srlgHarvestSelBases50) reads every select base. Golden keeps both located. The law
  abstains; the cell is STRICT_NOTEQUAL on both binaries.

## 5. Heads not taken (the brief's limit of three laws)

- Head 6 (21 cases, a package missing under the design): four shapes.
  - 13 cases in v11u262repro VD/VH: `rp::K` shadowed by a module localparam `K`; the package listing and order face
    of pass 262's residues.
  - 4 cases with a package function or task holding a typedef or an import: r10v157repro v157_p3_fn,
    r11u304repro TD/t09, v11u304repro VT/vt21 and vt22.
  - 2 cases with a package class: r11u214dec E/k01, r11u459repro FT/ft05.
  - v11u403repro VI/vi06 and v11u465repro VL/vl24.
- Head 8 (19 cases, a package's vpiTop): a foreach over a queue, dynamic or fixed array in a package function or an
  out-of-body class method. Cases: r11u252repro L, r11u253repro F and LV, v11u252repro, v11u253repro and
  r11u238repro F/f19.

## 6. Gate

One gate on the final binary, stages probe, surelog, uhdm2rtlil and svtests, exit 0:
- probe `regressions=0 conversions=36 changes=0 only-fresh=57 only-committed=0`;
- surelog `regressions=0 conversions=0 changes=0`, both modes;
- uhdm2rtlil `regressions=0 conversions=0 changes=0`, both modes;
- svtests `regressions=0 conversions=0 changes=1`. The one change is generated/tnoc DIFFERENT -> TIMEOUT. It is a
  load timeout of a row this pass does not reach, and the row is not run again by hand.

Content scan against the control sweep of pass 776: 98 rows moved, none of them a suite row and none an EQUAL row.
- The 36 conversions.
- The 57 cases of this pass (ONLY_SWEEP).
- r11u427repro XO/xo07, xo11, xo20, xo21 and xo23 stay NOT_EQUAL; their first divergence is still a decompile (the
  `6'o7x` overrides). They now hold golden's 21 location-less logic_typespecs (the base had 0), and none has an
  object that neither golden nor the base has. Their dump-line distance to golden grew by 59 lines; that is not
  judged further here.
- r11u123canon arms/t07 is RAW_STRICT_EQUAL to the control: same content, read by the raw walk.
