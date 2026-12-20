# Pass 755 (implementer): generated/rggen of the sv-tests stage

Base: 09dafc3b9.  Target: the sv-tests row `generated/rggen/rggen.sv` (one
mode).  No independent verifier has run on this pass yet.

**Result: the row does not convert.**  It reads DIFFERENT (uhdm-cmp not
equal, strict NOT_EQUAL) on the base and after the pass.  Its first two
divergences are taken (two laws below); its third is the element select of a
parameter of several packed dimensions, the family the brief reserves
(param_packed_3d_elem_override, golden contradicts IEEE 1800-2017 7.4.6
there), and is not taken.

## Table by cause

Direction: golden (Surelog) first, ours second.  Each row was read with
`uhdm-cmp` on the row, then removed in a scratch build to read the next.

| # | Object, field | Golden / ours | Minimal cell | Cause | Taken |
|---|---|---|---|---|---|
| 1 | `u_block_0.g_register_0.u_register.u_register_common.g_decoder[0].u_decoder`, param_assign of `USE_ADDITIONAL_MATCH` (rggen_address_decoder.sv 10:53), the Rhs constant | `vpiDecompile:1'b0` / no decompile (value BIN:0 size 1 on both) | tests/probe/r11u755repro/cases/A/a1_relay_fill: `parameter bit Q = '0` relayed `child #(.P(Q))` (the brief said the instance does not override; it does, by the parent's own `'0` default) | the one-bit skip of the override round trip (`ovEncScalarSourceSkipsHops28`) returns the `'0` producer's encoding before any render, so the decompile stays empty | § scalarFillHopDecompile755 |
| 2 | `u_block_0.g_register_0.g_bit_field_0.u_bit_field`, param_assign of `SW_READ_UPDATE` (rggen_bit_field.sv 38:37, `SW_READABLE && (SW_READ_ACTION != RGGEN_READ_DEFAULT)`) | `UINT:0`, decompile `0`, const type 9 / `BIN:0`, `1'b0`, const type 3 | tests/probe/r11u755repro/cases/F/f14_par_and_cmp (E/e01 the enum shape of the row) | the elaborated fold of a parameter classes `&&` and `||` with the comparisons (BIN); UHDM ExprEval's vpiLogAndOp / vpiLogOrOp mint UINT | § logicalOpFoldUint755 |
| 3 | `u_block_0.g_register_10.g[0].g_bit_field_1.g[0].u_bit_field`, param_assign of `INITIAL_VALUE` (block_0.sv 1897:30, `.INITIAL_VALUE(REGISTER_10_BIT_FIELD_1_INITIAL_VALUE[i][j])` over `parameter bit [3:0][3:0][1:0] ... = {16{2'h0}}`) | a `var_select` (two constant indices, no fold) as the Rhs, and the child's parameter value `BIN:0` / the folded constant `2'b00` | tools/probe/r11u755repro/cases/H/h02_const2 (constant indices), h01_genvar2 (genvars, the row's shape), h04_genvar2_hex | the element select of a parameter of several packed dimensions: golden keeps the select and gives the child the value BIN:0 for every element (h04 `8'h1b`: the LRM elements are 2'b11, 2'b10, 2'b01, 2'b00); Surelog bug record surelog-packed-array-param-element-select-is-one-bit | not taken (reserved family; golden's value is not the LRM's) |

Distances of the row (golden against ours, `uhdm-dump` lines that differ,
noisy: ids and order): base 417613, after 417546.  The chain left is at
least one cause (3); what stands behind it was not read (no scratch build can
remove it without writing golden's select form).

## § scalarFillHopDecompile755 (src/ParamEmit.cpp, ovEnc8's NamedValue arm; switch R11U755_FILLHOPDEC_OFF)

An override actual that names a parameter (a relay, a localparam, a package
parameter, through any number of hops) whose value was born of the unbased
unsized `'0` fill reaches the one-bit skip with the producer's encoding and no
decompile (the `'0` arm of ovEnc8 leaves the render to the hop).  Golden
writes the decompile of the Value the hop parameter stores
(Value::decompiledValue): a parameter whose `'0` is its own declaration
default was sized by its declaration's adjustSize, `1'b0`; a parameter
overridden by a written `'0` stores the actual compiled in the parent with no
adjustSize, the unsized `'b0`.  Value, size and const type stand.

Clauses: tools/probe/r11u755repro/CLAUSES.  Pairs: A/a1_relay_fill against
A/a5_relay_fill1 (`'0` against `'1`: golden `1'b0` against the decimal `1` of
another road); A/a1_relay_fill against D/d16_ovfill_samedef (the hop
parameter not overridden against overridden by `'0`: `1'b0` against `'b0`).
Abstentions: a sized `1'b0` source (A/a4, the base is right); wider fills
(A/b7 `bit [3:0]`: golden `4'b0` size 4; A/b6 `int`: `32'b0` size 1); the
untyped relay (A/b9); D/d07, d08, d09 (int, logic [3:0], untyped formal over
the one-bit source: the decompile is now golden's, a bit-select read in the
continuous assignment is another cause).

Grid (cases under tests/probe/r11u755repro/cases/A and D): child default
`'0`, `'1`, `1'b1`, `0` (b1-b3); `bit`, `logic`, `bit [0:0]`, a logic mid
into a bit child (b4, b5, b8, d15); readers: continuous assignment, none,
generate if, always_comb, an operation (c1-c4); the mid overridden by `'0` or
`1'b0` (d01, d02, d16); two hops (d03); a localparam (d04); a generate for of
three (d05); two children in two mids (d06); a package parameter (d10); a
generate if (d11); a generate-block localparam in a loop of two (d12); the
parameter after an overridden one (d14).

## § logicalOpFoldUint755 (src/ParamEmit.cpp, the elaborated fold of a parameter's initializer; switch R11U755_LOGOPUINT_OFF)

A parameter whose initializer is a logical `&&` or `||` folds in the
elaborated view to UHDM ExprEval's vpiLogAndOp / vpiLogOrOp constant
(templates/ExprEval.cpp:5018 and the arm above it): `UINT:<v>`, decompile
`<v>`, const type 9.  The base classed them with the comparisons, which keep
reduceCompOp's BIN `1'b<v>` (and so do `->` and `<->`).  The size is the
type's width for a typed parameter (`bit [3:0]`: 4, `int`: 32), the range's
for a ranged untyped one, and the operator's one bit for an untyped one.
Only the elaborated view: golden's definition listing keeps the operation
there, as the base does.

Pairs: F/f14 against F/f09 (`&&` against a comparison), F/f04 against F/f11
(`||` against `->`), F/f14 against F/f15 (`&&` against `<->`), F/f17 against
F/f05 (`bit [3:0]` against untyped), F/f16 against F/f05 (`[3:0]` against
untyped).  Abstentions: G/g13 (an x operand: no fold on either side), G/g01
(a package localparam: the constant is golden's, the package comparison and
reads are other causes), G/g04, G/g08 (a `U[0]` read: golden's folded read of
the select is another cause).

Grid (tests/probe/r11u755repro/cases/E, F, G): operands literal, parameter,
comparison, mixed (f01-f08, f12, f13); the row's enum shape (e01, e02); an
override that makes the value 1 (f10, e04); types bit, logic, untyped,
ranged, vector, int (f05, f06, f16-f18); a header parameter read by a
continuous assignment (g02: golden's reading copy follows by itself); a
generate-block localparam (g03, equal on the base); two and three instances
(g06); a generate for of three instances (g07); an override actual `W && ...`
(g09, equal on the base); a generate condition (g10); logic `||` (g12).

## Coverage

74 cells, both modes (default and `-elabuhdm`).  Cells where golden differs
from the base: 61 in each mode; the patched binary makes 46 of them
STRICT_EQUAL in both modes (59 cases under tests/probe, 13 of them equal on
the base as the other side of a pair).  The 15 residue cells under
tools/probe are wrong on both binaries (A/b6, b7, b9, D/d07-d09, d13, G/g01,
g04, g08, g13, H/h01-h04); 6 of them moved toward golden (D/d07-d09, G/g01,
g04, g08), none away.  Cells with an object neither golden nor the base has:
0 (lcobjects over both modes: no FLAG, idnew 0, go_n never above go_p).
Switch-off identity: with R11U755_OFF, or with both switches, the binary
writes the base's bytes on all 74 cells in both modes and on the row.

## Neighbouring passes

The probe cases of every pass run in the gate's probe stage.

## Predicted movers (written before the gate)

- sv-tests: generated/rggen/rggen.sv moves in content (toward golden, the two
  causes) and stays DIFFERENT.  No verdict change expected elsewhere.
- surelog and uhdm2rtlil stages: no verdict change (measured on the scratch
  build of the final source: regressions=0 conversions=0 changes=0 in both).
- probe: only this pass's new cases.
- Content movers possible in open rows holding a relayed one-bit `'0` fill
  parameter or a parameter initialized by `&&` / `||`; each one read in the
  content scan below.

## Gate

One gate on the delivered binary, stages probe, surelog, uhdm2rtlil and
svtests (the downstream stage not run): exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=59 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers against the prediction: none by verdict (as predicted); the 59 fresh
probe rows are this pass's cases.

Content scan against the control sweep of the base: 60 rows moved in
content, the 59 new cases (ONLY_SWEEP) and generated/rggen/rggen.sv
(NOT_EQUAL against the control: the two causes above, 37 firings of the first
law and 262 of the second in its trace; it stays DIFFERENT against golden,
its first divergence now cause 3).  Two rows read RAW_STRICT_EQUAL (the raw
walk): probe r11u123canon arms/t07_nested_struct_dag16 and the sv-tests
generated/tnoc row; neither law fires in either (the pass's trace is empty
on both), so their bytes moved only by ids.  No open row other than the
target moved.
