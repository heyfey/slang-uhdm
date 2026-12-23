# r11u519: six laws from the STRICT_NOTEQUAL rows (function-run stamps, typed call-valued parameters, three spans)

Base 0543368e9 (the v1.88 matrix, passes 494 to 515). Implementer pass; no independent verifier
has run yet, no full tests/sweep.sh run (the master gates at landing). Golden = Surelog v1.88
(LHS, `-`); ours = slang-uhdm (RHS, `+`).

## Sub-clusters at the base (85 STRICT_NOTEQUAL row-modes: uhdm2rtlil 68 / 34 tests, Surelog 17 / 9 tests, fenced names dropped)

First differing object of every row by tools/uhdm-strictcmp on the base databases:

| sub-cluster | object, field | rows (tests) | taken |
|---|---|---|---|
| A `f = <lit>` in f, stamped by the 497 replay | ref_obj in the stamped typespec's range, fullname | 6 (function_loop, func_forloop_onehot, many_functions) | § evalFuncRetNameTs519 |
| B `return g();` folded, stamped with the caller's return type | logic_typespec under constant, line | 2 (ReturnFunctionCall) | § evalFuncNestedRetTs519 |
| C typed parameter = one call | typespec under the param_assign constant, line | 4 (func_clog2_const_eval; ArrayExprFuncArg stays) | § typedParamFoldTs519 |
| D attributes before an unnamed `begin` | begin, col | 2 (always_comb_attribute_instance) | § blockAttrSkipsToBegin519 |
| E `for (int i = 0, j = 7; ...)` | assignment endcol, int_typespec col | 2 (lrm_for_multi_init_step) | § forInitDeclListSpan519 |
| F non-ANSI `input signed [7:0] a;` | logic_typespec col | 2 (function_signed_implicit_port) | § tfItemSignedDimSpan519 |
| typed param valued by a call the replay does not finish | int_typespec line | 4 (func_longint_lcg_eval: the parameter's own ref_typespec retyped by the formal; func_pow_64bit_eval same) | residue |
| hier/gen-scope full names | bit_select / part_select / ref_obj / logic_net fullname | 14 (genscope_memory_dyn_index, genscope_struct_array_elem_member_write, iface_member_select_shadowed_by_local, inst_arr_dyn_read, iface_inst_port_from_iface_port_member, ibex_prefetch_buffer, concat_folded_replication_port_actual) | residue |
| type parameter of an instance | type_parameter fullname/span | 4 (positional_type_param, PositionalTypeParam) | residue |
| genvar-substituted / folded spans | constant, hier_path, bit_select col/endcol | 10 (unpacked_3d_subarray_actual: golden spans the folded product's left operand, iface_array_of_one_port_passthrough, packed_dim_index_is_part_select, param_unpacked_array_elem_bound, iface_member_named_pattern_width, packed_struct_array_row_select_single_outer) | residue |
| typeparam struct members | logic_typespec line | 4 (typeparam_struct_sibling_member_offset, typeparam_nested_member_port_actual) | residue |
| others | depth / name / type / file / line | ClogParam, ClogOfParamOfInstanceInitializedByStructMember, lrm_tristate_gates, LetFormalSubst (depth); FuncStruct (stamp names the alias target, golden the variable's `sha_word_t` alias copy); packed_typedef_elem_select (name); FuncStatic (pass 516), dyn_elem_field_ff_override, func_casez_wildcard_items (type); packed2d_ips_read (file); tf_formal_array_elem_select, IfGen3, MacroNoArgsParenText, yosys_issue_4871_multiline_string (line) | residue |

## Laws

All in the evaluator replay of pass 497 (src/TaskFuncEmit.cpp `stampEvalFuncLocals497`) or at
the span sites; each behind its switch, `R11U519_OFF` drops the pass.

- **§ evalFuncRetNameTs519** (`R11U519_RETNAMETS_OFF`, TaskFuncEmit.cpp, the assignment arm of
  stampTf). `f = <literal>` inside f stores under the function's NAME; evalFunc enters that name
  with the function's Return typespec (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8538-8550,
  `vars.emplace(name, funcReturnTypespec)`), and setValueInInstance stamps the literal with it
  (ExprEval.cpp:7882-7895). The ref_obj's binding is the separate return logic_var Surelog mints
  for the reference, whose typespec is another object (its range's WIDTH ref_obj carries a full
  name, the Return's does not): the base stamped with that one. A block or subroutine variable of
  the name wins (it is entered first). Extends § evalFuncLocalLitTs497.
- **§ evalFuncNestedRetTs519** (`R11U519_NESTRETTS_OFF`, the return arm). `return g();` folded by
  reduceExpr keeps the constant g's run stored under g's name (evalStmt's return arm,
  ExprEval.cpp:8263-8275, then :7882-7895), so it carries g's return type; the base stamped the
  caller's. The owner is the subroutine of the stamp's return variable, found in tf's listing.
- **§ typedParamFoldTs519** (`R11U519_TYPEDPARAMTS_OFF`, beside § paramFoldRetTs515). A typed
  parameter whose initializer is one call: the returned constant already carries the
  stored-under typespec, and the declared type attaches its own only to an Rhs with none
  (third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4330-4335). The elaborated param_assign
  Rhs gets a fresh ref_typespec (same full name) to the stored-under variable's typespec; the
  width stays the parameter's. Abstains: a call under an operator (golden keeps the parameter's
  own: T t07), an override from the instance (`.P(f(2))`, the call not inside the declaration:
  tests/probe/r11u497repro/cases/B/b16), a logic-vector parameter whose stored-under type is not
  logic (T t04), an Rhs whose typespec ours already writes unlocated or that a same-scope
  `assign y = P;` shares (writeCont_assign's in-place adjustSize, UhdmWriter.cpp:2251-2281;
  tests/probe/r11u515repro/cases/CA/p05), a call the replay does not finish.
- **§ blockAttrSkipsToBegin519** (`R11U519_BLKATTR_OFF`, StmtEmit.cpp, the unnamed Block arm).
  slang's block syntax covers the attribute instances in front of `begin`; Surelog compiles the
  statement after them (#4175) and the begin starts at its keyword. Labelled and named blocks
  are untouched (a06).
- **§ forInitDeclListSpan519** (`R11U519_FORDECLLIST_OFF`, StmtEmit.cpp, the for-loop variable
  arm). Surelog compiles `int i = 0, j = 7` as one For_variable_declaration
  (third_party/Surelog/src/DesignCompile/CompileStmt.cpp:3037-3066): every assignment is located on
  the whole declaration node and every variable is compiled from the shared Data_type. A run of
  untyped continuing declarators spans type keyword to last initializer; the continuing
  variables' typespec sits at the shared type. `int i = 0, int j = 7` keeps one span each (d02).
- **§ tfItemSignedDimSpan519** (`R11U519_TFSIGNDIM_OFF`, TypeEmit.cpp makeTypespec). Surelog
  v1.88's compileTfPortDecl (CompileStmt.cpp:1678-1700, #4261) skips the signing keyword of a
  non-ANSI subroutine port and locates the logic_typespec at the first packed dimension;
  without a dimension it spans the keyword (:1701-1707, the base's answer). ANSI formals (s04)
  and module ports are untouched.

## Grid (verdict: uhdm-cmp, then the strict comparator; base binary -> this pass)

Gate copies in tests/probe/r11u519repro/cases/<grid> (LAW files); residues stay in
tools/probe/r11u519repro/cases.

| grid | cases | base | this pass |
|---|---|---|---|
| FN (A) | f01 f04 f05 f07 f09 | STRICT_NOTEQUAL fullname | EQUAL |
| FN controls | f02 f03 f06 f08 | EQUAL | EQUAL |
| R (B) | r01 | STRICT_NOTEQUAL line | EQUAL |
| R | r04 control; r02 r03 residues | EQUAL; NOT_EQUAL decompile (the folded value, not the typespec) | same |
| T (C) | t01 t02 t03 t06 t08 t09 t10 t12 | STRICT_NOTEQUAL line/type | EQUAL |
| T | t04 control (abstains); t05 t07 t11 residues | EQUAL; NOT_EQUAL (t05: head moves to the `assign y = P` copy, toward) | same |
| AB (D) | a01-a05 | STRICT_NOTEQUAL col | EQUAL |
| AB | a06 named control | EQUAL | EQUAL |
| FD (E) | d01 d03 d05 | STRICT_NOTEQUAL endcol | EQUAL |
| FD | d02 control; d04 residue | EQUAL; NOT_EQUAL decompile | same |
| TS (F) | s01 s03 s05 s06 | STRICT_NOTEQUAL col | EQUAL |
| TS | s04 ANSI control; s02 residue | EQUAL; NOT_EQUAL decompile | same |

`R11U519_OFF` reads the base verdict on every grid case.

## Measurement (binary law2 = this patch; base = pristine 0543368e9; harness = the main checkout's verify_golden.py / check_svtests.py, the worktree's check_probe.py)

Rows: the 43 STRICT_NOTEQUAL tests, the shape-scan predictions and 60 random CMP_EQUAL uhdm2rtlil
tests (110 tests, 220 row-modes); the 9 STRICT_NOTEQUAL Surelog tests, predictions and 30 random
(44 tests, 88 row-modes); probe: 300 random cases plus every r11u497/v11u497/r11u514/r11u515/
v11u515/r11u502/r11u247/r11u200 case and this pass's (606); sv-tests: 40 random EQUAL rows plus the
for-loop and attribute chapters (48).

| set | base | this pass | movers |
|---|---|---|---|
| uhdm2rtlil (220) | CMP_EQUAL 136, STRICT_NOTEQUAL 68 | 152, 52 | 16 conversions STRICT_NOTEQUAL -> CMP_EQUAL (both modes): function_loop, func_forloop_onehot, many_functions, ReturnFunctionCall, func_clog2_const_eval, always_comb_attribute_instance, lrm_for_multi_init_step, function_signed_implicit_port; byte movers 18 = those plus typaram_sig_header_localparam d/t (CMP_NOTEQUAL, dump diff 548 -> 542 lines, toward) |
| Surelog (88) | CMP_EQUAL 65, STRICT_NOTEQUAL 17 | same | byte movers 8: ArrayExprFuncArg, EvalFunc, EvalFuncCont (dump-identical: typespec identity only), TfPortSignedImplicit (CMP_NOTEQUAL, dump diff 15 -> 9, toward); no status change |
| probe (606) | EQUAL 517 | EQUAL 519 | r11u515repro/cases/P/p04_typed_int_return and p05_typed_logic_assign STRICT_NOTEQUAL -> EQUAL; r11u497repro/cases/A/a03_param_call and r11u515repro/cases/CA/p04_typed_int_return STRICT_NOTEQUAL line(2) -> line(1) (toward); this pass's 35 cases EQUAL; none away |
| sv-tests (48) | EQUAL 48 | EQUAL 48 | none |

Predicted by name before the measurement: the eight converting uhdm2rtlil tests, ArrayExprFuncArg,
r11u515 P p04/p05, TfPortSignedImplicit, AlwaysAttrInstance and UnitForLoop (both unmoved: a
named block; a class method's for loop already right). ArrayExprFuncArg did not convert: the
replay does not finish `MAX_VADDR_CNT(VADDR, CNT)` (an unpacked-array formal), so the law
abstains. Unpredicted: typaram_sig_header_localparam, EvalFunc, EvalFuncCont, a03, CA/p04, all
toward or dump-identical.

Controls: `R11U519_OFF` is byte-identical to the base binary on all 308 corpus row-modes and on
every grid and r11u515/r11u497 case run; each `R11U519_<LAW>_OFF` alone restores the base bytes
on its own grid (T t12 also needs RETNAMETS: its `f = 0`). Two refinements came out of the
first measurement (law1 -> law2): the override abstention (r11u497 B/b16 had read EQUAL ->
STRICT_NOTEQUAL) and the unlocated/shared-Rhs abstention (r11u515 CA/p05 had read EQUAL ->
NOT_EQUAL).

## Residues

- ArrayExprFuncArg d/t: the call the replay does not finish (above).
- func_longint_lcg_eval, func_pow_64bit_eval d/t: the definition parameter `Seed`'s own
  ref_typespec points at the formal `seed`'s int_typespec (15:45) where golden keeps its own
  (8:13); no R11U pass switch moves it (an unswitched evaluator retype); not decoded.
- FuncStruct d/t: the stamp on `sigma_0 = 32'h...` names the typedef `hmac_pkg::sha_word_t`,
  golden the variable's `sha_word_t` alias copy; the binding our replay reads is not decoded.
- Grid residues (tools/probe/r11u519repro/cases): R r02/r03 (wider nested return: the folded
  value differs), T t05 (the `assign y = P` copy), t07 (call under an operator), t11 (generate
  scope fold), FD d04 (logic loop variables), TS s02 (`input signed a;`: decompile).
- The other sub-clusters of the table above, not attempted.
