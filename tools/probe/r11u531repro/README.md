# r11u531 — fold-or-keep heads: four laws on pattern members, subroutine-local dims and instance-array sizes (v1.88)

Base 65303aebf (v1.88 matrix, passes 494 to 528 and 527 landed). Implementer pass; no independent
verifier has run on this pass yet. Direction everywhere: LHS = golden = Surelog v1.88; RHS = ours.

## Clusters worked (pass 528's census) and where each row stands

Ranks 4 (`operation` vs `constant`, `vpiOpType`), 5 (`constant` vs `operation`, `vpiDecompile`),
8 (`ref_obj` vs `constant`, `vpiName`) and 9 (`constant` vs `ref_obj`, `vpiDecompile`): 56 rows,
28 tests. Every row was re-run at 51f9fd419 with the pristine binary (56 of 56 CMP_NOTEQUAL, as the
control) and its first divergence read, then sub-clustered by the context of the folded expression.

| rank | context (sub-cluster) | tests | this pass |
|---|---|---|---|
| 8 | definition-view struct-pattern member `'{a: A}` reading a parameter of a definition with a `#(...)` list | CastStructPatternParam, param_struct_pattern_cast_child_const | § patMemberPortListKeepsRef531 |
| 8 | subroutine-local fixed array `int unsigned p [R][W]` in a module function | func_local_2d_unpacked_array | § tfLocalDimSizeSymbolic531, § tfLocalArrSignedElemSpan531 |
| 4 | instance-array size form `I a1[CH*2]()`, `child c1[2*CH](..)` | InstArraySizeExpr | § modArrSizeFormSymbolic531 |
| 8 | elaborated generate-block function FORMAL `logic [W-1:0] b` (golden keeps `ref_obj W`, ours folds W) | iface_genscope_func_method_call | residue (grid gf: g01, g02, g04, g05; g03 body-function control EQUAL); producing site not found |
| 8 | package-function local packed range `part_access_t [NumPart-1:0] acc` (golden keeps the bound ref) | func_struct_array_member_cond_write | not worked |
| 8 | port part-select bound in a generate instance (`d[DATA_WIDTH/KEEP_WIDTH*(n+1)-1:0]`) | inst_written_array_net_dead_dyn_read | not worked |
| 4 | elaborated param_assign Rhs kept as pattern / concat where we fold (pass 517's 5B family: a default or an indexed / relayed actual) | OverriddenTableSelect, partsel_param_bound, param_genscope_localparam_elem_override, genvar_param_slice_by_struct_array_member, typaram_enum_port_two_statetypes | not worked (v11u517 residues) |
| 4 | typedef range bound (pass 517's 5A: package, $unit, interface, function scopes) | pkg_class_only, struct_member_elem_writes_update_range, typeparam_relay_member_range, func_packed_enum_array_reverse | not worked |
| 5 | package parameter nested size casts / call-valued range / parameter-typespec range | DivisionOfSize, FuncInModule, Scr1SvTests, ibex_dummy_instr, real_param_condition, genfor_unit_param_bound, genfor_local_unpacked_array_pattern_assign | not worked |
| 9 | function-local / package-function value reads (golden folds, ours keeps ref_obj) | array_var_elem_copy_field_write, dyn_packed_row_nonzero_lsb_idx, elem_copy_field_write_alias, packed_struct_array_inner_range_slice, yosys_issue_4318_package_param_cross_ref | not worked |

## The laws

### § patMemberPortListKeepsRef531 (R11U531_PATPORTLISTREF_OFF), src/ExprEmit.cpp, RULE 1 of the structured-pattern member arm

- Surelog: third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4655-4700. In compileAssignmentPattern a
  tagged member value that is a bare `ref_obj` is replaced by getValue's value, unless `ownParam` holds. `ownParam`
  is true when the name is a parameter of this component and the component's parameter map has an entry with
  isPortParam(). CompileModule.cpp:756-785 passes ParameterPortListId as port_param for every body
  parameter / localparam of a definition that has a `#(...)` list.
- Measured (grid sp): with a parameter port list, golden's definition view keeps `ref_obj` named `work@<mod>.<P>`. It
  has no actual and is parented at the pattern operation. This holds whatever kind the referenced parameter is
  (port parameter, body parameter, body localparam), for a pattern in the port list itself, for `#()`, and in
  interfaces and programs. Without a list (s08), golden substitutes, which is RULE 1 as before.
- Abstains: a package parameter (s15, equal on both binaries); a positional pattern (s07, another arm).

### § tfLocalDimSizeSymbolic531 (R11U531_TFLOCALDIMSYM_OFF), src/TypeEmit.cpp buildUnpackedRanges, size arm

- Surelog: CompileStmt.cpp:1774-1776 compiles a subroutine's item declarations with Reduce::No and no instance.
  compileDataDeclaration's compileRanges (:1195-1197) then takes the size arm of CompileExpression.cpp:4941-4980,
  so `[R]` becomes `0 : (R) - 1` with the size expression unreduced: one bare `ref_obj` per read (name only, no
  fullname, no actual) and an unparented INT 1.
- Reach: a fixed-size local of a task / function whose parent is a module, interface or program body. Every
  identifier in the size must resolve to a parameter of that body.
- Abstains: a package or $unit parameter read (f08: golden folds that, decompile the value, size the parameter's
  width; residue); a generate-block function (f12; residue); package functions (an existing arm).

### § tfLocalArrSignedElemSpan531 (R11U531_TFARRSIGNSPAN_OFF), src/TaskFuncEmit.cpp, the keyword element arm of the fixed-size local array

- The element int_typespec of `int unsigned p [..]` spans the whole `int unsigned` (golden 3:5-3:17). Ours stopped
  after `int`. Measured in module, interface and package functions and in a task (every `int unsigned` cell of
  grid fl). Only `int` is admitted; the other integer keywords were not measured.

### § modArrSizeFormSymbolic531 (R11U531_MODARRSIZESYM_OFF), src/ModuleEmit.cpp emitModuleArray, size form

- Surelog: compileRanges' size arm (CompileExpression.cpp:4941-4980) builds the right bound from compileExpression
  of the size node itself. The definition's module_array keeps the written tree, with references named through
  the array (`work@dut.a1.CH`, the § modArrayBoundRefArrayPath146 naming). The elaborated module array
  (NetlistElaboration.cpp:1172, Reduce::Yes) keeps the tree and substitutes each parameter read by its value (the
  existing foldOps walk). Before this pass we wrote one folded constant. The generate-block counterpart is
  § defGenModArraySizeRange309.
- Abstains: a literal size (`[4]`, m06, equal before and after); an array in a generate block (tests/probe
  r11u311repro GI/g24, v11u309repro VZ/vz01 and vz13, v11u311repro VG/vg04 read EQUAL with the fold).

`R11U531_OFF=1` drops all four laws. LawState.h is unchanged: none of the laws keeps per-pass state.

## Grid (pristine 51f9fd419 -> r11u531 at 65303aebf)

| grid | cases | pristine | r11u531 |
|---|---|---|---|
| sp | s01 s02 s05 s06 s10 s11 s12 s13 s14 s16 s17 s18 s19 | CMP_FAIL (golden ref_obj, ours the substituted constant) | STRICT_EQUAL |
| sp | s07 (positional), s08 (no port list), s15 (package parameter) | STRICT_EQUAL | STRICT_EQUAL (controls) |
| sp | s03 (top, no instance), s04 (localparams `'0`) | CMP_FAIL | CMP_FAIL residue: the ELABORATED member reading a `'0` parameter is golden `BIN:0`, decompile `8'b0`, constType 3; ours `UINT:0`, decompile `0` (s03 moved on to it; s04 already stopped there) |
| fl | f01 f02 f03 f04 f07 f09 f13 | CMP_FAIL | STRICT_EQUAL |
| fl | f06 (literal size), f10 (package function) | STRICT_NOTEQUAL endcol | STRICT_EQUAL (span law) |
| fl | f08 (package parameter size), f12 (generate-block function) | CMP_FAIL | CMP_FAIL residue |
| ma | m01 m02 m03 m04 m05 m07 | CMP_FAIL | STRICT_EQUAL |
| ma | m06 (literal) | STRICT_EQUAL | STRICT_EQUAL (control) |
| gf | g01 g02 g04 g05 | CMP_FAIL | CMP_FAIL residue (generate-block function formal; see the clusters table) |
| gf | g03 (body function) | STRICT_EQUAL | STRICT_EQUAL (control) |

32 cases moved to tests/probe/r11u531repro/cases/{sp,fl,ma}, each with a LAW file. The 9 residues stay in
tools/probe/r11u531repro/cases.

## Movers: predicted and measured

Predicted with predict531.py (a textual over-approximation over the Surelog suite, uhdm2rtlil and tests/probe;
fenced names are dropped inside the script):
- PAT: CastStructPatternParam, param_struct_pattern_cast_child_const.
- FL: func_local_2d_unpacked_array.
- MA: InstArraySizeExpr.
- No EQUAL row or EQUAL probe case: the EQUAL probe hits are generate-block arrays (excluded by the MA law) and
  associative locals (outside the fixed-size arm).

Measured with the frozen r11u531 binary at 65303aebf, against the control rows of /tmp/int527:

| stage | rows | changed |
|---|---|---|
| Surelog suite (the 5 cluster tests + 5 PAT / MA candidates, both modes) | 20 | 2: CastStructPatternParam default and testflags, CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| uhdm2rtlil (the 23 cluster tests + 9 PAT candidates + 60 random CMP_EQUAL, both modes) | 182 | 2: func_local_2d_unpacked_array default and testflags, CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:line(1) |
| probe (300 random + all 52 r11u517repro / v11u517repro cases) | 352 | 0 |
| sv-tests (40 random EQUAL) | 40 | 0 (IDENTICAL 40) |
| downstream (the 60 random CMP_EQUAL rows) | 60 | 0 (IDENTICAL 60) |

Movers that stay not-equal, and where each stops now:
- InstArraySizeExpr: every range equals golden now. It stops at the definition module_array `c1`'s port list
  (golden lists an empty port for `.y()`, ours omits it).
- param_struct_pattern_cast_child_const: the definition view is equal now. It stops at the s03 residue (the
  elaborated member constant of a `'0` parameter, BIN vs UINT).
- func_local_2d_unpacked_array: judge-equal now. Strict: one int_typespec spans the formal `input int unsigned
  seed` (21:51) where golden's spans the parameter `int unsigned Seed` (13:13).

## Moved cases and switches (final binary at 65303aebf)

- The 32 moved cases, run through scripts/check_probe.py `--filter '^r11u531repro/'` from this worktree: EQUAL 32 of 32,
  strict equal 32.
- Switch identity: with `R11U531_OFF=1`, the final binary is byte-identical (md5) to pristine 65303aebf on the 41
  grid cases and 20 random tests/probe cases (61 of 61).
- Grid cases changed when one law's switch is set (of 41): PATPORTLISTREF 14 (the 13 sp movers and s03),
  TFLOCALDIMSYM 7, MODARRSIZESYM 6, TFARRSIGNSPAN 11 (the 9 fl EQUAL cells, f08 and f12).
