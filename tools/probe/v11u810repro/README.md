# Pass 810, verifier (v11u810repro)

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

Verdict (second round): ACCEPT-WITH-FIX on § pkgShadowedCloneNotCopied810,
ACCEPT on the two others. The fix is the abstention
§ repeatImportAbstains810v (`R11V810_REPEATIMP_OFF`); see "Second round"
at the end. The first round's text below is kept as measured.

- § pkgShadowedCloneNotCopied810: ACCEPT-WITH-FIX. It carries the target
  and 18 of the 20 probe conversions.
- § exportItemImportTypespec810: ACCEPT. It carries v11u454 VL vl11
  and v11u471 VX vx01. Surelog v1.96 writes the same, so this is an old
  difference.
- § explicitItemImportedFromItsPkg810: ACCEPT. It carries no earlier
  probe case, only its own cells. Surelog v1.96 writes the same, so this
  is an old difference.

Named residues: the base's typespec-copy pattern; a second import of
one package in one scope; imports inside a generate block or a
function. See Residues.

## Base, binaries, switch-off identity

The base is a4a50cf79c. The patch is the implementer's
r11u810.rebased.patch, moved onto this base by the master. Two
binaries are compared: the base's build and the rebased build. The
rebased build is the verified binary, since the verifier changed no
code.

- With `R11U810_OFF=1`, the verified binary gives the base's bytes on
  every cell with a database. That covers both modes on 47 + 2038 + 82
  cells, and the target in both views.
- The cells are:
  - the implementer's 24 cases and 3 residues;
  - the 20 converted cases;
  - the 2038 neighbours, which include every case of passes 453 and 471
    and their verifiers (258 cells: all have the base's bytes, so the
    three edited older lines are covered);
  - the 80 grid cells of this file, plus b12;
  - the master's y01 and y02.
- Each switch set alone gives back only its own law's cells:
  - `R11U810_PKGSHADOW_OFF` gives back the target and 18 of the 20
    conversions.
  - `R11U810_EXPORTITS_OFF` gives back vl11 and vx01.
  - `R11U810_XIMPSRC_OFF` gives back none of the 20; it gives back w15,
    w26 and w16.
- Each switch alone on the target:
  - PKGSHADOW off gives the base's bytes (NOT_EQUAL).
  - EXPORTITS off or XIMPSRC off gives the verified bytes (STRICT_EQUAL).
- Exit status: every run of either binary exited 0, except on sources
  slang rejects. Those exited 3 or 4, the same in both binaries.
  `uhdm-dump` and both comparators ran on every database. No log holds
  a crash.

## Item 1: the merge

The table compares the base, the rebased binary and the target. The
cell runner runs Surelog `-parse` or `-parse -elabuhdm` with
`-nobuiltin`, and ours with or without `--elabuhdm` and `--nobuiltin`.

| set | base | rebased |
|---|---|---|
| 24 own cases | 18 CMP_FAIL or STRICT_NOTEQUAL, 6 EQUAL | 24 STRICT_EQUAL, both modes |
| 20 conversions | CMP_FAIL (vl11 and vx01 STRICT_NOTEQUAL line) | 20 STRICT_EQUAL, both modes |
| residues w09, w16, w17 | CMP_FAIL | CMP_FAIL (w17 has the base's bytes) |
| lrm_package_export, default | NOT_EQUAL stage1 | STRICT_EQUAL 722 objects |
| lrm_package_export, testflags | NOT_EQUAL stage1 | STRICT_EQUAL 632 objects |

## Item 2: § pkgShadowedCloneNotCopied810

The grid is held out. It was built from the construct's axes, and every
cell was judged in both modes. The cells are under
`tests/probe/v11u810repro/cases` (equal) and
`tools/probe/v11u810repro/cases` (open).

Four readings were taken on every cell:
- the gate's chain;
- object keys (idlist23: golden, base, verified);
- the importer's parameter list in order, with each parameter's
  vpiImported, read from the dump;
- a count of the param_assign entries.

### Item kinds (pc: `import pa::*; export pa::<item>;`)

| cell | item | base | verified | parameter list against golden |
|---|---|---|---|---|
| A a01 | localparam | CMP_FAIL | EQUAL | equal |
| A a02 | parameter | CMP_FAIL | EQUAL | equal |
| A a10 | typedef and typed parameter | CMP_FAIL | EQUAL | equal |
| E e09 | sized `8'hA5` and unsized `'h3` parameters | CMP_FAIL | EQUAL | equal |
| A a03 | typedef | EQUAL | same bytes | the law does not fire |
| A a04 | enum member | EQUAL | same bytes | the law does not fire |
| A a08 | class | EQUAL | same bytes | the law does not fire |
| A a05 | function | CMP_FAIL | same bytes | parameter list equal; open elsewhere (function body) |
| A a06 | task | CMP_FAIL | same bytes | parameter list equal; open elsewhere |
| A a07 | net type | CMP_FAIL | same bytes | parameter list equal; open elsewhere (nettype) |
| A a09 | type parameter | CMP_FAIL | same bytes | parameter list equal; open elsewhere |

Golden drops the shadowed clone only for a parameter or a localparam,
whatever its type or literal form. An explicit item of another kind
does not touch the parameter listing in golden either: the parameter
lists of a03 to a09 equal golden's on both binaries.

### Importer kinds (item: parameter K)

| cell | importer | base | verified |
|---|---|---|---|
| B b01 | module header | CMP_FAIL | EQUAL |
| B b02 | module body | CMP_FAIL | EQUAL |
| B b03 | interface header | CMP_FAIL | CMP_FAIL |
| B b04 | interface body | CMP_FAIL | CMP_FAIL |
| B b05 | program | CMP_FAIL | EQUAL |
| B b07 | `$unit` | CMP_FAIL | EQUAL |
| B b09 | a second package pq, read by a class of pq | CMP_FAIL | CMP_FAIL |
| B b11 | module `import pc::K` | CMP_FAIL | EQUAL (law 3) |
| E e05 | two instances | CMP_FAIL | EQUAL |
| E e06 | two importer modules | CMP_FAIL | EQUAL |
| E e07 | generate-for with three instances | CMP_FAIL | EQUAL |
| E e08 | instances with the default and an override | CMP_FAIL | EQUAL |
| B b06 | generate block | CMP_FAIL | same bytes (residue) |
| B b08 | function body | CMP_FAIL | same bytes (residue) |
| B b10 | header and body both import pc | CMP_FAIL | CMP_FAIL (residue) |

Notes on the open importer cells:
- b03 and b04: the parameter list now equals golden's. The cells stay
  open for the interface variable's initializer constant, which is
  unrelated.
- b09: the parameter lists now equal golden's. The cell is nearer by
  key distance (61 to 44).
- b06: golden lists K and M once each in the gen_scope (the shadowed
  listing). Ours lists no imported parameter there, before and after
  the law.
- b08: golden copies K and M into the module. Ours copies none, before
  and after the law.

A class cannot import a package: IEEE 1800-2017 class_item holds no
package_import_declaration, so the importer is a package instead (b09).

### Items of the imported package

The rows hold pc's items. All cells below read EQUAL on the verified
binary, except c15.

| cell | pc's items | base | verified |
|---|---|---|---|
| C c01 | wildcard, then export | CMP_FAIL | EQUAL |
| C c02 | export, then wildcard | CMP_FAIL | EQUAL |
| C c03 | wildcard, then `import pa::K` | CMP_FAIL | EQUAL |
| C c04 | wildcard, import K, export K | CMP_FAIL | EQUAL |
| C c05 | wildcard, export K, import K | CMP_FAIL | EQUAL |
| C c06 | import K, export K, no wildcard | CMP_FAIL | EQUAL |
| C c07 | export K, import K, no wildcard | CMP_FAIL | EQUAL |
| C c08 | wildcard pa, with `import pb::Z; export pb::Z` | CMP_FAIL | EQUAL |
| C c09 | `export pa::*` | EQUAL | same bytes |
| C c10 | `export *::*` | EQUAL | same bytes |
| C c11 | an own parameter after the items | CMP_FAIL | EQUAL |
| C c12 | an own parameter before the items | CMP_FAIL | EQUAL |
| C c13 | `export pa::K, pa::M;` (one declaration) | CMP_FAIL | EQUAL |
| C c14 | `import pa::*, pa::K;` (one declaration) | CMP_FAIL | EQUAL |
| C c15 | wildcard, export K, wildcard | CMP_FAIL | CMP_FAIL (residue) |

- c04 and c05 are two explicit items of one name, in both orders. Only
  one clone stays, and golden's order holds in both orders.
- c08 has an explicit item of a name the wildcard package does not
  hold. Nothing of pa is dropped.
- c09 and c10 drop nothing.
- c15 is the repeat-import residue, inside pc.

### Depth

| cell | chain | base | verified |
|---|---|---|---|
| D d04 | pa, pb, pc, pd: each level wildcard-imports the one below and exports K | CMP_FAIL | EQUAL |
| D d01 | pa, pb, pc: each with wildcard and export | CMP_FAIL | CMP_FAIL |
| D d02 | pc: `export *::*`, with K read by pc | CMP_FAIL | CMP_FAIL |
| D d03 | pc: no export | CMP_FAIL | CMP_FAIL |

- d04: the module's K is the last level's clone, with `vpiImported pd`.
- d01, d02, d03: the module's lists now equal golden's. The cells stay
  open for pc's own listing order (golden M, K; ours K, M), which pass
  806 owns. That order is the base's, unchanged by this pass.

### Readers

Every reader cell reads EQUAL:
- e01 a port width;
- e02 a parameter default;
- e03 a localparam of the importer;
- e04 a function call (CMP_FAIL for the function body; parameter list
  equal);
- a02 a continuous assignment;
- c03 no reader.

### Coverage

Golden drops the shadowed clone in 57 cells of this grid where the
importer is a module, an interface, a program, `$unit` or a package.
The law reproduces it in all 57. The law does not reach golden's drop
in 3 cells:
- b06, a generate block;
- b08, a function scope;
- b10, a repeat import.

In all three, ours lists no copy, or lists one copy where golden lists
two. That is the base's residue, shown on b12, which has no export at
all.

### (b) The target by object keys

The counts are golden / base / verified:
- objects: 505 / 520 / 481;
- key distance: 53 on the base, 62 on the verified binary;
- keys above both golden's and the base's count: none;
- keys below both: 4.

The four keys below both are these:

| key | golden | base | verified |
|---|---|---|---|
| `logic_typespec nib_t ^ref_typespec` | 42 | 25 | 21 |
| `range ^logic_typespec nib_t` | 52 | 52 | 46 |
| `constant ^range` | 114 | 114 | 102 |
| `ref_typespec ^logic_typespec nib_t` | 31 | 32 | 29 |

These objects are the actual typespecs that a ref_typespec's vpiActual
points to:
- Golden gives each ref_typespec its own copy of the typedef's
  logic_typespec, parented at that ref_typespec. Each copy has its own
  range and its range constants.
- Ours shares one typespec, parented at the parameter. That is why
  `logic_typespec nib_t ^parameter K` reads 2 / 11 / 9.

Who reaches them:
- `uhdm-cmp` and `strictcmp.bin` without `--parent` read the pair
  equal (STRICT_EQUAL 722 objects).
- `strictcmp.bin --parent 1` reads STRICT_NOTEQUAL parent at exactly
  these typespecs (`logic_typespec base_pkg::nib_t`, golden parent
  absent `-`, ours `+`).
- The base cell w01 (int parameters, STRICT_EQUAL on the base) reads
  STRICT_NOTEQUAL parent too.
- The key listing of W w02 on the verified binary equals that of W w01
  on the base, line for line, except for the source line shift of the
  added export line. W w11 on the verified binary equals W w12 on the
  base the same way (typedef'd parameter).

So the distance is the base's general copy pattern, present in equal
cells. The removed clone's copies had matched golden's count by
accident.

uhdm2rtlil reads a typespec's parent chain only to find a type_parameter
clone (module.cpp: declaring_instance_of_cloned_typespec) or to resolve
an unsupported_typespec in a function. A logic_typespec of a localparam
is neither, so the plugin does not read these parents. The downstream
stage is the master's.

The same reading holds for the 33 other moved cells whose only keys
below both counts are typespec, range, struct-member or enum-constant
copies under a ref_typespec: vg05, i10, h07, set3/e06, ve04, and the
cells of the grid. In every moved cell the parameter and param_assign
keys equal golden's, except b10 and c15 (residue below).

## Item 3: § exportItemImportTypespec810

All rows here read EQUAL on the verified binary, except f11, f14 and
f16, which stay open (see after the table). Every cell was checked
against golden's import_typespec: its name, its span, its item constant
(value, size, type and span) and where it is listed and parented.

| cell | the export item | base | verified |
|---|---|---|---|
| F f01 | before the wildcard | CMP_FAIL | EQUAL |
| F f02 | between `import pa::M` and `import pa::*` | CMP_FAIL | EQUAL |
| F f03 | between `import pb::*` and `import pa::*` | CMP_FAIL | EQUAL |
| F f04 | after the import | CMP_FAIL | EQUAL |
| F f05 | two export items before the import | CMP_FAIL | EQUAL |
| F f06 | `export pa::*` before | STRICT_NOTEQUAL line | EQUAL |
| F f07 | `export pa::M, pa::K;` before | CMP_FAIL | EQUAL |
| F f08 | `export pa::*` with no import of pa | CMP_FAIL | EQUAL |
| F f10 | before `import pa::K` | CMP_FAIL | EQUAL |
| F f12 | among the package's typedefs | CMP_FAIL | EQUAL |
| F f13 | two packages exported before their imports | CMP_FAIL | EQUAL |
| F f15 | `export *::*` before | EQUAL | same bytes |
| F f11 | before, with no importer module | CMP_FAIL | CMP_FAIL |
| F f14 | a re-exported name, `export pa::N` before `import pa::*` | CMP_FAIL | CMP_FAIL |
| F f16 | a function | CMP_FAIL | CMP_FAIL |

How golden reads these cells:
- f02: the import item comes first and keeps its span.
- f03: pa's first item is the export.
- f04: nothing changes.
- f05: the first export wins (item `M`).
- f07: the item of the first name wins.
- f08: golden writes the export's import_typespec, as v11u471 VX vx04
  shows too.

The three open cells:
- f11: the import_typespec now equals golden's (6:10, item at 6:14).
  The cell stays open for the qualified reference `pc::K`, w09's
  cause.
- f14: the import_typespec equals golden's. The cell stays open for
  pc's own listing order.
- f16: the import_typespec equals golden's. The cell stays open for the
  function body's constant.

What slang and Surelog accept:
- A package holding only `export pa::K;`, with no import of pa
  (`tools/probe/v11u810repro/cases/F/f09_export_item_only`), is
  rejected by slang: "cannot export 'K' because it is not imported in
  this package". IEEE 1800-2017 26.6 makes an export of an explicit
  name an error unless the name was imported into the package. Surelog
  accepts the cell.
- `export pa::*` alone (f08) is legal: it exports nothing. Golden
  still writes its import_typespec.

Surelog v1.96 on w10, f01, f05, f08 and f03 (`-parse -nobuiltin`)
writes the same import_typespec spans as v2.3. The rule is old, as the
implementer says.

## Item 4: § explicitItemImportedFromItsPkg810

The rows hold the importer of `import pc::N;`. All read EQUAL on the
verified binary, except g03 and the four open cells after the table.

| cell | importer and re-export | base | verified |
|---|---|---|---|
| G g01 | module body | CMP_FAIL | EQUAL |
| G g02 | module header | CMP_FAIL | EQUAL |
| G g03 | interface | CMP_FAIL | CMP_FAIL |
| G g04 | program | CMP_FAIL | EQUAL |
| G g15 | `$unit` | CMP_FAIL | EQUAL |
| G g05 | re-export by `export *::*` | CMP_FAIL | EQUAL |
| G g06 | a chain of two re-exports, module `import pd::N` | CMP_FAIL | EQUAL |
| G g10 | pc `import pb::*; export pb::N;` | CMP_FAIL | EQUAL |
| G g14 | pc `export pb::*` with N read in pc | CMP_FAIL | EQUAL |
| G g12 | a typed parameter | CMP_FAIL | EQUAL |
| G g13 | two items, one from the home pb | CMP_FAIL | EQUAL |
| G g08 | a typedef in place of the parameter | EQUAL | same bytes |

Notes on the table:
- g03: vpiImported now equals golden's; the cell is open for the
  interface variable's constant.
- g06: golden writes `vpiImported pd`, and the law gives pd.
- g13: the home item keeps pb.

The four open cells:
- g09 (a function): the parameter lists equal golden's on both
  binaries. The base's bytes are unchanged. The law covers parameters
  only.
- g11 (a generate block): golden's gen_scope lists N, imported from pc.
  Ours lists nothing there, before and after the law. This is the
  b06 residue.
- g07 (pc imports N and does not export it): slang rejects it with "no
  member named 'N' in package 'pc'". That is what IEEE 1800-2017 26.6
  requires: an imported name is not visible through the importer
  unless it is exported.
- w16 (a package importer, the implementer's abstention): the law
  fires there too. pd's N carries golden's `vpiImported pc`, and the
  cell moved toward golden. It stays open for the qualified reference
  `pd::R`. w17 holds that difference alone and keeps the base's bytes.
  So w16 is a residue of another cause, not an abstention of the law.

Surelog v1.96 also writes `vpiImported pc` on the module's N in w15
and g01, `pd` in g06, and `pc` in g04. The rule is old, as the
implementer says.

## Item 5: neighbours

Search: the cells were found by a token search, not by line shape
(scratch script nbsearch.py):
- Comments and strings were stripped, and whitespace was ignored, so a
  declaration split across lines or written on one line is found
  either way.
- An `export` item was matched as `export` followed by an identifier
  and `::`, or by `*::*`.
- Import declarations were split at their commas, and every
  `p::name` item and every `p::*` item was classified. This covers
  `import a::*, b::x;`.
- A cell qualifies if it holds an export item, or both an explicit and
  a wildcard import item.
- This found 630 cells.
- To them were added the whole probe directories (tests/probe and
  tools/probe) of passes 451, 453, 454, 467, 469, 471, 489, 734, 736,
  739, 796 and 806, with their verifiers, and v11u114 grid/set3.
- That gives 2038 cells, both modes. The base, the verified binary and
  the verified binary with `R11U810_OFF=1` ran on every cell.

Results:
- 4064 runs of 4076 exit 0. Slang rejects 6 cells, in both binaries.
- With every switch off: 4076 of 4076 runs give the base's bytes.
- 36 cells move per mode, the same 36 in both modes:
  - the 20 gate conversions;
  - 7 tools/probe cells that convert to STRICT_EQUAL: v11u471 VX vx04,
    v11u796 I i14_export_one, v11u806 X z03, z04, z05, z16, and
    landing/z03;
  - v11u114 grid/set1/h07, which also converts. The implementer
    missed it.
  - 8 open cells that move toward golden: v11u302 VG vg05, v11u453 VX
    vx11, v11u459 VF vf06 (missed by the implementer), v11u467 VU
    vu07, vu14 and vu18, v11u736 I i10, and v11u739 ui_export.
- No cell that is equal on the base leaves equal.

Per-object measure of the 16 tools/probe movers. Each cell reads
golden / base / verified, default view; the elab view reads the same:

| cell | objects | key distance g-p / g-n | above both | below both |
|---|---|---|---|---|
| h07 | 349/327/305 | 80 / 82 | 0 | 3 (typespec copies) |
| vg05 | 365/358/305 | 59 / 80 | 0 | 8 (struct_typespec copies, members, ranges) |
| vx11 | 70/82/69 | 22 / 15 | 0 | 1 |
| vf06 | 209/122/126 | 107 / 103 | 0 | 0 |
| vu07 | 506/482/482 | 102 / 102 | 0 | 0 |
| vu14 | 148/192/140 | 48 / 22 | 0 | 2 |
| vu18 | 147/219/139 | 72 / 22 | 0 | 3 |
| vx04 | 237/228/232 | 75 / 73 | 1 (`constant '' ^-` 7/6/8, see (e)) | 0 |
| i10 | 306/324/280 | 44 / 60 | 0 | 12 (struct copies, tagged-pattern constants) |
| ui_export | 115/136/110 | 23 / 13 | 0 | 3 |
| i14 | 207/133/115 | 118 / 100 | 0 | 0 |
| z03 | 196/219/190 | 39 / 24 | 0 | 1 |
| z04 | 196/206/190 | 32 / 24 | 0 | 1 |
| z05 | 217/226/210 | 39 / 33 | 0 | 2 |
| z16 | 194/217/188 | 39 / 26 | 0 | 2 |
| landing/z03 | 462/497/468 | 63 / 48 | 0 | 1 |

What the measure shows:
- No moved cell lists a key that neither golden nor the base lists.
- In every moved cell, the parameter and param_assign keys equal
  golden's after the pass.
- The keys below both counts are copies of typespecs, members and
  pattern constants under a ref_typespec, the pattern of item 2 (b).
- vg05 and i10 rise in key distance by those copies alone.

vx04 (e), read object by object:
- Golden has 7 import_typespecs, each with its loc-less `*` constant:
  a, a, b, a, b, a, c. The `c` is parentless.
- The base has 6: a, b, a, b, and c twice (module_inst parent, one per
  view).
- The verified binary has 8: it adds package c's `import_typespec a`
  at 13:10 in both listings (`export a::*;`, written in c with no
  import of a). Those two objects, and their constants, are golden's
  (`import_typespec a 13:10`: 2 / 0 / 2).
- So the constant count of 8 against golden's 7 is the base's surplus
  `import_typespec c`: golden 1, ours 2, unchanged.

## Item 6: rows

The tree's corpus sources were searched with grep for an export item:
- Surelog/tests: 0 files.
- Surelog/third_party/tests: 5 files: the Earlgrey and IncompTitan
  rows, which are large and not run, and the Zachjs and Verilator rows,
  which slang rejects.
- uhdm2rtlil/test: 5 files:
  - lrm_package_export is the target.
  - yosys_issue_5533_import_in_package was run on both binaries in both
    modes: base's bytes.
  - err_package_import_export: slang rejects it.
  - issue_5533_..._h0: not a row; base's bytes.
  - the pavona sources: not rows.
- The tree's sv-tests tests: 0 files.

The generated sv-tests and the UVM rows are read from the gate and the
content scan.

## Item 7: the master's y01 and y02

| cell | view | base | verified | objects g/p/n | key distance | above both | below both | parameter lists |
|---|---|---|---|---|---|---|---|---|
| y01 | def | CMP_FAIL | CMP_FAIL | 1051/1162/997 | 173 to 130 | 0 | 5 (w_t and int typespec copies) | equal to golden's (28 lines off on the base) |
| y01 | elab | CMP_FAIL | CMP_FAIL | 1109/1214/1049 | 167 to 124 | 0 | 5 | equal |
| y02 | def | CMP_FAIL | CMP_FAIL | 579/582/556 | 117 to 99 | 0 | 2 | equal in the def view |
| y02 | elab | CMP_FAIL | CMP_FAIL | 563/562/536 | 113 to 95 | 0 | 2 | instance `s` lists N twice and T twice |

- y01: every parameter and param_assign key equals golden's, in the
  interface, in both instances and in the module body. What stays is
  the typespec-copy pattern.
- y02, residue: instance `s` of `sub` imports pd, and pd does
  `import pa::*; import pb::*; export *::*;`. Golden's instance lists
  B, D, N and T once each. Ours lists N and T twice (the base: N three
  times, T twice). The law's ground is an explicit item, and
  `export *::*` holds none, so this is not the law's.
- Each switch alone on y02 leaves the bytes of neither binary: the laws
  interact on this cell.

## Residues (ranked)

1. A second import of one package in one scope. Golden copies the
   package's listing once per import item. Ours copies it once.
   - b12 shows this on the base, with no export item.
   - b10 (header and body import) and c15 (two wildcards inside pc)
     move further by key count. The clone the law removes had matched
     golden's second copy by accident.
   - The parameter order of these cells was not golden's on the base
     either.
   - The fix belongs to the import-item walk of collectImportedParams,
     which is not this pass's site.
2. An import in a generate block or a function body copies no
   parameter (b06, g11, b08). Golden copies the shadowed listing there.
3. The typespec-copy pattern (item 2 b). It is present in equal cells.
4. Interface variable initializers (b03, b04, g03), qualified references
   `pkg::P` (w09, w16, f11), and a package's own listing order (d01,
   d02, d03, f14). These are base causes outside the laws.

## Surelog bugs

None found. Every boundary measured follows IEEE 1800-2017 26.3 and
26.6. One point concerns the LRM: Surelog accepts f09 (`export pa::K;`
with no import of pa in the package), which 26.6 makes an error. That
is an acceptance difference only: no golden behaviour is fitted to it,
and the case is kept as a record in tools/probe.

## Prediction (written before the gate)

- probe: `regressions=0`, conversions=20 (the 20 listed in the base
  section), only-fresh=81 (the implementer's 24 and this file's 57).
- surelog: `regressions=0`, conversions=0.
- uhdm2rtlil: `regressions=0`, conversions=2 (lrm_package_export,
  default and testflags).
- svtests: `regressions=0`, conversions=0.
- Content scan against control/base803: the 81 fresh cases, the 20
  probe conversions and the target's two modes. Also the tools/probe
  movers, if the scan reads tools/probe; it does not, since the probe
  stage reads tests/probe.

## Gate

Stages probe, surelog, uhdm2rtlil and svtests, run on the frozen
verified binary. Exit status 0.

    probe:      regressions=0 conversions=20 changes=0 only-fresh=81 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The movers are exactly the prediction:
- the 20 probe conversions listed in the base section;
- lrm_package_export, default and testflags;
- 81 fresh cases.

## Content scan

The scan compared the gate against control/base803. It used the tree's
build/uhdm-strictcmp, built against UHDM v2.3: the script reads
`UHDM_STRICTCMP`, not the brief's binary.

- 70729 pairs differ in bytes. The content moved in 103 rows, exactly
  the prediction:
  - 81 ONLY_SWEEP, all under r11u810repro and v11u810repro;
  - the 20 probe conversions;
  - lrm_package_export, both modes.
- No open row moved.
- Two rows read RAW_STRICT_EQUAL: r11u123canon t07 and the sv-tests
  tnoc row. They read the same in every scan; they are noise, not this
  pass's.
- No uhdm2rtlil row moved its bytes while staying not equal.

## Second round (from the landing check)

The landing check found one cell further from golden than the base:
B b10. Its module imports pc both in the header and in the body, and pc
holds `import pa::*; export pa::K;`.

| key in work@dut | golden | base | first round |
|---|---|---|---|
| parameter K | 2 | 2 | 1 |
| parameter M | 2 | 1 | 1 |

The fix is an abstention, § repeatImportAbstains810v
(`R11V810_REPEATIMP_OFF`, src/ParamEmit.cpp, `collectImportedParams`).
When the scope's own declaration names the walked package in two or
more wildcard items, § pkgShadowedCloneNotCopied810 does not fire for
that import item, and the base's bytes stand. The declaration's items
counted are the module, interface or program header imports and the
body's import declarations, every item of each.

Why an abstention and not golden's rule:
- Golden copies the package's listing once per wildcard item, so K and
  M each appear twice.
- The base copies it once: see the `n` cells below, which hold no
  export item, and B b12.
- That base residue is a cause of its own, outside this law and outside
  its site. Writing golden's rule would be a law of its own.

### The boundary on golden pairs

Columns are golden / base / new, read in the importing scope, default
view; the elab view reads the same.

pc holds `import pa::*; export pa::K;` (the `x` cells):

| cell | the scope's import items | K | M | param_assign | new |
|---|---|---|---|---|---|
| R r07x | one `import pc::*` (control) | 1/2/1 | 1/1/1 | 2/3/2 | law fires, EQUAL |
| R r01x | header + body | 2/2/2 | 2/1/1 | 4/3/3 | abstains: base's bytes |
| R r02x | body + body | 2/2/2 | 2/1/1 | 4/3/3 | abstains: base's bytes |
| R r03x | `import pc::*, pc::*;` | 2/2/2 | 2/1/1 | 4/3/3 | abstains: base's bytes |
| R r05x | program header + body | 2/1/1 | 2/1/1 | 4/3/3 | abstains: base's bytes |
| R r04x | `import pc::*; import pc::K;` | 1/1/1 | 1/1/1 | 2/2/2 | no repeat for golden: law fires, EQUAL |
| R r08x | `import pc::K; import pc::*;` | 1/1/1 | 1/1/1 | 2/2/2 | law fires, EQUAL |
| R r06x | `$unit` import + body import | 3/6/3 | 3/3/3 | 6/9/6 | no repeat of the declaration: law fires, EQUAL |
| R r09x | `import pc::*; import pz::*;` | 1/2/1 | 1/1/1 | 3/4/3 | law fires, EQUAL |
| C c15 | the repeat INSIDE pc (`import pa::*; export pa::K; import pa::*;`), module imports pc once | 1/2/1 | 1/1/1 | 3/3/2 | law fires, as in round one: K comes nearer |

pc holds only `import pa::*;` (the `n` cells, no export, the base's
residue):

| cell | import items | K | M | new |
|---|---|---|---|---|
| r01n, r02n, r03n | header + body; body + body; one declaration | 2/1/1 | 2/1/1 | base's bytes |
| r05n | program header + body | K 2/1/1 | | base's bytes |
| r06n, r07n, r09n | | | | equal on the base, unchanged |

On the first-round binary, r05x had lost a param_assign (3 to 2). With
the abstention it keeps the base's 3.

What the table shows:
- No cell of the grid now holds fewer of golden's parameters or
  param_assigns than the base.
- c15 still drops at the package level, because the module's
  declaration names pc once.

### Narrowing

The new binary (md5 00547733d6c71c6a005012fde8f57372) was compared
with the first round's verified binary (5965903f…, kept as
verified1.bin). The cells are 2164: my grid, the implementer's cases
and residues, the 20 conversions, the 2038 neighbours, y01 and y02.
Each ran in both modes, 4328 runs.

- Bytes differ in exactly 10 runs: B b10, R r01x, r02x, r03x and r05x,
  both modes. In all 10 the new bytes are the base's.
- Every other run gives the first round's bytes.
- With `R11V810_REPEATIMP_OFF=1`, the new binary gives the first
  round's bytes on all 4328 runs.
- lrm_package_export stays STRICT_EQUAL in both modes (722 and 632
  objects), with the first round's bytes.
- Exit status 0 everywhere, except the sources slang rejects, the same
  in all binaries.

The new equal cases are under tests/probe/v11u810repro/cases/R with
LAW files: r04x, r06x, r07x, r08x, r09x, r06n, r07n, r09n. The residue
cells are under tools/probe/v11u810repro/cases/R and B b10. CLAUSES
replaces the first round's b10 line with three lines for
§ repeatImportAbstains810v: one A line and two B pairs (r04x/r02x and
r06x/r02x).

### Gate of the second round

Stages probe and uhdm2rtlil, run on the frozen new binary. Exit
status 0.

    probe:      regressions=0 conversions=20 changes=0 only-fresh=89 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

The 89 fresh cases are the first round's 81 and the 8 new R cases. The
2 uhdm2rtlil conversions are lrm_package_export, default and testflags.

## Landing check (master, land-change 1a)

The first landing check sent the patch back for one cell (B b10, the
second round above). This is the check of the second round's patch,
applied on the head after passes 808 and 809 landed (the merged source
holds exactly the verifier's change; every other file equal to the
verifier's tree); the tree's build is the landing binary. Base binary:
that head's build.

- The pass's own 124 single-file cells (the 89 gate cases of both
  directories and 35 residue cells) and two neighbour cells (v11u302 VG
  vg05, v11u736 I i10), each in four views (parse and elaborated, with and
  without `--single-unit`): the gate cases STRICT_EQUAL in every view (71
  from not equal). Two cells have no golden (slang rejects f09 and g07).
  B b10 and the R residue cells give the base's bytes.
- 156 held-out cells of earlier landings and of this one, parse and
  elaborated view: 152 keep the base's bytes. An older cell (wildcard and
  explicit imports in both orders with a package that imports both and
  exports the name) reads STRICT_EQUAL, another (five packages declared
  against their dependency order) moves from 239 to 171 differing dump
  lines. `landing/z01` moves from 2324 to 1699 in the parse view and from
  2666 to 2047 in the elaborated one, `landing/z02` from 672 to 523 and
  from 654 to 501. Two older held-out cells have no golden in the
  elaborated view (Surelog v2.3 dies of a segmentation fault on them).
- By object keys (kind, name, line and column, parent kind): 70 own cells
  and 4 held-out cells move. In 68 of them the parameter and param_assign
  keys come nearer to golden's and in none they go further, and no key of
  another kind goes further except the typespec copies: in 12 cells the
  landing holds fewer `int_typespec`, `logic_typespec`, range and
  ref_typespec keys than golden and the base, as the verifier measured on
  the target (golden gives every ref_typespec its own copy of a typespec
  where ours shares one, and the base's count had matched through the
  copies of the clones the law removes). vg05 is such a cell: 641 to 739
  differing dump lines, its parameter keys reach golden's (distance 4 to
  0) and its other keys come nearer (12 to 6). Two gate cases (A a10, F
  f12) show one differing dump line more and read STRICT_EQUAL.
- One key stands above golden's and the base's count: F f08 (`export
  pa::*` without an import) holds four loc-less constants in the parse
  view against golden's three and the base's two. Two are the item
  constants of the import_typespec the law adds, which golden holds, and
  the fourth belongs to the second `import_typespec pc` the base already
  wrote where golden holds one (as on vx04 above).
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=20 changes=0 only-fresh=89 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: lrm_package_export in both modes and the 20 probe cases
the verifier names. The 89 fresh probe cases read EQUAL.

Content scan against the head's control sweep: content moved in 111
pairs: the 89 fresh cases, the 20 converted probe cases and
lrm_package_export in both modes. No other row moved.
