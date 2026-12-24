# Pass 814 (implementer): a concatenation of constants with a left shift reduces whole

Base: 9f7b505a28 (the pin move to slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5; the 7346 probe cases in the gate; passes 803, 804, 805,
806, 808, 809, 810). Direction everywhere: golden (Surelog) first, ours
second. Target: the uhdm2rtlil test `shift_selfdet_concat`.

## Step 0 (written before any edit, on the base binary)

### shift_selfdet_concat (default and testflags)

- Verdict: CMP_NOTEQUAL in both modes (cell runner, parse view: uhdm-cmp
  fails, 106 differing dump lines; the `-elabuhdm` view 252).
- First difference: the elaborated child `u` of `mid #(.P(8)) m`, port
  `in`, HighConn `{1'b1 << P, 1'b0}`: golden ONE constant `BIN:00` of
  vpiSize 2, vpiConstType 3, no decompile, at the concatenation's span
  13:10-13:27, parent the port; ours the concatenation (the shift under it
  kept: hcConstShiftFolds809 abstains where the parent reduces). Then the
  elaborated continuous assignments: `cat = {1'b1 << P, 1'b0}` golden
  `BIN:00` size 2 with NO span, no decompile; `fit = {4'b0001 << 2, 1'b1}`
  golden `BIN:01001` size 5, no span; ours the operations. `rep =
  {2{1'b1 << P}}` and `sig = {b, 1'b1 << P}` are already equal (golden
  folds the replication to `00` with its int_typespec; keeps `sig`'s
  operation with the shift unfolded inside). The definition view is equal.
  The rest is the weakly-referenced tail (golden lists a second `port in`
  of `u` there).
- Shape: a concatenation whose every operand reduces to a constant, one of
  them a left shift with a sized left operand, as a port actual of an
  elaborated child and as the whole right side of a module-scope
  continuous assignment.
- What moved it: a new test of uhdm2rtlil v0.71.5, and Surelog v2.3 (its
  UHDM) is what makes golden fold: Surelog v1.96 on the same source keeps
  the operation at the port and at `cat` and `fit` (measured on the v1.96
  tools). UHDM v2.3's ExprEval sizes a folded left shift `w0 + s` from a
  sized left operand and cuts a shift that is a DIRECT operand of a
  concatenation or replication back to the left operand's width
  (`shiftAtLeftWidth`, templates/ExprEval.cpp:243-277, called at :5777 and
  :5888, issue #1958); v1.96 made every shift a 64-bit UINT, which aborts
  the concatenation arm (`c1 = nullptr` on a 64-bit integer operand of a
  multi-operand concatenation).
- Nearest laws: at the continuous assignment caConcatReduceOperands630
  (src/ModuleEmit.cpp; its operand table reads `<<` as a 64-bit integer,
  which aborts: the v1.96 reading); at the port actual
  hcConstShiftFolds809 (folds a shift alone where its parent does not
  reduce, abstains where the whole concatenation reduces: residue R t02,
  n01 of pass 809).

## Grid

Cells (both views each: the parse view and `-elabuhdm` / `--elabuhdm`):

- P (port actual): `sink (input [15:0] in, output [15:0] out)` instantiated
  as `sink u(<actual>, port)` in `mid #(parameter P = 3) (input b, output
  [15:0] port)`, which `top` instantiates as `mid #(.P(8)) m(b, port)`,
  unless the cell says otherwise (p14 two instances P = 8 and P = 1, p15
  P = 0, p18 named connection, p19 a generate-for of three, p30 a
  generate-if, p26 the child in the top module, p34 a 1-bit port, p35 an
  80-bit port, p36 no parameter anywhere, p37 the top without parameters,
  p38 a parameterized child, p32 an interface instance).
- C (continuous assignment): `assign o = <rhs>;` in the same `mid` (no
  child), instantiated with `.P(8)` unless said otherwise (c10 P = 0, c12
  no override, c21 the top module, c27 a 1-bit left side with P = 1, c28
  two instances, c13 / c20 generate-for / generate-if, c29 an interface).
- S (other sites, the brief's item 3): an always_comb, an always_ff, a net
  declaration assignment, a localparam, a parameter initializer, a
  localparam in a generate-if, a function argument.

Golden (Surelog v2.3) against the base, by cell. "folds" means one BIN
constant (P: at the concatenation's span, parent the port, no decompile; C:
no span, no decompile, as caConcatReduceOperands630 already writes).

| cell | form | golden | base | pass |
|---|---|---|---|---|
| p01 / p09 / p10 | `{1'b1 << P, 1'b0}`, `{1'b1 << 2, 1'b0}`, `{4'b0001 << 2, 1'b1}` | folds 00, 00, 01001 | concatenation | EQUAL |
| p02 / p21 / p27 / p23 | sized binary, hex, decimal, x/z literals | folds (100, 10100011, 10101, x01z0) | concatenation | EQUAL |
| p04 / p05 | a replication / a nested concatenation of literals | folds 110, 100 | concatenation | EQUAL |
| p13 / p15 | one operand `{1'b1 << P}`; P = 0 | folds 0; 10 | concatenation | EQUAL |
| p14 / p18 / p19 / p30 / p26 / p34 / p35 / p36 / p37 / p38 | two instances, named, generate-for, generate-if, top, narrow and wide port, no parameter, parameterized child | folds in every instance | concatenation | EQUAL |
| p07 / p08 / p29 / p39 / p40 | unsized literal, net, net amount, replication of a net, nested with a net | keeps | equal | equal (unchanged) |
| p11 / p12 | `{b, 1'b1 << P}`, whole `{2{1'b1 << P}}` | the 809 fold / its own fold | equal | equal (unchanged) |
| p17 / p16 | `{1 << P, 1'b0}`, `{4'b1000 >> P, 1'b0}` | keeps, the shift alone folds at 64 bits | strict endcol (elab) | unchanged |
| p03 / p22 | a parameter operand (untyped, `[3:0]`) | keeps, the parameter a 64-bit UINT | ref_obj | unchanged (abstains) |
| p24 | `{Q << P, 1'b0}`, `localparam [1:0] Q` | folds 000 | concatenation | unchanged (abstains) |
| p06 / p20 / p31 | `{2'(1), 1'b0}`, `{1'b1 << P, ~1'b0}`, `{'h1, 1'b0}` | folds (010, 01; BIN:0 of no size for `'h1`) | concatenation | unchanged (abstains) |
| p25 | `{1'b1 << P, 1'b0} \| 2'b01` | the whole `\|` folds, UINT:1 of 64 bits | operation | unchanged (abstains) |
| p28 | `{1'b1 << 70, 1'b0}` | folds 00 | concatenation | unchanged (abstains) |
| p32 | an interface instance's actual | folds | concatenation | unchanged (abstains) |
| c01 / c07 / c08 / c09 / c10 / c12 / c21 / c28 | `{1'b1 << P, 1'b0}`: plain, parenthesized, `<<<`, one operand, P = 0, no override, top, two instances | folds 00 (10 for P = 0) | operation | EQUAL |
| c02 / c19 / c22 / c27 | `{4'b0001 << 2, 1'b1}`, `{3'b001 << 1, 1'b0}`, two shifts, a 1-bit left side | folds 01001, 0100, 010, 1 (sized at the left side) | operation | EQUAL |
| c18 / c25 / c31 | left operand `localparam [1:0] Q`, `localparam Q = 2'd1`, untyped P not overridden | folds 000, 000, and for c31 a 16-bit constant with a decompile (the general fold's own form for a 33-bit value) | operation | EQUAL |
| c23 | `{{2{1'b1 << P}}, 1'b0}` | folds 000 | operation | EQUAL |
| c03 / c04 / c05 / c06 / c15 / c17 | whole replication, `{b, 1'b1 << P}`, unsized left, net amount, `{{1'b1 << P}, 1'b0}`, `>>` | 00 / keeps / keeps / keeps / keeps / keeps | equal | equal (unchanged) |
| c11 / c30 | an overridden untyped parameter as operand or left operand | folds to a 16-bit constant with a decompile | operation | unchanged (abstains) |
| c14 / c16 | `{(1'b1 << P) + 1'b0, 1'b0}`, `{~(1'b1 << P), 1'b0}` | folds with the shift's w0 + s bits (10 bits) | operation | unchanged (abstains) |
| c24 | `{1'b1 << 70, 1'b0}` | folds 00 | operation | unchanged (abstains) |
| c13 / c20 / c26 | the same in a generate-for / generate-if, and `{2'b10, 1'b0}` in a generate-if | folds | operation | unchanged (residue, see below) |
| c29 | in an interface body | folds; the base lacks the elaborated cont_assign | lacks it | unchanged |
| s01 / s06 / s07 | always_comb, always_ff, net declaration | keeps | equal | equal (unchanged) |
| s02 / s03 / s05 / s08 / s09 | typed localparam / parameter initializer | the value constant sized at the concatenation (2), not the type (16): also for `{2'b10, 1'b0}` (s08) | vpiSize 16 | unchanged (another cause) |
| s04 / s10 | a function argument | a BIN constant, also for `{2'b10, 1'b0}` (s10) | UINT with decompile | unchanged (another cause) |

What every cell shares: one file, ANSI ports, a module (not a package)
parent, the parse view with `-nobuiltin`. Flipped where it matters: the
number of instances (p14, c28), the override (c12, p36), generate scopes
(p19, p30, c13, c20), the connection form (p18), port and left-side widths
(p34, p35, c27), the module depth (p26, c21, p37).

## Laws

Two laws, each with its own switch; `R11U814_OFF=1` drops the pass.

1. **§ caCatShiftSelfDet814** (`R11U814_CATSHIFT_OFF`, src/ModuleEmit.cpp
   inside caConcatReduceOperands630's operand table `m630`, its BinaryOp
   arm and its Replication arm). A left shift (`<<`, `<<<`) that is a
   DIRECT operand of the whole-Rhs concatenation of an elaborated
   module-scope continuous assignment, or the operand of a replication that
   is one, reduces to a constant of its LEFT operand's width when the left
   operand reduces to a constant of known width below 64 and the amount to
   a constant below 64. Before, the table read every shift as a 64-bit
   integer, which aborts the arm (the v1.96 UHDM reading). UHDM v2.3:
   templates/ExprEval.cpp:4989-5024 (the `w0 + s` size), :243-277
   (`shiftAtLeftWidth`, the cut to w0), called from the vpiConcatOp arm
   (:5888) and the vpiMultiConcatOp arm (:5777). The fold itself is the
   630 site's (slang's value of the concatenation, the 630 width check
   unchanged); the law only changes the operand's reading.
2. **§ hcConcatReducesWhole814** (`R11U814_HCCATFOLD_OFF`, src/ModuleEmit.cpp
   at the port connection of an elaborated child, before
   hcConstShiftFolds809's call). A port actual that is a concatenation
   whose every operand is modelled (a sized literal, a left shift of a
   sized literal below 64 bits by a constant amount below 64, a
   replication by a constant count of modelled operands, a nested
   concatenation of them) becomes one constant: BIN of slang's value
   (x and z digits kept), vpiSize the width, vpiConstType 3, no decompile,
   the concatenation's span and file, parent the port. Surelog: high_conn_
   compiles the actual with Reduce::Yes (NetlistElaboration.cpp) and the
   same vpiConcatOp arm joins the bits. This is pass 809's residue 1 (R
   t02, n01; landing z01's u1) and covers literal-only concatenations, which
   golden folds there under Surelog v1.96 as well (measured on p02, p04,
   p21 with the v1.96 tools): an older gap, not a move of the pins.

The law texts of passes 630 and 809 are not edited; law 1 adds a guarded
branch to 630's table, law 2 stands before 809's call (809 walks an
operation; on the constant it does nothing).

Clauses and their cases: `CLAUSES`. Cases: tests/probe/r11u814repro/cases/C
(22) and P (28), each STRICT_EQUAL in both views; residues and the S cells
under tools/probe/r11u814repro/cases.

## Measured on the pass binary

- Grid, 80 cells and the target's source, both views: 37 cells and the
  target go from not equal to STRICT_EQUAL in both views (C 16, P 21); 16
  cells equal on the base stay byte-identical (C 6, P 7, S 3); every
  abstention and residue cell is byte-identical to the base. Exit status 0 of our binary on every
  cell but the illegal one taken out (an instance array whose concatenation
  is not 16 bits wide: slang rejects it). Surelog logs free of `ERR:` and
  `SNT:`.
- Object keys (idlist23: type, name, line:col, parent type and name): no
  cell, in either view, holds a key above both golden's and the base's
  count (every cell-view counted).
- Switches: `R11U814_OFF=1` gives the base's bytes in every cell, both
  views. `R11U814_CATSHIFT_OFF` alone gives the base's bytes on every C cell
  and moves only the P cells (and the target); `R11U814_HCCATFOLD_OFF` alone
  the reverse.
- Coverage. Law 1: of the module-scope cells where golden folds a
  concatenation holding a shift (c01, c02, c07-c12, c14, c16, c18, c19,
  c21-c25, c27, c28, c30, c31), the law gives golden's constant in 16; not
  c11, c30 (an overridden untyped parameter: golden sizes the constant at the
  left side with a decompile), c14, c16 (a shift under another operator),
  c24 (amount 70). Law 2: of the port cells where golden folds the whole
  concatenation (p01, p02, p04-p06, p09, p10, p13-p15, p18-p21, p23, p24,
  p26-p28, p30-p32, p34-p38: 27 cells), the law reproduces 21; not p06 (cast), p20
  (unary), p24 (localparam left operand), p28 (amount 70), p31 (`'h1`),
  p32 (interface).
- Neighbours: every dut.sv under tests/probe and tools/probe whose text
  holds a brace with a shift in it or a concatenation in a connection
  (2421 cells, both views, base against pass, bytes): 2411 byte-identical,
  4 rejected by slang on both binaries (no database), 6 moved, each from
  not equal to STRICT_EQUAL in both views, no key above golden's and the
  base's: tests/probe/r11u630repro/cases/C/c30_lit_shl and
  cases/P/p09_shl (both opened by the pin move: `{2'd1 << 1, 1'b0}`,
  `{A << 2'd1, 1'b0}`), tools/probe/r11u131repro/hcc/h07_concat,
  tools/probe/r11u809repro/cases/R/t02_concat_const_actual,
  tools/probe/v11u809repro/cases/R/n01_concat_all_const and
  tools/probe/v11u809repro/landing/z01 (284 to 180 differing dump lines in
  the parse view, 1220 to 1194 elaborated; the rest are listing order and
  the weakly-referenced tail).

## Prediction for the gate (written before it)

- probe: `regressions=0`, conversions 2 (r11u630repro C/c30_lit_shl and
  P/p09_shl, NOT_EQUAL to EQUAL), only-fresh 50 (this pass's cases).
- uhdm2rtlil: `regressions=0`, conversions 2 (shift_selfdet_concat default
  and testflags). No other uhdm2rtlil test holds the shape (a grep of the
  sources for a constant concatenation in a connection or a shift in a
  continuous assignment's concatenation finds none outside the target).
- surelog: `regressions=0 conversions=0` (the constant concatenations in
  connections of the suite stand in rows that are SLANG_REJECT or
  not run: YosysTests, YosysOpenSparc, Earlgrey_f49474bc, rggen); a
  content move is possible in an open row with such a connection.
- svtests: `regressions=0 conversions=0`; rggen (DIFFERENT) may move in
  content.

## Gate and content scan

One gate on the pass binary, `--corpus "probe surelog uhdm2rtlil svtests"`,
exit 0:

    probe       regressions=0 conversions=2 changes=0 only-fresh=50 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0  (EQUAL 1952 of 2346)

Conversions: probe r11u630repro/cases/C/c30_lit_shl and cases/P/p09_shl
(NOT_EQUAL to EQUAL), uhdm2rtlil shift_selfdet_concat default and testflags
(CMP_NOTEQUAL to CMP_EQUAL). As predicted. The downstream stage was not run
(the master's landing gate runs it); a downstream verdict can move only on
shift_selfdet_concat, whose database moved.

Content scan against the control sweep of the base: content moved in 54
pairs: the 50 new cases (ONLY_SWEEP), the two probe conversions and
shift_selfdet_concat in both modes. The two RAW_STRICT_EQUAL pairs
(r11u123canon arms/t07_nested_struct_dag16, sv-tests tnoc) are the known
noise of every scan. No other row moved; rggen did not.

## Residues (causes left, each with its minimal source)

1. A generate scope's continuous assignment whose whole right side is a
   concatenation of constants (tools/probe/r11u814repro/cases/C/c26_gen_if_lits
   `assign o = {2'b10, 1'b0};` in a generate-if; c20, c13 with the shift):
   golden folds to the unlocated BIN constant as at module scope and the
   definition view's operands lose their parent; the gen-scope cont_assign
   path (genCaReplWholeFold78's site) folds a replication only. Not
   shift-specific; the next law at that site.
2. A typed parameter or localparam whose initializer is a concatenation
   (cases/S/s08_localparam_lits `localparam [15:0] L = {2'b10, 1'b0};`, and
   s02, s03, s05 with the shift): golden's elaborated param_assign constant
   has the concatenation's vpiSize (3), ours the type's (16). Not
   shift-specific.
3. A function argument that is a concatenation of constants
   (cases/S/s10_func_arg_lits `f({2'b10, 1'b0})`, s04 with the shift):
   golden a BIN constant, ours a UINT with a decompile and another
   typespec. Not shift-specific.
4. The port actual's other operand forms golden folds (abstentions of law
   2): a cast (P/p06), a unary operator (P/p20), a localparam left operand
   (P/p24), an amount of 64 or more (P/p28), an unsized based literal
   (P/p31: golden writes BIN:0 with no vpiSize), an interface instance's
   actual (P/p32), an enclosing operator (P/p25: golden folds the `|` to a
   64-bit UINT at the concatenation's span). A parameter operand keeps the
   concatenation in golden with the parameter turned into a 64-bit UINT
   constant (P/p03, P/p22).
5. At the continuous assignment: an overridden untyped parameter as an
   operand or a left operand (C/c11, C/c30: golden's constant is sized at
   the left side, 16 bits, with a decompile), a shift under another
   operator (C/c14, C/c16: golden keeps w0 + s bits), an amount of 64 or
   more (C/c24).
6. An interface body's continuous assignment (C/c29): the base does not
   write the elaborated cont_assign at all (another cause).

## Surelog bugs

None decided from the standard. Golden's `{1'b1 << P, 1'b0}` = 2'b00 is the
IEEE 1800-2017 11.6.1 reading (a shift is self-determined in a
concatenation, its width the left operand's). Noted, not a target: UHDM's
fold of `1'b1 << 70` computes `val0 << val1` on 64 bits with an amount of 64
or more (undefined in C++; the masked low bit happens to be 0 in p28, c24),
and `{'h1, 1'b0}` folds to a BIN of no vpiSize (p31).

No independent verifier ran inside this pass; the verify pass follows.

