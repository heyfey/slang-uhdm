# Pass 879 (implementer): what golden folds to a constant in the elaborated view

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Base: the scratch commit 7fb6cf8c80 (the pushed head e57870ebb8 plus passes
875 and 871 as verified). Base binary: the slot's pristine build of exactly
that tree. Control: base874 (the sweep of the pushed head) until base871
exists.

## Step 0: the rows on the base binary (written before any edit)

All 41 Surelog-suite rows and the 5 uhdm2rtlil rows of the brief run through
`vg.sh --mode both --filter ...` on the base binary (every golden a `golden
cache hit`; Surelog ran on none of them; 75 runs, exit status 0 on every one:
no death). Verdict: CMP_NOTEQUAL on every row in the default mode; in the
testflags mode the 17 Verilator rows read NO_DATABASE in both tools
(`-noelab`), every other row CMP_NOTEQUAL with the same first difference and
the same key distance as in the default mode. go / oo = object keys only
golden has / only ours has (idlist23, kind, name, place, parent; default
mode). The first difference is uhdm-cmp's first pair (golden / ours).

| row | go / oo | first difference (golden / ours) |
|---|---|---|
| Unisim OSERDESE3 | 2 / 1 | 82:37 `localparam real SIM_VERSION_REG = SIM_VERSION` (real 2.0): constant UINT:2 64 with a ref_typespec / ref_obj |
| Unisim RIU_OR | 2 / 1 | 67:37 the same chain |
| Unisim ISERDESE3 | 41 / 1 | 86:37 the same chain; then pass 866's unknown-module stub |
| Unisim PLLE3_ADV, PLLE4_ADV | 26 / 15 | 126:40 (127:40) `localparam real CLKFBOUT_PHASE_REG = CLKFBOUT_PHASE` and 12 more real chains; then two real_typespec keys of `real a, b;` declarator lists |
| Unisim TX_BITSLICE_TRI | 63 / 2 | 84:38 `localparam [64:1] DELAY_TYPE_REG = DELAY_TYPE` (`"FIXED"`): STRING size 64 / 40; then the real chain 92:42, 94:37; then the stub |
| Unisim TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL | 115/2, 123/2, 169/3, 203/1 | 93:38, 106:38, 133:41, 152:42: the same ranged string reader (size 64 / the string's); then the real chains; then the stub |
| Unisim GTHE3_CHANNEL, GTYE3_CHANNEL | 1787/2, 1978/2 | 1009:40, 1145:40 `localparam [64:1] RXPMACLK_SEL_REG = RXPMACLK_SEL`: the same; then real chains; then the stub |
| Icarus pr810 | 3 / 18 | 12:32 `parameter taaa_d1 = (A > B) ? A : B` over real parameters: constant / operation (3 param_assigns) |
| Verilator t_func_real_param | 1 / 3 | 15:25 `localparam R_PARAM = get_real_one(1'b0)` (a real function): constant / func_call |
| u: yosys_issues/issue_50 | 45 / 91 | 467:32 a constant / an operation; 105:35 `n == 1 ? 1 : log2(n)` (a user function in an arm): constant / operation |
| Unisim URAM288, URAM288_BASE | 74/5, 50/5 | 2027:40 (821:40) `localparam [W-1:0] D_UNDEF = {W{1'bx}}`: constant / operation; then range constants |
| Unisim RAMB18E2, RAMB36E2 | 5 / 33 | 2534:21 `assign m = {D_WIDTH{1'b1}} >> (a - b)`: an unlocated constant / operation |
| Verilator t_clk_concat3 | 6 / 7 | 42:17 the index of `i_clks[-12]`: constant / operation `-12` |
| Verilator t_func_return | 7 / 11 | 7:16 `typedef logic [7-1:0] t`: the range bound constant / operation |
| Verilator t_tri_pull01 | 11 / 51 | 30:40 `.oe(cyc[1:0]==2'b00)`: constant / operation (`cyc` a variable with an initializer) |
| Verilator t_tri_unconn | 12 / 22 | 30:37 `.expval(~cyc[0])`: constant / operation (the same) |
| Verilator t_select_lhs_oob | 7 / 1 | 11:17 `integer cyc=0`'s constant read in a continuous assignment / ref_obj `cyc` 53:21 |
| Verilator t_param_bit_sel | 4 / 2 | 18:18 `parameter a = 1'b0` read as `a[0]` in a continuous assignment: the constant / bit_select |
| Verilator t_math_real | 2 / 5 | 24:31 `.cyc5(cyc[4:0])`: constant / part_select |
| Zachjs gen_struct | 9 / 17 | 21:28 a genvar read in a generate block: constant / ref_obj `i` |
| Yosys, YosysTestSuite sat/sizebits | 13 / 15 | 16:28: constant / operation |
| YosysTests issue_00940/TopEntity | 782 / 784 | 6631:21: an unlocated constant / operation |
| Verilator t_array_packed_sysfunct | 9 / 45 | 101:21 `$bits(array_bg[2])`: constant / sys_func_call |
| Zachjs packed_array_shadow .sv, .v | 12 / 24 | 63:59 `$bits(...)` of a select: constant / sys_func_call |
| Verilator t_math_signed3 | 32 / 22 | 28 `wire [3:0] w = $signed(2'b11)`: an unlocated constant / sys_func_call |
| Icarus function6 | 5 / 2 | 17 `wire w = f_0(1'b0)`: an unlocated constant / func_call |
| Verilator t_func_numones | 16 / 0 | 21:22 a constant / func_call 14:20 `assign w4 = NUMONES_8(r32[7:0])` |
| u: port_default_pattern_unpacked_array | 4 / 20 | 14:30 a port default pattern: constant / operation |
| u: slang_issues/issue_2029 | 1 / 6 | 10:26 a continuous assignment's conditional: constant / operation |
| K Verilator t_altera_lpm | 29 / 12 | 111:10 `reg [`SZ*8 : 1]`: operation / constant |
| K Verilator t_array_interface | 2 / 4 | 40:24 `ifs[return_3()]`: func_call / constant |
| K Verilator t_bitsel_struct2 | 22 / 18 | 24:15 `$bits(e_t)`: sys_func_call / constant |
| K Verilator t_math_pow4 | 12 / 2 | 56:25 `localparam [7:0] v0 = +8'sd1 ** -8'sd2`: operation / constant |
| K Verilator t_math_shift | 5 / 2 | 22:30 `localparam [4:0] P = 1'b1 << ~73'b0`: operation / constant |
| K Verilator t_struct_pat_width | 10 / 2 | 19:13 `twentyone % 8 + 1` in a pattern: operation / constant |
| K u: param_genscope_localparam_elem_override | 816 / 94 | 45:13: operation / constant |
| K u: unit_typedef_bits_port_width | 31 / 6 | 9:38 `$bits(...)`: sys_func_call / constant |

Which tool moved them: none of the rows is in
`results/moved_by_slang-v12.3-surelog-v2.3.txt`; they came into the
baseline as not equal with the gate-coverage commit (and the X rows with the
slang options commit). The rules below are measured on Surelog v2.3 goldens.

### The regrouping, by mechanism

The site of every mechanism and who writes ours today:

| # | mechanism | site | rows | nearest | after it |
|---|---|---|---|---|---|
| M1 | an elaborated param_assign whose right side is a bare read of a REAL-valued parameter: golden the instance Value's constant (whole: UINT/INT at the reader's Bits; a fraction: REAL:%f 64), a ref_typespec to the reader's typespec; ours a ref_obj (emitParameters' generic emit: § elabRealExprParamValue584 folds a real unary/binary operation only, § elabWholeRealParamInt582 a literal) | elaborated param_assign | OSERDESE3, RIU_OR, ISERDESE3, PLLE3_ADV, PLLE4_ADV, TX_BITSLICE_TRI, TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL, GTHE3_CHANNEL, GTYE3_CHANNEL (12) | OSERDESE3, RIU_OR (2/1) | ISERDESE3 and the BITSLICE/GT rows: pass 866's stub (pass 878); PLLE: `real a, b;` typespecs |
| M2 | an elaborated param_assign whose right side is a bare read of a parameter, the reader RANGED: golden adjustSize at the reader's range width; ours the source's size when the reader's own width is 64 (the substitution form of pass 9: `rc9->VpiSize() == 64` reads the reader's 64 as "untyped") | elaborated param_assign | the 7 BITSLICE/GT rows (their first difference) | TX_BITSLICE_TRI | M1, then the stub |
| M3 | a real-valued CONDITIONAL at an elaborated param_assign | elaborated param_assign | pr810 | pr810 (3/18) | none seen |
| M4 | a user function call at an elaborated param_assign (whole right side or an arm) | elaborated param_assign | t_func_real_param, issue_50 | t_func_real_param (1/3) | issue_50: CA folds at 467 |
| M5 | a replication with x digits at an elaborated param_assign | elaborated param_assign | URAM288, URAM288_BASE | | range bounds |
| M6 | a continuous assignment's right side reduced whole (operation, conditional, system call, user call) | cont_assign right side | RAMB18E2, RAMB36E2, issue_2029, t_math_signed3, function6, t_func_numones | issue_2029 (1/6) | |
| M7 | a read of a VARIABLE with an initializer (`integer cyc = 0`) or of a parameter select at a port actual or a CA right side: golden the initializer's constant | port high conn, CA right side | t_tri_pull01, t_tri_unconn, t_select_lhs_oob, t_param_bit_sel, t_math_real | t_select_lhs_oob (7/1) | |
| M8 | a range bound or select index that is an operation of literals (`7-1`, `-12`) | typedef range, select index | t_func_return, t_clk_concat3, sizebits x2 | | |
| M9 | `$bits` of a select inside a system task argument | sys call argument | t_array_packed_sysfunct, packed_array_shadow x2 | | |
| M10 | a genvar read in a generate block's typespec/pattern | gen scope | gen_struct | | |
| M11 | a port default pattern | port default | port_default_pattern_unpacked_array | | |
| K | the other direction (golden keeps): a range bound with a macro product, a call index, `$bits` of a type, `**` of signed literals, a shift by a wide `~`, `%` in a pattern, a gen-scope localparam element override, `$bits` at a port width | each its own site | the 8 K rows | | |

### Who decides the fold today (the base)

| site | expression | function of the base that writes ours |
|---|---|---|
| elaborated param_assign | literal (integral) | emitParameters, tryFoldConst (ExprEmit.cpp) |
| elaborated param_assign | real literal, whole | § elabWholeRealParamInt582 |
| elaborated param_assign | real unary / binary operation | § elabRealExprParamValue584 (realReducible584, surelogArm584) |
| elaborated param_assign | bare read of an integral / string parameter | the substitution form of pass 9 (`r9psc`) with § untypedRefTakesSourceSize871 |
| elaborated param_assign | bare read of a REAL parameter | nobody: the generic emit writes the ref_obj (M1) |
| elaborated param_assign | real conditional, user call | nobody: the generic emit writes the operation / func_call (M3, M4) |
| range bound reading a parameter | bare name | § boundReadsParamConst863: queued, drained design-final (drainBoundReadsParamConst863, run from drainPaNameCopySrc38) |
| variable initializer reading a real parameter | bare name of a literal-set parameter | § realParamVarInitConst875 (ModuleEmit.cpp), drained by drainRealVarInit875 |
| CA right side, port actual, select index | operation, call, variable read | ExprEmit's operand emit; no fold (M6 to M10) |

What this pass merges, and what it does not: the readers of "the constant
of parameter P" ask ONE predicate for a real chain, realChainSrc879: the
param_assign (§ realChainReadConst879) and the variable initializer of
§ realParamVarInitConst875 (ModuleEmit.cpp), which follows the chain to the
literal-set source and then copies the chain's now-constant param_assign
through its own drain. The real operation arm is ONE function,
surelogArm584, asked now by the param_assign (584) and by the continuous
assignment's reduced right side (§ realCaArm879, through surelogArm879).
The three drains are NOT merged into one queue. Measured: a first build
put the untyped reader of an unsized source into 863's queue
(boundParamReads863); its drain copies value, decompile, type and size
without asking whether the target was resized since, and it overwrote the
constant a continuous assignment shares and resized (tests/probe/
r11u487repro BR/br12, v11u487repro VB/vb14: EQUAL on the base, CMP_FAIL on
that build). 863's bounds and 875's variables have no such sharer; giving
their queue the guard would change what their drains write. So the two
size-only settlements of this pass (§ readerAdjustSize879's unsized
source, § rangedStrLitElabWidth879) share one queue of their own,
settledSize879 (LawState.h), which writes a size only where the constant
still has the size it had when queued, drained in drainPaNameCopySrc38
just before drainBoundReadsParamConst863 and drainRealVarInit875. Dead
text: none removed (each base arm still has cells it alone answers).

Order by rows the mechanism converts: M1 (12 rows reach it, 2 convert with it
alone: OSERDESE3, RIU_OR; the PLLE rows need their declarator-list typespec),
M2 (7 rows have it first, none converts alone: M1 and the stub follow), then
M3/M4 (one row each), then the operand sites M6/M7. M1 and M2 are the SAME
site and the same golden statement (871v: "the reader takes the source's
Value constant, then adjustSize at the reader's typespec"): taken first.

## The grids (cases/X, cases/M; both views; prun.sh, PJOBS=2; Surelog v2.3)

Each cell is read per param_assign (golden / base / patched). What golden
writes (elaborated instance; the definition listing keeps the reference):

- X (a bare read of a REAL parameter, M1): `localparam real Q = P` is the
  source's settled constant, resized at the reader's typespec (Surelog's
  instance Value round trip, NetlistElaboration.cpp:521-629, LValue::set
  of a double, then CompileHelper adjustSize). A whole value is UINT
  (INT when negative) at the reader's bits (real 64, untyped 64, integer
  32: x01, x05, a05, a12); a fraction is REAL:%f at 64 for every reader
  (x01 `integer I1 = P5` REAL:2.500000 64); a typed reader carries a
  ref_typespec to its own typespec, an untyped one none (a01 / a03); the
  span is the written initializer, parentheses included (x04 `(P)`). An
  overridden source gives each instance its own value (x06, a14), a
  defparam'd one its value (x08 sub), two hops and a generate block alike
  (x04 F7 = Q, x07). Boundaries: a package source (a02, x08 K: golden's
  typespec is the package's, and the definition view REAL `2.0`), a ranged
  untyped reader (a04, x05 B1: golden's bare setRange logic_typespec), a
  shortreal / realtime reader (a06, x05 T1: short_real_typespec /
  time_typespec where ours is a real_typespec), a whole value beyond 64
  bits (a13: golden UINT:0, recorded as not copied), an interface's reader
  (x08 ifc: golden shares the constant with the reading continuous
  assignment), a generate block's own parameter (x07: ours has no
  elaborated param_assign there), `real'(P)` (x04: golden keeps the cast
  over UINT:2, pass 805's area).
- M (a bare read at a RANGED or TYPED integral reader, M2): adjustSize at
  the reader's width: `[63:0] R = PB` (8 bits) 64, `[63:0] R = PN` (32)
  64, HEX re-rendered `64'hA5` / `32'hA5` (b01, b05, m01, m07 R1 R7 R10),
  a narrower BIN source keeps its width (b04 `[7:0] = 4'b1010` 4, m07 R8),
  a string source the reader's width (m06 `[64:1] T = S` 64, also when
  T is read only in `$display`). An untyped reader of an UNSIZED based
  source settles at -1 (m09 RD, u01 to u04; the lead of the master's
  landing check of pass 871, z02), unless a continuous assignment shares
  and resizes it (u05, br12: golden the LHS width). Boundaries: a reader
  NARROWER than a HEX / BIN source (b03, m07 R2 R4: golden `4'hA5` at 4
  over HEX:A5, a value IEEE 1800-2017 11.8.3 truncates: not copied), a
  signed sized source (m07 R9, PS itself: pass 871's residue).
- M s (a ranged untyped STRING literal parameter): golden's elaborated
  constant is sized at the range (s02: `[40:1] "TRUE"` 40, `[64:1] "T"`
  64, `[8:1] "AB"` 8; s01 `[152:1]` 152, `[39:0]` 40), while a reader
  copies the literal's own width (s04: the port actual of `.T(TBYTE_CTL_REG)`
  STRING:T 8, the Unisim OSERDESE3 242:17 form; x03 T4 `localparam T4 = S2`
  32). The same adjustSize as § elabStrLitParamDeclWidth (typed
  parameters), on the implicitly typed ranged form. Boundary: an
  overridden ranged string parameter (s03: the override road, golden at
  the range, ours the actual's width).
- X c (a continuous assignment of a real-parameter operation, the next
  difference of RIU_OR, `assign SIM_VERSION_BIN = SIM_VERSION_REG * 1000`):
  golden's reduced right side takes the arm of § elabRealExprParamValue584:
  a whole real parameter reads as its integer Value, so `Q * 1000` is
  INT:2000, `P - 5` INT:-3, `-P` INT:-2, `Q + 1` UINT:3, `P * 3` INT:12
  (c01, c02); a fraction or a real literal keeps REAL (c03 `P5 * 2`
  REAL:5.000000, `P * 1.5` REAL:3.000000). Boundary: `P / 2` (c02:
  golden INT:2, 584's integer division abstention).

## Laws

| law | switch | site | rule |
|---|---|---|---|
| § realChainReadConst879 | R11U879_REALCHAIN_OFF | emitParameters after § elabRealExprParamValue584 (src/ParamEmit.cpp; predicate realChainSrc879, also asked by § realParamVarInitConst875 in src/ModuleEmit.cpp) | the elaborated param_assign of a bare read of a real-valued module / generate parameter is the source's settled constant, adjustSize'd at the reader |
| § readerAdjustSize879 | R11U879_READERSIZE_OFF | the substitution arm of pass 9 with § untypedRefTakesSourceSize871 (src/ParamEmit.cpp); settledSize879 in LawState.h | a ranged or typed integral reader of a bare parameter read takes its own width (HEX re-rendered, a narrower BIN source kept); an untyped reader of an unsized based source settles at the source's -1 |
| § rangedStrLitElabWidth879 | R11U879_RANGEDSTR_OFF | after § elabStrLitParamDeclWidth (src/ParamEmit.cpp); settledSize879 | a ranged untyped string-literal parameter's elaborated constant is sized at the range, design-final |
| § realCaArm879 | R11U879_CAARM_OFF | the real-RHS continuous assignment fold (src/ModuleEmit.cpp), surelogArm879 (src/ParamEmit.cpp) | the reduced right side takes 584's arm: integer arithmetic over whole real parameters |

Every switch set: the output of every cell of this pass is the base's,
byte for byte (final binary, 104 runs: every cell of this pass and br12,
both views).

Case counts: 35 equal cases under tests/probe/r11u879repro (X 13, M 22;
each STRICT_EQUAL in both views on the final binary; 22 of them move from
the base, 13 are boundary partners the base already wrote), 16 residue
cells under cases/ here. Object keys (lcobjects.sh, idlist23) on every cell
of the grids, both views: no cell holds a key the base and golden both
lack, except X/a09_var_init_chain, whose one key is the variable
initializer's constant under its real_var where golden's is under the
continuous assignment that reads the variable (golden shares it): a
parent-only difference, the shape the base writes for the direct form
(X/a10, § realParamVarInitConst875's residue).

## Measured on the rows (vg.sh, both modes, final binary; every golden a cache hit)

| row | after | next difference |
|---|---|---|
| Unisim OSERDESE3, RIU_OR, PLLE3_ADV, PLLE4_ADV | EQUAL (strict), both modes | - |
| Unisim ISERDESE3, TX_BITSLICE_TRI, TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL | open (go 39 to 201, oo 0) | the generate block holding the SIP_* unknown-module instance (pass 866's stub, pass 878) |
| Unisim GTHE3_CHANNEL, GTYE3_CHANNEL | open (go 1783, 1974, oo 0) | the SIP_* unknown-module instance (pass 878) |
| Icarus pr810 | open (3 / 18) | M3: a real conditional at the param_assign (golden REAL:%f 64 over `(A > B) ? A : B`), not taken (four laws) |
| Verilator t_func_real_param, u: issue_50 | open | M4: a user call at the param_assign |
| the M5 to M11 rows and the K rows | open, unchanged | as step 0 |

4 rows x 2 modes convert. The uhdm2rtlil rows: unchanged (5 / 5
CMP_NOTEQUAL, same first difference).

### The open rows, by cause (minimal sources)

| cause | rows | minimal source |
|---|---|---|
| SIP_* unknown-module instance (pass 878) | ISERDESE3, the 5 BITSLICE rows, GTHE3/GTYE3_CHANNEL | `module top; SIP_X u(.a(1'b0)); endmodule` (no file declares SIP_X) |
| real conditional at a param_assign (M3) | pr810 | `parameter A = 1.167, B = 1.176; parameter T = (A > B) ? A : B;` golden REAL:1.176000 64, ours the operation |
| user call at a param_assign (M4) | t_func_real_param, issue_50 | `function real f(input x); return 1.1; endfunction localparam R = f(1'b0);` golden a constant, ours the func_call |
| replication with x digits (M5) | URAM288, URAM288_BASE | `localparam [W-1:0] U = {W{1'bx}};` |
| continuous assignment right side (M6) | RAMB18E2, RAMB36E2, issue_2029, t_math_signed3, function6, t_func_numones | `assign m = {8{1'b1}} >> (A - B);` |
| variable initializer read at a port or CA (M7) | t_tri_pull01, t_tri_unconn, t_select_lhs_oob, t_param_bit_sel, t_math_real | `integer cyc = 0; assign w = cyc;` |
| operation of literals in a bound / index (M8) | t_func_return, t_clk_concat3, sizebits x2 | `typedef logic [7-1:0] t;` |
| `$bits` of a select in a task argument (M9), genvar (M10), port default (M11) | t_array_packed_sysfunct, packed_array_shadow x2, gen_struct, port_default_pattern_unpacked_array | as step 0 |
| K (golden keeps an operation) | the 8 K rows | as step 0: unchanged, no law of this pass reaches them |

## Neighbours (base vs final binary, byte for byte, both views)

The probe cases of passes 10, 27, 33, 38, 49, 52, 79, 252, 264, 276, 294,
401, 427, 487, 511, 520, 578, 582, 584, 592, 649, 755, 779, 837, 859, 863,
865, 867, 871, 875 (implementer and verifier directories, tests/probe and
tools/probe: 4750 cases; the functions this pass touches: emitParameters,
drainPaNameCopySrc38, the elaborated continuous assignment writer and the
875 variable initializer): every tests/probe case is byte for byte the
base's. 16 tools/probe residue cells move, each toward golden (fewer dump
lines against golden, no key the base and golden both lack), 9 of them to
STRICT_EQUAL: r11u582repro WR w11_real_ref_whole, w32_real_ref_frac; r11u592repro
PV p44_param_from_param; r11u867repro S s13_rng_str_empty; r11u871repro K
x04_cmp, x10_cat; r11u875repro E e18_real_par_chain; v11u582repro RS
b22_param_from_param; v11u875repro E i_chain; (and 871 K x09_ubin, A a03,
a05, 863 E e16, H h18, 582 WR w21, v582 RS r04w closer, still open). The
same seven cells die in the base and in the final binary with the same
status (exit 3 / 4 / 5: slang rejects, unsupported constructs, and
v11u511repro slfail CQ cq04_param, results/known_deaths.txt).

## Prediction of the gate's movers (written before the gate)

- probe: regressions=0; conversions: the 35 cases of this pass
  (only-fresh); no other probe case moves (every tests/probe case of the
  neighbouring passes is byte for byte the base's).
- surelog: regressions=0; conversions: OSERDESE3, RIU_OR, PLLE3_ADV,
  PLLE4_ADV in both modes (8), and possibly other Unisim rows whose only
  differences were a ranged string-literal `_REG` parameter, a real `_REG`
  chain or a `X_BIN = X_REG * 1000` assignment (those three forms are in
  most Unisim sources; rows whose first difference is pass 866's stub or
  another cause stay open with moved content).
- uhdm2rtlil: regressions=0 conversions=0 (no row has these forms first).
- svtests: regressions=0 conversions=0.

## The first gate (failed) and what changed

The first gate on the binary without the read guard below exited 1:
probe regressions=2, `r11u423repro UD/ud10` (`localparam T = 'd12;
localparam U = T; assign y = U;`) and `v11u475repro VH/vh03` (`parameter
HC = 'hab; parameter HD = HC; assign z = HD;`), EQUAL -> NOT_EQUAL:
§ readerAdjustSize879's settled -1 was written to a reader that a
continuous assignment reads; golden shares the reader's constant with that
assignment, which sizes it (32 there, 8 in br12). The guard "not resized
since it was queued" caught br12 (8) but not these (the copy was already 32).
Neither pass was in the neighbour list above (a slip: the list was the
brief's plus the passes of the functions touched, not every pass whose
cases hold an untyped reader of an unsized source). Fix: the clause
abstains for a reader the body reads (paramNameIsRead / paramCaFoldRead,
the base's read predicates); the unread readers (m09, u01 to u04) keep
settling at -1. ud10, vh03, br12 and the 35 cases of this pass: STRICT_EQUAL
in both views on the new binary. Its other stages were clean: surelog
regressions=0 conversions=35, uhdm2rtlil 0 / 0, svtests 0 / 0 (the
baselines of this tree are the pushed head's before passes 875 and 871
landed: their rows are among the 35, see the gate below).

## The gate

On the binary with the read guard (stages probe, surelog, uhdm2rtlil,
svtests; exit 0): probe regressions=0 conversions=1 (v11u276repro
VR/vr22_xor_index, also in the control: a pass that landed before) and
only-fresh=170, the 35 cases of this pass among them, every one EQUAL;
surelog regressions=0 conversions=35; uhdm2rtlil 0 / 0; svtests 0 / 0.
Against the control sweep of the head with passes 875 and 871
(control/base871) the surelog status moves of this pass are 6 tests, 12
rows: IDELAYE3, ODELAYE3, OSERDESE3, PLLE3_ADV, PLLE4_ADV, RIU_OR, both
modes, CMP_NOTEQUAL -> CMP_EQUAL (the other 23 conversions are the rows of
875 and 871, whose promotion this tree's baselines do not hold). The
prediction named 4 of the 6; IDELAYE3 and ODELAYE3 differed only in the
forms of the laws. Evidence census: 4 deaths, all KNOWN (slang v12.3).

## Content scan

Against control/base871, 2 jobs: 76 databases moved, 35 of them the
cases of this pass (only in this sweep). The 41 others are suite rows: the
12 conversions above, 28 Unisim rows that stay CMP_NOTEQUAL (BITSLICE_CONTROL,
FIFO18E2, FIFO36E2, GTHE3_CHANNEL, GTYE3_CHANNEL, ISERDESE3, MMCME2/3/4_ADV,
PLLE2_ADV, RX_BITSLICE, RXTX_BITSLICE, TX_BITSLICE, TX_BITSLICE_TRI, both
modes) and Verilator/t_param_value.v (default; `REAL` read by a real
parameter is now golden's REAL constant, the row's other differences stay).
At every moved site read by hand (GTYE3_CHANNEL's sizes and its
`*_PROGDIV_CFG_REG` constants, t_param_value's REAL) the new value is
golden's. No row in 41 holds an object key neither golden nor the base
holds (idlist23), and none lost a golden object the base had.

No independent verifier has run on this pass yet (the master assigns one).
