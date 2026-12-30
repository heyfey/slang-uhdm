# Pass 863 (implementer): the constant an elaboration reduces

Base: the pushed head 830417dbdc plus pass 859 as its implementer delivered it
(scratch commit fb0dbcf374). Direction everywhere: LHS, `-`, golden = Surelog
v2.3; RHS, `+` = ours. The base's binary is the build of exactly the base's
sources.

## Step 0: the rows on the base, both modes (written before any edit)

Every row of the brief (35 batch rows of the Surelog suite, the nested test
`sv_elab_issues/issue_38_issue_with_memory_inference_on_variables` of
uhdm2rtlil) run on the base binary through `scripts/verify_golden.py
--filter`, modes default and testflags. Exit status of our binary 0 on every
row (no death). The first difference is uhdm-cmp's first pair; the key
distance is the object-key listing (`idlist23`: kind, name, parent kind and
name; keys only golden has / keys only ours has / golden's objects).

testflags: the 13 Verilator rows read NO_DATABASE in both tools (`-noelab`);
every other row reads CMP_NOTEQUAL with the same first difference as in the
default mode and the same key distance (the counts are lower by the
elaborated tree). So pass 859's step 0 is reproduced on this base, row for
row.

| row | default / testflags | first difference (golden / ours) | keys G / O of N (default) |
|---|---|---|---|
| Icarus/contrib/fifo.v | CMP_NOTEQUAL both | elaborated array_net range 58:19, bound `MAX_COUNT` (`= 3'b111`): BIN:111 size 3 `3'b111` / INT:7 size 64 | 0 / 0 of 717 |
| Icarus/ivltests/constadd.v | CMP_NOTEQUAL both | net typespec range 25:5 `['d4 + 'b110 : 0]`: INT:10 size -1 / UINT:10 size 64 | 0 / 0 of 139 |
| Icarus/ivltests/param_tern.v | CMP_NOTEQUAL both | net typespec range 32:9 `[PARM16 : 0]` (`= PARM08 << 1`): size 33 / 64 | 0 / 0 of 248 |
| Verilator/t_param_func.v | CMP_NOTEQUAL / NO_DATABASE | port range 17:11 `[p:0]` (`p = sum(...)`): size 32 / 64 | 4 / 0 of 240 |
| Verilator/t_param_package.v | CMP_NOTEQUAL / NO_DATABASE | port range 22:16 `[params::P : 0]`: size 32 + ref_typespec to the package's int_typespec, span 22:17-22:25 / size 64, none, 22:17-22:23 | 4 / 0 of 176 |
| Verilator/t_param_wide_io.v | CMP_NOTEQUAL / NO_DATABASE | port range 13:8 `[P&7 - 1:0]` (P 97-bit): BIN, 97 bits / UINT:6 size 64 | 0 / 0 of 158 |
| YosysTests/regression/issue_00867/top.v | CMP_NOTEQUAL both | array_net range 25:32 `[0:MEM_SIZE]` (`= 1 << MEM_SIZE_BITS`): UINT:1024 / INT:1024 | 0 / 0 of 3348 |
| YosysTests/simple/hierarchy/top.v | CMP_NOTEQUAL both | port range 81:11 `[s-1:l]`, `l` set by `defparam u_ndffnsnr.l = 0`: size 64 / 32 | 0 / 0 of 778 |
| YosysTests/simple/hierarchy_error/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 |
| YosysTests/simple/hierarchy_huge/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 |
| u: sv_elab_issues/issue_38 | CMP_NOTEQUAL both | port range 12:17 `[NUM_COUNTERS_BITS:0]` (`localparam integer ... = c ? 0 : $clog2(..)-1`): INT:0 / UINT:0 | 0 / 0 of 279 |
| Icarus/ivltests/defparam3.5.v | CMP_NOTEQUAL both | param_assign 27:17 (`defparam NameB.testmodB.ident1 = 5'h6`): ct 9 (UINT) / ct 5 with the value UINT:6 | 0 / 0 of 425 |
| Icarus/ivltests/escape1.v | CMP_NOTEQUAL both | param_assign 23:11 (`defparam \$I178 .a.init = 16'h0040`): ct 9 / 5 | 0 / 0 of 220 |
| Icarus/ivltests/select3.v | CMP_NOTEQUAL both | param_assign 43:15 (`defparam test.dut.INIT = 16'h55aa`): ct 9 / 5 | 0 / 0 of 246 |
| YosysTests/.../Master_AXI_Read_Sequencer.v | CMP_NOTEQUAL both | param_assign 30:33 `localparam [STATE_BITS-1:0] DO_ADDR = 'd0`: INT:0 `0` / DEC:0 `'d0` | 12 / 0 of 344 |
| YosysTests/.../Master_AXI_Write_Sequencer.v | CMP_NOTEQUAL both | the same (35:33) | 12 / 0 of 423 |
| YosysTests/.../skid_buffer_fsm.v | CMP_NOTEQUAL both | the same (64:33) | 12 / 0 of 590 |
| Verilator/t_const_overflow_bad.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 8:22 `[200:0] = 94'd123456789012345678901234567890`: INT:0 `0` / DEC with the source text | 0 / 0 of 195 |
| Verilator/t_static_elab.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 34:28 `localparam five_style_t THE_HIGH_FIVE = gimme_high_five()`: INT:-559038736 / UINT:0 with the decompile -559038736 | 0 / 0 of 177 |
| Verilator/t_math_width.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 12:20 `parameter [3:0] A_W4 = A_ONE` (`A_ONE = '1`): UINT:15 / BIN:1 `'b1` | 0 / 0 of 285 |
| Verilator/t_param_long.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 104:22: HEX 256-bit / UINT:0 with a decimal decompile | 0 / 0 of 1365 |
| Verilator/t_trace_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 18:15 `MY_PARAM2 = simple_func(12)` (package): UINT:12 at 18:60 / INT:12 at 18:48 | 3 / 5 of 269 |
| Icarus/ivltests/param_vec2.v | CMP_NOTEQUAL both | param_assign 27:9 `parameter [s_ack-1:0] Ack_Wait = 2'b 00`: `2'b00` size 2 / `3'b00` size 3 | 0 / 0 of 180 |
| Icarus/ivltests/pr860.v | CMP_NOTEQUAL both | param_assign 10:14 `AFTER_DC_WIDTH = M` (`M = (!ABS) ? 7 : WIDTH_IN`): size 64 / 32 | 0 / 0 of 143 |
| Verilator/t_inst_dff.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 116:14 `RESET = {WIDTH{1'b0}}`: size -1, no typespec / size 32 with a ref_typespec | 3 / 5 of 675 |
| Verilator/t_gen_defparam.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 41:14 (`defparam m2.PAR2 = 8` inside a generate-if): UINT:10 / UINT:8 | 0 / 0 of 300 |
| Verilator/t_gen_cond_const.v | CMP_NOTEQUAL / NO_DATABASE | DEFINITION view param_assign 50:6 `MASK = \`MAX_SIZE'b0` (overridden at the instance by `4'b1111`): golden the default `4'b0` / ours the override's `4'b1111` | 0 / 0 of 199 |
| Unisim .../DIFFINBUF.v | CMP_NOTEQUAL both | elaborated cont_assign whose Rhs `c ? IBUF_LOW_PWR_TRUE : ...` folds to the localparam's value: golden a copy of the param's constant (61:32, UINT, ref_typespec to the localparam's int_typespec), ours a span-less INT:0 without typespec | 6 / 0 of 1328 |
| Unisim .../DPHY_DIFFINBUF.v | CMP_NOTEQUAL both | the same (58:31) | 4 / 0 of 1114 |
| Unisim .../HARD_SYNC.v | CMP_NOTEQUAL both | the same (58:26) | 2 / 0 of 848 |
| Unisim .../IBUFDS_DPHY.v | CMP_NOTEQUAL both | the same (59:31) | 4 / 0 of 1220 |
| Unisim .../IDDRE1.v | CMP_NOTEQUAL both | the same (58:43) | 2 / 0 of 1112 |
| Unisim .../INBUF.v | CMP_NOTEQUAL both | the same (58:34) | 2 / 0 of 915 |
| Unisim .../OBUFDS_DPHY.v | CMP_NOTEQUAL both | the same (56:35) | 2 / 0 of 842 |
| Verilator/t_package_dimport.v | CMP_NOTEQUAL / NO_DATABASE | constant 32:38 of `parameter RAND_NUM_MAX = ""` (overridden): golden STRING `""` / ours UINT:10 at the param_assign | 2 / 7 of 388 |
| Verilator/t_param_ceil.v | CMP_NOTEQUAL / NO_DATABASE | `assign O_out = pBAZ`: golden the param's constant (43:22) parented at the cont_assign, INT:4 / ours parented at the param_assign, UINT:4 | 0 / 2 of 238 |

Pass 859's reading of the Unisim rows ("the constant of `localparam X = 0`
has a ref_typespec") names the object; the object is not the param_assign's
constant (that one is equal) but its COPY at the cont_assign that reads the
parameter through a folded condition (INBUF.v:96-99).

### The regrouping, by mechanism

The whole dump of every row (both tools, id-free, `vpiDefFile` paths left
out) read against golden, so the table also says what stands after the first
difference.

| mechanism (Surelog step, a lead; the exporter's function) | rows | nearest | after it |
|---|---|---|---|
| R1 the elaborated RANGE BOUND that is a bare read of a module parameter not overridden: golden's bound is the parameter's stored `Value` (`CompileHelper::getValue`'s instance arm, CompileExpression.cpp: `c->VpiValue(sval->uhdmValue())`, `VpiSize(sval->getSize())`, `VpiConstType(sval->vpiValType())`), which is what golden's param_assign constant carries. Ours: the packed-range `emitBound` of `makeTypespec` and the unpacked arm of `buildUnpackedRanges` (src/TypeEmit.cpp) encode the slang value on their own (UINT at the bound's model width; INT:64 at an unpacked dim) | fifo, param_tern, issue_00867, nested issue_38, t_param_func | fifo, param_tern, 00867, issue_38 (0/0) | nothing in fifo / param_tern / 00867 / issue_38; t_param_func: the param_assign constant's ref_typespec (golden the function's return logic_typespec, ours the `integer` typespec: mechanism T) |
| R2 the same bound of an OVERRIDDEN parameter (defparam, instance override): golden's bound is the actual's own constant, not the param_assign's (which golden resizes to the formal) | hierarchy, hierarchy_error, hierarchy_huge | 0/0 | the shared port-net logic_typespec's parent (`input clk, pre, clr`: golden parents it at the LAST net, ours at the first) |
| R3 a bound that is an OPERATION: reduceExpr's table (`'d4 + 'b110`: INT size -1; `P&7 - 1` over a 97-bit P: BIN 97 bits) | constadd, t_param_wide_io | constadd | constadd: nothing else |
| R4 a bound that reads a PACKAGE parameter (`params::P`): golden the package param_assign's constant, size 32 with its ref_typespec, spanning the whole scoped name | t_param_package | 4/0 | not read |
| P1 a DEFPARAM's value at the param_assign: golden UINT ct 9 whatever the literal's base; ours keeps the literal's ct (HEX) with a UINT value. ParamEmit.cpp, the override arm of `emitParameters` | defparam3.5, escape1, select3 | 0/0 | escape1: further constants (54 dump lines) |
| P2 a folded CONT_ASSIGN Rhs that reduces to a parameter: golden a copy of the parameter's constant (its span, UINT, its ref_typespec), sized at the target; ours a fresh span-less INT (ModuleEmit.cpp, the elaborated cont_assign fold) | 7 Unisim rows, t_param_ceil | INBUF (2/0) | not read |
| P3 a based `'d` literal at a ranged localparam: golden INT `0` ct 7; ours DEC `'d0` | 00810 x3 | 12/0 | 12 keys (not read) |
| P4 a ranged parameter's sized literal narrower than the range: golden keeps the literal's size (2), ours resizes (3) | param_vec2 | 0/0 | the same at three param_assigns |
| P5 an untyped parameter reading a parameter of a ternary: golden size 64, ours 32 | pr860 | 0/0 | nothing else |
| P6 others, each its own: t_static_elab (ours writes UINT:0 for a folded enum-typed function call: OUR value is wrong), t_param_long (256-bit hex), t_trace_param (a package function call), t_inst_dff (a replication), t_package_dimport (an overridden string parameter), t_gen_cond_const (ours writes the OVERRIDE in the definition view: `isOverriddenParam` does not see the macro-written default `\`MAX_SIZE'b0`) | 6 | | |
| IEEE: golden's value contradicts IEEE 1800-2017 (section "IEEE notes"): t_const_overflow_bad, t_math_width, t_gen_defparam | 3 | | not targets |

Ordered by rows they would convert: R1 (4 rows + 1 nested: fifo, param_tern,
00867, issue_38 have nothing after it), P2 (8), P1 (3), R2 (3, with a second
mechanism after it), P3 (3), the singletons.

## What decides each constant (the deciders)

| site | our decider (before) | what golden asks |
|---|---|---|
| packed range bound of a net, a variable, a port, a struct member (elaborated) | `makeTypespec`'s `emitBound` (src/TypeEmit.cpp) with `boundReduceEnc33` / `rangeBoundStoredWidth82` and neighbours: encodes slang's value itself (UINT, the model width) | the parameter's stored Value, i.e. the elaborated param_assign constant |
| unpacked range bound | `buildUnpackedRanges`' non-literal arm (INT:64, then `boundReduceEnc33`) | the same Value |
| top module's elaborated port copy | `emitTopPorts`' `topActual` (src/ModuleEmit.cpp), built apart | the same Value |
| typedef bound | `makeTypespec` | the param_assign constant OBJECT itself (shared) |
| elaborated cont_assign Rhs, constant ternary whose taken arm reads a parameter | the whole-signal fold of `emitContAssigns` (§ elabCaTernaryFoldIntConst22's INT mint) | v2.3's `the_val_is_sized_const`: the parameter's value constant, adjustSize with uniquify (UINT: a clone at the Lhs width) |
| param_assign value of a defparam'd parameter | the override arm of `emitParameters` (value from slang, ct from the default literal) | ct 9 (UINT) |

So R1 and P2 ask the same thing: the instance's value constant of the
parameter, which is our elaborated param_assign constant (`elabParamPa`).
Both laws read that one object; neither encodes a value of its own.

## Grids (scratch, both views; prun.sh / run2.sh)

- R: 20 value forms (decimal, binary, hex, unsized based, signed, shift,
  `integer`, `int`, ranged, operations, ...) x 13 sites (wire, logic, port,
  unpacked reg, typedef, generate net, unpacked logic, function local, block
  local, struct member, parenthesised read, `P+0`, two declarators): 260
  cells. O: 3 forms x 8 overrides (instance actual dec/bin/hex, defparam
  dec/bin, none, two instances, generate). X: 7 scope cells (generate-local,
  package import, interface, package-scoped, generate-for, two instances,
  child under a generate). C: 10 parameter forms x 4 Rhs forms (bare,
  ternary, parenthesised, two-arm ternary) x 2 widths (1, 8): 80 cells. C2:
  6 cells (instance override, select Lhs, child x2 with the false arm,
  negative, defparam, a 40-bit and a 4-bit Lhs).
- Golden: at the non-typedef R sites where golden folds, the bound carries
  the param_assign constant's decompile, value, ct and size in 114 of 120
  cells; the exceptions are `4'sd3` (f07: golden's param_assign itself is
  INT 32, its bound INT 4) and the shapes the laws abstain on. In C every
  ternary whose parameter constant is UINT reads a clone (span of the
  constant, value masked to the Lhs width, UINT, an unnamed ref_typespec to a
  clone of the constant's typespec, no parent); BIN / HEX / unsized based /
  negative constants are shared and adjusted in place.

Measured on the final binary against the base, per view (identical in both
views): 123 cells CMP_FAIL -> STRICT_EQUAL, 2 CMP_FAIL -> STRICT_NOTEQUAL
(R f05/f06 s11_paren: a column, the base's span of the parenthesised bound),
156 base-equal cells byte-identical, 0 regressions, 0 cells (of 806 cell
views) with an object key neither golden nor the base has.

## Laws

### § boundReadsParamConst863 (R11U863_BOUNDPARAMCONST_OFF)

src/TypeEmit.cpp `boundReadsParamConst863` (record) and
`drainBoundReadsParamConst863` (design-final copy, called at the end of
`drainPaNameCopySrc38`, src/ParamEmit.cpp); sites: the packed range of
`makeTypespec`, the non-literal arm of `buildUnpackedRanges` (TypeEmit.cpp),
the top module's port copy in `emitTopPorts` (ModuleEmit.cpp). State
`boundParamReads863()` in src/law/LawState.h. An elaborated range bound
that is a bare read (parentheses allowed) of a module or interface
parameter, not overridden by an instantiation actual or a defparam, whose
value is not a user function's result (nor reads a parameter that is one),
outside a typedef, takes the decompile, value, constant type and size of
that parameter's elaborated param_assign constant. Clauses: CLAUSES.

The function-call clause was found by the first gate (below): five probe
cases of passes 575 and 621 (`localparam Q = f(2); logic [Q:0] o;`) went
EQUAL -> NOT_EQUAL, golden's bound being the evaluator's constant at 64
where the param_assign constant is 32. A grid F of 8 call forms (return
types int, integer, logic [31:0], logic [7:0], bit [3:0], `$clog2`, a
ternary over a call, a module parameter) then read: golden's bound size
follows neither the param_assign nor one rule over the return types, so the
law abstains on every user call (all 8 cells and the 5 cases read the
base's bytes; `$clog2` is a system call and stays in).

### § ternParamArmClonesPaConst863 (R11U863_TERNPARAMARM_OFF)

src/ModuleEmit.cpp, the whole-signal ternary fold of `emitContAssigns`,
before the INT mint. A constant-condition ternary whose taken arm is a bare
read of a module parameter whose elaborated param_assign constant is UINT
and sized, on a whole-name Lhs: the Rhs is a clone of that constant at the
Lhs width (value masked), its span, an unnamed ref_typespec to a clone of
its typespec (`pendingParamCloneTs`), no parent. Surelog v2.3 moved this
(UHDM's `the_val_is_sized_const`, ExprEval.cpp:5716-5740); slang v12.3 did
not. Clauses: CLAUSES.

Both switches off give the base's bytes (64 runs: the cases of this pass and
grids C2, X, both views, `cmp` against the base binary).

## Rows

| row | base | final | first difference left (mechanism) |
|---|---|---|---|
| Icarus/contrib/fifo.v | NOT EQUAL | EQUAL both modes | - (R1) |
| Icarus/ivltests/param_tern.v | NOT EQUAL | EQUAL both modes | - (R1) |
| YosysTests/regression/issue_00867/top.v | NOT EQUAL | EQUAL both modes | - (R1) |
| u: sv_elab_issues/issue_38 | NOT EQUAL | EQUAL both modes | - (R1) |
| Unisim DIFFINBUF, DPHY_DIFFINBUF, HARD_SYNC, IBUFDS_DPHY, IDDRE1, INBUF, OBUFDS_DPHY | NOT EQUAL | EQUAL both modes | - (P2) |
| Verilator/t_param_func.v | NOT EQUAL | NOT EQUAL (the base's bytes) | the port bound `[p:0]` of `p = sum(...)`: size 32 / 64 (R1, abstained: a user function's result; after it the param_assign constant's ref_typespec, golden the function's return logic_typespec, ours the `integer_typespec`: T) |
| Verilator/t_param_ceil.v | NOT EQUAL | NOT EQUAL | `assign O_out = pBAZ` (typed `integer`): golden the param_assign constant object re-parented at the cont_assign, INT:4; ours a copy, UINT:4 (S, `emitContAssigns`' typed-parameter arm) |
| YosysTests/simple/hierarchy, hierarchy_error, hierarchy_huge | NOT EQUAL | NOT EQUAL | the bound of a defparam'd parameter (`defparam u.l = 0`): golden 64 (the defparam value's own constant), ours 32 (R2, residue O d1_bin_o3_defp_dec); then the shared port-net typespec's parent (D) |
| Icarus/ivltests/constadd.v | NOT EQUAL | NOT EQUAL | an operation bound `'d4 + 'b110`: golden INT:10 size -1, ours UINT:10 64 (R3, the operator table: `boundReduceEnc33`) |
| Verilator/t_param_wide_io.v | NOT EQUAL | NOT EQUAL | an operation over a 97-bit parameter: golden BIN 97 bits (R3, M) |
| Verilator/t_param_package.v | NOT EQUAL | NOT EQUAL | a package-scoped bound `params::P`: golden the package constant, size 32, ref_typespec, span of the whole name (R4, residue X x2_pkgimp for the import form) |
| Icarus/ivltests/defparam3.5.v, escape1.v, select3.v | NOT EQUAL | NOT EQUAL | defparam'd param_assign constant: golden ct 9, ours the default literal's ct (5 / 3) with a UINT value (P1, the override arm of `emitParameters`) |
| YosysTests/regression/issue_00810 x3 | NOT EQUAL | NOT EQUAL | `localparam [N-1:0] X = 'd0`: golden INT `0`, ours DEC `'d0` (P3, `emitParameters`' literal encoding) |
| Icarus/ivltests/param_vec2.v | NOT EQUAL | NOT EQUAL | `parameter [s_ack-1:0] Ack_Wait = 2'b 00`: golden size 2, ours 3 (P4, the ranged-parameter resize) |
| Icarus/ivltests/pr860.v | NOT EQUAL | NOT EQUAL | `AFTER_DC_WIDTH = M`: golden size 64, ours 32 (P5) |
| Verilator/t_static_elab.v | NOT EQUAL | NOT EQUAL | an enum-typed function call fold: golden INT:-559038736, ours UINT:0 under the right decompile (our value is wrong: F, the function evaluator's encoding) |
| Verilator/t_param_long.v | NOT EQUAL | NOT EQUAL | 256-bit hex value: golden HEX, ours UINT:0 with a decimal decompile (U, over-64 encoding) |
| Verilator/t_trace_param.v | NOT EQUAL | NOT EQUAL | a package function call value: golden UINT:12 at 18:60, ours INT:12 at 18:48 (F) |
| Verilator/t_inst_dff.v | NOT EQUAL | NOT EQUAL | `{WIDTH{1'b0}}`: golden size -1 without typespec, ours 32 with one (I, the replication fold) |
| Verilator/t_package_dimport.v | NOT EQUAL | NOT EQUAL | an overridden string parameter (`""`): golden STRING, ours UINT:10 (S) |
| Verilator/t_gen_cond_const.v | NOT EQUAL | NOT EQUAL | definition view writes the override (ours wrong: `isOverriddenParam` misses the macro-written default `` `MAX_SIZE'b0 ``) (D) |
| Verilator/t_const_overflow_bad.v, t_math_width.v, t_gen_defparam.v | NOT EQUAL | NOT EQUAL | golden contradicts IEEE 1800-2017 (below): not targets |

Every target row's database moved only where it converted.

## IEEE notes (not targets; minimal sources in the scratch grid I, outputs of both tools)

- t_const_overflow_bad: `parameter [200:0] P = 94'd123456789012345678901234567890;`
  golden param_assign `INT:0` `0` size 201; ours `DEC:123456789012345678901234567890`.
  IEEE 1800-2017 5.7.1: a sized literal whose value does not fit is
  truncated from the left (the low 94 bits stay), not 0. Golden is wrong.
- t_math_width: `parameter A_ONE = '1; parameter [3:0] A_W4 = A_ONE;`
  golden A_W4 `UINT:15`; ours `BIN:1` `'b1` size 4. 5.7.1 / 6.20.2: an
  untyped parameter takes the type of its final value; `'1` self-determined
  is one bit, so A_ONE is 1'b1 and A_W4 = 4'b0001 (the test itself checks
  `A_W4 != 4'b0001`). Golden is wrong.
- t_gen_defparam: `module m1; parameter W = 0; if (W == 0) begin m2 m2(...);
  defparam m2.PAR2 = 8; end endmodule` (m2: `parameter PAR2 = 10`) golden
  `UINT:10`, ours `UINT:8`. 23.10.1: a defparam inside a generate block may
  set a parameter of an instance in the same generate hierarchy. Golden is
  wrong (a named block at the top reads 8 in golden too, grid I i3).
- t_static_elab (a target, not IEEE): golden INT:-559038736 is right (the
  enum's base is `int`); ours writes UINT:0, a wrong value.

## Residues (tools/probe/r11u863repro/cases)

| case | law | what golden writes |
|---|---|---|
| R/f02_bin_s5_typedef | boundReadsParamConst863 | the param_assign constant itself as the typedef's bound (shared) |
| O/d1_bin_o3_defp_dec | boundReadsParamConst863 | the defparam value's own constant (UINT 64) |
| X/x1_genlp | boundReadsParamConst863 | the generate-local param_assign constant (ours has none in `elabParamPa`) |
| X/x2_pkgimp | boundReadsParamConst863 | the package constant shared, no span at the bound |
| C/v04_hex_r2_tern_t8 | ternParamArmClonesPaConst863 | the HEX param_assign constant shared and resized in place |
| C2/c04_neg | ternParamArmClonesPaConst863 | the INT param_assign constant shared and resized in place |
| C2/c02_sellhs | ternParamArmClonesPaConst863 | the select-Lhs site (another function) |

## Stages before the gate (final binary)

- uhdm2rtlil: regressions=0 conversions=2 (issue_38, both modes), changes=0.
- surelog: regressions=0 conversions=32: the 10 target rows (fifo,
  param_tern, issue_00867, 7 Unisim) and 6 Unisim rows outside the brief
  (HPIO_VREF, IBUFCTRL, IBUFDSE3, IBUFE3, IOBUFDSE3, IOBUFE3: the same
  folded ternary over a localparam), both modes each.
- Neighbouring laws: the probe directories of passes 9, 19, 22, 27, 33, 79,
  82, 92, 106, 109, 113, 273, 301, 487, 533, 537, 545, 785, 793, 806, 838
  (implementer and verifier, 2059 cases), both views: byte-identical to the
  base, no exit status moved, no exception.

Prediction for the first gate (probe surelog uhdm2rtlil svtests): probe: the
19 cases of this pass and the 39 of r11u859repro read only-fresh, no other
mover; surelog: the 32 conversions above, nothing else; uhdm2rtlil: the 2
above; svtests: no regression; a conversion is possible only on a row with
an elaborated bound reading a based-literal parameter or a constant ternary
over a UINT parameter (not measured before the gate).

First gate (binary without the function-call clause): probe regressions=5
(v11u575repro R fs_r18_untyped_lp_no, fs_r18_untyped_lp_ov,
if_r18_untyped_lp_no, if_r18_untyped_lp_ov; v11u621repro landing
b07_used_in_range), only-fresh=58; surelog regressions=0 conversions=32;
uhdm2rtlil regressions=0 conversions=2; svtests regressions=0
conversions=0 changes=0. The prediction missed the five: no call form was
in the grid. The clause above fixes them (the five cases and R f21_call
STRICT_EQUAL in both views; the grids R, O, X, C, C2 and this pass's cases
byte-identical to the first gate's binary, f21_call aside).

Prediction for the second gate: probe regressions=0, only-fresh=59 (the
20 cases of this pass and the 39 of r11u859repro); surelog the same 32
conversions; uhdm2rtlil the same 2; svtests no mover.

Second gate (the final binary, stages probe surelog uhdm2rtlil svtests, exit
0): probe regressions=0 conversions=0 changes=0 only-fresh=59
only-committed=0; evidence: 4 deaths, all KNOWN (slang v12.3, pinned);
surelog regressions=0 conversions=32; uhdm2rtlil regressions=0
conversions=2; svtests regressions=0 conversions=0 changes=0. As predicted.

## Content scan (the second gate against the control of the base)

61 rows NOT_EQUAL in content, 59 ONLY_SWEEP (the 20 cases of this pass, the
39 of r11u859repro), svtests none. 34 of the 61 are the conversions. The 27
others, each read against golden (object keys: symmetric difference to
golden's keys; keys ours has that neither golden nor the base has; id-free
dump lines differing from golden):

| row (modes) | keys to golden base / ours | new keys | dump lines base / ours |
|---|---|---|---|
| Unisim FIFO36E2 (d, t) | 15 / 2 | 0 | 913 / 796 |
| Unisim FIFO18E2 (d, t) | 12 / 2 | 0 | 796 / 706 |
| Unisim RAMB18E2 (d, t) | 25 / 6 | 0 | 2743 / 2572 |
| Unisim RAMB36E2 (d, t) | 28 / 6 | 0 | 4438 / 4240 |
| Unisim IDELAYE3 (d, t) | 9 / 2 | 0 | 513 / 422 |
| Unisim ODELAYE3 (d, t) | 7 / 2 | 0 | 441 / 384 |
| Unisim PLLE2_ADV (d, t) | 95 / 94 | 0 | 623 / 614 |
| Unisim PLLE3_ADV (d, t) | 22 / 19 | 0 | 540 / 513 |
| Unisim PLLE4_ADV (d, t) | 22 / 19 | 0 | 538 / 511 |
| Unisim RIU_OR (d, t) | 2 / 1 | 0 | 224 / 215 |
| Unisim FIFO18E1, FIFO36E1 (d, t) | 109 / 109 | 0 | 22357 / 22349, 22353 / 22345 |
| AzadiRTL (t) | 2482 / 2482 | 0 | 2377201 / 2377201 |
| Earlgrey_f49474bc (d, t) | not dumped (684 MB) | | first moved object below |

The Unisim rows: the folded ternary over a localparam (the converted rows'
shape) plus bounds; every row nearer golden, nothing new. AzadiRTL and
Earlgrey: the only moves are bounds `[WidthSubOne:0]` reading an `int`
localparam (`prim_generic_flop_2sync`, otbn's `buffer_data`): INT:2 at 64 in
the base, at 32 now. Golden writes 32 there (cell Z z1: `localparam int
WidthSubOne = Width-1; logic [WidthSubOne:0] q;` golden INT:2 size 32 with
a reference to an int_typespec the base and ours do not write), so the
moves are toward golden; AzadiRTL's 24 moved dump lines leave its distance
unchanged because golden's tree has no object at those places (AzadiRTL is
2482 keys away). Earlgrey read by uhdm-strictcmp base against ours: the
first difference is that bound (otbn_sec_add_mod `buffer_data`, 64 -> 32).

No independent verifier has run on this pass yet (implementer's record).
