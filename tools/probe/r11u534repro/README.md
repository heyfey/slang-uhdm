# r11u534 — downstream census of the 104 non-IDENTICAL rows; four laws: multi-dimensional parameter references, string overrides, `const'` casts, array-variable attributes

Implementer pass; no independent verifier has run yet. Base d56b7638f (v1.88
matrix, passes 494-531 and 530 landed; the work started at b1f8cc091 and was
rebased). Target: the downstream stage's 104 rows that are not IDENTICAL
(21 DIVERGENT, 73 EQUIVALENT, 10 STATUS_DIFF; the same at b1f8cc091 and at
d56b7638f). Direction in every note: golden = Surelog v1.88 (`-`, left),
ours = slang-uhdm (`+`, right).

The census is in census.md: one row per test with the RTLIL text kind, what
the plugin reads differently and the responsible UHDM object, and the cluster
ranking. Every DIVERGENT / STATUS_DIFF row is a residue already named by
passes 523 and 526 (re-checked: same verdict, same object); this pass took
the largest EQUIVALENT cluster with a single object (E2, six ibex rows) and
three one-object rows from E4, E5 and E6.

## Laws

All switched; `R11U534_OFF` drops the pass.

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § mdimRefConcatKeepsRef534 | R11U534_MDIMREFKEEP_OFF | src/ParamEmit.cpp (emitParameters, before the generic `passigns->push_back`; records), src/UhdmExporter.cpp (design-final drain before § pkgArrTdElemClone209; swaps), src/law/LawState.h (`mdimRefKeep534()`) | NetlistElaboration.cpp:672-679 (`elab_parameters_` default arm: `compileExpression(..., isMultidimensional ? Reduce::No : Reduce::Yes, ...)`), CompileHelper.cpp:3359 (isMultidimensional: two or more ranges on the parameter's typespec); the referenced parameter's multi-dimensional concatenation stays an operation (§ multiDimPackedParamNoFold) so nothing substitutes it | the elaborated default of a parameter whose type has two or more packed ranges (written, or on its typedef: `lfsr_perm_t = logic [31:0][4:0]`) that is the bare, unscoped name of another such parameter initialized by a concatenation stays the `ref_obj` of that name (name, `<instance>.<name>`, the reference's span, no actual). Ours folded the 160-bit value into a UINT constant the plugin read as `1'x` (ibex `RndCnstLfsrPerm`). The swap runs after every reader of the listing: an override actual through it (`.StatePerm(RndCnstLfsrPerm)`, golden BIN at the formal) still folds the value; a first version that swapped in place sent that actual down the unreduced-actual arm and turned ibex_dummy_instr into STATUS_DIFF (READ_FAIL `StatePerm`). A plain-literal referenced default (w22, w24), a one-dimensional target (w11, w34), a scoped `p::D` (w31) and an override abstain. |
| § strParamOvValue534 | R11U534_STROVVAL_OFF | src/ParamEmit.cpp (emitParameters, override render, after the real arm) | NetlistElaboration.cpp:535-573 (overridden arm: a constant from the instance's Value, `uhdmValue()` / `decompiledValue()` / `getSize()`, populated at the declaration's assign, typed by the parameter's typespec) | a STRING-valued override of a parameter with a default (`#(.msg("a message with spaces"))` on `parameter string msg = "none"`) is `STRING:<text>`, the bare text as decompile, 8 bits per character, at the default's span with the parameter's typespec. No arm took a string value, so the generic tail wrote the declaration default (`STRING:none`; uhdm2rtlil string_param_with_space hashed another paramod name). Named, positional, two instances and a parameter-name actual (s01-s07) all read golden. |
| § constCastIsCastOp534 | R11U534_CONSTCAST_OFF | src/ExprEmit.cpp (the SignedCastExpression arm and the inner-sign-cast wrapper `wrapSignCast9`) | CompileExpression.cpp:3224-3236 (`$signed` / `$unsigned` only for a Signing_Signed / Signing_Unsigned casting type), :3238-3250 (every other casting type: vpiCastOp operation spanned over the cast, the operand under it; Const_type gives no typespec) | `const'(x)` is the vpiCastOp operation with no typespec over its operand; ours wrote a `$const` sys_func_call (uhdm2rtlil lrm_const_cast). Cont-assign, always_comb, port actual, function return and `4'(const'(a))` (c01-c03, c06-c08) read golden. A localparam initializer `const'(P) + 1` (c04: golden keeps the operation where ours folds) and a string `const'("abc")` (c05: slang rejects) are residues. |
| § elabArrayVarAttrs534 | R11U534_ARRVARATTR_OFF | src/ModuleEmit.cpp (instance signals: the emitArrayVar arm and the unpacked-array-typedef bare array_var arm) | ElaborationStep.cpp:2451 (makeVar_: `obj->Attributes(sig->attributes())` on the array_var it built) | the elaborated array_var of an attributed body declaration (`(* no_rw_check, ram_style = "block" *) logic [7:0] mem [0:15];`, also `mem_t m;` over an unpacked-array typedef) carries the declaration's attribute objects (shared with the definition view); its element vpiReg carries none. Ours wrote none (uhdm2rtlil mem_decl_attrs lost both attributes). A port array (a06) abstains (its residue is the port's own attribute placement). |

## Targets (downstream, the 104 rows; control d56b7638f, this pass's binary)

| test | control | this pass | object |
|---|---|---|---|
| ibex_dummy_instr | EQUIVALENT | IDENTICAL | § mdimRefConcatKeepsRef534 (`RndCnstLfsrPerm`) |
| ibex_if_stage | EQUIVALENT | IDENTICAL | § mdimRefConcatKeepsRef534 |
| lrm_const_cast | EQUIVALENT | IDENTICAL | § constCastIsCastOp534 (uhdm2rtlil row CMP_NOTEQUAL -> CMP_EQUAL strict-equal, both modes) |
| mem_decl_attrs | EQUIVALENT | IDENTICAL | § elabArrayVarAttrs534 (row CMP_NOTEQUAL -> CMP_EQUAL strict-equal, both modes) |
| string_param_with_space | EQUIVALENT | IDENTICAL | § strParamOvValue534 (row CMP_NOTEQUAL -> CMP_EQUAL strict-equal, both modes) |
| ibex_core, ibex_lockstep, ibex_top, ibex_top_tracing | EQUIVALENT | EQUIVALENT | `RndCnstLfsrPerm` reads golden now; the next difference is the child paramod name, where golden lists the `PMPRstAddr` override and ours does not |
| the other 94 | unchanged | unchanged | residues, objects in census.md |

Downstream stage over the 104: DIVERGENT 21, STATUS_DIFF 10, EQUIVALENT 73 ->
DIVERGENT 21, STATUS_DIFF 10, EQUIVALENT 68, IDENTICAL 5.

## Grid (pristine d56b7638f / this pass; DD dump-diff lines, DM dump match, CMP= / CMP! uhdm-cmp, S= / S! strict, then the plugin flow on the two databases: YS_IDENT same RTLIL and netlist, YS_DIFF not)

| case | pristine | this pass | home |
|---|---|---|---|
| attr/a01_logic_body | DD6 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a01_logic_body |
| attr/a02_reg_control | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a02_reg_control |
| attr/a03_bit_body | DD4 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a03_bit_body |
| attr/a04_int_body | DD4 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a04_int_body |
| attr/a05_logic_2d | DD4 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a05_logic_2d |
| attr/a06_port_array | DD13 CMP! S! YS_IDENT | DD13 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/attr/a06_port_array |
| attr/a07_child_inst | DD4 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a07_child_inst |
| attr/a08_two_decl | DD6 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a08_two_decl |
| attr/a09_no_attr_control | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a09_no_attr_control |
| attr/a10_typedef_arr | DD24 CMP! S! YS_DIFF | DD22 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a10_typedef_arr |
| attr/a11_struct_arr | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/attr/a11_struct_arr |
| ccast/c01_cont_xor | DD18 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c01_cont_xor |
| ccast/c02_nested_size | DD34 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c02_nested_size |
| ccast/c03_always_comb | DD10 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c03_always_comb |
| ccast/c04_localparam | DD78 CMP! S! YS_IDENT | DD70 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/ccast/c04_localparam |
| ccast/c05_string | SLANG_FAIL exit=3 - - | SLANG_FAIL exit=3 - - | tools/probe/r11u534repro/cases/ccast/c05_string |
| ccast/c06_size_over_const | DD18 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c06_size_over_const |
| ccast/c07_port_actual | DD18 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c07_port_actual |
| ccast/c08_function | DD10 CMP! S! YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c08_function |
| ccast/c09_signed_control | DD32 CMP= S= YS_IDENT | DD32 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/ccast/c09_signed_control |
| sgn/g01_signed_neg_child | DD11 CMP! S! YS_DIFF | DD11 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/sgn/g01_signed_neg_child |
| sgn/g02_signed_pos_child | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tools/probe/r11u534repro/cases/sgn/g02_signed_pos_child |
| sgn/g03_signed_top | DD11 CMP! S! YS_DIFF | DD11 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/sgn/g03_signed_top |
| sgn/g04_unsigned_child | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tools/probe/r11u534repro/cases/sgn/g04_unsigned_child |
| sgn/g05_localparam_signed | DD11 CMP! S! YS_IDENT | DD11 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/sgn/g05_localparam_signed |
| sgn/g06_signed_override | DD15 CMP! S! YS_DIFF | DD15 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/sgn/g06_signed_override |
| sgn/g07_signed_expr | DD11 CMP! S! YS_DIFF | DD11 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/sgn/g07_signed_expr |
| sgn/g08_signed_ranged_control | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tools/probe/r11u534repro/cases/sgn/g08_signed_ranged_control |
| sgn/g09_two_signed | DD24 CMP! S! YS_DIFF | DD24 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/sgn/g09_two_signed |
| strov/s01_typed_string_ov | DD12 CMP! S! YS_DIFF | DD6 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s01_typed_string_ov |
| strov/s02_typed_string_ov_only | DD8 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s02_typed_string_ov_only |
| strov/s03_untyped_string_ov | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s03_untyped_string_ov |
| strov/s04_typed_string_positional | DD12 CMP! S! YS_DIFF | DD6 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s04_typed_string_positional |
| strov/s05_typed_string_two_inst | DD14 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s05_typed_string_two_inst |
| strov/s06_typed_string_param_ref | DD8 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s06_typed_string_param_ref |
| strov/s07_typed_string_used | DD8 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/strov/s07_typed_string_used |
| wideref/mod_local_ref_160 | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/mod_local_ref_160 |
| wideref/pkg_localparam_ref_160 | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_localparam_ref_160 |
| wideref/pkg_ref_160_child | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_ref_160_child |
| wideref/pkg_ref_160_child_ov | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_ref_160_child_ov |
| wideref/pkg_scoped_ref_160 | DD38 CMP! S! YS_IDENT | DD38 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/pkg_scoped_ref_160 |
| wideref/pkg_typedef_concat_160 | DD249 CMP! S! YS_IDENT | DD249 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/pkg_typedef_concat_160 |
| wideref/pkg_typedef_plain_160 | DD148 CMP= S= YS_IDENT | DD148 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_typedef_plain_160 |
| wideref/pkg_vec_plain_160 | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_vec_plain_160 |
| wideref/pkg_vec_plain_64 | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_vec_plain_64 |
| wideref/pkg_vec_plain_65 | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/pkg_vec_plain_65 |
| wideref/w11_concat_typedef_child_actual | DD331 CMP! S! YS_IDENT | DD331 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w11_concat_typedef_child_actual |
| wideref/w12_concat_typedef_unused | DD309 CMP! S! YS_IDENT | DD309 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w12_concat_typedef_unused |
| wideref/w13_plain_typedef_unused | DD222 CMP! S! YS_IDENT | DD222 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w13_plain_typedef_unused |
| wideref/w14_vec64_unused | DD27 CMP= S= YS_IDENT | DD27 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w14_vec64_unused |
| wideref/w15_vec160_unused | DD69 CMP! S! YS_IDENT | DD69 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w15_vec160_unused |
| wideref/w16_vec65_unused | DD69 CMP! S! YS_IDENT | DD69 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w16_vec65_unused |
| wideref/w17_vec160_child_actual | DD69 CMP! S! YS_IDENT | DD69 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w17_vec160_child_actual |
| wideref/w18_vec160_scoped_unused | DD18 CMP= S= YS_IDENT | DD18 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w18_vec160_scoped_unused |
| wideref/w19_mod_local_160_unused | DM CMP= S= YS_IDENT | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w19_mod_local_160_unused |
| wideref/w20_vec160_child_unused_inst | DD69 CMP! S! YS_IDENT | DD69 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w20_vec160_child_unused_inst |
| wideref/w21_2d_concat_unused | DD344 CMP! S! YS_DIFF | DD329 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w21_2d_concat_unused |
| wideref/w22_2d_plain_unused | DD260 CMP= S! YS_IDENT | DD260 CMP= S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w22_2d_plain_unused |
| wideref/w23_2d_concat_child_actual | DD517 CMP! S! YS_DIFF | DD502 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w23_2d_concat_child_actual |
| wideref/w24_2d_small_unused | DD260 CMP= S! YS_IDENT | DD260 CMP= S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w24_2d_small_unused |
| wideref/w25_2d_concat_read | DD258 CMP! S! YS_DIFF | DD240 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/wideref/w25_2d_concat_read |
| wideref/w26_2d_mod_typedef_unused | DD8 CMP= S! YS_IDENT | DD8 CMP= S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w26_2d_mod_typedef_unused |
| wideref/w27_2d_65_unused | DD260 CMP= S! YS_IDENT | DD260 CMP= S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w27_2d_65_unused |
| wideref/w28_2d_64_unused | DD260 CMP= S! YS_IDENT | DD260 CMP= S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w28_2d_64_unused |
| wideref/w29_2d_concat_small_unused | DD186 CMP! S! YS_IDENT | DD171 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w29_2d_concat_small_unused |
| wideref/w30_2d_concat_two_operands | DD186 CMP! S! YS_DIFF | DD171 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w30_2d_concat_two_operands |
| wideref/w31_2d_concat_scoped | DD33 CMP! S! YS_DIFF | DD33 CMP! S! YS_DIFF | tools/probe/r11u534repro/cases/wideref/w31_2d_concat_scoped |
| wideref/w32_2d_concat_localparam | DD89 CMP! S! YS_IDENT | DD74 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w32_2d_concat_localparam |
| wideref/w33_2d_concat_child_default | DD190 CMP! S! YS_DIFF | DD175 CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w33_2d_concat_child_default |
| wideref/w34_1d_concat_control | DD221 CMP! S! YS_IDENT | DD221 CMP! S! YS_IDENT | tools/probe/r11u534repro/cases/wideref/w34_1d_concat_control |
| wideref/w35_2d_mod_concat_ref | DD17 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe/r11u534repro/cases/wideref/w35_2d_mod_concat_ref |

The sgn grid decodes lrm_parameter_signed: the elaborated default of an
implicitly typed `parameter signed K` with a NEGATIVE value is golden `INT:-2`
size 32 typed by the parameter's int_typespec (g01, g03, g05, g07, g09), and an
override `#(.K(-7))` is golden `INT:-7` (g06: ours writes `UINT:0`, a wrong
value); a positive value (g02), `unsigned` (g04) and a ranged `signed [7:0]`
(g08) already read golden. No law landed for it (the producing site was not
isolated in this pass); it is the next E4 head.

## Residues of the grid (first differing object, golden / ours)

- attr/a06_port_array: an attributed unpacked PORT array; ours lists the attribute on the port's nets where golden does not (pre-existing, not this law's object).
- ccast/c04_localparam: `localparam int Q = const'(P) + 1`: golden keeps the add operation over the cast in the elaborated listing / ours folds `6`.
- ccast/c05_string: `const'("abc")`: slang rejects the source.
- wideref/w21, w23, w25: the package typedef range bound `LfsrWidth-1` (golden INT:31 at the bound) — pass 517's typedef-range-bound family; w25 also the cont-assign `o = P` fold (golden unlocated BIN 160 / ours the parameter's UINT constant).
- wideref/w31: a scoped `p::D` default (golden an operation at the reference) — abstains.
- wideref/w11-w13, w15-w17, w20, w34, pkg_typedef_concat_160, pkg_scoped_ref_160, w22, w24, w26-w28: one-dimensional or literal-valued wide parameters; their differences are in package typedef and parameter listings, outside this law (control cases for the predicate; the plugin flow is YS_IDENT for all but w31).

## Measurements (this pass's binary vs the d56b7638f control)

| set | result |
|---|---|
| downstream, the 104 targets | 5 EQUIVALENT -> IDENTICAL (predicted: ibex_dummy_instr, ibex_if_stage, lrm_const_cast, mem_decl_attrs, string_param_with_space); 0 moved away |
| downstream, 60 random IDENTICAL rows | 60 IDENTICAL |
| uhdm2rtlil corpus rows of the 104 targets, both modes (208 rows) | 6 CMP_NOTEQUAL -> CMP_EQUAL strict-equal (lrm_const_cast, mem_decl_attrs, string_param_with_space, default and testflags); 0 moved away |
| probe, 300 random cases | 300 unchanged (EQUAL 271, STRICT_NOTEQUAL 20, NOT_EQUAL 9) |
| sv-tests, 40 random rows | 40 unchanged (EQUAL 35, BOTH_REJECT 3, SURELOG_ONLY 1, DIFFERENT 1) |
| the 40 cases moved to tests/probe/r11u534repro | EQUAL 40, strict-equal 40 (scripts/check_probe.py) |

Predicted probe movers: none. A grep over tests/probe found no `const'`
cast, no attributed unpacked-array variable and no string-parameter override
from a module instantiation; the multi-dimensional-reference shape was not
searched by text, only measured (the 300-case sample). The full probe stage
was not run by this pass.

A first build of § mdimRefConcatKeepsRef534 swapped the Rhs in place and
moved ibex_dummy_instr to STATUS_DIFF (READ_FAIL `StatePerm`): the override
actual `.StatePerm(RndCnstLfsrPerm)` of the child then read an unreduced
parameter. The landed law records the param_assign and swaps it at the head
of the final pass (`final287`), after every reader; a second build placed the
swap before `finish241` on the main return path only and missed the grid
cases (which leave through an earlier return).
