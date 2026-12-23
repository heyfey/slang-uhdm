# Pass 678 (r11u678repro): port views of interfaces with interface ports, module struct aliases, kept if-generate levels

Implementer: pass 678, slot B, base 91559a297 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier has run yet.

Direction in every diff: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Keys: object keys (kind, name, line, parent kind) golden and ours do not
share, on the base binary, default mode. Both modes read the same keys for
every target unless said.

| test | what differs on the base | cause | taken |
|---|---|---|---|
| iface_port_void_method_member_write (8) | the port view `packet_if.master pkt` (an interface with an interface port `t`) in `c`: golden lists pkt's port `t` with an unnamed LowConn ref_obj, a fourth `interface_inst t` in `c` after the view, and the overridden `DW` parented at its param_assign | (D) Surelog's port pass (NetlistElaboration::elab_ports_nets_) gives an interface-typed port of a port view's interface its own port and its own interface_inst, listed by the receiving module | D taken: STRICT_EQUAL both modes |
| jeras_tcb_gpio (24) | the port view `tcb_if.sub bus`: golden `gen_dly.gen_rsp`, ours `gen_rsp` lifted one level; parameter and typespec parents | (G) the if-leaf collapse of an interface and the then-branch promotion of a plain-else arm (§ elseArmFirstItemReplaces48, without its sign it is pass 48's) no longer happen in v1.96; the parameter parents followed from D | D, G taken: STRICT_EQUAL both modes |
| TypedefAlias (23) | the struct_net declared `a_t` (`typedef struct_t a_t`) binds `a_t` in ours, `struct_t` in golden; the unparented typespec is therefore `struct_t` in golden | (T) an elaborated struct_net binds the end of the alias chain | T taken: STRICT_EQUAL both modes |
| InterfaceTypedefAlias (22) | port-view parameter `W` listing, a cast in a generate function typed `logic_typespec hdr_t` 10:11 where golden has the `struct_typespec hdr_t` 6:11, a ref_obj `W` fullname | several (pass 164's and pass 405's areas) | no |
| genfor_local_unpacked_array_pattern_assign (12) | see pass 674's README (grid U) | (U) | no: not reduced to a predicate |
| genscope_fifo_dyn_write (12), typeparam_default_twin_inst (18), struct_arrayfield_nested_read (14) | type-parameter typespecs (a duplicate anonymous struct default, `work@dut.bundle_t.arr` against `arr`) | type parameters (passes 673, 677) | no: another pass's ground |
| net_whole_assign_genscope_inst (11) | the `Seed` parameter typed with the function formal's `int_typespec` (24:44) in `i_def` and `gen_h[1]`, its own (11:13) in `gen_h[0]`; ours the reverse on `i_def` and `gen_h[0]` | not decoded; no switched law 1..677 changes it | no |
| packed_typedef_elem_select (14) | a chain of packed-array typedef-over-typedef typespecs (names) | not decoded | no |

## Laws

### § pvIfacePortNestedView678 (R11U678_PVIFACEPORT_OFF)

Site: `src/ModuleEmit.cpp`, emitInterfaceInstance's port loop (port views
only) and the module port loop that emits a port view (the sink
`pvNestedSink678` in `src/law/LawState.h`).

Rule (golden, grid D): when a module's interface port is bound to an
instance of an interface `I` that itself has an interface-typed port `t`
(a plain `T t`, connected to an interface instance), the port view `I` in
the receiving module lists a port `t`: no HighConn; a LowConn ref_obj with
no name and no parent, fullname `<receiving module>.<t>`, located at the
port declaration, bound to a new interface_inst `t`; a ref_typespec to the
interface typespec. That interface_inst `t` (the elaboration of `T` under
the receiving module's path, with T's own contents) is listed by the
receiving module after the port views. Surelog: NetlistElaboration::
elab_ports_nets_ makes the port and a fresh interface instance for a
signal with getInterfaceDef(); elab_interface_ pushes it onto the
receiving module's interfaces.

Coverage that writes and reads STRICT_EQUAL both modes: d01 (base), d03
(receiving modport), d04 (an input port before), d07 (T parameterized),
d09 (two receiving modules), d10 (for-generate), d11 (if-generate), d13
(two interface ports), d15 (generic receiving port), d16 (array element
actual), d17 (two receiving ports), d18 (ordered connection), d19 (T with
a modport and a variable). d02 (no interface port) is the side the law
leaves.

### § modAliasStructNetBindsBase678 (R11U678_ALIASNETBASE_OFF)

Site: `src/UhdmExporter.cpp`, the design-final pass right before
typedefParentModel134.

Rule (golden, grid T): an elaborated `struct_net` whose type is a typedef
declared in a module, interface or program that aliases another typedef
binds the struct typedef at the end of the alias chain (t18: `b_t` ->
`a_t` -> `struct_t` binds `struct_t`). A struct_var keeps the alias
(t30_m1_int against t30_m2_logicvec: Surelog makes a net only when the
members are logic-like), a package alias keeps it (t05 against t01), and a
union alias keeps it (t23 against t04). Only a net of an instance of the
alias's own definition is rebound: a module that reaches an interface's
alias through its interface port (`typedef t.hdr_t hdr_t;`, v11u633repro OR
or01, or03, or05, or07, or09, or10) keeps the alias (the first gate of this
pass read those six probe rows as regressions; the definition check closed
them). The walk stops at the first hop declared outside the alias's scope;
when that hop is itself a package alias (v11u484repro VM vm07, `typedef
p::op2_t op3_t;`) golden binds an unparented clone of the package alias:
abstention, base bytes. Since the continuous assignment's
writer unparents the typespec its left-side net binds (pass 134's law), the
aliased struct, not the alias, is the unparented one.

### § genIfLevelKept678 (R11U678_GENLEVELKEPT_OFF)

Site: `src/ModuleEmit.cpp`, pushGenBlk9 (around the call of
elseArmSurvivor48) and emitGenScopes (around collapseIfLeaf9).

Rule (golden v1.96, grid G): a taken plain-else generate arm whose first
item is an if-generate is NOT replaced by that item's taken block when the
taken block is the item's THEN branch: golden keeps the arm's level, its
span at its own `begin`, and every sibling item (g10, g19 both children,
g18 in a for-generate, g01 jeras's shape). When the taken block is the
item's ELSE branch the arm is still replaced (g22, g21 recursively), so the
else-branch half of pass 48's law stands. An interface keeps every
if-generate level, as a module does (g13 named THEN arm, g02, g15). An
unnamed arm is spliced by the unnamed-block hoist as before (g12, g14, g16,
g20).

## Residues

- D d05, d06, d12, d14 (abstentions, base bytes), d08 (nearer, still
  differs: golden recurses in the home view too).
- T t03, t13 (vector alias), t11, t23 (union alias): golden's alias ref
  fullname is the bare `a_t`, ours `work@dut.a_t`; another cause.
  t15: a generate-scope struct net emitted as struct_var (base).
  t30_m15, m17 nearer, m16, m18 base.
- G g24: a logic_typespec parent in the default mode (base).
- idnew: d07 shows unreached extra objects (a parameter `N` of the nested
  view); STRICT_EQUAL with collection on.

## Predicted movers (written before the gate)

- uhdm2rtlil: iface_port_void_method_member_write, jeras_tcb_gpio,
  TypedefAlias, both modes, to EQUAL.
- probe: r10earl48repro/a1_earl48, r10earl48repro/a3_earl48 (NOT_EQUAL)
  and v11u574repro/cases/gs/s05_iface (STRICT_NOTEQUAL) to EQUAL.
- probe, read by the first gate (before the definition check): also
  r10earl95repro/g5_hop95, v11u134repro/grid/ca15,
  v11u260repro/cases/VC/vc07_alias_chain, v11u442repro/cases/VM/vm02,
  v11u484repro/cases/VM/vm02, vm04, vm05, vm06, vm13,
  v11u530repro/cases/GI/g_iface to EQUAL; r11u484repro/cases/RV/rv23
  nearer (fullname 22 to 5).
- content moves without conversion possible on rows with a port view of an
  interface that has an interface port, rows with a module struct alias,
  and Earlgrey-like rows with plain-else generate arms.

## Grid

`grid.sh <out> <cases...>` runs a grid (environment: ROOT_DIR, PRISTINE,
PATCHED, STRICT_CMP, the campaign's prun runner in PRUN; SLFLAGS and
OURFLAGS for the elaborated mode).

## Gate (final binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`)

Exit 0. Probe: regressions=0 conversions=13 changes=1 only-fresh=71
(conversions r10earl48repro a1_earl48, a3_earl48; r10earl95repro g5_hop95;
v11u134repro ca15; v11u260repro vc07_alias_chain; v11u442repro VM vm02;
v11u484repro VM vm02, vm04, vm05, vm06, vm13; v11u530repro GI g_iface;
v11u574repro gs s05_iface; change r11u484repro RV rv23 fullname 22 to 5).
Surelog: regressions=0 conversions=0 changes=0. uhdm2rtlil:
regressions=0 conversions=6 (TypedefAlias, iface_port_void_method_member_write,
jeras_tcb_gpio, both modes).

A first gate, before the definition check of § modAliasStructNetBindsBase678,
read six probe regressions (v11u633repro OR or01, or03, or05, or07, or09,
or10); the second gate above is the one of the final binary.

## Content scan against the control sweep of the base

Rows whose databases moved, each rerun with the pristine binary in this
checkout: the ibex_* rows (except ibex_pmp), prim_lfsr_perm, ApbSlave,
MiniAmiq, Scoreboard, SeqDriver and SimpleUVM read the pristine binary
equal to the final one: checkout-path noise. Real movers (object-key
distance to golden, pristine -> final): Earlgrey_0_1 34038 -> 33800
(default), 42582 -> 41362 (testflags); ibex_pmp 1986 -> 1242 (both modes);
iface_actual_child_port_name_outer_genscope 81 -> 51;
iface_actual_named_like_child_port 36 -> 16;
iface_array_port_elem_member_elem_read 31 -> 26; Tnoc 6085016 -> 6598290.
Tnoc's port views of `tnoc_flit_if` (an interface with the interface port
`tnoc_types types`) now list the nested `types` views golden lists (1260
under each `u_connector`, as golden); the key count grows by the parameters
and typespecs the nested view emission leaves unreached (the case d20 shows
the same surplus, `parameter W` under the nested view, and reads
STRICT_EQUAL; d21 keeps its base first divergence at `s_t`). With
collection on those objects are not read.
