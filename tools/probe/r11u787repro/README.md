# Pass 787: the class keys and typedefs an import item publishes

Implementer pass on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Base: the pushed head with pass 783 as delivered.
Targets: the sv-tests rows uvm_slave_agent, uvm_slave_agent_multi_seq_item
and uvm_wait_for_signal. After pass 783, each row's first divergence was
hdl_top's vpiTypedef listing under `import uvm_pkg::uvm_config_db;` in a
begin block of an initial.

## Step 0

On the base, each of the three rows is NOT_EQUAL at stage 1. In both views,
golden hdl_top lists two entries:

- the class_typespec `uvm_pkg::m_uvm_config_obj_misc` (class uvm_config_db,
  uvm_misc.svh 71:9), shared with hvl_top's listing;
- the import_typespec of uvm_pkg.

Ours listed 57 class_typespecs (the first typedef of every uvm_pkg class),
then the import_typespec. Nothing else in hdl_top's listing differed.

The minimal cells (grids K and I, all four modes) give the rule.
`CompileHelper::importPackage` with an import item (`object_name`) does the
following:

- it inserts only the class key whose class name is the item's
  (`if (name != object_name) continue;`);
- it copies only the DataTypeMap entry of that name;
- it copies only the variable of that name.

So `import p::cfg;` lists the typedef the package map files under the
class key `cfg` (cfg_int, the same object a wildcard import lists first),
and nothing else of p. Which typedef that is does not depend on source
order or on the specialization the block uses (k05: `z_str` declared before
`a_int`, golden lists a_int). The existing class-key table
(`pkgClassKeys24`) already chose it right.

The law modulePublishesPackageClasses45 published every class key of each
directly imported package, whether the import was a wildcard or an item.

### Pass 670's rewrite

Golden lists the same entries under a block item as under the same item at
module scope (s01 against s02, s05 against s08). Pass 670's move of a
begin-block import to module scope is therefore a sound model here, and
this pass leaves it unchanged. With `R11U670_BLKIMPORT_OFF=1` ours lists
nothing for the block forms, which is further from golden. The extra
`this_type` copies appeared under a module-scope item too, so they were
never the rewrite's. The rewrite's cases (r11u670repro, v11u670repro) and
the Surelog-suite row BlockPackageImport keep their bytes.

## The laws

### § explicitImportClassKeyOnly787 (switch `R11U787_EXPCLSKEY_OFF`)

src/ModuleEmit.cpp, the record of the law modulePublishesPackageClasses45 and its
publication. A view's record gains, per package, the names its import items
import. This covers body items, block items moved by pass 670, and `$unit`
items of the module's file. At publication, a package reached only through
items keeps only the class keys equal to an item name. The filter covers
the package's own keys and the keys it holds from its own wildcard imports
(the law transImpClassKeys466).

The filter is lifted for a package that a wildcard import of the view
reaches, directly or through the wildcard imports of a wildcard-imported
package. That package's map is copied whole, class keys included (k01,
k02, k04, k15). A wildcard import in an instantiated child does not lift
the parent's filter (k03). State: `expClsKeyNames787` in
src/law/LawState.h. It is keyed by definition name, because the elaborated
views copy the definition view's record.

### § ifcItemImportOwnTdOnly787 (switch `R11U787_IFCITEMTD_OFF`)

src/ModuleEmit.cpp, the per-package typedef pass of an interface's listing
(the loop of the law ifaceWildcardTdNameOrder180). An item pass listed, and re-parented
to the interface, every typedef of the package. It now keeps only the
typedef the item names:

- i12: `import p::nib_t;` lists nib_t alone;
- i04: a variable item lists no typedef;
- i01: a class item lists only the class key's typedef, published by the
  first law. Golden parents that typedef at the interface's definition
  view, as this route parents every typedef it lists, so the publication
  sets that parent for a key the filter kept on an interface's definition
  view.

The same lift applies: a wildcard of the same package (i14, i15), a
`$unit` wildcard import in the interface's own file (the root-file rule of
the law ifcFileScopeImportListing418; its case r11u418repro IF/if05, which
the first form of this law broke in the probe stage), or a
package reached through another wildcard-imported package (i16; sv-tests
uvm_slave_agent_multi_seq_item `apb_slave_monitor_bfm`: `import
uvm_pkg::uvm_sequence_item; import apb_slave_agent_pkg::*;`). The law
abstains on an item naming an enum constant (i03): golden lists the whole
enum after the import_typespec, which this arm does not write. That cell
keeps the base's bytes.

Clauses and their cases: `CLAUSES`. Unmeasured: a `program` importer.

## The rows

| row | base head | after the laws |
|---|---|---|
| uvm_wait_for_signal | hdl_top vpiTypedef (#501711) | hdl_top vpiNet order (#501714) |
| uvm_slave_agent | hdl_top vpiTypedef (#677112) | constant `'b1` vpiSize (#677376) |
| uvm_slave_agent_multi_seq_item | hdl_top vpiTypedef (#680134) | constant `'b1` vpiSize (#680398) |

All three remain NOT_EQUAL; their next heads are other causes:

- uvm_slave_agent, both rows: `assign PSEL[15:1] = 'b1;` (hdl_top.sv 83).
  Cell R/n04 has no import at all. Golden writes no vpiSize on the unsized
  literal, and in the elaborated view folds the right-hand side to a
  15-bit constant 32767.
- uvm_wait_for_signal: golden lists the two implicit nets of hdl_top's
  interface actuals (`BUS`, `GPIO`, top.sv 152) before the 188 package
  variable copies of the block import; ours lists them after. This belongs
  to the variable copies of a block import (the residues of pass 783, m03
  and m12). A cell without those copies (n01) is equal.

## Residues (tools/probe/r11u787repro/cases/R and the grid notes)

- i03: an item naming an enum constant in an interface (the abstention
  above).
- i02: an interface variable typed by an item-imported typedef (`nib_t s;`).
  Golden writes a weakly-referenced copy of the typedef with a
  vpiTypedefAlias; ours does not. The module form is equal.
- i10: an item beside a wildcard of another package in an interface. Golden
  merges the two packages' typedefs in one name order; the merge of
  the law ifaceTwoPkgTdNameOrder186 abstains on any explicit import.
- s12: a `$unit` item. The listing is now golden's; another difference
  remains elsewhere in the design.
- k11, k08: an item of a class whose class-scope `this_type` is the class
  key. The listing is golden's, but golden parents that typedef at the
  module and stamps it with the module's instance; ours keeps the class.
- A wildcard import in a begin block (the base lists nothing), and two
  item importers, one of them a block (the block importer lists nothing).
  Both are base residues of pass 670's ground. So is an item in a begin
  block inside a generate block, which pass 670 does not move.

## Surelog

`'b1` assigned to a 15-bit part select folds in golden's elaborated view to
32767. By LRM 5.7.1 the unsized literal `'b1` zero-extends to 1. An
uncommitted record holds the draft.

## Measurement

- Cells: 50 cells in four modes. No cell, in any mode, has an object that
  neither golden nor the base has.
- Bytes: 48 rows keep the base's bytes after each build. These are the
  CMP_EQUAL rows of pass 783's targets, 29 UVM rows, and the Surelog-suite
  rows SimpleUVM, SeqDriver, MiniAmiq, ApbSlave, Scoreboard and
  BlockPackageImport in both modes.
- The surelog stage after each law: regressions=0, conversions=0.
- The gate (stages probe, surelog, uhdm2rtlil, svtests) on the final
  binary: rc 0. Probe: regressions=0, conversions=0, only-fresh=55 (the 27
  cases of this pass and the 28 of pass 783). Surelog and uhdm2rtlil:
  regressions=0, conversions=0. Sv-tests: regressions=0, conversions=5 (the
  five rows of pass 783, the base's). This is the prediction written before
  the gate. An earlier gate, on the first form of the second law, was
  stopped after its probe stage read one regression (r11u418repro IF/if05);
  the `$unit` lift fixed it.

No independent verifier has run yet; the master assigns one.
