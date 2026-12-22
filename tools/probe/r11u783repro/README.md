# r11u783repro: the 12 open UVM rows of sv-tests, the late-binding wires

Base: the pushed head aa9c0e6fc3 plus pass 781 as delivered (a local
commit). Implementer pass; the master assigns the verifier. No independent
verifier has run on these laws yet.

## Step 0: the rows on the base

| Row | Verdict | First divergence |
|---|---|---|
| uvm_ac_config_db | STRICT_NOTEQUAL actual | uvm_reg_map.svh 2245 |
| uvm_ef_vif_config_db | NOT_EQUAL stage1 | interface net `uvm_integral_t` (cause N) |
| uvm_id_register | NOT_EQUAL stage1 | cause N |
| uvm_many_to_one | STRICT_NOTEQUAL type | `edges_t` uvm_phase.svh 443:23 (cause C) |
| uvm_param_vif_config_db | NOT_EQUAL depth | uvm_misc.svh 162 `len` |
| uvm_slave_agent | NOT_EQUAL fullname | `uvm_resource_base` work@hdl_top / work@hvl_top |
| uvm_slave_agent_multi_seq_item | NOT_EQUAL fullname | the same |
| uvm_use_models_bidir_get_put | NOT_EQUAL stage1 | cause N |
| uvm_use_models_bidir_item_done | NOT_EQUAL stage1 | cause N |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type | `edges_t` (cause C) |
| uvm_use_models_unidirectional | NOT_EQUAL stage1 | cause N |
| uvm_wait_for_signal | NOT_EQUAL fullname | `uvm_resource_base` |

## § impCopyArgLateWire783 (cause N)

src/ModuleEmit.cpp, helpers impCopyArgNames783 / impCopyArgWires783 after
pkgVarTdUnseen635; the mint in emitModuleDef (modules) and in
emitInterfaceInstance (interfaces). State impArgWireDefs783 in
src/law/LawState.h. Switch `R11U783_IMPARGWIRE_OFF`.

An importing module's copy of a package declaration typed by a class
specialization (`res#(x) tmp`, the out-of-body constructor locals the
importer lists as package copies) carries the specialization's ordered
type arguments. Surelog's netlist elaboration (NetlistElaboration
bind_net) cannot see an argument's name in the importer and mints an
implicit `logic_net` for it. Golden's form: vpiNetType 1, no typespec, the
identifier's span, no file, after the importer's own nets, one per name.

- A module lists it on its definition, not on its instances (n21, n29).
- An interface lists it on its FIRST elaborated instance only, not on the
  definition (n27, n28).
- Each ordered type argument in order (n31); a local in a begin block
  alike (n37). A nested `res#(box#(it_t))` gives `it_t` only (n32).
- The copy must be reached through the importer's OWN wildcard import,
  transitively through packages' wildcard imports. A copy reached only
  through a file-level `$unit` import gives none (n35, n38 against n36).
- No wire: a name visible in the importer (n22, an explicit import of
  it), a keyword argument (n33), a value parameter's argument (n24), a
  named assignment (n26), a scoped argument (n23), a program (n34), a
  package importer (n18).

Cases tests/probe/r11u783repro/cases/N, EQUAL in four modes. Residues
under tools/probe/r11u783repro/cases/N write the wire as golden does and
differ earlier, in the base's class copies (type_parameter heads, package
`up` copies): n17, n18, n23, n30, n32, n34, n35, n36 (nd and bd EQUAL), n38.

## The net full name (3 rows): three laws

uvm_wait_for_signal and the two uvm_slave_agent rows. Golden's hdl_top,
whose only uvm import is `import uvm_pkg::uvm_config_db;` in a begin block
of an initial, holds the 188 late-binding wires of uvm_pkg's hoisted
out-of-body bodies and `this`. Ours put them all on hvl_top
(`import uvm_pkg::*`), because the forwarded-wire pool
(collectMaterializedPkgs, used by hoistNetsFirstModule418) counts wildcard
imports only.

### § hoistPoolAnyImport783

src/ModuleEmit.cpp, bindHoistedClassPropRefs, after the pool is read.
Switch `R11U783_HOISTANYIMPORT_OFF`. State heldPkgs783.

CompileHelper::importPackage splices the package's late-binding list into
the importer for every import item, so an explicit import makes the
module a holder, like a wildcard does:
- an explicit import at module scope, of a class (m07) or a variable (m09);
- one in a begin block of a process (m06; m08 with the holder second in
  the source);
- one in a function body (m14, residue).
The first holder in the design's module order mints the wires (m13 is the
holder alone). Two wildcard importers stay as they were (m10, m11). A
generate block's import makes no holder: golden m21 keeps the wire in the
later wildcard importer. The walk follows statement blocks and
subroutines only.

### § thisHeldByImport783

src/TypeEmit.cpp, thisImplicitNetBoth38: the hit filter, the
first-listing home of thisNetFirstListingModule418, the per-module groups
of thisNetPerListingModule452, and the home-listed filter of
thisNetHomeListedOnly243v. Switch `R11U783_THISHELD_OFF`.

A holder by explicit import lists no routine of the package. Its late
binding still reaches the package's forwarded list:
- it mints the `this` wire and binds the class-parented original of an
  OUT-OF-BODY routine, whose package lists the `cls::f` definition (m16
  ahead of a wildcard importer, m18 alone, m17 the wildcard control);
- a routine written in the class body gives no wire (m19, m20; in
  uvm_wait_for_signal uvm_agent::build_phase's `this@56:63` stays
  unbound);
- the anchor law 243 counts the holder's routines as listed: golden
  work@hdl_top.this at 915:29, the anchor hvl_top gave before.

### § hoistHomeIsBodyPkg783

src/ExprEmit.cpp, the class-property arm of the hoisted-reference record
(classPropRefs). Switch `R11U783_HOISTBODYPKG_OFF`.

An unresolved property name in an out-of-body body enters the late-binding
list of the package that compiled the BODY, not of the package whose class
declares the property:
- h01: d extends p::c, d::g in q reads `v`, hdl_top imports p alone and
  comes first. Golden work@hvl_top.v; ours work@hdl_top.v.
- h02: both packages hold bodies reading `v`, so each holder mints its own
  wire.
- h03: one module importing q, unchanged.
On the base this was hidden while one module held both packages.
uvm_slave_agent's apb_slave_sequence::body reads uvm_sequence_item's
`m_sequencer`: golden hvl_top `m_sequencer@67:5`.

Cases tests/probe/r11u783repro/cases/M, T and H, EQUAL in four modes.
Residues under tools/probe/r11u783repro/cases/M:
- m03, m12, m14 write the wires as golden does. Golden also lists in the
  block or function holder the package variable copies (`pv`, `loc`) that
  ours does not; that is the block-import listing, pass 670's neighbour.
- m21 differs in the generate scope's import listing.

## Rows after the laws

| Row | Base | After cause N | After the full-name laws |
|---|---|---|---|
| ef_vif_config_db, id_register, bidir_get_put, bidir_item_done, unidirectional | NOT_EQUAL | EQUAL | EQUAL |
| slave_agent | fullname #257771 | the same | NOT_EQUAL name #677112 |
| slave_agent_multi_seq_item | fullname #258161 | the same | NOT_EQUAL name #680134 |
| wait_for_signal | fullname #179185 | the same | NOT_EQUAL name #501711 |
| the other 4 | unchanged | unchanged | unchanged |

The three full-name rows now read every late-binding wire as golden does.
base.bin against the final binary on uvm_wait_for_signal differs only by
those wires moving from hvl_top to hdl_top. Their new head is a residue of
the base: hdl_top's vpiTypedef. Golden lists one class_typespec
`uvm_pkg::m_uvm_config_obj_misc` (parent hvl_top) ahead of the block
import's import_typespec; ours lists the importer package's `this_type`
class_typespec copies there. That is the block-import typespec listing,
next to pass 670 and to pass 782's class_typespec copies; it is not this
pass's.

## Evidence

- Regression set: the 12 sampled EQUAL UVM rows, the 9 rows pass 781
  converted, the 8 packet rows, and the suite rows (SimpleUVM, SeqDriver,
  MiniAmiq, ApbSlave, Scoreboard, BuildUVMPkg; default and testflags).
  40 of 40 give base.bin's bytes.
- Neighbour scan, base against the final binary: 3728 dut.sv cells of the
  hoist, `this`, import and block-import passes (38 through 781), four
  modes. 110 cell-modes differ.
  - 34 are cells slang rejects or that crash on dut.sv alone; neither
    binary writes a database. These are multi-file cells, plus v11u769 d16
    (an elab segfault, rc 139, with both binaries).
  - 4 are a gate case, tests/probe/v11u240repro P/p02: an inherited `cnt`
    read in p2's out-of-body zd::dget (§ hoistHomeIsBodyPkg783). The wire
    order own, cnt, mine is golden's. ne and be go from NOT_EQUAL to EQUAL;
    nd and bd stay EQUAL.
  - 72 are in 18 residue cells under tools/probe (pass 771 C, E, H and
    landing; pass 781 F; v11u452 VH; v11u769 D and landing).
    - c03, c04, c09 and vh02 go from NOT_EQUAL to EQUAL in four modes, and
      d01 in nd and bd.
    - The rest stay NOT_EQUAL in all four modes, with no new object.
- New objects: every case of this pass, the 18 moved neighbours and p02,
  in four modes, each against golden and the base. 236 cell-modes are
  measured; 0 hold an object neither golden nor the base has.
- With the four switches off, the final binary gives base.bin's bytes on
  all of those cells in four modes.
- Surelog: `-elabuhdm` on n35 and n38 (a class copy reached through a
  file-level `$unit` import) dies of a segmentation fault (rc 139) in
  "Elaborating UHDM", so those two cells have no golden in the elab modes.
  Not LRM-decided here; the crash is recorded for the master.

## Gate and content scan

One gate on the final binary, stages probe, surelog and svtests, rc 0, as
predicted:
- probe: regressions=0, conversions=1 (v11u454repro VL/vl10, the base's
  pass 781), only-fresh=41 (the 28 cases here and 781's 13, all EQUAL).
- surelog: regressions=0, conversions=0.
- svtests: regressions=0, conversions=17. Five are this pass's rows to
  EQUAL. Twelve are the base's pass 781 rows: nine to EQUAL, three to
  STRICT_NOTEQUAL.

Content scan against control base778: 49 rows moved, 41 of them the fresh
cases.
- vl10 and uvm_ac_config_db, uvm_many_to_one and
  uvm_use_models_pipelined_get_put give base.bin's bytes: the base's moves.
- uvm_slave_agent, uvm_slave_agent_multi_seq_item and uvm_wait_for_signal
  are this pass's full-name rows (above).
- uvm_param_vif_config_db gains 4 objects, all on golden's keys: the
  interface instance's cause N wires (work@hdl_top.SFR_MASTER.uvm_integral_t
  and the rest). It has no object outside golden and the base, and its
  first divergence is unchanged.
- The two RAW_STRICT_EQUAL rows (tnoc, r11u123canon t07) give base.bin's
  bytes.

## Not done here

Cause C (`edges_t`, 2 rows), uvm_ac_config_db, uvm_param_vif_config_db,
the hdl_top typedef listing of the three full-name rows, and pass 782's
shape C cases.
