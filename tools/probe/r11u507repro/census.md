# r11u507 census: first divergence of every not-equal sv-tests row in the control sweep /tmp/int505 (base 71b211f37)

Script: tools/probe/r11u507repro/census507.py OUTDIR [CTL]. Run it from the checkout root, with
UHDM_CMP set (and STRICT_CMP set for the strict rows). It writes census_rows.json, which is
committed beside this file. The rows are every sv-tests DIFFERENT row (419) and every
STRICT_NOTEQUAL row (18) of /tmp/int505/svtests.csv; fenced names are excluded by word boundary.
The golden comes from the row's cmds.txt (the golden cache dir) and ours is the row's slang.uhdm.

How the head is read:
- DIFFERENT row: uhdm-cmp golden vs ours. The head is the LHS object kind and the RHS object kind,
  then the first `|vpi...` line of one block that is absent from the other, and which side has it.
  When RHS is `<null>`, the field column names the kind of the slot owner (`under <parent kind>`).
- STRICT row: uhdm-strictcmp's first differing field, with the A/B object kinds.
LHS / A is golden (Surelog v1.88).

| rank | LHS kind | RHS kind | first differing field | side | rows | by family | example |
|---|---|---|---|---|---|---|---|
| 1 | ref_typespec | <null> | `under operation` | golden-only | 356 | generated/basejump 355, generated/tnoc 1 | generated/basejump/bsg_async_BaseJumpSTL_bsg_async_credit_counter.sv |
| 2 | bit_var | assignment | `depth` | strict | 17 | generated/uvm-examples 17 | generated/uvm-examples/uvm_ac_config_db.sv |
| 3 | union_typespec | union_typespec | `\|vpiTagged` | golden-only | 11 | chapter-12 5, chapter-11 4, chapter-7 2 | chapter-11/11.9--tagged_union.sv |
| 4 | func_call | ref_obj | `\|vpiArgument` | golden-only | 8 | testbenches 8 | testbenches/uvm_agent_active.sv |
| 5 | operation | operation | `\|vpiOpType` | golden-only | 6 | generated/logical_equivalence_operator_sim 4, generated/binary_op 1, generated/simple_logical_operators_sim 1 | generated/binary_op/11.4.7--binary_op_log_equiv.sv |
| 6 | constant | constant | `\|vpiDecompile` | golden-only | 6 | generic 5, generated/hdlconv_std2017 1 | generated/hdlconv_std2017/hdlconvertor_std2017_p733.sv |
| 7 | operation | constant | `\|vpiParent` | golden-only | 4 | chapter-11 4 | chapter-11/11.3.6--assign_in_exp-sim.sv |
| 8 | constant | constant | `\|vpiSize` | golden-only | 3 | chapter-13 1, generated/fx68k 1, generated/hdlconv_std2017 1 | chapter-13/13.4.3--const-function.sv |
| 9 | logic_net | logic_net | `\|vpiName` | golden-only | 3 | generated/hdlconv_std2017 3 | generated/hdlconv_std2017/hdlconvertor_std2017_p469.sv |
| 10 | ref_obj | ref_obj | `\|vpiName` | golden-only | 2 | chapter-11 1, generated/hdlconv_std2017 1 | chapter-11/11.12--let_construct.sv |
| 11 | ref_obj | operation | `\|vpiName` | golden-only | 2 | chapter-11 2 | chapter-11/11.3.6--two_assign_in_expr-sim.sv |
| 12 | enum_typespec | enum_typespec | `\|vpiName` | golden-only | 2 | chapter-6 2 | chapter-6/6.19.2--enum_sequence.sv |
| 13 | module_inst | <null> | `under design` | golden-only | 2 | chapter-6 1, chapter-8 1 | chapter-6/6.20.3--parameter_type.sv |
| 14 | function | <null> | `under package` | golden-only | 2 | generated/hdlconv_std2017 2 | generated/hdlconv_std2017/hdlconvertor_std2017_p729.sv |
| 15 | logic_typespec | int_typespec | `\|vpiParent` | ours-only | 2 | generated/utd-sv 2 | generated/utd-sv/utd-sv_ctu_jtag_id.sv |
| 16 | part_select | operation | `\|vpiFullName` | golden-only | 1 | chapter-11 1 | chapter-11/11.4.12--concat_op-bit_select.sv |
| 17 | tagged_pattern | tagged_pattern | `\|vpiName` | golden-only | 1 | chapter-5 1 | chapter-5/5.11-arrays-key-index.sv |
| 18 | constant | constant | `value` | strict | 1 | chapter-5 1 | chapter-5/5.7.2-real-constants.sv |
| 19 | enum_const | enum_const | `\|BIN` | golden-only | 1 | chapter-6 1 | chapter-6/6.19--enum_xx.sv |
| 20 | struct_typespec | struct_typespec | `\|vpiSigned` | golden-only | 1 | chapter-7 1 | chapter-7/structures/packed/signed.sv |
| 21 | function | <null> | `under func_call` | golden-only | 1 | generated/easyUVM 1 | generated/easyUVM/top.sv |
| 22 | design | design | `\|vpiName` | golden-only | 1 | generated/hdlconv_std2017 1 | generated/hdlconv_std2017/hdlconvertor_std2017_p737.sv |
| 23 | design | design | `struct/order` |  | 1 | generated/rggen 1 | generated/rggen/rggen.sv |
| 24 | ? | ? | `decompile: ref_typespec: (work@scr1_pipe_ifu.SCR1_IFU_QUEUE_` |  | 1 | generated/scr1 1 | generated/scr1/scr1.sv |
| 25 | ref_typespec | <null> | `under int_typespec` | golden-only | 1 | generic 1 | generic/typedef/typedef_test_0.sv |
| 26 | typespec_member | typespec_member | `\|vpiName` | golden-only | 1 | generic 1 | generic/typedef/typedef_test_18.sv |

rows censused: 437 (DIFFERENT 419, STRICT_NOTEQUAL 18); distinct heads 26

By family: generated/basejump 355, generated/uvm-examples 17, chapter-11 12, generated/hdlconv_std2017 9, testbenches 8, generic 7, chapter-12 5, chapter-6 4, generated/logical_equivalence_operator_sim 4, chapter-7 3, chapter-5 2, generated/utd-sv 2, chapter-13 1, chapter-8 1, generated/binary_op 1, generated/easyUVM 1, generated/fx68k 1, generated/rggen 1, generated/scr1 1, generated/simple_logical_operators_sim 1, generated/tnoc 1

## The top heads

1. **ref_typespec under operation, ours null (356 rows: basejump 355, tnoc 1).** Golden v1.88 gives
   the unfolded RHS `operation` of a typed parameter the parameter's declared type as a
   vpiTypespec. This happens in the definition view, when an enum base range reads the parameter.
   In basejump that parameter is bsg_test/bsg_dramsim3_pkg.sv:5, `localparam int lg_max_cfgs =
   `BSG_SAFE_CLOG2(max_cfgs);`, read by `typedef enum bit [lg_max_cfgs-1:0]`. Every basejump row
   compiles that package. Source: Surelog 4764cf8ffb, CompileHelper::getObject
   (src/DesignCompile/CompileExpression.cpp:347-377), which stamps the typespec in place on the
   param_assign Rhs it returns. Grid: tools/probe/r11u507repro/cases/PT (see README). This head has
   several faces and is **not this pass**; it is the next pass.
2. **strict depth, bit_var vs assignment (17 rows: generated/uvm-examples).** The importer's copy
   of `uvm_component::m_set_cl_verb` (paren-less, TF-item locals) holds its own copy of each
   initialised local as the Lhs of the prepended declaration assignment. **This pass:**
   § tfItemInitLhsImportCopy507. All 17 rows are EQUAL on the patched binary.
3. union_typespec vpiTagged (11, chapters 7/11/12): tagged unions (by commit title, likely Surelog 67a4dc5b6d; not decoded here).
4. func_call vs ref_obj, vpiArgument (8, testbenches UVM): golden binds a static-method call, and
   ours keeps a ref_obj (probably pass 501's family on another call shape; not decoded here).
5. operation vpiOpType (6): `<->` (by commit title, likely Surelog 7f03cd70cd "Emit vpiIffOp"; not decoded here).
6. constant vpiDecompile (6, generic 5 + p733): constant folds.
7. operation vs constant, vpiParent (4, chapter-11 assign-in-expression): compound assignment as an
   expression (by commit title, likely Surelog fa0d4754d3; not decoded here).
8. constant vpiSize (3): const-function folds.
9. logic_net vpiName (3, hdlconv_std2017).
10. ref_obj vpiName (2).
