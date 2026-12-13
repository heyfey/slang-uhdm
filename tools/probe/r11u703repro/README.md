# Pass 703 (r11u703repro): type-parameter rows; two rows one full name from equal

Implementer pass on the base ea042cfe5 (Surelog and UHDM v1.96). No
independent verifier has run yet (the verifier of pass 703 is next).
Direction everywhere: LHS / `<` / golden = Surelog; RHS / `>` = ours.

## Table by cause

Distances are object keys golden and ours do not share (`all=` with the
parent kind and name in the key, `vis=` without), default mode / -elabuhdm
(the rows' own flags), base -> this pass.

| row | suite | base all/vis (d; e) | pass 703 all/vis (d; e) | first divergence on the base (both comparators) | cause | taken |
|---|---|---|---|---|---|---|
| TypeParamOverride | s | equal; STRICT fullname(1) | equal; **STRICT_EQUAL** | -elabuhdm only: `err_resp.w_ready` binds the member of the PACKAGE listing (`ariane_axi_soc::ariane_axi_soc::resp_slv_t::w_ready`), golden the member of the net's own copy (`work@ariane_testharness.i_gpio_err_slv.err_resp.ariane_axi_soc::resp_slv_t.w_ready`) | the net of a type parameter a named override binds to a package struct holds no copy when nothing in it is renamed (pass 647 gated the copy on a rename) | § tpPkgAggCopyEvery703 |
| TypeParamSignalOverride | s | equal; STRICT fullname(1) | equal; **STRICT_EQUAL** | -elabuhdm only: `dif.req_payload.we` binds `work@m.p::data_req_t.we` (module m's import copy), golden the interface net's own copy `work@dut.dif.req_payload.p::data_req_t.we` | the interface signal had no copy at all; the module net's copy kept the stored names of the listing | § ifcTpNetOwnCopy703, § pkgAggCopyNameByChain703, § tpPkgAggCopyEvery703 |
| relayed_typeparam_dependent_default | u | 33/23; 33/23 | 17/7; 17/7 | 67:10 child's `rule_t [NoRules-1:0] map_i`: golden packed_array_typespec (range `NoRules-1`) over the struct default, ours a logic_typespec | the definition port over an anonymous aggregate default whose bound names an overridden parameter took the pending (instance-resolved) road | § tpAggDfltDimDefPort703 |
| | | | | next: 43:38 grandchild `IdxWidth = pk::idx_width(NoIndices)` folds INT:1 (type 7) in golden, UINT:1 ours | the call's selected `return 32'd1;` (sized decimal: INT, pass 660's table) against the other branch `unsigned'($clog2(...))` (UINT); the branch depends on the argument, a parameter read (pass 660 abstains on it) | not taken (cells F f01/f04 against f02/f03) |
| | | | | then: golden copies of the relayed defaults `logic [IdxWidth-1:0]` (61:38) and `logic` (59:38) parented at the relayed struct's member refs, and member-parent differences | the relayed struct's member copies (pass 698's relay ground) | not taken |
| TypeParamMemberAccess | s | 55/33; 61/39 | 43/27; 49/33 | 37:43 `entry_t [3:0] sbe` (entry_t defaults to logic, overridden by a struct): golden logic_typespec with vpiElemTypespec -> the default, ours packed_array_typespec over the instance's struct | a struct member written `T [d] f` is compiled once against T's default (the dimensioned twin of pass 524) | § tpMemberDimWrapsDefault703 |
| | | | | next: 39:16 `assign fwd = '0;` golden vpiSize 8 (the struct compiled with the default), ours 56 | a value golden's evaluator writes from the default-compiled typedef | not taken (P p02, p19) |
| | | | | then: `dec #(parameter type it = logic, parameter it INT = '0)`: the value parameter typed by a type parameter is typed by a copy of the parameter's DEFAULT in every view (golden), ours the instance's type | value parameter typed by a type parameter (cells Q q01-q05; shared with StructParamPatternChildOverride and LocalParamShadowsImport) | not taken (decoded, below) |
| StructParamPatternChildOverride | s | 105/87 (d) | unchanged | 7:38 child `parameter it_t INT = '0` (it_t default logic): golden logic_typespec (a copy of the default, 7:38-7:43), ours the instance's struct | value parameter typed by a type parameter (Q) | not taken |
| LocalParamShadowsImport / local_param_shadows_import | s / u | 456/428; 481/455 | unchanged | 30:13 dut `parameter copro_t CoproInstr [NbInstr]` (copro_t defaults to `p::copro_t`): golden struct_typespec p::copro_t, ours a logic_typespec | value parameter typed by a type parameter (Q), with unpacked dimensions | not taken |
| ClassAliasScopeType | s | 33/27; 35/29 | unchanged | 9:32 nettype `MyBaseT::T narrowTsum`: golden a struct_typespec `narrowTsum` with Typedef_alias -> the class's T and copied members, ours a logic_typespec | a nettype / typedef of a class-scope struct reached through a class typedef; then T's span (golden 9:32, the function formal's token), `alias_t`'s alias, net1 a struct_var, `p-1` kept as an operation in the class struct | not taken |
| foreach_typeparam_packed_array_elems | u | 66/58 | unchanged | 34:10 dut's port `p::data_t [0:0] d1`: golden a packed_array_var with a logic_var element and typespec `data_t` (bare clone), an unlocated logic_typespec wrapper; ours a logic_net bound to `p::data_t` | a top-module port written with a package-scoped vector typedef and packed dimensions (not a type parameter) | not taken |
| typeparam_cast_in_genblock | u | 151/147; 169/165 | 113/109; 131/127 | in `gen_prep`: `narrow_chan_t'(...)` golden ref_typespec `<gen>.narrow_chan_t` -> struct pk::narrow_t, ours an unsupported_typespec; 36:24 `pk::narrow_t'(...)` in `gen_pkg`: golden the struct listing, ours a logic stand-in | a cast to a type parameter / a package struct inside a generate scope | not taken (the move is § tpPkgAggCopyEvery703's and § pkgAggCopyNameByChain703's, by switch: the other three switches leave the bytes) |

## Laws

### § tpPkgAggCopyEvery703 (R11U703_PKGAGGALL_OFF; ModuleEmit.cpp pkgAggSiteCopy647)

Surelog's bindInstanceTypeParam (CompileType.cpp) clones the bound package
typespec at every declaration it compiles with the parameter's name,
renamed or not. Pass 647 made the copy only when something in it is
renamed. Golden: N n01 (`.T(pk::s_t)`, `T v;`, struct of plain `logic`):
`struct_typespec (pk::s_t)` parented at `struct_net (work@dut.u.v)`, and in
-elabuhdm `v.a` binds that copy's member. The sites are pass 647's (module
nets, ports, the bare imported override's type_parameter).

### § pkgAggCopyNameByChain703 (R11U703_COPYFN_OFF; ParamEmit.cpp pkgAggCopy647)

clone_tree copies the stored full name of every reference; Surelog's copy
stores none, so UHDM computes it from the copy's parent chain
(BaseClass::ComputeFullName). The copy's ref_typespecs are left unstored.

### § ifcTpNetOwnCopy703 (R11U703_IFCNETCOPY_OFF; ModuleEmit.cpp emitInterfaceInstance)

An interface signal typed by a type parameter a named override binds to a
package aggregate (ifaceTpBindsPkgOvr620's predicate) holds its own copy,
parented at the net, also when a continuous assignment writes it whole.

### § tpAggDfltDimDefPort703 (R11U703_AGGDFLTDIMPORT_OFF; ModuleEmit.cpp, the definition port)

The definition's `T [N-1:0] p` over an anonymous aggregate default is pass
627's packed_array_typespec wrapper over the default, the bound kept as
written, also when the bound names a parameter the instance overrides
(the override-gated pending road wrote a logic_typespec).

### § tpMemberDimWrapsDefault703 (R11U703_TPMEMDIM_OFF; TypeEmit.cpp, struct and union builders)

A struct or union member written `T [d] f`, T a module or interface type
parameter, is pass 510's wrapper over T's default (logic default:
logic_typespec with vpiElemTypespec `<typedef>.<member>` -> the default; a bit
or aggregate default: packed_array_typespec); an `int` default abstains.
tpDimVecWrap510 takes the member's written type syntax (a struct field's
declared type has lost it). The element reference stores `<typedef>.<member>`
only under a named typedef; in an anonymous struct it stays unstored (golden
`work@dut.bundle_t.arr`; the first gate of this pass read 15 probe cases of
r11u686 / v11u686 leave EQUAL on fullname until this clause was added).

Clauses with their pairs: CLAUSES.

## Decoded, not taken

- Q (value parameter typed by a type parameter, `parameter T X`): golden
  types X in the definition AND in every instance by a COPY of T's default
  located at the default's span (q02 `logic_typespec 4:31-4:36` parented at
  the parameter, and at the instance's ref), ours a fresh logic_typespec at
  the `T` token (q02) or the instance's type (q01, q03, q04, q05). Shared by
  TypeParamMemberAccess (`dec`), StructParamPatternChildOverride (`child`)
  and LocalParamShadowsImport / local_param_shadows_import (`dut`, with
  unpacked dimensions). The next pass's best lead: four rows.
- F (folded call kind): a call whose selected return is a sized decimal
  literal folds INT (f01, f04), an `unsigned'` cast UINT (f02); the
  selected branch depends on a parameter argument.

## Residues and named surpluses

- TypeParamMemberAccess: one key above golden's and the base's count,
  `logic_typespec 37:43 ^typespec_member sbe` (two where golden has one):
  the clone of `fwd_t` an override of `iro` carries; golden parents that
  clone's member typespec at the member's ref_typespec, ours at the member
  (the base already did, with a packed_array_typespec); another cause.

Switch-off identity: `R11U703_OFF=1` gives the pristine bytes on 142 runs
(71 cells x 2 modes).

## Predicted movers (written before the gate)

- Surelog suite, testflags: TypeParamOverride and TypeParamSignalOverride
  STRICT_NOTEQUAL fullname(1) -> STRICT_EQUAL (conversions). Default mode of
  both: equal, bytes moved (the copies), verdict unchanged.
- Any other row whose -elabuhdm view selects a member of a net typed by a
  type parameter bound to a package struct by a named override may convert
  the same way; none is known.
- uhdm2rtlil: no conversion; relayed_typeparam_dependent_default,
  typeparam_cast_in_genblock move nearer (open rows, content moves).
- Probe: the 51 new cases of tests/probe/r11u703repro are new rows; no
  existing case should leave EQUAL.

## Gate (probe, surelog, uhdm2rtlil; frozen final binary)

- First gate (stopped after its probe stage): `regressions=15` in probe, 15
  cases of r11u686 / v11u686 (an anonymous struct default whose member is
  `entry_t [N-1:0] arr`) EQUAL -> STRICT_NOTEQUAL fullname: the element
  reference stored `arr` where golden reads its chain
  `work@dut.bundle_t.arr`. Fixed (the stored name only under a named
  typedef, CLAUSES), the 15 cases and all of this pass's cells re-read, the
  gate rerun.
- Second gate, exit 0:
  - probe `regressions=0 conversions=0 changes=1 only-fresh=51`; the change is
    r10v149repro/arms/paramtype fullname(2) -> fullname(1) (nearer).
  - surelog `regressions=0 conversions=2`: TypeParamOverride and
    TypeParamSignalOverride testflags STRICT_NOTEQUAL fullname(1) -> EQUAL,
    as predicted.
  - uhdm2rtlil `regressions=0 conversions=0 changes=0`.

## Content scan (gate against the control sweep of ea042cfe5)

`content moved: 257` = 51 ONLY_SWEEP (this pass's new cases) + 206 pairs
(159 STRICT_NOTEQUAL, 47 NOT_EQUAL); 3 RAW_STRICT_EQUAL, the rest bytes only.

- 45 non-probe pairs are not this pass's: the pristine binary rerun on each
  writes the gate's bytes exactly (the control's databases of those rows are
  not what the base binary writes today). They are the UVM rows (MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM), the ibex rows and prim_lfsr_perm.
- 26 non-probe pairs are this pass's (pristine differs from the gate):
  - The two conversions and TypeParamMemberAccess (55/33 -> 43/27 d,
    61/39 -> 49/33 e).
  - relayed_typeparam_dependent_default (33/23 -> 17/7) and
    typeparam_cast_in_genblock (151/147 -> 113/109), both modes.
  - 8 equal uhdm2rtlil rows that stay equal by the gate:
    TypeParameterAsPortTypeWithStruct, typaram_struct_array_elem_read,
    typaram_struct_array_pattern_write, struct_port_array_elem_member_partsel,
    iface_typeparam_struct_member_bind, typeparam_nested_member_port_actual,
    hierpath_elem_nested_field_partsel and type_param_unpacked_port. Each one
    gains the net's copy and the copy's chain names.
- 135 probe pairs: 133 EQUAL rows stay EQUAL by the gate. The other two are
  open rows:
  - r10v149repro/arms/paramtype moves fullname(2) -> (1).
  - v11u547repro/cases/TR/r4_relay_parent_default_same keeps endline(1) but
    moves nearer: all/vis 78 -> 52, diff lines 622 -> 444.
