# r11u510 census: first divergence of every not-equal surelog and uhdm2rtlil row of the control /tmp/ctl507 (base b0e1e85b8, pass 507)

Script: tools/probe/r11u510repro/census510.py OUTDIR [CTL], run from the checkout root with UHDM_CMP (and STRICT_CMP) set;
it writes census_rows.json (committed beside this file). Rows: every CMP_NOTEQUAL and STRICT_NOTEQUAL row of
/tmp/ctl507/surelog.csv and /tmp/ctl507/uhdm2rtlil.csv, minus the fenced names (word boundary) and the 18 rows pass 506
converts. 911 rows: uhdm2rtlil 614 CMP_NOTEQUAL + 68 STRICT_NOTEQUAL, surelog 215 CMP_NOTEQUAL + 14 STRICT_NOTEQUAL.
Head = uhdm-cmp LHS kind, RHS kind, the first `|vpi...` line one block has and the other lacks, the side; for a
`<null>` RHS the slot owner (`under <parent kind>`); for STRICT rows the strict comparator first field. LHS = golden (Surelog v1.88).
"Likely cause" names commits of `git log 0445655ee..51a077097` in third_party/Surelog whose message matches the head; only rank 3 is decoded (this pass).

| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | example | likely Surelog v1.88 cause |
|---|---|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under constant` | golden-only | 76 | 40 | 31 / 45 | ArrayVarName/default | 8dfd7792f8 getValue re-attaches the declared typespec; UHDM call-evaluation bumps 7f691e1666 / 3d41911b5f (residue of passes 497, 498, 504) |
| 2 | constant | constant | `\|vpiDecompile` | golden-only | 62 | 31 | 22 / 40 | BitsElemSelectUnpacked/default | UHDM fold bumps 0b1ede4c74, 54e884d4fe, 58983f2081, f7a202ca43, 66f85be3bb (element / part selects of packed tables now fold); 816fe535c2, aabf9cfdac |
| 3 | ref_typespec | <null> | `under logic_typespec` | golden-only | 42 | 21 | 2 / 40 | TypeParamBitsBoundType/default | 04938d916e "Keep the packed dimension on a type-parameter-typed member" (CompileType.cpp:2108-2183); the typedef rows also 23be5c3ab9 / 6ed19d8064 (bindTypedefs_) |
| 4 | constant | constant | `\|vpiSize` | golden-only | 40 | 20 | 18 / 22 | ComplexExprSize/default | b0f4216ada / ad400a0e48 (reduction and ternary widths), f5b4881cad (literal sign), ae342a3504, 5a43a34477; UHDM ExprEval bumps |
| 5 | operation | constant | `\|vpiOpType` | golden-only | 28 | 14 | 4 / 24 | InstArraySizeExpr/default | 816fe535c2 / aabf9cfdac (part-select folds through the declared range), a328d782c4, d63f5cb150 |
| 6 | constant | operation | `\|vpiDecompile` | golden-only | 26 | 13 | 4 / 22 | FuncInModule/default | 60893d3a8d / 1eaac1fb1d (struct-pattern and size-cast folds), 585445e4f3, aa1ec99a45 |
| 7 | logic_typespec | int_typespec | `\|vpiRange` | golden-only | 16 | 8 | 10 / 6 | BitsSelectedPrimaryGenvar/default | 646dcd691d size cast by a value parameter (pass 506, remaining rows) |
| 8 | ref_typespec | <null> | `under operation` | golden-only | 14 | 8 | 10 / 4 | AssignmentPatternInAssignmentPattern/default | pass 509 family (basejump ref_typespec under operation) and 508 UhdmLint |
| 9 | ref_obj | constant | `\|vpiName` | golden-only | 12 | 6 | 2 / 10 | CastStructPatternParam/default | a8a2bbadf2 bit-select of a struct-pattern parameter; 3bf402654a let formals |
| 10 | constant | ref_obj | `\|vpiDecompile` | golden-only | 10 | 5 | 0 / 10 | array_var_elem_copy_field_write/default | 38c8083796 / 2e145855c4 (function-local unpacked arrays keep per-element values) |
| 11 | tagged_pattern | tagged_pattern | `\|vpiName` | golden-only | 10 | 5 | 6 / 4 | ArrayPatternIndexKey/default | 1aa3f4a1d4 INDEX key of an array assignment pattern is a tagged_pattern named by the key |
| 12 | bit_select | ref_obj | `\|vpiName` | golden-only | 8 | 4 | 2 / 6 | IfaceArrayPortParamSize/default | 7aaa918d99 a port actual selecting an interface member keeps the index (bit_select) |
| 13 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | FuncStructVal/default | 60893d3a8d constant function returning a struct folds (constant re-parented) |
| 14 | hier_path | hier_path | `\|vpiFullName` | golden-only | 8 | 4 | 0 / 8 | func_formal_struct_field_select_rmw/default | b38da4281d / 785ff68e66 non-ANSI function locals (hier_path naming) |
| 15 | hier_path | logic_net | `\|vpiActual` | golden-only | 8 | 4 | 0 / 8 | iface_member_expr_actual_two_ports/default | 7aaa918d99 interface-member port actual keeps the interface (hier_path) |
| 16 | hier_path | logic_var | `\|vpiActual` | golden-only | 8 | 4 | 2 / 6 | OneNetModPort/default |  |
| 17 | int_typespec | int_typespec | `line` | strict | 8 | 4 | 2 / 6 | ArrayExprFuncArg/default |  |
| 18 | logic_net | <null> | `under module_inst` | golden-only | 8 | 4 | 0 / 8 | fill_const_instance_port/default |  |
| 19 | logic_net | logic_net | `\|vpiName` | golden-only | 8 | 4 | 2 / 6 | SequenceInst/default |  |
| 20 | logic_net | logic_net | `\|vpiNetType` | golden-only | 8 | 4 | 2 / 6 | BitsSelectedMember/default |  |
| 21 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | rp32_r5p_alu/default |  |
| 22 | logic_typespec | struct_typespec | `\|vpiRange` | golden-only | 8 | 4 | 6 / 2 | CastStructMemberSize/default |  |
| 23 | operation | <null> | `under param_assign` | golden-only | 8 | 4 | 2 / 6 | StructParamConstFunction/default |  |
| 24 | operation | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | CompoundAssignExpr/default |  |
| 25 | ref_obj | constant | `\|vpiParent` | golden-only | 8 | 4 | 2 / 6 | StreamSliceParam/default |  |
| 26 | ref_obj | ref_obj | `fullname` | strict | 8 | 4 | 0 / 8 | func_forloop_onehot/default |  |
| 27 | ref_obj | ref_obj | `\|vpiName` | golden-only | 8 | 4 | 8 / 0 | InstanceListPorts/default |  |
| 28 | struct_typespec | struct_typespec | `\|vpiSigned` | golden-only | 8 | 4 | 2 / 6 | StructPackedSigned/default |  |
| 29 | constant | constant | `\|INT` | golden-only | 6 | 3 | 0 / 6 | negative_lsb_range_select/default |  |
| 30 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | ibex_top/default |  |
| 31 | function | <null> | `under package` | golden-only | 6 | 3 | 0 / 6 | func_local_shadows_genvar/default |  |
| 32 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | genloop_share_array_word_slice_writes/default |  |
| 33 | io_decl | <null> | `under function` | golden-only | 6 | 3 | 0 / 6 | comb_task_loop_var_shadows_outer_loop/default |  |
| 34 | logic_net | logic_net | `\|vpiNetType` | ours-only | 6 | 3 | 0 / 6 | bits_pkg_typedef_alias/default |  |
| 35 | logic_typespec | logic_typespec | `line` | strict | 6 | 3 | 0 / 6 | ReturnFunctionCall/default |  |
| 36 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_nested_case_no_default/default |  |
| 37 | module_inst | module_inst | `\|vpiName` | golden-only | 6 | 3 | 2 / 4 | ParamPortBareType/default |  |
| 38 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | PackedEnumArrayPattern/default |  |
| 39 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | enum_array_unpacked_elem_write/default |  |
| 40 | packed_array_var | struct_var | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | iface_array_elem_struct_member_elem_field/default |  |
| 41 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | array2d_enum_struct_row_default/default |  |
| 42 | ref_typespec | ref_typespec | `\|vpiName` | golden-only | 6 | 3 | 2 / 4 | TypeParamCastBoundType/default |  |
| 43 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | relayed_typeparam_dependent_default/default |  |
| 44 | union_typespec | union_typespec | `\|vpiTagged` | golden-only | 6 | 3 | 4 / 2 | TaggedPattern/default |  |
| 45 | array_typespec | array_typespec | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | func_local_typedef_unpacked_array/default |  |
| 46 | begin | begin | `\|vpiArgument` | golden-only | 4 | 2 | 2 / 2 | StringRange/default |  |
| 47 | bit_select | bit_select | `fullname` | strict | 4 | 2 | 0 / 4 | genscope_struct_array_elem_member_write/default |  |
| 48 | constant | operation | `\|vpiSize` | golden-only | 4 | 2 | 0 / 4 | fold_one_bit_op_width/default |  |
| 49 | enum_typespec | enum_typespec | `\|vpiName` | golden-only | 4 | 2 | 4 / 0 | AnonEnumRanged/default |  |
| 50 | func_call | <null> | `under assignment` | golden-only | 4 | 2 | 0 / 4 | genscope_func_stream_slice_param/default |  |
| 51 | func_call | ref_obj | `\|vpiArgument` | golden-only | 4 | 2 | 2 / 2 | ClassStaticMethodCall/default |  |
| 52 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 4 | 2 | 4 / 0 | GenBlockSiblingNames/default |  |
| 53 | hier_path | hier_path | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | dyn_elem_member_slice_compound_write/default |  |
| 54 | logic_typespec | <null> | `under logic_typespec` | golden-only | 4 | 2 | 2 / 2 | StructParamMemberCast/default |  |
| 55 | logic_typespec | int_typespec | `\|vpiParent` | ours-only | 4 | 2 | 0 / 4 | indexed_partsel_declared_range_dyn/default |  |
| 56 | logic_typespec | logic_typespec | `name` | strict | 4 | 2 | 2 / 2 | FuncStruct/default |  |
| 57 | logic_typespec | logic_typespec | `\|vpiParent` | golden-only | 4 | 2 | 2 / 2 | PkgTypedefMemberPackedDim/default |  |
| 58 | logic_var | <null> | `under begin` | golden-only | 4 | 2 | 0 / 4 | func_local_read_before_write_loop/default |  |
| 59 | module_inst | <null> | `under module_inst` | golden-only | 4 | 2 | 0 / 4 | typaram_struct_array_elem_read/default |  |
| 60 | module_inst | module_inst | `\|vpiLocalParam` | ours-only | 4 | 2 | 0 / 4 | ff_dead_both_branches/default |  |
| 61 | module_inst | module_inst | `\|vpiNetType` | golden-only | 4 | 2 | 0 / 4 | packed_struct_array_member_read/default |  |
| 62 | module_inst | module_inst | `\|vpiSize` | ours-only | 4 | 2 | 2 / 2 | LocalParamShadowsImport/default |  |
| 63 | operation | operation | `\|vpiOpType` | golden-only | 4 | 2 | 0 / 4 | lrm_implication_equiv/default |  |
| 64 | package | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | hex_literal_wildcard_digits/default |  |
| 65 | packed_array_typespec | struct_typespec | `\|vpiRange` | golden-only | 4 | 2 | 0 / 4 | packed_array_struct/default |  |
| 66 | parameter | <null> | `under design` | golden-only | 4 | 2 | 0 / 4 | unit_param_unpacked_port_dim/default |  |
| 67 | port | hier_path | `depth` | strict | 4 | 2 | 2 / 2 | ClogParam/default |  |
| 68 | ref_obj | operation | `\|vpiName` | golden-only | 4 | 2 | 2 / 2 | PositionalConcatPort/default |  |
| 69 | ref_typespec | <null> | `under ref_obj` | golden-only | 4 | 2 | 0 / 4 | func_struct_pattern_return_comb/default |  |
| 70 | ref_var | int_var | `struct/order` |  | 4 | 2 | 0 / 4 | foreach_member_update_range/default |  |
| 71 | sys_func_call | sys_func_call | `\|STRING` | golden-only | 4 | 2 | 2 / 2 | BitsOfPackedType/default |  |
| 72 | type_parameter | type_parameter | `fullname` | strict | 4 | 2 | 2 / 2 | PositionalTypeParam/default |  |
| 73 | var_select | bit_select | `\|vpiName` | golden-only | 4 | 2 | 0 / 4 | gen_scope_iface_member_clk_actual/default |  |
| 74 | design | design | `\|vpiName` | golden-only | 3 | 2 | 0 / 3 | lrm_config_block/testflags |  |
| 75 | logic_typespec | <null> | `under ref_typespec` | golden-only | 3 | 2 | 1 / 2 | TypeParamRelayNameCapture/default |  |
| 76 | parameter | <null> | `under module_inst` | golden-only | 3 | 3 | 3 / 0 | MultiDimParamFuncCall/testflags |  |
| 77 | ref_obj | part_select | `\|vpiFullName` | golden-only | 3 | 2 | 1 / 2 | InstanceArrayActualWhole/default |  |
| 78 | ? | ? | `decompile: int_var: (work@genscope_comb_local_thread.gen_rou` |  | 2 | 1 | 0 / 2 | genscope_comb_local_thread/default |  |
| 79 | ? | ? | `decompile: int_var: (work@genscope_parent_local_inplace_slic` |  | 2 | 1 | 0 / 2 | genscope_parent_local_inplace_slice/default |  |
| 80 | ? | ? | `decompile: logic_net: (work@genscope_memory_pipe_shift_sync.` |  | 2 | 1 | 0 / 2 | genscope_memory_pipe_shift_sync/default |  |
| 81 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:2, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem/testflags |  |
| 82 | ? | ? | `decompile: module_inst: work@dut (work@dut), id:9, file:/hom` |  | 2 | 2 | 1 / 1 | GenRegionMultiItem/default |  |
| 83 | ? | ? | `decompile: module_inst: work@ff_reset_loop_named_pattern_cfg` |  | 2 | 1 | 0 / 2 | ff_reset_loop_named_pattern_cfg_index/default |  |
| 84 | ? | ? | `decompile: module_inst: work@gen_region_bare_always (work@ge` |  | 2 | 1 | 0 / 2 | gen_region_bare_always/default |  |
| 85 | ? | ? | `decompile: module_inst: work@genscope_packed3d_indexed_parts` |  | 2 | 1 | 0 / 2 | genscope_packed3d_indexed_partsel/default |  |
| 86 | ? | ? | `decompile: operation: , id:12, line:9:29, endln:9:42 \|vpiPar` |  | 2 | 1 | 0 / 2 | func_const_table_packed_elem_select/default |  |
| 87 | ? | ? | `decompile: operation: , id:68, line:23:17, endln:23:44 \|vpiP` |  | 2 | 1 | 0 / 2 | func_struct_local_return_comb/default |  |
| 88 | ? | ? | `decompile: ref_obj: (work@dut.NumBitsDeviceSel.NumBitsDevice` |  | 2 | 1 | 2 / 0 | AlwaysNoElab/default |  |
| 89 | ? | ? | `decompile: ref_typespec: (my_pkg::aes_mul4), id:49 \|vpiParen` |  | 2 | 1 | 0 / 2 | NestedCallsOfTheSameFunction/default |  |
| 90 | ? | ? | `decompile: ref_typespec: (work@inst_port_func_call_actual.u_` |  | 2 | 1 | 0 / 2 | inst_port_func_call_actual/default |  |
| 91 | ? | ? | `decompile: ref_typespec: (work@pow_exponent_self_determined.` |  | 2 | 1 | 0 / 2 | pow_exponent_self_determined/default |  |
| 92 | ? | ? | `decompile: ref_typespec: (work@scr1_pipe_ifu.SCR1_IFU_QUEUE_` |  | 2 | 1 | 2 / 0 | Scr1SvTests/default |  |
| 93 | array_typespec | <null> | `under struct_typespec` | golden-only | 2 | 1 | 0 / 2 | struct_unpacked_array_member_genvar/default |  |
| 94 | array_var | <null> | `under module_inst` | golden-only | 2 | 1 | 0 / 2 | mem_decl_attrs/default |  |
| 95 | array_var | array_var | `\|vpiSize` | golden-only | 2 | 1 | 2 / 0 | SystemCallSize/default |  |
| 96 | assignment | assignment | `endcol` | strict | 2 | 1 | 0 / 2 | lrm_for_multi_init_step/default |  |
| 97 | attribute | attribute | `endline` | strict | 2 | 1 | 0 / 2 | yosys_issue_4871_multiline_string/default |  |
| 98 | begin | <null> | `under gen_region` | golden-only | 2 | 1 | 0 / 2 | rotate/default |  |
| 99 | begin | begin | `col` | strict | 2 | 1 | 0 / 2 | always_comb_attribute_instance/default |  |
| 100 | begin | begin | `fullname` | strict | 2 | 1 | 0 / 2 | ibex_prefetch_buffer/default |  |
| 101 | begin | begin | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | jeras_tcb_gpio/default |  |
| 102 | bit_select | array_var | `\|vpiIndex` | golden-only | 2 | 1 | 0 / 2 | genscope_comb_arrays/default |  |
| 103 | bit_select | bit_select | `col` | strict | 2 | 1 | 0 / 2 | param_unpacked_array_elem_bound/default |  |
| 104 | bit_typespec | logic_typespec | `\|vpiRange` | golden-only | 2 | 1 | 0 / 2 | bit_typed_memory_genscope/default |  |
| 105 | constant | constant | `endcol` | strict | 2 | 1 | 0 / 2 | unpacked_3d_subarray_actual/default |  |
| 106 | constant | constant | `file` | strict | 2 | 1 | 0 / 2 | packed2d_ips_read/default |  |
| 107 | constant | func_call | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | packed_func_formal_elem_width/default |  |
| 108 | constant | hier_path | `\|vpiDecompile` | golden-only | 2 | 1 | 2 / 0 | GenIfStructParamPartSelect/default |  |
| 109 | constant | operation | `\|BIN` | golden-only | 2 | 1 | 2 / 0 | ParamSubstituteComplex/default |  |
| 110 | constant | part_select | `\|vpiDecompile` | golden-only | 2 | 1 | 0 / 2 | genscope_unpacked_array_inst_driven_dynread/default |  |
| 111 | enum_const | enum_const | `\|UINT` | golden-only | 2 | 1 | 0 / 2 | enum_sized_cast_member/default |  |
| 112 | func_call | constant | `type` | strict | 2 | 1 | 0 / 2 | func_casez_wildcard_items/default |  |
| 113 | gen_scope_array | gen_scope_array | `line` | strict | 2 | 1 | 2 / 0 | IfGen3/default |  |
| 114 | hier_path | hier_path | `endcol` | strict | 2 | 1 | 0 / 2 | iface_array_of_one_port_passthrough/default |  |
| 115 | hier_path | method_func_call | `\|vpiActual` | golden-only | 2 | 1 | 0 / 2 | iface_method_nested_query_call/default |  |
| 116 | if_else | named_begin | `\|vpiCondition` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_538_labeled_statements/default |  |
| 117 | indexed_part_select | indexed_part_select | `col` | strict | 2 | 1 | 0 / 2 | packed_dim_index_is_part_select/default |  |
| 118 | indexed_part_select | indexed_part_select | `fullname` | strict | 2 | 1 | 2 / 0 | PackedTableRangeTail/default |  |
| 119 | int_typespec | <null> | `under int_typespec` | golden-only | 2 | 1 | 0 / 2 | inside_wildcard_pattern_member/default |  |
| 120 | int_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | WildcardConcatExtend/default |  |
| 121 | int_var | <null> | `under assignment` | golden-only | 2 | 1 | 0 / 2 | iface_array_member_nested_elem_field/default |  |
| 122 | logic_net | gate | `depth` | strict | 2 | 1 | 0 / 2 | lrm_tristate_gates/default |  |
| 123 | logic_net | logic_net | `fullname` | strict | 2 | 1 | 0 / 2 | iface_inst_port_from_iface_port_member/default |  |
| 124 | logic_net | logic_net | `line` | strict | 2 | 1 | 2 / 0 | MacroNoArgsParenText/default |  |
| 125 | logic_typespec | <null> | `under interface_inst` | golden-only | 2 | 1 | 0 / 2 | iface_port_void_method_member_write/default |  |
| 126 | logic_typespec | array_typespec | `\|vpiInstance` | golden-only | 2 | 1 | 0 / 2 | func_unpacked_table_arg_bit_accum/default |  |
| 127 | logic_typespec | array_typespec | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | foreach_comb/default |  |
| 128 | logic_typespec | int_typespec | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | func_upto/default |  |
| 129 | logic_typespec | logic_typespec | `col` | strict | 2 | 1 | 0 / 2 | function_signed_implicit_port/default |  |
| 130 | logic_typespec | logic_typespec | `\|vpiElemTypespec` | golden-only | 2 | 1 | 2 / 0 | LogicTypespec/default |  |
| 131 | logic_typespec | packed_array_typespec | `struct/order` |  | 2 | 1 | 0 / 2 | typeparam_cast_in_genblock/default |  |
| 132 | logic_typespec | packed_array_typespec | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | struct_alias_array_pattern/default |  |
| 133 | logic_typespec | struct_typespec | `\|vpiPacked` | ours-only | 2 | 1 | 0 / 2 | iface_port_typedef_alias_chain/default |  |
| 134 | module_inst | <null> | `under design` | golden-only | 2 | 1 | 2 / 0 | VarPortUnpackedDim/default |  |
| 135 | module_inst | module_inst | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | iface_array_elem_member_named_pattern/default |  |
| 136 | module_inst | module_inst | `\|vpiFullName` | ours-only | 2 | 1 | 0 / 2 | ff_nested_cfg_guard/default |  |
| 137 | named_begin | named_begin | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | genscope_packed_be/default |  |
| 138 | operation | <null> | `under logic_var` | golden-only | 2 | 1 | 0 / 2 | yosys_issue_6120_default_assignment_pattern/default |  |
| 139 | operation | operation | `\|vpiParent` | golden-only | 2 | 1 | 0 / 2 | lrm_array_reduction_with/default |  |
| 140 | operation | sys_func_call | `\|vpiOpType` | golden-only | 2 | 1 | 0 / 2 | lrm_const_cast/default |  |
| 141 | packed_array_typespec | packed_array_typespec | `endcol` | strict | 2 | 1 | 0 / 2 | packed_struct_array_row_select_single_outer/default |  |
| 142 | packed_array_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | block_local_packed_struct_array_dyn_write/default |  |
| 143 | param_assign | param_assign | `\|vpiOverriden` | ours-only | 2 | 1 | 0 / 2 | func_param_table_wrapper_override/default |  |
| 144 | parameter | parameter | `\|vpiSize` | ours-only | 2 | 1 | 0 / 2 | func_unpacked_table_param/default |  |
| 145 | part_select | bit_select | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | iface_array_slice_actual/default |  |
| 146 | part_select | operation | `\|vpiFullName` | golden-only | 2 | 1 | 2 / 0 | SelectOnConcat/default |  |
| 147 | part_select | part_select | `fullname` | strict | 2 | 1 | 0 / 2 | inst_arr_dyn_read/default |  |
| 148 | ref_obj | bit_select | `\|vpiFullName` | golden-only | 2 | 1 | 0 / 2 | arraycells/default |  |
| 149 | ref_obj | ref_obj | `\|vpiTypespec` | golden-only | 2 | 1 | 0 / 2 | func_struct_return/default |  |
| 150 | ref_typespec | <null> | `under io_decl` | golden-only | 2 | 1 | 2 / 0 | TfPortSignedImplicit/default |  |
| 151 | ref_typespec | <null> | `under parameter` | golden-only | 2 | 1 | 2 / 0 | ParamTypespec/default |  |
| 152 | ref_typespec | ref_typespec | `fullname` | strict | 2 | 1 | 0 / 2 | concat_folded_replication_port_actual/default |  |
| 153 | struct_net | struct_net | `\|vpiNetType` | golden-only | 2 | 1 | 0 / 2 | comb_member_write_genscope_temp/default |  |
| 154 | struct_typespec | logic_typespec | `type` | strict | 2 | 1 | 0 / 2 | dyn_elem_field_ff_override/default |  |
| 155 | struct_typespec | struct_typespec | `endcol` | strict | 2 | 1 | 0 / 2 | iface_member_named_pattern_width/default |  |
| 156 | struct_typespec | struct_typespec | `line` | strict | 2 | 1 | 0 / 2 | tf_formal_array_elem_select/default |  |
| 157 | struct_var | <null> | `under begin` | golden-only | 2 | 1 | 0 / 2 | void_func_call_in_case_arm/default |  |
| 158 | sys_func_call | constant | `\|vpiArgument` | golden-only | 2 | 1 | 0 / 2 | bits_cfg_struct/default |  |
| 159 | typespec_member | typespec_member | `\|vpiName` | golden-only | 2 | 1 | 2 / 0 | StructRandMember/default |  |
| 160 | union_var | logic_var | `struct/order` |  | 2 | 1 | 0 / 2 | array_elem_union_member_read/default |  |
| 161 | unsupported_expr | operation | `\|STRING` | golden-only | 2 | 1 | 0 / 2 | lrm_assign_pattern_lhs/default |  |
| 162 | unsupported_typespec | logic_typespec | `\|vpiTypedefAlias` | ours-only | 2 | 1 | 0 / 2 | unit_struct_member_pkg_type/default |  |
| 163 | var_select | constant | `\|vpiName` | golden-only | 2 | 1 | 0 / 2 | param_packed_3d_elem_override/default |  |
| 164 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:55, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined/testflags |  |
| 165 | ? | ? | `decompile: function: (work@dut.calc_count_next), id:62, line` |  | 1 | 1 | 0 / 1 | func_local_localparam_inlined/default |  |
| 166 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:242, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct/testflags |  |
| 167 | ? | ? | `decompile: gen_scope: (work@dut.u_mid.gen_outs[0]), id:326, ` |  | 1 | 1 | 0 / 1 | typeparam_genscope_struct/default |  |
| 168 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:2, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper/testflags |  |
| 169 | ? | ? | `decompile: interface_inst: work@bus_if (work@bus_if), id:9, ` |  | 1 | 1 | 0 / 1 | iface_port_flat_wrapper/default |  |
| 170 | ? | ? | `decompile: io_decl: (a), id:14, line:12:24, endln:12:25 \|vpi` |  | 1 | 1 | 1 / 0 | PackFunc/default |  |
| 171 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:134` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope/testflags |  |
| 172 | ? | ? | `decompile: module_inst: work@csr (work@csr_flat.dut), id:218` |  | 1 | 1 | 0 / 1 | iface_array_actual_in_genscope/default |  |
| 173 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:12, file:/ho` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width/default |  |
| 174 | ? | ? | `decompile: module_inst: work@mid (work@mid), id:5, file:/hom` |  | 1 | 1 | 0 / 1 | typeparam_struct_member_width/testflags |  |
| 175 | ? | ? | `decompile: ref_obj: (work@dut.SEL_W.SEL_W), id:58 \|vpiParent` |  | 1 | 1 | 0 / 1 | comb_dyn_2d_packed_sel/testflags |  |
| 176 | ? | ? | `decompile: ref_obj: (work@dut.SEL_W.SEL_W), id:65 \|vpiParent` |  | 1 | 1 | 0 / 1 | comb_dyn_2d_packed_sel/default |  |
| 177 | ? | ? | `decompile: ref_typespec: (LineT), id:293 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select/testflags |  |
| 178 | ? | ? | `decompile: ref_typespec: (LineT), id:377 \|vpiParent: \_logic` |  | 1 | 1 | 0 / 1 | typedef_packed_alias_elem_dyn_row_select/default |  |
| 179 | ? | ? | `decompile: ref_typespec: (T), id:249 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem/testflags |  |
| 180 | ? | ? | `decompile: ref_typespec: (T), id:333 \|vpiParent: \_logic_typ` |  | 1 | 1 | 0 / 1 | iface_array_member_logic_elem/default |  |
| 181 | ? | ? | `decompile: ref_typespec: (work@adapter), id:39 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef/testflags |  |
| 182 | ? | ? | `decompile: ref_typespec: (work@adapter), id:46 \|vpiParent: \` |  | 1 | 1 | 0 / 1 | bits_of_local_typedef/default |  |
| 183 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:182 ` |  | 1 | 1 | 0 / 1 | const_fold_func/testflags |  |
| 184 | ? | ? | `decompile: ref_typespec: (work@const_fold_func_top), id:189 ` |  | 1 | 1 | 0 / 1 | const_fold_func/default |  |
| 185 | ? | ? | `decompile: ref_typespec: (work@dut), id:102 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold/testflags |  |
| 186 | ? | ? | `decompile: ref_typespec: (work@dut), id:186 \|vpiParent: \_co` |  | 1 | 1 | 0 / 1 | param_unit_narrow_fold/default |  |
| 187 | ? | ? | `decompile: ref_typespec: (work@dut.IdTable.map_t), id:127 \|v` |  | 1 | 1 | 1 / 0 | ParamUnpacked2DDefault/default |  |
| 188 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:11 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | lrm_type_operator/default |  |
| 189 | ? | ? | `decompile: ref_typespec: (work@dut.ST), id:4 \|vpiParent: \_t` |  | 1 | 1 | 0 / 1 | lrm_type_operator/testflags |  |
| 190 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:149 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr/testflags |  |
| 191 | ? | ? | `decompile: ref_typespec: (work@dut.u.z), id:233 \|vpiParent: ` |  | 1 | 1 | 0 / 1 | lrm_header_port_expr/default |  |
| 192 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:124 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map/testflags |  |
| 193 | ? | ? | `decompile: ref_typespec: (work@remap.IdTable.map_t), id:131 ` |  | 1 | 1 | 0 / 1 | param_2d_unpacked_default_map/default |  |
| 194 | ? | ? | `decompile: ref_typespec: (work@top.o), id:172 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | hier_child_param_read/testflags |  |
| 195 | ? | ? | `decompile: ref_typespec: (work@top.o), id:256 \|vpiParent: \_` |  | 1 | 1 | 0 / 1 | hier_child_param_read/default |  |
| 196 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:172 \|vpiPa` |  | 1 | 1 | 1 / 0 | PortActualFuncCall/default |  |
| 197 | ? | ? | `decompile: ref_typespec: (work@top.u.a_i.d_i), id:88 \|vpiPar` |  | 1 | 1 | 1 / 0 | PortActualFuncCall/testflags |  |
| 198 | ? | ? | `decompile: ref_typespec: , id:12202 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp/testflags |  |
| 199 | ? | ? | `decompile: ref_typespec: , id:12286 \|vpiParent: \_constant: ` |  | 1 | 1 | 0 / 1 | ibex_pmp/default |  |
| 200 | ? | ? | `decompile: udp_defn: work@dff_udp, id:10, line:3:1, endln:11` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential/default |  |
| 201 | ? | ? | `decompile: udp_defn: work@dff_udp, id:3, line:3:1, endln:11:` |  | 1 | 1 | 0 / 1 | lrm_udp_sequential/testflags |  |
| 202 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:10, line:3:1, endln:1` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational/default |  |
| 203 | ? | ? | `decompile: udp_defn: work@mux2_udp, id:3, line:3:1, endln:13` |  | 1 | 1 | 0 / 1 | lrm_udp_combinational/testflags |  |
| 204 | operation | operation | `\|vpiName` | golden-only | 1 | 1 | 1 / 0 | YosysBigSimEllip/default |  |
| 205 | ref_obj | part_select | `\|vpiDefName` | ours-only | 1 | 1 | 1 / 0 | InstanceArrayActualWhole/testflags |  |
| 206 | ref_typespec | <null> | `under func_call` | golden-only | 1 | 1 | 1 / 0 | MultiDimParamFuncCall/default |  |
