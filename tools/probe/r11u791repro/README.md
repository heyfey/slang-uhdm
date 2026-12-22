# r11u791repro: the vpiInstance of a typedef copy's own objects (uvm_param_vif_config_db)

Base: the pushed head plus pass 788 as verified (a local commit). Implementer
pass; the master assigns the verifier. Target: sv-tests
uvm-examples/uvm_param_vif_config_db, NOT_EQUAL at stage one (uhdm-cmp).

## How uhdm-cmp reaches an instance (the finding the row needed)

Every generated `Compare` of UHDM starts with
`if (!context->m_visited.insert(this).second) return 0;`, where `this` is
the GOLDEN object. `typespec::Compare` compares `vpiInstance` last
(`SafeCompare(lhs->Instance(), rhs->Instance())`). So an instance pointer
is compared only when golden's package object has not been visited yet.
`design::Compare` walks AllPackages (the DEF views), then TopPackages,
AllClasses, and so on.

A typespec whose instance is a TOP package is therefore compared only when
the walk reaches it from a DEF-view package before it enters that TOP
package. A class body hangs under the TOP package only. So a class
property's copy is compared only when a DEF package reaches the class
through a class_typespec: a formal (A/a02) or a variable (A/a01) in an
importer. The same copy reached from the module (a03) or through a class
extends (a04) is never compared. This is why the verifier's r01 read EQUAL
with the same wrong instance.

`bin/cmpwhy.cpp` replays the comparison. On a failure it lists the visited
golden objects whose instance is the failed object: the reached typespec
and its DFS ancestors, with parent chains. `bin/build.sh` builds it and
the lister `tsinst`.

## The row

| binary | verdict | the reached object (cmpwhy) |
|---|---|---|
| base | NOT_EQUAL stage1 (uvm_pkg / sfr_test_pkg) | the inner bit_typespec `uvm_field_flag_t` (alias target of the copy typing the imported parameter UVM_ABSTRACT) in the param_assign of class_typespec SFR_cfg_t: golden uvm_pkg#TOP, ours sfr_test_pkg#DEF |
| law 1 | the same | the same object (the m_bits copy is not the reached one) |
| laws 1+2 | **CMP_EQUAL, STRICT_EQUAL 1185937 objects** | |

The verifier of 788 named `uvm_packer::m_bits`'s copy. That copy is wrong
in the row too, but uhdm-cmp does not reach it there. The reached object
is the one above (step 0 was corrected to the master).

## § clsPropCopyHomeTop791

src/UhdmExporter.cpp, in § clsPropLawSAliasName243. Switch
`R11U791_PROPHOMETOP_OFF`.

A class property's own LAW-S copy (243 mints it, parented at the property)
is instanced at the TOP view of the package that DECLARES the typedef.
Before this law it took the instance of the shared copy it was made from
(the importer whose listing clone LAW S memoized, a DEF view).

Golden reads home#TOP in both views in every cell of grids A, B, C and D:
- one importer (a02), two importers (b02) and anti-sorted importers (b03);
- an explicit import (b05), a chain (b13), no module import (b10);
- a static property (b12), two classes (b11);
- bit, logic and int typedefs (a02, b08, b09);
- the class in the importer (c01) or in a module (c02);
- reached from the home's own DEF listing (b14, d02).

The formal's copy in the home's own DEF listing is home#DEF (d01, law 36's
rule): that is the view boundary. Enum and struct properties have no such
copy (b06, b07).

Cells (both views, base -> law): a01, a02, b02, b03, b05, b08, b09, b10,
b11, b12, b13, c01 go from CMP_FAIL to STRICT_EQUAL. a03, a04, b14, c02,
d02, r01 and r02 stay STRICT_EQUAL, with their bytes moved toward golden.
b01, b04, b06, b07 and d01 keep the same bytes.

Residues (abstentions, CLAUSES):
- c03 and c05: a property typed by `up::bs_t`. Golden binds the listing
  object and has no copy; the 243 site mints one (STRICT_NOTEQUAL name,
  unchanged verdict; the copy's instance now reads home#TOP).
- r03 (tools/probe/v11u788repro): a package variable of the typedef.
- c04: a typedef of the typedef (an unparented bare copy at the importer's
  DEF view, golden home#TOP).

## § ownAliasTargetInstOfHead791

src/UhdmExporter.cpp, at the end of exportDesign's `sync587` lambda. Every
exit of exportDesign runs that lambda last; opArr766 follows it on one path
and writes no instance. Switch `R11U791_CHAININST_OFF`. No state.

Golden: in an own alias link (copy T -> its Typedef_alias reference,
parented at T -> the alias-target copy A, parented at that reference), A
always has T's vpiInstance. That holds for every one of the 7000-odd links
of the row's golden database and of the E and F cells (`cmpwhy --pairs`:
differ=0 on golden in every holder kind).

Ours: impTsChain402 (§ unitImpTdParamTsClone402 / § classImpTdParamTsClone408)
copies the parameters of a package typed by a typedef into importer
packages, class listings, modules and interfaces, and clone_tree copies
them into the specializations' param_assigns. It gave A the instance of
its source. The source is the importer's shared alias target, which holds
the last importer's DEF view. In the row, 1349 of 1523 links under
param_assigns differed, and 44 links of bit_var under ref_obj did too.

The law sets A's instance to T's on an own link when T is instanced at a
package and A is the same typedef (same name), design-final, to a fixed
point. The two restrictions are golden's boundaries. The first gate of
this pass ran the law without them and read 112 probe regressions there:
- a head with no instance: golden keeps A at the module_inst (module
  typedefs: r11u112repro t/t01_ccs, r11u644repro RV/rv13_local_td,
  r11u733repro A/a01_loop_2d, r11u729repro R/r0);
- a typedef of another package's typedef: golden keeps A at that
  typedef's home (v11u478repro VF/vf11: `M_T` in h aliases `e::mode_e`,
  target at e#TOP).
Over the cached goldens of all 61847 probe cases (scratch `goldlinks.py`
with `cmpwhy --pairs -v`), no own link with a package-instanced head and a
same-named target has a target instance other than the head's. 19 links
with a package head and another-named target do; the law does not touch
those.

Why some of ours were already right: in the row's specialization
param_assigns, every chain is two links deep (T -> A1 -> A2). In the
base, the first targets (740) were at uvm_pkg#TOP, the head's. The
writer, 408's class-listing copy, mints them with the head. The second
targets (740) were at sfr_test_pkg#DEF. impTsChain402 copied them from
the importer's shared alias target, the last importer's DEF listing.
Golden has both levels at the head's instance (736 TOP and 4 DEF on
each level). With it, ours differs on 0 own links in every E and F cell
(base: 6, 6, 10, 22, 14, 31) and in the row.

| cell | parse base -> law | elab base -> law | own links differing (ours) |
|---|---|---|---|
| E/e01 | EQUAL -> EQUAL (bytes toward golden) | EQUAL -> EQUAL | 6 -> 0 |
| E/e04 (pair: plain type) | EQUAL, same bytes | EQUAL, same bytes | 0 |
| F/f01, f02, f03 | EQUAL -> EQUAL (bytes toward golden) | STRICT_NOTEQUAL depth, same first divergence (another cause) | 22/14/31 -> 0 |
| E/e02, e03 (residues) | CMP_FAIL -> CMP_FAIL | the same | 6/10 -> 0 |

## Measurements on the rows (both laws, final.bin)

Typespec instances that differ from golden (scratch tool `tsinst` +
`instdiff.py`: the multiset of (kind, name, line, parent, alias, instance)
keys; golden-only / ours-only). Base is the 788 verified binary.

| row | verdict base -> law | golden-only base -> law | ours-only base -> law |
|---|---|---|---|
| uvm_param_vif_config_db | NOT_EQUAL stage1 -> **STRICT_EQUAL** | 30090 -> 26619 | 25637 -> 22166 |
| uvm_slave_agent | NOT_EQUAL stage1 (kept) | 19182 -> 17345 | 16355 -> 14518 |
| uvm_slave_agent_multi_seq_item | NOT_EQUAL stage1 (kept) | 19360 -> 17427 | 16527 -> 14594 |
| uvm_wait_for_signal | NOT_EQUAL stage1 (kept) | 9536 -> 8787 | 8182 -> 7433 |
| uvm_many_to_one | STRICT_NOTEQUAL type (kept) | 49559 -> 43492 | 43117 -> 37050 |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type (kept) | 19015 -> 17210 | 16086 -> 14281 |
| uvm_ac_config_db | STRICT_NOTEQUAL actual (kept) | 20580 -> 18001 | 17384 -> 14805 |
| apb_protocol_monitor | EQUAL (kept) | 198 -> 198 | 303 -> 303 |
| uvm_generation_seq_persistence | EQUAL (kept) | 31120 -> 26819 | 27102 -> 22801 |
| uvm_generation_seq_poly | EQUAL (kept) | 31120 -> 26819 | 27102 -> 22801 |
| uvm_messaging_example | EQUAL (kept) | 9611 -> 8740 | 8307 -> 7436 |
| uvm_overriding | EQUAL (kept) | 18205 -> 16854 | 15523 -> 14172 |
| uvm_priority_arbitration | EQUAL (kept) | 9458 -> 8683 | 8160 -> 7385 |
| uvm_test_init | EQUAL (kept) | 79118 -> 71847 | 68837 -> 61566 |
| uvm_vif_config_db | EQUAL (kept) | 19051 -> 17217 | 16282 -> 14448 |
| SimpleUVM default, testflags | EQUAL (kept) | 240 -> 240 | 307 -> 307 |
| SeqDriver default, testflags | EQUAL (kept) | 6792 -> 6791 | 5762 -> 5761 |
| MiniAmiq default, testflags | EQUAL (kept) | 7080 -> 7079 | 6000 -> 5999 |
| ApbSlave default, testflags | EQUAL (kept) | 2 -> 2 | 4 -> 4 |
| Scoreboard default | EQUAL (kept) | 275 -> 275 | 311 -> 311 |

Scoreboard testflags: my own row runner's command line made both
binaries exit 3. That is the runner's translation, not the row; the gate
reads the row.

Nothing else moves: the uhdm-dump of base against the law differs only in
the `\_package:` line under a vpiInstance (MiniAmiq default: 1 of 2.0M
lines; uvm_messaging_example: 673 of 2.3M). On every cell of grids A to F
and R, the sorted object-key listing (idlist: kind, name, line, parent) is
identical for base and law: 0 cells with an object neither golden nor the
base has.

With `R11U791_OFF` set, all 35 cells in both views (70 databases) give the
base's bytes.

## Gate and content scan (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:
- probe: regressions=0, conversions=5, changes=1, only-fresh=102. The
  conversions, the change and 75 of the fresh rows are pass 788's (the
  committed baselines predate it); the other 27 fresh rows are this
  pass's cases.
- surelog: regressions=0, conversions=0.
- uhdm2rtlil: regressions=0, conversions=0.
- svtests: regressions=0, conversions=1
  (uvm-examples/uvm_param_vif_config_db, DIFFERENT -> EQUAL).

Content scan against the sweep of the base: 27 rows moved, all of them
this pass's own fresh cases (ONLY_SWEEP). Every other pair reads
STRICT_EQUAL (2 RAW_STRICT_EQUAL). The scan's comparator does not read
vpiInstance, so the instance-only moves of the suite rows do not show
in it. The per-row instance counts above are the evidence for those
rows.

No independent verifier has run yet; the master assigns one.

## Residues

- C/c03, C/c05: a property typed by `up::bs_t` (scope-qualified). 243
  mints a copy golden does not have (STRICT_NOTEQUAL name, base and law).
- C/c04: a typedef of the typedef in the importer. An unparented bare copy
  at the importer's DEF view, golden home#TOP. CMP_FAIL on base and law;
  the law moves nothing.
- E/e02, E/e03: a package variable `int v = PA` in an importer. Golden's
  folded initializer constant holds a ref_typespec ours lacks (CMP_FAIL on
  base and law).
- F/f01 to f03, elaborated view: STRICT_NOTEQUAL depth, the same first
  divergence on base and law.
- r03 (tools/probe/v11u788repro/cases/R): a package variable of the
  typedef in an importer (CMP_FAIL, base and law).

No Surelog bug was found.

