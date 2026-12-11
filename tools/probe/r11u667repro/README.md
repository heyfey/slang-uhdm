# Pass 667 (r11u667repro): the nearest open rows on interfaces

Implementer pass on base 8ad517f19 (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4). Targets: the eight nearest open suite rows on
interfaces (distance in object keys to golden, default mode).

## Table by cause

Both modes were read for every target (uhdm2rtlil testflags `--nobuiltin`,
InterfaceTypedefAlias testflags `--elabuhdm`).

| cause | what differs (golden / base) | where, view | rows | taken |
|---|---|---|---|---|
| W | a whole interface array handed by its bare name to a child inside a generate block: golden's HighConn actual is the first element's column-0 duplicate interface_inst (the one pass 613 mints per element); the base bound the home element | port actual, elaborated instance | iface_array_actual_in_genscope, iface_modport_omits_iface_port | yes, § ifaceArrWholeActualBindsElemDup667 |
| C2 | an rvalue interface-member path whose member is selected by an identifier (`p.arr[s].a`): golden names the bit_select by the path so far (`p.arr[s]`) and binds the index of a variable, net or argument; the base named it by its text (`arr[s]`) and left the index unbound | hier_path, every view | iface_array_member_dyn_field, iface_array_member_nested_elem_field | yes, § ifaceMemberVarIdxBound667 |
| P | a packed array of a struct/enum typedef as an interface member, in the PORT view: golden packed_array_var; the base struct_var over a packed_array_typespec (pass 523 wraps the home view only) | interface port view | iface_port_member_elem_write | yes, § pvVarPackedAggWrap667 |
| C4 | an interface member typed by a struct whose members are not all logic or struct (`R [2:0] regTag`): golden array_var over struct_var / struct_var (Surelog's struct scan, the module rule); the base array_net / struct_net | elaborated interface, home and port view | iface_array_member_nested_elem_field | yes, § ifcStructMemberScanVar667 (+ ifcStructVarLeftoverErased667 (rejected by v11u667repro and removed) for the elaborator's leftover under -elabuhdm) |
| C1 | the generate-scope lvalue `i.arr[g]` index ref_obj's parent (golden bit_select, ours hier_path) | key only; invisible to both comparators | nested (key only) | no: no comparator sees it |
| C3 | the import_typespec's parent | key only; invisible | nested (key only) | no |
| D1 | the parent of a port view param_assign's Lhs parameter | key only; invisible | iface_port_member_elem_write, iface_port_void_method_member_write | no |
| D2 | golden's port view `c.pkt` lists the interface's own interface port `t`, LowConn bound to a second interface_inst under module c | port view of an interface with an interface port | iface_port_void_method_member_write | no: pass 662's named residue D (ports of an interface); left to it |
| NP | the DEF-view module_array `pif p[2](t)` has a port with an implicit logic_net `t` (an ordered connection of an interface array), and the unsized `'0` pattern constants are unparented in golden | definition listing, module_array port | iface_array_elem_member_named_pattern | no: the ordered connection of an interface array is pass 662's ground; left to it |
| ITA | definition listing, enum typespec copy, parameter W copies, port duplicates | many | InterfaceTypedefAlias | no: long tail (568 / 760 dump lines), not decoded to one cause |
| DN | the definition listing's logic_net of a struct member whose struct holds a struct or struct array carries no vpiNetType in golden | definition listing | none of the targets (grid only) | no: named residue (AV k1 k4 m1 m3 m5 m12 m13, IV v13) |

## Laws

- § ifaceArrWholeActualBindsElemDup667, switch `R11U667_ARRDUPBIND_OFF`,
  src/ModuleEmit.cpp, the whole-interface-array HighConn branch (after the
  pass-610 port-pass view). When no sibling duplicate (ifaceTailDup) exists
  and pass 613 minted a duplicate for the array's first element, the actual
  is that duplicate.
- § ifaceMemberVarIdxBound667, switch `R11U667_IFMEMVARIDX_OFF`,
  src/ExprEmit.cpp buildDottedHierPath (the var-indexed component) plus the
  net map the two interface-member arms of emitExpr's MemberAccess case
  hand it (NetMap667Guard). Naming: any identifier index at a member
  component (not the base, not a generate base path, rvalue). Binding: a
  Variable, Net or FormalArgument index, emitted from its own expression;
  a genvar and a parameter stay unbound.
- § pvVarPackedAggWrap667, switch `R11U667_PVPKAGG_OFF`, src/ModuleEmit.cpp
  emitInterfaceInstance: the pass-523 packed_array_var wrap runs in the
  port view too, except for an explicitly package-qualified element type.
- § ifcStructMemberScanVar667, switch `R11U667_IFSTRUCTVAR_OFF`,
  src/ModuleEmit.cpp emitInterfaceInstance: a member whose typedef struct
  (through unpacked dims) is not net-like (structTsIsNetLike false), with
  no initializer and not a port, is an array_var (emitArrayVar) or a
  struct_var in the home and the port view.
- ifcStructVarLeftoverErased667 (rejected by v11u667repro and removed), switch `R11U667_IFSTRUCTVARGC_OFF`,
  src/ModuleEmit.cpp ifcStructVarLeftovers667, called from uhdm_main.cpp
  after the elaborator: the unreached, unparented constants at a range of
  one of the previous law's array_vars are erased (under -elabuhdm the
  elaborator leaves one per array_var; the base's scalar-element array_var
  road leaves the same and is not touched, AV m11).

`R11U667_OFF=1` switches all off (four laws after the verifier rejected the fifth). The clauses and their pairs are in
CLAUSES; cases that read STRICT_EQUAL in both modes are under
tests/probe/r11u667repro/cases (grids WA, DX, EX, GL, IV, DYN, PV, AV),
residues under tools/probe/r11u667repro/cases.

## Grid

Every cell run on golden, the base binary and the final binary, in the
default mode and under --elabuhdm. Every cell: rc 0 in both modes on both
binaries (gl_b2 excepted: slang rejects it, rc 3 on both, out of scope),
idnew.py prints nothing, no cell gains an unreached object (seven cells
lose one or more), no cell further from golden than the base.

Converted (STRICT_EQUAL in both modes, base not equal):
- W: WA w2 w3 w4 w5 w6 w8 w10 w11 w12 w15 w16.
- C2: DX d1 d2b d3 d9 d10 d14; EX e1 e5 e9; GL c0; IV v01 v02 v03 v04 v05
  v07 v08 v09 v10 v11 v15.
- P: PV q1 q2 q4 q7 q8 q9 q10 q11 q12 q13 q14 q15.
- C4: AV k6 m2 m6.

Unchanged equal context cells: WA w1 w9 w18; DX d11 d12; EX e2 e3 e6 e11
e12; GL b1 b3-b7 c1 c3; IV v14; DYN a2 a5 a6; PV q5 q6; AV k2 k3 k5 k7 m4
m11.

Residues (not equal, no worse than the base): see CLAUSES `A` lines, plus
DYN a1 a3 a4 (the `$unit` typedef endline quirk), GL c2, IV v17 under
-elabuhdm (a modport io_decl struct_net fullname in a generate-for of an
interface array), PV q16 (lvalue path), AV m7 m8 m9 (definition-listing
vpiNetType and typespec order, as the base).

## Targets on the final binary

| row | default | testflags |
|---|---|---|
| iface_array_member_dyn_field | STRICT_EQUAL | STRICT_EQUAL |
| iface_modport_omits_iface_port | STRICT_EQUAL | STRICT_EQUAL |
| iface_port_member_elem_write | STRICT_EQUAL | STRICT_EQUAL |
| iface_array_actual_in_genscope | STRICT_EQUAL | STRICT_EQUAL |
| iface_array_member_nested_elem_field | STRICT_EQUAL | STRICT_EQUAL |
| iface_port_void_method_member_write | not equal (D2, D1), unchanged | same |
| iface_array_elem_member_named_pattern | not equal (NP), unchanged | same |
| InterfaceTypedefAlias | not equal (ITA), unchanged | same |

## Predicted movers of the gate

- uhdm2rtlil: CONVERSION of the five rows above, default and testflags (10).
- probe: the new cases of this pass (all STRICT_EQUAL); no other row moves.
- surelog: none.

## Measured

- Switch-off identity: `R11U667_OFF=1` on the final binary against the base
  binary over the whole probe set (49283 cases, default mode,
  `--single-unit --nobuiltin`): identical bytes and exit status on every
  case.
- Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, final binary):
  exit 0; probe regressions=0 conversions=0 changes=0 only-fresh=77 (the
  cases of this pass, all EQUAL); surelog regressions=0 conversions=0
  changes=0; uhdm2rtlil regressions=0 conversions=10 changes=0, the ten
  predicted rows and no other.
- Content scan against the control sweep of the base: 59 pairs moved; 10 are
  the gate's conversions, 45 read byte-identical when the base binary runs
  on the row's own command line in this checkout (the checkout path), and
  four are open rows this pass moved:
  - uhdm2rtlil iface_array_port_elem_member_elem_read (default, testflags):
    § pvVarPackedAggWrap667 writes the port views' `flit` as golden's
    packed_array_var (receiver_if[0], receiver_if[1], sender_if); every key
    that changed moved to golden's count; what remains is pass 662's ground
    (the interface port `t`, the module_array port) and the genvar-based
    path `receiver_if[i].flit[0]`.
  - surelog Tnoc (default, testflags): the same law on `flit` of
    tnoc_flit_if in every port view; 132 keys changed, all to golden's
    count, none away from it, none neither golden nor the base holds (key
    distance 1189368 to 1139234 default, 1189321 to 1139187 testflags).

No independent verifier has run on this pass yet (implementer report).
