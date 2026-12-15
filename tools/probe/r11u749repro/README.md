# Pass 749 (r11u749repro): a class typedef as the type of a method formal

Matrix: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4. Base
79f1628cc. Implementer's record; no independent verifier has run yet.

## Targets (sv-tests stage, the row's own command line, default mode)

| row | before (base) | after | object keys only in golden / only in ours, before -> after (default; elaborated) |
|---|---|---|---|
| chapter-8/8.26.3--type_access_extends | uhdm-cmp NOT EQUAL | uhdm-cmp equal, STRICT_EQUAL 115 objects | 2/0 -> 0/0; 2/0 -> 0/0 |
| chapter-8/8.26.3--type_access_implements | uhdm-cmp NOT EQUAL | uhdm-cmp equal, STRICT_EQUAL 132 objects | 2/1 -> 0/0; 2/1 -> 0/0 |

Both rows read STRICT_EQUAL in both modes on a cell of the whole file
(`--elabuhdm` / `-elabuhdm`) as well; slang and Surelog logs clean.

## Table by cause

| test | what differs (golden, `<`, against ours, `>`) | view | cause | taken |
|---|---|---|---|---|
| type_access_extends | `int_typespec 'int_t' 18:36` (no parent) and its `ref_typespec` alias: the formal `val` of `ihello::hello` (a PURE prototype of the typedef's own class) binds a per-formal copy; ours bound the typedef `17:11`. `v1`, `v2` of the extending class's `hello_ex` bind the typedef itself in golden and in ours | definition and elaborated | the pure-prototype arm of TaskFuncEmit never took pass 414's per-formal twin (§ clsTdArgAliasTwin414 writes it for a method with a body) | yes: § pureProtoFormalTdCopy749 |
| type_access_implements | the same copy for `ihello::hello(int_t val)` (20:36) | both | the same cause | yes: § pureProtoFormalTdCopy749 |
| type_access_implements | `Hello::hello(ihello::int_t val)`: golden binds the interface class's typedef `int_typespec 'int_t' 19:11`; ours `unsupported_typespec 'ihello::int_t' 24:31` | both | pass 595's module-home abstention (ifaceScopedTdResolves595 resolved `ic::T` for a package home only, because the module class's typedef object is not yet listed when `Hello` is emitted: classes of a module are emitted in name order, `Hello` before `ihello`) | yes: § ifaceScopedTdModHome749 |

Chain length left on both rows: 0.

## Laws

### § pureProtoFormalTdCopy749 (src/TaskFuncEmit.cpp, the pure virtual prototype arm; switch R11U749_PUREFORMALTD_OFF)

A pure virtual prototype's formal written as the bare name of a typedef of
the prototype's own class, whose target is written as an integer-type
keyword (int, integer, byte, shortint, longint, bit, logic, with signing
and packed dimensions), binds a per-formal copy: same kind, named by the
typedef, spanned at the written type name, no parent, its vpiTypedefAlias a
ref_typespec (full name the typedef's) to the typedef's object, a vector's
range its own (lawSOwnRangeVec739). Golden writes exactly the object an
in-body method's formal gets (K/k_int_body against K/k_int_pure, K/k_vec_body
against K/k_vec_pure: the two goldens differ in spans only); Surelog's
CompileType.cpp compileDatastructureTypespec clones a SimpleType typedef's
typespec with a Typedef_alias at every compileTfPortList. Homes: module,
package, `$unit`, interface (H grid, C/c12), generate block, three
instances, both modes.

### § ifaceScopedTdModHome749 (src/TaskFuncEmit.cpp ifaceTdModHome749 and its two readers, the bind in src/UhdmExporter.cpp final287; switch R11U749_IFACETDMOD_OFF)

A formal or return written `ic::T`, `ic` an interface class declared in a
module or a program, directly or in a generate block of one, binds the
typedef's own object, as pass 595 measured for a package home; an
interface home (also through a generate block) and `$unit` keep 414's
unsupported_typespec, and 595's target clause (a typedef of another
typedef keeps it) holds. When the typedef's object is not listed yet the
reference is recorded (ifaceTdDefer749, src/law/LawState.h) and bound at
the head of final287. The old cells this overrides: pass 595's residues
tools/probe/r11u595repro/cases/S/s03_mod and s06_mod_noimpl (now
STRICT_EQUAL) and the probe cases tests/probe/r11u414repro/cases/IT/it01
(module home; it02 and tests/probe/v11u414repro/cases/VA/va24 are `$unit`
homes converted by the first law).

The clauses and their pairs: CLAUSES.

## Grid (scratch cells, both modes; all moved to tests/probe or here)

94 cells in each mode (grids A B C H K M T F of the scratch run): 48 cells
where golden differs from the base and the patched binary changes the
database; 45 of them (default) and 43 (elaborated) read STRICT_EQUAL after,
the rest stay not equal at an unrelated first difference (c07 `ic#(bit)::`
scoped name, c13 the return's copy, c15 a parameterized class range, c08
and m09 elaborated class names per instance: all present on the base);
no cell reads equal on the base and differs after. lcobjects.sh over both
modes: no FLAG (no new unreached object, no reached object beyond golden
above the base, no golden object lost, idnew 0). Switch-off identity:
R11U749_OFF and the two law switches give the base's bytes on all 100
cells in both modes. Exit status 0 of our binary and uhdm-dump on every
legal cell (B/b07, `implements` without the typedef inherited, is
rejected by slang as by the LRM and is not a cell).

Coverage of § pureProtoFormalTdCopy749: the law changes 37 default-mode
cells (grids A C H K T F); in every one the formal now binds golden's
object, 34 read STRICT_EQUAL and three stay not equal at the unrelated
difference named above. It does not write the copy golden writes for
string and real targets, nor move the enum typedef (abstentions). The
module-home law changes 13 cells (M, A/a14, B/b03, the implements row),
all STRICT_EQUAL after but m09 elaborated (class names per instance, as on
the base).

## Residues (tools/probe/r11u749repro/cases)

- A/a15, M/m13: a scoped name in a pure prototype, golden an unnamed copy at
  the qualifier.
- A/a09, C/c13: the return of a pure prototype typed by an own typedef,
  golden a copy at the typedef's span (unreached in the dump, bound by the
  return variable).
- A/a18, K/k_tdtd_pure, K/k_tdvec_pure, K/k_tdvec_body, M/m07: the class
  typedef listing of a typedef of a typedef (golden: a clone at the target's
  span with an alias).
- K/k_enum_pure, M/m12: class enum typedef. K/k_string_pure, K/k_real_pure:
  no class listing of a string or real typedef. K/k_bvec_body: an in-body
  formal of a bit-vector class typedef (golden copies).
- B/b01, B/b02: `C::T` of a plain class in a module, golden the typedef,
  ours an unnamed copy at the whole name.
- C/c07 (`ic#(bit)::T`, 595's h06), C/c15 (class parameter range names),
  C/c16 (nested class), C/c17 (extern prototype with an out-of-body body),
  M/m14 (a method local `ic::T x;`).

## Predicted movers (written before the gate)

- svtests: chapter-8/8.26.3--type_access_extends and
  chapter-8/8.26.3--type_access_implements convert to EQUAL; no other row.
- probe: tests/probe/r11u414repro/cases/IT/it01, IT/it02 and
  tests/probe/v11u414repro/cases/VA/va24 convert (NOT_EQUAL in
  results/golden_probe.csv); the 50 new cases of this pass are new rows
  (EQUAL).
- surelog: no mover (the early run of the surelog stage on the scratch
  binary read regressions=0 conversions=0 changes=0).

## Gate (probe, surelog, svtests on the final binary; exit 0)

- probe: regressions=0 conversions=3 changes=0 only-fresh=50 (IT/it01,
  IT/it02, VA/va24 of pass 414 NOT_EQUAL -> EQUAL; the 50 new cases).
- surelog: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=2 changes=0 (the two targets
  DIFFERENT -> EQUAL). Every mover was predicted.

Content scan against the base's control sweep: 53 pairs moved, all of
them the pass's own: the 50 new probe cases (ONLY_SWEEP) and the three
probe conversions; two RAW_STRICT_EQUAL pairs (a probe case of
r11u123canon and sv-tests tnoc) are byte-identical between the base
binary and the final one when rerun. No open row moved.

## hdlconvertor_std2017_p737 (read only)

Golden elaborates `module M #(type T = C, T p = 4, type T2, T2 p2 = 4)` as
the top `work@M`: T2 a type_parameter with no typespec, p2 a parameter of
UINT 4 typed by an unnamed int_typespec. slang makes no top of a module
whose type parameter has no default (IEEE 1800-2017 6.20.1: such a
parameter must be given by every instantiation), so the rule "a module
that slang leaves uninstantiated is a top for Surelog" is a slang/LRM
choice, not an exporter law; no law here.
