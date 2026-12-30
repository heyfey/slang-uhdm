# Pass 865 (implementer): the constants an elaboration reduces, second part

Base: the pushed head 830417dbdc plus passes 859 and 863 as their
implementers delivered them (scratch commit 3271ed9eba). Direction
everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours. The base's
binary is the build of exactly the base's sources.

## Step 0: the rows on the base, both modes (written before any edit)

Every row of the brief (26 batch rows of the Surelog suite, the nested tests
`slang_issues/issue_1883_unexpected_error_when_connecting_packed_struct` and
`sv_elab_issues/issue_196_unroll_limit_exhausted_on_constant_function` of
uhdm2rtlil) run on the base binary through `scripts/verify_golden.py
--filter`, modes default and testflags. Exit status of our binary 0 on every
row (no death). The first difference is uhdm-cmp's first pair; keys are the
object-key listing (`idlist23`, kind, name, parent kind and name, place left
out): keys only golden has / keys only ours has / golden's objects; "dump" is
the number of differing lines of the id-free, path-free `uhdm-dump` of golden
against ours (the whole database, both views).

testflags: the 13 Verilator rows read NO_DATABASE in both tools (`-noelab`);
every other row reads CMP_NOTEQUAL with the same first difference as in the
default mode and the same key distance (lower counts: the elaborated tree).
Passes 859 and 863 are reproduced on this base, row for row.

| row | default / testflags | first difference (golden / ours) | keys G / O of N | dump |
|---|---|---|---|---|
| Icarus/ivltests/defparam3.5.v | CMP_NOTEQUAL both | param_assign 27:17 (`defparam ...ident1 = 5'h6`, default `5'h11`): ct 9 / 5, value UINT:6 in both | 0 / 0 of 425 | 2 (that field alone) |
| Icarus/ivltests/select3.v | CMP_NOTEQUAL both | param_assign 43:15 (`defparam test.dut.INIT = 16'h55aa`): ct 9 / 5 | 0 / 0 of 246 | 2 (that field alone) |
| Icarus/ivltests/escape1.v | CMP_NOTEQUAL both | param_assign 23:11 (`defparam`, `16'h0040`): ct 9 / 5 (three instances) | 0 / 0 of 220 | 48: the three ct fields, then the ORDER of a logic_typespec `[15:0]` (24:1) in the design's typespec list |
| YosysTests/simple/hierarchy/top.v | CMP_NOTEQUAL both | port range 81:11 `[s-1:l]` (`defparam u.l = 0`): size 64 / 32 | 0 / 0 of 778 | 26: the bound at 4 ports; the shared port-net logic_typespec's parent (golden the LAST net of `input clk, pre, clr`, ours the first) |
| YosysTests/simple/hierarchy_error/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 | 26, the same |
| YosysTests/simple/hierarchy_huge/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 | 26, the same |
| Verilator/t_gen_cond_const.v | CMP_NOTEQUAL / NO_DATABASE | DEFINITION view param_assign 50:6 `MASK = \`MAX_SIZE'b0` (overridden at the instance by `4'b1111`): golden the default `4'b0` 50:13 / ours the override 22:15 | 0 / 0 of 199 | 17: the definition view's value at four places; golden's elaborated param_assign has `vpiOverriden:1`, ours not |
| Verilator/t_package_dimport.v | CMP_NOTEQUAL / NO_DATABASE | constant 32:38 of `parameter RAND_NUM_MAX = ""` (overridden): golden STRING `""` / ours UINT:10 at the param_assign | 2 / 7 of 388 | 33 |
| YosysTests/.../Master_AXI_Read_Sequencer.v | CMP_NOTEQUAL both | param_assign 30:33 `localparam [N-1:0] X = 'd0`: INT:0 `0` / DEC:0 `'d0` | 12 / 0 of 344 | 92 |
| YosysTests/.../Master_AXI_Write_Sequencer.v | CMP_NOTEQUAL both | the same (35:33) | 12 / 0 of 423 | 98 |
| YosysTests/.../skid_buffer_fsm.v | CMP_NOTEQUAL both | the same (64:33) | 12 / 0 of 590 | 98 |
| Icarus/ivltests/param_vec2.v | CMP_NOTEQUAL both | param_assign 27:9 `parameter [s_ack-1:0] Ack_Wait = 2'b 00` (s_ack = 3): `2'b00` size 2 / `3'b00` size 3 | 0 / 0 of 180 | 12: the same at the three param_assigns |
| Icarus/ivltests/pr860.v | CMP_NOTEQUAL both | param_assign 10:14 `AFTER_DC_WIDTH = M` (`M = (!ABS) ? 7 : WIDTH_IN`): size 64 / 32 | 0 / 0 of 143 | 2 (that field alone) |
| Verilator/t_param_long.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 104:22: HEX 256-bit / UINT:0 with a decimal decompile | 0 / 0 of 1365 | 274 |
| Verilator/t_inst_dff.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 116:14 `RESET = {WIDTH{1'b0}}`: size -1, no typespec / size 32 with a ref_typespec | 3 / 5 of 675 | 206 |
| Icarus/ivltests/constadd.v | CMP_NOTEQUAL both | net typespec range 25:5 `['d4 + 'b110 : 0]`: INT:10 size -1 ct 7 / UINT:10 size 64 ct 9 | 0 / 0 of 139 | 12: that bound and `[10'h1+ 'd9 : 0]` (golden INT:10 size 10) |
| Verilator/t_param_wide_io.v | CMP_NOTEQUAL / NO_DATABASE | port range 13:8 `[P&7 - 1:0]` (P 97-bit): BIN 97 bits / UINT:6 size 64 | 0 / 0 of 158 | 32 |
| Verilator/t_param_package.v | CMP_NOTEQUAL / NO_DATABASE | port range 22:16 `[params::P : 0]`: size 32 + ref_typespec, span 22:17-22:25 / size 64, none, 22:17-22:23 | 4 / 0 of 176 | 35 |
| Verilator/t_param_func.v | CMP_NOTEQUAL / NO_DATABASE | port range 17:11 `[p:0]` (`p = sum(...)`): size 32 / 64 | 4 / 0 of 240 | 29 |
| Verilator/t_static_elab.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 34:28 `THE_HIGH_FIVE = gimme_high_five()` (enum-typed): INT:-559038736 ct 7 / UINT:0 ct 9 | 0 / 0 of 177 | 20: that constant, and a function's return constant (20:22) placed in another order |
| Verilator/t_trace_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 18:15 `MY_PARAM2 = simple_func(12)` (package): UINT:12 at 18:60 / INT:12 at 18:48 | 3 / 5 of 269 | 38 |
| Icarus/ivltests/function6.v | CMP_NOTEQUAL both | cont_assign 17:9 Rhs: constant UINT:1 (the call folded) / func_call f_0 | 5 / 2 of 134 | 47 |
| Verilator/t_func_real_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 15:15: REAL:1.100000 / func_call get_real_one | 1 / 3 of 132 | 26 |
| Verilator/t_param_ceil.v | CMP_NOTEQUAL / NO_DATABASE | `assign O_out = pBAZ` (`integer`): golden the param_assign's constant re-parented at the cont_assign, INT:4 / ours a copy, UINT:4 | 0 / 2 of 238 | 19 |
| Verilator/t_bitsel_enum.v | CMP_NOTEQUAL / NO_DATABASE | cont_assign 20:11 Rhs: constant `1'b1` / bit_select ENUM_VAL[0] | 3 / 0 of 170 | 18 |
| Verilator/t_param_bit_sel.v | CMP_NOTEQUAL / NO_DATABASE | cont_assign 19:10 Rhs: constant `1'b0` / bit_select a[0] | 4 / 2 of 143 | 31 |
| u: slang_issues/issue_1883 | CMP_NOTEQUAL both | operand 25:14: constant UINT:2 (`$bits(pkg::st_t)` folded) / sys_func_call $bits | 2 / 4 of 236 | 45 |
| u: sv_elab_issues/issue_196 | CMP_NOTEQUAL both | `$ln` argument 15:43: constant REAL:64.0 (`1.0*NUM_OPERANDS` folded) / operation | 2 / 28 of 225 | 163 |

### The regrouping, by mechanism (first reading; refined below as the laws are measured)

| mechanism | rows | nearest | after it |
|---|---|---|---|
| OV1 the elaborated param_assign constant of a DEFPARAM'd parameter: constant type (golden UINT 9; ours the default literal's base, HEX 5) | defparam3.5, select3, escape1 | defparam3.5, select3 (the field alone) | escape1: a typespec's place in the design list |
| OV2 the bound of an overridden parameter (golden the defparam value's own constant, 64) | hierarchy x3 | 26 lines | the shared port-net typespec's parent (D) |
| OV3 the definition view of a parameter whose default is written through a macro (`isOverriddenParam`) | t_gen_cond_const | 17 lines | `vpiOverriden` on the elaborated param_assign |
| OV4 an overridden STRING parameter | t_package_dimport | 2/7 | |
| LIT1 the size of a ranged parameter's sized literal (golden the literal's size) | param_vec2 | the field alone, three times | nothing |
| LIT2 an untyped parameter that reads a parameter of a folded ternary: size 64 / 32 | pr860 | the field alone | nothing |
| LIT3 `'d0` at a ranged localparam | 00810 x3 | 12/0 | 12 keys |
| LIT4 a value over 64 bits; a replication | t_param_long, t_inst_dff | | |
| BND a bound that is an operation of literals; over a wide parameter; a package parameter; a user function's result | constadd, t_param_wide_io, t_param_package, t_param_func | constadd (12 lines, two bounds) | |
| F a call folded in elaboration | t_static_elab, t_trace_param, function6, t_func_real_param, issue_1883, issue_196 | t_static_elab (20) | |
| S a parameter read or bit select as a cont_assign's Rhs | t_param_ceil, t_bitsel_enum, t_param_bit_sel | t_bitsel_enum (18) | |

Ordered by rows that convert with the mechanism alone: OV1 (2, escape1 after
it has a second mechanism), LIT1 (1), LIT2 (1), then the rest.

### The regrouping after reading golden (minimal cells, scratch grids)

The first reading named the sites; the grids named the steps. What decides
each wrong field, and where it is decided in the exporter:

| mechanism | rows | Surelog step (lead) | our decider | taken |
|---|---|---|---|---|
| OV1 the param_assign constant of a DEFPARAM'd parameter | defparam3.5, select3, escape1 | the defparam table's Value applied at elaboration (DesignElaboration), written back by the param_assign's Value round trip: an integer constant whatever the default's form | `emitParameters`' instance post-pass: § ovDefparamWinsValue485 / § dpConstUintForm489 retype only an unsized decimal value; a based value kept the default literal's constant type (or the whole default constant when the value equals the default, or the instance actual's value under a defparam) | § dpBasedValueUint865 |
| LIT3 an unsized based literal at a ranged untyped parameter | 00810 x3 | the same Value round trip at the range's width (`'dN` lands INT with bare digits) | § elabRangedRerender's `srlgLitEnc` declines an unsized literal; the block before it re-renders `<W>'d..` | § rangedUnszBasedRerender865 |
| LIT1 a literal with white space inside (`2'b 00`) | param_vec2 | Surelog reads the literal's tokens | `srlgLitEnc` reads the source text, the blank made it decline: param_vec2 is NOT "a narrower literal", `2'b00` at the same range is already equal (LR v01_b2_par) | § litSpellingDropsBlanks865 |
| OV3 a default written through a macro | t_gen_cond_const | (ours wrong by IEEE 1800-2017 23.2.3: the definition keeps its default) | `isOverriddenParam` (src/EmitHelpers.h) compared ORIGINAL locations: a macro token's original place is its `define line, so the default's span held the override | § ovDefaultMacroUseSite865 |
| OV2 a bound that reads a defparam'd parameter | hierarchy x3 | golden's bound is the defparam VALUE's own constant (`0`: UINT 64; `5'h6`: size 5, OX x11_range) while the param_assign constant is resized to the parameter's type (size 32 at hierarchy's `parameter l=1`) | the bound encoders (src/TypeEmit.cpp); § boundReadsParamConst863 abstains on an override, and golden's boundary keeps that abstention (bound != param_assign constant) | next pass |
| OV4 an overridden STRING parameter | t_package_dimport | | the override arm of `emitParameters` (UINT:10 for `""`) | next pass |
| LIT2 an untyped parameter that is a bare read of another (`B = A`) | pr860 | golden copies A's elaborated constant (size 64 for a folded ternary, 33 for `W << 1`, -1 for `'b11`, 1 for `W > 3`; grid LB, 42 of 96 cells wrong on the base) | the copy arm of `emitParameters` writes slang's 32 | next pass (grid LB in scratch, named below) |
| LIT4 a value over 64 bits; a replication | t_param_long, t_inst_dff | | `emitParameters`' literal encoding | next pass |
| BND an operation bound; a 97-bit parameter; a package parameter; a function's result | constadd, t_param_wide_io, t_param_package, t_param_func | `reduceExpr` / the package param_assign's constant | `boundReduceEnc33` and neighbours (src/TypeEmit.cpp) | next pass |
| F a call folded in elaboration | t_static_elab (ours WRONG: UINT:0 for an enum-typed result), t_trace_param, function6, t_func_real_param, issue_1883, issue_196 | `EvalFunc` / `reduceExpr` | the function evaluator's encoding; the cont_assign / argument sites keep the call | next pass |
| S a parameter read or a bit select of one as a cont_assign's Rhs | t_param_ceil, t_bitsel_enum, t_param_bit_sel | | `emitContAssigns` | next pass |

## The laws (src/ParamEmit.cpp, src/EmitHelpers.h)

Up to four laws, one per step. Each switch off gives the base's bytes
(R11U865_OFF on the final binary against the base binary: 510 runs, the
cases of this pass and the grids OV, OX, OU, LU, LS, OM in both views, 0
differ).

### § dpBasedValueUint865 (R11U865_DPBASEDVAL_OFF)

src/ParamEmit.cpp, the elaborated instance post-pass of `emitParameters`,
after § dpConstUintForm489 (whose text is not changed). The elaborated
param_assign constant of a parameter a defparam sets, when the defparam's
value is a based integer literal: decompile the decimal value, UINT ct 9 for a
sized literal, INT ct 7 for an unsized one, value = slang's parameter value
(the defparam's, in the parameter's type: masked to a declared width), size =
the declared type's width (an untyped parameter keeps the default's size);
an x/z value is BIN of the bits at the declared width. An untyped parameter
with a SIZED DECIMAL default (`4'd15`) takes the defparam literal's own value
and size (golden UINT:200 size 8 for `8'd200`, where a hex or binary default
masks to the default's width: OU u2_wide UINT:8 size 5; found by the
neighbour run, v11u815 R/sz_add1_w, X/aBig7, X/aBig_u6). An unsized decimal
value keeps 485 / 489's value and type; only a declared width is written as
its size. Abstains: an untyped parameter with an unsized based default (its
typespec differs first), a value that is not a literal, a value over 64 bits.

Does pass 863's abstention on an overridden parameter go? No: golden's bound
of a defparam'd parameter is the defparam value's own constant, not the
param_assign constant (hierarchy: param_assign size 32, bound 64; OX
x11_range: param_assign size 6, bound 5), so the bound law cannot read the
param_assign object there.

### § rangedUnszBasedRerender865 (R11U865_RANGEDUNSZ_OFF)

src/ParamEmit.cpp, after § elabRangedRerender (elaborated view, a ranged
untyped parameter whose initializer is an integer literal, not overridden).
`'dN` -> INT:N, decompile N, ct 7; `'oN` -> UINT of the value masked to the
width, ct 9; a ONE-digit `'b0` / `'b1` at a range of 2 or more bits -> `1'bD`
BIN at size 1. `'h` and a `'b` of two or more digits were golden's already
(`'b11` at [7:0] is `8'b11`: grid LX, 33 cells, widths 2 to 16 x 7 digit
strings: every one-digit cell converts, every multi-digit cell is equal on the
base and stays so). Abstains: a signed literal, a `'d` value the range does not
hold (IEEE note), x/z, an override, a value 1 with leading zeros (`'b01`,
`'b001` at [7:0]: golden decompile 255, UINT, a Surelog bug, residue
LU/ub01_ranged).

The first final binary had the binary clause as "narrower than the range" (LU
b1 against b101 only): the gate's probe stage read v11u804
W/w__7_0___b11 (`localparam [7:0] A = 'b11`) EQUAL -> NOT_EQUAL; grids LX, LY
and LW then placed the boundary at the digit count, and the gate was rerun on
the corrected binary.

### § litSpellingDropsBlanks865 (R11U865_LITBLANKS_OFF)

src/ParamEmit.cpp `srlgLitEnc`, the producer stage for a written integer
literal (shared by the override sites and § elabRangedRerender): white space
inside the literal is dropped with the `_`s. IEEE 1800-2017 5.7.1 allows it;
golden writes `2'b 00` as `2'b00`.

### § ovDefaultMacroUseSite865 (R11U865_OVMACROUSE_OFF)

src/EmitHelpers.h `isOverriddenParam`: when the default's first or last token
comes from a macro, the default's span and the bound initializer's span are
compared at their macro use sites (expansion locations; deterministic, the
real file), not their original locations (the `define body). The definition
view then keeps the default; the instance view is unchanged except
`vpiOverriden` (golden has it). This is the predicate many sites ask (it is
called at over 100 places): every one of them now reads such a parameter as
overridden, as it reads a parameter whose default is plain text.

The clauses and their cases: `CLAUSES` (equal cases under
tests/probe/r11u865repro/cases, residues under tools/probe/r11u865repro/cases).

## Grids (scratch, both views; prun.sh with the base binary and the final binary)

- OV: 5 default forms (hex, bin, dec, sized dec, unsized hex) x 3
  declarations (`[5:0]`, untyped, `integer`) x 8 overrides (defparam hex /
  dec / bin / equal to the default, instance hex / dec / named bin, none): 120
  cells. OX: 19 axis cells (signed type, x/z value, wider value, two
  instances, generate block, hierarchical defparam, octal, sized dec, a
  cont_assign reader, a net initializer reader, a range reader, an instance
  actual under a defparam, a `logic` type, unsized hex into untyped / ranged,
  unsized bin into `integer`, a localparam reader, an operation, a negative).
  OU: 8 untyped cells (defparam narrower / wider than the default, per default
  base).
- LR: 11 literal forms x range (literal / parameter-dependent) x
  parameter / localparam: 44. LS: 11 spaced spellings. LU: 12 unsized forms x
  4 declarations (parameter-ranged, localparam-ranged, typed `logic`,
  untyped) + 5 placement cells (two instances, generate, an override, a
  cont_assign reader, case items). LB: 12 value forms of A x 4 declarations
  of `B = A`: 48 (measured, no law: LIT2). OM: 8 macro cells. LX: 33
  unsized binaries narrower than a literal range; LY: 6 (leading zeros, x,
  a parameter range, a submodule); LW: 9 around v11u804 W/w__7_0___b11.
  On the corrected binary LX/LY/LW (96 cell views): 28 CMP_FAIL ->
  STRICT_EQUAL, 62 equal on both, 6 not equal on both, 0 equal -> not equal.

Final binary against the base, all grids, both views (622 cell views): 184
CMP_FAIL -> STRICT_EQUAL, 348 equal on both (byte-identical), 90 not equal on
both (6 of them moved nearer golden: OX x09_ca, x11_range, x17_lp, OM
m4_macro_dp, both views), 0 equal -> not equal. Object keys (kind, name,
parent kind and name, with multiplicity) that the final database has more
often than both golden and the base: 0 of 192 moved cell views.

The converted cells read 0 / 0 keys against golden except a uniform pair in
the default view of the template that writes `assign o = 8'd0` (golden one
more unreached-style cont_assign and its ref_obj at the instance, the same on
the base: the delivered cases carry no such assignment) and OX x10_wire
(golden 4 more typespec objects: an int_typespec copy per reader, the same on
the base).

## Rows

| row | base | final | first difference left (mechanism) |
|---|---|---|---|
| Icarus/ivltests/defparam3.5.v | NOT EQUAL | EQUAL both modes | - (OV1) |
| Icarus/ivltests/select3.v | NOT EQUAL | EQUAL both modes | - (OV1) |
| Icarus/ivltests/escape1.v | NOT EQUAL | EQUAL both modes | - (OV1; the typespec order the dump shows is not compared) |
| Icarus/ivltests/param_vec2.v | NOT EQUAL | EQUAL both modes | - (LIT1) |
| YosysTests/.../Master_AXI_Read_Sequencer.v | NOT EQUAL | EQUAL both modes | - (LIT3); keys 12 / 0: golden one int_typespec copy (with range and bounds) per reader of the param's typespec, ours one shared: the same on the base, not compared by either comparator |
| YosysTests/.../Master_AXI_Write_Sequencer.v | NOT EQUAL | EQUAL both modes | the same |
| YosysTests/.../skid_buffer_fsm.v | NOT EQUAL | EQUAL both modes | the same |
| Verilator/t_gen_cond_const.v | NOT EQUAL | EQUAL (default; testflags NO_DATABASE) | - (OV3) |
| YosysTests/simple/hierarchy x3 | NOT EQUAL | NOT EQUAL (base bytes) | OV2, then the shared port-net typespec's parent |
| Verilator/t_package_dimport.v | NOT EQUAL | NOT EQUAL (base bytes) | OV4 |
| Icarus/ivltests/pr860.v | NOT EQUAL | NOT EQUAL (base bytes) | LIT2 |
| Verilator/t_param_long.v, t_inst_dff.v | NOT EQUAL | NOT EQUAL (base bytes) | LIT4 |
| constadd, t_param_wide_io, t_param_package, t_param_func | NOT EQUAL | NOT EQUAL (base bytes) | BND |
| t_static_elab, t_trace_param, function6, t_func_real_param, u: issue_1883, u: issue_196 | NOT EQUAL | NOT EQUAL (base bytes) | F |
| t_param_ceil, t_bitsel_enum, t_param_bit_sel | NOT EQUAL | NOT EQUAL (base bytes) | S |

Every row left reads the base's bytes on the final binary (both modes).

## The neighbouring laws' cells

Every cell of the probe and evidence directories of passes 427, 483, 485,
487, 489, 538, 755, 806, 815, 823 (implementer and verifier, 1678 cells),
both views, base against final: no case under tests/probe moves; 17 evidence
cells under tools/probe move, every one nearer golden (dump lines to golden
fewer in both views), 6 of them to STRICT_EQUAL (r11u427 OT/ot10, r11u815
G/g39, G/g41, v11u485 VF/vf17, v11u489 VD/vd17, v11u815 R/sz_add1_w); no exit
status moved, no death; 0 cells with an object key neither golden nor the
base has. The first build of law 1 moved three v11u815 cells AWAY (untyped
`4'd15` defaults); the sized-decimal clause above is the fix, measured on the
OU grid.

## IEEE notes (not targets)

- `parameter [N-1:0] X = 'd9` (N = 3; LU d9_r, tools/probe/r11u865repro/cases/LU/ud9_ranged):
  golden `INT:9` size 3; ours (base and final) `DEC:9` `'d9`. IEEE
  1800-2017 6.20.2 / 11.8.3: the value is converted to the parameter's type,
  3'd1. Golden's value is wrong; the law abstains.
- `parameter [2:0] X = 5'b10101` (LR v10_b5): golden `3'b10101` `BIN:10101`
  size 3; ours `3'b101`. The value assigned to a 3-bit parameter is 3'b101;
  golden keeps five digits at size 3. Not a target (unchanged).
- `parameter logic [2:0] X = 'o17` (LU o17_t): golden UINT:7, ours UINT:15
  with decompile 15: OURS is wrong by 6.20.2 (15 does not fit in 3 bits); the
  typed-literal arm, named for the next pass.

## Residues (tools/probe/r11u865repro/cases)

| case | law | what golden writes |
|---|---|---|
| OV/dp_untyped_unszdefault | dpBasedValueUint865 | an untyped parameter with an unsized based default under a defparam: no typespec at the constant, size of the value (ours an int typespec, 32) |
| OV/dp_expr | dpBasedValueUint865 | `defparam u.P = 5'h2 + 5'h4`: UINT:6 ct 9 (ours keeps HEX): an operation's value |
| OV/dp_ca_read | dpBasedValueUint865 | `assign o = P` of a defparam'd P: golden a clone parented at the cont_assign with the param's int typespec; ours shares a logic-typed copy |
| LU/ud9_ranged | rangedUnszBasedRerender865 | the IEEE note |
| LU/usd3_ranged | rangedUnszBasedRerender865 | `'sd3` at a ranged parameter: an int_typespec signed, INT:3 |
| LU/ub01_ranged | rangedUnszBasedRerender865 | `localparam [7:0] A = 'b01`: decompile 255 (value 1 read as all ones: a Surelog bug) |
| OM/macro_dp | ovDefaultMacroUseSite865 | as OV/dp_ca_read (the reader's clone typespec) |

## Prediction for the gate (written before it; final binary, stages probe surelog uhdm2rtlil svtests)

- probe: regressions=0; only-fresh = 59 (the cases of passes 859 and 863)
  + 31 (this pass); no committed case moves (the neighbour run above; the
  first gate's one regression, v11u804 W/w__7_0___b11, reads EQUAL on the
  corrected binary).
- surelog: regressions=0; conversions = pass 863's 32 lines + this pass's 15
  (defparam3.5, select3, escape1, param_vec2, the three 00810 rows, both
  modes each; t_gen_cond_const default); other conversions are possible only
  on rows with a based defparam value, an unsized `'d` / `'b` / `'o` literal at
  a ranged parameter, a literal spelled with a blank, or a macro-written
  default under an override (not measured before the gate).
- uhdm2rtlil: regressions=0; conversions = pass 863's 2 (issue_38); none of
  this pass (issue_1883 and issue_196 read the base's bytes).
- svtests: regressions=0.

## The gate (final binary; stages probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=0 only-fresh=90 (59 of passes 859 and
  863, 31 of this pass). Evidence cells: 4 deaths, all four known (slang
  v12.3 std::get, tu03_packed_fn and cq04_param, both views).
- surelog: regressions=0 conversions=48: pass 863's 32 lines, this pass's 15
  as predicted, and Verilator/t_gen_cond_bitrange_bad.v default (a
  `define-written default under an override, the class the prediction named:
  § ovDefaultMacroUseSite865, as t_gen_cond_const; testflags NO_DATABASE).
- uhdm2rtlil: regressions=0 conversions=2 (pass 863's issue_38).
- svtests: regressions=0 conversions=0.

Content scan against the control sweep of the base (pushed head 830417dbdc):
175 databases moved: 90 new probe cases (passes 859, 863, 865) and 85 suite
databases. Leaving out pass 863's (the same bytes as its gate), the suite
databases this pass moved: its 15 converted row modes,
t_gen_cond_bitrange_bad (converted), and 11 row modes not equal on both:
Verilator/t_gen_cond_bitrange.v (dump lines to golden 153 -> 134; the
macro-written default), YosysTests bigsim picorv32 and regression
issue_00935 (both modes, 3870 -> 3810; `32'h 0000_0000` read as the
unspaced literal), issue_00810 Master_AXI_Read_Data_Channel (both modes,
633 -> 609; `'dN` at a ranged parameter), YosysOpenSparc (default) and
Earlgrey_f49474bc (both modes): object-key distance to golden unchanged
on each (no object added or removed), 0 object keys that neither golden nor
the base has on all 11.

The first gate (on the binary before the binary clause was corrected) read
one probe regression and was stopped in its evidence stage; it is described
under § rangedUnszBasedRerender865 above.

## Rows left (for the next pass), by the function that decides the field

- OV2 (hierarchy x3): the elaborated bound that reads a DEFPARAM'd parameter
  is the defparam value's own constant (src/TypeEmit.cpp, the bound
  encoders; § boundReadsParamConst863 abstains there by golden's boundary).
- LIT2 (pr860): `B = A` copies A's elaborated constant (size, value form):
  the copy arm of `emitParameters`; grid LB (scratch of this pass) has the 42
  cells.
- OV4 (t_package_dimport), LIT4 (t_param_long, t_inst_dff), BND, F, S: as
  step 0 names them; no law of this pass reaches them (every one reads the
  base's bytes).

## Verification

No independent verifier has run on this pass yet (the implementer's
measurements only).
