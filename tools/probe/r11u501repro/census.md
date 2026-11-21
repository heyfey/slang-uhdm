# r11u501 census: first uhdm-cmp divergence over the control sweep /tmp/int498 (base cc7a03478)

Script: tools/probe/r11u501repro/census501.py (run from the checkout root with UHDM_CMP and
SURELOG set; writes census_rows.json into the directory it is given). It runs uhdm-cmp golden
vs ours on every not-equal row and reduces the head to (LHS object kind, first `|vpi...` line of
the LHS block absent from the RHS block, or the reverse). LHS is golden (Surelog v1.88).

Rows: every probe NOT_EQUAL case (1882), every uhdm2rtlil CMP_NOTEQUAL row (640), every sv-tests
DIFFERENT row (562), and the Surelog CMP_NOTEQUAL rows whose test is in results/golden_surelog.csv
(the v1.87 baseline) minus the fenced names (93 of 227: 6 fenced rows excluded, 128 rows of tests
new in v1.88 are not in the baseline and were not censused).

| rank | head object | first differing field | side | all | probe | surelog | uhdm2rtlil | sv-tests | example |
|---|---|---|---|---|---|---|---|---|---|
| 1 | constant | vpiDecompile | golden-only | 411 | 319 | 6 | 80 | 6 | BinarySize/default |
| 2 | func_call | vpiFunction | golden-only | 177 | 17 | 9 | 0 | 151 | BuildUVMPkg/default |
| 3 | func_call | vpiArgument | golden-only | 163 | 161 | 0 | 2 | 0 | class_static_method_param/default |
| 4 | logic_typespec | vpiRange | golden-only | 127 | 93 | 8 | 26 | 0 | Earlgrey_0_1/default |
| 5 | constant | vpiParent | golden-only | 95 | 89 | 2 | 4 | 0 | FuncStructVal/default |
| 6 | ref_typespec | vpiName | golden-only | 93 | 89 | 0 | 4 | 0 | typeparam_cast_bound_type/default |
| 7 | hier_path | vpiActual | golden-only | 91 | 73 | 2 | 16 | 0 | OneNetModPort/default |
| 8 | constant | vpiSize | golden-only | 79 | 44 | 8 | 24 | 3 | ComplexExprSize/default |
| 9 | module_inst | vpiName | golden-only | 66 | 62 | 0 | 4 | 0 | instance_array_port_slice/default |
| 10 | union_typespec | vpiTagged | golden-only | 62 | 47 | 2 | 2 | 11 | TaggedPattern/default |
| 11 | packed_array_typespec | vpiRange | golden-only | 44 | 34 | 0 | 10 | 0 | enum_array_unpacked_elem_write/default |
| 12 | array_var | vpiArrayType | golden-only | 44 | 41 | 0 | 2 | 1 | func_scope_local_array/default |
| 13 | operation | vpiOpType | golden-only | 43 | 7 | 0 | 30 | 6 | dyn_packed_row_write_ff/default |
| 14 | hier_path | vpiFullName | golden-only | 34 | 26 | 0 | 8 | 0 | func_formal_struct_field_select_rmw/default |
| 15 | struct_typespec | vpiSigned | golden-only | 30 | 23 | 0 | 6 | 1 | struct_access/default |
| 16 | logic_net | vpiName | golden-only | 29 | 18 | 2 | 6 | 3 | SequenceInst/default |
| 17 | logic_typespec | vpiElemTypespec | golden-only | 26 | 24 | 2 | 0 | 0 | LogicTypespec/default |
| 18 | ref_obj | vpiName | golden-only | 26 | 6 | 4 | 12 | 4 | UnitElabBlock/default |
| 19 | logic_typespec | UINT | golden-only | 25 | 25 | 0 | 0 | 0 | r11u427repro/cases/OT/ot11 |
| 20 | begin | vpiFullName | golden-only | 23 | 21 | 0 | 2 | 0 | func_nonansi_local_init/default |
| 21 | module_inst | vpiImported | ours-only | 20 | 20 | 0 | 0 | 0 | r11u260repro/cases/S/s20_size_cast |
| 22 | operation | vpiName | golden-only | 18 | 17 | 1 | 0 | 0 | YosysBigSimEllip/default |
| 23 | logic_typespec | vpiName | golden-only | 18 | 2 | 0 | 16 | 0 | func_nested_case_no_default/default |
| 24 | class_typespec | vpiName | ours-only | 18 | 18 | 0 | 0 | 0 | r10uvm145repro/g145_b_kind |
| 25 | constant | UINT | golden-only | 17 | 17 | 0 | 0 | 0 | r10earl63repro/c2_head63 |
| 26 | tagged_pattern | vpiName | golden-only | 13 | 4 | 4 | 4 | 1 | PatternAssignInteger/default |
| 27 | constant | vpiParent | ours-only | 13 | 13 | 0 | 0 | 0 | r11u276repro/cases/RK/rk04_fold_xor |
| 28 | ? | decompile: ref_typespec: (work@m.w), id:... | - | 13 | 13 | 0 | 0 | 0 | r11u405repro/cases/SC/sc01 |
| 29 | operation | vpiParent | golden-only | 12 | 2 | 0 | 6 | 4 | asgn_expr_sv/default |
| 30 | ref_obj | vpiFullName | golden-only | 11 | 7 | 0 | 4 | 0 | arraycells/default |

rows censused: 3177 = probe 1882, surelog 93, uhdm2rtlil 640, sv-tests 562; distinct heads 904

Sub-clusters of the top three (detail by LHS kind -> RHS kind):

- rank 1 `constant` / `vpiDecompile`: scattered constant-folding faces (golden constant vs ours
  operation 175, constant with a different value or encoding 176, vs func_call / sys_func_call
  / ref_obj 60): wildcard and unbased literals, `'0` widths, signed literals, `$bits` of a type
  parameter under an override (pass 500), function folds. Many rules, no single law.
- rank 2 `func_call` / `vpiFunction` (177): golden `func_call (Cls::f)` linked to the class's
  function, ours the v1.87 bare `ref_obj (Cls::f)`. 160 are `process::self()` (UVM, 151 sv-tests
  + 9 Surelog rows), 17 probe cases `C::mk()` / `item::sget()` / `cp#(...)::g()`. One Surelog
  commit: bc5730cbe4. **This pass.**
- rank 3 `func_call` / `vpiArgument` (163): 119 golden `func_call` in a `return` where ours has
  the callee's inlined operation (`return f(x)` in a package function, r11u300 RF), 44 others.

