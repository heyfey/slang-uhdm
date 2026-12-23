# Pass 782 (r11u782repro): a header-list module's import copies come last and its phantom reads the dropped import copy; an import clone's built-in typespecs read the home's top view

Implementer pass. Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours.
Base: pushed head 6c761c7929 (pass 775 landed); base binary = the landing build of pass 775.
Targets: census heads 6 (`package <null> under design`, 21 cases) and 8 (`package package vpiTop`,
19 cases) of `tools/probe/r11u776repro/census.tsv`. No independent verifier has run yet.

## 0. The shapes under the two heads (base binary, both modes)

All 40 cases read CMP_FAIL in both modes on the base. The census key of head 6 is uhdm-cmp reaching
a package through some typespec's `vpiInstance` and comparing it with nothing: it names no rule. By
the object golden holds where ours holds none:

| head | shape | cases | what golden does | taken |
|---|---|---|---|---|
| 6 | A | 13 (v11u262 VD vd02 vd04 vd07 vd12 vd13 vd14, VH vh01 vh03 vh06 vh09 vh10 vh14 vh15) | a module with a parameter port list and a body localparam shadowing a header-imported package parameter: the phantom param_assign (§ ownParamPhantomElabPa547) is listed last and its value is typed through the definition's dropped import copy, a parentless param_assign whose Lhs parameter's typespec copy reads the package's top view | yes, two laws |
| 6 | B | 4 (r10v157 v157_p3_fn, TD t09_tfitems, VT vt21 vt22) | a typedef or import inside a package function, hoisted by golden to the package | no (left, see 4) |
| 6 | C | 4 (E k01_unitclass, FT ft05, VI vi06_assoc_array, VL vl24) | class-handle and string associative-array copies in importing packages | no: pass 781's ground |
| 8 | - | 19 (r11u252 L l01 l02 l03 l04 l05 l08 l11 l12 l14 l15, LV lv01 lv02; v11u252 VL vl03 vl07; A va06; F f05 f19 vf03; M vm08) | in an importing package's copy of a package subroutine, every built-in typespec a reference reaches is the copy's own, parented at that reference, instanced at the home package's TOP view; ours shared one parentless object instanced at the definition view | yes, one law |

Sixteen of the 19 head-8 cases also show the loop variable's `unsupported_typespec` parented at a
`ref_var` (golden: a `ref_typespec`), pass 781's ground; this pass does not touch the loop variable,
its typespec or its home object, and the strict comparator reads that face equal.

## 1. § hdrListImportPaLast782 (switch R11U782_HDRIMPLAST_OFF)

Site: src/ParamEmit.cpp, just before the existing elaborated reorder of import copies behind the
port param_assigns (§ implicitPortPaLastNoBody405's neighbour).

Rule (golden, grid PA): an elaborated module or interface instance whose definition declares a
parameter port list, also `#()` or a type-only list, lists its own param_assigns first and its
materialized import copies (phantom or not) last. The reorder below waited for a value port
parameter's param_assign, so `#()` and `#(parameter type T = logic)` kept the import copies first.

Golden listing order of the elaborated instance (`uhdmtopModules`, `vpiParamAssign`):

| cell | header | golden | base |
|---|---|---|---|
| a13_nohdr_bodyimport | none | import copy 3:18, own 6:18 | same |
| a12_emptyhdr_bodyimport | `#()` | own 6:18, import copy 3:18 | import copy first |
| a19_nohdr_noshadow | none | import copy, own J | same |
| a10_emptyhdr_noshadow | `#()` | own J, import copy | import copy first |
| a24_iface_nohdr | none (interface) | import copy, own | same |
| a21_iface_emptyhdr | `#()` (interface) | own, import copy | import copy first |
| a04_typehdr | type parameter only | own, import copy | import copy first |
| a22_emptyhdr_twopkgs | `#()`, two packages | own 9:18, p 3:18, p2 6:18 | own last |

The interface and the explicit import (a20) follow the same order; a program (a23) abstains.
The law is the order only: the typing of a phantom's value is the next law.

## 2. § phantomHdrListImportTs782 (switch R11U782_PHHDRTS_OFF)

Site: src/ParamEmit.cpp, the phantom loop of § ownParamPhantomElabPa547; the last binding is
`phantomHdrTs782()` (same file), called from uhdm_main.cpp last before the save; state
`phHdrRec782()` in src/law/LawState.h.

Rule (golden PA/a02, by id): with a parameter port list the phantom does not lead. Its value
constant (#112) is typed by ref #113 -> int_typespec #40, which is parented at ref #39 under
parameter K #38 (vpiImported p, no full name), parented at param_assign #34 (no parent), whose Rhs
constant #35 (the package value) has ref #36 -> int_typespec #37 (parent #36, instance p top). That is
Surelog's import copy dropImportedUhdmParameter took out of the definition's listing
(DesignComponent.cpp:248-270) and NetlistElaboration::elab_parameters_ still reads for the
constant's typespec (NetlistElaboration.cpp:532-560). One chain per definition: every instance's
phantom reads #40 (a08, two instances; a09, a generate-for of three). The walk from the design reaches
#113 -> #40; #39, #38, #34 are its parents; #35-#37 hang under #34, and golden keeps all of them with
collection on (nothing unreached in golden a02). Ours writes exactly this chain: per cell the key
diff golden-against-ours has no object of the chain left (see 5).

Without a parameter port list (a01) the phantom leads over the own typespec: already ours.

## 3. § cloneBuiltinTsInstHomeTop782 (switch R11U782_CLONEBUILTINTOP_OFF)

Site: src/UhdmExporter.cpp, design-final, after § cloneOwnCopyInstHomeTop482's member loop (the
same population: the import clones `cloneTfs478`, home subroutine `tfHomeSub9`, top view `pkgTopMap`).

Rule (golden IC/c03): UHDM's DeepClone of a package subroutine into an importing package gives every
reference its own copy of the typespec it binds, parented at the reference, keeping the instance the
source had when the importer was elaborated: the home package's top view. Ours left the unnamed
built-in typespecs (int, logic, bit, string, ...) of the copies parentless, shared, instanced at the
definition view (uhdm-cmp NOT_EQUAL at that package's vpiTop). The law gives each such reference its
own copy at the top view (or moves an own copy's instance).

## 4. Clauses

See `CLAUSES`. Minimal pairs: PA a13/a12, a19/a10, a24/a21 (law 1); PA a01/a02, a17/a02, a02/a08,
a24/a21 (law 2); IC c07/c03, c09/c03, c02/c01 (law 3). Named abstentions: a23 (program, residue, both
laws), a22 (two packages provide the name, residue), a25 (struct value) where golden reads equal
without law 2, c08 (a typedef-named element, residue). (The verifier removed the a26 abstention:
law 643's kept phantom reads the dropped copy too, § phantomHdrKeptReadsCopy782v, see
tools/probe/v11u782repro/README.md.)

## 5. Measured (final binary against the base, both modes)

- Grid and targets: PA 23 cases in tests/probe, IC 8; 13 head-6 shape-A cases and all 19 head-8
  cases convert CMP_FAIL -> STRICT_EQUAL in both modes; a10, a15, a20, a25 STRICT_NOTEQUAL (line) ->
  STRICT_EQUAL; v11u264 VQ/vq01 STRICT_NOTEQUAL -> STRICT_EQUAL. Base-EQUAL cells keep their bytes.
- Objects neither golden nor the base has (key multisets: `kind 'name' line:col ^parent-key [inst]`):
  0 on every grid and target cell in both modes. The held-out v11u265 VB/vb02 counts 3 such keys:
  the range and bounds of the base's own leftover parentless `bit_typespec 3:20`, which the base
  has too (its range keys now coincide with the copies' ranges).
- Held-out neighbours (laws 547 643 708 750 725 262 264 419 405 241 265 482 484 478 252 40; 1668
  probe cases, both modes): 1487 byte-identical; the 181 that move read no status worse in either
  mode and every one is nearer to golden by the key distance.
- Switch-off identity: `R11U782_OFF`, and the three switches together, give the base's bytes on the
  240 cells of the grid, the targets and the moved neighbours, both modes.

## 6. Left

- Head 6 shape B (4 cases): a typedef or import in a package function that golden hoists to the
  package; cases tests/probe/r10v157repro/v157_p3_fn, r11u304repro TD/t09_tfitems, v11u304repro
  VT/vt21_td_import_one and vt22_td_import_two, first divergence `package <null> under design`. A
  second rule, not taken (three laws).
- Head 6 shape C (4 cases), pass 781's ground: r11u214dec E/k01_unitclass, r11u459repro FT/ft05,
  v11u403repro VI/vi06_assoc_array, v11u465repro VL/vl24, first divergence `package <null> under
  design` (a class-handle or string associative array copy).
- c08 (typedef-named element in an import clone): first divergence `package package vpiTop`; golden
  gives the importer its own typedef copies, another shape.
- a22 (two packages provide the shadowed name): first divergence `package <null> under design`.
- a23 (program): golden binds the program's `K` reference to an `enum_const` (first divergence
  `enum_const <null> under ref_obj`); a possible Surelog bug, not recorded further here.
