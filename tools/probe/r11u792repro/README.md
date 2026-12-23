# r11u792repro: where a block import splices the forwarded late-binding wires

Implementer pass. Base: the pushed head de3c9e35f0 plus pass 787 as
delivered (a local commit). Target: sv-tests
`generated/uvm-examples/uvm_wait_for_signal`, NOT_EQUAL at stage one on the
base. No independent verifier has run on this pass yet.

## The row on the base

The first divergence is in the definition (parse) view, at
`design(work@hdl_top) > module_inst > logic_net`. hdl_top has 190 vpiNet in
golden and in ours: the same objects in another order.

- golden: `BUS`(152:29), `GPIO`(152:41), `p`(231:3), `m_inst_id`, ..., `m_check_on_read`
- ours: `p`, `m_inst_id`, ..., `m_check_on_read`, `BUS`, `GPIO`

Pass 787's README guessed the 188 objects were package-variable copies of a
block import. They are not. They are uvm_pkg's forwarded late-binding wires,
minted on hdl_top by § hoistPoolAnyImport783 and § hoistNetsFirstModule418.
The holder is the import `import uvm_pkg::uvm_config_db;` in a begin block of
the module's third initial (top.sv 175). `BUS` and `GPIO` are the
connection-site wires of `bidirect_bus_slave DUT(.bus(BUS), .gpio(GPIO));`
(top.sv 152). § ifaceConnNetAfterForwarded452 moves those wires after the
forwarded block, and § implicitNetAfterForwarded460 does the same for
implicit nets. That move is right for a module-scope import and wrong for
this row's block import.

The residue cells m03, m12 and m14 of pass 783 stay CMP_FAIL in both views
(the first divergence is at hdl_top). They differ in the routines, the
import_typespec and the package-variable copies listed for a block-wildcard
import or a function-body import. That is not the net order, and this pass
leaves them.

## § blockImportSplicePos792

Site: src/ModuleEmit.cpp, emitModuleDef, inside the § 452/§ 460 reorder of
the definition's nets. The wire-to-package record is written in
bindHoistedClassPropRefs. State: `hoistNetPkg792` in src/law/LawState.h.
Switch: `R11U792_SPLICEPOS_OFF` (`R11U792_OFF` turns off the whole pass).

Surelog reading:
- `UhdmWriter::lateBinding` mints one wire per unresolved name, in the
  order of the module's late-binding list.
- `CompileHelper::importPackage` splices an imported package's whole list
  into that list ("Incomplete bindings").
- `CompileModule::collectModuleObjects_` makes that call for module-scope
  and header imports in its FUNCTION pass, ahead of everything. Function and
  task bodies are compiled there too.
- An import in a begin block of an initial, always or final construct
  splices when that construct is compiled (CompileStmt.cpp, the
  `paData_declaration` import arm). That happens in the OTHER pass, in
  source order, together with the instances and continuous assignments
  whose unresolved actuals and left sides call `needLateBinding`.

The rule golden shows: a package's forwarded wires stand at the source
position of the construct that holds the first import splicing them. A
package spliced at module scope, at the header, in a subroutine body, or
from file level stands first. A package reached through an imported
package's own imports splices with that package. A connection-site wire
(§ 452) or an implicit wire (§ 460) goes before the forwarded wires of every
package whose construct comes later in the source. The wires keep their
relative order. The bookmark of the forwarded block (§ 219, which the
`this` wire uses) moves with them.

After § blockImportOnModule670, a block import is a module-scope member
whose tokens keep their place inside the construct's range. The law finds
its construct by that range; an import that stays in a statement block is
found by walking the block.

Clauses, each with its pair: `CLAUSES`. Golden's `vpiNet` order of `top`
is the same in both views (parse and elaborated) on every cell. The
elaborated instance carries no forwarded wire.

| cell | golden | base | law |
|---|---|---|---|
| w01 ifc, then initial block import | BUS v | v BUS | BUS v |
| w02 initial block import, then ifc | v BUS | v BUS | v BUS |
| w03 ifc, then module-scope import | v BUS | v BUS | v BUS |
| w04 ifc, then block wildcard | BUS v | v BUS | BUS v |
| w05 port actual, then block import | y v | v y | y v |
| w06 block import, then port actual | v y | v y | v y |
| w07 assign lhs, then block import | z v | v z | z v |
| w08 block import, then assign | v z | v z | v z |
| w09 always / w10 final | BUS v | v BUS | BUS v |
| w11 function body (+ initial g()) / w12 task / w25 function | v BUS | v BUS | v BUS |
| w13 generate block import | BUS (no holder) | BUS | BUS |
| w14 header import | v BUS | v BUS | v BUS |
| w15 ifc, block import, port actual | BUS v y | v y BUS | BUS v y |
| w16 two block imports of p around ifc | v BUS | v BUS | v BUS |
| w17 p block, ifc, q block | v BUS u | v u BUS | v BUS u |
| w18 ifc port actual, then block import | ww v | v ww | ww v |
| w19 block import, then ifc port actual | v ww | v ww | v ww |
| w20 no import (control) | BUS y | y BUS | y BUS |
| w21 `$dumpvars`, then block import | top v | v top | v top |
| w22 block import of q, q imports p | BUS v | v BUS | BUS v |
| w23 with a `this` wire | BUS v this | v this BUS | BUS v this |
| w24 module import p, ifc, block q | v BUS u | v u BUS | v BUS u |
| w26 p and q in one first block | v u BUS | v u BUS | v u BUS |
| w29 w22 plus module-scope `import p::c` | v BUS | v BUS | v BUS |
| w30 w23 with the construct first | v this BUS | v this BUS | v this BUS |
| w31 block import from an included file | BUS v | v BUS | v BUS |
| w32 module port actual, package function `process::self()` wire | BUS q | q BUS | BUS q |
| w33 w32 with `wire BUS;` declared | BUS q | BUS q | BUS q |

The verifier of pass 787 measured w32 and w33 as its R/w08 and R/w09. They
are copied here as two more grid points.

Coverage: golden puts a wire before a block-spliced package's wires in 15
cells. The law reproduces 13 of them; w21 (`$dumpvars`) and w31 (the
included file) are the abstentions.

Cases (tests/probe/r11u792repro/cases/W): 24 cells, STRICT_EQUAL in both
views on the final binary. 13 of them move from CMP_FAIL; the other 11 were
already equal and keep the base's bytes.

Residues (tools/probe/r11u792repro/cases/W):
- w11, w12, w25: the net order is golden's, and the base's too. They differ
  in the import_typespec and the begin wrapper of a subroutine-body import
  (pass 670's named abstention).
- w13: the generate scope's import listing (pass 783's m21).
- w20: without any import, golden lists the connection-site wire `BUS`
  before the implicit `y`; ours lists `y` first. This is a base order of
  §§ 452/460 with no forwarded block, not this law's.
- w21: the `$dumpvars` scope wire is minted during process emission after
  the bookmark. Golden places it by position like the others. Abstention.
- w31: the construct's text comes from an included file. The law compares
  positions only within the module's own file. Abstention.

## Measurement

- Row uvm_wait_for_signal: base NOT_EQUAL stage1 (hdl_top vpiNet);
  final binary CMP_EQUAL, STRICT_EQUAL 811616 objects. The object-key
  listing of the final binary equals the base's as a multiset (only the order
  moved). With `R11U792_OFF=1` the final binary writes the base's bytes.
- 21 other UVM rows give the base's bytes: the 15 EQUAL rows of
  uvm-examples and the six open rows (uvm_slave_agent,
  uvm_slave_agent_multi_seq_item, uvm_param_vif_config_db,
  uvm_many_to_one, uvm_use_models_pipelined_get_put, uvm_ac_config_db).
  The Surelog-suite rows SimpleUVM, SeqDriver, MiniAmiq, ApbSlave,
  Scoreboard and BlockPackageImport also give the base's bytes in both
  modes.
- Neighbours: 991 probe cells in both views. These are every case of
  passes 452, 460, 418, 783, 670, 787, 219, 240, 243, 38 and their
  verifiers', plus every case under tests/probe and tools/probe whose
  source has an import in a begin block. All 1974 cell-modes keep the
  base's bytes; 8 have no database with either binary.
- Cell-modes with an object that neither golden nor the base has: 0 of 62.
- Gate prediction, written before the gate (stages probe, surelog,
  uhdm2rtlil, svtests). Probe: regressions=0, conversions=0, only-fresh=51
  (the 24 cases here and pass 787's 27). Surelog and uhdm2rtlil:
  regressions=0, conversions=0. Sv-tests: regressions=0, conversions=1
  (uvm_wait_for_signal to EQUAL).
- The gate on the final binary (stages probe, surelog, uhdm2rtlil, svtests)
  exits 0 and matches the prediction. Probe: regressions=0, conversions=0,
  only-fresh=51. Surelog: regressions=0, conversions=0. Uhdm2rtlil:
  regressions=0, conversions=0. Sv-tests: regressions=0, conversions=1
  (CONVERSION uvm_wait_for_signal: DIFFERENT -> EQUAL).
- Content scan against the control sweep of the pushed head without pass
  787: 53 rows moved. 51 of them are the fresh cases (27 of pass 787, 24
  here). The other two are uvm_slave_agent and
  uvm_slave_agent_multi_seq_item, which are pass 787's movers: the base
  binary and the final binary write the same bytes on both rows. The
  converted row has no database in the gate (it is equal), so it is not
  listed. No other row moved.
- The final binary (build of this tree) is byte-identical to the binary
  measured above; only the law's comment changed.
- With either switch set, every W cell gives the base's bytes in both views.
