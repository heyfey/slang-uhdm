# r11u551: four laws on names and spans: type-parameter cast typespecs, package selects in parameter values, interface-array left sides, generate-process trailing selects

This is an implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). The work started at 9fe8049a6 and was moved onto 04310a0c7 (pass 548) before the
final build and measurement. Every number below is from 04310a0c7, against control /tmp/int548. Direction in every
note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Census heads taken (census549, re-read at base)

| census rank | head | rows taken | law |
|---|---|---|---|
| 6 | ref_typespec fullname (strict) | TypeParamCastBoundType, typeparam_cast_port_actual | § connCastTsTypeParamName551 |
| 46 | var_select endcol (strict) | PackedTableFlatSelect, pkg_table_flat_multi_index | § pkgVarSelParamSpan551 |
| 29 | hier_path endcol (strict) | iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough | § lhsIfaceElemHpSpan551 |
| 21 | bit_select fullname (strict) | iface_member_select_shadowed_by_local | § genProcTrailSelName551 |

That is 14 rows (7 tests x 2 modes), all STRICT_NOTEQUAL -> CMP_EQUAL/equal.

## Laws

`R11U551_OFF` drops all four.

| law | switch | site | Surelog / UHDM | rule |
|---|---|---|---|---|
| § connCastTsTypeParamName551 | R11U551_CASTTSTPNAME_OFF | src/ModuleEmit.cpp, inside § connCastTsNamedByPort193 | CompileExpression.cpp:3440-3447: the paCast arm writes the type parameter's name on the cast's ref_typespec (`isTypeParameterName`), so ComputeFullName (UHDM templates/BaseClass.cpp:100) ends with that name | In an elaborated port actual, a cast to a TYPE PARAMETER names its typespec reference `<inst>.<formal>.<param>` (`work@dut.u.u_dyn.sid_i.sid_t`). § 193's `<inst>.<formal>` stays for every unnamed reference: a typedef, a package typedef, a width and a keyword cast. |
| § pkgVarSelParamSpan551 | R11U551_VSPARAMSPAN_OFF | src/ExprEmit.cpp, the nested element-select var_select builder (§ pkgWrittenQualSelBase41 SITE 2) | CompileExpression.cpp:3477-3520, the paPackage_scope arm in elab mode, positions its object on the Package_scope node (`populateCoreMembers(child, child, ..)`, :3505) | In a parameter value (`inParamInit`), a multi-level element select of a package-qualified parameter (`tp::T[1][0]`) spans the qualifier `tp::` alone. It applies to a localparam, a header parameter, under a cast, as an operand, and at three levels. A continuous assignment and an imported base keep the whole span. |
| § lhsIfaceElemHpSpan551 | R11U551_LHSIFACEHP_OFF | src/ExprEmit.cpp, the procedural assignment Lhs (next to § newLhsSelSpan437) | compileComplexFuncCall (CompileExpression.cpp:7096-7108 the leading `f[0]` bit_select, :7362-7375 the trailing ref_obj with `VpiFullName(the_name)`) | A procedural Lhs through an interface-array element (`f[0].v`, `f[1].w[0]`, `p[i].v` through an interface-array port) spans the leading name alone. Its trailing ref_obj is named with the whole path. A trailing element select is a bit_select at its index, also named with the whole path. |
| § genProcTrailSelName551 | R11U551_GENPROCTRAIL_OFF | src/ExprEmit.cpp, the interface member element-select hier_path (next to § ifaceMemberTrailIdxNamesByPath147) | golden STORES the ComputeFullName of the chain Surelog compiled the process under, generate scope included | In a generate block's definition-view process (`defGenProcessEmit`), the trailing bit_select of an interface member path (`p.v[i]`, `f.v[i]`) is named `<gen scope>.<path>.<member>` (`work@sub.g.p.v[i].v`). Ours stored nothing, and our chain reaches the module without the generate scope. |

Switch check: the 32 grid cases (29 moved, 3 left here) were run with `R11U551_OFF` and again with all four
switches set. In all 64 runs the database is byte-identical to the pristine 04310a0c7 binary's. Each output was deleted
before its run.

## Grid (probe status on pristine 04310a0c7 -> this pass)

The cases moved to tests/probe/r11u551repro/cases. Each has a LAW file.

| group | cases | pristine | this pass |
|---|---|---|---|
| CT (cast typespec name) | ct01 type param port actual, ct03 as operand, ct05 type param on default; ct02 typedef, ct04 package typedef, ct06 width, ct07 keyword controls | STRICT_NOTEQUAL x3; ctl EQUAL | EQUAL x7 |
| VS (package select in a parameter value) | vs01 localparam, vs02 cast, vs03 header parameter, vs08 operand, vs09 three levels; vs05 continuous assign, vs10 imported controls | STRICT_NOTEQUAL x5; ctl EQUAL | EQUAL x7 |
| HL (interface-array Lhs) | hl01 member, hl02 member element, hl06 always_ff, hl08 generate index, hl09 array port; hl03 struct array, hl04 struct member, hl05 continuous assign, hl07 scalar interface, hl10 scalar port controls | STRICT_NOTEQUAL x5; ctl EQUAL | EQUAL x10 |
| GP (generate-process trailing select) | gp01 generate-for port, gp03 generate-if, gp05 instance; gp02 continuous assign, gp04 module level controls | STRICT_NOTEQUAL x3; ctl EQUAL | EQUAL x5 |

The worktree's scripts/check_probe.py with `--filter r11u551repro` reads 29 EQUAL on this pass. On pristine it reads
13 EQUAL and 16 STRICT_NOTEQUAL.

## Residues (left here, cases under tools/probe/r11u551repro/cases)

| case | first difference (golden / ours) |
|---|---|
| VS vs04_one_level_ctl | one level `tp::T[1]` in a localparam: golden bit_select 6:37-6:38 (the index), ours 6:31-6:39 (on pristine too, not decoded) |
| VS vs06_pkg_localparam | a localparam of another package `tp::T[1][1]`: NOT_EQUAL, golden ref_obj `up::tp::T` (pristine too) |
| VS vs07_genblock | a localparam in a generate block: NOT_EQUAL at a logic_typespec vpiInstance (pristine too) |

Census heads that were read and not taken (one test each, the mechanisms did not batch):
- rank 6: AssignmentPatternInAssignmentPattern (golden ref_typespec `work@top`, ours empty), concat_folded_replication_port_actual and cond_pattern_packed_struct_array_elem (golden empty, ours a scoped name), struct_arrayfield_nested_read, typaram_typedef_2d.
- rank 7: typeparam_relay_name_capture and TypeParamRelayNameCapture. Golden keeps three copies of a type parameter's default logic_typespec, each parented at its use (typespec_member `data`, two ref_typespecs). Ours shares one copy under the type_parameter, so the W ref reads `data_t.W`. pkg_param_elem_select is the pass 547 PS residue. BitsSelectedMember has further struct_net / array_net differences.
- rank 42: ClogParam and ClogOfParamOfInstanceInitializedByStructMember. Golden reuses the parent's param_assign (13:19) and its hier_path for the child's `Depth`; ours builds new ones.
- rank 21: genscope_struct_array_elem_member_write. A struct path in a generate process: golden names its bit_select through the chain at the select span, ours with the path name at the index.
- rank 61: yosys_issue_4871_multiline_string. Surelog ends a multi-line string token on its first line (start column + token length).

## Measurement (final binary, rebased on 04310a0c7)

- My rows (38 Surelog + 125 uhdm2rtlil tests x 2 modes): Surelog conversions 4 (PackedTableFlatSelect, TypeParamCastBoundType x 2 modes). uhdm2rtlil conversions 10 (iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough, iface_member_select_shadowed_by_local, pkg_table_flat_multi_index, typeparam_cast_port_actual x 2 modes). 0 regressions, 0 changes.
- 60 random CMP_EQUAL uhdm2rtlil rows x 2 modes (in the same uhdm2rtlil run): 0 regressions, 0 changes.
- 300 random tests/probe cases: 0 regressions, 1 conversion. v11u528repro/cases/B/b18_two_instances goes STRICT_NOTEQUAL -> EQUAL. It is a § pkgVarSelParamSpan551 firing (`localparam K = tbl_pkg::T2[R][1]`), toward golden.
- 40 random sv-tests rows: 0 regressions, 0 changes (EQUAL 32, BOTH_REJECT 8).
- Not run: a full sweep. Movers beyond these samples are not predicted by name. Any other row that writes these four shapes may move: a procedural Lhs through an interface-array element, a type-parameter cast as a port actual, a multi-level package-qualified select in a parameter value, an interface member element select in a generate process.
