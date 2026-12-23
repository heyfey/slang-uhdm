# r11u522 — constant-vs-constant decompile/size heads and constant-vs-operation decompile (census ranks 2, 3, 6): eight laws

Base cf86e76e6 (v1.88 matrix, passes 494-519 landed). Pristine = scratchpad pris_cf86e76e6.bin; this pass's binary
built in /tmp/wt_r11u522 (Release, in-tree deps). Verdict = uhdm-cmp, then uhdm-strictcmp. Direction in every
table: LHS / `-` = golden (Surelog v1.88), RHS / `+` = ours. No independent verifier has run on this pass yet.

## Sub-clusters at the base (census ranks 2, 3, 6 rows re-run on the pristine binary, default mode)

Of the census rows, 30 + 16 + 14 = 60 tests were still not equal in the HEAD control (the others reached
CMP_EQUAL in passes 516-519). Re-run: surelog 23 CMP_NOTEQUAL; uhdm2rtlil 34 CMP_NOTEQUAL + 3 STRICT_NOTEQUAL
(func_downward_loop, func_unused_local_undriven, func_formal_elem_member_dyn_read: pass 516's STRICT faces).
First divergence by the constant's context and value form:

| sub-cluster | tests | law | after this pass |
|---|---|---|---|
| A. keyword / typedef CAST folds in a continuous assignment or parameter (rank 6: golden constant, ours the vpiCastOp) | CastLogic, StructParameterInitializedWithPatternAndReferenced, unbased_unsized, unbased_unsized_param, PatternFieldParamDefault, pattern_field_param_default, DivisionOfSize | § topTypeCastFolds522, § castLogicArm522, § keywordCastArms522, § structPatParamCastFolds522, § sizeCastXzFill522 | 4 tests CMP_EQUAL (8 rows); PatternFieldParamDefault / pattern_field_param_default -> STRICT_NOTEQUAL (name); DivisionOfSize residue (size cast of a concat, HEX vs UINT) |
| B. a pattern wider than 64 bits (golden BIN `<w>'b`, ours `<w>'d<dec>` / UINT:0) | PatternAssignWide, DefaultPatternPackedWords, param_default_pattern_packed_words | § patWideBin522, § ovRefWideBin522 | PatternAssignWide CMP_EQUAL; the other two move to their next face |
| C. a typed parameter read by a continuous assignment whose value is a packed-table element (golden `16'b<bits>`, ours bare bits) | PackedTableFlatSelect, pkg_table_flat_multi_index | § caReuseOrigNarrow522 | next face: the element typespec (golden the table typespec's span with the inner range, ours an unlocated [31:0]) |
| D. range bounds through struct-param members / folded calls (size 32 vs 64, ours operation) | CastStructMemberSize, ibex_cs_registers, FuncInModule, Scr1SvTests, ibex_dummy_instr | none | residue |
| E. evaluated-call value forms (INT vs UINT, array-element fold value, sharing) | EvalFunc, FuncLocalArrayElemFold, func_local_array_elem_fold, TfItemUnpackedLocal, CompoundAssignRhsAlias, Rggen, BlackParrotComplex, TypeParamPortBits, typeparam_port_bits_localparam | none | residue (pass 516's H) |
| F. unsized literal sizes in the definition listing | yosys_issue_6305_wide_unsized_literal, yosys_issue_6346_unsized_literal_bit31, func_local_dyn_indexed_partsel_write, func_local_packed2d_outer_partselect | none | residue |
| G. package table element / other single tests | PkgParamElemSelect, pkg_param_elem_select, pkg_packed2d_localparam_elem_addr_decode, genscope_param_table, packed_param_array_elem_if_arm, iface_member_packed_elem_select, CastSize64, PartSelectDeclRange, string_param_with_space, reordered_pattern_param_override, param_array_wildcard, AnonEnumRanged, ParamUnsignedLiteralSignext, RealLiteralSeparators, lrm_parameter_signed, ComplexExprSize, ParamDefaultRefsComplexOverride, struct_array_param_pattern, param_packed_2d_elem_select_int_typespec, WildcardCastFold, genscope_cond_fold_runtime_arm, bits_type_param, genfor_local_unpacked_array_pattern_assign, real_param_condition, typedef_2d_unpacked_elem_select, typedef_unpacked_array_elem_select, yosys_issue_6406_sv_casts | none | residue |

## The laws (R11U522_OFF drops the pass; with it set, every grid database is the pristine binary's, md5)

| law | switch | site | rule (Surelog / UHDM source) | abstains |
|---|---|---|---|---|
| § topTypeCastFolds522 | R11U522_TOPCAST_OFF | src/ExprEmit.cpp tryFoldConst (`foldTypeCasts` gate) | UhdmWriter::writeCont_assign (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2126-2165) reduces a bound whole-name Lhs's operation Rhs for every instance, top included; ExprEval's vpiCastOp arm (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:5615-5935) mints a constant for int/longint/shortint/integer/bit and (v1.88) logic targets; adjustSize sizes it to the Lhs. The top module's keyword cast of a LITERAL (or, for `logic'`, an unbased '0/'1) now folds as a child's did. It also opens tryFoldConst's parameter fold for the same shape (c16, c20 elaborated param_assigns now golden). | a parameter operand (§ paramCast's road), a call (srlgEvalFuncFolds), a unary minus (`logic'(-1)` stays), a signed based literal under `logic'`, byte/time/real |
| § castLogicArm522 | R11U522_CASTLOGICARM_OFF | src/EmitHelpers.h castElabFoldsTarget (index marker in src/ExprEmit.cpp) | UHDM ffc047f / Surelog 1eaac1fb1d: the cast arm's uhdmlogic_typespec branch (ExprEval.cpp:5856-5925) folds `logic'`, `reg'` and a named one-range logic vector typedef to UINT at the typespec width (`logic'(5)` -> 1, `size_t'(13)` -> 5), where § castElabFoldTargetKinds' v1.87 grid kept the operation | a typedef of a multi-range or two-state vector, struct, enum |
| § keywordCastArms522 | R11U522_KWCASTARM_OFF | src/ExprEmit.cpp tryFoldConst | `byte'` / `time'` have no arm (operation stays, also in a child instance, where ours folded); `bit'` mints BIN:<operand&1>, size 1, no decompile (ExprEval.cpp:5713-5719), which adjustSize does not widen (CompileHelper.cpp:4503-4512) | parameter contexts (`paramCtx`) |
| § structPatParamCastFolds522 | R11U522_STRUCTPATCAST_OFF | src/ModuleEmit.cpp emitContAssigns (`paramCast` package-typedef fence) | the cast arm folds a struct assignment pattern reached through its parameter (foldPatternToConstant, ExprEval.cpp:5622-5651): `int'(pkg::Sel)` with `Sel = '{addr: ...}` -> UINT:3 at the Lhs width | a struct parameter whose initializer is not a pattern; the vector-typedef half of the fence stays |
| § sizeCastXzFill522 | R11U522_SIZECASTXZ_OFF | src/ExprEmit.cpp tryFoldConst (unknown-value branch) | a size cast of 'x/'z keeps the literal's binary image padded with its MSD (ExprEval.cpp:5807-5830, UHDM 81a92ac/3c2fb71); adjustSize zero-extends an x/z binary constant into the Lhs, decompile `<w>'b<bits>` (CompileHelper.cpp:4413-4450) | parameter contexts; an Lhs narrower than the cast |
| § patWideBin522 | R11U522_PATWIDEBIN_OFF | src/ParamEmit.cpp (typed-parameter pattern fold) | Surelog 8505cd807d, CompileHelper::expandPatternAssignment logic_typespec arm (CompileHelper.cpp:6125-6155): `nbits > 64` writes BIN:<bits>, vpiBinaryConst, decompile `<w>'b<bits>` (<= 64 stays UINT `<w>'d<v>`, const type unset) | a struct (w07), a typedef'd element (packed_array_typespec arm), <= 64 bits (w03) |
| § ovRefWideBin522 | R11U522_OVREFWIDEBIN_OFF | src/ParamEmit.cpp (override actual encoding) | § elabOvRefAsmBinConst's inheritance for a wide packed logic formal: an override actual that is a bare reference to a parameter whose elaborated constant is that BIN copies it, `<w>'b<bits>` (golden u_m.RepWidths); the HEX arm stays for other wide values | any other actual |
| § caReuseOrigNarrow522 | R11U522_REUSEORIG_OFF | src/ModuleEmit.cpp § elabCaReusesParamValueConst | adjustSize's orig_size is `c->VpiSize()` (CompileHelper.cpp:4387); NetlistElaboration mints the elaborated parameter constant from the instance Value (NetlistElaboration.cpp:536-570), value size and typespec: a 16-bit table element under `int unsigned K` keeps `16'b<bits>` when a 16-bit Lhs reads it (ours truncated by the declared 32 and dropped the prefix) | a constant wider than its parameter (the replication cell p9 keeps the declared width) |

## Golden grid (tools/probe/r11u522repro/cases residues; tests/probe/r11u522repro/cases gate cases)

| grid | case | pristine | this pass |
|---|---|---|---|
| C | c01_logic_lit | CMP_FAIL | STRICT_EQUAL |
| C | c02_child | STRICT_EQUAL | STRICT_EQUAL |
| C | c03_keywords | CMP_FAIL | STRICT_EQUAL |
| C | c04_param | STRICT_EQUAL | STRICT_EQUAL |
| C | c05_typedef | STRICT_EQUAL | STRICT_EQUAL |
| C | c06_signal | STRICT_EQUAL | STRICT_EQUAL |
| C | c07_unbased | CMP_FAIL | STRICT_EQUAL |
| C | c08_structparam | CMP_FAIL | STRICT_EQUAL |
| C | c09_logic_vec | CMP_FAIL | STRICT_EQUAL |
| C | c10_nested | STRICT_EQUAL | STRICT_EQUAL |
| C | c11_keywords_child | CMP_FAIL | STRICT_EQUAL |
| C | c12_struct_target | CMP_FAIL | CMP_FAIL |
| C | c13_gen_scope | CMP_FAIL | CMP_FAIL |
| C | c14_logic_signed | CMP_FAIL | STRICT_EQUAL |
| C | c15_reg | CMP_FAIL | STRICT_EQUAL |
| C | c16_param_ctx | CMP_FAIL | CMP_FAIL (next face) |
| C | c17_pkd_typedef | CMP_FAIL | CMP_FAIL |
| C | c18_child_typedef | STRICT_EQUAL | STRICT_EQUAL |
| C | c19_netdecl | STRICT_EQUAL | STRICT_EQUAL |
| C | c20_param_kw | CMP_FAIL | CMP_FAIL (next face) |
| T | t01_pkg_ca, t03_mod_table, t06_single_index, t07_narrow_lhs | CMP_FAIL | CMP_FAIL (decompile right; next face the element typespec) |
| T | t02_pkg_noca, t04_untyped | CMP_FAIL | CMP_FAIL (unchanged) |
| T | t05_logic_param | STRICT_NOTEQUAL (endcol) | STRICT_NOTEQUAL (endcol) |
| T | t08_bin_lit_param | CMP_FAIL | STRICT_EQUAL |
| W | w01_wide128 w02_default96 w04_65bits w05_localparam_default w06_ca_wide w08_override | CMP_FAIL | STRICT_EQUAL |
| W | w03_exact64 w07_wide_struct | STRICT_EQUAL | STRICT_EQUAL |

The 24 EQUAL cells are gate cases (tests/probe/r11u522repro, LAW files); check_probe.py on this pass's binary:
EQUAL 24 of 24, strict equal 24. Each switch alone changes exactly its own cells (md5): PATWIDEBIN w01 w02 w04 w05
w06 w08; OVREFWIDEBIN w08; TOPCAST c01 c03 c07 c09 c14 c15 c16 c20; STRUCTPATCAST c08; SIZECASTXZ c07; REUSEORIG
t01 t03 t06 t07 t08; CASTLOGICARM c01 c07 c09 c14 c15 c16 c20; KWCASTARM c03 c11.

## Movers

Predicted by name (fence-filtered source scans, before measuring): CastLogic, StructParameterInitializedWithPatternAndReferenced,
unbased_unsized, unbased_unsized_param, PatternAssignWide, DefaultPatternPackedWords, param_default_pattern_packed_words,
PackedTableFlatSelect, pkg_table_flat_multi_index, PatternFieldParamDefault, pattern_field_param_default; shape
candidates without a change expected: ClassScope, FuncNoArgs, FuncStructVal, LogicCast, PackedEnumArrayPattern, rp32,
ParameterPackedArray(+SurelogSubstitution), param_packed_array_subst, Shortreal, enum_values, pkg_pattern_param_func_actual_width.

Measured on this pass's binary against the HEAD control rows (`--filter`, both modes):

| stage | rows | regressions | conversions | changes |
|---|---|---|---|---|
| surelog (23 cluster tests + 9 candidates, fenced names absent) | 58 | 0 | 2: PatternAssignWide d/t | 2: PatternFieldParamDefault d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL (name) |
| uhdm2rtlil (37 cluster + 12 candidates + 60 random CMP_EQUAL) | 206 | 0 | 8: CastLogic, StructParameterInitializedWithPatternAndReferenced, unbased_unsized, unbased_unsized_param (d/t) | 2: pattern_field_param_default d/t -> STRICT_NOTEQUAL (name) |
| probe (300 random + every case under r11u497, r11u503, r11u515, v11u515, r11u516, v11u516, r11u519, v11u519: 367) | 667 | 0 | 0 | 0 |
| sv-tests (40 random) | 40 | 0 | 0 | 0 (utd-sv_ctu_jtag_id DIFFERENT in the control too) |

Every mover was predicted; DefaultPatternPackedWords, param_default_pattern_packed_words, PackedTableFlatSelect and
pkg_table_flat_multi_index stay CMP_NOTEQUAL on their next face. No full sweep was run by this pass.

## Residues (first differing object, golden first)

- C c12: `s_t'(8'h5a)` (struct target) golden keeps the operation, ours folds UINT:90 (pre-existing, tryFoldConst's
  named-type road). c17: `bv_t'(21)` (two-state vector typedef) golden BIN:1 size 1 (the bit arm), ours UINT:5.
  c13: gen-scope `logic'(1)` golden folds, ours keeps the operation (the gen-scope route is UhdmAdjuster's).
  c16 / c20: the elaborated folds now match; the DEFINITION view's cast typespec of a named typedef cast in a
  parameter initializer is golden logic_typespec (size_t), ours integer_typespec (size-cast reading).
- T t01 t03 t06 t07: the param constant's typespec is golden the element typespec (the table typespec's span,
  innermost range, ranges located), ours an unlocated logic [31:0] minted in exportDesign's post-pass; t02/t04:
  the definition var_select span and the untyped parameter's typespec.
- DefaultPatternPackedWords / param_default_pattern_packed_words: next face (the gen-scope localparam
  `RepWidths[d-2]` typespec, int vs logic). PatternFieldParamDefault / pattern_field_param_default: STRICT name.
- Sub-clusters D-G as tabled, untouched.
