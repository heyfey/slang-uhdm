# r11u545 census: first divergence of every not-equal Surelog-suite and uhdm2rtlil row at HEAD 59c40ae70 (control /tmp/int542)

Every CMP_NOTEQUAL and STRICT_NOTEQUAL row of the control csvs (fenced names dropped by word boundary inside the script, never printed), compared with the control's own databases: uhdm-cmp golden vs ours for CMP_NOTEQUAL (LHS = golden, Surelog v1.88), tools/uhdm-strictcmp for STRICT_NOTEQUAL. Script: census545.py (pass 539's census510.py plus the raw cmp text saved under raw/); reparse.py reduces the 'LHS: <null>' form (an object only ours has) to <null> / kind / under parent / ours-only.

Scope split by the master: pass 545 takes ranks 1, 2, 4, 5, 6, 7, 14, 15, 41, 43 (constant-value heads); pass 546 ranks 3, 8, 9, 12, 13, 19, 20, 32, 34, 36 (placement heads); ranks 16-18, 23, 29, 33 move with passes 541/543/544.

rows: 613 ({'CMP_NOTEQUAL': 521, 'STRICT_NOTEQUAL': 92}); heads: 150

| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | rows (stage:test/mode) |
|---|---|---|---|---|---|---|---|---|
| 1 | constant | constant | `\|vpiDecompile` | golden-only | 36 | 18 | 12 / 24 | u:bits_type_param/d, u:bits_type_param/t, s:BlackParrotComplex/d, s:BlackParrotComplex/t, s:CastSize64/d, s:CastSize64/t, u:func_formal_struct_field_select_rmw/d, u:func_formal_struct_field_select_rmw/t, u:func_local_dyn_indexed_partsel_write/d, u:func_local_dyn_indexed_partsel_write/t, u:func_local_packed2d_outer_partselect/d, u:func_local_packed2d_outer_partselect/t, u:genscope_cond_fold_runtime_arm/d, u:genscope_cond_fold_runtime_arm/t, u:genscope_param_table/d, u:genscope_param_table/t, u:iface_member_packed_elem_select/d, u:iface_member_packed_elem_select/t, u:negative_lsb_range_select/d, u:negative_lsb_range_select/t, u:param_array_wildcard/d, u:param_array_wildcard/t, s:PartSelectDeclRange/d, s:PartSelectDeclRange/t, u:reordered_pattern_param_override/d, u:reordered_pattern_param_override/t, s:Rggen/d, s:Rggen/t, s:Scr1SvTests/d, s:Scr1SvTests/t, u:typeparam_port_bits_localparam/d, u:typeparam_port_bits_localparam/t, s:TypeParamPortBits/d, s:TypeParamPortBits/t, u:yosys_issue_6406_sv_casts/d, u:yosys_issue_6406_sv_casts/t |
| 2 | constant | constant | `\|vpiSize` | golden-only | 22 | 11 | 16 / 6 | s:AnonEnumRanged/d, s:AnonEnumRanged/t, s:CastStructMemberSize/d, s:CastStructMemberSize/t, s:ComplexExprSize/d, s:ComplexExprSize/t, s:CompoundAssignRhsAlias/d, s:CompoundAssignRhsAlias/t, u:ibex_cs_registers/d, u:ibex_cs_registers/t, u:param_packed_2d_elem_select_int_typespec/d, u:param_packed_2d_elem_select_int_typespec/t, s:ParamDefaultRefsComplexOverride/d, s:ParamDefaultRefsComplexOverride/t, s:ParamUnsignedLiteralSignext/d, s:ParamUnsignedLiteralSignext/t, s:RealLiteralSeparators/d, s:RealLiteralSeparators/t, u:struct_array_param_pattern/d, u:struct_array_param_pattern/t, s:WildcardCastFold/d, s:WildcardCastFold/t |
| 3 | ref_typespec | <null> | `under constant` | golden-only | 22 | 11 | 10 / 12 | s:BlackBePipeInt/d, s:BlackBePipeInt/t, u:const_func_case_chain/d, u:const_func_case_chain/t, u:func_port_implied_dir/d, u:func_port_implied_dir/t, s:GenForIfaceLocalparamNestedGen/d, s:GenForIfaceLocalparamNestedGen/t, s:GenForStructParamBound/d, s:GenForStructParamBound/t, u:genloop_inst_no_override_pkg_param_child/d, u:genloop_inst_no_override_pkg_param_child/t, u:ibex_tracer/d, u:ibex_tracer/t, u:param_shadows_wildcard_import/d, u:param_shadows_wildcard_import/t, u:PkgParamAsFunctionArg/d, u:PkgParamAsFunctionArg/t, s:StructParamFuncBodyFieldCompare/d, s:StructParamFuncBodyFieldCompare/t, s:StructParamPatternInitCast/d, s:StructParamPatternInitCast/t |
| 4 | operation | constant | `\|vpiOpType` | golden-only | 20 | 10 | 2 / 18 | u:bits_pkg_typedef_alias/d, u:bits_pkg_typedef_alias/t, u:func_packed_enum_array_reverse/d, u:func_packed_enum_array_reverse/t, u:genvar_param_slice_by_struct_array_member/d, u:genvar_param_slice_by_struct_array_member/t, s:OverriddenTableSelect/d, s:OverriddenTableSelect/t, u:param_genscope_localparam_elem_override/d, u:param_genscope_localparam_elem_override/t, u:partsel_param_bound/d, u:partsel_param_bound/t, u:pkg_class_only/d, u:pkg_class_only/t, u:struct_member_elem_writes_update_range/d, u:struct_member_elem_writes_update_range/t, u:typaram_enum_port_two_statetypes/d, u:typaram_enum_port_two_statetypes/t, u:typeparam_relay_member_range/d, u:typeparam_relay_member_range/t |
| 5 | constant | operation | `\|vpiDecompile` | golden-only | 12 | 6 | 2 / 10 | u:DivisionOfSize/d, u:DivisionOfSize/t, s:FuncInModule/d, s:FuncInModule/t, u:genfor_local_unpacked_array_pattern_assign/d, u:genfor_local_unpacked_array_pattern_assign/t, u:ibex_dummy_instr/d, u:ibex_dummy_instr/t, u:ibex_if_stage/d, u:ibex_if_stage/t, u:real_param_condition/d, u:real_param_condition/t |
| 6 | constant | func_call | `\|vpiDecompile` | golden-only | 10 | 5 | 2 / 8 | u:func_local_array/d, u:func_local_array/t, u:packed_func_formal_elem_width/d, u:packed_func_formal_elem_width/t, u:pkg_struct_param_const_function/d, u:pkg_struct_param_const_function/t, u:pkg_struct_param_default_const_function/d, u:pkg_struct_param_default_const_function/t, s:StructParamConstFunction/d, s:StructParamConstFunction/t |
| 7 | constant | ref_obj | `\|vpiDecompile` | golden-only | 10 | 5 | 0 / 10 | u:array_var_elem_copy_field_write/d, u:array_var_elem_copy_field_write/t, u:dyn_packed_row_nonzero_lsb_idx/d, u:dyn_packed_row_nonzero_lsb_idx/t, u:elem_copy_field_write_alias/d, u:elem_copy_field_write_alias/t, u:packed_struct_array_inner_range_slice/d, u:packed_struct_array_inner_range_slice/t, u:yosys_issue_4318_package_param_cross_ref/d, u:yosys_issue_4318_package_param_cross_ref/t |
| 8 | logic_net | <null> | `under module_inst` | golden-only | 10 | 5 | 0 / 10 | u:fill_const_instance_port/d, u:fill_const_instance_port/t, u:func_zero_arg_reads_signal/d, u:func_zero_arg_reads_signal/t, u:iface_array_member_dyn_field/d, u:iface_array_member_dyn_field/t, u:iface_port_typedef_func_local_member/d, u:iface_port_typedef_func_local_member/t, u:net_whole_assign_genscope_inst/d, u:net_whole_assign_genscope_inst/t |
| 9 | ref_typespec | <null> | `under operation` | golden-only | 10 | 6 | 8 / 2 | s:CastAssignmentPattern/d, s:CastAssignmentPattern/t, u:iface_struct_field_param_width/d, u:iface_struct_field_param_width/t, s:NestedFuncSameFormal/d, s:NestedFuncSameFormal/t, s:NoParamSubs/t, s:ParamNoSubst/t, s:Tnoc/d, s:Tnoc/t |
| 10 | ref_typespec | ref_typespec | `fullname` | strict | 10 | 5 | 2 / 8 | s:AssignmentPatternInAssignmentPattern/d, s:AssignmentPatternInAssignmentPattern/t, u:concat_folded_replication_port_actual/d, u:concat_folded_replication_port_actual/t, u:cond_pattern_packed_struct_array_elem/d, u:cond_pattern_packed_struct_array_elem/t, u:typaram_typedef_2d/d, u:typaram_typedef_2d/t, u:typeparam_cast_port_actual/d, u:typeparam_cast_port_actual/t |
| 11 | ref_obj | ref_obj | `fullname` | strict | 9 | 5 | 3 / 6 | s:BitsSelectedMember/d, u:genscope_memory_dyn_index/d, u:genscope_memory_dyn_index/t, u:pkg_param_elem_select/d, u:pkg_param_elem_select/t, u:typeparam_relay_name_capture/d, u:typeparam_relay_name_capture/t, s:TypeParamRelayNameCapture/d, s:TypeParamRelayNameCapture/t |
| 12 | <null> | logic_net | `under gen_scope` | ours-only | 8 | 4 | 0 / 8 | u:genscope_memory_byte_enable_write/d, u:genscope_memory_byte_enable_write/t, u:genscope_memory_pipe_shift_sync/d, u:genscope_memory_pipe_shift_sync/t, u:genscope_reg_decl_init/d, u:genscope_reg_decl_init/t, u:genscope_two_procs_same_reg/d, u:genscope_two_procs_same_reg/t |
| 13 | <null> | ref_typespec | `under constant` | ours-only | 8 | 4 | 2 / 6 | u:bits_of_local_typedef/d, u:bits_of_local_typedef/t, s:Earlgrey_0_1/d, s:Earlgrey_0_1/t, u:ibex_pmp/d, u:ibex_pmp/t, u:param_unit_narrow_fold/d, u:param_unit_narrow_fold/t |
| 14 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | s:FuncStructVal/d, s:FuncStructVal/t, u:ibex_alu/d, u:ibex_alu/t, u:ibex_ex_block/d, u:ibex_ex_block/t, s:TimeLiteralScaling/d, s:TimeLiteralScaling/t |
| 15 | constant | operation | `\|vpiSize` | golden-only | 8 | 4 | 2 / 6 | u:fold_one_bit_op_width/d, u:fold_one_bit_op_width/t, u:genvar_exprfold_ancestor_shadow/d, u:genvar_exprfold_ancestor_shadow/t, u:typeparam_cast_bound_type/d, u:typeparam_cast_bound_type/t, s:TypeParamCastBoundType/d, s:TypeParamCastBoundType/t |
| 16 | logic_typespec | logic_typespec | `name` | strict | 8 | 4 | 4 / 4 | s:FuncStruct/d, s:FuncStruct/t, u:packed_typedef_elem_select/d, u:packed_typedef_elem_select/t, u:pattern_field_param_default/d, u:pattern_field_param_default/t, s:PatternFieldParamDefault/d, s:PatternFieldParamDefault/t |
| 17 | logic_typespec | packed_array_typespec | `struct/order` |  | 8 | 4 | 2 / 6 | u:packed_2d_row_single_index/d, u:packed_2d_row_single_index/t, u:typeparam_bits_ancestor_member/d, u:typeparam_bits_ancestor_member/t, u:typeparam_cast_in_genblock/d, u:typeparam_cast_in_genblock/t, s:TypeParamBitsBoundType/d, s:TypeParamBitsBoundType/t |
| 18 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | u:rp32_r5p_alu/d, u:rp32_r5p_alu/t, u:rp32_r5p_bru/d, u:rp32_r5p_bru/t, u:rp32_r5p_mdu/d, u:rp32_r5p_mdu/t, u:rp32_r5p_wbu/d, u:rp32_r5p_wbu/t |
| 19 | <null> | ref_typespec | `under logic_typespec` | ours-only | 7 | 4 | 1 / 6 | u:iface_array_member_logic_elem/d, u:iface_array_member_logic_elem/t, u:param_2d_unpacked_default_map/d, u:param_2d_unpacked_default_map/t, s:ParamUnpacked2DDefault/d, u:typedef_packed_alias_elem_dyn_row_select/d, u:typedef_packed_alias_elem_dyn_row_select/t |
| 20 | <null> | ref_typespec | `under ref_obj` | ours-only | 6 | 3 | 2 / 4 | u:inst_port_func_call_actual/d, u:inst_port_func_call_actual/t, s:PortActualFuncCall/d, s:PortActualFuncCall/t, u:pow_exponent_self_determined/d, u:pow_exponent_self_determined/t |
| 21 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | u:ibex_top/d, u:ibex_top/t, u:ibex_top_tracing/d, u:ibex_top_tracing/t, u:varsel_flat_alias_elem_write/d, u:varsel_flat_alias_elem_write/t |
| 22 | func_call | <null> | `under assignment` | golden-only | 6 | 3 | 0 / 6 | u:genscope_func_stream_slice_param/d, u:genscope_func_stream_slice_param/t, u:genscope_func_typedef_multirange/d, u:genscope_func_typedef_multirange/t, u:prim_lfsr_perm/d, u:prim_lfsr_perm/t |
| 23 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 6 | 3 | 4 / 2 | s:GenBlockSiblingNames/d, s:GenBlockSiblingNames/t, s:GenerateUnnamed/d, s:GenerateUnnamed/t, u:jeras_tcb_gpio/d, u:jeras_tcb_gpio/t |
| 24 | hier_path | hier_path | `\|vpiFullName` | golden-only | 6 | 3 | 0 / 6 | u:genscope_member_partsel_func_bound/d, u:genscope_member_partsel_func_bound/t, u:hierpath_packed_elem_field_partsel/d, u:hierpath_packed_elem_field_partsel/t, u:iface_array_elem_member_partsel/d, u:iface_array_elem_member_partsel/t |
| 25 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | u:genloop_share_array_word_slice_writes/d, u:genloop_share_array_word_slice_writes/t, u:genloop_two_ff_halves_unpacked_elem/d, u:genloop_two_ff_halves_unpacked_elem/t, u:genscope_select_write_scoped_base/d, u:genscope_select_write_scoped_base/t |
| 26 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | u:func_nested_case_no_default/d, u:func_nested_case_no_default/t, u:stamped_gen_param/d, u:stamped_gen_param/t, u:struct_param_indexed_member_read/d, u:struct_param_indexed_member_read/t |
| 27 | operation | operation | `\|vpiSize` | golden-only | 6 | 3 | 0 / 6 | u:pkg_param_cast_width/d, u:pkg_param_cast_width/t, u:typedef_2d_unpacked_elem_select/d, u:typedef_2d_unpacked_elem_select/t, u:typedef_unpacked_array_elem_select/d, u:typedef_unpacked_array_elem_select/t |
| 28 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | u:enum_funcsized_member_replication/d, u:enum_funcsized_member_replication/t, s:PackedEnumArrayPattern/d, s:PackedEnumArrayPattern/t, u:param_dyn_elem_select/d, u:param_dyn_elem_select/t |
| 29 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | u:enum_array_unpacked_elem_write/d, u:enum_array_unpacked_elem_write/t, u:ff_whole_array_reset_varselect_elem_write/d, u:ff_whole_array_reset_varselect_elem_write/t, u:unpacked_array_typedef_packed_elem/d, u:unpacked_array_typedef_packed_elem/t |
| 30 | ref_obj | constant | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | u:func_struct_array_member_cond_write/d, u:func_struct_array_member_cond_write/t, u:iface_genscope_func_method_call/d, u:iface_genscope_func_method_call/t, u:inst_written_array_net_dead_dyn_read/d, u:inst_written_array_net_dead_dyn_read/t |
| 31 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | u:array2d_enum_struct_row_default/d, u:array2d_enum_struct_row_default/t, u:array_default_struct_enum_member/d, u:array_default_struct_enum_member/t, u:array_elem_field_write_whole_default/d, u:array_elem_field_write_whole_default/t |
| 32 | ref_typespec | <null> | `under logic_typespec` | golden-only | 6 | 3 | 0 / 6 | u:packed_typedef_elem_leaf_width/d, u:packed_typedef_elem_leaf_width/t, u:typaram_pav_dims/d, u:typaram_pav_dims/t, u:typedef_chain_dims/d, u:typedef_chain_dims/t |
| 33 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | u:relayed_typeparam_dependent_default/d, u:relayed_typeparam_dependent_default/t, u:struct_arrayfield_nested_read/d, u:struct_arrayfield_nested_read/t, u:struct_member_typeparam_array/d, u:struct_member_typeparam_array/t |
| 34 | <null> | int_var | `under assignment` | ours-only | 4 | 2 | 0 / 4 | u:genscope_comb_local_thread/d, u:genscope_comb_local_thread/t, u:genscope_parent_local_inplace_slice/d, u:genscope_parent_local_inplace_slice/t |
| 35 | <null> | module_inst | `under design` | ours-only | 4 | 2 | 0 / 4 | u:typeparam_struct_member_width/d, u:typeparam_struct_member_width/t, u:yosys_issue_6401_union_signed_cast/d, u:yosys_issue_6401_union_signed_cast/t |
| 36 | <null> | ref_typespec | `under func_call` | ours-only | 4 | 2 | 0 / 4 | u:const_fold_func/d, u:const_fold_func/t, u:NestedCallsOfTheSameFunction/d, u:NestedCallsOfTheSameFunction/t |
| 37 | <null> | udp_defn | `under design` | ours-only | 4 | 2 | 0 / 4 | u:lrm_udp_combinational/d, u:lrm_udp_combinational/t, u:lrm_udp_sequential/d, u:lrm_udp_sequential/t |
| 38 | bit_select | bit_select | `fullname` | strict | 4 | 2 | 0 / 4 | u:genscope_struct_array_elem_member_write/d, u:genscope_struct_array_elem_member_write/t, u:iface_member_select_shadowed_by_local/d, u:iface_member_select_shadowed_by_local/t |
| 39 | constant | bit_select | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | s:DefaultPatternPackedWords/d, s:DefaultPatternPackedWords/t, u:packed_param_array_elem_if_arm/d, u:packed_param_array_elem_if_arm/t |
| 40 | constant | constant | `file` | strict | 4 | 2 | 0 / 4 | u:genfor_unit_param_bound/d, u:genfor_unit_param_bound/t, u:packed2d_ips_read/d, u:packed2d_ips_read/t |
| 41 | constant | constant | `\|INT` | golden-only | 4 | 2 | 0 / 4 | u:paramod_override_inlined_localparam/d, u:paramod_override_inlined_localparam/t, u:union_array_elem_member_write/d, u:union_array_elem_member_write/t |
| 42 | constant | hier_path | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | s:GenIfStructParamPartSelect/d, s:GenIfStructParamPartSelect/t, u:param_struct_field_partsel/d, u:param_struct_field_partsel/t |
| 43 | constant | operation | `\|UINT` | golden-only | 4 | 2 | 2 / 2 | u:cva6_struct_param_field/d, u:cva6_struct_param_field/t, s:StructParamFieldRange/d, s:StructParamFieldRange/t |
| 44 | hier_path | hier_path | `endcol` | strict | 4 | 2 | 0 / 4 | u:iface_array_elem_member_elem_write/d, u:iface_array_elem_member_elem_write/t, u:iface_array_of_one_port_passthrough/d, u:iface_array_of_one_port_passthrough/t |
| 45 | hier_path | hier_path | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | u:dyn_elem_member_slice_compound_write/d, u:dyn_elem_member_slice_compound_write/t, u:struct_port_array_elem_member_partsel/d, u:struct_port_array_elem_member_partsel/t |
| 46 | indexed_part_select | indexed_part_select | `fullname` | strict | 4 | 2 | 2 / 2 | s:PackedTableRangeTail/d, s:PackedTableRangeTail/t, u:pkg_param_table_varselect_partsel/d, u:pkg_param_table_varselect_partsel/t |
| 47 | int_typespec | <null> | `under int_typespec` | golden-only | 4 | 2 | 2 / 2 | u:inside_wildcard_pattern_member/d, u:inside_wildcard_pattern_member/t, s:SizeCastParamWildcard/d, s:SizeCastParamWildcard/t |
| 48 | logic_net | logic_net | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | u:ansi_grouped_typedef_port_dims/d, u:ansi_grouped_typedef_port_dims/t, u:iface_array_port_elem_member_elem_read/d, u:iface_array_port_elem_member_elem_read/t |
| 49 | logic_typespec | int_typespec | `\|vpiParent` | ours-only | 4 | 2 | 0 / 4 | u:indexed_partsel_declared_range_dyn/d, u:indexed_partsel_declared_range_dyn/t, u:indexed_partsel_param_unsized_init/d, u:indexed_partsel_param_unsized_init/t |
| 50 | logic_typespec | logic_typespec | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | u:pkg_typedef_member_packed_dim/d, u:pkg_typedef_member_packed_dim/t, s:PkgTypedefMemberPackedDim/d, s:PkgTypedefMemberPackedDim/t |
| 51 | logic_typespec | struct_typespec | `\|vpiPacked` | ours-only | 4 | 2 | 2 / 2 | u:iface_port_typedef_alias_chain/d, u:iface_port_typedef_alias_chain/t, s:StructParamPatternChildOverride/d, s:StructParamPatternChildOverride/t |
| 52 | module_inst | <null> | `under design` | golden-only | 4 | 2 | 2 / 2 | u:foreach_typeparam_packed_array_elems/d, u:foreach_typeparam_packed_array_elems/t, s:VarPortUnpackedDim/d, s:VarPortUnpackedDim/t |
| 53 | module_inst | <null> | `under module_inst` | golden-only | 4 | 2 | 0 / 4 | u:typaram_struct_array_elem_read/d, u:typaram_struct_array_elem_read/t, u:typaram_struct_array_pattern_write/d, u:typaram_struct_array_pattern_write/t |
| 54 | module_inst | module_inst | `\|vpiLocalParam` | ours-only | 4 | 2 | 0 / 4 | u:ff_dead_both_branches/d, u:ff_dead_both_branches/t, u:ff_dead_guarded_reset/d, u:ff_dead_guarded_reset/t |
| 55 | module_inst | module_inst | `\|vpiSize` | ours-only | 4 | 2 | 2 / 2 | u:local_param_shadows_import/d, u:local_param_shadows_import/t, s:LocalParamShadowsImport/d, s:LocalParamShadowsImport/t |
| 56 | operation | constant | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | s:StructPatternParamBitSelect/d, s:StructPatternParamBitSelect/t, u:unsized_literal_concat_width/d, u:unsized_literal_concat_width/t |
| 57 | package | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | u:hex_literal_wildcard_digits/d, u:hex_literal_wildcard_digits/t, u:paramod_struct_default_array_fill/d, u:paramod_struct_default_array_fill/t |
| 58 | packed_array_typespec | struct_typespec | `\|vpiRange` | golden-only | 4 | 2 | 0 / 4 | u:packed_array_struct/d, u:packed_array_struct/t, u:packed_struct_array_fifo/d, u:packed_struct_array_fifo/t |
| 59 | parameter | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | u:unit_param_unpacked_port_dim/d, u:unit_param_unpacked_port_dim/t, u:unit_scope_param_slice/d, u:unit_scope_param_slice/t |
| 60 | port | hier_path | `depth` | strict | 4 | 2 | 2 / 2 | u:ClogOfParamOfInstanceInitializedByStructMember/d, u:ClogOfParamOfInstanceInitializedByStructMember/t, s:ClogParam/d, s:ClogParam/t |
| 61 | ref_obj | operation | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | u:positional_concat_port_actual/d, u:positional_concat_port_actual/t, s:PositionalConcatPort/d, s:PositionalConcatPort/t |
| 62 | ref_obj | ref_obj | `col` | strict | 4 | 2 | 2 / 2 | s:GenerateElseBlockNestedIf/d, s:GenerateElseBlockNestedIf/t, u:iface_inst_port_from_iface_port_member/d, u:iface_inst_port_from_iface_port_member/t |
| 63 | ref_typespec | <null> | `under ref_obj` | golden-only | 4 | 2 | 0 / 4 | u:func_struct_pattern_return_comb/d, u:func_struct_pattern_return_comb/t, u:lrm_package_export/d, u:lrm_package_export/t |
| 64 | struct_typespec | struct_typespec | `endcol` | strict | 4 | 2 | 0 / 4 | u:array2d_row_default_elem_write/d, u:array2d_row_default_elem_write/t, u:iface_member_named_pattern_width/d, u:iface_member_named_pattern_width/t |
| 65 | struct_typespec | struct_typespec | `line` | strict | 4 | 2 | 0 / 4 | u:func_formal_elem_member_dyn_read/d, u:func_formal_elem_member_dyn_read/t, u:tf_formal_array_elem_select/d, u:tf_formal_array_elem_select/t |
| 66 | sys_func_call | constant | `\|vpiArgument` | golden-only | 4 | 2 | 0 / 4 | u:bits_cfg_struct/d, u:bits_cfg_struct/t, u:typedef_bits_child_port_actual/d, u:typedef_bits_child_port_actual/t |
| 67 | sys_func_call | sys_func_call | `\|STRING` | golden-only | 4 | 2 | 2 / 2 | u:bits_of_anonymous_packed_type/d, u:bits_of_anonymous_packed_type/t, s:BitsOfPackedType/d, s:BitsOfPackedType/t |
| 68 | type_parameter | parameter | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | u:param_port_bare_type/d, u:param_port_bare_type/t, s:ParamPortBareType/d, s:ParamPortBareType/t |
| 69 | var_select | var_select | `endcol` | strict | 4 | 2 | 2 / 2 | s:PackedTableFlatSelect/d, s:PackedTableFlatSelect/t, u:pkg_table_flat_multi_index/d, u:pkg_table_flat_multi_index/t |
| 70 | design | design | `\|vpiName` | golden-only | 3 | 2 | 0 / 3 | u:lrm_config_block/t, u:valueless_param_ref_not_a_signal/d, u:valueless_param_ref_not_a_signal/t |
| 71 | <null> | gen_scope | `under gen_scope_array` | ours-only | 2 | 1 | 0 / 2 | u:typeparam_genscope_struct/d, u:typeparam_genscope_struct/t |
| 72 | <null> | interface_inst | `under design` | ours-only | 2 | 1 | 0 / 2 | u:iface_port_flat_wrapper/d, u:iface_port_flat_wrapper/t |
| 73 | <null> | operation | `under assignment` | ours-only | 2 | 1 | 0 / 2 | u:func_struct_local_return_comb/d, u:func_struct_local_return_comb/t |
| 74 | <null> | operation | `under param_assign` | ours-only | 2 | 1 | 0 / 2 | u:func_const_table_packed_elem_select/d, u:func_const_table_packed_elem_select/t |
| 75 | <null> | ref_typespec | `under port` | ours-only | 2 | 1 | 0 / 2 | u:lrm_header_port_expr/d, u:lrm_header_port_expr/t |
| 76 | <null> | ref_typespec | `under type_parameter` | ours-only | 2 | 1 | 0 / 2 | u:lrm_type_operator/d, u:lrm_type_operator/t |
| 77 | ? | ? | `decompile: module_inst: work@ff_reset_loop_named_pattern_cfg` |  | 2 | 1 | 0 / 2 | u:ff_reset_loop_named_pattern_cfg_index/d, u:ff_reset_loop_named_pattern_cfg_index/t |
| 78 | ? | ? | `decompile: module_inst: work@gen_region_bare_always (work@ge` |  | 2 | 1 | 0 / 2 | u:gen_region_bare_always/d, u:gen_region_bare_always/t |
| 79 | ? | ? | `decompile: module_inst: work@genscope_packed3d_indexed_parts` |  | 2 | 1 | 0 / 2 | u:genscope_packed3d_indexed_partsel/d, u:genscope_packed3d_indexed_partsel/t |
| 80 | array_typespec | <null> | `under struct_typespec` | golden-only | 2 | 1 | 0 / 2 | u:struct_unpacked_array_member_genvar/d, u:struct_unpacked_array_member_genvar/t |
| 81 | array_var | array_var | `\|vpiSize` | golden-only | 2 | 1 | 2 / 0 | s:SystemCallSize/d, s:SystemCallSize/t |
| 82 | attribute | attribute | `endline` | strict | 2 | 1 | 0 / 2 | u:yosys_issue_4871_multiline_string/d, u:yosys_issue_4871_multiline_string/t |
| 83 | begin | begin | `fullname` | strict | 2 | 1 | 0 / 2 | u:ibex_prefetch_buffer/d, u:ibex_prefetch_buffer/t |
| 84 | bit_select | array_var | `\|vpiIndex` | golden-only | 2 | 1 | 0 / 2 | u:genscope_comb_arrays/d, u:genscope_comb_arrays/t |
| 85 | bit_select | bit_select | `col` | strict | 2 | 1 | 0 / 2 | u:param_unpacked_array_elem_bound/d, u:param_unpacked_array_elem_bound/t |
| 86 | bit_typespec | logic_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | u:bit_typed_memory_genscope/d, u:bit_typed_memory_genscope/t |
| 87 | constant | constant | `endcol` | strict | 2 | 1 | 0 / 2 | u:unpacked_3d_subarray_actual/d, u:unpacked_3d_subarray_actual/t |
| 88 | constant | operation | `\|BIN` | golden-only | 2 | 1 | 2 / 0 | s:ParamSubstituteComplex/d, s:ParamSubstituteComplex/t |
| 89 | constant | part_select | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | u:genscope_unpacked_array_inst_driven_dynread/d, u:genscope_unpacked_array_inst_driven_dynread/t |
| 90 | enum_typespec | enum_typespec | `line` | strict | 2 | 1 | 0 / 2 | u:typaram_sig_header_localparam/d, u:typaram_sig_header_localparam/t |
| 91 | func_call | constant | `type` | strict | 2 | 1 | 0 / 2 | u:func_casez_wildcard_items/d, u:func_casez_wildcard_items/t |
| 92 | function | <null> | `under package` | golden-only | 2 | 1 | 0 / 2 | u:ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor/d, u:ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor/t |
| 93 | gen_scope_array | gen_scope_array | `line` | strict | 2 | 1 | 2 / 0 | s:IfGen3/d, s:IfGen3/t |
| 94 | hier_path | method_func_call | `\|vpiActual` | golden-only | 2 | 1 | 0 / 2 | u:iface_method_nested_query_call/d, u:iface_method_nested_query_call/t |
| 95 | if_else | named_begin | `\|vpiCondition` | golden-only | 2 | 1 | 0 / 2 | u:yosys_issue_538_labeled_statements/d, u:yosys_issue_538_labeled_statements/t |
| 96 | indexed_part_select | indexed_part_select | `col` | strict | 2 | 1 | 0 / 2 | u:packed_dim_index_is_part_select/d, u:packed_dim_index_is_part_select/t |
| 97 | int_typespec | int_typespec | `line` | strict | 2 | 1 | 2 / 0 | s:ArrayExprFuncArg/d, s:ArrayExprFuncArg/t |
| 98 | int_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | s:WildcardConcatExtend/d, s:WildcardConcatExtend/t |
| 99 | int_var | <null> | `under assignment` | golden-only | 2 | 1 | 0 / 2 | u:iface_array_member_nested_elem_field/d, u:iface_array_member_nested_elem_field/t |
| 100 | logic_net | gate | `depth` | strict | 2 | 1 | 0 / 2 | u:lrm_tristate_gates/d, u:lrm_tristate_gates/t |
| 101 | logic_net | logic_net | `line` | strict | 2 | 1 | 2 / 0 | s:MacroNoArgsParenText/d, s:MacroNoArgsParenText/t |
| 102 | logic_net | logic_net | `\|vpiNetType` | ours-only | 2 | 1 | 0 / 2 | u:lrm_unit_scope/d, u:lrm_unit_scope/t |
| 103 | logic_typespec | <null> | `under interface_inst` | golden-only | 2 | 1 | 0 / 2 | u:iface_port_void_method_member_write/d, u:iface_port_void_method_member_write/t |
| 104 | logic_typespec | array_typespec | `type` | strict | 2 | 1 | 0 / 2 | u:foreach_index_signed_shift/d, u:foreach_index_signed_shift/t |
| 105 | logic_typespec | array_typespec | `\|vpiInstance` | golden-only | 2 | 1 | 0 / 2 | u:func_unpacked_table_arg_bit_accum/d, u:func_unpacked_table_arg_bit_accum/t |
| 106 | logic_typespec | array_typespec | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | u:foreach_comb/d, u:foreach_comb/t |
| 107 | logic_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | u:func_upto/d, u:func_upto/t |
| 108 | logic_typespec | int_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | u:param_default_pattern_packed_words/d, u:param_default_pattern_packed_words/t |
| 109 | logic_typespec | logic_typespec | `\|vpiElemTypespec` | golden-only | 2 | 1 | 2 / 0 | s:LogicTypespec/d, s:LogicTypespec/t |
| 110 | logic_typespec | packed_array_typespec | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | u:struct_alias_array_pattern/d, u:struct_alias_array_pattern/t |
| 111 | logic_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | u:genscope_comb_automatic_local/d, u:genscope_comb_automatic_local/t |
| 112 | module_inst | module_inst | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | u:iface_array_elem_member_named_pattern/d, u:iface_array_elem_member_named_pattern/t |
| 113 | module_inst | module_inst | `\|vpiFullName` | ours-only | 2 | 1 | 0 / 2 | u:ff_nested_cfg_guard/d, u:ff_nested_cfg_guard/t |
| 114 | module_inst | module_inst | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | u:instance_array_port_slice/d, u:instance_array_port_slice/t |
| 115 | module_inst | module_inst | `\|vpiNetType` | golden-only | 2 | 1 | 0 / 2 | u:packed_struct_array_member_read/d, u:packed_struct_array_member_read/t |
| 116 | named_begin | named_begin | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | u:genscope_fifo_dyn_write/d, u:genscope_fifo_dyn_write/t |
| 117 | named_begin | named_begin | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | u:genscope_packed_be/d, u:genscope_packed_be/t |
| 118 | named_begin | named_begin | `\|vpiOpType` | ours-only | 2 | 1 | 0 / 2 | u:unpacked_elem_packed_row_select/d, u:unpacked_elem_packed_row_select/t |
| 119 | operation | <null> | `under cont_assign` | golden-only | 2 | 1 | 2 / 0 | s:SelectOnConcat/d, s:SelectOnConcat/t |
| 120 | operation | <null> | `under logic_var` | golden-only | 2 | 1 | 0 / 2 | u:yosys_issue_6120_default_assignment_pattern/d, u:yosys_issue_6120_default_assignment_pattern/t |
| 121 | operation | operation | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | u:lrm_array_reduction_with/d, u:lrm_array_reduction_with/t |
| 122 | operation | ref_obj | `\|vpiTypespec` | golden-only | 2 | 1 | 0 / 2 | u:struct_param_member_bit_select/d, u:struct_param_member_bit_select/t |
| 123 | packed_array_typespec | packed_array_typespec | `endcol` | strict | 2 | 1 | 0 / 2 | u:packed_struct_array_row_select_single_outer/d, u:packed_struct_array_row_select_single_outer/t |
| 124 | packed_array_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | u:block_local_packed_struct_array_dyn_write/d, u:block_local_packed_struct_array_dyn_write/t |
| 125 | packed_array_var | struct_var | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | u:iface_port_member_elem_write/d, u:iface_port_member_elem_write/t |
| 126 | param_assign | param_assign | `\|vpiOverriden` | ours-only | 2 | 1 | 0 / 2 | u:func_param_table_wrapper_override/d, u:func_param_table_wrapper_override/t |
| 127 | parameter | <null> | `under module_inst` | golden-only | 2 | 2 | 2 / 0 | s:MultiDimParamFuncCall/t, s:ParamUnpacked2DDefault/t |
| 128 | parameter | parameter | `\|vpiSize` | ours-only | 2 | 1 | 0 / 2 | u:func_unpacked_table_param/d, u:func_unpacked_table_param/t |
| 129 | part_select | part_select | `fullname` | strict | 2 | 1 | 0 / 2 | u:inst_arr_dyn_read/d, u:inst_arr_dyn_read/t |
| 130 | ref_obj | constant | `\|vpiParent` | golden-only | 2 | 1 | 2 / 0 | s:StreamSliceParam/d, s:StreamSliceParam/t |
| 131 | ref_obj | ref_obj | `\|vpiTypespec` | golden-only | 2 | 1 | 0 / 2 | u:func_struct_return/d, u:func_struct_return/t |
| 132 | ref_typespec | <null> | `under io_decl` | golden-only | 2 | 1 | 2 / 0 | s:TfPortSignedImplicit/d, s:TfPortSignedImplicit/t |
| 133 | ref_typespec | <null> | `under parameter` | golden-only | 2 | 1 | 2 / 0 | s:ParamTypespec/d, s:ParamTypespec/t |
| 134 | struct_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | u:void_func_call_in_case_arm/d, u:void_func_call_in_case_arm/t |
| 135 | union_var | logic_var | `struct/order` |  | 2 | 1 | 0 / 2 | u:array_elem_union_member_read/d, u:array_elem_union_member_read/t |
| 136 | unsupported_expr | operation | `\|STRING` | golden-only | 2 | 1 | 0 / 2 | u:lrm_assign_pattern_lhs/d, u:lrm_assign_pattern_lhs/t |
| 137 | unsupported_typespec | logic_typespec | `\|vpiTypedefAlias` | ours-only | 2 | 1 | 0 / 2 | u:unit_struct_member_pkg_type/d, u:unit_struct_member_pkg_type/t |
| 138 | var_select | constant | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | u:param_packed_3d_elem_override/d, u:param_packed_3d_elem_override/t |
| 139 | <null> | io_decl | `under function` | ours-only | 1 | 1 | 1 / 0 | s:PackFunc/d |
| 140 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:134` |  | 1 | 1 | 0 / 1 | u:iface_array_actual_in_genscope/t |
| 141 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:218` |  | 1 | 1 | 0 / 1 | u:iface_array_actual_in_genscope/d |
| 142 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:2, file:/hom` |  | 1 | 1 | 1 / 0 | s:GenRegionMultiItem/t |
| 143 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:9, file:/hom` |  | 1 | 1 | 1 / 0 | s:GenRegionMultiItem/d |
| 144 | ? | ? | `decompile: module_inst: work@intf (work@intf), id:11, file:/` |  | 1 | 1 | 0 / 1 | u:typeparam_default_twin_inst/d |
| 145 | ? | ? | `decompile: module_inst: work@intf (work@intf), id:4, file:/h` |  | 1 | 1 | 0 / 1 | u:typeparam_default_twin_inst/t |
| 146 | ? | ? | `decompile: module_inst: work@top (work@top), id:182, file:/h` |  | 1 | 1 | 1 / 0 | s:BitsSelectedPrimaryGenvar/d |
| 147 | ? | ? | `decompile: module_inst: work@top (work@top), id:98, file:/ho` |  | 1 | 1 | 1 / 0 | s:BitsSelectedPrimaryGenvar/t |
| 148 | operation | operation | `\|vpiName` | golden-only | 1 | 1 | 1 / 0 | s:YosysBigSimEllip/d |
| 149 | ref_obj | ref_obj | `depth` | strict | 1 | 1 | 1 / 0 | s:LetFormalSubst/d |
| 150 | ref_typespec | <null> | `under func_call` | golden-only | 1 | 1 | 1 / 0 | s:MultiDimParamFuncCall/d |

## STRICT_NOTEQUAL rows by strict column (field)

- `fullname`: 31
- `endcol`: 16
- `line`: 12
- `name`: 8
- `col`: 8
- `depth`: 7
- `type`: 4
- `file`: 4
- `endline`: 2
