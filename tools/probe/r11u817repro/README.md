# Pass 817 (implementer): a parameter explicitly imported at file scope keeps one copy

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0

Base binary: the build of 75a55811e2. Both modes (cell runner, Surelog
`-parse` / `-parse -elabuhdm`, ours without / with `--elabuhdm`). Object
keys: `idlist23` (type, name, line:col, parent type and name), golden
against ours; `g>o` keys golden has more of, `o>g` keys ours has more of.
Every Surelog log of the cells below is free of `ERR:` and `SNT:`, every
slang log free of `error`, every exit status 0.

| target | default | elab | first difference (uhdm-cmp) | shape at that place |
|---|---|---|---|---|
| r11u252 U/u11_unit_explicit | CMP_FAIL | CMP_FAIL | the design listing: ours `A, A, C`, golden `A, C` | `import p::A; import p::*;` at file scope |
| v11u252 VU/vu04_wild_and_explicit_typed | CMP_FAIL | CMP_FAIL | the same, typed parameters | the same |
| v11u513 VC/vc11_explicit_import | CMP_FAIL | CMP_FAIL | class_defn `work@R`: ours two copies of `work@R::K` (parameter and param_assign), golden one | `import p::K;` at file scope, a `$unit` class reading K |
| v11u468 VS/vs08 | CMP_FAIL | CMP_FAIL | class_defn `work@item`: ours `PA` twice, golden once (likewise `work@C`, `work@env`) | `import p::PA;` before three classes |
| v11u468 VI/vi08 | CMP_FAIL | CMP_FAIL | class_defn `work@c` (included file): `Q` twice against once | `import p::*; import q::Q;`, the class in an included file |
| v11u468 VS/vs15 | CMP_FAIL | CMP_FAIL | class_defn `work@item`: `PA` four times against once (the wildcard's and the explicit's clones, each item twice), `PB` twice on both; the design listing `PA, PB, PA` against `PB, PA`; the specialization `C #(item, byte)` pairs its arguments against the class's parameter list, so its type_parameter names follow | `import p::*; import p::PA;` |
| v11u459 VF/vf03 | CMP_FAIL | CMP_FAIL | class_defn `pk::C` and `pk::Cel` (classes of a package): `Q` twice against once | `import x::Q;` at file scope, classes of another package in the same file |
| v11u408 VU/vu08 | CMP_FAIL | CMP_FAIL | class_defn `work@c`: `A` twice against once | `import p::A;` (typed by a package typedef) |
| v11u423 VC/vc07 | CMP_FAIL | CMP_FAIL | class_defn `work@C`: `A` twice against once | `import p::A; import p::f_t;` |

What moved them: Surelog v2.3, commit 2483785048 ("An EXPLICIT `import
pkg::name;` shadows the same name from a WILDCARD import in either order").
`CompileHelper::importPackage` (v2.3 CompileHelper.cpp:210-290): an
explicit item first calls `dropImportedParameter` / `dropImportedParamAssign`
(DesignComponent.cpp:251-300), which erase every import clone of the name
the scope holds, then lists its own; a wildcard item skips a name
`isExplicitImport` knows (set by the param_assign arm). v1.96 appended every
clone. Surelog v1.96 (the release's tools) on C/c01: the class holds two
`work@C::K`; on D/d01 the design holds K twice; v2.3 one each. slang v12.3
moved nothing here (the base's bytes are the release's shape: the copies
come from the exporter's import walk).

Nearest laws: § explicitImportShadowsWildcard806 already writes this
decision for a MODULE's listing (ParamEmit). The two sites that still
append are the design listing of the file's own imports
(§ unitImportHoistsPkgParams146, UhdmExporter) and a class's inherited
listing (§ classInheritsContainerImports23, ModuleEmit, where a file-scope
item counts twice). Both are taken over here, under this pass's switches.

Slip: the source edit was made before this section was written down (the
decode was done first, the README after); the content above is the
measurement on the base binary.

## The rule (Surelog v2.3, 2483785048)

`importPackage` runs once per import ITEM of a scope, in item order. For an
explicit item `import p::N;` of a parameter N: `dropImportedParameter(N)`
erases the scope map's entry for N (the FIRST clone inserted: insertParameter
emplaces), that entry from `m_orderedParameters`, and through
`dropImportedUhdmParameter` EVERY import clone named N from the UHDM
parameter vector and the param_assign vector; then the item lists its own
clone. In the param_assign arm `addExplicitImport(N)` is called, so only a
VALUE parameter (a type parameter has no param_assign) is remembered, and a
later wildcard item skips a remembered name. A scope is a FileContent for
the file-scope items, a class (whose item list is the file's items twice,
its container's and its own: § classInheritsContainerImports23), a module
(§ explicitImportShadowsWildcard806 already writes this there).

It is the same decision as § explicitImportShadowsWildcard806 at two other
sites. That law's predicate is inline over the module walk's occurrence
list (ParamEmit), not a function the design and class sites can call, so
each site carries the same three steps over its own vectors (drop, list,
skip). Pass 810's ground (a wildcard import of a package that itself
imports or exports) is another decision and is not touched.

## Laws

### § unitExplicitImportOneCopy817 (R11U817_UNITXIMP_OFF: the design listing, UhdmExporter; R11U817_CLSXIMP_OFF: the class listing, ModuleEmit)

* Design listing (the file's own import clones, § unitImportHoistsPkgParams146's
  loop): per syntax tree (Surelog's FileContent), an explicit item of a
  parameter (value or type) first erases the clones of its name this file's
  earlier items listed (parameters and param_assigns; the lateBinding map
  `designImportParam146` moves to the first clone still listed), then lists
  its own; a VALUE parameter's name is then skipped by later wildcard items.
* Class listing (§ classInheritsContainerImports23's items loop): the same
  three steps over the class's items. Every entry of the listing while the
  items run is an import clone (the class's own members follow the items).

### § specArgPairsOrderedList817 (R11U817_SPECORD_OFF, ModuleEmit records, UhdmExporter repairSpecPairs468 reads)

A class specialization pairs its j-th argument with `m_orderedParameters`'
entry j (§ specArgPairsImportedFormal468). The drop above erases only the
map's entry from that list while it erases every clone of the name from the
listing, so after two wildcard and two explicit items of one name (a file
scope pair) the listing reads `PB PB PA` and the ordered list `PB PA' PB PA`.
Where a drop left an ordered entry that the listing lost, the class's ordered
list is recorded (LawState `clsOrdered817`) and the pairing reads it: golden
S s02 / VS vs15 pair `byte` with `PA'`, a clone no listing holds, with no
parent and no full name (`parameter PA ^-`, its reference named `PA`).

`R11U817_OFF=1` drops both laws; each switch reverts its own site.

## Cases and grid (both modes, base -> final; idlist23 keys)

Gate cases (tests/probe/r11u817repro/cases, all STRICT_EQUAL on the final
binary in both modes):

| cell | base | final | what |
|---|---|---|---|
| C c01_x, c03_x_read, c08_x_localparam, c10_pkgclass, c11_paramclass, c15_x_twice | CMP_FAIL | STRICT_EQUAL | one explicit item at file scope (counted twice in the class), read or not, a localparam, a class of a package, a parameterized class, the item written twice |
| C c04_w_then_x, c05_x_then_w, c06_xx | CMP_FAIL | STRICT_EQUAL | wildcard and explicit in each order; two explicit items of two names |
| C c12_modclass | CMP_FAIL | STRICT_EQUAL | a class in a module: four clones in v1.96, one in v2.3 |
| C c02_w, c07_x_typedef, c16_enum, c17_function | STRICT_EQUAL | STRICT_EQUAL, bytes unchanged | controls: wildcard only; explicit typedef, enum member, function |
| D d01, d02, d04, d05, d08, d11 | CMP_FAIL | STRICT_EQUAL | the design listing: explicit then wildcard, wildcard then explicit, explicit twice, a wildcard of p beside an explicit of q's same name, a module reading both, a localparam |
| D d03_x, d09_x_then_typedef_w | STRICT_EQUAL | STRICT_EQUAL, bytes unchanged | controls: one explicit item; an explicit item of a TYPEDEF K before the wildcard (nothing dropped, nothing skipped) |
| S s02_w_x, s03_w_x_novar | CMP_FAIL | STRICT_EQUAL | the specialization pairing (both laws) |
| S s04_w_x_one_arg | CMP_FAIL | STRICT_EQUAL | one argument: the first law alone suffices (the ordered and listed entry 0 agree) |
| S s01_w | STRICT_EQUAL | STRICT_EQUAL, bytes unchanged | control: no explicit item |

Residues (tools/probe/r11u817repro/cases; not equal on either binary, for
causes outside this pass; object counts of the listings equal golden's on
the final binary):

| cell | base | final | first difference |
|---|---|---|---|
| C c09_x_typeparam | CMP_FAIL | CMP_FAIL, bytes move (the design's copy) | ours copies no package TYPE parameter into a class listing (golden `type_parameter K` under `work@C`), and ours writes the type parameters at 0:0 where golden has 2:18 |
| C c18_variable | CMP_FAIL | CMP_FAIL, bytes unchanged | `import p::v;` (a variable): golden copies `int_var v` / `logic_net v` into `work@top` twice; ours none. Not a parameter, not this law |
| D d06_w_twice | CMP_FAIL | CMP_FAIL, bytes unchanged | two file-scope wildcard items of one package: golden's `work@top` holds four copies of K and L, ours two (the module's listing; § repeatImportAbstains810v's neighbourhood) |
| D d07_typeparam, d10_typeparam_w_then_x | CMP_FAIL | CMP_FAIL (d10 bytes move: design K twice -> once, golden once) | type parameters at 0:0 against 2:18, and golden's `work@top` copies of the type parameter |
| M m01_two_files | (two files: run Surelog and ours on `dut.sv b.sv`) | unchanged | golden design listing K K L on both binaries: the explicit names are a file's |

Object keys, both modes, 35 cells: no cell has a key the final binary holds
above both golden's and the base's count (`NEW` 0, idlist23). Keys moved
away from golden (count further from golden than the base): 0 on every cell
except VC/vc07 and VU/vu08 (`bit_typespec 'f_t' ^ref_typespec`, golden 24,
base 26, final 20; 2 in default, 4 in elab): those are objects of golden's
unreached tail (`weaklyReferenced`); the reached dumps of vu08 are identical
to golden's, and vc07's differ in two parents that the base has too and
that Surelog v1.96 also wrote (below).

Switches: `R11U817_OFF=1` gives the base's bytes on all 40 cells in both
modes. `R11U817_UNITXIMP_OFF` reverts the D cells and the design half of the
C and S cells; `R11U817_CLSXIMP_OFF` the class half; `R11U817_SPECORD_OFF`
S s02, s03 and VS vs15 only.

Generate scopes: the law reads import ITEMS of a file, a class and its
container; neither a class nor an import item can stand in a generate block
in a way that reaches these sites (a class cannot be declared in a generate
block; a generate block's own import is not an item of the class list), so
no generate cell applies.

## The targets on the final binary

All 9 STRICT_EQUAL in both modes (cell runner). Reached dumps: identical to
golden's in eight; VC/vc07 keeps two parents that the strict comparator
excuses and that the base has too: the explicitly imported typedef copy
`p::f_t` listed by `work@C` and `work@top` is parented at `work@top` in ours,
at `work@C` in golden, and the case-item constant `A` under `work@C::t` has
no parent in ours, `param_assign` in golden. Surelog v1.96 wrote both the
same way (its golden for vc07 read here); the release read the case equal
through the same excuse. Not moved by this pass.

## Held-out neighbours (tools/probe, both modes, base -> final)

Every tools/probe case with an explicit import item (377 cells, both modes):
366 byte-identical, 3 where slang rejects the source on both binaries
(v11u259 VL/vl17_two_files, v11u468 VO/vo07, v11u810 G/g07_not_exported), 8
move, all toward golden: v11u252 VU/vu04_wild_and_explicit, v11u467 VU/vu07
and v11u806 X/z12_unit_both reach STRICT_EQUAL; v11u243 B/b08_twopkgs,
v11u423 VC/vc11, v11u739 ui/byname and landing/y03, v11u744 H/hb05_q_param
stay unequal. In each the final binary only REMOVES reached dump lines
(33 to 102), and the reached lines golden has that ours lacks are the same
number on both binaries; no key above golden's and the base's.

v11u423 VC/vc11 (not a target) shows a Surelog v2.3 reading worth a note: a
module with its own `import p::*;` reading `A` in a file that writes
`import q::A;` at file scope folds `A` to q's value in golden (4), where
slang resolves the module's own wildcard first (p's 16; LRM 26.3: a
wildcard-imported name is visible in its scope before the name of an
enclosing scope). Present on the base too; not this pass's object (the
module listing, pass 806's site).

## Predicted movers (written before the gate)

Probe stage: the 9 targets convert (r11u252 U/u11_unit_explicit, v11u252
VU/vu04_wild_and_explicit_typed, v11u408 VU/vu08, v11u423 VC/vc07, v11u459
VF/vf03, v11u468 VI/vi08, VS/vs08, VS/vs15, v11u513 VC/vc11_explicit_import);
no other gate case moves. Measured before the gate: of the 714 gate cases
that hold an explicit import item, exactly these 9 change bytes (both
binaries, `dut.sv --single-unit --nobuiltin`, every exit status 0); a case
with no explicit item cannot reach either law. The new cases of this pass
are new rows.

Surelog, uhdm2rtlil and sv-tests stages: no mover. The file-scope explicit
items of the corpora name a function (FileList `prim_util_pkg::vbits`,
uhdm2rtlil ImportedFunctionUsesAnotherFunction), a typedef (UnitPackage,
slang rejects it); uhdm2rtlil pavona_periph2_equiv's
`i2c_reg_pkg::FifoDepth` / `AcqFifoDepth` are module-header items (the
module listing, pass 806's site), and the sv-tests sources with such items
hold them inside packages.

## Gate (probe surelog uhdm2rtlil svtests, the frozen final binary; exit 0)

    probe:      regressions=0 conversions=9 changes=0 only-fresh=26 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The 9 conversions are the 9 predicted targets (NOT_EQUAL -> EQUAL); the 26
only-fresh rows are this pass's new cases. Observed movers = predicted.

## Content scan (the gate against the control sweep of the base, base811)

71456 pairs differ in bytes; content moved in 35: the 9 targets (NOT_EQUAL
against the base's database, as converted rows read) and the 26 new cases
(ONLY_SWEEP). No other row, open or equal, moved. Two pairs read
RAW_STRICT_EQUAL (the raw walk of a large database): probe
r11u123canon/arms/t07_nested_struct_dag16 (no import item at all) and
sv-tests tnoc (its one explicit item, `tnoc_bfm_types_pkg::tnoc_bfm_flit`
in an interface, names a type, which neither law drops).

## Residues and what is left

* C c09 / D d07 / D d10: package TYPE parameters: ours writes their copies at
  0:0 (golden at the declaration) and copies none into a class; golden's
  `work@top` lists them. Not this pass's cause.
* C c18: an explicitly imported package VARIABLE is copied into the module
  by golden (`int_var v`, `logic_net v`, twice), not by ours.
* D d06: two file-scope wildcard items of one package: golden's module
  `work@top` holds each parameter four times, ours twice.
* VC/vc07's two reached parents (a typedef copy's last writer, a case-item
  constant's parent) that the strict comparator excuses: in v1.96 too.
* The Surelog v2.3 reading of v11u423 VC/vc11 (a file-scope explicit item
  beating a module's own wildcard import of the same name), against LRM
  26.3; recorded above, not a target.
