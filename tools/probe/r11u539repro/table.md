| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | examples | likely Surelog v1.88 cause (pass 510) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under constant` | golden-only | 45 | 24 | 12 / 33 | ArrayVarName, BlackBePipeInt, const_func_case_chain | 8dfd7792f8 getValue re-attaches the declared typespec; UHDM call-evaluation bumps 7f691e1666 / 3d41911b5f (residue of passes 497, 498, 504) |
| 2 | constant | constant | `\|vpiDecompile` | golden-only | 38 | 19 | 14 / 24 | bits_type_param, BlackParrotComplex, CastSize64 | UHDM fold bumps 0b1ede4c74, 54e884d4fe, 58983f2081, f7a202ca43, 66f85be3bb (element / part selects of packed tables now fold); 816fe535c2, aabf9cfdac |
| 3 | constant | constant | `\|vpiSize` | golden-only | 22 | 11 | 16 / 6 | AnonEnumRanged, CastStructMemberSize, ComplexExprSize | b0f4216ada / ad400a0e48 (reduction and ternary widths), f5b4881cad (literal sign), ae342a3504, 5a43a34477; UHDM ExprEval bumps |
| 4 | operation | constant | `\|vpiOpType` | golden-only | 20 | 10 | 2 / 18 | bits_pkg_typedef_alias, func_packed_enum_array_reverse, genvar_param_slice_by_struct_array_member | 816fe535c2 / aabf9cfdac (part-select folds through the declared range), a328d782c4, d63f5cb150 |
| 5 | ref_typespec | ref_typespec | `fullname` | strict | 14 | 7 | 4 / 10 | AssignmentPatternInAssignmentPattern, concat_folded_replication_port_actual, cond_pattern_packed_struct_array_elem |  |
| 6 | constant | ref_obj | `\|vpiDecompile` | golden-only | 12 | 6 | 2 / 10 | array_var_elem_copy_field_write, dyn_packed_row_nonzero_lsb_idx, elem_copy_field_write_alias | 38c8083796 / 2e145855c4 (function-local unpacked arrays keep per-element values) |
| 7 | constant | operation | `\|vpiDecompile` | golden-only | 10 | 5 | 2 / 8 | DivisionOfSize, FuncInModule, genfor_local_unpacked_array_pattern_assign | 60893d3a8d / 1eaac1fb1d (struct-pattern and size-cast folds), 585445e4f3, aa1ec99a45 |
| 8 | int_typespec | int_typespec | `line` | strict | 10 | 5 | 2 / 8 | ArrayExprFuncArg, func_local_2d_unpacked_array, func_local_typedef_unpacked_array |  |
| 9 | logic_net | <null> | `under module_inst` | golden-only | 10 | 5 | 0 / 10 | fill_const_instance_port, func_zero_arg_reads_signal, iface_array_member_dyn_field |  |
| 10 | ref_typespec | <null> | `under operation` | golden-only | 10 | 6 | 8 / 2 | CastAssignmentPattern, iface_struct_field_param_width, NestedFuncSameFormal | pass 509 family (basejump ref_typespec under operation) and 508 UhdmLint |
| 11 | ref_obj | ref_obj | `fullname` | strict | 9 | 5 | 3 / 6 | BitsSelectedMember, genscope_memory_dyn_index, pkg_param_elem_select |  |
| 12 | constant | constant | `endcol` | strict | 8 | 4 | 0 / 8 | func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr |  |
| 13 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | FuncStructVal, ibex_alu, pkg_func_case_return_by_name | 60893d3a8d constant function returning a struct folds (constant re-parented) |
| 14 | constant | operation | `\|vpiSize` | golden-only | 8 | 4 | 2 / 6 | fold_one_bit_op_width, genvar_exprfold_ancestor_shadow, typeparam_cast_bound_type |  |
| 15 | logic_typespec | logic_typespec | `name` | strict | 8 | 4 | 4 / 4 | FuncStruct, packed_typedef_elem_select, pattern_field_param_default |  |
| 16 | logic_typespec | packed_array_typespec | `struct/order` |  | 8 | 4 | 2 / 6 | packed_2d_row_single_index, typeparam_bits_ancestor_member, typeparam_cast_in_genblock |  |
| 17 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu |  |
| 18 | operation | <null> | `under param_assign` | golden-only | 8 | 4 | 2 / 6 | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select |  |
| 19 | constant | constant | `\|INT` | golden-only | 6 | 3 | 0 / 6 | negative_lsb_range_select, paramod_override_inlined_localparam, union_array_elem_member_write |  |
| 20 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | ibex_top, ibex_top_tracing, varsel_flat_alias_elem_write |  |
| 21 | func_call | <null> | `under assignment` | golden-only | 6 | 3 | 0 / 6 | genscope_func_stream_slice_param, genscope_func_typedef_multirange, prim_lfsr_perm |  |
| 22 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 6 | 3 | 4 / 2 | GenBlockSiblingNames, GenerateUnnamed, jeras_tcb_gpio |  |
| 23 | hier_path | hier_path | `\|vpiFullName` | golden-only | 6 | 3 | 0 / 6 | genscope_member_partsel_func_bound, hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel | b38da4281d / 785ff68e66 non-ANSI function locals (hier_path naming) |
| 24 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base |  |
| 25 | io_decl | <null> | `under function` | golden-only | 6 | 3 | 0 / 6 | comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write, tf_formal_member_write_in_branch |  |
| 26 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_nested_case_no_default, stamped_gen_param, struct_param_indexed_member_read |  |
| 27 | operation | operation | `\|vpiSize` | golden-only | 6 | 3 | 0 / 6 | pkg_param_cast_width, typedef_2d_unpacked_elem_select, typedef_unpacked_array_elem_select |  |
| 28 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | enum_funcsized_member_replication, PackedEnumArrayPattern, param_dyn_elem_select |  |
| 29 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | enum_array_unpacked_elem_write, ff_whole_array_reset_varselect_elem_write, unpacked_array_typedef_packed_elem |  |
| 30 | ref_obj | constant | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_struct_array_member_cond_write, iface_genscope_func_method_call, inst_written_array_net_dead_dyn_read | a8a2bbadf2 bit-select of a struct-pattern parameter; 3bf402654a let formals |
| 31 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default |  |
| 32 | ref_typespec | <null> | `under logic_typespec` | golden-only | 6 | 3 | 0 / 6 | packed_typedef_elem_leaf_width, typaram_pav_dims, typedef_chain_dims | 04938d916e "Keep the packed dimension on a type-parameter-typed member" (CompileType.cpp:2108-2183); the typedef rows also 23be5c3ab9 / 6ed19d8064 (bindTypedefs_) |
| 33 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | relayed_typeparam_dependent_default, struct_arrayfield_nested_read, struct_member_typeparam_array |  |
| 34 | bit_select | bit_select | `fullname` | strict | 4 | 2 | 0 / 4 | genscope_struct_array_elem_member_write, iface_member_select_shadowed_by_local |  |
| 35 | constant | bit_select | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | DefaultPatternPackedWords, packed_param_array_elem_if_arm |  |
| 36 | constant | constant | `file` | strict | 4 | 2 | 0 / 4 | genfor_unit_param_bound, packed2d_ips_read |  |
| 37 | constant | func_call | `\|vpiDecompile` | golden-only | 4 | 2 | 0 / 4 | func_local_array, packed_func_formal_elem_width |  |
| 38 | constant | hier_path | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | GenIfStructParamPartSelect, param_struct_field_partsel |  |
| 39 | constant | operation | `\|UINT` | golden-only | 4 | 2 | 2 / 2 | cva6_struct_param_field, StructParamFieldRange |  |
| 40 | hier_path | hier_path | `endcol` | strict | 4 | 2 | 0 / 4 | iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough |  |
| 41 | hier_path | hier_path | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | dyn_elem_member_slice_compound_write, struct_port_array_elem_member_partsel |  |
| 42 | int_typespec | <null> | `under int_typespec` | golden-only | 4 | 2 | 2 / 2 | inside_wildcard_pattern_member, SizeCastParamWildcard |  |
| 43 | logic_net | logic_net | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | ansi_grouped_typedef_port_dims, iface_array_port_elem_member_elem_read |  |
| 44 | logic_typespec | int_typespec | `\|vpiParent` | ours-only | 4 | 2 | 0 / 4 | indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init |  |
| 45 | logic_typespec | logic_typespec | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | pkg_typedef_member_packed_dim, PkgTypedefMemberPackedDim |  |
| 46 | logic_typespec | struct_typespec | `\|vpiPacked` | ours-only | 4 | 2 | 2 / 2 | iface_port_typedef_alias_chain, StructParamPatternChildOverride |  |
| 47 | logic_var | <null> | `under begin` | golden-only | 4 | 2 | 0 / 4 | func_local_read_before_write_loop, genscope_comb_automatic_local |  |
| 48 | module_inst | <null> | `under design` | golden-only | 4 | 2 | 2 / 2 | foreach_typeparam_packed_array_elems, VarPortUnpackedDim |  |
| 49 | module_inst | <null> | `under module_inst` | golden-only | 4 | 2 | 0 / 4 | typaram_struct_array_elem_read, typaram_struct_array_pattern_write |  |
| 50 | module_inst | module_inst | `\|vpiLocalParam` | ours-only | 4 | 2 | 0 / 4 | ff_dead_both_branches, ff_dead_guarded_reset |  |
| 51 | module_inst | module_inst | `\|vpiSize` | ours-only | 4 | 2 | 2 / 2 | local_param_shadows_import, LocalParamShadowsImport |  |
| 52 | operation | constant | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | StructPatternParamBitSelect, unsized_literal_concat_width |  |
| 53 | package | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | hex_literal_wildcard_digits, paramod_struct_default_array_fill |  |
| 54 | packed_array_typespec | struct_typespec | `\|vpiRange` | golden-only | 4 | 2 | 0 / 4 | packed_array_struct, packed_struct_array_fifo |  |
| 55 | parameter | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | unit_param_unpacked_port_dim, unit_scope_param_slice |  |
| 56 | port | hier_path | `depth` | strict | 4 | 2 | 2 / 2 | ClogOfParamOfInstanceInitializedByStructMember, ClogParam |  |
| 57 | ref_obj | operation | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | positional_concat_port_actual, PositionalConcatPort |  |
| 58 | ref_obj | ref_obj | `col` | strict | 4 | 2 | 2 / 2 | GenerateElseBlockNestedIf, iface_inst_port_from_iface_port_member |  |
| 59 | ref_typespec | <null> | `under ref_obj` | golden-only | 4 | 2 | 0 / 4 | func_struct_pattern_return_comb, lrm_package_export |  |
| 60 | ref_var | int_var | `struct/order` |  | 4 | 2 | 0 / 4 | foreach_member_update_range, foreach_struct_member_array |  |
| 61 | struct_typespec | struct_typespec | `endcol` | strict | 4 | 2 | 0 / 4 | array2d_row_default_elem_write, iface_member_named_pattern_width |  |
| 62 | struct_typespec | struct_typespec | `line` | strict | 4 | 2 | 0 / 4 | func_formal_elem_member_dyn_read, tf_formal_array_elem_select |  |
| 63 | sys_func_call | constant | `\|vpiArgument` | golden-only | 4 | 2 | 0 / 4 | bits_cfg_struct, typedef_bits_child_port_actual |  |
| 64 | sys_func_call | sys_func_call | `\|STRING` | golden-only | 4 | 2 | 2 / 2 | bits_of_anonymous_packed_type, BitsOfPackedType |  |
| 65 | type_parameter | parameter | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | param_port_bare_type, ParamPortBareType |  |
| 66 | var_select | var_select | `endcol` | strict | 4 | 2 | 2 / 2 | PackedTableFlatSelect, pkg_table_flat_multi_index |  |
| 67 | design | design | `\|vpiName` | golden-only | 3 | 2 | 0 / 3 | lrm_config_block, valueless_param_ref_not_a_signal |  |
| 68 | ? | ? | `decompile: int_var: (work@genscope_comb_local_thread.gen_rou` |  | 2 | 1 | 0 / 2 | genscope_comb_local_thread |  |
| 69 | ? | ? | `decompile: int_var: (work@genscope_parent_local_inplace_slic` |  | 2 | 1 | 0 / 2 | genscope_parent_local_inplace_slice |  |
| 70 | ? | ? | `decompile: logic_net: (work@genscope_memory_byte_enable_writ` |  | 2 | 1 | 0 / 2 | genscope_memory_byte_enable_write |  |
| 71 | ? | ? | `decompile: logic_net: (work@genscope_memory_pipe_shift_sync.` |  | 2 | 1 | 0 / 2 | genscope_memory_pipe_shift_sync |  |
| 72 | ? | ? | `decompile: logic_net: (work@genscope_reg_decl_init.genblk2.g` |  | 2 | 1 | 0 / 2 | genscope_reg_decl_init |  |
| 73 | ? | ? | `decompile: logic_net: (work@genscope_two_procs_same_reg.genb` |  | 2 | 1 | 0 / 2 | genscope_two_procs_same_reg |  |
| 74 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:2, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem, yosys_issue_6401_union_signed_cast |  |
| 75 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:9, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem, yosys_issue_6401_union_signed_cast |  |
| 76 | ? | ? | `decompile: module_inst: work@ff_reset_loop_named_pattern_cfg` |  | 2 | 1 | 0 / 2 | ff_reset_loop_named_pattern_cfg_index |  |
| 77 | ? | ? | `decompile: module_inst: work@gen_region_bare_always (work@ge` |  | 2 | 1 | 0 / 2 | gen_region_bare_always |  |
| 78 | ? | ? | `decompile: module_inst: work@genscope_packed3d_indexed_parts` |  | 2 | 1 | 0 / 2 | genscope_packed3d_indexed_partsel |  |
| 79 | ? | ? | `decompile: operation: , id:12, line:9:29, endln:9:42 \|vpiPar` |  | 2 | 1 | 0 / 2 | func_const_table_packed_elem_select |  |
| 80 | ? | ? | `decompile: operation: , id:68, line:23:17, endln:23:44 \|vpiP` |  | 2 | 1 | 0 / 2 | func_struct_local_return_comb |  |
| 81 | ? | ? | `decompile: ref_typespec: (my_pkg::aes_mul4), id:49 \|vpiParen` |  | 2 | 1 | 0 / 2 | NestedCallsOfTheSameFunction |  |
| 82 | ? | ? | `decompile: ref_typespec: (prim_cipher_pkg::sbox4_32bit), id:` |  | 2 | 1 | 2 / 0 | Earlgrey_0_1 |  |
| 83 | ? | ? | `decompile: ref_typespec: (work@inst_port_func_call_actual.u_` |  | 2 | 1 | 0 / 2 | inst_port_func_call_actual |  |
| 84 | ? | ? | `decompile: ref_typespec: (work@pow_exponent_self_determined.` |  | 2 | 1 | 0 / 2 | pow_exponent_self_determined |  |
| 85 | array_typespec | <null> | `under struct_typespec` | golden-only | 2 | 1 | 0 / 2 | struct_unpacked_array_member_genvar |  |
| 86 | array_var | array_var | `\|vpiSize` | golden-only | 2 | 1 | 2 / 0 | SystemCallSize |  |
| 87 | attribute | attribute | `endline` | strict | 2 | 1 | 0 / 2 | yosys_issue_4871_multiline_string |  |
| 88 | begin | begin | `fullname` | strict | 2 | 1 | 0 / 2 | ibex_prefetch_buffer |  |
| 89 | bit_select | array_var | `\|vpiIndex` | golden-only | 2 | 1 | 0 / 2 | genscope_comb_arrays |  |
| 90 | bit_select | bit_select | `col` | strict | 2 | 1 | 0 / 2 | param_unpacked_array_elem_bound |  |
| 91 | bit_typespec | logic_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | bit_typed_memory_genscope |  |
| 92 | constant | operation | `\|BIN` | golden-only | 2 | 1 | 2 / 0 | ParamSubstituteComplex |  |
| 93 | constant | part_select | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | genscope_unpacked_array_inst_driven_dynread |  |
| 94 | func_call | constant | `type` | strict | 2 | 1 | 0 / 2 | func_casez_wildcard_items |  |
| 95 | function | <null> | `under package` | golden-only | 2 | 1 | 0 / 2 | ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor |  |
| 96 | gen_scope_array | gen_scope_array | `line` | strict | 2 | 1 | 2 / 0 | IfGen3 |  |
| 97 | hier_path | method_func_call | `\|vpiActual` | golden-only | 2 | 1 | 0 / 2 | iface_method_nested_query_call |  |
| 98 | if_else | named_begin | `\|vpiCondition` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_538_labeled_statements |  |
| 99 | indexed_part_select | indexed_part_select | `col` | strict | 2 | 1 | 0 / 2 | packed_dim_index_is_part_select |  |
| 100 | indexed_part_select | indexed_part_select | `fullname` | strict | 2 | 1 | 2 / 0 | PackedTableRangeTail |  |
| 101 | int_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | WildcardConcatExtend |  |
| 102 | int_var | <null> | `under assignment` | golden-only | 2 | 1 | 0 / 2 | iface_array_member_nested_elem_field |  |
| 103 | integer_typespec | integer_typespec | `line` | strict | 2 | 1 | 2 / 0 | EvalFunc |  |
| 104 | logic_net | gate | `depth` | strict | 2 | 1 | 0 / 2 | lrm_tristate_gates |  |
| 105 | logic_net | logic_net | `line` | strict | 2 | 1 | 2 / 0 | MacroNoArgsParenText |  |
| 106 | logic_net | logic_net | `\|vpiNetType` | ours-only | 2 | 1 | 0 / 2 | lrm_unit_scope |  |
| 107 | logic_typespec | <null> | `under interface_inst` | golden-only | 2 | 1 | 0 / 2 | iface_port_void_method_member_write |  |
| 108 | logic_typespec | array_typespec | `\|vpiInstance` | golden-only | 2 | 1 | 0 / 2 | func_unpacked_table_arg_bit_accum |  |
| 109 | logic_typespec | array_typespec | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | foreach_comb |  |
| 110 | logic_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | func_upto |  |
| 111 | logic_typespec | int_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | param_default_pattern_packed_words |  |
| 112 | logic_typespec | logic_typespec | `\|vpiElemTypespec` | golden-only | 2 | 1 | 2 / 0 | LogicTypespec |  |
| 113 | logic_typespec | packed_array_typespec | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | struct_alias_array_pattern |  |
| 114 | module_inst | module_inst | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | iface_array_elem_member_named_pattern |  |
| 115 | module_inst | module_inst | `\|vpiFullName` | ours-only | 2 | 1 | 0 / 2 | ff_nested_cfg_guard |  |
| 116 | module_inst | module_inst | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | instance_array_port_slice |  |
| 117 | module_inst | module_inst | `\|vpiNetType` | golden-only | 2 | 1 | 0 / 2 | packed_struct_array_member_read |  |
| 118 | named_begin | named_begin | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | genscope_fifo_dyn_write |  |
| 119 | named_begin | named_begin | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | genscope_packed_be |  |
| 120 | named_begin | named_begin | `\|vpiOpType` | ours-only | 2 | 1 | 0 / 2 | unpacked_elem_packed_row_select |  |
| 121 | operation | <null> | `under cont_assign` | golden-only | 2 | 1 | 2 / 0 | SelectOnConcat |  |
| 122 | operation | <null> | `under logic_var` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_6120_default_assignment_pattern |  |
| 123 | operation | operation | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | lrm_array_reduction_with |  |
| 124 | packed_array_typespec | packed_array_typespec | `endcol` | strict | 2 | 1 | 0 / 2 | packed_struct_array_row_select_single_outer |  |
| 125 | packed_array_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | block_local_packed_struct_array_dyn_write |  |
| 126 | packed_array_var | struct_var | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | iface_port_member_elem_write |  |
| 127 | param_assign | param_assign | `\|vpiOverriden` | ours-only | 2 | 1 | 0 / 2 | func_param_table_wrapper_override |  |
| 128 | parameter | <null> | `under module_inst` | golden-only | 2 | 2 | 2 / 0 | MultiDimParamFuncCall, ParamUnpacked2DDefault |  |
| 129 | parameter | parameter | `\|vpiSize` | ours-only | 2 | 1 | 0 / 2 | func_unpacked_table_param |  |
| 130 | part_select | part_select | `fullname` | strict | 2 | 1 | 0 / 2 | inst_arr_dyn_read |  |
| 131 | ref_obj | constant | `\|vpiParent` | golden-only | 2 | 1 | 2 / 0 | StreamSliceParam |  |
| 132 | ref_obj | ref_obj | `\|vpiTypespec` | golden-only | 2 | 1 | 0 / 2 | func_struct_return |  |
| 133 | ref_typespec | <null> | `under io_decl` | golden-only | 2 | 1 | 2 / 0 | TfPortSignedImplicit |  |
| 134 | ref_typespec | <null> | `under parameter` | golden-only | 2 | 1 | 2 / 0 | ParamTypespec |  |
| 135 | struct_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | void_func_call_in_case_arm |  |
| 136 | union_var | logic_var | `struct/order` |  | 2 | 1 | 0 / 2 | array_elem_union_member_read |  |
| 137 | unsupported_expr | operation | `\|STRING` | golden-only | 2 | 1 | 0 / 2 | lrm_assign_pattern_lhs |  |
| 138 | unsupported_typespec | logic_typespec | `\|vpiTypedefAlias` | ours-only | 2 | 1 | 0 / 2 | unit_struct_member_pkg_type |  |
| 139 | var_select | constant | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | param_packed_3d_elem_override |  |
| 140 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:55, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined |  |
| 141 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:62, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined |  |
| 142 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:240, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct |  |
| 143 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:324, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct |  |
| 144 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:2, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper |  |
| 145 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:9, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper |  |
| 146 | ? | ? | `decompile: io_decl: (a), id:14, line:12:24, endln:12:25 \|vpi` |  | 1 | 1 | 1 / 0 | PackFunc |  |
| 147 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:134` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope |  |
| 148 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:218` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope |  |
| 149 | ? | ? | `decompile: module_inst: work@intf (work@intf), id:11, file:/` |  | 1 | 1 | 0 / 1 | typeparam_default_twin_inst |  |
| 150 | ? | ? | `decompile: module_inst: work@intf (work@intf), id:4, file:/h` |  | 1 | 1 | 0 / 1 | typeparam_default_twin_inst |  |
| 151 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:12, file:/ho` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width |  |
| 152 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:5, file:/hom` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width |  |
| 153 | ? | ? | `decompile: module_inst: work@top (work@top), id:182, file:/h` |  | 1 | 1 | 1 / 0 | BitsSelectedPrimaryGenvar |  |
| 154 | ? | ? | `decompile: module_inst: work@top (work@top), id:98, file:/ho` |  | 1 | 1 | 1 / 0 | BitsSelectedPrimaryGenvar |  |
| 155 | ? | ? | `decompile: ref_typespec: (LineT), id:293 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select |  |
| 156 | ? | ? | `decompile: ref_typespec: (LineT), id:377 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select |  |
| 157 | ? | ? | `decompile: ref_typespec: (T), id:249 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem |  |
| 158 | ? | ? | `decompile: ref_typespec: (T), id:333 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem |  |
| 159 | ? | ? | `decompile: ref_typespec: (work@adapter), id:39 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef |  |
| 160 | ? | ? | `decompile: ref_typespec: (work@adapter), id:46 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef |  |
| 161 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:182 ` |  | 1 | 1 | 0 / 1 | const_fold_func |  |
| 162 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:189 ` |  | 1 | 1 | 0 / 1 | const_fold_func |  |
| 163 | ? | ? | `decompile: ref_typespec: (work@dut), id:102 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold |  |
| 164 | ? | ? | `decompile: ref_typespec: (work@dut), id:186 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold |  |
| 165 | ? | ? | `decompile: ref_typespec: (work@dut.IdTable.map_t), id:135 \|v` |  | 1 | 1 | 1 / 0 | ParamUnpacked2DDefault |  |
| 166 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:11 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | lrm_type_operator |  |
| 167 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:4 \|vpiParent: \_t` |  | 1 | 1 | 0 / 1 | lrm_type_operator |  |
| 168 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:149 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr |  |
| 169 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:233 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr |  |
| 170 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:132 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map |  |
| 171 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:139 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map |  |
| 172 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:172 \|vpiPa` |  | 1 | 1 | 1 / 0 | PortActualFuncCall |  |
| 173 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:88 \|vpiPar` |  | 1 | 1 | 1 / 0 | PortActualFuncCall |  |
| 174 | ? | ? | `decompile: ref_typespec: , id:12202 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp |  |
| 175 | ? | ? | `decompile: ref_typespec: , id:12286 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp |  |
| 176 | ? | ? | `decompile: udp_defn: work@dff_udp, id:10, line:3:1, endln:11` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential |  |
| 177 | ? | ? | `decompile: udp_defn: work@dff_udp, id:3, line:3:1, endln:11:` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential |  |
| 178 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:10, line:3:1, endln:1` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational |  |
| 179 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:3, line:3:1, endln:13` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational |  |
| 180 | operation | operation | `\|vpiName` | golden-only | 1 | 1 | 1 / 0 | YosysBigSimEllip |  |
| 181 | ref_obj | ref_obj | `depth` | strict | 1 | 1 | 1 / 0 | LetFormalSubst |  |
| 182 | ref_typespec | <null> | `under func_call` | golden-only | 1 | 1 | 1 / 0 | MultiDimParamFuncCall |  |
