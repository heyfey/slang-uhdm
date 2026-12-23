# r11u515 census: first divergence of every not-equal surelog and uhdm2rtlil row at HEAD 74db0c453 (passes 494 to 513)

Rows: every CMP_NOTEQUAL and STRICT_NOTEQUAL row of the HEAD control (uhdm2rtlil 588 + 68, surelog 189 + 14
after the fenced names, dropped by word boundary and never printed): 859 rows, 434 tests, run again through
scripts/verify_golden.py (--mode both, --jobs 3) with the pristine HEAD binary; every status read the same as
the control. Heads by pass 510's script (copied here as census510.py; LHS = golden, Surelog v1.88), table by
census_table.py:

    JOBS=3 python3 tools/probe/r11u515repro/census510.py <workdir> <workdir>
    python3 tools/probe/r11u515repro/census_table.py census_rows.json tools/probe/r11u510repro/census.md

Head = uhdm-cmp LHS kind, RHS kind, the first `|vpi...` line one block has and the other lacks, and the side;
for a `<null>` RHS the slot owner (`under <parent kind>`); STRICT rows carry the strict comparator's first field
(kinds `-`). The cause column is pass 510's (base 8eefa3727), carried over by identical head; only the rank-1
sub-faces below are decoded by this pass. Rank 4 (`under logic_typespec`) is pass 510's claim.

Movement since pass 510's census (911 rows at b0e1e85b8): 859 rows now; the four top heads read 76 / 65 / 44 / 42
(were 76 / 62 / 40 / 42).

| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | examples | likely Surelog v1.88 cause (pass 510) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under constant` | golden-only | 76 | 40 | 31 / 45 | ArrayVarName, asym_ram_sdp_read_wider, asym_ram_sdp_write_wider | 8dfd7792f8 getValue re-attaches the declared typespec; UHDM call-evaluation bumps 7f691e1666 / 3d41911b5f (residue of passes 497, 498, 504) |
| 2 | constant | constant | `\|vpiDecompile` | golden-only | 65 | 33 | 23 / 42 | bits_type_param, BitsElemSelectUnpacked, BlackParrotComplex | UHDM fold bumps 0b1ede4c74, 54e884d4fe, 58983f2081, f7a202ca43, 66f85be3bb (element / part selects of packed tables now fold); 816fe535c2, aabf9cfdac |
| 3 | constant | constant | `\|vpiSize` | golden-only | 44 | 22 | 22 / 22 | AnonEnumRanged, CastStructMemberSize, ComplexExprSize | b0f4216ada / ad400a0e48 (reduction and ternary widths), f5b4881cad (literal sign), ae342a3504, 5a43a34477; UHDM ExprEval bumps |
| 4 | ref_typespec | <null> | `under logic_typespec` | golden-only | 42 | 21 | 2 / 40 | arb_idx_cast, foreach_index_signed_shift, foreach_typeparam_packed_array_elems | 04938d916e "Keep the packed dimension on a type-parameter-typed member" (CompileType.cpp:2108-2183); the typedef rows also 23be5c3ab9 / 6ed19d8064 (bindTypedefs_) |
| 5 | operation | constant | `\|vpiOpType` | golden-only | 30 | 15 | 4 / 26 | comb_case_whole_unpacked_array_write, dyn_packed_row_write_ff, for_bound_struct_param | 816fe535c2 / aabf9cfdac (part-select folds through the declared range), a328d782c4, d63f5cb150 |
| 6 | constant | operation | `\|vpiDecompile` | golden-only | 28 | 14 | 6 / 22 | CastLogic, DivisionOfSize, FuncInModule | 60893d3a8d / 1eaac1fb1d (struct-pattern and size-cast folds), 585445e4f3, aa1ec99a45 |
| 7 | - | - | `fullname` | strict | 26 | 13 | 4 / 22 | concat_folded_replication_port_actual, func_forloop_onehot, function_loop |  |
| 8 | - | - | `line` | strict | 20 | 10 | 6 / 14 | ArrayExprFuncArg, func_clog2_const_eval, func_longint_lcg_eval |  |
| 9 | ref_typespec | <null> | `under operation` | golden-only | 14 | 8 | 10 / 4 | AssignmentPatternInAssignmentPattern, CastAssignmentPattern, iface_struct_field_param_width | pass 509 family (basejump ref_typespec under operation) and 508 UhdmLint |
| 10 | ref_obj | constant | `\|vpiName` | golden-only | 12 | 6 | 2 / 10 | CastStructPatternParam, func_local_2d_unpacked_array, func_struct_array_member_cond_write | a8a2bbadf2 bit-select of a struct-pattern parameter; 3bf402654a let formals |
| 11 | - | - | `endcol` | strict | 10 | 5 | 0 / 10 | iface_array_of_one_port_passthrough, iface_member_named_pattern_width, lrm_for_multi_init_step |  |
| 12 | constant | ref_obj | `\|vpiDecompile` | golden-only | 10 | 5 | 0 / 10 | array_var_elem_copy_field_write, dyn_packed_row_nonzero_lsb_idx, elem_copy_field_write_alias | 38c8083796 / 2e145855c4 (function-local unpacked arrays keep per-element values) |
| 13 | - | - | `col` | strict | 8 | 4 | 0 / 8 | always_comb_attribute_instance, function_signed_implicit_port, packed_dim_index_is_part_select |  |
| 14 | bit_select | ref_obj | `\|vpiName` | golden-only | 8 | 4 | 2 / 6 | iface_array_elem_member_elem_write, iface_array_elem_member_select, iface_array_port_param_size | 7aaa918d99 a port actual selecting an interface member keeps the index (bit_select) |
| 15 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | FuncStructVal, ibex_alu, pkg_func_case_return_by_name | 60893d3a8d constant function returning a struct folds (constant re-parented) |
| 16 | hier_path | hier_path | `\|vpiFullName` | golden-only | 8 | 4 | 0 / 8 | func_formal_struct_field_select_rmw, hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel | b38da4281d / 785ff68e66 non-ANSI function locals (hier_path naming) |
| 17 | hier_path | logic_net | `\|vpiActual` | golden-only | 8 | 4 | 0 / 8 | iface_member_expr_actual_two_ports, iface_member_in_instance_actual_expr, iface_own_port_modport_clk | 7aaa918d99 interface-member port actual keeps the interface (hier_path) |
| 18 | hier_path | logic_var | `\|vpiActual` | golden-only | 8 | 4 | 2 / 6 | iface_field_as_port_actual, iface_member_child_port_actual, OneNetModport |  |
| 19 | logic_net | <null> | `under module_inst` | golden-only | 8 | 4 | 0 / 8 | fill_const_instance_port, func_zero_arg_reads_signal, iface_array_member_dyn_field |  |
| 20 | logic_net | logic_net | `\|vpiName` | golden-only | 8 | 4 | 2 / 6 | ansi_grouped_port_dims, ansi_grouped_typedef_port_dims, iface_array_port_elem_member_elem_read |  |
| 21 | logic_net | logic_net | `\|vpiNetType` | golden-only | 8 | 4 | 2 / 6 | array2d_row_default_elem_write, array_default_struct_pattern, BitsSelectedMember |  |
| 22 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu |  |
| 23 | operation | <null> | `under param_assign` | golden-only | 8 | 4 | 2 / 6 | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select |  |
| 24 | ref_obj | constant | `\|vpiParent` | golden-only | 8 | 4 | 2 / 6 | genscope_memory_byte_enable_write, genscope_reg_decl_init, genscope_two_procs_same_reg |  |
| 25 | ref_obj | ref_obj | `\|vpiName` | golden-only | 8 | 4 | 8 / 0 | InstanceListPorts, LetFormalSubst, UnitElabBlock |  |
| 26 | - | - | `depth` | strict | 6 | 3 | 2 / 4 | ClogOfParamOfInstanceInitializedByStructMember, ClogParam, lrm_tristate_gates |  |
| 27 | constant | constant | `\|INT` | golden-only | 6 | 3 | 0 / 6 | negative_lsb_range_select, paramod_override_inlined_localparam, union_array_elem_member_write |  |
| 28 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | ibex_top, ibex_top_tracing, varsel_flat_alias_elem_write |  |
| 29 | func_call | <null> | `under assignment` | golden-only | 6 | 3 | 0 / 6 | genscope_func_stream_slice_param, genscope_func_typedef_multirange, prim_lfsr_perm |  |
| 30 | function | <null> | `under package` | golden-only | 6 | 3 | 0 / 6 | func_local_shadows_genvar, genscope_member_partsel_func_bound, ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor |  |
| 31 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 6 | 3 | 4 / 2 | GenBlockSiblingNames, GenerateUnnamed, jeras_tcb_gpio |  |
| 32 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base |  |
| 33 | io_decl | <null> | `under function` | golden-only | 6 | 3 | 0 / 6 | comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write, tf_formal_member_write_in_branch |  |
| 34 | logic_net | logic_net | `\|vpiNetType` | ours-only | 6 | 3 | 0 / 6 | bits_pkg_typedef_alias, lrm_unit_scope, lrm_var_keyword |  |
| 35 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_nested_case_no_default, stamped_gen_param, struct_param_indexed_member_read |  |
| 36 | module_inst | module_inst | `\|vpiName` | golden-only | 6 | 3 | 2 / 4 | instance_array_port_slice, param_port_bare_type, ParamPortBareType |  |
| 37 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | enum_funcsized_member_replication, PackedEnumArrayPattern, param_dyn_elem_select |  |
| 38 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | enum_array_unpacked_elem_write, ff_whole_array_reset_varselect_elem_write, unpacked_array_typedef_packed_elem |  |
| 39 | packed_array_var | struct_var | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | iface_array_elem_struct_member_elem_field, iface_method_genvar_arg_always_ff, iface_port_member_elem_write |  |
| 40 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default |  |
| 41 | ref_typespec | ref_typespec | `\|vpiName` | golden-only | 6 | 3 | 2 / 4 | typeparam_cast_bound_type, typeparam_cast_port_actual, TypeParamCastBoundType |  |
| 42 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | relayed_typeparam_dependent_default, struct_arrayfield_nested_read, struct_member_typeparam_array |  |
| 43 | operation | constant | `\|vpiParent` | golden-only | 5 | 3 | 3 / 2 | Rggen, StructPatternParamBitSelect, unsized_literal_concat_width |  |
| 44 | - | - | `name` | strict | 4 | 2 | 2 / 2 | FuncStruct, packed_typedef_elem_select |  |
| 45 | - | - | `type` | strict | 4 | 2 | 0 / 4 | dyn_elem_field_ff_override, func_casez_wildcard_items |  |
| 46 | array_typespec | array_typespec | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | func_local_typedef_unpacked_array, net_whole_assign_genscope_inst |  |
| 47 | constant | operation | `\|UINT` | golden-only | 4 | 2 | 2 / 2 | cva6_struct_param_field, StructParamFieldRange |  |
| 48 | constant | operation | `\|vpiSize` | golden-only | 4 | 2 | 0 / 4 | fold_one_bit_op_width, genvar_exprfold_ancestor_shadow |  |
| 49 | hier_path | hier_path | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | dyn_elem_member_slice_compound_write, struct_port_array_elem_member_partsel |  |
| 50 | int_typespec | <null> | `under int_typespec` | golden-only | 4 | 2 | 2 / 2 | inside_wildcard_pattern_member, SizeCastParamWildcard |  |
| 51 | logic_typespec | int_typespec | `\|vpiParent` | ours-only | 4 | 2 | 0 / 4 | indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init |  |
| 52 | logic_typespec | logic_typespec | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | pkg_typedef_member_packed_dim, PkgTypedefMemberPackedDim |  |
| 53 | logic_typespec | struct_typespec | `\|vpiPacked` | ours-only | 4 | 2 | 2 / 2 | iface_port_typedef_alias_chain, StructParamPatternChildOverride |  |
| 54 | logic_var | <null> | `under begin` | golden-only | 4 | 2 | 0 / 4 | func_local_read_before_write_loop, genscope_comb_automatic_local |  |
| 55 | module_inst | <null> | `under module_inst` | golden-only | 4 | 2 | 0 / 4 | typaram_struct_array_elem_read, typaram_struct_array_pattern_write |  |
| 56 | module_inst | module_inst | `\|vpiLocalParam` | ours-only | 4 | 2 | 0 / 4 | ff_dead_both_branches, ff_dead_guarded_reset |  |
| 57 | module_inst | module_inst | `\|vpiNetType` | golden-only | 4 | 2 | 0 / 4 | packed_struct_array_member_read, typed_net_packed_struct_array |  |
| 58 | module_inst | module_inst | `\|vpiSize` | ours-only | 4 | 2 | 2 / 2 | local_param_shadows_import, LocalParamShadowsImport |  |
| 59 | package | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | hex_literal_wildcard_digits, paramod_struct_default_array_fill |  |
| 60 | packed_array_typespec | struct_typespec | `\|vpiRange` | golden-only | 4 | 2 | 0 / 4 | packed_array_struct, packed_struct_array_fifo |  |
| 61 | parameter | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | unit_param_unpacked_port_dim, unit_scope_param_slice |  |
| 62 | ref_obj | operation | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | positional_concat_port_actual, PositionalConcatPort |  |
| 63 | ref_typespec | <null> | `under ref_obj` | golden-only | 4 | 2 | 0 / 4 | func_struct_pattern_return_comb, lrm_package_export |  |
| 64 | ref_var | int_var | `struct/order` |  | 4 | 2 | 0 / 4 | foreach_member_update_range, foreach_struct_member_array |  |
| 65 | sys_func_call | sys_func_call | `\|STRING` | golden-only | 4 | 2 | 2 / 2 | bits_of_anonymous_packed_type, BitsOfPackedType |  |
| 66 | var_select | bit_select | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | gen_scope_iface_member_clk_actual, iface_2d_member_elem_select |  |
| 67 | design | design | `\|vpiName` | golden-only | 3 | 2 | 0 / 3 | lrm_config_block, valueless_param_ref_not_a_signal |  |
| 68 | logic_typespec | <null> | `under ref_typespec` | golden-only | 3 | 2 | 1 / 2 | typeparam_relay_name_capture, TypeParamRelayNameCapture |  |
| 69 | parameter | <null> | `under module_inst` | golden-only | 3 | 3 | 3 / 0 | MultiDimParamFuncCall, ParamUnpacked2DDefault, TypeParamRelayNameCapture |  |
| 70 | ref_obj | part_select | `\|vpiFullName` | golden-only | 3 | 2 | 1 / 2 | instance_array_port_split, InstanceArrayActualWhole |  |
| 71 | - | - | `endline` | strict | 2 | 1 | 0 / 2 | yosys_issue_4871_multiline_string |  |
| 72 | - | - | `file` | strict | 2 | 1 | 0 / 2 | packed2d_ips_read |  |
| 73 | ? | ? | `decompile: int_var: (work@genscope_comb_local_thread.gen_rou` |  | 2 | 1 | 0 / 2 | genscope_comb_local_thread |  |
| 74 | ? | ? | `decompile: int_var: (work@genscope_parent_local_inplace_slic` |  | 2 | 1 | 0 / 2 | genscope_parent_local_inplace_slice |  |
| 75 | ? | ? | `decompile: logic_net: (work@genscope_memory_pipe_shift_sync.` |  | 2 | 1 | 0 / 2 | genscope_memory_pipe_shift_sync |  |
| 76 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:2, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem, yosys_issue_6401_union_signed_cast |  |
| 77 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:9, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem, yosys_issue_6401_union_signed_cast |  |
| 78 | ? | ? | `decompile: module_inst: work@ff_reset_loop_named_pattern_cfg` |  | 2 | 1 | 0 / 2 | ff_reset_loop_named_pattern_cfg_index |  |
| 79 | ? | ? | `decompile: module_inst: work@gen_region_bare_always (work@ge` |  | 2 | 1 | 0 / 2 | gen_region_bare_always |  |
| 80 | ? | ? | `decompile: module_inst: work@genscope_packed3d_indexed_parts` |  | 2 | 1 | 0 / 2 | genscope_packed3d_indexed_partsel |  |
| 81 | ? | ? | `decompile: operation: , id:12, line:9:29, endln:9:42 \|vpiPar` |  | 2 | 1 | 0 / 2 | func_const_table_packed_elem_select |  |
| 82 | ? | ? | `decompile: operation: , id:68, line:23:17, endln:23:44 \|vpiP` |  | 2 | 1 | 0 / 2 | func_struct_local_return_comb |  |
| 83 | ? | ? | `decompile: ref_typespec: (my_pkg::aes_mul4), id:49 \|vpiParen` |  | 2 | 1 | 0 / 2 | NestedCallsOfTheSameFunction |  |
| 84 | ? | ? | `decompile: ref_typespec: (prim_cipher_pkg::sbox4_32bit), id:` |  | 2 | 1 | 2 / 0 | Earlgrey_0_1 |  |
| 85 | ? | ? | `decompile: ref_typespec: (work@inst_port_func_call_actual.u_` |  | 2 | 1 | 0 / 2 | inst_port_func_call_actual |  |
| 86 | ? | ? | `decompile: ref_typespec: (work@pow_exponent_self_determined.` |  | 2 | 1 | 0 / 2 | pow_exponent_self_determined |  |
| 87 | array_typespec | <null> | `under struct_typespec` | golden-only | 2 | 1 | 0 / 2 | struct_unpacked_array_member_genvar |  |
| 88 | array_var | <null> | `under module_inst` | golden-only | 2 | 1 | 0 / 2 | mem_decl_attrs |  |
| 89 | array_var | array_var | `\|vpiSize` | golden-only | 2 | 1 | 2 / 0 | SystemCallSize |  |
| 90 | bit_select | array_var | `\|vpiIndex` | golden-only | 2 | 1 | 0 / 2 | genscope_comb_arrays |  |
| 91 | bit_typespec | logic_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | bit_typed_memory_genscope |  |
| 92 | constant | func_call | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | packed_func_formal_elem_width |  |
| 93 | constant | hier_path | `\|vpiDecompile` | golden-only | 2 | 1 | 2 / 0 | GenIfStructParamPartSelect |  |
| 94 | constant | operation | `\|BIN` | golden-only | 2 | 1 | 2 / 0 | ParamSubstituteComplex |  |
| 95 | constant | part_select | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | genscope_unpacked_array_inst_driven_dynread |  |
| 96 | enum_const | enum_const | `\|UINT` | golden-only | 2 | 1 | 0 / 2 | enum_sized_cast_member |  |
| 97 | hier_path | method_func_call | `\|vpiActual` | golden-only | 2 | 1 | 0 / 2 | iface_method_nested_query_call |  |
| 98 | if_else | named_begin | `\|vpiCondition` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_538_labeled_statements |  |
| 99 | int_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | WildcardConcatExtend |  |
| 100 | int_var | <null> | `under assignment` | golden-only | 2 | 1 | 0 / 2 | iface_array_member_nested_elem_field |  |
| 101 | logic_typespec | <null> | `under interface_inst` | golden-only | 2 | 1 | 0 / 2 | iface_port_void_method_member_write |  |
| 102 | logic_typespec | array_typespec | `\|vpiInstance` | golden-only | 2 | 1 | 0 / 2 | func_unpacked_table_arg_bit_accum |  |
| 103 | logic_typespec | array_typespec | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | foreach_comb |  |
| 104 | logic_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | func_upto |  |
| 105 | logic_typespec | logic_typespec | `\|vpiElemTypespec` | golden-only | 2 | 1 | 2 / 0 | LogicTypespec |  |
| 106 | logic_typespec | packed_array_typespec | `struct/order` |  | 2 | 1 | 0 / 2 | typeparam_cast_in_genblock |  |
| 107 | logic_typespec | packed_array_typespec | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | struct_alias_array_pattern |  |
| 108 | module_inst | <null> | `under design` | golden-only | 2 | 1 | 2 / 0 | VarPortUnpackedDim |  |
| 109 | module_inst | module_inst | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | iface_array_elem_member_named_pattern |  |
| 110 | module_inst | module_inst | `\|vpiFullName` | ours-only | 2 | 1 | 0 / 2 | ff_nested_cfg_guard |  |
| 111 | named_begin | named_begin | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | genscope_packed_be |  |
| 112 | operation | <null> | `under cont_assign` | golden-only | 2 | 1 | 2 / 0 | SelectOnConcat |  |
| 113 | operation | <null> | `under logic_var` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_6120_default_assignment_pattern |  |
| 114 | operation | operation | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | lrm_array_reduction_with |  |
| 115 | operation | operation | `\|vpiSize` | golden-only | 2 | 1 | 0 / 2 | pkg_param_cast_width |  |
| 116 | operation | sys_func_call | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | lrm_const_cast |  |
| 117 | packed_array_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | block_local_packed_struct_array_dyn_write |  |
| 118 | param_assign | param_assign | `\|vpiOverriden` | ours-only | 2 | 1 | 0 / 2 | func_param_table_wrapper_override |  |
| 119 | parameter | parameter | `\|vpiSize` | ours-only | 2 | 1 | 0 / 2 | func_unpacked_table_param |  |
| 120 | part_select | bit_select | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | iface_array_slice_actual |  |
| 121 | ref_obj | bit_select | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | arraycells |  |
| 122 | ref_obj | ref_obj | `\|vpiTypespec` | golden-only | 2 | 1 | 0 / 2 | func_struct_return |  |
| 123 | ref_typespec | <null> | `under io_decl` | golden-only | 2 | 1 | 2 / 0 | TfPortSignedImplicit |  |
| 124 | ref_typespec | <null> | `under parameter` | golden-only | 2 | 1 | 2 / 0 | ParamTypespec |  |
| 125 | struct_net | struct_net | `\|vpiNetType` | golden-only | 2 | 1 | 0 / 2 | comb_member_write_genscope_temp |  |
| 126 | struct_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | void_func_call_in_case_arm |  |
| 127 | sys_func_call | constant | `\|vpiArgument` | golden-only | 2 | 1 | 0 / 2 | bits_cfg_struct |  |
| 128 | typespec_member | typespec_member | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | StructRandMember |  |
| 129 | union_var | logic_var | `struct/order` |  | 2 | 1 | 0 / 2 | array_elem_union_member_read |  |
| 130 | unsupported_expr | operation | `\|STRING` | golden-only | 2 | 1 | 0 / 2 | lrm_assign_pattern_lhs |  |
| 131 | unsupported_typespec | logic_typespec | `\|vpiTypedefAlias` | ours-only | 2 | 1 | 0 / 2 | unit_struct_member_pkg_type |  |
| 132 | var_select | constant | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | param_packed_3d_elem_override |  |
| 133 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:55, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined |  |
| 134 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:62, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined |  |
| 135 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:242, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct |  |
| 136 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:326, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct |  |
| 137 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:2, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper |  |
| 138 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:9, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper |  |
| 139 | ? | ? | `decompile: io_decl: (a), id:14, line:12:24, endln:12:25 \|vpi` |  | 1 | 1 | 1 / 0 | PackFunc |  |
| 140 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:134` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope |  |
| 141 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:218` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope |  |
| 142 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:12, file:/ho` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width |  |
| 143 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:5, file:/hom` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width |  |
| 144 | ? | ? | `decompile: module_inst: work@top (work@top), id:182, file:/h` |  | 1 | 1 | 1 / 0 | BitsSelectedPrimaryGenvar |  |
| 145 | ? | ? | `decompile: module_inst: work@top (work@top), id:98, file:/ho` |  | 1 | 1 | 1 / 0 | BitsSelectedPrimaryGenvar |  |
| 146 | ? | ? | `decompile: ref_typespec: (LineT), id:293 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select |  |
| 147 | ? | ? | `decompile: ref_typespec: (LineT), id:377 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select |  |
| 148 | ? | ? | `decompile: ref_typespec: (T), id:249 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem |  |
| 149 | ? | ? | `decompile: ref_typespec: (T), id:333 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem |  |
| 150 | ? | ? | `decompile: ref_typespec: (work@adapter), id:39 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef |  |
| 151 | ? | ? | `decompile: ref_typespec: (work@adapter), id:46 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef |  |
| 152 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:182 ` |  | 1 | 1 | 0 / 1 | const_fold_func |  |
| 153 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:189 ` |  | 1 | 1 | 0 / 1 | const_fold_func |  |
| 154 | ? | ? | `decompile: ref_typespec: (work@dut), id:102 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold |  |
| 155 | ? | ? | `decompile: ref_typespec: (work@dut), id:186 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold |  |
| 156 | ? | ? | `decompile: ref_typespec: (work@dut.IdTable.map_t), id:127 \|v` |  | 1 | 1 | 1 / 0 | ParamUnpacked2DDefault |  |
| 157 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:11 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | lrm_type_operator |  |
| 158 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:4 \|vpiParent: \_t` |  | 1 | 1 | 0 / 1 | lrm_type_operator |  |
| 159 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:149 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr |  |
| 160 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:233 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr |  |
| 161 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:124 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map |  |
| 162 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:131 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map |  |
| 163 | ? | ? | `decompile: ref_typespec: (work@top.o), id:172 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | hier_child_param_read |  |
| 164 | ? | ? | `decompile: ref_typespec: (work@top.o), id:256 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | hier_child_param_read |  |
| 165 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:172 \|vpiPa` |  | 1 | 1 | 1 / 0 | PortActualFuncCall |  |
| 166 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:88 \|vpiPar` |  | 1 | 1 | 1 / 0 | PortActualFuncCall |  |
| 167 | ? | ? | `decompile: ref_typespec: , id:12202 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp |  |
| 168 | ? | ? | `decompile: ref_typespec: , id:12286 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp |  |
| 169 | ? | ? | `decompile: udp_defn: work@dff_udp, id:10, line:3:1, endln:11` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential |  |
| 170 | ? | ? | `decompile: udp_defn: work@dff_udp, id:3, line:3:1, endln:11:` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential |  |
| 171 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:10, line:3:1, endln:1` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational |  |
| 172 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:3, line:3:1, endln:13` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational |  |
| 173 | operation | operation | `\|vpiName` | golden-only | 1 | 1 | 1 / 0 | YosysBigSimEllip |  |
| 174 | ref_obj | part_select | `\|vpiDefName` | ours-only | 1 | 1 | 1 / 0 | InstanceArrayActualWhole |  |
| 175 | ref_typespec | <null> | `under func_call` | golden-only | 1 | 1 | 1 / 0 | MultiDimParamFuncCall |  |
