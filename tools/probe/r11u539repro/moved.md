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
