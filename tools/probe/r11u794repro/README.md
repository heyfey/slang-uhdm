# r11u794repro: the nets of a generate scope, an interface's child interfaces, the net type of an implicit net

Implementer pass. Base: local commit 2eefa1d808, which is the pushed head
7a4f90fa9f plus pass 792 as verified. The starting cells are pass 792's
verifier's residues (tools/probe/v11u792repro/cases X/x10, x15, x18, x28,
x29, Z/z14 to z17). No independent verifier has run yet; that is the next
step of the campaign.

Laws (each is switched alone; `R11U794_OFF=1` drops all three):

| law | switch | site |
|---|---|---|
| § genScopeConnImplicitNet794 | `R11U794_GENIMPLNET_OFF` | src/ModuleEmit.cpp, emitGenScopes' net loop and the listing after it |
| § ifaceChildIfaceInst794 | `R11U794_IFCHILD_OFF` | src/EmitHelpers.h isSimpleInterfaceBody; src/ModuleEmit.cpp emitInterfaceInstance |
| § implicitNetDefaultNetType794 | `R11U794_IMPLNETTYPE_OFF` | src/EmitHelpers.h netTypeFor, implicit-net arm |

## § genScopeConnImplicitNet794

Golden lists an implicit net as a vpiNet of the generate block's ELABORATED
gen_scope when the generate block's own module instance or gate primitive
names it as a bare port actual or terminal. The highconn ref_obj of that
connection binds to it. The net is a bare logic_net (name, vpiNetType 1, the
span of the first connection that names it, no typespec). It comes after
the block's declared nets, in the written order of the connections.

Surelog source: NetlistElaboration::bind_net_ (NetlistElaboration.cpp:3456-3494)
mints the net into the netlist of the ModuleInstance that holds the
connection, which is the generate block. UhdmWriter::lateBinding
(UhdmWriter.cpp:4080) mints only for module_inst, interface_inst and program.
So a name that only a continuous assignment's left side uses gets no net in a
gen_scope, and that assignment's reference stays unbound.

Before this pass, the exporter skipped every implicit net in the gen-scope
net loop (`continue` at the isImplicit test). The law now keeps those nets
aside. After the declared nets, it walks the block's direct Instance, InstanceArray (first
element) and PrimitiveInstance members, in source order. For each connection,
in written order, it writes a net for the first bare NamedValue whose symbol
is one of those implicit nets. The net goes into genScopeNets only, which is
what binds the highconn (ModuleEmit.cpp, "Gen-scope child HighConn refs bind
their GEN-LOCAL nets"). It never goes into netMap, so an assignment's
reference stays unbound (g12, g17).

## § ifaceChildIfaceInst794

An interface that instantiates an interface at item level (1800-2017 25.3
allows it; a module instance in an interface is illegal, so that is the only
kind of child) is an interface_inst in golden. The definition lists nothing
of the child. The elaborated interface_inst lists the child in vpiInterface,
parented to it, with no vpiInstance back-reference.

Ours used to route such an interface through the module path
(isSimpleInterfaceBody was false for any child Instance), so it wrote a
module_inst under allModules. That gave the wrong kind, a ref_module in the
definition, and a vpiInstance on the child. The law admits interface children
into the interface path and emits them in emitInterfaceInstance, but only in
the declaration view, not in a port view.

No suite row holds such an interface. I checked this with a heuristic scan of
the 6272 fenced Surelog and uhdm2rtlil sources (calibrated on x28 and i02): 0
hits. The EQUAL probe cases with nested interfaces (r11u313 GQ/q07,
v11u313 VG/vg16, vg46, r11u315 VA/a18, VC/c13) all hold the child inside a
GENERATE block of the interface. That shape is not a direct member, so it
was already on the interface path and the law does not reach it.

## § implicitNetDefaultNetType794

A module's implicit net carries the `default_nettype in force. Surelog
writes getVpiNetType(m_defaultNetType) on both of its mints
(UhdmWriter.cpp:4092, NetlistElaboration.cpp:3482). The measured values are
tri 4, wand 2, wor 3, tri0 5, tri1 6, trireg 7, triand 8, trior 9 and uwire
13, in both views, for a port actual and for an assignment's left side.
Ours always wrote 1.

The law reads slang's NetSymbol::netType.netKind. A generate scope's net
stays 1 under `default_nettype tri` (g_tri_gen against g_wire_gen):
genScopeConnImplicitNet794 writes vpiWire itself.

## Grid (both views; base = base.bin md5 714f262eee59706f1ef2b0deca393cd5)

The cases are under tests/probe/r11u794repro/cases. Every one of them reads
STRICT_EQUAL on the final binary in both views.

| grid | cells | base | final |
|---|---|---|---|
| A, G (generate scope) | a01 and g02 to g30, plus the pair cells p01, p02 | CMP_FAIL in every cell except g06, g10 and p02 (EQUAL, no net in golden) | all STRICT_EQUAL |
| I (interface) | i03, i05, i07 to i13 | CMP_FAIL, except i12 (EQUAL, a simple interface) | all STRICT_EQUAL |
| N (net type) | n_wire, n_tri, n_wand, n_wor, n_tri0, n_tri1, n_triand, n_trior, n_trireg, n_uwire, a_tri_assign, a_wire_assign, gate_tri, child_tri, g_tri_gen, g_wire_gen | CMP_FAIL wherever the kind is not wire | all STRICT_EQUAL |
| pass 792 residues | v11u792 X/x10, Z/z16, Z/z17 | CMP_FAIL | STRICT_EQUAL in both views |

Coverage of law 1: golden writes gen-scope nets in 27 cells, and the law
reproduces all 27. The axes covered are: generate-if, else branch, case,
for with 1 and 3 iterations, nested, unnamed, named and positional
connections, the reversed order, two instances, a gate, a UDP, an instance
array, a child instantiated twice, sibling blocks, the name in the block and
at module level (before and after), an assignment before and after, and a
declaration before and after.

The cell g25 (a module instance in an interface's generate block) and an
interface `assign q = z` cell were dropped: slang rejects both.

Switch-off identity: `R11U794_OFF=1` on every cell of every grid
(62 cells, both views, 124 databases) gives the base binary's bytes.

Objects neither golden nor the base has (idlist kind, name and parent kind,
both views), measured: in x28, z14 and z15 only (the v11u792 residue cells,
which stay CMP_FAIL).
- x28: `import_typespec 'p' ^interface_inst`. Golden has one copy, the base
  had two parented by module_inst, and ours now has one parented by
  interface_inst. The same key is what the base already writes on the
  STRICT_EQUAL simple-interface cell i12.
- z14 and z15: `logic_typespec ^logic_net 'z'`. This is the interface path's
  typespec on an interface instance's implicit net, which the base already
  writes on i01 (residue below).

Every one of these is the interface path's existing bytes for the same
construct, not a new mint.

## Neighbours (tools/probe, base against final, both views)

I selected 3261 tools/probe cases through the fence:
- every case of passes 418, 452, 460, 696, 783, 792, 313 and 315 and their
  verifiers;
- every case holding `default_nettype;
- every case whose interface holds an item-level instance (heuristic scan);
- every case holding a generate construct and an instantiation-like item.

| result | cells |
|---|---|
| base bytes in both views | 3190 |
| no database with either binary | 20 (one of them, v11u254 F/vf04_hier elab, segfaults on the base too) |
| moved | 71 |

All 71 moved cells were CMP_FAIL in both views on the base. After the change:
- 47 read STRICT_EQUAL in the parse view and 45 in the elaborated view;
- every other moved cell has fewer dump-diff lines against golden.

Object keys (kind, name, parent kind) that neither golden nor the base has
turn up in 6 cells, all of them in both views:
- x28, z14 and z15: see above.
- v11u315 V/v02_iface_body and X/vx01_iface_body: `import_typespec 'pk'
  ^interface_inst`, as in x28.
- v11u685 landing/q02: `begin '' ^gen_for`. The interface path writes a
  generate-for's named block of the DEFINITION as an unnamed `begin`. The
  base does the same on the simple interface i14 (residue, CMP_FAIL on both
  binaries), and i15, the same interface with a child, moves from 66 to 31
  diff lines.

Each of these keys is the interface path's existing answer for the same
construct. The interface that now takes that path gains it, and loses the
module path's surplus.

## Gate (final.bin md5 bc5cd3a29a28a3b21bb6cabf7c993a25; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

Prediction, written before the gate: probe regressions=0 with only-fresh
126 (pass 792's 71 and these 55); surelog and uhdm2rtlil 0, 0, 0; svtests
regressions=0 with the one base mover uvm_wait_for_signal.

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=126 only-committed=0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=1 changes=0: `CONVERSION generated/uvm-examples/uvm_wait_for_signal.sv: DIFFERENT -> EQUAL` (pass 792's, in the base) |

## Content scan (the gate against control/base792)

62089 pairs with other bytes:
- 62031 STRICT_EQUAL;
- 2 RAW_STRICT_EQUAL (the probe case t07 and the sv-tests tnoc row, as in
  every scan);
- 56 ONLY_SWEEP. 55 of them are this pass's new cases. The other is the
  sv-tests row uvm_param_vif_config_db: DIFFERENT in this gate and in the
  committed baseline, EQUAL with no database in the control. The base binary
  on the row's own command line gives the final binary's content
  (uhdm-strictcmp --canon-fullname 2: STRICT_EQUAL, 1185937 objects), so
  this pass does not touch it.

No suite row's content moved.

## Residues

| cell | first difference | ground |
|---|---|---|
| tools/probe/r11u794repro/cases/I/i01_if_assign, i02_if_inst_actual, i06_port_pass; v11u792 X/x28, X/x29, Z/z14, Z/z15 | An interface's late-binding nets: golden has no net in the definition, and the definition's reference binds the INSTANCE's net `work@top.h.z`, which has no typespec. Ours writes the net on the definition, and its instance net has a typespec. In i06 golden also has the connection-site wire `work@top.h.BUS` on the instance. | This was target 2 of the brief; not taken, since the pass stopped at three laws |
| v11u792 X/x18 | the block-import forwarded wire `v` under `default_nettype tri`: golden 4, ours 1 | abstention of law 3: the exporter's own late-binding mints (about ten sites in ModuleEmit.cpp: noteLateBindNet119 callers) still stamp vpiWire |
| v11u792 X/x15 | golden's second copies of an instance array's actual wires (module scope) | not taken |
| tools/probe/r11u794repro/cases/I/i14_genfor_simple, i15_genfor_child | an interface definition's generate-for named block: golden `named_begin 'f'`, the interface path `begin ''` | the interface path, before this pass (i14 is the same on both binaries) |
| lc792 y02 (the master's cell) | its gen-scope nets are now golden's; what is left is the import_typespec listing | pass 670's and 783's ground |
