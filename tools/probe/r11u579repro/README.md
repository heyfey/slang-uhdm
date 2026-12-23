# r11u579repro — census heads 15, 27, 29, 30, 31: golden folds a read of a parameter, we keep it

Implementer pass 579. Base 69a53c2b7 (the pushed head e09d882df plus the verified patch of pass
578; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
Verified by tools/probe/v11u579repro (ACCEPT-WITH-FIX for each law: the predicates there replace the clauses described below where they differ).
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The heads are eleven tests and seven rules

22 target rows of 11 tests, all CMP_NOTEQUAL on the base. The census grouped them by the kind of
object golden writes (a constant) where we write a ref_obj, a bit_select, a hier_path or an
operation. Read one by one, the fold happens in four different places of Surelog:

| cluster | tests (rank) | first differing object (golden / ours) | rule | Surelog source | this pass |
|---|---|---|---|---|---|
| B1 | DefaultPatternPackedWords (27) | elaborated `assign o = P[k]` of a `logic [N][W]` parameter given by an assignment pattern: a BIN element constant, bare-bit decompile, typed by the declared typespec minus its outer range / the bit_select | writeCont_assign reduces the bit_select; the bit_select arm takes the parameter's VALUE and slices an element by the DECLARED typespec, whatever the initializer was | UhdmWriter.cpp:2249-2285; UHDM templates/ExprEval.cpp:6728-6918 (6745-6749 the declared-typespec fallback), reducePackedElemSelect :2728-2806 | § paramElemSelValueFold579 (extends § packedTableElemFold516) |
| B2 | packed_param_array_elem_if_arm (27) | elaborated `assign o = P[k]` of a `bit [N][W]` parameter given by a function call: `BIN:<word>`, decompile `<W>'b<word>`, size W, no typespec, no location (end column 1) / the bit_select | evalFunc hands back the run's last stored object (an unlocated whole-variable BIN after a select write); reducePackedElemSelect has no bit_typespec arm, so reduceBitSelect slices a word of getWordSize | ExprEval.cpp:2054-2140 (reduceBitSelect), :1884-1975 (getWordSize), :2745-2772 | § caBitTableCallWordFold579 (new) |
| M1 | GenIfStructParamPartSelect, param_struct_field_partsel (29) | elaborated `assign o = P.f[a:b]` of a struct parameter: a BIN constant of the selected bits, bare-bit decompile, at the hier_path's span / the hier_path | decodeHierPath reduces `P.f` to the member's constant and applies a trailing part_select to its bit string | ExprEval.cpp:2824-2985 (trailing part_select :2905-2915, applied :2929-2979) | § caMemberPartSelFold579 (new) |
| M2 | (grid only; same reader as M1) | elaborated `assign o = P.f[k]`: `BIN:<b>`, `1'b<b>`, size 1, at the setter's first column / the hier_path | decodeHierPath's member walk ends in reduceBitSelect over the member's own constant (word size 1) | ExprEval.cpp:2898-2905, :2054-2140 | § caMemberBitSelFold579 (new) |
| C | fold_one_bit_op_width (31) | elaborated `assign o = {a==b, ..}` over parameters: a 5-bit BIN `5'b00101` without decompile, location or parent / the concatenation operation | the concat arm of reduceExpr folds 1-bit comparison results; our parameter-concat abstention (beside § caConcatUnsizedOperandNoFold578) blocks it | ExprEval.cpp:5320-5600 (concat arm), :4423-4427 reduceCompOp | residue |
| D | StructParamFieldRange, cva6_struct_param_field (30), WildcardCastFold (31) | a cast whose width is a parameter: `Cfg.XLEN'(1)` inside a pattern of an elaborated param_assign (golden UINT:1, size 64, no decompile / ours the cast operation); `(dev_w)'(literal)` package parameters copied by an import (golden BIN with `?`/`x` digits / the operation; also the typespec spans) | the cast arm of reduceExpr (ExprEval.cpp:5629+) evaluated during elaboration of the param_assign | ExprEval.cpp:5629 | residue |
| E | yosys_issue_4318_package_param_cross_ref, dyn_packed_row_nonzero_lsb_idx, packed_struct_array_inner_range_slice (15) | three unrelated ref_obj folds: a package function body's `test1 = my_const::MY_CONST` (golden UINT:5 size 32, the evalFunc stamp); a port high-conn `addr_lo[WB +: BB]` in an elaborated child (golden UINT:2 size 32 constants with an unlocated int_typespec ref); generate-scope bounds `link_o[i][E:W]` (golden constants parented at the param_assign) | three rules: evalFunc's stamp of a package function; the port high-conn's elaborated select bounds; the generate-scope select bounds | not decoded | residue |

## Nearest existing laws

- § paramElemSelValueFold579 EXTENDS § packedTableElemFold516 (src/ModuleEmit.cpp emitContAssigns,
  the elaborated element select of a packed table): 516 took a table written as a literal or a
  literal concatenation; Surelog's bit_select arm reads the VALUE, so 579 admits any initializer
  of a plain-declared four-state table (pattern, parameter reference, override). It also gives
  516's fold writeCont_assign's adjustSize truncation into a narrower four-state Lhs (b23, and a
  literal table b27). § modParamSelFold520 (a bit select of an integer-literal module parameter)
  is the scalar neighbour; untouched.
- § caMemberPartSelFold579 / § caMemberBitSelFold579 are NEW beside § caStructParamPatternSubst55
  (a whole member read of a pattern-valued struct parameter, which substitutes the setter);
  579's bit select uses 55's helper structParamPattern55 to find the setter.
- § caBitTableCallWordFold579 is NEW; its decode of what evalFunc hands back (the whole-variable
  BIN after a select write) is § paramFoldSelBin575's.

## The laws

Every law reads `lawOn(579, "R11U579_<X>_OFF")`; `R11U579_OFF=1` drops them all. No state.
All four are in src/ModuleEmit.cpp emitContAssigns, elaborated view (`topView`) of a module
instance, plain named Lhs.

| law | switch | Surelog's condition | ours |
|---|---|---|---|
| § paramElemSelValueFold579 | R11U579_ELEMSELVAL_OFF | the bit_select's parameter value reduces to a constant and its typespec (the value's, else the declared one) is a packed_array_typespec / a logic_typespec with an element / a logic_typespec with two or more ranges; index constant | parameter declared `logic [hi:lo][hi:lo]` (exactly two packed ranges, no typedef) read by ONE index, four-state, initializer without a call and without a pattern nested in a pattern (b29, ParameterPackedArraySurelogSubstitution: golden keeps the bit_select, or takes the pattern operand), not an override actual written as an assignment pattern (b22 u2, b26: golden writes the pattern ELEMENT), not a default naming another multi-range table (b24: golden types it by THAT table); index constant (516's frame) |
| § caMemberPartSelFold579 | R11U579_MEMBERPS_OFF | decodeHierPath reaches a constant member and the path ends in a part_select with constant bounds | Rhs `P.f(.g)*[a:b]` (simple range), P a struct parameter, bounds and member value known without x/z, `0 <= lsb <= msb < w`; Lhs at least as wide or four-state (then the low bits, adjustSize) |
| § caMemberBitSelFold579 | R11U579_MEMBERBS_OFF | decodeHierPath's member walk ends in a constant index on a constant member | Rhs `P.f[k]`, P's value chain ends in an assignment pattern with a named setter for each path member, member integral with LSB 0, value one bit |
| § caBitTableCallWordFold579 | R11U579_BITCALLWORD_OFF | the parameter's value is a func_call that evalFunc runs; its result is a constant whose typespec is a bit_typespec with two ranges | parameter declared `bit [hi:0][w:0]`, not overridden, initialized by a call of a straight-line function returning a local of the same type whose LAST write is a constant select write |

### Grid (golden on the pinned Surelog; base binary / this pass; one shape per case)

Driver: `grid.sh <work dir> <case dir>...` (SLANG_UHDM the binary). Cases that judge EQUAL or
STRICT_NOTEQUAL on this pass are under tests/probe/r11u579repro/cases, the residue cases under
tools/probe/r11u579repro/cases. `switchoff.sh` (PRISTINE the base binary) prints for each case
whether `R11U579_OFF=1` gives the base bytes and which switch moves it.

B (element select of a packed table):

| case | shape | golden | base | 579 |
|---|---|---|---|---|
| b01 | `logic [3:0][7:0] P = '{default: 8'hA5}`, `P[2]` | BIN element, declared typespec | NOT_EQUAL | EQUAL |
| b02 | positional pattern | same | NOT_EQUAL | EQUAL |
| b07 | `P = Q` (Q a literal table) | same | NOT_EQUAL | STRICT_NOTEQUAL value (the param_assign's own value, not this law) |
| b12 / b13 | child default / child overridden by a literal | same | NOT_EQUAL | EQUAL |
| b16 | ascending pattern | same | NOT_EQUAL | EQUAL |
| b23 | narrower `logic [3:0]` Lhs | `1111`, size 4 (adjustSize) | NOT_EQUAL | EQUAL |
| b27 | literal table, narrower Lhs | cont_assign Rhs `1111` (now equal) | NOT_EQUAL | NOT_EQUAL (the param constant's typespec, earlier) |
| b04 / b08 / b17 / b21 | `bit` table by a call, `[0]` / `[1]` of three / wider Lhs / two writes | `16'b..`, no typespec, end column 1 | NOT_EQUAL | EQUAL |
| b20 | call whose last write is the whole variable | keeps (no fold) | EQUAL | EQUAL (control) |
| b09 / b10 / b15 | dynamic index / procedural read / under an operator | keep | EQUAL | EQUAL (controls) |
| b03 | `bit` table by a literal | `1'b0` located (one bit, reduceBitSelect) | NOT_EQUAL | unchanged (residue) |
| b05 | `logic` table by a call | element typed by the FUNCTION LOCAL | NOT_EQUAL | unchanged (abstains) |
| b06 / b14 | `bit` table by a pattern | keeps the operation; b14 shares the pattern element | NOT_EQUAL | unchanged (residue) |
| b11 | generate-scope assign | folds | NOT_EQUAL | unchanged (gen-scope emitter, residue) |
| b18 | typedef element | typedef's typespec | NOT_EQUAL | unchanged (abstains; param typespec diverges earlier) |
| b19 | call with a branch | folds | NOT_EQUAL | unchanged (abstains: which write runs last) |
| b22 | two instances, u2 overridden by a PATTERN | u1 folds; u2 the pattern element `8'd7` DEC, located at the actual | NOT_EQUAL | u1 cont_assign now golden's; u2 abstains |
| b24 | `P = Q`, Q a pattern table | typed by Q's declaration | NOT_EQUAL | unchanged (abstains) |
| b25 | child overridden by a pattern-valued localparam | folds | NOT_EQUAL | cont_assign now golden's; the param value diverges earlier |
| b26 | child overridden by a pattern actual | the pattern element `8'd9` | NOT_EQUAL | unchanged (abstains) |
| b28 | three ranges: `P[0][1]` / `P[1]` | the pattern element `4'd5` (operand) / folds | NOT_EQUAL | unchanged (abstains: two ranges, one index only; ParameterPackedArray keeps a var_select) |
| b29 | pattern of patterns `'{'{1'b1, ..}, ..}` / mixed `'{4'd9, '{..}}` | keeps the bit_select / the operand `4'd9` | NOT_EQUAL | unchanged (abstains) |

M (member of a struct parameter):

| case | shape | golden | base | 579 |
|---|---|---|---|---|
| m01 / m02 / m03 / m07 / m08 / m10 / m12 | part select: module default, parameter bound, child override, package default, nested member, `int unsigned` member, function-built struct | bare-bit BIN at the hier_path | NOT_EQUAL | EQUAL |
| m13 | `[0:15]` member read `[12:15]` | the TOP four bits (positional from the LSB end) | NOT_EQUAL | EQUAL |
| m18 / m19 | narrower / wider Lhs | low bits truncated / unchanged | NOT_EQUAL | EQUAL |
| m11 / m14 / m15 / m16 / m17 | bit select | `1'b<b>` at the setter's first column | NOT_EQUAL | EQUAL |
| m05 / m09 | procedural read / under an operator | keep | EQUAL | EQUAL (controls) |
| m04 | indexed part select | the WHOLE member `32'd22` | NOT_EQUAL | unchanged (residue) |
| m06 | generate scope | folds | NOT_EQUAL | unchanged (residue) |
| m20 | two instances (second via a package function) | both fold | NOT_EQUAL | cont_assigns golden's; the param_assign's operation typespec diverges earlier |

Switch-off identity: on every B and M case `R11U579_OFF=1` gives the base binary's bytes, and
each case that moves is moved by exactly one switch (the law named in its LAW file).

## Target rows on this pass (filtered harness, both modes)

| test | base | 579 |
|---|---|---|
| DefaultPatternPackedWords | CMP_NOTEQUAL | CMP_EQUAL |
| GenIfStructParamPartSelect | CMP_NOTEQUAL | CMP_EQUAL |
| param_struct_field_partsel | CMP_NOTEQUAL | CMP_EQUAL |
| packed_param_array_elem_if_arm | CMP_NOTEQUAL | CMP_EQUAL |
| the other seven | CMP_NOTEQUAL | CMP_NOTEQUAL (residues below) |

## Residues (first differing object after this pass)

- StructParamFieldRange, cva6_struct_param_field (D): the elaborated param_assign's pattern
  element `Cfg.XLEN'(1)` (parent the pattern operation): golden UINT:1 size 64, no decompile /
  ours the cast operation. Surelog: the cast arm of reduceExpr (ExprEval.cpp:5629) during the
  param_assign's elaboration.
- WildcardCastFold (D): the import copy of a package parameter `(dev_w)'(literal)` (parent the
  param_assign): golden BIN with `?` / `x` digits / ours the operation; typespec spans after it.
- fold_one_bit_op_width (C): elaborated `assign` of a concatenation of one-bit comparisons of
  parameters: golden `5'b00101`-valued BIN (no decompile, location or parent) / ours the
  operation. ExprEval.cpp:5320-5600; our abstention sits in the general fold's parameter-concat
  test next to § caConcatUnsizedOperandNoFold578.
- yosys_issue_4318_package_param_cross_ref (E): in the package function body,
  `test1 = my_const::MY_CONST` (parent the assignment): golden a UINT:5 size 32 constant / ours
  the ref_obj. evalFunc stamps the function body (§ paramFoldSelBin575's neighbourhood).
- dyn_packed_row_nonzero_lsb_idx (E): the elaborated child port high-conn `addr_lo[WB +: BB]`:
  golden constants UINT:2 size 32 with an unlocated int_typespec ref / ours ref_obj.
- packed_struct_array_inner_range_slice (E): generate-scope `link_o[i][E:W]` bounds: golden
  constants parented at the param_assign / ours ref_obj.
- packed_func_formal_elem_width (pass 573's residue, B2): `assign s0 = SUB[0]`, golden
  `16'b0000000000000010` / ours the bit_select. § caBitTableCallWordFold579 abstains: the
  function builds the table in a loop, so which write is the run's last is the run's.
- pkg_struct_param_default_const_function (pass 573's residue): `assign w = Cfg.DataWidth`
  (a WHOLE member, parent the cont_assign): golden a 32-bit BIN typed by the member's
  int_typespec / ours the hier_path. Not a select: decodeHierPath's member walk over a BIN
  struct value, not this pass's laws.

## On/off scan (onoff.py, whole surelog and uhdm2rtlil corpora both modes and the probe set)

43420 runs; 35 differ between the binary and `R11U579_OFF=1`; `OFFDIFF=0` (the switched-off
databases equal the base binary's everywhere); no timeout. The 35 are the 31 cases of this
pass that move (b20 and the controls do not), plus:

- DefaultPatternPackedWords (ELEMSELVAL), GenIfStructParamPartSelect (MEMBERPS),
  packed_param_array_elem_if_arm (BITCALLWORD), param_struct_field_partsel (MEMBERPS and
  MEMBERBS), both modes each: the predicted target movers, all CMP_EQUAL.
- probe r11u121repro/grid/s/s08_imp_ps (MEMBERPS, `CFG.f[3:0]` of an imported package struct
  parameter): stays NOT_EQUAL; its cont_assign is now golden's, the first difference is the
  earlier ref_typespec of the package param_assign's constant (unchanged).

Not predicted at first and fixed before the gate: an earlier draft of § paramElemSelValueFold579
moved ParameterPackedArray (`P[0][0]` of a three-range table: golden keeps a var_select) and
ParameterPackedArraySurelogSubstitution (a pattern of patterns: golden keeps the bit_select) off
CMP_EQUAL, and the probe cases r11u254repro q02 / p08 and v11u254repro vp10 (multi-index selects
of a three-range package table). The law now takes two ranges, one index and no nested pattern;
none of them moves.

Predicted movers (before the gate): the four target tests above, both modes; packed_func_formal
_elem_width and pkg_struct_param_default_const_function do not move (residues). Observed: the
same.

## Full gate (tests/sweep.sh, all five stages)

regressions=0 on every stage. Pass 579's conversions: DefaultPatternPackedWords,
GenIfStructParamPartSelect (surelog), packed_param_array_elem_if_arm, param_struct_field_partsel
(uhdm2rtlil), CMP_NOTEQUAL -> CMP_EQUAL in both modes. The other conversions of the gate belong
to pass 578 on the base (TimeLiteralScaling; genloop_share_array_word_slice_writes,
genscope_select_write_scoped_base, indexed_partsel_declared_range_dyn,
indexed_partsel_param_unsized_init, unsized_literal_concat_width; the change of
genloop_two_ff_halves_unpacked_elem to STRICT_NOTEQUAL fullname). Probe: 147 new cases (115 of
pass 578, 32 of this pass: 31 EQUAL, b07 STRICT_NOTEQUAL value), no regression. The one TIMEOUT
row of each stage is in the baseline.
