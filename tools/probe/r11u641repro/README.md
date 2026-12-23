# Pass 641 (r11u641repro): what a member written as a type parameter is, in an interface's home view and in its port view

Implementer pass. Base 972721929 (a head of
`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`). No
independent verifier has run yet.
Direction in every diff: LHS / `-` / golden = Surelog v1.96; RHS / `+` = ours.

Cells run like the probe stage runs a case (`--single-unit`), both modes,
pristine and patched binary; every cell is read with the all-objects check
(`tools/probe/v11u608repro/bin/idnew.py golden base ours`). Strictly equal
cases live under `tests/probe/r11u641repro/cases/{K,KP,P,Q,QP}`; the residues
stay under `cases/` here. Clause table: `CLAUSES`.

## 1. The ten suite tests, by cause (both modes)

| test (corpus) | base | after this pass | first difference on the base / cause | taken |
|---|---|---|---|---|
| BitsIfaceTypeParamMember (Surelog) d/t | CMP_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | interface_inst against interface_inst: the port view of `bif #(.T(s_t))` lists a logic_var `u` over the default and the definition's type_parameter (port views carry no override, Surelog v1.96 04a33f7a81); the home view's `T u` is a struct_var | yes: § ifcPortViewTpDefault641, § ifcPortViewTypeParamList641, § ifcTpStructMemberVar641 |
| bits_iface_typeparam_member (uhdm2rtlil) d/t | CMP_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | twin of the above | yes, same laws |
| iface_typeparam_struct_var_member (uhdm2rtlil) d/t | CMP_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | golden's port-view interface_inst holds the default's variable ours lacked; home view struct_var | yes, same laws |
| iface_typeparam_struct_member_bind (uhdm2rtlil) d/t | CMP_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | as above, plus the port-view io_decl struct_net over a NAMED package struct default: golden types it by the default's own object (`p::inst_req_t`), ours a logic stand-in | yes, plus § ifcTpNamedStructDefaultTs641 |
| iface_port_void_method_member_write (uhdm2rtlil) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | golden's port view `work@top.c.pkt` holds its own interface port and a second interface_inst under module c; a parameter parented at its param_assign | no: the interface-port-of-a-port-view road, not this ground |
| TypeParamNestedStructBits (Surelog) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | first difference a module_inst `work@ctrl` ours writes where golden has none at that slot; behind it golden deep-clones the nested struct `req_x_t` inside the elaborated type-parameter struct clone (Surelog #4386) | no: another road (module type parameter clones) |
| TypeParamPortBits (Surelog) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | hier_path `apb_req_i.paddr`: vpiSize, then the `cfg_t` clones of a module port typed by a type parameter | no: module port type parameters, not the interface ground |
| typeparam_port_bits_localparam (uhdm2rtlil) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | twin of TypeParamPortBits | no |
| typedef_bits_child_port_actual (uhdm2rtlil) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | golden keeps a `$bits` sys_func_call in a port actual where ours folds a constant | no: a `$bits` fold of a typedef, no interface or type parameter |
| unit_typedef_bits_port_width (uhdm2rtlil) d/t | CMP_NOTEQUAL | unchanged (byte-identical) | golden keeps `$bits` of a `$unit` typedef in a port width, ours folds | no: same cause as the previous row |

Four tests (eight rows) convert. BitsIfacePortMember is rejected by slang (out of scope).

## 2. The laws (all in src/ModuleEmit.cpp, emitInterfaceInstance)

### § ifcTpStructMemberVar641 (R11U641_IFTPVAR_OFF)

The interface HOME view decides a member written as a type parameter's name
(`T u;`) as a module body does (the rule of tpDefaultStructIsNet41, "the
default decides the kind, the override decides the typespec", and of
tpPkgBound620 for a package override): with T overridden BY NAME by a packed
struct, the member is a struct_var under vpiVariables typed by the type
parameter's resolved object, unless the default is a net-like struct or the
override is a package struct whose member scan keeps the net. Surelog's
elabSignal (NetlistElaboration.cpp struct arm) is one code for modules and
interfaces; the interface road of the base wrote every struct-typed member a
struct_net over a stand-in.

### § ifcPortViewTpDefault641 (R11U641_PVTPDEF_OFF)

An interface PORT view reads `T u;` at the parameter's DEFAULT whatever the
bound instance overrides (Surelog v1.96 04a33f7a81: the port copy carries none
of the instance's overrides): golden lists a variable of the default's kind
(logic_var over `logic` / `logic [3:0]`, int_var over `int`, struct_var over a
named struct default the member scan demotes) whose typespec is the
definition's default object, shared.

### § ifcPortViewTypeParamList641 (R11U641_PVTPLIST_OFF)

A port view without param_assigns lists the definition's type_parameter
objects (UhdmWriter.cpp:4610 runs writeElabParameters on a port copy only when
it has no Param_assigns; UhdmWriter.cpp:487-497 pushes the definition's
type_parameter). Taken when every definition parameter is a type parameter.

### § ifcTpNamedStructDefaultTs641 (R11U641_TPDEFSTRUCT_OFF)

A struct_net written over a type parameter whose DEFAULT is a named, net-like
packed struct is typed by that default's own object (home view without a
package-bound override, and the port view's io_decl struct_net); the base wrote
a logic stand-in at the `T` token.

Clauses and pairs: `CLAUSES`.

## 3. The grid (74 cells, both modes run per cell)

K (home view, override kinds and defaults), KP (home view, local/package
overrides, declaration forms), P (port views without type-parameter members),
Q (port views over defaults), QP (port vs home, declaration forms).

- cells where golden differs from the base: 56
- of these, STRICT_EQUAL with this pass: 34; every other cell's diff to golden
  is no larger than the base's (gn <= gp in every cell)
- cells whose base was STRICT_EQUAL: 18, all still STRICT_EQUAL
- cells with an object neither golden nor the base has (idnew.py): 0
- R11U641_OFF=1: byte-identical to the base on every cell and on the 147 probe
  cases of earlier passes with a type parameter in an interface.

## 4. Residues (cells under tools/probe/r11u641repro/cases), by cause

| cause | cells | first difference |
|---|---|---|
| anonymous struct default (golden a clone of the default parented at the net / io_decl) | K k02, KP kp03, QP qp12, Q q03, q04 | strict fullname of the clone's member ref_typespec |
| ordered override `#(s_t)` (golden logic_var over the default in the home view) | K k17 | interface_inst |
| member with an initializer `T u = '0;` (golden struct_var) | KP kp08, QP qp05 | interface_inst |
| `wire T u;` (golden logic_net) | KP kp09, QP qp06 | ref_typespec of the def view |
| interface header port `input T u` | KP kp07, QP qp13 | struct_typespec |
| packed dimensions on the type parameter `T [1:0] u` | KP kp10, QP qp07, Q q10 | packed_array_var |
| union / enum override | K k09, k10, KP kp11 | union_typespec / enum_typespec |
| struct default overridden by a logic vector | K k08 | missing object |
| no default (`parameter type T`) | K k12 | ref_typespec of the def view |
| package typedef of a vector inside the override | K k20 | logic_typespec `w_t` |
| `$unit` struct override: end column of the struct_typespec | K k22 | strict endcol |

## 5. Predicted movers (written before the gate)

- Surelog: BitsIfaceTypeParamMember default, testflags: CMP_NOTEQUAL -> EQUAL.
- uhdm2rtlil: bits_iface_typeparam_member, iface_typeparam_struct_var_member,
  iface_typeparam_struct_member_bind, default and testflags: CMP_NOTEQUAL -> EQUAL.
- probe: the new cases of this pass; v11u281repro/cases/VI/vi35_pkg_struct_default
  STRICT_NOTEQUAL -> EQUAL (§ ifcTpNamedStructDefaultTs641);
  r11u153verify/cases/tn/j11_iface_via_port stays EQUAL (one unreachable
  logic_typespec stand-in leaves the file).
- No other row of the three stages.

## 6. Gate and content scan (frozen final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0:

- probe: regressions=0 conversions=1 (v11u281repro VI vi35_pkg_struct_default) only-fresh=52 (the cases of this pass, all EQUAL)
- surelog: regressions=0 conversions=2 (BitsIfaceTypeParamMember d/t)
- uhdm2rtlil: regressions=0 conversions=6 (bits_iface_typeparam_member, iface_typeparam_struct_var_member, iface_typeparam_struct_member_bind, d/t)

Every mover was predicted. The content scan against the base's control sweep
reports the movers above, plus open rows whose bytes differ: the UVM rows
(MiniAmiq, Scoreboard, SeqDriver, SimpleUVM), ApbSlave, Tnoc, ibex_*, and
prim_lfsr_perm. On each row's own command line, the base binary and this
pass's binary write the same bytes, or (ApbSlave) a pair the strict
comparator reads as equal. The difference against the control is the
checkout path inside the `__FILE__` strings. No open row moved.
