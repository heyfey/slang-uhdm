# r11u539 census: first divergence of every not-equal Surelog-suite and uhdm2rtlil row at 9e7fd8fa6

Rows: every CMP_NOTEQUAL and STRICT_NOTEQUAL row of the 9e7fd8fa6 control (fenced names dropped by word
boundary inside rowfilter.py and census510.py, never printed): 80 Surelog tests and 259 uhdm2rtlil tests
(339 tests). They were run again through the main checkout's scripts/verify_golden.py (`--mode both`,
`--jobs 3`, the databases kept) with the pristine 9e7fd8fa6 binary. Every status matched the control
(0 of 678 rows differ). 668 rows are not equal: Surelog 126 CMP_NOTEQUAL + 28 STRICT_NOTEQUAL, uhdm2rtlil
436 CMP_NOTEQUAL + 78 STRICT_NOTEQUAL. They fall under 182 heads. Heads come from pass 510's script
(census510.py here, with pass 506's exclusion list emptied; LHS = golden, Surelog v1.88).

    python3 tools/probe/r11u539repro/rowfilter.py <control>/surelog.csv filt_surelog.txt   # and uhdm2rtlil
    JOBS=3 STRICT_CMP=build/uhdm-strictcmp python3 tools/probe/r11u539repro/census510.py <workdir> <workdir>
    python3 tools/probe/r11u539repro/census_table.py census_rows.json tools/probe/r11u528repro/census.md
    python3 tools/probe/r11u539repro/claims.py census_rows.json /tmp/r11u536.patch /tmp/r11u537.verified.patch
    python3 tools/probe/r11u539repro/moved.py tools/probe/r11u528repro/census_rows.json census_rows.json

The full table of 182 heads is table.md (with pass 510's cause column), and the claims column for the
top 40 is claims.md. The column "passes 528-538" lists every pass whose README names one of the head's
tests by word boundary. Passes 528-535 are read from this tree, 536 from /tmp/r11u536.patch and 537 from
/tmp/r11u537.verified.patch. Pass 538 (package pattern parameters, signed defparams) had no patch to read.
"moved by 537" counts the census rows whose status changed in the gate of pass 537's landing (fd1081876,
control /tmp/int537): 21 rows (Surelog 4, uhdm2rtlil 17), listed in moved537.json. 19 of them are in rank 1.
The other two are EvalFunc d/t (`integer_typespec / line / strict`, to CMP_EQUAL).

## Ranked heads (top 40 of 182)

| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | examples | passes 528-538 naming its tests (pass: tests) | unnamed | moved by 537 (rows) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under constant` | golden-only | 45 | 24 | 12 / 33 | ArrayVarName, BlackBePipeInt, const_func_case_chain | 530: 3; 534: 1; 537: 24 | 0 | 19 |
| 2 | constant | constant | `\|vpiDecompile` | golden-only | 38 | 19 | 14 / 24 | bits_type_param, BlackParrotComplex, CastSize64 | 529: 2; 532: 1; 533: 5 | 11 |  |
| 3 | constant | constant | `\|vpiSize` | golden-only | 22 | 11 | 16 / 6 | AnonEnumRanged, CastStructMemberSize, ComplexExprSize | 533: 4 | 7 |  |
| 4 | operation | constant | `\|vpiOpType` | golden-only | 20 | 10 | 2 / 18 | bits_pkg_typedef_alias, func_packed_enum_array_reverse, genvar_param_slice_by_struct_array_member | 531: 9 | 1 |  |
| 5 | ref_typespec | ref_typespec | `fullname` | strict | 14 | 7 | 4 / 10 | AssignmentPatternInAssignmentPattern, concat_folded_replication_port_actual, cond_pattern_packed_struct_array_elem | 530: 2; 535: 1; 537: 1 | 4 |  |
| 6 | constant | ref_obj | `\|vpiDecompile` | golden-only | 12 | 6 | 2 / 10 | array_var_elem_copy_field_write, dyn_packed_row_nonzero_lsb_idx, elem_copy_field_write_alias | 531: 6; 532: 1 | 0 |  |
| 7 | constant | operation | `\|vpiDecompile` | golden-only | 10 | 5 | 2 / 8 | DivisionOfSize, FuncInModule, genfor_local_unpacked_array_pattern_assign | 531: 5; 534: 1 | 0 |  |
| 8 | int_typespec | int_typespec | `line` | strict | 10 | 5 | 2 / 8 | ArrayExprFuncArg, func_local_2d_unpacked_array, func_local_typedef_unpacked_array | 529: 1; 531: 1 | 3 |  |
| 9 | logic_net | <null> | `under module_inst` | golden-only | 10 | 5 | 0 / 10 | fill_const_instance_port, func_zero_arg_reads_signal, iface_array_member_dyn_field | 529: 1; 535: 2 | 2 |  |
| 10 | ref_typespec | <null> | `under operation` | golden-only | 10 | 6 | 8 / 2 | CastAssignmentPattern, iface_struct_field_param_width, NestedFuncSameFormal | 530: 6; 532: 1 | 0 |  |
| 11 | ref_obj | ref_obj | `fullname` | strict | 9 | 5 | 3 / 6 | BitsSelectedMember, genscope_memory_dyn_index, pkg_param_elem_select | 528: 1 | 4 |  |
| 12 | constant | constant | `endcol` | strict | 8 | 4 | 0 / 8 | func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr |  | 4 |  |
| 13 | constant | constant | `\|vpiParent` | golden-only | 8 | 4 | 4 / 4 | FuncStructVal, ibex_alu, pkg_func_case_return_by_name | 537: 1 | 3 |  |
| 14 | constant | operation | `\|vpiSize` | golden-only | 8 | 4 | 2 / 6 | fold_one_bit_op_width, genvar_exprfold_ancestor_shadow, typeparam_cast_bound_type |  | 4 |  |
| 15 | logic_typespec | logic_typespec | `name` | strict | 8 | 4 | 4 / 4 | FuncStruct, packed_typedef_elem_select, pattern_field_param_default |  | 4 |  |
| 16 | logic_typespec | packed_array_typespec | `struct/order` |  | 8 | 4 | 2 / 6 | packed_2d_row_single_index, typeparam_bits_ancestor_member, typeparam_cast_in_genblock |  | 4 |  |
| 17 | logic_typespec | struct_typespec | `\|vpiName` | golden-only | 8 | 4 | 0 / 8 | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu |  | 4 |  |
| 18 | operation | <null> | `under param_assign` | golden-only | 8 | 4 | 2 / 6 | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select |  | 4 |  |
| 19 | constant | constant | `\|INT` | golden-only | 6 | 3 | 0 / 6 | negative_lsb_range_select, paramod_override_inlined_localparam, union_array_elem_member_write |  | 3 |  |
| 20 | enum_const | <null> | `under enum_typespec` | golden-only | 6 | 3 | 0 / 6 | ibex_top, ibex_top_tracing, varsel_flat_alias_elem_write | 534: 2; 535: 2 | 1 |  |
| 21 | func_call | <null> | `under assignment` | golden-only | 6 | 3 | 0 / 6 | genscope_func_stream_slice_param, genscope_func_typedef_multirange, prim_lfsr_perm |  | 3 |  |
| 22 | gen_scope_array | gen_scope_array | `\|vpiName` | golden-only | 6 | 3 | 4 / 2 | GenBlockSiblingNames, GenerateUnnamed, jeras_tcb_gpio |  | 3 |  |
| 23 | hier_path | hier_path | `\|vpiFullName` | golden-only | 6 | 3 | 0 / 6 | genscope_member_partsel_func_bound, hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel |  | 3 |  |
| 24 | int_typespec | int_typespec | `\|vpiParent` | golden-only | 6 | 3 | 0 / 6 | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base |  | 3 |  |
| 25 | io_decl | <null> | `under function` | golden-only | 6 | 3 | 0 / 6 | comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write, tf_formal_member_write_in_branch |  | 3 |  |
| 26 | logic_typespec | logic_typespec | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_nested_case_no_default, stamped_gen_param, struct_param_indexed_member_read |  | 3 |  |
| 27 | operation | operation | `\|vpiSize` | golden-only | 6 | 3 | 0 / 6 | pkg_param_cast_width, typedef_2d_unpacked_elem_select, typedef_unpacked_array_elem_select |  | 3 |  |
| 28 | package | package | `\|vpiName` | ours-only | 6 | 3 | 2 / 4 | enum_funcsized_member_replication, PackedEnumArrayPattern, param_dyn_elem_select |  | 3 |  |
| 29 | packed_array_typespec | logic_typespec | `\|vpiRange` | golden-only | 6 | 3 | 0 / 6 | enum_array_unpacked_elem_write, ff_whole_array_reset_varselect_elem_write, unpacked_array_typedef_packed_elem |  | 3 |  |
| 30 | ref_obj | constant | `\|vpiName` | golden-only | 6 | 3 | 0 / 6 | func_struct_array_member_cond_write, iface_genscope_func_method_call, inst_written_array_net_dead_dyn_read | 531: 3 | 0 |  |
| 31 | ref_typespec | <null> | `under ?` | golden-only | 6 | 3 | 0 / 6 | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default |  | 3 |  |
| 32 | ref_typespec | <null> | `under logic_typespec` | golden-only | 6 | 3 | 0 / 6 | packed_typedef_elem_leaf_width, typaram_pav_dims, typedef_chain_dims | 535: 1 | 2 |  |
| 33 | struct_typespec | logic_typespec | `\|vpiPacked` | golden-only | 6 | 3 | 0 / 6 | relayed_typeparam_dependent_default, struct_arrayfield_nested_read, struct_member_typeparam_array |  | 3 |  |
| 34 | bit_select | bit_select | `fullname` | strict | 4 | 2 | 0 / 4 | genscope_struct_array_elem_member_write, iface_member_select_shadowed_by_local |  | 2 |  |
| 35 | constant | bit_select | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | DefaultPatternPackedWords, packed_param_array_elem_if_arm |  | 2 |  |
| 36 | constant | constant | `file` | strict | 4 | 2 | 0 / 4 | genfor_unit_param_bound, packed2d_ips_read | 531: 1 | 1 |  |
| 37 | constant | func_call | `\|vpiDecompile` | golden-only | 4 | 2 | 0 / 4 | func_local_array, packed_func_formal_elem_width |  | 2 |  |
| 38 | constant | hier_path | `\|vpiDecompile` | golden-only | 4 | 2 | 2 / 2 | GenIfStructParamPartSelect, param_struct_field_partsel |  | 2 |  |
| 39 | constant | operation | `\|UINT` | golden-only | 4 | 2 | 2 / 2 | cva6_struct_param_field, StructParamFieldRange |  | 2 |  |
| 40 | hier_path | hier_path | `endcol` | strict | 4 | 2 | 0 / 4 | iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough |  | 2 |  |

## Rank 2 split (constant / constant / `vpiDecompile`, 38 rows, 19 tests)

| face | tests | golden | ours (pristine) | this pass |
|---|---|---|---|---|
| a for loop accumulating in a constant function, folded in a cont_assign | FuncLocalArrayElemFold, TfItemUnpackedLocal, func_local_array_elem_fold | the computed value (216172782113783809, 13835058061724614657) | the pre-loop literal `0` (the replay skipped the loop) | § callFoldStateUnknown539: all 6 rows CMP_EQUAL and strict-equal; downstream func_local_array_elem_fold DIVERGENT -> IDENTICAL |
| an unbased fill literal in a function body (`m[S-1:1] = '0`, `'1`) | func_local_packed2d_outer_partselect, func_local_dyn_indexed_partsel_write, func_formal_struct_field_select_rmw | `'0` / `'1`, size -1 | sized bits (24 zeros, `1111`, `1`) | residue (pass 522 F); downstream STATUS_DIFF, EQUIVALENT, IDENTICAL |
| `$bits` of a type parameter / typed struct parameter | TypeParamPortBits, typeparam_port_bits_localparam, bits_type_param | 64'b... BIN / `3` | decimal UINT / `50` | residue (passes 500, 516 H) |
| single-test value forms | BlackParrotComplex, CastSize64, PartSelectDeclRange, Rggen, genscope_cond_fold_runtime_arm, genscope_param_table, iface_member_packed_elem_select, param_array_wildcard, reordered_pattern_param_override, yosys_issue_6406_sv_casts | | | residue (pass 516 I); downstream param_array_wildcard DIVERGENT |

## Movement since pass 528's census (5da6720e2 -> 9e7fd8fa6)

"gone" means the row is no longer CMP_NOTEQUAL or STRICT_NOTEQUAL at 9e7fd8fa6.

| head at 5da6720e2 (pass 528) | rows then | same head now | other head now | gone (equal) | tests gone |
|---|---|---|---|---|---|
| ref_typespec / <null> / `under constant` / golden-only | 51 | 45 | 4 | 2 | NoReducTypespec |
| constant / constant / `\|vpiDecompile` / golden-only | 40 | 38 | 0 | 2 | string_param_with_space |
| constant / constant / `\|vpiSize` / golden-only | 28 | 22 | 0 | 6 | lrm_parameter_signed, yosys_issue_6305_wide_unsized_literal, yosys_issue_6346_unsized_literal_bit31 |
| operation / constant / `\|vpiOpType` / golden-only | 20 | 18 | 0 | 2 | InstArraySizeExpr |
| ref_typespec / <null> / `under operation` / golden-only | 14 | 10 | 2 | 2 | ImportedDoubleCastedParameter |
| constant / operation / `\|vpiDecompile` / golden-only | 14 | 10 | 4 | 0 |  |
| package / <null> / `under design` / golden-only | 14 | 4 | 6 | 4 | pkg_packed2d_localparam_elem_addr_decode, PkgParamElemSelect |
| ref_obj / constant / `\|vpiName` / golden-only | 12 | 6 | 2 | 4 | CastStructPatternParam, param_struct_pattern_cast_child_const |
| constant / ref_obj / `\|vpiDecompile` / golden-only | 10 | 10 | 0 | 0 |  |
| logic_net / logic_net / `\|vpiNetType` / ours-only | 10 | 2 | 6 | 2 | lrm_var_keyword |
| logic_net / logic_net / `\|vpiNetType` / golden-only | 8 | 0 | 3 | 5 | array_default_struct_pattern, BitsSelectedMember, struct_array_elem_field_read |
| logic_typespec / logic_typespec / `name` / strict | 8 | 8 | 0 | 0 |  |
| constant / constant / `\|vpiParent` / golden-only | 8 | 8 | 0 | 0 |  |
| operation / <null> / `under param_assign` / golden-only | 8 | 8 | 0 | 0 |  |
| logic_typespec / packed_array_typespec / `struct/order` /  | 8 | 8 | 0 | 0 |  |
| logic_net / <null> / `under module_inst` / golden-only | 8 | 8 | 0 | 0 |  |
| constant / constant / `endcol` / strict | 8 | 8 | 0 | 0 |  |
| logic_typespec / struct_typespec / `\|vpiName` / golden-only | 8 | 8 | 0 | 0 |  |
| int_typespec / int_typespec / `line` / strict | 6 | 6 | 0 | 0 |  |
| gen_scope_array / gen_scope_array / `\|vpiName` / golden-only | 6 | 6 | 0 | 0 |  |
| package / package / `\|vpiName` / ours-only | 6 | 6 | 0 | 0 |  |
| ref_typespec / ref_typespec / `fullname` / strict | 6 | 6 | 0 | 0 |  |
| ref_typespec / ref_typespec / `\|vpiName` / golden-only | 6 | 0 | 6 | 0 |  |
| ref_obj / ref_obj / `fullname` / strict | 6 | 6 | 0 | 0 |  |
| ref_typespec / <null> / `under ?` / golden-only | 6 | 6 | 0 | 0 |  |
| io_decl / <null> / `under function` / golden-only | 6 | 6 | 0 | 0 |  |
| packed_array_typespec / logic_typespec / `\|vpiRange` / golden-only | 6 | 6 | 0 | 0 |  |
| logic_typespec / logic_typespec / `\|vpiName` / golden-only | 6 | 6 | 0 | 0 |  |
| int_typespec / int_typespec / `\|vpiParent` / golden-only | 6 | 6 | 0 | 0 |  |
| func_call / <null> / `under assignment` / golden-only | 6 | 6 | 0 | 0 |  |
| hier_path / hier_path / `\|vpiFullName` / golden-only | 6 | 6 | 0 | 0 |  |
| enum_const / <null> / `under enum_typespec` / golden-only | 6 | 6 | 0 | 0 |  |
| ref_typespec / <null> / `under logic_typespec` / golden-only | 6 | 4 | 0 | 2 | iface_method_call_type_param_inst |
| constant / constant / `\|INT` / golden-only | 6 | 6 | 0 | 0 |  |
| operation / operation / `\|vpiSize` / golden-only | 6 | 6 | 0 | 0 |  |
| struct_typespec / logic_typespec / `\|vpiPacked` / golden-only | 6 | 6 | 0 | 0 |  |
| sys_func_call / sys_func_call / `\|STRING` / golden-only | 4 | 4 | 0 | 0 |  |
| port / hier_path / `depth` / strict | 4 | 4 | 0 | 0 |  |
| constant / bit_select / `\|vpiDecompile` / golden-only | 4 | 4 | 0 | 0 |  |
| constant / hier_path / `\|vpiDecompile` / golden-only | 4 | 4 | 0 | 0 |  |

All 723 pass-528 rows: same head 629, other head 39, gone 55; rows not in pass 528's census: 0 (0 tests)
