# Pass 810 (implementer): lrm_package_export

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Base binary: the build of 76501b0954 (passes 804, 805 and 806 in it).
The row's two modes are the harness's: `default` (Surelog `-parse`,
ours `--single-unit`) and `testflags` (Surelog `-parse -nobuiltin`, ours
`--single-unit --nobuiltin`); both write the elaborated view too.

| Mode | verdict | dump lines (golden / ours) | object keys golden / ours, key distance |
|---|---|---|---|
| default | CMP_NOTEQUAL (uhdm-cmp exit 255) | 378 / 466 | 505 / 520, 53 |
| testflags | CMP_NOTEQUAL | 329 / 417 | the same distance, 53 |

First difference (uhdm-cmp, both modes): `module_inst work@dut`, its
`vpiParameter` / `vpiParamAssign` vectors. Golden lists `K` (home
base_pkg, `vpiImported:top_pkg`) and `K2` once each, with one
param_assign each; ours lists `K` twice (and its param_assign twice),
then `K2`.

Shape of the source there:

    package top_pkg;
      import base_pkg::*;          // brings K (and nib_t, inc)
      export base_pkg::nib_t;
      export base_pkg::K;          // an explicit item of K: shadows the wildcard clone
      export base_pkg::inc;
      localparam nib_t K2 = K + 4'd1;
    endpackage
    module dut import top_pkg::*; (...);

What moved it: Surelog v2.3, not slang. Surelog v1.96 (run here on the
same source, `-parse -nobuiltin`) lists `top_pkg::K` twice in top_pkg and
`work@dut.K` twice in dut, and the release's exporter (land799.bin, slang
v12.2) reads uhdm-cmp equal to it. Surelog v2.3's importPackage (commit
2483785048) drops the wildcard clone of a name an explicit item imports or
exports: pass 806's § explicitImportShadowsWildcard806 reproduces that in
the listing of the scope that holds the explicit item (top_pkg here, which
reads golden's now). The module `dut` copies top_pkg's vectors by its
wildcard import, and golden's copy is the shadowed one (K once); ours
still re-walks top_pkg's items (`collectPkgParams` in
`collectImportedParams`, ParamEmit.cpp) and meets K under the wildcard
`import base_pkg::*` and again under `export base_pkg::K`. This is pass
806's named residue (v11u806repro X z03, z04, z05, z16, landing/z03 s4):
"a module that imports by wildcard a package whose explicit import or
export shadowed a name keeps the shadowed clone". Nearest law: § explicit-
ImportShadowsWildcard806 (its boundary: it filters only the occurrences of
the scope's OWN items, not the re-walk of an imported package's items).

The other key differences of the row (`logic_typespec nib_t ^ref_typespec`
40 / 25, `ref_typespec ^parameter K` 9 / 12, the constants of K's
param_assign 6 / 8) are copies hanging under K's clones; whether the
typedef copies and the exported function `inc` (`logic_typespec nib_t`
at 6:32, two under a ref_typespec in golden, four without a parent in
ours) are a cause of their own is read after the clone is gone.

## Result

`lrm_package_export` reads STRICT_EQUAL in both modes (722 and 632
objects) with the first law alone; the two other laws are causes the
grid of the same construct (package export and explicit import items)
found beside it. With `R11U810_OFF=1` the target's databases are the
base's bytes in both modes.

What the row still differs in by object keys (the comparators excuse
it; read for the report): golden 505 objects, base 520, now 481; key
distance 53 on the base, 62 now, no key above golden's and the base's
count, five below both (`logic_typespec nib_t ^ref_typespec` 40 / 25 /
21, the ranges and range constants of nib_t's copies 57 / 57 / 51,
`ref_typespec ^logic_typespec nib_t` 31 / 32 / 29). These are typespec
copies: golden copies the typedef's typespec under every ref_typespec
(and parents the copy there), ours shares fewer copies and parents them
at the parameter. The removed clone K carried six such copies, which
made the base's count equal golden's by accident. The same pattern
stands in rows that are STRICT_EQUAL on the base: the never-shadowed
control W w01 (int parameters) and W w12 (a typedef'd parameter) list
exactly the key differences W w02 and W w11 list now (diff of the two
key listings empty but for the line of the module's import). So the
typedef copies and the exported function's argument typespec (no
parent in ours, a ref_typespec in golden) are the base's typespec-copy
pattern, present in equal rows, not a cause of this row; not taken.

## Laws (src/ParamEmit.cpp; `R11U810_OFF=1` drops all three)

### § pkgShadowedCloneNotCopied810 (R11U810_PKGSHADOW_OFF)

In `collectImportedParams`, the walk `collectPkgParams` of an imported
package (and the per-path walk of § diamondImportParamAssignsPerPath451):
of the parameters one package level contributes, every clone of a name
that an explicit item of THAT package names (an `import p::N;` member,
an `export p::N;` item) is dropped except the last explicit one.
Surelog v2.3's importPackage copies the imported package's
getParameterMap() / getParamAssignVec(), which are that package's
listing after dropImportedParameter / dropImportedParamAssign ran for
its explicit items (the rule § explicitImportShadowsWildcard806 already
writes in the package's own listing). v1.96 kept both clones in the
package and in the importer (Surelog v1.96 on the target, read here).
The 806 law is not edited: it reads the scope's own items; this law
reads the items of the package being copied. `export p::*` and
`export *::*` are no explicit items.

### § exportItemImportTypespec810 (R11U810_EXPORTITS_OFF)

In `emitPackage`: an export item `export p::N;` or `export p::*;` makes
an import_typespec as an import item does (span of the item, item
constant `N` at its token or a loc-less `*`), merged by source position
into the import members' list; UhdmWriter keeps the first import_typespec
of a package name, so an export item written before every import item
of its package gives the package's import_typespec. An export item after
one makes no object. `export *::*` names no package. Not a pin move
(Surelog v1.96 writes the same; the base's difference is old); found by
the grid's order axis.

### § explicitItemImportedFromItsPkg810 (R11U810_XIMPSRC_OFF)

In `collectImportedParams`: an explicit `import pc::N;` of a parameter
whose home is another package (pc re-exports it) carries vpiImported
`pc` (ImpOcc9::src, as a wildcard item's clone does); an item naming the
home keeps the home's name. In a module (W w15, w26) and a package
(w16). Not a pin move either (the shape was not in any equal row).

## Grid (tests/probe/r11u810repro/cases/W, tools/probe/r11u810repro/cases/W)

27 cells (24 gate cases, 3 residues), both modes (cell runner: Surelog
`-parse` / `-parse -elabuhdm`, ours without / with `--elabuhdm`), on the
frozen final binary, against the base; and v11u806's residues z03 to
z16.

| cell | base | final | law |
|---|---|---|---|
| w01 wildcard, no export | EQUAL | EQUAL (same bytes) | 1 control |
| w02 `export pa::K` | CMP_FAIL | EQUAL | 1 |
| w03 two export items | CMP_FAIL | EQUAL | 1 |
| w04 `export *::*` | EQUAL | EQUAL (same bytes) | 1 boundary |
| w05 `import pa::*; import pa::K;` in the package | CMP_FAIL | EQUAL | 1 |
| w06 `export pa::*` | EQUAL | EQUAL (same bytes) | 1, 2 boundary |
| w07 the module reads K | CMP_FAIL | EQUAL | 1 |
| w08 a body import | CMP_FAIL | EQUAL | 1 |
| w09 the importer a second package | CMP_FAIL | CMP_FAIL, toward | 1 residue |
| w10 `export pa::K;` before `import pa::*;` | CMP_FAIL | EQUAL | 1, 2 |
| w11 a typedef'd localparam exported | CMP_FAIL | EQUAL | 1 |
| w12 the typedef exported, not K | EQUAL | EQUAL (same bytes) | 1 control |
| w13 a function exported | EQUAL | EQUAL (same bytes) | 1 control |
| w15 module `import pc::N` (pc re-exports pb::N) | CMP_FAIL | EQUAL | 3 |
| w16 package `import pc::N` | CMP_FAIL | CMP_FAIL, toward | 3 residue |
| w17 package `import pb::N` (control of w16) | CMP_FAIL | CMP_FAIL (same bytes) | 3 residue |
| w18 `export pa::*;` before `import pa::*;` | STRICT_NOTEQUAL line | EQUAL | 2 |
| w19 `export pa::t_t;` before the import | CMP_FAIL | EQUAL | 2 |
| w20 `export pa::K;` before `import pa::K;` | CMP_FAIL | EQUAL | 1, 2 |
| w21 module `import pb::N` (control of w15) | EQUAL | EQUAL (same bytes) | 3 boundary |
| w22 typedef export after the import (w19's pair) | EQUAL | EQUAL (same bytes) | 2 boundary |
| w23 `export *::*;` before the import | EQUAL | EQUAL (same bytes) | 2 boundary |
| w24 the importer in a generate-for, three iterations | CMP_FAIL | EQUAL | 1 |
| w25 an interface and two instances import pc | CMP_FAIL | EQUAL | 1 |
| w26 module `import pc::K` (pc: wildcard and export) | CMP_FAIL | EQUAL | 1, 3 |
| w27 the target's source | CMP_FAIL | EQUAL | 1 |
| w28 two wildcard packages, `export pb::K` | CMP_FAIL | EQUAL | 1 |

Both modes read the same verdicts. v11u806 X z03, z04, z05, z16 (and
its landing/z03) move from CMP_FAIL to STRICT_EQUAL in both modes: the
806 residue "a module importing by wildcard a package whose explicit
item shadowed a name" is this law's ground. z06, z07 (a typedef and a
function under the clashing name), z10, z12, z13 keep the base's bytes.

Coverage: of the 21 cells where golden drops, places or names
differently from the base in the three laws' fields, the laws reproduce
golden in 21 (w09 and w16 move in the law's field and stay open for the
qualified-reference cause below).

Switches: `R11U810_OFF=1` gives the base's bytes on every cell (both
modes, 30 of 30 with a database; and the target, both modes). Each
switch alone turns back its own cells only: PKGSHADOW the target and the
clone cells, EXPORTITS w10 w18 w19 w20 z16 (their import_typespec),
XIMPSRC w15 w16 w26 z05 (vpiImported).

Evidence hygiene: every cell's Surelog log is free of `ERR:` and `SNT:`,
every log of ours free of errors, every exit status 0 (w14, a function
reached through `export pa::*` without a reference in pc, is rejected
by slang as the LRM requires, 26.6, and was deleted).

## Object keys (idlist23: type, name, line:col, parent type and name)

No cell lists a key neither golden nor the base lists. Per count, no
cell of the grid holds a key above both golden's and the base's count;
the cells that convert hold one to five keys below both, each the
typespec copies of the dropped clone (the int_typespec or typedef copy
under a ref_typespec: W w02 10 / 7 / 4), and in each such cell the key
listing after the law is the never-shadowed control's (w01, w12).

## Held-out neighbours (both modes, base against final)

Cells: the whole probe directories of the laws at the sites (r11u806,
v11u806, r11u471, v11u471, r11u453, v11u453, r11u451, v11u451, v11u467,
v11u469, r11u489, r11u196, tests and tools) and every probe case whose
source holds an `export p::...` item or an explicit `import p::N;`:
1691 cells, one out directory per grandparent directory, each in both
modes.

- No cell equal on the base leaves equal (either mode). Per mode 1655
  give the base's bytes; slang rejects 3 in both binaries (r11u576 EX
  ex04, v11u259 VL vl17_two_files, v11u468 VO vo07).
- 33 cells move per mode, every one toward golden by the reached part
  of the dump (lines before `weaklyReferenced`): 24 convert to
  STRICT_EQUAL (r11u471 EX ex04, ex06; v11u453 VX vx03, vx12; v11u454
  VL vl11; v11u467 VU vu02, vu09, vu10, vu15, vu16; v11u469 VE ve04, VT
  vt06; v11u471 VX vx01, vx02, vx05, vx07, vx08, vx10; v11u734 E
  e06_reexport, all in tests/probe; tools/probe v11u471 VX vx04, v11u796
  I i14_export_one, v11u806 X z03, z04, z05, z16, landing/z03), 9 stay
  open nearer to golden (v11u302 VG vg05_export_chain reached 236 to
  157 lines; v11u453 VX vx11 56 to 0 reached, open in the tail; v11u467
  VU vu07 54 to 48, vu14 239 to 15, vu18 373 to 9; v11u736 I i10 197
  to 97; v11u739 ui_export 121 to 9).
- Object keys: no cell lists a key neither golden nor the base lists
  (and none in the grid or the target, both modes). By count one cell holds a key above both: v11u471 VX vx04 (now
  STRICT_EQUAL), `constant '' 0:0 ^-` 7 / 6 / 8: the two item constants
  of package c's new import_typespec `a` (golden lists the same two;
  `import_typespec a 13:10` 2 / 0 / 2), with the base's surplus of one
  import_typespec `c` (golden 1, ours 2, the base's) on the same key.
  Keys below both (the typespec copies of dropped clones) as in the
  grid; v11u302 vg05 and v11u736 i10 rise in key distance (61 to 82, 44
  to 60) by those copies alone while their parameter and param_assign
  keys reach golden's.

## Residues

| Case | Law | What stays |
|---|---|---|
| tools/probe/r11u810repro/cases/W/w09_second_pkg | 810a | pd's listing is golden's now; the module's `assign o = pd::R;` keeps the base's difference: golden parents the folded constant at the cont_assign and gives it no ref_typespec, ours the reverse (the same in w17, unrelated to exports) |
| tools/probe/r11u810repro/cases/W/w16_pkg_explicit_reexported | 810c | pd's `N` carries golden's vpiImported pc now; the `pd::R` difference of w09 stays |
| tools/probe/r11u810repro/cases/W/w17_pkg_explicit_home | (control) | the `pd::R` difference alone, base's bytes |
| the typespec copies of an imported typed parameter | none | golden copies the typespec under each ref_typespec and parents it there; ours shares and parents copies at the parameter. In EQUAL rows too (w01, w12): not a comparator difference, not taken |

No Surelog bug found: dropping a shadowed wildcard clone is IEEE
1800-2017 26.3 (an explicit import or an export item makes the name
locally visible from that package and the wildcard candidate is not
imported), 26.6 makes an export item import the name; the place of the
import_typespec and vpiImported are representation choices.

## Predicted movers (written before the gate)

- uhdm2rtlil stage: lrm_package_export converts in both modes; no other
  uhdm2rtlil row holds an export item beside a wildcard import of the
  same package or an explicit import of a re-exported parameter (grep:
  yosys_issue_5533 exports a typedef it imported explicitly, equal and
  unchanged; err_package_import_export is rejected by slang; the pavona
  sources are no row). `regressions=0`.
- surelog stage: no row moves (the suite's export items stand in
  Verilator, Zachjs and IncompTitan, all rejected by slang).
  `regressions=0 conversions=0`.
- probe stage: the 20 tests/probe cases of earlier passes listed above
  convert (r11u471 EX ex04, ex06; v11u453 VX vx03, vx12; v11u454 VL
  vl11; v11u467 VU vu02, vu09, vu10, vu15, vu16; v11u469 VE ve04, VT
  vt06; v11u471 VX vx01, vx02, vx05, vx07, vx08, vx10; v11u734 E
  e06_reexport), the 24 new cases read EQUAL (only-fresh 24).
  `regressions=0`.
- sv-tests stage: no row moves (no export item in the checkout; no
  explicit import of a re-exported parameter). `regressions=0`.

(The probe list above names 19 cases; "20" was a miscount.)

## Gate (probe surelog uhdm2rtlil svtests, the frozen final binary; exit 0)

    probe:      regressions=0 conversions=20 changes=0 only-fresh=24 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

uhdm2rtlil: lrm_package_export default and testflags, as predicted.
Probe: the 19 predicted cases and one more, v11u114repro grid/set3/e06
(`package pk2; import pk::P; export pk::P; ...` written on one line,
which the neighbour grep for an item at the start of a line missed):
an explicit import and an export item of the same parameter, the
module's wildcard copy listed P twice; law 1 keeps the last explicit
item, golden's single P. The 24 new cases read EQUAL.

## Content scan (the gate against the control sweep of the base, 76501b0954)

70746 pairs differ in bytes; content moved in 46: the 24 new cases
(ONLY_SWEEP), the 20 probe conversions and lrm_package_export in both
modes. Two RAW_STRICT_EQUAL rows (r11u123canon t07_nested_struct_dag16,
sv-tests tnoc) read the same in pass 806's scans: the base's, not this
pass's. No open row moved: every row whose content moved is a row the
gate converted.

No independent verifier has run on this pass yet.
