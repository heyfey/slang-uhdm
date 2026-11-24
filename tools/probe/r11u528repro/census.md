# r11u528 census: first divergence of every not-equal Surelog-suite and uhdm2rtlil row at 5da6720e2

Rows: every CMP_NOTEQUAL and STRICT_NOTEQUAL row of the 5da6720e2 control (uhdm2rtlil 498 + 60, Surelog
146 + 19, fenced names dropped by word boundary inside the script and never printed): 723 rows, 366 tests
(Surelog 85, uhdm2rtlil 281). They were run again through scripts/verify_golden.py (`--mode both`, `--jobs 3`,
the databases kept) with the pristine 5da6720e2 binary, and every status matched the control. Heads come
from pass 510's script (census510.py here, with pass 506's exclusion list emptied; LHS = golden, Surelog
v1.88). The table comes from census_table.py, and the claims column from claims.py:

    JOBS=3 STRICT_CMP=build/uhdm-strictcmp python3 tools/probe/r11u528repro/census510.py <workdir> <workdir>
    python3 tools/probe/r11u528repro/census_table.py census_rows.json tools/probe/r11u515repro/census.md
    python3 tools/probe/r11u528repro/claims.py census_rows.json /tmp/r11u525.patch /tmp/r11u526.verified.patch

The head is the uhdm-cmp LHS kind, the RHS kind, the first `|vpi...` line that one block has and the
other lacks, and the side that has it. For a `<null>` RHS the head names the slot owner
(`under <parent kind>`). STRICT rows carry the strict comparator's first field and kinds. The cause
column is pass 510's, carried over where the head is identical.

## Ranked heads (top 40 of 197)

| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | examples | likely Surelog v1.88 cause (pass 510) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under constant` | golden-only | 51 | 27 | 16 / 35 | ArrayVarName, BlackBePipeInt, cond_pattern_packed_struct_array_elem | 8dfd7792f8 getValue re-attaches the declared typespec; UHDM call-evaluation bumps 7f691e1666 / 3d41911b5f (residue of passes 497, 498, 504) |
| 2 | constant | constant | `\|vpiDecompile` | golden-only | 40 | 20 | 14 / 26 | bits_type_param, BlackParrotComplex, CastSize64 | UHDM fold bumps 0b1ede4c74, 54e884d4fe, 58983f2081, f7a202ca43, 66f85be3bb (element / part selects of packed tables now fold); 816fe535c2, aabf9cfdac |
| 3 | constant | constant | `\|vpiSize` | golden-only | 28 | 14 | 16 / 12 | AnonEnumRanged, CastStructMemberSize, ComplexExprSize | b0f4216ada / ad400a0e48 (reduction and ternary widths), f5b4881cad (literal sign), ae342a3504, 5a43a34477; UHDM ExprEval bumps |
| 4 | operation | constant | `\|vpiOpType` | golden-only | 20 | 10 | 4 / 16 | func_packed_enum_array_reverse, genvar_param_slice_by_struct_array_member, InstArraySizeExpr | 816fe535c2 / aabf9cfdac (part-select folds through the declared range), a328d782c4, d63f5cb150 |
| 5 | constant | operation | `\|vpiDecompile` | golden-only | 14 | 7 | 4 / 10 | DivisionOfSize, FuncInModule, genfor_local_unpacked_array_pattern_assign | 60893d3a8d / 1eaac1fb1d (struct-pattern and size-cast folds), 585445e4f3, aa1ec99a45 |
| 6 | package | <null> | `under design` | golden-only | 14 | 7 | 4 / 10 | hex_literal_wildcard_digits, PackedTableFlatSelect, paramod_struct_default_array_fill |  |
| 7 | ref_typespec | <null> | `under operation` | golden-only | 14 | 8 | 10 / 4 | AssignmentPatternInAssignmentPattern, CastAssignmentPattern, iface_struct_field_param_width | pass 509 family (basejump ref_typespec under operation) and 508 UhdmLint |
| 8 | ref_obj | constant | `\|vpiName` | golden-only | 12 | 6 | 2 / 10 | CastStructPatternParam, func_local_2d_unpacked_array, func_struct_array_member_cond_write | a8a2bbadf2 bit-select of a struct-pattern parameter; 3bf402654a let formals |
| 9 | constant | ref_obj | `\|vpiDecompile` | golden-only | 10 | 5 | 0 / 10 | array_var_elem_copy_field_write, dyn_packed_row_nonzero_lsb_idx, elem_copy_field_write_alias | 38c8083796 / 2e145855c4 (function-local unpacked arrays keep per-element values) |
| 10 | logic_net | logic_net | `\|vpiNetType` | ours-only | 10 | 5 | 0 / 10 | bits_pkg_typedef_alias, lrm_unit_scope, lrm_var_keyword |  |
| 11 | constant | constant | `endcol` | strict | 8 | 4 | 0 / 8 | func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr |  |
| 12 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | FuncStructVal, ibex_alu, pkg_func_case_return_by_name | 60893d3a8d constant function returning a struct folds (constant re-parented) |
| 13 | logic_net | <null> | `under module_inst` | golden-only | 8 | 4 | 0 / 8 | fill_const_instance_port, func_zero_arg_reads_signal, iface_array_member_dyn_field |  |
| 14 | logic_net | logic_net | `\|vpiNetType` | golden-only | 8 | 4 | 2 / 6 | array2d_row_default_elem_write, array_default_struct_pattern, BitsSelectedMember |  |
| 15 | logic_typespec | logic_typespec | `name` | strict | 8 | 4 | 4 / 4 | FuncStruct, packed_typedef_elem_select, pattern_field_param_default |  |
| 16 | logic_typespec | packed_array_typespec | `struct/order` |  | 8 | 4 | 2 / 6 | packed_2d_row_single_index, typeparam_bits_ancestor_member, typeparam_cast_in_genblock |  |
| 17 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu |  |
| 18 | operation | <null> | `under param_assign` | golden-only | 8 | 4 | 2 / 6 | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select |  |
| 19 | constant | constant | `\|INT` | golden-only | 6 | 3 | 0 / 6 | negative_lsb_range_select, paramod_override_inlined_localparam, union_array_elem_member_write |  |
| 20 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | ibex_top, ibex_top_tracing, varsel_flat_alias_elem_write |  |
| 21 | func_call | <null> | `under assignment` | golden-only | 6 | 3 | 0 / 6 | genscope_func_stream_slice_param, genscope_func_typedef_multirange, prim_lfsr_perm |  |
| 22 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 6 | 3 | 4 / 2 | GenBlockSiblingNames, GenerateUnnamed, jeras_tcb_gpio |  |
| 23 | hier_path | hier_path | `\|vpiFullName` | golden-only | 6 | 3 | 0 / 6 | genscope_member_partsel_func_bound, hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel | b38da4281d / 785ff68e66 non-ANSI function locals (hier_path naming) |
| 24 | int_typespec | int_typespec | `line` | strict | 6 | 3 | 2 / 4 | ArrayExprFuncArg, func_longint_lcg_eval, func_pow_64bit_eval |  |
| 25 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base |  |
| 26 | io_decl | <null> | `under function` | golden-only | 6 | 3 | 0 / 6 | comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write, tf_formal_member_write_in_branch |  |
| 27 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_nested_case_no_default, stamped_gen_param, struct_param_indexed_member_read |  |
| 28 | operation | operation | `\|vpiSize` | golden-only | 6 | 3 | 0 / 6 | pkg_param_cast_width, typedef_2d_unpacked_elem_select, typedef_unpacked_array_elem_select |  |
| 29 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | enum_funcsized_member_replication, PackedEnumArrayPattern, param_dyn_elem_select |  |
| 30 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | enum_array_unpacked_elem_write, ff_whole_array_reset_varselect_elem_write, unpacked_array_typedef_packed_elem |  |
| 31 | ref_obj | ref_obj | `fullname` | strict | 6 | 3 | 2 / 4 | genscope_memory_dyn_index, typeparam_relay_name_capture, TypeParamRelayNameCapture |  |
| 32 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default |  |
| 33 | ref_typespec | <null> | `under logic_typespec` | golden-only | 6 | 3 | 0 / 6 | iface_method_call_type_param_inst, packed_typedef_elem_leaf_width, typedef_chain_dims | 04938d916e "Keep the packed dimension on a type-parameter-typed member" (CompileType.cpp:2108-2183); the typedef rows also 23be5c3ab9 / 6ed19d8064 (bindTypedefs_) |
| 34 | ref_typespec | ref_typespec | `fullname` | strict | 6 | 3 | 2 / 4 | concat_folded_replication_port_actual, positional_type_param, PositionalTypeParam |  |
| 35 | ref_typespec | ref_typespec | `\|vpiName` | golden-only | 6 | 3 | 2 / 4 | typeparam_cast_bound_type, typeparam_cast_port_actual, TypeParamCastBoundType |  |
| 36 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | relayed_typeparam_dependent_default, struct_arrayfield_nested_read, struct_member_typeparam_array |  |
| 37 | array_typespec | array_typespec | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | func_local_typedef_unpacked_array, net_whole_assign_genscope_inst |  |
| 38 | bit_select | bit_select | `fullname` | strict | 4 | 2 | 0 / 4 | genscope_struct_array_elem_member_write, iface_member_select_shadowed_by_local |  |
| 39 | constant | bit_select | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | DefaultPatternPackedWords, packed_param_array_elem_if_arm |  |
| 40 | constant | func_call | `\|vpiDecompile` | golden-only | 4 | 2 | 0 / 4 | func_local_array, packed_func_formal_elem_width |  |

## Which passes have named these tests

A test is listed under a pass when that pass's README or census.md (passes 515-524 in the tree; 525 and
526 from /tmp/r11u525.patch and /tmp/r11u526.verified.patch) names it, matched by word boundary.
Pass 515's census names three example tests for every head, so a 515 count alone does not mean the
head was worked. Pass 527 works on sv-tests rows only (fx68k, scr1, p489, rggen) and names no row here.

| rank | head | rows | tests | tests named by a pass 515-526 README / census (pass: tests) | unnamed tests |
|---|---|---|---|---|---|
| 1 | ref_typespec / <null> / `under constant` / golden-only | 51 | 27 | 515: 5; 519: 1; 521: 26; 526: 1 | 0 |
| 2 | constant / constant / `\|vpiDecompile` / golden-only | 40 | 20 | 515: 4; 516: 19; 518: 2; 522: 19; 523: 3; 526: 3 | 0 |
| 3 | constant / constant / `\|vpiSize` / golden-only | 28 | 14 | 515: 3; 516: 12; 522: 14; 523: 2; 526: 2 | 0 |
| 4 | operation / constant / `\|vpiOpType` / golden-only | 20 | 10 | 517: 10; 523: 1; 526: 1 | 0 |
| 5 | constant / operation / `\|vpiDecompile` / golden-only | 14 | 7 | 515: 2; 517: 6; 521: 1; 522: 6; 526: 1 | 0 |
| 6 | package / <null> / `under design` / golden-only | 14 | 7 | 515: 2; 516: 5; 522: 5 | 0 |
| 7 | ref_typespec / <null> / `under operation` / golden-only | 14 | 8 | 515: 3; 518: 1; 526: 1 | 4 |
| 8 | ref_obj / constant / `\|vpiName` / golden-only | 12 | 6 | 515: 3; 517: 6 | 0 |
| 9 | constant / ref_obj / `\|vpiDecompile` / golden-only | 10 | 5 | 515: 3; 517: 5 | 0 |
| 10 | logic_net / logic_net / `\|vpiNetType` / ours-only | 10 | 5 | 515: 3; 523: 3; 524: 3; 525: 5; 526: 3 | 0 |
| 11 | constant / constant / `endcol` / strict | 8 | 4 | 515: 1; 516: 2; 518: 1; 519: 1; 522: 2 | 0 |
| 12 | constant / constant / `\|vpiParent` / golden-only | 8 | 4 | 515: 3; 522: 1 | 1 |
| 13 | logic_net / <null> / `under module_inst` / golden-only | 8 | 4 | 515: 3; 518: 4 | 0 |
| 14 | logic_net / logic_net / `\|vpiNetType` / golden-only | 8 | 4 | 515: 3; 523: 2; 525: 4 | 0 |
| 15 | logic_typespec / logic_typespec / `name` / strict | 8 | 4 | 515: 2; 517: 2; 519: 2; 522: 2 | 0 |
| 16 | logic_typespec / packed_array_typespec / `struct/order` /  | 8 | 4 | 515: 1; 524: 1 | 2 |
| 17 | logic_typespec / struct_typespec / `\|vpiName` / golden-only | 8 | 4 | 515: 3 | 1 |
| 18 | operation / <null> / `under param_assign` / golden-only | 8 | 4 | 515: 3; 523: 3; 526: 3 | 1 |
| 19 | constant / constant / `\|INT` / golden-only | 6 | 3 | 515: 3 | 0 |
| 20 | enum_const / <null> / `under enum_typespec` / golden-only | 6 | 3 | 515: 3 | 0 |
| 21 | func_call / <null> / `under assignment` / golden-only | 6 | 3 | 515: 3; 523: 2; 526: 2 | 0 |
| 22 | gen_scope_array / gen_scope_array / `\|vpiName` / golden-only | 6 | 3 | 515: 3 | 0 |
| 23 | hier_path / hier_path / `\|vpiFullName` / golden-only | 6 | 3 | 515: 3; 518: 2 | 0 |
| 24 | int_typespec / int_typespec / `line` / strict | 6 | 3 | 515: 2; 519: 3 | 0 |
| 25 | int_typespec / int_typespec / `\|vpiParent` / golden-only | 6 | 3 | 515: 3 | 0 |
| 26 | io_decl / <null> / `under function` / golden-only | 6 | 3 | 515: 3 | 0 |
| 27 | logic_typespec / logic_typespec / `\|vpiName` / golden-only | 6 | 3 | 515: 3; 523: 1; 526: 1 | 0 |
| 28 | operation / operation / `\|vpiSize` / golden-only | 6 | 3 | 515: 1; 517: 2; 522: 2; 523: 1; 526: 1 | 0 |
| 29 | package / package / `\|vpiName` / ours-only | 6 | 3 | 515: 3; 522: 1; 523: 1; 526: 1 | 0 |
| 30 | packed_array_typespec / logic_typespec / `\|vpiRange` / golden-only | 6 | 3 | 515: 3; 523: 3 | 0 |
| 31 | ref_obj / ref_obj / `fullname` / strict | 6 | 3 | 515: 2; 519: 1; 524: 1 | 0 |
| 32 | ref_typespec / <null> / `under ?` / golden-only | 6 | 3 | 515: 3 | 0 |
| 33 | ref_typespec / <null> / `under logic_typespec` / golden-only | 6 | 3 | 523: 1; 524: 1; 526: 1 | 2 |
| 34 | ref_typespec / ref_typespec / `fullname` / strict | 6 | 3 | 515: 1; 519: 3; 523: 1; 524: 1 | 0 |
| 35 | ref_typespec / ref_typespec / `\|vpiName` / golden-only | 6 | 3 | 515: 3 | 0 |
| 36 | struct_typespec / logic_typespec / `\|vpiPacked` / golden-only | 6 | 3 | 515: 3; 523: 1; 524: 1; 526: 1 | 0 |
| 37 | array_typespec / array_typespec / `\|vpiName` / golden-only | 4 | 2 | 515: 2; 523: 2; 526: 2 | 0 |
| 38 | bit_select / bit_select / `fullname` / strict | 4 | 2 | 519: 2 | 0 |
| 39 | constant / bit_select / `\|vpiDecompile` / golden-only | 4 | 2 | 516: 2; 522: 2 | 0 |
| 40 | constant / func_call / `\|vpiDecompile` / golden-only | 4 | 2 | 515: 1; 521: 1 | 0 |

Unclaimed by 525-527, and so open for hand-out: every head above except rank 10 (`vpiNetType` ours-only,
pass 525) and rank 14 (`vpiNetType` golden-only, pass 525). Ranks 1, 2, 3, 4, 5 and 8 were each worked by
two or more of passes 515-522, and the rows left there are those passes' named residues. Rank 6 and
rank 7 (4 of its 8 tests unnamed), and ranks 12 and 16-18 (unnamed tests), are the least worked.

## Movement after passes 525 and 526 landed (c9d570ba6, control /tmp/int525)

Census rows whose status changed between the 5da6720e2 control and the c9d570ba6 control, by head:

| head (LHS / RHS / field / side) | rows | at c9d570ba6 (control /tmp/int525) | tests that changed status |
|---|---|---|---|
| logic_net / logic_net / `\|vpiNetType` / ours-only | 10 | CMP_EQUAL 2, CMP_NOTEQUAL 6, STRICT_NOTEQUAL 2 | lrm_var_keyword, typaram_typedef_2d |
| logic_net / logic_net / `\|vpiNetType` / golden-only | 8 | CMP_EQUAL 5, STRICT_NOTEQUAL 3 | BitsSelectedMember, array2d_row_default_elem_write, array_default_struct_pattern, struct_array_elem_field_read |
| var_select / bit_select / `\|vpiName` / golden-only | 4 | CMP_EQUAL 4 | gen_scope_iface_member_clk_actual, iface_2d_member_elem_select |
| module_inst / module_inst / `\|vpiNetType` / golden-only | 4 | CMP_EQUAL 2, CMP_NOTEQUAL 2 | typed_net_packed_struct_array |
| ref_obj / part_select / `\|vpiFullName` / golden-only | 3 | CMP_EQUAL 3 | InstanceArrayActualWhole, instance_array_port_split |
| ref_obj / bit_select / `\|vpiFullName` / golden-only | 2 | CMP_EQUAL 2 | arraycells |
| struct_net / struct_net / `\|vpiNetType` / golden-only | 2 | CMP_EQUAL 2 | comb_member_write_genscope_temp |
| enum_const / enum_const / `\|UINT` / golden-only | 2 | CMP_EQUAL 2 | enum_sized_cast_member |
| part_select / bit_select / `\|vpiFullName` / golden-only | 2 | CMP_EQUAL 2 | iface_array_slice_actual |
| ref_obj / part_select / `\|vpiDefName` / ours-only | 1 | CMP_EQUAL 1 | InstanceArrayActualWhole |

All 723 census rows at c9d570ba6: CMP_EQUAL 25, CMP_NOTEQUAL 614, STRICT_NOTEQUAL 84

## Rank 1 split by the golden constant's parent chain (uhdm-strictcmp lhsPath, pristine 5da6720e2)

| face (slot of the typed constant) | rows | tests |
|---|---|---|
| A. elaborated param_assign operand of a struct pattern (hierarchicalSelector types a member in place) | 10 | GenerateElseBlockNestedIf, GenForIfaceLocalparamNestedGen, NoReducTypespec, genloop_inst_no_override_pkg_param_child, StructParamPatternInitCast |
| B. elaborated param_assign Rhs constant (enum value typed by the formal) | 8 | ibex_ex_block, ibex_if_stage, ibex_tracer, typaram_sig_header_localparam |
| C. range bound (logic_typespec / array_var range) | 10 | foreach_index_signed_shift, pkg_param_table_varselect_partsel, param_shadows_wildcard_import, unpacked_2d_row_port_actual, GenForStructParamBound |
| D. unparented constant (function body or pattern; lhsPath ends at the constant) | 12 | ArrayVarName, BlackBePipeInt, const_func_case_chain, PatternAsFunctionArgument, PatternInFunction, cond_pattern_packed_struct_array_elem |
| E. continuous assignment / call argument | 5 | struct_param_field_wide t, StructLocalParam t, StructParameter t, PkgParamAsFunctionArg |
| F. other (operation in a function, integer_var init, typespec_member default) | 6 | package_task_func, func_port_implied_dir, StructParamFuncBodyFieldCompare |

Face A has one producer: UHDM ExprEval::hierarchicalSelector attaches the member's typespec to the
pattern's constant in place (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:3947-3971,
:4021-4033), every time `P.m` is reduced against the instance's own value object. The five tests are five
read sites that pass 498's grid (§ patMemberReadInPlaceTs498, which abstains for every one of them) did
not measure. Golden types the operand in four of them: a parameter's own declared packed dimension
(`parameter bit [Cfg.A-1:0][Cfg.B-1:0] P`, NoReducTypespec, where B is read only there); a generate-if
condition nested in an unnamed else block (GenerateElseBlockNestedIf: `pt.BTB_BTAG_FOLD` is typed, while
the outer condition `pt.BTB_FULLYA` stays bare, as in pass 137's hb04); a generate-for bound read through
an interface port localparam; and a function argument in a package parameter. This is the next brief
for face A.

## Rank 6 decoded: `package <null> under design` is a typespec's vpiInstance

The head prints a whole package against `<null>` because uhdm-cmp's typespec::Compare recurses into
`vpiInstance`. In all seven tests golden has typespec CLONES that carry the declaring package as their
vpiInstance, and ours mints the same objects without it. These clones come from clone_tree, whose
generated DeepClone copies the whole object (`*clone = *this`,
build/third_party/Surelog/third_party/UHDM/generated/src/logic_typespec.cpp:101-107):

| face | tests | object | this pass |
|---|---|---|---|
| F1 element typespec of a packed table select folded in a continuous assignment (ExprEval.cpp:2745-2749) | PkgParamElemSelect, pkg_param_elem_select (+ the unparented half of pkg_packed2d_localparam_elem_addr_decode) | unparented logic_typespec, table span, one range fewer | § pkgElemTsCloneInst528 |
| F2 the same element typespec on a typed parameter folded from a table element (`int unsigned K = pkg::T2[1][0]`) | PackedTableFlatSelect, pkg_table_flat_multi_index | ours: an unlocated `logic [31:0]` | § paramTableSelElemTs528 |
| F3 per-reference clones of an imported packed parameter typespec, parented at a ref_typespec | pkg_packed2d_localparam_elem_addr_decode | logic_typespec copies | residue |
| F4 the module import copy of a RANGED UNTYPED package localparam (`localparam [19:0] X`) | hex_literal_wildcard_digits (grid HX hx01-hx03, hx05; the typed hx04 is equal) | int_typespec parented at `ref_typespec(work@top.X)` | residue |
| F5 an enum typespec cloned into a module struct typedef's member | paramod_struct_default_array_fill | enum_typespec(p::sel_e) | residue |
