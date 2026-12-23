# r11u516 — constant-vs-constant decompile/size heads (pass 515 census ranks 2 and 3): six laws

Base 74db0c453 (v1.88 matrix, passes 494 to 513 landed). No independent verifier has run on this pass yet.
Direction in every table: LHS / `-` = golden (Surelog v1.88), RHS / `+` = ours.

## Clusters (pass 515 census at 74db0c453)

Rank 2 (`constant`/`constant`, `|vpiDecompile` golden-only): 65 rows, 33 tests. Rank 3 (`|vpiSize`
golden-only): 44 rows, 22 tests. Every row re-run on the pristine binary (scratchpad p0, default mode,
55 tests): 55 CMP_NOTEQUAL, as the control. Sub-clusters by the folded constant's context
(first differing object read by hand, `heads.sh`):

| sub-cluster (the folded constant's context) | tests | law | after this pass |
|---|---|---|---|
| A. an unsized `'0`/`'1` stored into a function local by an evaluated run (definition listing literal) | func_loop_return, func_downward_loop, func_unused_local_undriven, func_unbound_module_param_ref, packed_param_array_elem_if_arm (first face) | § evalFuncUnsizedFill516 | 2 EQUAL, 2 STRICT_NOTEQUAL (endcol), 1 next face |
| B. a `return '0;` the run never reaches (golden keeps `'0`/-1) | func_formal_elem_member_dyn_read | § evalFuncRetFillReached516 | STRICT_NOTEQUAL (line: struct typespec span) |
| C. a constant call actual under `^ & | +` beside a port in a continuous assignment (rank 3: golden 64 bits, no typespec) | func_eval_wide_ops, func_local_array_elem_fold, func_local_decl_width_assign, func_replication_const_eval, func_scope_local_array | § caOpConstArgBare516 | 4 EQUAL, 1 next face (array-element fold value) |
| D. `$bits` of an element select on a bare name (Surelog a92ea531ce) | BitsElemSelectUnpacked | § bitsSelectStripsDims516 | EQUAL |
| E. an untyped `localparam P = f(...)` (rank 3: golden the stored variable's typespec and width) | FuncStatic, EvalFuncCont, EvalFunc | § evalFuncParamFoldSize516 | FuncStatic EQUAL; EvalFuncCont (replay stops at a `while` over a parameter), EvalFunc (INT vs UINT value form, unsupported for-init) residues |
| F. an element select of a packed parameter table (UHDM 6c02ed0, c3a0785, b661a21, 4bd0b6b; Surelog a328d782c4) | PkgParamElemSelect, PackedTableFlatSelect, pkg_param_elem_select, pkg_table_flat_multi_index, pkg_packed2d_localparam_elem_addr_decode, genscope_param_table, iface_member_packed_elem_select, packed_param_array_elem_if_arm (second face) | § packedTableElemFold516 (continuous-assignment, literal-table shape only) | residues: every corpus row is another context (package listing first, parameter value, call-valued table, generate scope) |
| G. a value wider than 64 bits folded to BIN (8505cd807d, 29c772c447) | PatternAssignWide, DefaultPatternPackedWords, param_default_pattern_packed_words, typeparam_port_bits_localparam, TypeParamPortBits | none | residue (ours `<w>'d...`/UINT:0) |
| H. a fold result that SHARES the evaluated object (adjustSize on the returned body literal; BIN form of the stored value) | CompoundAssignRhsAlias, FuncLocalArrayElemFold, TfItemUnpackedLocal, grid U u03 u04 u06, R r02 r06 r08 | none | residue |
| I. single-test Surelog fixes, not decoded | CastSize64, PartSelectDeclRange, string_param_with_space, reordered_pattern_param_override, param_array_wildcard, AnonEnumRanged, ParamUnsignedLiteralSignext, RealLiteralSeparators, lrm_parameter_signed, yosys_issue_6305/6346, ibex_cs_registers, CastStructMemberSize, ComplexExprSize, ParamDefaultRefsComplexOverride, struct_array_param_pattern, param_packed_2d_elem_select_int_typespec, WildcardCastFold, genscope_cond_fold_runtime_arm, bits_type_param, Rggen, BlackParrotComplex, func_local_dyn_indexed_partsel_write, func_local_packed2d_outer_partselect, yosys_issue_6406_sv_casts | none | residue |


## The laws (R11U516_OFF drops the pass)

| law | switch | site | rule (Surelog/UHDM source) | abstains |
|---|---|---|---|---|
| § evalFuncUnsizedFill516 | R11U516_UNSIZEDFILL_OFF | src/TaskFuncEmit.cpp (`fill` in § evalFuncLocalLitTs497's replay, before the stamp), src/ExprEmit.cpp (width half at the statement-assignment fill) | `ExprEval::setValueInInstance` (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:7849-7874) rewrites a size -1 `vpiBinaryConst` it stores, in place: `size = ExprEval::size(lhsexp)` else local_vars' typespec, `bval` all ones for a non-zero value else zeros, `BIN:bval`, decompile `bval`, size; the constant is the body's own literal (declaration initializer `logic [7:0] r = '0;`). A range bound over a parameter whose value is not a literal does not size there and the rewrite runs at width 1 (u12, func_downward_loop). | a literal no replay run stores (u05), `'x`/`'z` (untyped arm, u08), a type without a fixed integral width |
| § evalFuncRetFillReached516 | R11U516_RETFILLRUN_OFF | src/StmtEmit.cpp (§ retUnbasedSizing parks the literal), src/TaskFuncEmit.cpp (the replay's return arm fills it), src/law/LawState.h `retFillDefer516` | the same rewrite reached through evalStmt's return arm (ExprEval.cpp:8263-8275, the function name as Lhs): only a return a run reaches is filled | a function called from always_comb/initial only (r01, r04), never called (r05), behind a non-constant `if` (r03), under `^` beside a port (r07): raw `'0`/`'1` at -1 |
| § caOpConstArgBare516 | R11U516_CAOPARG_OFF | src/ExprEmit.cpp `caOpConstArgBare516` (the formal-typespec stamp gate), src/ModuleEmit.cpp + src/law/LawState.h `caRhs516` (the assignment's right side) | the stamp is evalFunc's "set args" (ExprEval.cpp:8462-8520); the definition compile reduces no continuous-assignment operation; the elaborated reduce refuses an operation with an unvalued `ref_obj` operand or a part select (constantOperands, ExprEval.cpp:4341-4364), so the call is never evaluated | a path through anything but binary operators and conversions; the whole right side (x10) |
| § bitsSelectStripsDims516 | R11U516_BITSSTRIP_OFF | src/ExprEmit.cpp `bitsRootWidth95Applies` | Surelog a92ea531ce: compileBits strips one dimension per element select on the bare name, outermost first (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:6143-6241, :6314-6321); a trailing part select is its own range (:6293-6309): the select's own width supersedes § bitsSelectIgnoredRootBits95's root width | a root Surelog cannot size (the 95 keep half); a range select inside the chain |
| § packedTableElemFold516 | R11U516_TABLESEL_OFF | src/ModuleEmit.cpp (predicate beside `pkgParamSel`; the share gate; the fold before `pkgParamSel`) | UHDM reducePackedElemSelect (ExprEval.cpp:2714-2806): BIN element bits, decompile the bits, element size, no location, ref_typespec to the element typespec (outer range dropped / the packed array's element type); the elaborated continuous assignment installs it | a one-bit result (p07, reduceBitSelect), a select under an operator or in a parameter (p08, p09), a call-valued or overridden table |
| § evalFuncParamFoldSize516 | R11U516_PARAMFOLD_OFF | src/TaskFuncEmit.cpp (Trig497 records untyped parameter calls; applied beside § evalFuncFoldRetTs497) | evalFunc returns the stored object (ExprEval.cpp:8608-8650) stamped with the declared typespec of the variable it was stored under (:7876-7896); an untyped parameter gives adjustSize nothing to apply (DesignElaboration.cpp:2609-2622): the elaborated param_assign constant carries that typespec (a clone, no parent) and its width | a typed or ranged parameter (f04), a run the replay does not reach |


## Golden grids (tools/probe/r11u516repro/cases; pristine 74db0c453 vs this pass)

| grid | case | pristine | this pass |
|---|---|---|---|
| B | b01_unp_elem | CMP_FAIL | STRICT_EQUAL |
| B | b02_unp2_elem2 | CMP_FAIL | STRICT_EQUAL |
| B | b03_unp2_elem1 | CMP_FAIL | STRICT_EQUAL |
| B | b04_packed_vec_bit | CMP_FAIL | STRICT_EQUAL |
| B | b05_packed2d_elem | CMP_FAIL | STRICT_EQUAL |
| B | b06_part_select | CMP_FAIL | STRICT_EQUAL |
| B | b07_unp_into_packed | CMP_FAIL | STRICT_EQUAL |
| B | b08_dyn | SLANG_FAIL | SLANG_FAIL |
| B | b09_unp_logic | CMP_FAIL | STRICT_EQUAL |
| B | b10_unp_scalar | CMP_FAIL | STRICT_EQUAL |
| B | b11_always | CMP_FAIL | STRICT_EQUAL |
| B | b12_modfunc | CMP_FAIL | STRICT_EQUAL |
| B | b13_pkgfunc | CMP_FAIL | CMP_FAIL |
| B | b14_param | CMP_FAIL | STRICT_EQUAL |
| B | b15_genblock | CMP_FAIL | CMP_FAIL |
| B | b16_class | CMP_FAIL | STRICT_EQUAL |
| F | f01_ret_local | CMP_FAIL | CMP_FAIL |
| F | f02_fname_assign | CMP_FAIL | CMP_FAIL |
| F | f03_ret_expr | CMP_FAIL | CMP_FAIL |
| F | f04_typed_param | STRICT_NOTEQUAL(line) | STRICT_NOTEQUAL(line) |
| F | f05_logic_ret | CMP_FAIL | CMP_FAIL |
| F | f06_short | CMP_FAIL | CMP_FAIL |
| F | f07_ret_local_unused | CMP_FAIL | STRICT_EQUAL |
| F | f08_ret_expr_unused | CMP_FAIL | STRICT_EQUAL |
| F | f09_formal_owner_unused | CMP_FAIL | STRICT_EQUAL |
| F | f10_static_unused | CMP_FAIL | STRICT_EQUAL |
| P | p01_local | CMP_FAIL | STRICT_EQUAL |
| P | p02_pkg | CMP_FAIL | CMP_FAIL |
| P | p03_wider_net | CMP_FAIL | STRICT_EQUAL |
| P | p04_typedef_elem | CMP_FAIL | CMP_FAIL |
| P | p05_3d | CMP_FAIL | STRICT_EQUAL |
| P | p07_vec_bit | CMP_FAIL | CMP_FAIL |
| P | p08_under_op | STRICT_EQUAL | STRICT_EQUAL |
| P | p09_param_ctx | STRICT_EQUAL | STRICT_EQUAL |
| P | p10_ascending | CMP_FAIL | STRICT_EQUAL |
| R | r01_comb_only | CMP_FAIL | STRICT_EQUAL |
| R | r02_ca_whole | CMP_FAIL | CMP_FAIL |
| R | r03_ca_runtime_if | CMP_FAIL | STRICT_EQUAL |
| R | r04_initial | CMP_FAIL | STRICT_EQUAL |
| R | r05_never_called | CMP_FAIL | STRICT_EQUAL |
| R | r06_param_init | CMP_FAIL | CMP_FAIL |
| R | r07_ca_xor_port | CMP_FAIL | STRICT_EQUAL |
| R | r08_ca_const_if | CMP_FAIL | CMP_FAIL |
| R | r09_ca_runtime_arg | STRICT_EQUAL | STRICT_EQUAL |
| U | u01_decl_zero | CMP_FAIL | STRICT_EQUAL |
| U | u02_decl_ones | CMP_FAIL | STRICT_EQUAL |
| U | u03_assign_zero | CMP_FAIL | CMP_FAIL |
| U | u04_return_zero | CMP_FAIL | CMP_FAIL |
| U | u05_not_evaluated | STRICT_EQUAL | STRICT_EQUAL |
| U | u06_int_ones | CMP_FAIL | CMP_FAIL |
| U | u07_struct_zero | CMP_FAIL | CMP_FAIL |
| U | u08_x_fill | STRICT_NOTEQUAL(type) | STRICT_NOTEQUAL(type) |
| U | u09_param_init | CMP_FAIL | CMP_FAIL |
| U | u10_runtime_arg | CMP_FAIL | STRICT_EQUAL |
| U | u11_param_width | STRICT_EQUAL | STRICT_EQUAL |
| U | u12_localparam_width | CMP_FAIL | STRICT_EQUAL |
| U | u13_localparam_lit | STRICT_EQUAL | STRICT_EQUAL |
| X | x01_xor_port | CMP_FAIL | STRICT_EQUAL |
| X | x02_xor_lit | CMP_FAIL | CMP_FAIL |
| X | x03_and_port | CMP_FAIL | STRICT_EQUAL |
| X | x04_add_port | CMP_FAIL | STRICT_EQUAL |
| X | x05_port_xor | CMP_FAIL | STRICT_EQUAL |
| X | x06_xor_param | CMP_FAIL | CMP_FAIL |
| X | x07_xor_partsel | CMP_FAIL | STRICT_EQUAL |
| X | x08_xor_bitsel | CMP_FAIL | STRICT_EQUAL |
| X | x09_or_port | CMP_FAIL | STRICT_EQUAL |
| X | x10_whole | STRICT_NOTEQUAL(type) | STRICT_NOTEQUAL(type) |


## Movers

Prediction (by name, from the pristine sources, before building): rank-2/3 rows of sub-clusters A-F
(listed above); corpus candidates by shape (fence-filtered scan, scratchpad pred_*.txt): `$bits(name[`
11 tests, call-under-operator 5, `return '0/'1` 2, table selects 36, unsized locals 120.

Measured with this pass's binary (`--filter`, both modes, against the HEAD control rows):

| stage | rows run | regressions | conversions | changes |
|---|---|---|---|---|
| surelog (48 tests: the 23 cluster tests + shape candidates) | 96 | 0 | 4: BitsElemSelectUnpacked, FuncStatic (both modes) | 0 |
| uhdm2rtlil (210 tests: 32 cluster + 118 candidates + 60 random CMP_EQUAL) | 420 | 0 | 12: func_eval_wide_ops, func_local_decl_width_assign, func_loop_return, func_replication_const_eval, func_scope_local_array, func_unbound_module_param_ref | 6: func_downward_loop, func_unused_local_undriven (CMP_NOTEQUAL -> STRICT_NOTEQUAL endcol), func_formal_elem_member_dyn_read (-> STRICT_NOTEQUAL line) |
| probe (762: 300 random + 467 shape candidates, 5 shared) | 762 | 0 | 29 (unpredicted by name, all toward golden): 27 by § evalFuncUnsizedFill516 (r10earl_repro/t, r10rgg13repro/top, r10rgg6repro/cells x11, r10vrgg2repro x14), 2 by § bitsSelectStripsDims516 (r10uvm95repro/g95_a0_head, r11u200dec/cases/B/b02) | 1: v11u192repro/cases/Q/qk07_param_init_case NOT_EQUAL -> STRICT_NOTEQUAL (§ bitsSelectStripsDims516) |
| sv-tests (40 random) | 40 | 0 | 0 | 0 |
| this pass's cases (tests/probe/r11u516repro) | 46 | - | EQUAL 43, STRICT_NOTEQUAL 3 (u08 type, x10 type, f04 line: pre-existing, both binaries) | - |

Switches: R11U516_OFF=1 and each law switch alone give the pristine bytes on its grid cell (md5, seven cells).


## Residues (first differing object, golden first)

- Grid U u03/u04 (`r = '0; r[3:0] = m[3:0]; return r;`, `return '0;` under a continuous assignment):
  golden cont_assign Rhs `BIN:000000000101` / the filled literal clone at 3:12; ours `UINT:5` / `UINT:0`
  unlocated (the fold result's value form follows the stored object: sub-cluster H). u06: golden
  `UINT:4294967292`, ours `INT:-4`. u07: struct member write (`s.b = m`) path. u09: parameter-init fold form.
- Grid R r02 r06 r08: the same fold-result value form (golden `11111111`, `8'b11111111`, `00000000`).
- Grid X x02 x06: golden keeps the elaborated `operation` (call stamped) where ours folds the whole `f(1) ^ 8'd3`.
- Grid B b13: a package function local `$bits(pk[1])` (golden folds to 1); b15: generate block (§ genBlockBitsKeepsSelect200 shape).
- Grid P p02 p04 p07: first difference in the package's parameter / the typedef element's typespec / a one-bit select (pre-existing).
- Grid F f01-f03 f05 f06: the elaborated `assign y = P;` installs the parameter's constant object (golden vpiParent cont_assign).
- Corpus: EvalFuncCont (the replay stops at `while ((width + num_out - 1) / num_out > MAX_WIDTH)`; golden ran it), EvalFunc (`INT:5` vs golden `UINT:5`), CompoundAssignRhsAlias (golden body literal size 32: adjustSize on the shared returned object), func_local_array_elem_fold (golden array-element fold value 216172782113783809 with typespec; ours UINT 0), packed-table rows (sub-cluster F, other contexts), G, I as listed.

