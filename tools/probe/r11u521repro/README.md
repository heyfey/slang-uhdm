# r11u521: five more faces of the call-evaluation stamp (golden ref_typespec, ours none, under a constant)

Base 182147173 (the v1.88 matrix, passes 494 to 520; the work started at 6a1c95e87 and was
re-applied and re-measured at 182147173). Cluster: census rank 1, `ref_typespec` on the golden side,
`<null>` on ours, under a `constant`. Five laws, all in src/TaskFuncEmit.cpp, all in the pass 497
replay (`Emu497` / `Trig497` / `stampEvalFuncLocals497`), extended rather than duplicated. No
independent verifier has run on this pass; no full tests/sweep.sh run (the master gates at landing).

## Sub-clusters (the 70 rows still CMP_NOTEQUAL at 6a1c95e87, golden constant's slot)

Heads re-run with uhdm-cmp at the base (LHS = golden): all 70 kept the same head. At 182147173
(control /tmp/int518): 68 keep it, 2 (genfor_unit_param_bound d/t) moved to `constant under range`
(pass 520).

| slot of the typed constant | view | rows | tests | this pass |
|---|---|---|---|---|
| function-body assignment Rhs | def | 17 | BlockingAssignRewrite, asym_ram_sdp_read_wider, asym_ram_sdp_write_wider, func_local_array, recursive_function_const_depth, MiniAmiq, Scoreboard (d), SeqDriver, SimpleUVM | PA, V, R, C |
| param_assign operand (struct-pattern member) | elab | 10 | GenerateElseBlockNestedIf, GenForIfaceLocalparamNestedGen, NoReducTypespec, cond_pattern_packed_struct_array_elem, genloop_inst_no_override_pkg_param_child | residue |
| range bound | elab 6, def 2 | 8 | GenForStructParamBound, genfor_unit_param_bound, unpacked_2d_row_port_actual, param_shadows_wildcard_import | residue |
| function-body operation operand | def | 6 | ArrayVarName, package_task_func, PatternInFunction | residue |
| param_assign Rhs (enum value typed by a formal) | def | 6 | ibex_ex_block, ibex_if_stage, typaram_sig_header_localparam | residue |
| return condition in a case item | def | 4 | FuncCase, const_func_case_chain | F |
| typespec_member default | def | 4 | StructParamFuncBodyFieldCompare, StructParamPatternInitCast | residue |
| call argument / cont_assign operand | def | 4 | PatternAsFunctionArgument, PkgParamAsFunctionArg | residue |
| struct-pattern parameter (testflags only) | | 3 | StructLocalParam t, StructParameter t, struct_param_field_wide t | residue |
| pattern / var init / case item / other | | 8 | BlackBePipeInt, func_port_implied_dir, ibex_tracer, pkg_param_table_varselect_partsel | residue |

## Laws (Surelog v1.88: third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp unless named)

1. **§ paramActInstVal521** (R11U521_PARAMACT_OFF). A call in a module / interface parameter's
   initializer, a module's declared range or a generate header runs with the INSTANCE's values:
   CompileHelper::EvalFunc (third_party/Surelog/src/DesignCompile/EvalFunc.cpp:48-85) reads
   values through the instance (getValue, Reduce::Yes), and evalFunc's set-args loop
   (:8413-8470) reduces each actual there, so an actual declared by an expression (`RATIO =
   maxWIDTH / minWIDTH`, `R = P * 2` under an override) or `f(A / B)` holds its value. The
   R11V497_PARAMACT_OFF definition-literal rule stays for a continuous assignment (a02, v11u497
   h09-h12 k24 k51). Abstains: a generate block's parameter (a16).
2. **§ evalFuncVarSelLhs521** (R11U521_VARSELLHS_OFF). `st[i][j] = 1'b1` (a var_select Lhs) is
   handled by no select arm of setValueInInstance (bit_select :7609, hier_path :7802), takes the
   plain-name `else` (:7814) and the stamp (:7882-7896) attaches local_vars[name], the whole
   local's declared type (array_typespec). A bit_select Lhs builds a fresh constant (v02 v03).
   Abstains on a begin-block local (v09 v11, r11u187 C c03, v11u187 C c11 c12: golden bare).
3. **§ evalFuncRecurse521** (R11U521_RECURSE_OFF). evalFunc (:8363) has no recursion guard, so a
   recursive call is evaluated down to the arm its valued actual selects; the replay now re-enters
   (depth limit 64) and a recursive function counts as pure for slang's own evaluation.
4. **§ pkgOutOfBlockRet521** (R11U521_OOBRET_OFF). An out-of-block class method defined in a
   package is a package-level paFunction_declaration (CompilePackage.cpp:213-218, the class_scope name in compileFunction CompileStmt.cpp
   :2869-2876, § pkgRetOobClassAndImportCloneTs127), its direct `return` compiled with the package's
   Reduce::Yes (CompileStmt.cpp:834-843): Trig497 takes its return calls like a package
   function's. In-class methods stay bare (c01-c03, c05-c08); a parameterized class abstains.
5. **§ evalFuncEnumCond521** (R11U521_ENUMCOND_OFF). The case arm (:8085-8110) and the if arms
   (:8111, :8128) reduce condition and items with reduceExpr, which reads enum constants and
   parameters: enum values hold their value in an `if`/`case` condition and case item, a bare
   parameter as a case item reads its value. An operation over a parameter in an `if` still stops
   the run (r11u497 d01 d03).

## Grid (golden = Surelog v1.88; verdict uhdm-cmp, then the strict comparator)

Pristine = /tmp/pris_182147173.bin. Gate copies: tests/probe/r11u521repro/cases (36, LAW files);
residues stay here in tools/probe/r11u521repro/cases (14).

| cells | pristine | law |
|---|---|---|
| PA a01 a03 a04 a06 a08-a12 a15 a17 | NOT_EQUAL | EQUAL |
| PA a05 (literal actual, control) | EQUAL | EQUAL |
| PA a02 (assign root), a07 (typed L), a13 (generate condition), a14 (override actual), a16 (generate-block parameter) | NOT_EQUAL | NOT_EQUAL |
| V v07 v10 v12 | NOT_EQUAL | EQUAL |
| V v09 v11 (begin-block local, abstains) | STRICT type | STRICT type |
| V v01 v04 v06 v08 | NOT_EQUAL | NOT_EQUAL (stamp now right; next head the elaborated actual `2'd3` decompile) |
| V v02 v03 (bit_select, no stamp) | NOT_EQUAL | NOT_EQUAL (same head as v01) |
| V v05 | NOT_EQUAL | NOT_EQUAL (golden folds the cont_assign through the local array) |
| R r01 r02 r03 r05 | NOT_EQUAL | EQUAL |
| R r06 | NOT_EQUAL | STRICT file (elaborated fold constant has no location) |
| R r04 (fib) | NOT_EQUAL | NOT_EQUAL (fold value INT vs our UINT) |
| C c04 | NOT_EQUAL | EQUAL |
| C c01-c03 c05-c08 (controls) | EQUAL | EQUAL |
| F f01-f03 f05-f07 | NOT_EQUAL | EQUAL |
| F f04 | NOT_EQUAL | NOT_EQUAL (golden's cont_assign Rhs IS the body literal r = 2, UINT, located; ours a fresh INT) |

## Measurements (binary = this patch at 182147173; control /tmp/int518)

Predicted before measuring (at 6a1c95e87): asym_ram_sdp_read_wider d/t, asym_ram_sdp_write_wider
d/t, BlockingAssignRewrite d/t, recursive_function_const_depth d/t, FuncCase d/t convert;
func_local_array d/t, MiniAmiq d/t, Scoreboard d, SeqDriver d/t, SimpleUVM d/t, const_func_case_chain
d/t head moves.

- uhdm2rtlil, 91 names (cluster + the R/V-shaped sources + 60 random CMP_EQUAL), 182 rows:
  asym_ram_sdp_read_wider d/t, asym_ram_sdp_write_wider d/t, recursive_function_const_depth d/t
  CMP_NOTEQUAL -> CMP_EQUAL (strict equal); no other change.
- Surelog suite, 47 names (cluster + the R/V/C-shaped sources), 94 rows: BlockingAssignRewrite d/t,
  FuncCase d/t, Scoreboard d, SimpleUVM d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal). Scoreboard
  and SimpleUVM were predicted as head moves only. Google testflags TIMEOUT -> SURELOG_FAIL is the
  golden side under this run's --timeout 600 (not this binary). Earlgrey_0_1 testflags: 82.3 s
  pristine, 86.9 s this binary.
- Probe, 1845 cases (300 random, every case under r11u497 r11u514 r11u515 v11u515 r11u516 v11u516
  r11u519 v11u519, every probe source with an out-of-block package method, a recursive function or
  a multi-index local write): 3 changes, all NOT_EQUAL -> EQUAL: r10uvm60repro/b5_negctl (R),
  r11u457repro/cases/KC/kc23 and v11u457repro/cases/VK/vk08 (C). (At 6a1c95e87 the first V law also
  moved r11u187 C c03, v11u187 C c11 c12 EQUAL -> NOT_EQUAL; the begin-block abstention fixed them.)
- sv-tests, 40 random rows: no change.
- Switch: R11U521_OFF=1 writes databases byte-identical to the pristine binary on all 50 grid
  sources.
- Converted rows: 13 (uhdm2rtlil 6, Surelog 7). Cluster census at this binary: 53 of the 70 rows
  keep the head, 13 EQUAL, func_local_array d/t move to `constant under cont_assign` (the elaborated
  fold, grid v05), genfor_unit_param_bound d/t `constant under range` (pass 520's move).

## Residues (first differing object, golden vs ours)

- MiniAmiq d/t, SeqDriver d/t: `bmatches = 0` stamped in svaunit_pkg's wildcard-import clone of
  uvm_pkg (`svaunit_pkg::uvm_leaf_scope`); the 497 post-pass's include-copy guard
  (R11V497_INCLDEF_OFF) skips a listing whose package is not the run's. Next: let a package that
  wildcard-imports the run's package through that guard (§ pkgRetOobClassAndImportCloneTs127 (b)).
- const_func_case_chain d/t: `F64: return 64;` of fp_width, called with a cast actual inside a for
  loop of get_conv_lane_formats.
- The struct-pattern member, range-bound, enum-parameter-typed-by-formal and typespec_member faces
  (table above): getValue re-attaches the declared typespec (Surelog 8dfd7792f8), not a body run.

## Evidence cases kept here (residues, one law each)

- f04_enum_items_assign: § evalFuncEnumCond521 (stamp right; the shared body literal as the cont_assign Rhs remains)
- a02_assign_div: § paramActInstVal521 abstains (continuous-assignment root)
- a07_typed_L: § paramActInstVal521 (stamp right; the typed-parameter fold width and typespec remain)
- a13_gen_cond: § paramActInstVal521 (stamp right; the generate condition's operation parent remains)
- a14_override_actual: § paramActInstVal521 (stamp right; the override actual typed by the formal remains)
- a16_genblock_param: § paramActInstVal521 abstains (generate-block parameter)
- r04_return: § evalFuncRecurse521 (the fold value INT vs UINT remains)
- v01_two_index: § evalFuncVarSelLhs521 (stamp right; the elaborated actual decompile remains)
- v02_one_index_unpacked: § evalFuncVarSelLhs521 abstains (bit_select Lhs)
- v03_one_index_packed: § evalFuncVarSelLhs521 abstains (bit_select Lhs)
- v04_two_index_packed2d: § evalFuncVarSelLhs521 (stamp right; the elaborated actual decompile remains)
- v05_loop_index: § evalFuncVarSelLhs521 (stamp right; the cont_assign fold through the local array remains)
- v06_three_index: § evalFuncVarSelLhs521 (stamp right; the elaborated actual decompile remains)
- v08_int_lit: § evalFuncVarSelLhs521 (stamp right; the elaborated actual decompile remains)
