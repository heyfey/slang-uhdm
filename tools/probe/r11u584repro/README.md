# r11u584repro: census head "golden writes a constant where we keep an operation" (implementer pass 584)

Base 58a65ac1a (the pushed head cc1c5a887 plus the verified patch of pass
582). Matrix slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Direction
in every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. No
independent verifier has run on this pass yet.

## Target rows and clusters

Twelve rows, six tests of the uhdm2rtlil suite, each in default and
testflags. The head is a shared first differing field (golden a constant
with a `vpiDecompile`, ours an operation), not a shared rule. For each test,
the folded operation, the POSITION it stands in and its OPERANDS:

| cluster | tests | position | operands | golden | this pass |
|---|---|---|---|---|---|
| R | real_param_condition | an elaborated module parameter's value (`localparam real N = -0.0`) | unary minus of a real literal | UINT:0 size 32, the real_typespec ref, the initializer's span: the instance Value | closed at this position: § elabRealExprParamValue584; the test moves to its next layer (cluster R2) |
| R2 | real_param_condition (next layer) | a continuous assignment's right side reading a real parameter (`Q ? 1'b1 : 1'b0`, `!Q`, `N ? 1'b1 : 1'b0`) | a ternary condition / `!` over a real parameter | KEEPS the operation when the parameter's Value is fractional (Q = 0.25), installs the taken arm's own literal (`1'b0`) when it is whole (N = -0.0 -> UINT:0) | open (the opposite head: we fold where golden keeps); cases RC below |
| T | ibex_dummy_instr, ibex_if_stage | the range bound of a package typedef `typedef logic [LfsrWidth-1:0] lfsr_seed_t` used, through `import ibex_pkg::*`, as the type of a module parameter (and of a variable) | a package parameter minus a literal | INT:31 size 64 at the span of the first operand (`W`), in every copy of the typedef the module holds | open; reduced: cases/PT |
| G | genfor_local_unpacked_array_pattern_assign | the base of an indexed part-select / the index of a bit-select inside an assignment-pattern element (`assign m = '{a_i[g*4 +: 4]}`) in a for-generate block | genvar times / plus a literal | INT:0 / UINT:1 size 64 at the span of the LEFT operand (`g`), no parent | open; reduced: cases/GP |
| P | prim_lfsr_perm | an instance's parameter override `.StatePerm(RndCnstLfsrPermDefault)` whose actual is a package parameter of a 2-dimensional packed type valued by a concatenation | the concatenation of one sized literal | a BIN constant of the full width (`160'b...`), the child's declared parameter typespec, the child's default span, parented at a continuous assignment | open; reduced: cases/PO |
| D | DivisionOfSize | a package parameter's import copy in a module (definition and elaborated listings) | casts of concatenations of a sized literal | UINT:1 size 3 decompile "1", the parameter's logic_typespec | open (the import-copy producers; several layers: the parameter's own value, the `$bits` argument) |

Cluster R is the one whose rule could be stated generally and proven in
this pass. It is the boundary § elabWholeRealParamInt582 named as an
abstention ("a real expression we emit as an operation", its residues
w09 w10 w18 w28): this law moves that boundary. The rule is a rule of the
producer, not of the test: the elaborated Rhs of a parameter is the
instance Value, and the Value of a real-valued initializer is what
UHDM's ExprEval computes on its long double arms.

## § elabRealExprParamValue584 (R11U584_REALEXPR_OFF; R11U584_OFF drops the pass)

Site: src/ParamEmit.cpp, emitParameters, the elaborated param_assign Rhs,
before the generic `emitExpr` of the initializer (after the import-copy
folds, before § elabWholeRealParamInt582). Helper `realReducible584` beside
`wholeRealBits582`. No state. Trace: `R11U584_TRACE=<dir>` (or `=1`).

Surelog v1.92 source read: NetlistElaboration.cpp:470-560 (the default
param_assign road mints the Rhs from `instance->getValue` + adjustSize);
UHDM templates/ExprEval.cpp:4509-4575 (vpiAddOp / vpiPlusOp: only with TWO
operands, so a unary plus is not reduced), 4708-4743 (unary vpiMinusOp:
`get_value` fails on a REAL constant, the long double arm negates),
4744-4815 (sub, mult), 5066-5103 (power), 5104-5160 (div: a zero divisor
reduces nothing); Value.cpp:1104-1119 (`LValue::set(double)`: a whole
double is stored as an Integer when negative, Unsigned otherwise);
CompileHelper.cpp adjustSize (a UINT is masked to Bits(ts) and takes that
size, an INT takes the size).

What the law writes: a fresh constant at the initializer's span, parented
at the param_assign; a whole value -> `UINT:<v>` masked to Bits when not
negative, `INT:<v>` unmasked when negative, decompile the number, size
Bits; a fractional value -> `REAL:%f`, decompile `%f`, size 64; a
ref_typespec to the parameter's typespec (bound by the existing rhsRt
drain) when the parameter is typed. Bits = `wholeRealBits582` (real /
shortreal 32, realtime 64, an integral type its width); a plain untyped
parameter 64 and no typespec.

### Clauses and their evidence

Cases: tests/probe/r11u584repro/cases/RX (EQUAL or STRICT_NE with the
pass); residues tools/probe/r11u584repro/cases/RX. Every pair below
differs in the one line shown (the parameter's declaration line).

| clause (as in the code) | evidence |
|---|---|
| `topView` | every cell: the definition listing keeps the operation on both sides (golden and ours, byte-equal); only the elaborated listing holds the Value |
| `!inPackage` | A: residue tools/probe/r11u584repro/cases/RX/x19_pkg (the elaborated PACKAGE listing: golden REAL:-2.000000 size 32 at the operand's span, another producer) |
| `!isImported` | A: residue tools/probe/r11u584repro/cases/RX/x38_import (the import copy: golden INT:-2 size 32 in the importing module's elaborated listing, REAL:-2.000000 in its definition listing; not reproduced) |
| `!overridden` | the override road owns an overridden parameter (§ ovRealParamValue582): tests/probe/r11u584repro/cases/RX/x31_ov_negexpr (`.R(-2.0)`, already EQUAL, the law does not fire) vs tests/probe/r11u584repro/cases/RX/x32_sub_default (no override: the law fires; golden INT:-2 in both) |
| `bits584`: typed -> `wholeRealBits582`, plain untyped -> 64 and no typespec | B: tests/probe/r11u584repro/cases/RX/x01_neg_whole vs tests/probe/r11u584repro/cases/RX/x29_untyped (`localparam real R = -2.0` / `localparam R = -2.0`: INT:-2 size 32 with the real_typespec ref / INT:-2 size 64, no ref); x04_add_whole vs x64_untyped_whole (UINT:2 size 32 / size 64); x05_add_frac vs x36_untyped_frac (REAL size 64 with / without ref). A: residues RX/x69_signed_untyped (`localparam signed R`: golden INT:-2 size 32 int_typespec), RX/x70_ranged_untyped (`localparam [7:0] R`: golden UINT:44 size 8, int_typespec) |
| `se584.type->isFloating()` (a real-valued initializer) | A: residues RX/x30_neg_int_lit (`real R = -2`: golden INT:-2 size 32; ours keeps the operation), RX/x24_int_expr (`real R = 2 + 3`: golden UINT:5 size 32; ours UINT:5 size 64 from another arm) |
| `se584.kind` is a UnaryOp or a BinaryOp | a literal is § elabWholeRealParamInt582's; A: residue RX/x14_ternary (`1 ? 2.0 : 3.0`: golden UINT:2 at the ternary's span with the ref; ours the lazy-ternary arm, unreferenced) |
| `realReducible584`: unary MINUS | B: tests/.../RX/x01_neg_whole vs residue tools/.../RX/x22_uplus (`-2.0` / `+2.0`: golden INT:-2 / the operation: ExprEval's vpiPlusOp arm wants two operands); x81_neg_frac2 vs residue x80_uplus_frac (`-2.5` / `+2.5`) |
| ... binary `+ - * / **` | B: tests/.../RX/x77_add_one vs residue tools/.../RX/x78_logand_one (`1.5 + 1.0` / `1.5 && 1.0`: golden REAL:2.500000 / the operation); x34_pow (`2.0 ** 3.0`: UINT:8) |
| ... through IMPLICIT conversions only | B: tests/.../RX/x73_mul_one vs residue tools/.../RX/x74_cast_mul (`2.0 * 1.0` / `real'(2.0) * 1.0`: golden UINT:2 / the operation) |
| ... a parameter operand whose own initializer reduces | B (as a boundary golden shows only in value): tests/.../RX/x10_param_operand (`A = 1.5; R = A * 2.0`: UINT:3), x45_neg_param, x46_frac_param, x62_int_operand_param, x71_pkg_operand (`pk::A`), x47_ov_operand / x49_two_inst (an override's literal: per instance REAL:2.500000 / UINT:3). A: residues RX/x41_unred_operand (`A = $sqrt(4.0); R = A * 2.0`), RX/x63_ov_sqrt_operand (the override is `$sqrt(4.0)`), RX/x75_sqrt_mul (`$sqrt(4.0) * 1.0`): golden UINT:0 size 32 (Surelog reads the unreduced operand as 0); the law keeps the operation |
| ... a comparison operand | A: residue RX/x82_cmp_mul (`(1.5 > 1.0) * 2.0`: golden UINT:2) |
| value finite | B: tests/.../RX/x07_div_frac vs residue tools/.../RX/x43_div0 (`7.0 / 2.0` / `1.0 / 0.0`: golden REAL:3.500000 / the operation) |
| value in `(-9.2e18, 1.8e19)` | A: residue RX/x28_huge (`1.0e20 * 1.0`: an undefined conversion in Surelog, golden UINT:0) |
| whole -> integer, fraction -> REAL `%f` size 64 | B: tests/.../RX/x04_add_whole vs x05_add_frac (`1.5 + 0.5` / `1.5 + 0.25`: UINT:2 size 32 / REAL:1.750000 size 64); x01_neg_whole vs x02_neg_frac; x03_neg_zero (`-0.0`: UINT:0, not INT) |
| negative -> INT, unmasked | B: tests/.../RX/x79_sub_pos vs x08_sub_neg (`3.0 - 1.0` / `1.0 - 3.0`: UINT:2 / INT:-2); x61_neg_big (`-1.0e10`: INT:-10000000000 size 32); x76_logic8_neg (`logic [7:0]`: INT:-2 size 8) |
| mask the unsigned value to Bits | B: tests/.../RX/x15_big vs x55_longint_big (`real` / `longint`, `1.0e10 * 2.0`: UINT:2820130816 size 32 / UINT:20000000000 size 64); x56_logic33 (`logic [32:0]`, `1.0e10 * 1.0`: UINT:1410065408 size 33); x57_logic65 (size 65, UINT:6); x44_logic8 (`300.0 * 1.0`: UINT:44 size 8); x58_bit1 (`0.5 + 0.5`: UINT:1 size 1); x54_byte_whole (byte, signed) vs x76_logic8_neg (logic [7:0], unsigned): both INT:-2 size 8 |
| the value is the INITIALIZER's, not the parameter's converted one | B: tests/.../RX/x53_int_whole vs x37_int_frac (`int R = 1.5 + 0.5` / `1.5 + 0.25`: UINT:2 size 32 / REAL:1.750000 size 64, both with the int_typespec ref; slang's converted value of the second is 2) |
| span of the whole initializer | x21_neg_paren (`-(2.0)`: 2:23-2:29) |
| reads of the parameter | x20_neg_read, x25_add_read, x26_negfrac_read, x66_neg_zero_read: the continuous assignment's copy is § caWholeRealParamCopy582's (unchanged code), EQUAL once the Rhs is the Value |

Widths measured: 1 (x58), 8 signed and unsigned (x54, x76, x44), 32 (real,
int), 33 (x56), 64 (realtime x17/x65, longint x55, untyped x29/x64), 65
(x57); a result that does not fit: x15, x56 (masked), x61 (negative,
unmasked), x28 (out of range: residue).

### Grid and coverage

Driver: tools/probe/r11u584repro/grid.sh (scripts/converge.sh plus
build/uhdm-strictcmp; `R11U584_TRACE=1` names the cells the law fires on).
Verdicts, pristine > pass 584:

| cells | verdict |
|---|---|
| x01-x10, x15, x18, x20, x21, x25, x26, x29, x32, x34, x36, x37, x39, x42, x44-x49, x53-x58, x61, x62, x64, x66-x68, x73, x76, x77, x79, x81 | NOT_EQUAL > STRICT_EQUAL |
| x27, x31, x35 (controls: an override, a comparison) | STRICT_EQUAL > STRICT_EQUAL; x12 (a cast, control) STRICT_NE > STRICT_NE (pre-existing column) |
| x16, x17, x50, x65 | NOT_EQUAL > NOT_EQUAL: the constant is now golden's; what is left is the shortreal / realtime typespec kind (golden short_real_typespec / time_typespec, ours real_typespec; = 582's residue 7) |
| x71 | NOT_EQUAL > NOT_EQUAL: R is golden's; the package listing of `pk::A` (decompile as written) is pre-existing |
| x72 | NOT_EQUAL > NOT_EQUAL: Q and N are golden's; the continuous assignments are cluster R2 |
| x11, x14, x19, x22, x24, x28, x30, x38, x41, x43, x59, x60, x63, x69, x70, x74, x75, x78, x80, x82 | NOT_EQUAL unchanged (residues above; x22 x43 x74 x80 also show golden's typespec ref on a KEPT real operation of a typed parameter, ours none, pre-existing) |

Coverage, elaborated module param_assign Rhs of a real-valued operation
(golden vs ours, `parhs.py`): golden writes the Value constant in 63
cells; the law fires in 52 of them and writes golden's constant in all 52
(x16 x17 x50 x65 only differ in the typespec object's kind); it abstains in
11 (x14 x24 x28 x30 x38 x41 x63 x69 x70 x75 x82). Cells where the law acts
and golden does not: 0 (golden keeps the operation in x11 x12 x22 x43 x59
x60 x74 x78 x80, and the law does not fire there). The package listing
(x19) is another producer.

Switch-off identity on the grid: every RX and RC case with R11U584_OFF and
with R11U584_REALEXPR_OFF against the base binary: 160 runs, 0 differ.

## Residues (first differing object after this pass)

Target tests:
- real_param_condition (R2): the elaborated continuous assignment
  `assign t_tern = Q ? 1'b1 : 1'b0` (11:19): golden keeps the operation,
  ours a location-less UINT:1. The rule (pairs cases/RC/c01_tern_frac vs
  c02_tern_whole, c03_not_frac vs c04_not_whole, each differing in `0.25`
  / `1.0`): a real parameter read by the cont_assign fold is its Value; a
  FRACTIONAL Value is a REAL constant on which ExprEval's integer arms
  (`get_value`) fail, so a ternary condition and `!` keep the operation; a
  WHOLE Value is an integer, so the ternary installs the taken arm's own
  literal (`1'b1` at its span, § caTernLitArmKept545's outcome) and `!`
  folds (c04 already EQUAL). Our folds ask slang, whose value is the real:
  § srlgCondOpInstValueTernFold9's `leafValue9` and the whole-signal
  ternary at § elabCaTernaryFoldIntConst22 refuse a real condition
  (`isInteger()`), and the generic fold then mints slang's value. Next
  step: make those reads see the Value (integer when whole) and keep the
  operation on a fractional one.
- ibex_dummy_instr, ibex_if_stage (T): cases/PT/t01_param_imported_td
  (`import p::*; #(parameter t S = 5)`, `typedef logic [W-1:0] t` in p)
  and t02_var_imported_td (a variable of the same imported typedef) both
  show golden's INT:31 size 64 at `W`'s span in the module's copies of
  the typedef (and a second copy `p::t` under the alias reference), ours
  the operation over a ref_obj `work@dut.S.W`; t03_param_qualified_td
  (`p::t` without the import) is EQUAL. The property is the wildcard
  import of the typedef; not decoded further.
- genfor_local_unpacked_array_pattern_assign (G): cases/GP. Pairs on
  golden: g02_gen_pattern_partsel (`assign m = '{a_i[g*4 +: 4]}` in a
  generate) folds the base to INT:0 size 64 at `g`'s span, parentless,
  where g04_gen_concat_partsel (`{...}`, the same select) and
  g01_gen_select_plain (no pattern) are EQUAL; g05_gen_pattern_bitsel
  (`'{a_i[g+1]}`) folds a bit-select index the same way (UINT:1 at `g`).
  g03_mod_pattern_partsel (a localparam base outside a generate) differs
  in other fields only. The test has further layers (the parent of the
  width expressions of port connections).
- prim_lfsr_perm (P): cases/PO/o02_pkg_param_2d_concat_override (a
  package parameter of type `logic [3:0][1:0]` valued `{8'h1e}`, passed as
  an override): golden BIN `8'b00011110` with the child's declared
  typespec at the child's default span, parented at the child's
  continuous assignment; ours the concatenation. o01 (no concatenation)
  is EQUAL, o03 (a 1-dimensional typedef) is uhdm-cmp equal. Pass 581's
  cluster D (CompileHelper.cpp:4266-4285, the multidimensional
  `vpiReordered` road) is the same producer.
- DivisionOfSize (D): the module's import copy of
  `parameter logic [2:0] PartInvDefault = 3'({3'({3'h1})})`: golden
  UINT:1 size 3 in the definition listing too; several layers (the
  parameter's own value field, the `$bits(PartInvDefault)` argument).

Rule residues of this law: listed in the clause table (abstentions).

## Movers

Predicted before the scan: real_param_condition default and testflags
(first divergence moves from the param_assign to cluster R2; the row
stays CMP_NOTEQUAL), the cases of tests/probe/r11u584repro. Corpus scan
for real-typed parameters with an operation initializer (fence-filtered):
DoublePres (Surelog suite: SLANG_REJECT, no database), realexpr,
real_param_logand, LargeModuleParameter, LibraryIntercon,
RealLiteralSeparators (literal initializers only: no firing).

## On/off scan

`onoff.py` (the pass binary against R11U584_OFF and, per row that
differs, R11U584_REALEXPR_OFF alone; R11U584_OFF against the base
binary), the probe set and both suites in both modes, fence-filtered,
under heavy.lock:

    rows=44081 same=44033 DIFF=48 TIMEOUT=0 OFFDIFF=0

The 48 DIFF rows: uhdm2rtlil real_param_condition default and testflags
(predicted) and 46 cases of tests/probe/r11u584repro/cases/RX (every case
the law fires on; the controls x12 x27 x31 x35 do not move). No other
probe case, no other corpus row. OFFDIFF=0: with R11U584_OFF every row's
bytes equal the base binary's.

sv-tests: a stage-five run of the pass binary with `R11U584_TRACE=<dir>`
(2346 rows, fence-filtered by the harness): the law fires on no row (no
trace file; the trace was checked to write on x01); the stage compares
`regressions=0 conversions=0 changes=0` with its baseline.

The gate is reported with the patch.
