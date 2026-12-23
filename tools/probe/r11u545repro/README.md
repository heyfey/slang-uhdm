# r11u545: three laws on constant values from the v1.88 census (ranks 1, 7, 14 of census545.md)

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). Census at 59c40ae70 (control /tmp/int542); laws written at fd6796083 and
rebased onto 63dd0f712 (passes 541, 543, 544, 546 landed); every number in the grid and measurement
sections was measured at 63dd0f712 against the control /tmp/int546 and the pristine binary of that
commit.
Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Census

census545.md (this directory): every CMP_NOTEQUAL and STRICT_NOTEQUAL row of the 59c40ae70 control,
fenced names dropped by word boundary inside the scripts and never printed: 613 rows (CMP_NOTEQUAL 521,
STRICT_NOTEQUAL 92) under 150 heads. Scripts: census545.py (pass 539's census510.py, the raw uhdm-cmp
text saved), reparse.py (the `LHS: <null>` form, an object only ours has, reduced to
`<null> / kind / under parent / ours-only`), census_md.py (the table), predict.py (a fenced-safe
source regex over the uhdm2rtlil tests, for mover prediction).

Scope (the master's split): ranks 1, 2, 4, 5, 6, 7, 14, 15, 41, 43 (constant-value heads) to this
pass; the placement heads to pass 546.

## Laws

`R11U545_OFF` drops all three. On the 71 grid cases, `R11U545_OFF` and the three switches set together
each give databases byte-identical to the pristine binary's (71 cases x 2 settings, 0 differ).

| law | switch | site | Surelog / UHDM | rule |
|---|---|---|---|---|
| § uarSelLeafLitForm545 | R11U545_UARLEAFLIT_OFF | src/ModuleEmit.cpp, the module cont_assign unpackedParamSel fold and the gen-scope twin | ExprEval::reduceBitSelect, vpiAssignmentPatternOp arm, returns `ops->at(index_val)` (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6802-6805) | An element select of an unpacked-array parameter folds to the pattern leaf itself, so a based literal leaf keeps its written encoding: `32'h3300_0033` -> decompile `32'h33000033` HEX ct 5; `4'b0110` BIN; `8'd5` DEC; `'h10` HEX. The size stays the element width. An unbased leaf keeps the decimal UINT; a negated leaf abstains. |
| § ownPatParamSubst545 | R11U545_OWNPATSUBST_OFF | src/ExprEmit.cpp, the default setter and the member setters of an assignment pattern | compileAssignmentPattern hands a ref_obj tagged-pattern value to getValue(Reduce::Yes) unless ownParam holds (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4677-4699); getValue answers with clone_tree of the param_assign Rhs, re-parented at it (:1144-1150) | Outside a parameter initializer, `'{default: D}` / `'{a: D}` naming a parameter of the enclosing module is replaced by a copy of D's definition-view Rhs constant (span, encoding, parent param_assign, typespec). A definition with a `#(...)` list keeps the ref (every body parameter is a port parameter there, CompileModule.cpp:756-785); a package parameter, an expression value and a pattern-valued parameter abstain. |
| § caTernLitArmKept545 | R11U545_TERNLITARM_OFF | src/ModuleEmit.cpp, the whole-signal Lhs constant-ternary fold (§ elabCaTernaryFoldIntConst22's site) and the select-Lhs fold (§ srlgCondOpInstValueTernFold9's site) | UHDM v1.88 reduceExpr vpiConditionOp arm: a SIZED constant taken arm is handed back unchanged (`the_val_is_sized_const`, ExprEval.cpp:5174-5200); writeCont_assign then adjustSize's it to the Lhs (UhdmWriter.cpp:2162) | A literal taken arm of a constant-conditioned ternary is installed as that literal: `1'b0` BIN at its span, sized to the Lhs, parented at a fresh copy of the ternary (the dump's weaklyReferenced tail); an unsized decimal is a located UINT sized to the Lhs, unparented. The v1.87-era INT mint stays for computed arms. On a select Lhs the definition's arm object is installed. |

## Grid (cmp/strict, pristine -> this pass)

| grid | law | cases | moved to EQ/EQ | EQ/EQ already (controls) | still not EQ/EQ (this pass) |
|---|---|---|---|---|---|
| T | uarSelLeafLitForm545 | 14 | t1, t10, t11, t2, t3, t6, t8 | t14, t4 | t12 NE/NE, t13 NE/NE, t5 NE/NE, t7 EQ/NE, t9 NE/NE |
| A | controls (gen-scope parameter reads) + uarSelLeafLitForm545 (a4, a5) | 9 | a4, a5 | a1, a2, a6, a7, a9 | a3 NE/NE, a8 NE/NE |
| D | ownPatParamSubst545 | 14 | d10, d11, d14, d2, d8 | d12, d13, d3, d9 | d1 NE/NE, d4 NE/NE, d5 NE/NE, d6 NE/NE, d7 EQ/NE |
| E | caTernLitArmKept545 | 26 | e1, e11, e13, e14, e15, e17, e18, e2, e21, e22, e24, e25, e26, e4, e8, e9 | e12, e16, e3, e5, e6, e7 | e10 EQ/NE, e19 EQ/NE, e20 NE/NE, e23 EQ/NE |
| C | residue R1 of pass 105 (gen-for vector parameter reads) | 8 |  | c3, c4 | c1 NE/NE, c2 NE/NE, c5 NE/NE, c6 NE/NE, c7 NE/NE, c8 NE/NE |

tests/probe/r11u545repro/cases holds the 42 cases that read EQ/EQ on this pass and test a law of it (LAW
file per case; the worktree's scripts/check_probe.py reads all 42 EQUAL, strict equal).
tools/probe/r11u545repro/cases holds the residues and the controls of the residue grids (A a1, a2, a6,
a7, a9; C c3, c4), which test no law of this pass.  `grid.sh BIN OUT CASE_DIR...` reruns any of them.


## Measurement (63dd0f712, control /tmp/int546)

Predicted movers (by name, before measuring): genscope_param_table (uarSelLeafLitForm545);
array_var_elem_copy_field_write, elem_copy_field_write_alias (ownPatParamSubst545, head moves, not
expected to convert: the elaborated struct parameter residue); ibex_alu, ibex_ex_block
(caTernLitArmKept545); the r10rgg9 / r10vrgg9 / r11u17 / r11u193 / r11u301 constant-ternary probe
cells whose `file` field differed because ours was the loc-less INT mint.

| stage | rows | regressions | conversions |
|---|---|---|---|
| uhdm2rtlil, --mode both, every CMP_EQUAL / CMP_NOTEQUAL / STRICT_NOTEQUAL test of the control (1461 tests, fenced names dropped) | 2922 | 0 | 6: genscope_param_table d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal), ibex_alu d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal), ibex_ex_block d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:fullname(8) |
| Surelog suite, --mode both, same selection (562 tests) | 1124 | 0 | 0 |
| probe: every case whose source has a literal-arm ternary, a keyed pattern on a bare name or a r10rgg9 / r10vrgg9 cell, plus 300 random (1018 distinct) | 1018 | 0 | 62 (below) |
| sv-tests, 40 random rows | 40 | 0 | 0 (BOTH_REJECT 5, EQUAL 34, SURELOG_ONLY 1, as the pristine binary) |

uhdm2rtlil totals on this pass (testflags): CMP_EQUAL 1241, CMP_NOTEQUAL 176,
STRICT_NOTEQUAL 44 of 1461.  The 6 converted uhdm2rtlil rows are the promotions; the 62 probe rows below
are promotions of results/golden_probe.csv (all toward golden).  No promotion of the Surelog or sv-tests
baselines.

Probe conversions (control -> this pass):

    r10earl_repro/qc22 NOT_EQUAL -> EQUAL
    r10rgg9repro/cells/a_bin STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_bothc0 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_bothc1 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_dec0 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_dec42 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_hex STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_nested STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/a_wide STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10rgg9repro/cells/l_plainnet_i NOT_EQUAL -> EQUAL
    r10v92repro/v5_home NOT_EQUAL -> STRICT_NOTEQUAL(differ:depth(1))
    r10vrgg9repro/cells/v_3inst_mix STRICT_NOTEQUAL(differ:file(3)) -> EQUAL
    r10vrgg9repro/cells/v_commalist STRICT_NOTEQUAL(differ:file(2)) -> EQUAL
    r10vrgg9repro/cells/v_deep30 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_deep31 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_deep32 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_deep8 STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_lhsconcat STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_lhsidxpart STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_lhspart STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_nestmod STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_bigsel STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_cast STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_defpar STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_lt STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_ne STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_pkgfn STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_shift STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_str STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_pred_tern STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_takn_64exact STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_arrsel STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_bitsel STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_concat STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_hier STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_ifmem STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_op STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_repl STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_struct STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/v_untk_syscall STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_arm_streaming STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_ca_delay STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_ca_same_line STRICT_NOTEQUAL(differ:file(2)) -> EQUAL
    r10vrgg9repro/cells/w_ca_strength STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_lhs_2darr STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_lhs_arr_var STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_lhs_ifmem STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_lhs_structmem STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_pkg_import_wild STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells/w_pred_localparam_expr STRICT_NOTEQUAL(differ:file(2)) -> EQUAL
    r10vrgg9repro/cells/w_pred_paramdotted STRICT_NOTEQUAL(differ:file(2)) -> EQUAL
    r10vrgg9repro/cells4/y_typename STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r10vrgg9repro/cells4/y_untk_cnt STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r11u17repro/grid/e01_tern_1bit_sized0 NOT_EQUAL -> EQUAL
    r11u17repro/grid/e03_tern_32bit_sized0 NOT_EQUAL -> EQUAL
    r11u193repro/cases/TF/t03_nested STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r11u232repro/cases/FA/fa32 NOT_EQUAL -> EQUAL
    r11u250repro/cases/R/r06_tern_cond_only NOT_EQUAL -> EQUAL
    r11u301repro/cases/TF/r05_int_arm_ctl STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    r11u301repro/cases/TF/t03_bits_tp_untaken STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    v11u301repro/cases/VR/vr03_three_insts STRICT_NOTEQUAL(differ:file(1)) -> EQUAL
    v11u301repro/cases/VR/vr05_two_cells STRICT_NOTEQUAL(differ:file(1)) -> EQUAL


## Residues

- T t5, t9: the elaborated pattern leaf's size (golden the element width, ours the literal's); pattern operand sizes.
- T t12: `-8'sd3` leaf, golden folds the pattern leaf to INT:-3, ours keeps the operation. T t13: package table select (pkgParamSel arm, ours BIN). T t7: gen-for select, strict only.
- D d1, d4, d5 (array_var_elem_copy_field_write, elem_copy_field_write_alias in the corpus): after the substitution the head is the elaborated module: golden's elaborated struct parameter's typespec is the typedef's struct_typespec (2:11-4:14) and the substituted copy's is a second struct_typespec (2:11-2:46); ours lists the second one on the elaborated parameter. D d6: pattern-valued parameter (no def-view constant), abstains.
- E e20: a computed arm (`P + 3`) reduces to its own constant (golden UINT:3, ours INT:3). E e10, e19, e23: strict only (parameter arm spans, concatenation Lhs).
- A a3, C c1-c8: gen-for parameter reads of a logic/bit vector parameter (golden a clone of the param_assign Rhs with a logic_typespec clone, parented at the use; ours a decimal UINT with an int_typespec): pass 105's residue R1 (src/ExprEmit.cpp § genCaTopLoopParamPaCopy105). Census row genscope_cond_fold_runtime_arm.
- Rank 4 (operation vs constant, `X-1` range bounds kept unreduced by Surelog in a $unit typedef, a function variable, a package struct member, a def-view module typedef, a `$bits(alias)` port range), rank 5, rank 6 (struct-returning constant function folds), rank 43 (`Cfg.XLEN'(1)` cast folds) and the rest of rank 1 / rank 2 were read and not taken (one test per face).

## Fence

One breach to report: while locating the Scr1SvTests router source, a `cd` into a non-existent directory failed and the following `grep -rn` ran over the main checkout root (including third_party corpus trees) before path filtering. Its printed matches were tools/probe files and the Scr1 sources only; no fenced name or path was printed.
