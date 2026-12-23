# r11u804repro: a folded left shift of a sized operand keeps its bits (Surelog v2.3)

Pass 804 of the convergence of slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5 (base: the pin-move commit). Census head 1: "golden's
constant has a vpiSize ours lacks".

Direction in every diff: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Step 0 (written before any source edit; base binary of the pin-move commit)

| target | mode | verdict | first difference | source at that place | moved by |
|---|---|---|---|---|---|
| Scr1SvTests | default | CMP_NOTEQUAL | elab `param_assign` Rhs constant UINT:1073741824, golden vpiSize 62, ours 64 | `scr1_pipe_ialu.sv:68` `localparam SCR1_DIV_CNT_INIT = 32'b1 << (`SCR1_XLEN/SCR1_DIV_WIDTH - 2);` (untyped, left operand a sized 32-bit literal, shift 30) | Surelog v2.3 |
| Scr1SvTests | testflags | CMP_NOTEQUAL | the same constant (62 against 64) | the same line | Surelog v2.3 |
| YosysOldOpen | default | CMP_NOTEQUAL | elab `param_assign` Rhs constant UINT:1, golden vpiSize 24, ours 64 | `openmsp430/rtl/omsp_dbg.v:189` `parameter CPU_ID_LO_D = (BASE_D << CPU_ID_LO);` with `BASE_D = {{NR_REG-1{1'b0}}, 1'b1}` (a 24-bit concatenation param) and `CPU_ID_LO = 6'h00` | Surelog v2.3 |
| YosysOldOpen | testflags | CMP_NOTEQUAL | the same constant (24 against 64) | the same line | Surelog v2.3 |
| sv-tests generated/scr1/scr1.sv | - | DIFFERENT (NOTEQUAL) | the same constant as Scr1SvTests (62 against 64) | `scr1_pipe_ialu.sv:68` | Surelog v2.3 |

Why Surelog v2.3: on the minimal cell `tools/probe/r11u804repro/cases/S/a01_bin32_30`
(`localparam P = 32'b1 << 30;`) Surelog v1.96 writes the elaborated constant
at vpiSize 64 (the release exporter is equal to it), Surelog v2.3 at 62. The
change is UHDM's `ExprEval::reduceExpr` `vpiLShiftOp` / `vpiArithLShiftOp`
arm (UHDM f5eed07, "size a folded left shift from its sized operand", in
UHDM #1252, pinned by Surelog fa19873209): when the reduced left operand is
a constant of vpiSize w0 with 0 < w0 < 64, value v0 >= 0 that fits w0 bits,
and the shift amount s satisfies 0 <= s < 64 - w0, the result constant is
sized w0 + s instead of 64
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:5004-5016).
slang v12.3 is not involved: the exporter's bytes for the cells are the
release binary's at this site.

The nearest law of the exporter is the size choice of the elaborated
untyped parameter fold in `ParamEmit.cpp` (the `typedParam || ... ? type
width : pkgElabSizeCast9 ? 32 : sizeCastVal ? cast width : 64` arm after
`tryFoldConst(..., paramCtx = true)`): its last arm, 64, is v1.96's shift
size and is where the new rule lands.

## The law

`§ lshiftSizedOperandWidth804`, switch `R11U804_LSHIFTWIDTH_OFF` (or
`R11U804_OFF`), src/ParamEmit.cpp at the elaborated parameter fold's size
arm. No state (it reads the scope's own `param_assign` vector).

An UNTYPED parameter (the arm that wrote 64) whose initializer is a left
shift (`<<` or `<<<`), outside a package listing, takes the size UHDM v2.3's
shift fold gives: w0 + s when the left operand's reduced size w0 is 1..63
and the shift s is 0 <= s < 64 - w0, else 64. w0 is:

- a sized literal: its width (an unsized literal: 64);
- a size cast: the cast width; a concatenation: its width;
- a nested left shift: its own fold by the same rule;
- an addition of two such operands: the larger size, when the sum fits it
  (an overflowing sum is not folded by UHDM #1272: 64);
- a parameter of the same scope: the vpiSize of the elaborated constant this
  listing already wrote for it (so `A = 3` reads 32, `A = 8'd3 << 4` reads
  12, `[5:0] A` reads 6); a negative value keeps 64. A parameter that is
  OVERRIDDEN (an instance actual, slang's `isOverridden()`, or a defparam)
  abstains: golden reduces it to the override's own constant, not to the
  copy its param_assign writes (`#(.A(5))` and `defparam u.A = 5`: 64,
  `#(.A(8'd5))`: 9, the default: 33). This clause came from the first gate
  (below).

Every other left operand form abstains (the base's 64).

No older law is overridden: v1.96 wrote 64 for every left shift fold, which
is the arm's own default; nothing of an older pass encoded the shift size.

## Grid (tests/probe/r11u804repro/cases/S, residues tools/probe/r11u804repro/cases/S)

Golden v2.3 elaborated size of P, base, patched; both modes (default and
`-elabuhdm` / `--elabuhdm`) read the same verdicts. Equal = uhdm-cmp equal
and STRICT_EQUAL.

| cell | P = | golden | base | patched |
|---|---|---|---|---|
| a01 | `32'b1 << 30` | 62 | 64 | EQUAL |
| a02 | `1 << 30` | 64 | EQUAL | EQUAL |
| a03 | `8'd3 << 4` | 12 | 64 | EQUAL |
| a05 | `32'b1 <<< 30` | 62 | 64 | EQUAL |
| a06 | `32'b1 >> 30` | 64 | EQUAL | EQUAL |
| a07 | `[31:0] P = 32'b1 << 30` | 32 | EQUAL | EQUAL |
| a08 | `int P = 32'b1 << 30` | 32 | EQUAL | EQUAL |
| a09 | `64'b1 << 30` | 64 | EQUAL | EQUAL |
| a10 | `32'b1 << (32/W - 2)` (the Scr1 shape) | 62 | 64 | EQUAL |
| a11 | `A << 4`, `[7:0] A = 8'd3` | 12 | 64 | EQUAL |
| a12 | `8'sd3 << 4` | 12 | 64 | EQUAL |
| a14 / a14w | `(8'd3 << 4) << 2` / `(8'd3 << 5) << 2` | 14 / 15 | 64 | EQUAL |
| a15 | `parameter P = 8'd3 << 4` | 12 | 64 | EQUAL |
| a19 | `(8'd3 << 4) + 1` | 64 | EQUAL | EQUAL |
| a21 | `1'b1 << 0` | 1 | 64 | EQUAL |
| a22 | `32'b1 << 31` | 63 | 64 | EQUAL |
| a23 (residue) | `32'b1 << 32` | 64 | 64, value 0 | unchanged |
| a25 | `assign o = 8'd3 << 4` | EQUAL | EQUAL | EQUAL |
| b01 | `(8'd1 + 8'd2) << 4` | 12 | 64 | EQUAL |
| b02 / b02w | `8'(3) << 4` / `16'(3) << 4` | 12 / 20 | 64 | EQUAL |
| b03 / b03w | `{4'd0, 4'd3} << 4` / `{8'd0, 4'd3} << 4` | 12 / 16 | 64 | EQUAL |
| b04 / b04w | `A << 4`, `A = 8'd3` / `A = 12'd3` | 12 / 16 | 64 | EQUAL |
| b05 | `A << 4`, `int A = 3` | 36 | 64 | EQUAL |
| b06 | `A << 4`, `A = {4'd0, 4'd3}` | 12 | 64 | EQUAL |
| b07 | `4'hF << 4` | 8 | 64 | EQUAL |
| b08 / b09 | `8'd3 << S` / `8'd3 << 4'd4` | 12 | 64 | EQUAL |
| b13 | `A << 4`, `A = 3` | 36 | 64 | EQUAL |
| b14 | `(8'd3 << 4)` | 12 | 64 | EQUAL |
| b15 / c13 | `A << 4`, `logic [5:0] A` / `[5:0] A = 3` | 10 | 64 | EQUAL |
| c01 / c02 | `(1 + 2) << 4` / `(A + 1) << 4`, int A | 64 | EQUAL | EQUAL |
| c03 / c07 / c08 | `$clog2(8) << 4` / `(8'd3 * 8'd2) << 4` / `(8'd6 >> 1) << 4` | 64 | EQUAL | EQUAL |
| c04 | `(8'd200 + 8'd56) << 4` | 64 | EQUAL | EQUAL |
| c12 / c12w | `A << 2`, `A = 8'd3 << 4` / `<< 5` | 12, 14 / 13, 15 | 64 | EQUAL |
| d01 | `1'b1 << 8` | 9 | 64 | EQUAL |
| d03 | `8'd3 << 4` in a module instantiated by a generate-for of 3 | 12 x3 | 64 | EQUAL |
| d05 | in an interface | 12 | 64 | EQUAL |
| d06 | a class localparam | EQUAL | EQUAL | EQUAL |
| e02 | a parameter port default, not overridden | 12 | 64 | EQUAL |
| p_mod / p_pkg | module / package listing | 12 / 32 | 64 / EQUAL | EQUAL |
| h00 | `B = A << 1`, `parameter A = 4` port, default kept | 33 | 64 | EQUAL |
| h03 | the same, `#(.A(5))` | 64 | EQUAL | EQUAL |

Coverage: of the 42 cells where golden v2.3 sizes a left shift fold w0 + s,
the law reproduces the size in 36 (35 equal cells and b11, whose value is
wrong for an older reason); the 6 it abstains on are below.

Residues (tools/probe/r11u804repro/cases/S; every one reads the same bytes on
base and patched except b11, which moves toward golden):

| cell | P = | first difference (golden / ours) | why |
|---|---|---|---|
| c05 | `(1 ? 8'd3 : 8'd1) << 4` | vpiSize 12 / 64 | abstention: ternary operand not modelled |
| c06 | `(~8'd3) << 4` | UINT:4032 size 12 / UINT:192 size 64 | abstention; the value is also wrong (slang's 8-bit value) |
| e03 | `pk::A << 4` | vpiSize 12 / 64 (and older differences of the package) | abstention: a parameter of another scope |
| f01 | `8'sh83 << 4` | UINT:2096 size 12 / UINT:48 size 64 | abstention; the value is also wrong |
| a26 | `m #(.P(8'd3 << 4))` | UINT:48 size 12 / INT:48 size -1 | an override actual is written at another site (older difference) |
| g01 | `A << 4`, `int A = -3` | UINT:18446744073709551568 / INT:-48 (size 64 both) | value encoding, older |
| b11 | `1'b1 << 62` | UINT:4611686018427387904 / 0; size now 63 both | value, older |
| a04, a23, b12 | shift past the operand width | 64-bit value / slang's truncated 0 | value, older (v1.96 the same) |
| a13 | `-8'sd3 << 4` | UINT / INT encoding | older |
| a17, d02 | in a generate-for / generate-if block | vpiSize 32 / 8 | older (v1.96 the same): the generate-scope parameter is not written at this site |
| a24 | `Q = pk::P` | the module's copy, older | older |
| d04 | in a function | older | older |
| e01 | default overridden by `8'd5` | vpiSize 8 / -1 | older |
| h01 | `B = A << 1`, `#(.A(8'd5))` | vpiSize 9 / 64 | abstention: an overridden parameter |
| h02 | `B = A << 1`, `defparam u.A = 5` | UINT:10 / UINT:8 (size 64 both) | value, older (the defparam's value) |

The "older" residues read not equal on the release (land799.bin against
Surelog v1.96) as well.

Objects: across all 65 cells in both modes, no patched database has an
object key (type, name, parent type) that neither golden nor the base has
(idlist23).

Switch: with `R11U804_LSHIFTWIDTH_OFF=1` the patched binary writes the base's
bytes on every cell.

## Rows

Prediction before the gate: conversions Scr1SvTests (default, testflags),
YosysOldOpen (default, testflags), sv-tests generated/scr1/scr1.sv; the 49
new probe cases; no regression (an equal row that held such a parameter
would have left equal with the pin move). OverriddenTableSelect and
FuncStructVal are not moved (their heads are an unfolded `+` and a package
name). Rows run by hand on the frozen binary before the gate: Scr1SvTests
and YosysOldOpen default mode read uhdm-cmp equal and STRICT_EQUAL (84406
and 31337 objects).

First gate (stages probe, surelog, uhdm2rtlil, svtests, on the binary
without the override clause): the five predicted conversions, probe
conversions r11u435repro GA/ga10, r11u487repro CT/ct09, v11u489repro VU/vu13,
v11u491repro VB/vb12 (an untyped `localparam B = A << 1` over a
non-overridden `parameter A`: golden 33), and two REGRESSIONS,
r11u487repro CT/ct10 and DD/dd18: the same shape with A overridden by
`#(.A(5))` (and a defparam), golden 64. That named the override clause
(h00 / h01 / h02 / h03). The second gate is on the binary with it.

No independent verifier has run yet (implementer's README).
