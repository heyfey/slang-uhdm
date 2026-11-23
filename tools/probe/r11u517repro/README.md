# r11u517 — § modTdArrDimSymbolic517: a module / interface typedef of a packed struct or enum array keeps a parameter-built packed bound symbolic (v1.88)

Base 74db0c453 (v1.88 matrix, passes 494 to 513 landed). Implementer pass. No independent verifier has run on this pass yet.
Direction everywhere: LHS = golden = Surelog v1.88; RHS = ours.

## Clusters (pass 515's census at HEAD) and their sub-clusters

Every row of ranks 5, 6, 10 and 12 (34 uhdm2rtlil tests, 6 Surelog tests) was read with
`cmpchain.cpp` (this directory: uhdm-cmp's Compare, then the parent chain of both failing
objects), then sub-clustered by the context of the folded expression.

| rank | sub-cluster (context of the differing bound / value) | tests | decoded | landed |
|---|---|---|---|---|
| 5 | 5A typedef range bound `X-1`, golden symbolic, ours folded | comb_case_whole_unpacked_array_write, unpacked_elem_packed_row_select (elab var of an unpacked array of a module vector typedef: grid tdel e01/e02); typedef_dir_param_range (module typedef over a named struct: grid tdpk); pkg_class_only ($unit typedef); struct_member_elem_writes_update_range (package struct member); typeparam_relay_member_range (interface vector typedef); func_packed_enum_array_reverse (function local) | tdpk: yes; tdel: predicate measured | tdpk |
| 5 | 5B param_assign of a struct parameter in an instance: golden keeps the assignment pattern | dyn_packed_row_write_ff, for_bound_struct_param, partsel_param_bound, typaram_enum_port_two_statetypes, param_genscope_localparam_elem_override, genvar_param_slice_by_struct_array_member, OverriddenTableSelect | predicate measured (grid sp) | no |
| 5 | instance-array size expression | InstArraySizeExpr | no | no |
| 6 | 6A range bound, golden folded, ours symbolic | typedef_unpacked_array_elem_select, typedef_2d_unpacked_elem_select (elab var of a C-style `[W]` module typedef: grid tdel e04/e07); Scr1SvTests, ibex_dummy_instr (parameter typespec range); FuncInModule (call in a range) | tdel: predicate measured | no |
| 6 | 6B param_assign, golden folded, ours operation | PatternFieldParamDefault, pattern_field_param_default, DivisionOfSize, real_param_condition | no | no |
| 6 | 6C cont_assign Rhs cast folds | CastLogic, StructParameterInitializedWithPatternAndReferenced, unbased_unsized, unbased_unsized_param | no | no |
| 6 | 6D indexed part-select base | genfor_local_unpacked_array_pattern_assign | no | no |
| 10 | function-scope typespec bound keeps `ref_obj` | func_local_2d_unpacked_array, func_struct_array_member_cond_write, iface_genscope_func_method_call | no | no |
| 10 | param_assign Rhs keeps `ref_obj` | CastStructPatternParam, param_struct_pattern_cast_child_const; inst_written_array_net_dead_dyn_read (port part-select bound) | no | no |
| 12 | golden constant where ours keeps `ref_obj` | array_var_elem_copy_field_write, elem_copy_field_write_alias, packed_struct_array_inner_range_slice, dyn_packed_row_nonzero_lsb_idx, yosys_issue_4318_package_param_cross_ref | no | no |

The sub-clusters are small (1 to 7 tests each). This pass landed the one whose Surelog rule it could
cite in full. The tdel and sp predicates below are measured, but their producing sites are not
decoded to file:line.

## The rule (§ modTdArrDimSymbolic517)

- third_party/Surelog/src/DesignCompile/ElaborationStep.cpp:240-247 (bindTypedefs_, the DUMMY arm,
  Surelog 6ed19d8064 "Keep module-scope typedef packed dims symbolic at definition"): a typedef
  written over a NAMED type with packed dims (`typedef entry_t [Entries-1:0] dir_t`) has its packed
  dimension compiled with `Reduce::No`, unless the scope is a `Package` or a `FileContent`.
- third_party/Surelog/src/DesignCompile/CompileModule.cpp:653 / :1146: a module / interface data
  declaration (an anonymous `typedef struct packed {..} [N-1:0] d_t`) is compiled with `Reduce::No`.
- Measured shape (grid tdpk, the def-view listing of the typedef): a non-literal bound is the
  unreduced expression. The reference is `ref_obj` named `<param>` with full name
  `<typedef>.<param>` and no actual, and the literal operand is a 64-bit UINT constant. A literal
  bound keeps the UINT constant (c05). Before this pass we wrote the instance-folded value (c01:
  UINT:3 for `N-1` with N=4).

Site: src/TypeEmit.cpp, `emitTypedefs`, the arm "packed array over a packed struct / enum". It mints
one range per dim and reads each bound's syntax with `tdArrDimSyn517`. That helper takes the
selectors of a NamedType's IdentifierSelectName (or a ScopedName ending in one), or the `dimensions`
of an anonymous struct / union / enum body. It abstains when the count differs from the dim count or
a dim is not `[l:r]`. A non-literal bound goes through `emitSyntaxExpr` with
`syntaxRefPrefix = <typedef name>`. Switch `R11U517_TDDIMSYM_OFF` (or `R11U517_OFF`) gives back the
earlier bytes (checked: c01 and c02 fail again with the switch set). No per-pass state is needed,
so LawState.h is unchanged.

## Grid tdpk (pristine 74db0c453 → this pass)

| case | shape | pristine | r517 |
|---|---|---|---|
| c01_mod_struct_dim | module, `e_t [N-1:0]`, named struct | CMP_FAIL range op/const | STRICT_EQUAL (moved) |
| c02_mod_anon_struct_dim | module, anonymous struct `[N-1:0]` | CMP_FAIL range | STRICT_EQUAL (moved) |
| c03_pkg_struct_dim | package typedef (folds, abstains) | CMP_FAIL const/const (golden INT:2 constType 7 spanning `N`, ours UINT 64 spanning `N-1`) | same, residue |
| c04_iface_struct_dim | interface typedef | CMP_FAIL range | moved on: elab var kind (golden packed_array_var, ours struct_var), residue |
| c05_mod_literal_dim | `[3:0]` control | STRICT_EQUAL | STRICT_EQUAL (moved) |
| c06_mod_bare_param_dim | `[N:0]` | CMP_FAIL ref_obj/const | STRICT_EQUAL (moved) |
| c07_mod_two_dims | `e_t [N-1:0][1:0]` | CMP_FAIL range | moved on: elab packed_array_var's ref_typespec, ours null, residue |
| c08_mod_enum_dim | named enum element | CMP_FAIL range | STRICT_EQUAL (moved) |
| c09_mod_pkg_struct_dim | `p::e_t [N-1:0]` | CMP_FAIL struct_typespec vs packed_array_typespec (another arm) | same, residue |
| c10_unit_struct_dim | $unit (folds; another arm) | CMP_FAIL packed_array vs logic_typespec | same, residue |
| c11_mod_default_inst | top-level module, `N*2-1` | CMP_FAIL range | STRICT_EQUAL (moved) |
| c12_mod_two_inst | two instances, N=4 / N=5 | CMP_FAIL range | moved on: second instance's packed_array_var ref_typespec, ours null, residue |

The moved cases live in tests/probe/r11u517repro/cases/tdpk/ with a LAW file. The residues stay in
tools/probe/r11u517repro/cases/tdpk/.

## Measured predicates, not landed (residue maps in cases/tdel and cases/sp)

- tdel (an unpacked array of a module typedef). e01, e02 and e06 are `typedef logic [..] s_t; s_t v [2];`.
  Golden's DEF-view net `v` points at a Typedef_alias clone of `s_t`: no parent, Instance the
  module, span from the typedef's type to the end of the declaration's unpacked dim (`2:11-3:12`),
  bounds as in the listing (symbolic). The ELAB element var points at a plain copy: no parent, no
  Instance, no alias, bound folded (constant INT, no location). Ours swaps them: the def view
  points at the listing, and the elab view mints the alias clone (`tdVecNamedClone42`, parented,
  Instance, folded with location). e04 and e07 (`typedef int unsigned s_t [W]; s_t v;`) show the same
  def / elab split, and the elab copy folds `W-1` to INT:3 while we share the symbolic listing. e03
  (no unpacked dim) is STRICT_EQUAL. e05 diverges first at a `'{default:}` pattern (a separate
  residue). Rows it would reach: unpacked_elem_packed_row_select, comb_case_whole_unpacked_array_write
  (rank 5) and typedef_unpacked_array_elem_select, typedef_2d_unpacked_elem_select (rank 6).
- sp (a struct-typed parameter overridden on an instance). The distinguisher is the parameter
  having NO default. With `parameter cfg_t P` (s01, s02, s04, s05, s06), golden's instance
  param_assign Rhs is the assignment-pattern operation. It spans the override actual, its typespec
  ref points at a fresh struct_typespec clone, and its operands are the flattened member constants
  without tagged patterns. We fold it to one packed constant. With a default (s03) both sides fold:
  STRICT_EQUAL. The kept-pattern arm is NetlistElaboration.cpp:259-297 (an assignment-pattern Rhs is
  cloned, `expandPatternAssignment` runs only when `substituteAssignedValue` holds, and
  `flattenPatternAssignments` replaces only the operands). Why the default decides which arm runs
  (complex value versus a simple mapped value) is NOT decoded. Rows it would reach: the seven rank-5B
  tests.

## Movers: predicted and measured

Predicted with `predict_tdarrdim.py` (a module / interface / program typedef of a packed array
over a named type or an anonymous struct / union / enum with a non-literal `[l:r]` bound):
- tests/probe: 0 cases.
- the 94 uhdm2rtlil tests measured: typedef_dir_param_range.
- the Surelog cluster rows and sv-tests: none.

Measured with /tmp/wt_r11u517/build/slang-uhdm (frozen copy) against the HEAD control rows:

| stage | rows | changed | rows that changed |
|---|---|---|---|
| uhdm2rtlil (34 cluster tests + 60 random CMP_EQUAL, both modes) | 188 | 2 | typedef_dir_param_range default and testflags: CMP_NOTEQUAL → CMP_EQUAL, strict equal |
| Surelog (the 6 cluster tests, both modes) | 12 | 0 | |
| probe (300 random cases) | 300 | 0 | |
| sv-tests (40 random EQUAL rows) | 40 | 0 | |

Every mover was predicted, and no row moved away from golden. The other 32 uhdm2rtlil cluster tests
keep their status.
