# Pass 813 (implementer): FuncStructVal after the package compile order of Surelog v2.3

Base: b224c34f5b (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes 803 to 806 and 808 landed).  Direction in every diff: LHS, `<`,
golden = Surelog; RHS, `>` = ours.

## Step 0 (written before any source edit)

Measured on the base binary (scratch `pristine.bin`, the build of the base)
on `third_party/Surelog/tests/FuncStructVal/dut.sv` with the gate's command
lines (default: `dut.sv --single-unit`; testflags: `--elabuhdm dut.sv
--single-unit --nobuiltin`) against the cached goldens; dumps read with
the file paths stripped.

- Verdict: both modes CMP_NOTEQUAL (uhdm-cmp not equal).  Dump lines
  golden-only / ours-only: default 3728 / 567, testflags 7236 / 4079.
- First difference (uhdm-cmp, both modes): `cva6_config_pkg::cva6_cfg`'s
  assignment pattern, member `NOCType: config_pkg::NOC_TYPE_AXI4_ATOP`
  (106:16).  Golden: a `constant` INT:0, size 64, vpiConstType 7, span
  106:16-106:46 (the whole name), typed by a ref_typespec to
  `config_pkg::noc_type_e`.  Ours: an unbound `ref_obj`
  `cva6_config_pkg::config_pkg::NOC_TYPE_AXI4_ATOP` at 106:16-106:28
  (§ fwdPkgRefClassScopeSpan227's `Q::` span).  The same shape at 63:62
  (`localparam config_pkg::cache_type_t CVA6ConfigDcacheType =
  config_pkg::WT;`, golden UINT:1 size 2 with the enum typespec, ours the
  unbound ref_obj), and the parameters' values (golden writes the folded
  value on the parameter, ours none).
- Shape: a package parameter of `cva6_config_pkg` (declared first, line 2)
  initialised with a scope-qualified enum constant of `config_pkg`
  (declared second, line 138): the reader is declared BEFORE the package it
  reads, and Surelog v2.3 compiles `config_pkg` first.  The rest of the
  dump distance in `cva6_cfg` (lines 69-132) is the parent of the member
  constants (golden: the tagged_pattern or the `$unsigned` call; ours the
  param_assign of the parameter read) and in `config_pkg` / 
  `build_config_pkg` what the compile of `build_config_pkg`'s function body
  reads.
- Mover: Surelog v2.3 (561f1fc721, `Design::orderPackages`, measured by
  pass 808).  slang v12.3 moved nothing here: pass 808 measured the release
  exporter (slang v12.2) writing the base's dump on this test.  Under v1.96
  the packages compiled in file order: `config_pkg` was not compiled when
  `cva6_config_pkg` read it, golden kept the unbound ref_obj (and logged
  `EL0514 Undefined variable: config_pkg::WT`), and the base reproduces that
  with § r10fsv3 S4 (ExprEmit.cpp: a package parameter initialised from
  another package's scope-qualified enum constant keeps an unbound ref_obj,
  whatever the order) and § fwdPkgRefClassScopeSpan227 (its span).
- Nearest law and its boundary: § r10fsv3 S4 has no order clause at all.
  On the base, a pattern member `b::E1` read by a package declared AFTER
  `b` is the same unbound ref_obj (cells FW a02, r11u227 fw07: golden folds
  in both Surelog v1.96 and v2.3, so S4 was too wide already under v1.96
  and nothing in the corpus had that order).  Under v2.3 the boundary is
  the compile order of § pkgCompileOrderTopo808: the read of a package
  compiled before the reader folds; a package compiled after the reader (a
  dependency cycle, § pkgCycleDfsOrder808v) is the only place left where
  the read stays unresolved.  (Hypothesis at step 0; measured below.)

## What the grid showed

Both laws below were found on the grid `cases/FW`, `cases/V`, `cases/R`
(this pass) and the open start cells the brief names; every cell in the
parse view (`--single-unit --nobuiltin`, the probe gate's command) and the
elaborated view (`--elabuhdm`), Surelog v2.3 under the cell runner's
limits; the v1.96 goldens with the release exporter for the same cells
(`v196/build`, `land799.bin`).

1. The member is not an order question for most forms.  The base already
   substitutes a package pattern member that reads another package's enum
   constant with a WRITTEN base type (`enum logic [1:0]`, `enum int`), in
   both declaration orders (V v01/v02 members l0..b1, FW w01).  It keeps the
   unresolved ref_obj only for an enum declared with NO base type, by the
   abstention § r10fsv2 R-c (ExprEmit.cpp `enumBaseIsImplicit`, the keyed
   arm and § pkgPosPatOperandReduce730's positional arm), which was
   measured on FuncStructVal alone, under v1.96, where the reader was
   compiled before the enum's package.  Golden substitutes the implicit
   enum too, in the enum_const's stored form (INT:1 size 64 for `E1`,
   UINT:7 size 64 for `E2 = 7`) whenever the enum's package is compiled
   before the reader: v2.3 in both declaration orders (a15/a16, a01/a02,
   p01/p02), v1.96 in the backward order only (a02, r11u227 fw07: the base
   was wrong there already).  The reader's own enum is substituted too
   (s01 qualified, s02 bare).  In a dependency cycle that compiles the
   enum's package after the reader, golden keeps the unresolved reference
   at the `Q::` span (c06, against c05: the same text with the two
   packages declared the other way round).
2. The whole initializer (`localparam b::e_t P = b::E1;`): the definition
   listing keeps the unresolved ref_obj in both orders (§ r10fsv3 S4,
   right: a14 equal on the base); the elaborated listing folds when the
   enum's package was compiled first.  § pkgEnumParamFold401 decides
   "compiled first" by the declaration order: wrong for a reader declared
   first (a13, V v04, FuncStructVal's `CVA6ConfigDcacheType =
   config_pkg::WT`).
3. § fwdPkgRefClassScopeSpan227 cuts a forward reference's span to `Q::`
   by the declaration order too: in c06 (Q declared first, compiled
   second) golden spans `b::`, the base the whole name; where Q is
   declared later but compiled first the reference is resolved in golden
   (a constant at the whole name: bf16, bf37, fw20 below).

## The laws

### § implicitEnumPatSubstCompiled813 (switch R11U813_IMPLENUM_OFF)

Sites: ExprEmit.cpp `implicitEnumCompiledSubst813` (beside
`enumBaseIsImplicit`), read by the keyed member arm (`pkgEnumFold6`) and by
the positional arm of § pkgPosPatOperandReduce730; `implicitEnumSubstSize813`
gives the stored size 64 where `enumMemberSubstConst` falls back to slang's
32-bit width (the reader's own enum in its definition listing, whose
typedefs are not emitted yet).  Rule: in a package parameter's pattern, a
member that reads an enum constant of an enum with no written base type is
substituted like a written-base one when the enum's package is the reader
or is compiled before it (LawState.h `pkgCompileRank813`: the package list
exportDesign emits, i.e. § pkgCompileOrderTopo808 / § pkgCycleDfsOrder808v),
and the read is written inside the reader package.

Clauses (`CLAUSES`):
- B: the enum's package is compiled before the reader: c05 / c06 (one
  text, the declaration order of the two cyclic packages flipped).
- B: no written base type: a15 / w01 (`enum` against `enum int`; golden
  substitutes in both, the base only in w01: the clause is where the base
  already did it).
- A: the read written inside the reader: an importer's copy of another
  package's parameter abstains (c05: b imports a, which is compiled after
  b; golden writes no import copy at all, the base does: older cause).
- A: a package parameter's pattern: a module's own pattern abstains (m01:
  golden INT:1 size 64, ours the module's BIN size 32 form, `enumFold6`).
- A: keyed and positional members: a `default:` key abstains (x04, golden
  substitutes).

### § fwdPkgReadByCompileOrder813 (switch R11U813_FWDORDER_OFF)

Sites: ParamEmit.cpp, § pkgEnumParamFold401's `backRef401` (the enum's
package compiled before the reader folds the elaborated listing's whole
initializer); ExprEmit.cpp, the drain of § fwdPkgRefClassScopeSpan227 (a
reference is forward when Q is compiled after the reader).  Both read
`pkgCompileCmp813` in place of the declaration order; where the two agree
the bytes are the base's.  The older laws' texts are unchanged.

Clauses (`CLAUSES`):
- B (227): c06 / c05.
- B (401): a13 (declared after, compiled before: folds, converts) /
  c04 (compiled after the reader in a cycle: the ref_obj kept; converts).
  c04, like every whole-initializer read of a package compiled later,
  carries Surelog's `EL0514 Undefined variable: b::E1` (the unresolved read
  itself); no error-free cell of that side exists for a whole initializer.

## Coverage and grid

Own cells (43, both views), the final binary against the base:

| cells | result |
|---|---|
| a01 a02 a13 a15 a16 g01 m02 p01 p02 s01 s02 x01 x03 R/r01 V/v04 | not equal -> STRICT_EQUAL, both views (moved to tests/probe) |
| a14 w01 (tests/probe), a07 a08 R/r02 R/r03 V/v03 | STRICT_EQUAL on both binaries, base bytes |
| c04 | not equal -> STRICT_EQUAL (Surelog logs EL0514: kept under tools, not evidence) |
| c05 c06 c07 c01 c02 c03 c08 V/v01 V/v02 | nearer golden, still not equal (residues below) |
| a03-a06 a09-a12 m01 x02 x04 | base bytes (or a span only) |

Of the cells where golden substitutes an implicit-base enum member in a
package parameter's keyed or positional pattern, the law reproduces it in
every one (16 of 16); the abstentions are the module pattern (m01) and the
`default:` key (x04).

## Held-out neighbours

The probe directories of the laws at the sites, whole, both views (1093
cells: r11u730, v11u730, r11u227, v11u227, r11u401, v11u401, r11u218dec,
r11u542, v11u542, r11u808, v11u808, in tests/probe and tools/probe) and the
start cells of the brief (r11u232 OL, v11u232 LX, v11u808 landing z02):
182 cell-views differ from the base, every one nearer golden by dump lines
(78 to STRICT_EQUAL); none farther, no EQUAL cell lost.  Spans only (the
same distance): r11u218dec MC k04, r11u227 fw20, v11u227 bf16 bf37 (the
reference now spans the whole name, golden's constant span there), v11u401
EA vs02 (no database on either binary).

Switch identity: with `R11U813_OFF=1` the final binary writes the base's
bytes on 2310 of 2314 cell-views; the other 4 write no database on either
binary (slang rejects r11u218dec MC k04 and v11u401 EA vs02, exit 3).

Object keys (`idlist23`; kind, name, line:col, parent kind), golden
against the base against ours, every changed cell: no key lost.  Keys
above both golden's and the base's count:
- with the parent kind: the substituted member constant stands without a
  parent where golden's elaborated listing (or the typespec_member's
  value) parents it at the pattern operation or the tagged_pattern
  (FuncStructVal 106:16, v11u232 LX / r11u232 OL 107:16, r11u227 FW and
  v11u227 BF member lines).  This is the base's parent model of every
  member constant of those patterns: the neighbouring literal members
  (`y: 1`, FuncStructVal 105:25, 107:39) have the same parent kinds on the
  base.  Parent-free, none of these cells has a key above both.
- parent-free: c05, c07 (one constant in a's own listing, where golden has
  it; the count is above golden's because the base's importer copies in b,
  which golden does not write, hold the same constant already) and c03
  (an EL0514 cell).

## Suite row

FuncStructVal: both modes STRICT_EQUAL (uhdm-cmp equal, the strict
comparator equal: default 21152 objects, testflags 41662) on the final
binary; each law alone leaves it CMP_NOTEQUAL (both are needed: the
keyed member 106:16 and the elaborated `CVA6ConfigDcacheType` 63:62).
With `R11U813_OFF=1` the base's bytes.  The dump still differs from
golden in parents (strict `--parent 1`: 1686 objects) and in the
weaklyReferenced tail, neither of which the gate reads.

## Residues (not taken by this pass)

- Cross-package PARAMETER read in a package pattern member (`k: b::K`,
  V v01/v02; r11u227 fw02, fw20): golden the parameter's value (UINT:5 size
  32 for `int K = 5`, UINT:6 size 64 for an untyped `K2 = 6`), parentless,
  no typespec; ours a bound ref_obj (v1.96 folded the backward order too).
- The elaborated listing's size of a substituted enum value written as an
  unsized literal (`E2 = 7`, `L1 = 1`: golden 64, ours the member width; V
  v01).
- A module's own pattern (m01), a `default:` key (x04), a cast member
  `b::e_t'(b::E1)` (x02: size 32 against 64).
- The importer's copy of a parameter of a package compiled after the
  importer (c05, c07: golden writes none).
- A package function body's read of another package's parameter
  (`x + A` in v11u808 landing z02; FW a05/a06 show the same constant form
  difference, INT against golden's UINT, in both orders): not order-bound.
- r11u227 fw18, v11u227 BF (selects, calls), v11u232 LX lx02/lx04/lx05,
  r11u232 OL ol11/ol13/ol14: nearer, not equal (other causes behind this
  one).

## Prediction for the gate (written before it ran)

- regressions=0 in every stage.
- surelog: FuncStructVal converts in both modes (CMP_NOTEQUAL -> EQUAL);
  no other row changes verdict.  Content may move in rows whose packages
  read an implicit-base enum of a package declared later in a pattern
  (none other known).
- probe: the 17 new cases of this pass read STRICT_EQUAL; conversions
  among the existing cases (parse view, from the grid): r11u218dec FW f04;
  r11u227 FW fw01 fw05 fw06 fw13 fw14 fw15 fw22; r11u401 PE pe12 pe13;
  r11u232 OL ol02 ol12; v11u232 LX lx00 lx01 lx03.
- uhdm2rtlil, svtests: no verdict change.

## Gate

One gate on the final binary (stages probe, surelog, uhdm2rtlil,
svtests): exit 0.
- probe: regressions=0 conversions=14 changes=3 only-fresh=17: the 14
  predicted conversions but r11u232 OL ol02, which the base already read
  equal (a slip of the prediction: its cell had not moved); changes
  NOT_EQUAL -> STRICT_NOTEQUAL r11u227 fw18 and v11u227 bf33 (type, 1) and
  v11u232 lx04 (file, 28); the 17 cases of this pass EQUAL.
- surelog: regressions=0 conversions=2 (FuncStructVal default and
  testflags, CMP_NOTEQUAL -> CMP_EQUAL), as predicted.
- uhdm2rtlil, svtests: regressions=0 conversions=0 changes=0.

Content scan against the base's control sweep: 44 rows moved, every one a
probe case of the neighbour grid above (r11u218dec, r11u227, v11u227,
r11u232, r11u401, v11u232) or of this pass, and FuncStructVal in both
modes; two more rows differ in bytes and read strict-equal
(r11u123canon t07, sv-tests tnoc); t07 gives the same bytes on the base
and on the final binary when run alone (run-to-run noise of the sweep).

Object keys with the parent kind on the converted cells: the substituted
member constant without a parent where golden parents its elaborated copy
at the pattern operation, in the forward shape of r11u227 FW and v11u227
BF (and FuncStructVal); the literal members beside it are without a
parent on the base already (the base's parent model of that shape, not
read by the gate).  Parent-free, no gate cell has a key above both.

No Surelog bug found: the compile order and the unresolved read of a
package compiled later are consistent with IEEE 1800-2017 26.3 only in
that a cycle has no order the standard defines; nothing here is decidable
against the standard.
