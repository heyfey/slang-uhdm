# Pass 569 (r11u569repro): census head "golden `operation`, ours `constant`"

Direction everywhere: LHS, `-`, golden = Surelog v1.92; RHS, `+` = ours.

The head (census rank 3, first differing field `vpiOpType`, golden-only) holds
18 rows of 9 tests.  It is a shared first differing field, not a shared rule:
the first divergences of the 9 tests fall into the clusters below.  This pass
lands the module-typedef member-clone cluster (cluster A1) as two switched laws
and records every other cluster as a residue with its first differing object
and the Surelog source that decides it.

No independent verifier has run on this pass yet (implementer's patch).

## Laws

### § modTdMemberCloneUnreduced569 (`R11U569_MODTDMEMBER_OFF`)

A struct or union member written with a vector typedef declared directly in a
module, interface or program body, the aggregate declared in that same body
(named or anonymous, nested in another aggregate or not), keeps the typedef's
own UNREDUCED range (`W-1` an operation) in its member clone, and the clone's
`Typedef_alias` binds the shared module typedef object.  Ours folded the
clone's bounds in place and pointed the alias at a parentless folded twin
(`pkgVectorFoldTwin`, the package rule of jeras_union).

Decoded from Surelog v1.92:

- `src/DesignCompile/CompileModule.cpp:1000-1004`: a module's
  `paData_declaration` is compiled with `Reduce::No`, and
  `CompileHelper::compileDataDeclaration` hands it to `compileTypeDef`
  (`src/DesignCompile/CompileHelper.cpp:2530`); the typedef's typespec keeps
  the operation (a package or file-unit typedef reduces instead,
  `CompileHelper.cpp:861` and `:1035`).
- `src/DesignCompile/CompileType.cpp:905-923`
  (`compileDatastructureTypespec`, SimpleType arm): a member naming the
  typedef gets `clone_tree()` of that very typespec, whose `Typedef_alias`
  points at the typedef's own object.  Nothing reduces the clone, and the
  aggregate is compiled once, so every view and every overridden instance
  reads the unreduced clone (grid `td_in_struct_override`, `two_inst`,
  `iface_td`).

The clone's bound references are named through the clone:
`<alias>.<member>.<typedef>.<param>` with the aggregate's existing alias
prefix (golden `work@dut.s_t.a.t_t.W`, or `s_t.a.t_t.W` where the struct's
other member bounds are already named without the `work@` prefix, grid
`struct_port`, `inline_and_td`; an anonymous aggregate starts at the member,
golden `a.t_t.W`, grid `anon_struct_var`).

Site: `src/TypeEmit.cpp`, `buildStructTs` and `buildUnionTs`, the "DIRECT
vector-typedef member" arm (`foldD`), predicate `modTdMemberUnreduced569`.
Abstains: a typedef in a package, `$unit`, a generate block or a subroutine;
an aggregate whose home is not the typedef's own body (a struct in a function
of the module, grid `func_struct` stays CMP_NOTEQUAL on both binaries); the
cast, parameter and operation clone contexts.

Nearest existing laws: the struct builder's module-named-typedef rule
(`structMemberSymBound`, inline member bounds symbolic) and
§ typeParamAnonAggMemberNoReduce35 (type-parameter default aggregates).  This
law EXTENDS them to the member written with a vector typedef: those laws keep
inline member dims symbolic, this one stops the member clone of a module
typedef from being folded afterwards; the package arm (jeras_union, the
`foldD` road) is untouched.

### § modUnionMemberSymBound569 (`R11U569_UNIONSYMBOUND_OFF`)

A NAMED union typedef declared directly in a module body keeps its members'
packed-dim operation bounds symbolic, exactly as the struct builder's
module-named-typedef rule does: Surelog's `compileTypespec` `Struct_union` arm
is one arm for both keywords and passes the module's `Reduce::No` to every
member range (`src/DesignCompile/CompileType.cpp:1323`, `compileRanges`
reduces only under `Reduce::Yes`).  `buildUnionTs` never derived the flag
(only § typeParamAnonAggMemberNoReduce35 set it).  Site: `src/TypeEmit.cpp`
`buildUnionTs`.  Abstains: a package union (grid `union_pkg`), an anonymous
union variable (grid `union_anon_var`, golden folds, already equal).

## Grid (tests/probe/r11u569repro/cases/a1, residues under cases/ here)

`tools/probe/r11u569repro/grid.sh <out> <case dir>...` runs
`scripts/converge.sh` and the strict comparator per case.

| case | pristine | pass 569 |
|---|---|---|
| anon_struct_var | CMP_NOTEQUAL | EQUAL |
| hier_cfg (`K.w-1`, struct parameter member) | CMP_NOTEQUAL | EQUAL |
| iface_td | CMP_NOTEQUAL | EQUAL |
| inline_and_td | CMP_NOTEQUAL | EQUAL |
| localparam_w | CMP_NOTEQUAL | EQUAL |
| nested_anon | CMP_NOTEQUAL | STRICT_NOTEQUAL (fullname) |
| nested_struct | CMP_NOTEQUAL | EQUAL |
| no_minus (`[W:0]`) | STRICT_NOTEQUAL | EQUAL |
| shifted (`[2*W-1:W]`) | CMP_NOTEQUAL | EQUAL |
| struct_port | CMP_NOTEQUAL | EQUAL |
| td_in_struct | CMP_NOTEQUAL | EQUAL |
| td_in_struct_only | CMP_NOTEQUAL | EQUAL |
| td_in_struct_override | CMP_NOTEQUAL | EQUAL |
| two_dims | CMP_NOTEQUAL | EQUAL |
| two_inst | CMP_NOTEQUAL | EQUAL |
| union_iface | CMP_NOTEQUAL | EQUAL |
| union_inline | CMP_NOTEQUAL | EQUAL |
| union_member | CMP_NOTEQUAL | EQUAL |
| unpacked_struct | CMP_NOTEQUAL | EQUAL |
| untyped_param | CMP_NOTEQUAL | EQUAL |
| var_of_td_and_struct | CMP_NOTEQUAL | EQUAL |
| controls: inline_port, literal_range, pkg_td_in_mod_struct, td_plain, td_struct_inline_range, td_unused, union_anon_var, union_pkg | EQUAL | EQUAL |
| residue func_struct (struct in a function) | CMP_NOTEQUAL | CMP_NOTEQUAL |
| residue gen_td (typedefs in a generate block) | CMP_NOTEQUAL | CMP_NOTEQUAL |
| residue td_of_td (`typedef t_t t2_t;` in a module: golden keeps t2_t's own range an operation in the def listing) | CMP_NOTEQUAL | CMP_NOTEQUAL |

The `nested_anon` residue: an anonymous struct nested in a named one names its
clone's references `work@dut.s_t.in.a.t_t.W` in golden, ours `a.t_t.W` (the
anonymous aggregate does not inherit the enclosing member's scoped prefix).

Switch-off identity: `R11U569_OFF=1`, and both named switches together, give
the pristine binary's database byte for byte on all grid cases and on the
target rows' sources (37 sources, 0 differing md5).

## Clusters of the head (first divergence at the base) and residues

| cluster | tests (rows) | first differing object (golden) | rule / Surelog source | status |
|---|---|---|---|---|
| A1 module typedef member clone | bits_cfg_struct, typeparam_relay_member_range (4) | `logic_typespec` (tag_t / id_t) member clone, range left bound `K.tagWidth-1` / `ID_W-1` an operation | CompileModule.cpp:1000-1004 Reduce::No; CompileType.cpp:905-923 clone_tree | LANDED (this pass); the rows stay CMP_NOTEQUAL on later layers, below |
| A2 `$unit` typedef over a package parameter | pkg_class_only (2) | design `logic_typespec (word_t)`, `[p::W-1:0]` left bound an operation | a `$unit` typedef folds a `$unit` parameter (grid cases/a2 unit_param EQUAL) but keeps a package parameter, qualified or imported, unreduced (unit_pkg_qual, unit_import, unit_pkg_qual_bare CMP_NOTEQUAL on both binaries); the file-unit typedef is compiled at `CompileHelper.cpp:1035` with Reduce::Yes, why the package reference does not reduce there is NOT decoded | residue |
| A3 package struct member `pk2::T [N-1:0]` | struct_member_elem_writes_update_range (2) | package `smw_pkg` struct `sys_req_t` member `racl_vec`'s `logic_typespec` range `N-1` an operation (a package typedef otherwise reduces) | the member is a packed array of ANOTHER package's typedef; Surelog's member loop (CompileType.cpp:1919-1946) — not decoded | residue |
| A4 type-parameter default member `T [N-1:0]` | struct_member_typeparam_array (2) | `type_parameter(bundle_t)` struct member `arr` `packed_array_typespec` range `N-1` an operation | § typeParamAnonAggMemberNoReduce35's Reduce::No (CompileHelper.cpp:3476/3510) reaching the packed-array-of-type-parameter member arm, which ours folds; the test has further layers (port `arr_i` golden `packed_array_var`, ours `packed_array_net`) | residue (extension of law 35) |
| A5 `$bits` of a package typedef alias | bits_pkg_typedef_alias (2) | port `d_i` range `$bits(pk::alias_t)-1` an operation with an unresolved `ref_obj` argument (the `$bits(pk::base_t)` control folds) | a typedef of a NAMED package type is a TypeDef + DummyType (CompileHelper.cpp:1024-1043); the `$bits` reduction of the alias declines — not decoded | residue |
| B multi-dim / wide parameter concatenation | OverriddenTableSelect (2), param_genscope_localparam_elem_override (2), genvar_param_slice_by_struct_array_member (2) | `param_assign` rhs: an `operation` vpiConcatOp (33) with vpiReordered:1 and a ref_typespec (OverriddenTableSelect `m_default.mat_p` resolving to `TB`; the generate-scope localparam `bit [3:0][3:0][1:0] INITIAL_VALUE`; the package parameter `logic [199:0] RndCnstPartInvDefaultTop` of size casts), ours a folded constant | `CompileHelper.cpp:4266-4268` compiles a multi-dimension parameter's value with `Reduce::No`, `:4273-4285` reverses a decreasing concat and sets vpiReordered; nearest law § multiDimPackedParamNoFold (ParamEmit.cpp); the 200-bit single-dimension case is not explained by it — not decoded | residue |

Later layers of the A1 rows after this pass (measured on the pass binary):

- bits_cfg_struct: the elaborated `param_assign` of `K = bcs_pkg::Cfg`: the
  tagged-pattern member constants carry a `ref_typespec` to the member's
  `int_typespec` in golden, none in ours (the census head "a `ref_typespec`
  missing under a constant", not this pass).
- typeparam_relay_member_range: the design's module listing: uhdm-cmp reads
  LHS `<null>` against ours `module_inst work@intf` (a listing count/order
  difference).
- typedef_bits_child_port_actual (not a target row; same shape, it moved):
  struct `ex_t` member `mask` bound `$bits(fl_t)-1`, golden keeps the
  `sys_func_call $bits` operand, ours folds it to a constant.

## Movers

Predicted by `scan.py` (a textual candidate scan of the corpus trees and the
probe set, fence-filtered) and by the grid:

- uhdm2rtlil bits_cfg_struct, typeparam_relay_member_range,
  typedef_bits_child_port_actual: first divergence moves past the member
  clone; all stay CMP_NOTEQUAL (later layers above).
- the cva6_equiv sources (common_cells id_queue / stream_omega_net, hpdcache
  wbuf) match the textual scan but are not a gate row of their own.
- Surelog DollarRoot: SLANG_REJECT, unaffected.
- probe r11u194verify/cases/D/d04_iface_typedef_bounds: literal bounds, must
  stay EQUAL.
- new probe cases tests/probe/r11u569repro/cases/a1: 28 EQUAL, 1
  STRICT_NOTEQUAL (nested_anon).

No target row converts in this pass: every target row has a later layer.

## Gate (full sweep, pass binary, all five stages, exit 0)

- probe: regressions=0 conversions=6 changes=0 only-fresh=231.  The six
  conversions are pass 566's (r10v103repro v103_c5_slots, r10vbuvm24repro
  gv24i, r11u401repro EA ea03_lead, v11u401repro EA vs04_two_lead,
  v11u441repro VA va05 and VU vu09); only-fresh 231 = the new cases of 564
  (84), 565 (82), 566 (36) and this pass (29: 28 EQUAL, 1 STRICT_NOTEQUAL).
- surelog: regressions=0 conversions=5 (ConfigInDesignSource testflags,
  TypeOperator both modes, UnitScopeReferences both modes: passes 564-566).
- uhdm2rtlil: regressions=0 conversions=5 (lrm_config_block testflags,
  lrm_type_operator and lrm_unit_scope both modes: passes 564-566).
- downstream: regressions=0 (IDENTICAL=1391, not identical and not excused 0).
- sv-tests: regressions=0 conversions=0 changes=0.

Observed movers of this pass: none in the gate's status columns, as
predicted (the A1 rows move their first divergence, not their status).
