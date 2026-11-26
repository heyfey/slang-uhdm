# r11u547: v1.88's own-parameter shadowing, ANSI UDP headers, `var` and type-parameter arrays, three names and a file

This is an implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). The work started at fd6796083. It was rebased onto 95901f1f8 (pass 544) and then onto 63dd0f712
(pass 546). Every number below is from 63dd0f712, against control /tmp/int546. Direction in every note: LHS / `-` / golden =
Surelog v1.88; RHS / `+` = ours.

## Census heads taken (c862089fc census, re-read at base)

| rank | head | rows taken | law |
|---|---|---|---|
| 37 | udp_defn under design, ours-only | lrm_udp_combinational, lrm_udp_sequential | § udpAnsiNoIoDecl547 |
| 54 | module_inst vpiLocalParam, ours-only | ff_dead_both_branches, ff_dead_guarded_reset | § ownParamDropsImportCopy547, § ownParamNoImportFold547, § ownParamPhantomElabPa547 |
| 55 | module_inst vpiSize, ours-only | local_param_shadows_import, LocalParamShadowsImport (moved, residue below) | the same three |
| 52 | module_inst under design, golden-only | VarPortUnpackedDim | § varPortUnpackedIsArrayVar547 |
| 53 | module_inst under module_inst, golden-only | typaram_struct_array_elem_read, typaram_struct_array_pattern_write | § typeParamArrLeafIsVar547 |
| 40 | constant file (strict) | genfor_unit_param_bound | § unitParamBoundCloneUseFile547 |
| 46 | indexed_part_select fullname (strict) | PackedTableRangeTail, pkg_param_table_varselect_partsel | § pkgQualVsIpsColons547 |

## Laws

`R11U547_OFF` drops all eight.

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § udpAnsiNoIoDecl547 | R11U547_UDPANSINOIO_OFF | src/UhdmExporter.cpp buildUdpDefn | CompileModule::collectUdpObjects_ (third_party/Surelog/src/DesignCompile/CompileModule.cpp:268) makes the io_decl vector only on paUdp_port_list. The output and input declaration cases (:287, :314) only fill an io_decl that is already there | An ANSI UDP header (`primitive p(output y, input a)`) and the `(.*)` form have no vpiIODecl at all. Abstains without syntax. |
| § ownParamDropsImportCopy547 | R11U547_OWNDROPSIMP_OFF | src/ParamEmit.cpp emitParameters, the occurrence loop | DesignComponent::insertParameter (src/Design/DesignComponent.cpp:230-239) replaces the imported clone. dropImportedUhdmParameter (:248-270) erases the scope's vpiImported parameter and param_assign of that name. The reverse order is the skip at CompileHelper.cpp:203-209 / :251-256 | A parameter the scope declares itself (a header, body, port or type parameter) removes every materialized import copy of the same name from the definition listing. |
| § ownParamNoImportFold547 | R11U547_SHADOWNOFOLD_OFF | src/TypeEmit.cpp wildcardPkgParamNamed9 | the same replacement: getValue/getParameter read the own parameter | The v1.87 shadowed-import folds (§ shadowedImportParamFold, § shadowedImportBoundFold and their siblings) abstain when the instance body or package declares the name itself. A def-view read stays `ref_obj work@m.N`. |
| § ownParamPhantomElabPa547 | R11U547_PHANTOMPA_OFF | the occurrence loop (kept as an assign-only occurrence), a post-pass after the elaborated sort, and a design-final drain next to drainImportCloneLocalCopies175 | NetlistElaboration::elab_parameters_ (NetlistElaboration.cpp:217) walks the C++ getParamAssignVec(), which the drop does not touch. It rebuilds each entry at its own span (:451-456) with the instance's value: a scalar at :525-560, a pattern as a clone of getComplexValue at :271-283 | The elaborated instance keeps a param_assign at the package assign's span. Its vpiLhs is the own parameter. A scalar keeps the import's constant span and takes the own value. When the own parameter is not a port parameter, that constant also takes the own typespec, and a cont-assign fold of the name sits at the phantom's span. A pattern value is a copy of the own Rhs, and the copy's typespec keeps its actual. Not in a package. |
| § varPortUnpackedIsArrayVar547 | R11U547_VARPORTARR_OFF | src/TypeEmit.cpp unpackedArrayLeafIsNet; src/ModuleEmit.cpp the elaborated array_var arm | CompileHelper.cpp:2149-2158 (ANSI) and :1790-1797 (non-ANSI) unwrap the Variable_dimension. The Signal is setVar() (:2175) | `output var logic [W-1:0] o [N]` is an elaborated array_var of logic_vars, where the same port without `var` is an array_net. A non-ANSI port declaration's array_var and vpiReg sit at the header name. |
| § typeParamArrLeafIsVar547 | R11U547_TPARRVAR_OFF | unpackedArrayLeafIsNet; emitArrayVar's element kind | NetlistElaboration::elabSignal (:2177-2195) starts a named type as a var. The struct member scan (:2245-2257) reads the typespec compiled for the name, which for an overridden type parameter is not the bound struct | An unpacked array whose element is an OVERRIDDEN `parameter type`, bound to a packed struct or a 4-state vector, is an array_var, as a body variable and as a port. A struct element is a struct_var. A type parameter on its default stays a net: ta07 here, plus five tests/probe cases that the first draft broke (r11u107repro/grid u01, u02, u05; r11u149verify n07; r11u206repro e17). |
| § unitParamBoundCloneUseFile547 | R11U547_UNITCLONEFILE_OFF | src/TypeEmit.cpp unitParamBoundClone520 | CompileExpression.cpp:3790-3794: `populateCoreMembers` on the USING file's FileContent | The clone of a `$unit` parameter's Rhs used as an unpacked bound has the use site's vpiFile. It had kept the Rhs file under setLoc's keep-a-set-file rule. |
| § pkgQualVsIpsColons547 | R11U547_VSIPSCOL_OFF | src/ExprEmit.cpp, the var_select trailing indexed_part_select | UHDM ComputeFullName (BaseClass.cpp:100) over a parent chain that reaches the package (`::` for the whole chain), the shape § pkgSelIdxRefColons254 measured on a reference | The trailing indexed part select of `pkg::P[i][j +: w]` is named `pkg::P::pkg::P::pkg::P` at any select depth. An elaborated continuous assignment whose Rhs is an operation keeps the dotted name of its re-built copy (§ castRhsClonePerInst176). A plain part select keeps its name. |

Switch check: 54 grid cases (39 moved plus 15 left here), run with `R11U547_OFF` and again with all
eight switches set. In all 108 runs the database is byte-identical to the pristine 63dd0f712
binary's. Delete the output file before each run, because `-o` does not truncate it.

## Grid (cmp/strict on pristine 63dd0f712 -> this pass)

The cases moved to tests/probe/r11u547repro/cases. Each has a LAW file.

| group | cases | pristine | this pass |
|---|---|---|---|
| UA (ANSI UDP) | ua01 comb, ua02 seq, ua04 uninstantiated, ua05 mixed; ua03 non-ANSI control | NOT_EQUAL x4; ctl EQUAL | EQUAL x5 |
| SH (own parameter shadows an import) | sh01 header param, sh02 body localparam, sh03 body import then param, sh04 param then import, sh06 range + override, sh08 struct cfg (the ff_dead shape), sh11 ips width, sh12 for bound, sh13 decl dim, sh14 equal values; sh09, sh10, sh15, sh16 controls | NOT_EQUAL x10; ctl EQUAL | EQUAL x14 |
| VP (`var` port arrays) | vp01 ANSI out, vp02 ANSI in, vp03 non-ANSI, vp06 one-bit elements; vp04 control | NOT_EQUAL x4; ctl EQUAL | EQUAL x5 |
| TA (type-parameter arrays) | ta01 body struct, ta02 port struct, ta03 struct with enum, ta05 port vector; ta04, ta06, ta07 (child on the default) controls | NOT_EQUAL x4; ctl EQUAL | EQUAL x7 |
| UF (`$unit` bound from an include) | uf01 size, uf02 ranges; uf03 control | STRICT_NOTEQUAL x2; ctl EQUAL | EQUAL x3 |
| PQ (qualified ips names) | pq01 two levels, pq02 three levels, pq03 beside a signal, pq04 always_comb descending, pq05 constant concat | STRICT_NOTEQUAL x5 | EQUAL x5 |

## Residues (left here, cases under tools/probe/r11u547repro/cases)

| case | first difference (golden / ours) |
|---|---|
| SH sh05_unit_import | `$unit` import shadowed by a module parameter: a param_assign constant differs (the unit import is materialized twice, § modUnitImportParamsTwice196; the phantom count was not decoded) |
| SH sh07_pkg_reimport | a package declaring a name it wildcard-imports: the module_inst listing differs (package-side drop not measured) |
| VP vp05_two_dims | `output var logic [3:0] o [2][3]`: the port's array_typespec, on pristine as well |
| FR fr01, fr03, fr04 | a function-local packed array of a struct or enum typedef bounded by a package parameter: golden keeps `N-1` as an operation over a ref_obj, ours folds it (on pristine too, with further element-kind differences); fr02, fr05 (logic vectors) are EQUAL controls |
| PS ps01, ps03, ps04, ps06 | the index ref_obj of `pkg::P[i]`: golden `sp::T::i`, ours `work@dut.i` (census head 11, pkg_param_elem_select). ps02 (operand), ps05 (imported) and ps07 (constant) are EQUAL controls. Not landed: the operand / whole-Rhs split is not decoded |

The census rows that are still open after this pass:

| row | first difference |
|---|---|
| local_param_shadows_import, LocalParamShadowsImport | the shadow is gone. Next is the own `parameter copro_t CoproInstr [NbInstr]` (copro_t a type parameter bound to `p::copro_t`): its array_typespec element is golden struct_typespec / ours logic_typespec |
| ff_dead_*, typaram_*, lrm_udp_*, VarPortUnpackedDim, genfor_unit_param_bound, PackedTableRangeTail, pkg_param_table_varselect_partsel | converted |
| packed2d_ips_read | elaborated `ram_word_t [WAYS-1:0] rdata`: the typedef's folded left bound has no location in golden / `RAM_BITS-1`'s span in ours |
| BitsSelectedMember (d), genscope_memory_dyn_index, pkg_param_elem_select, TypeParamRelayNameCapture, typeparam_relay_name_capture | ref_obj full names cached by Surelog under a different parent chain (not taken) |
| AssignmentPatternInAssignmentPattern, concat_folded_replication_port_actual, cond_pattern_packed_struct_array_elem, typaram_typedef_2d, typeparam_cast_port_actual | ref_typespec full names (rank 10), one mechanism per row (not taken) |
| iface_member_select_shadowed_by_local, genscope_struct_array_elem_member_write | bit_select full name inside a hier_path omits the generate scope (rank 38) |
| genscope_member_partsel_func_bound, iface_array_elem_member_partsel, hierpath_packed_elem_field_partsel, iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough, dyn_elem_member_slice_compound_write, struct_port_array_elem_member_partsel | hier_path name / span renderings (ranks 24, 44, 45), not taken |
| ansi_grouped_typedef_port_dims, iface_array_port_elem_member_elem_read | logic_net order (rank 48) |
| typeparam_struct_member_width, yosys_issue_6401_union_signed_cast, foreach_typeparam_packed_array_elems, func_struct_array_member_cond_write, iface_genscope_func_method_call, inst_written_array_net_dead_dyn_read | multi-cause (ranks 35, 52, 30) |

## Measurements (binary built from this patch on 63dd0f712; control /tmp/int546)

- My rows, uhdm2rtlil (34 tests x 2 modes): 16 row-modes converted to CMP_EQUAL: ff_dead_both_branches,
  ff_dead_guarded_reset, genfor_unit_param_bound, lrm_udp_combinational, lrm_udp_sequential,
  pkg_param_table_varselect_partsel, typaram_struct_array_elem_read and
  typaram_struct_array_pattern_write, each d/t. No other row changed.
- My rows, Surelog suite (6 x 2): 4 converted, PackedTableRangeTail d/t and VarPortUnpackedDim d/t.
  No other row changed.
- Predicted movers, written before measuring: the rows above, plus every tests/probe case with a module
  parameter that shadows a wildcard-imported package parameter. A scanner over tests/probe found 103 such
  cases, and at control 102 of them read NOT_EQUAL. No ANSI UDP or `var` unpacked port appears in
  tests/probe, sv-tests or the corpora other than the rows above. A text-scan false positive,
  lrm_var_keyword (packed only), did not move.
- Probe, 2280 cases: the 103 shadow cases, 300 random cases, every tests/probe case naming a UDP, a
  `var` port, a type parameter or an include, and the 39 cases of this pass. 65 moved NOT_EQUAL -> EQUAL
  and 10 moved NOT_EQUAL -> STRICT_NOTEQUAL, all in the shadow set (now 66 EQUAL, 10 STRICT_NOTEQUAL,
  27 NOT_EQUAL of the 103). No other case changed status or strict field. The 39 cases of this pass all
  read EQUAL.
- 60 random CMP_EQUAL uhdm2rtlil rows x 2 modes: 120 of 120 unchanged.
- 40 random sv-tests rows: EQUAL 40 of 40, 0 regressions.
