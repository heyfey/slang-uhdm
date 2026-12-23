# Pass 698 (r11u698repro): type-parameter relay copies and parents; class specialization arguments, class dynamic typedefs, the elaborated class formal's name

Implementer pass on base 1b9ce7044 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4).  Direction everywhere: LHS / `-` / golden = Surelog,
RHS / `+` = ours.  No independent verifier ran on this pass yet; the
campaign's verify pass follows.

## Table by cause (targets of the brief; key distance all / vis, base -> this pass)

Measured on each row's own command line (the control sweep's), both modes.

| test | default | testflags | what differs (golden vs ours) | cause | taken |
|---|---|---|---|---|---|
| uhdm2rtlil typeparam_relay_member_range | 8/0 -> **6/0 STRICT_EQUAL** | 8/0 -> **6/0 STRICT_EQUAL** | the type_parameter's struct clone `resp_t` parented at the type_parameter in golden; ours unparented it | typedefParentModel134's continuous-assignment unparent took the clone too: golden unparents it only for the holder instance's own assignment | yes: § tpCloneKeepsParentOnOuterCa698. Left: 6 keys, literal constants of a range parented at an operation in golden (parent only, unreached) |
| uhdm2rtlil typeparam_default_twin_inst | 12/12 -> **0/0 STRICT_EQUAL** | 12/12 -> **0/0 STRICT_EQUAL** | the second relay hop shared its source's object, so `dec`'s assignment unparented u0's and u1's; the first relaying instance's object ended at a port net | a relay from an overridden source copies per instance; the first instance's object ends at its type_parameter | yes: § tpRelayOvrSrcCopy698, § tpRelayFirstParent698 |
| Surelog ClassScopedTypedefMember | 11/9 -> **2/0 STRICT_EQUAL** | 14/12 -> **4/2 STRICT_EQUAL** | the class queue typedef had no vpiElemTypespec; the specialization's `T` reached the typedef listing, not its own copy; -elabuhdm: the param_assign Lhs clone kept `work@shared::T` | three causes | yes: § clsDynTdElemRef698, § clsSpecTdArgCopy698, § clsFormalTpNoStoredFullName698. Left: the `int` default's parent (^int_var in golden), golden's unreached elaborator original `int_var value` |
| uhdm2rtlil relayed_typeparam_dependent_default | 37/27 -> 33/23 | 37/27 -> 33/23 | `rule_t [NoRules-1:0]` port: golden a packed_array_typespec over the struct, ours a logic_typespec; addr_t/idx_t copy parents | several | the relay parents only |
| Surelog ClassAliasScopeType | 33/27 -> 33/27 | 35/29 -> 35/29 | nettype's struct, struct copies, net1 var/net | several | no |
| Surelog TypeParamMemberAccess | 57/33 -> 55/33 | 63/39 -> 61/39 | the element logic_typespec of a typespec_member | not decoded | no |
| uhdm2rtlil foreach_typeparam_packed_array_elems | 66/58 | 66/58 | packed_array_var `d1` | not decoded | no |
| Surelog LocalParamShadowsImport, uhdm2rtlil local_param_shadows_import | 530/428 | 555/455, 530/428 | not read (far) | - | no |
| Surelog StructParamPatternChildOverride | 109/87 | 109/87 | not read | - | no |
| uhdm2rtlil typeparam_cast_in_genblock | 151/147 | 151/147 | not read | - | no |

Rows that convert in both modes on the rows' own command lines:
uhdm2rtlil typeparam_relay_member_range, uhdm2rtlil typeparam_default_twin_inst,
Surelog ClassScopedTypedefMember.

## Predicted movers (written before the gate)

- surelog: ClassScopedTypedefMember default and testflags convert (not equal -> STRICT_EQUAL).  Rows with a class-scope dynamic-container typedef, a class specialization whose argument is a simple typedef, or (testflags) a class specialization of a parameterized class may move nearer (UVM rows: BuildUVMPkg and the UVM examples), not to equal.  TypeParamMemberAccess moves nearer.
- uhdm2rtlil: typeparam_relay_member_range and typeparam_default_twin_inst convert in both modes; relayed_typeparam_dependent_default moves nearer.
- probe: the 51 cases of this pass are only-fresh and EQUAL; no other probe case changes.
- No regression.

## Gate (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`: exit 0.  The svtests and
downstream stages were not run (verifier and landing gate); no sv-tests row is
predicted to move beyond class-scope dynamic typedefs nearer.
- probe: regressions=0 conversions=1 changes=1 only-fresh=51.  The 51 are this
  pass's cases, all EQUAL.  Not predicted: r11u234dec Q/q09 (a class-scope
  `typedef el d_t[];`) converts and r11u251repro RT/r06_tp_dyn
  (`typedef T d_t[];`) moves nearer (file 6 -> 2), both by
  § clsDynTdUnsizedAtBracket698.
- surelog: regressions=0 conversions=3.  ClassScopedTypedefMember default and
  testflags (predicted); StaticTypeIdCall testflags, STRICT_NOTEQUAL fullname
  -> EQUAL (not predicted; § clsFormalTpNoStoredFullName698: with
  R11U698_CLSTPFULLNAME_OFF the row reads STRICT_NOTEQUAL fullname again).
- uhdm2rtlil: regressions=0 conversions=4.  typeparam_default_twin_inst and
  typeparam_relay_member_range, both modes (predicted).

Content scan against the control sweep of the base: 56983 pairs with
different bytes, 56846 STRICT_EQUAL, 51 ONLY_SWEEP (this pass's cases),
3 RAW_STRICT_EQUAL, 134 moved.  The base binary rerun in this worktree on every
moved row that is not a predicted or attributed mover: 72 of 74 write a
database STRICT_EQUAL to the final binary's (path noise: the ibex rows,
prim_lfsr_perm, the UVM examples, the type-parameter probe cases).  Real moves
beyond the movers above:
- Surelog TypeParamMemberAccess testflags, 63 -> 61 keys (default 57 -> 55,
  in unreached objects only), nearer.
- Surelog BuildUVMPkg, both modes, 8221 -> 8212 keys, golden keys missing
  5563 -> 5555.  Two new keys: a `foreach` index `pred` at 38843:29 is a
  `bit_var` where the base wrote an `int_var`; golden writes an `array_var`
  and a `ref_var`, neither.  Named residue (the element type of the
  class-scope queue typedef now reaches the loop variable).

## Laws

All switched off together by `R11U698_OFF` (measured: all 65 grid cells,
both modes, byte-identical dumps to the base binary).

### § tpCloneKeepsParentOnOuterCa698 (src/UhdmExporter.cpp, typedefParentModel134; R11U698_TPCLONEOUTERCA_OFF)

The struct, union or enum clone of a type parameter's override stays at its
type_parameter when only the DECLARING module's continuous assignment writes
a signal of the type whole; the base's key-based unparent took it as well
(gdb watchpoint on the clone's parent).  Golden unparents the clone only when
the holder instance's own assignment writes it (CU c17, c18: the base
already).  Grid CU c01-c19.

### § tpRelayFirstParent698 (src/ParamEmit.cpp, the relay branch of emitParameters; R11U698_RELAYFIRSTPARENT_OFF)

The first relaying instance of a source whose default is in force keeps the
source's object (tpRelayDefaultCopyPerInst691); golden parents it at that
instance's type_parameter (Surelog elabTypeParameter_, `spec->VpiParent(uparam)`),
ours left it at the last net that re-parented it.  The object joins
relayCopies691, which re-parents at the end unless an assignment unparented
it.  Grid RH.

### § tpRelayOvrSrcCopy698 (src/ParamEmit.cpp; R11U698_RELAYOVRSRC_OFF)

A relay `.T(T)` whose source parameter is OVERRIDDEN (explicitly, or itself by
a relay: the next hop) hands every relaying instance its own copy, the first
included, and the source's own object goes back to the source's
type_parameter (golden h14: three 11:19 objects at a type_parameter).
A continuous assignment in the relaying instance then unparents that
instance's copy only (typeparam_default_twin_inst).  This takes the cells
tpRelayDefaultCopyPerInst691 left shared (r11u691 RC c08: equal before, now
with golden's object count).  `bit` vectors abstain as the 691 law does (h09).

### § clsSpecTdArgCopy698 (src/UhdmExporter.cpp, clsSpecTdArgCopy698, from emitClassTsParams and emitClassTdSpecParams1; R11U698_CLSSPECTDCOPY_OFF)

A class specialization's type argument that is a simple typedef (int, vector,
queue, dynamic, associative, fixed array) is a clone of the typedef's listing
at the specialization's type_parameter, named, with a vpiTypedefAlias to the
listing (Surelog CompileType.cpp compileDatastructureTypespec: a simple
typedef is cloned with a Typedef_alias; struct, union and enum return their
own object: a04).  Grid SA, SP p01-p03.

### § clsDynTdElemRef698 and § clsDynTdUnsizedAtBracket698 (src/UhdmExporter.cpp, the class typedef dynamic-container branch; R11U698_CLSDYNELEM_OFF, R11U698_CLSDYNLOC_OFF)

A class-scope queue, dynamic or associative array typedef has a vpiElemTypespec
reference `work@<class>::<name>`, as the $unit and package listings have (p06);
an element that is a type parameter of the class has none in golden and the
law abstains (p15).  The two constants of a dynamic array's unsized dimension
are located at the open bracket (p07, p17).  Grid SP.

### § clsFormalTpNoStoredFullName698 (uhdm_main.cpp, before the -elabuhdm elaborator; R11U698_CLSTPFULLNAME_OFF)

A class_defn's own formal type parameter has no stored full name in golden
(UHDM computes it from the parent chain on first read).  The elaborator's
param_assign::DeepCopy clones the specialization's Lhs (`*clone = *this`), so
golden's clone reads `work@types::sh_t::T` under its new parent where ours
kept `work@shared::T`.  Only the -elabuhdm mode is touched (in the default
mode the computed name equals the stored one).  a04 against a11.

## Grids and checks (final binary against the base, both modes)

65 cells (CU 19, RH 14, SA 11, SP 21) plus the r11u691/v11u691 relay cells
(RC, RO, RS) as a control.  51 are STRICT_EQUAL in both modes and stand in
tests/probe/r11u698repro/cases; 14 residues are under cases/ here.
Two and three instances, generate-for, generate-if, both modes in every grid
(SA and SP are class cases: one class, two specializations, two typedefs).

Object check (idnew, golden keys missing base -> ours, via
tools/probe/v11u608repro/bin/idnew.py): no cell has fewer of golden's keys than
the base.  idnew is 0 everywhere but two cells, both named parents of objects
the base did not write at all:
- SA a07 (`typedef int x_t[4]` as the argument): the copy's synthesized left
  bound constant `0:0` is parented at the operation in ours, unparented in
  golden.
- SP p16 (a struct element): the member's `logic_typespec` parented at the
  typespec_member in ours, at a ref_typespec in golden; the base's own quirk
  (SP p21, the $unit listing, reads the same on the base).

## Residues

- CU c04 (union member end column), c15 (a nested struct written twice),
  c17-c19 (an enum member under a holder assignment): other causes, the same
  or nearer than the base.
- RH h05 (generate-for of three relays): CMP_FAIL on the base, nearer
  (golden keys missing 24 -> 6).  h09 (`bit` vector default): abstention.
- SA a08 (enum argument), a09 ($unit queue argument: the param_assign's
  location), a10 (a direct queue argument: file of a type_parameter).
- SP p04 (file of the $unit int argument: base cause), p13 (bounded queue:
  the range's location), p15 (a type-parameter element: the specialization's
  param_assign), p19 (the same param_assign with a typedef int element).
- typeparam_relay_member_range: 6 literal constants of a range parented at an
  operation in golden.  ClassScopedTypedefMember: the `int` default's parent
  and golden's unreached elaborator original.
