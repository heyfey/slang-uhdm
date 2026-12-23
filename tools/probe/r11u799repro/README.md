# r11u799repro: compilation-unit parameters, the typespec of a reader and a named range bound

Pass 799, implementer. Target: two of the four causes of the open Surelog-suite row
`FileLocalParam` (C3 and C4; pass 798 takes the fold of the concatenation initializer
and the generate-if evaluation). No independent verifier has run yet; the campaign's
verifier follows.

Direction in every diff: `<`, LHS = golden (Surelog v1.96); `>`, RHS = ours.

## Laws

### § unitParamReadTsClone799 (switch `R11U799_UNITREADTS_OFF`)

Sites: `src/ParamEmit.cpp` (the record, next to § pkgRefUntypedElabInt677 in the
elaborated rhs typing of `emitParameters`) and `src/UhdmExporter.cpp` (the build, after
the compilation-unit typespec drain, and the re-binding after `drainShareDefParamTs`).

Rule: in the elaborated view, the value constant of a parameter whose initializer is
the BARE NAME of a compilation-unit parameter is typed by a CLONE of that unit
parameter's typespec. Golden writes, per elaborated reader (per instance):

- an orphan constant: the unit parameter's own Rhs constant (value, size, decompile,
  constant type) at the span of the reading name, parented at the unit parameter's
  `param_assign`;
- an unnamed `ref_typespec` under it, whose actual is the clone (the whole typespec:
  range and bound constants), parented at that reference;
- on the reader's constant a `ref_typespec` named after the scope (`work@top`) bound to
  the same clone. A reader that already has a reference (its own declared type, u05)
  binds the clone too, not its own typespec.

Surelog: `CompileExpression.cpp:1373-1375` clones `param->Rhs()` of the found
`param_assign` and sets its parent to that `param_assign`; the clone carries its
reference and the reference its own typespec copy.

Coverage on the grid (both views): typed `[16:0]`, untyped, `int`, `logic signed [7:0]`,
the `parameter` keyword (u01, u03, u04, u09, u11); a parameter, a localparam, a port
default, a typed reader (u01, u15, u13, u05); two child instances, an interface (u08,
u10); with a typedef present but not used (u12); with a folded bound (u14, together with
the second law). 16 cells of 16 where golden shows the clone and the law acts.

Boundaries (CLAUSES): the unit scope against the module scope (u01 / u02: golden leaves
the constant untyped there); the bare name against `MAP + 1` and `MAP[3:0]` (u06, u07);
no override (u16 / u17: golden types nothing under `#(.D(MAP))`).

Abstentions (residues under `cases/U`): a package parameter read as `p::MAP` (x01, x02:
golden clones the same way, the orphan constant has no parent and size 32; ours binds the
reader's own typespec through § modPkgRefIntTsRhs9; x02 reads STRICT_EQUAL on both
binaries, keys missing); a reader in a generate block (x03, x04: golden clones per
iteration; ours does not reach the emission and has a parentless `int_typespec` there,
base surplus unchanged); a typedef-typed unit parameter (x05: golden writes further
typedef copies); an unsized based initializer (x07: ours writes no typespec for the unit
parameter itself, a base difference).

### § unitBoundNameFold799 (switch `R11U799_UNITBOUNDFOLD_OFF`)

Site: `src/UhdmExporter.cpp`, the compilation-unit typespec drain, right after
`makeParamTs`.

Rule: a packed range bound of a compilation-unit parameter's declared type that is the
BARE NAME of a compilation-unit parameter is written as the named parameter's Rhs
constant (value, size, decompile, constant type) at the name's span, typed by a
`ref_typespec` named after the declaring parameter whose actual is a clone of the named
parameter's typespec, parented at that reference. A referent without a typespec (an
unsized based literal, r08) leaves the reference unbound, as its own Rhs's is. The
clone the first law makes of such a typespec carries that bound with an unnamed
reference (u14, golden).

Coverage: left, right, both bounds (r01, r03, r13, y05); an untyped, `int`, `[7:0]`,
computed (`8 * 2`) or hex referent (r01, r05, r06, r07, r08); an implicit, `logic` or
`bit` declaration (r01, r09, r10); `parameter` (r04); two declarations (r11).

Boundaries: a name against a literal (r01 / r02); the unit against a module (r01 / r12:
golden keeps the `ref_obj`).

Abstentions (residues under `cases/R`): an operation or a call (`A-1`, `A+B`,
`$clog2(A)`: y01 to y03; golden folds to a constant without a typespec, INT size 64 at the
left operand for `A-1`, UINT size 64 for `$clog2`); a package-qualified name (y04); a
declaration in a package (y06: golden folds alike, `ref_typespec(p::MAP)`); a unit
typedef (y07: golden leaves an orphan clone, STRICT_EQUAL on both).

## Step 0 (sent to the master before the first edit)

Base `land793.bin`, cells of pass 798 (`c1` to `c6`) and this grid, both views:
- C3 (u01): golden has 7 objects ours lacked (orphan constant, two references, the
  clone with its range and two constants); nothing surplus.
- C4 (r01): golden `constant 2:13 ^range` with `ref_typespec(MAP)` and a clone of A's
  `int_typespec`; ours `ref_obj A`.
- No existing law acted at the unit scope; at the module scope golden writes neither.

## Residues that are not abstentions

- x06 (`MAP = 17'h1f`): the law acts (keys equal); golden keeps `HEX:1f` / `17'h1f` on
  the reader's constant where ours writes `UINT:31` (base difference of the value).
- y05 (`[A:A]`): the law acts on both bounds (keys equal); golden truncates MAP's value
  to the 1-bit type (`UINT:1`), ours keeps 5 (base difference of the value).

## FileLocalParam

On this binary alone the row's bytes do not move (both flag sets): its `MAP` has no
typespec of ours (the concatenation initializer, pass 798's `unitParamNoValue`), and
both laws read the unit parameter's typespec. Object-key difference golden against
ours: 20 keys on the base and 20 on this binary in both flag sets. u14 is the row with
a literal for `{AWIDTH}` and without the generate block, and it is EQUAL. Once 798 types
`MAP`, these laws write the keys of C3 and C4 in the row: the orphan constant 13:16, the
two folded bounds 3:13 with their clones of AWIDTH's `int_typespec` 1:1, the clone
`int_typespec 3:12 ^ref_typespec` with its range and constants, and the references.

## Measurements

- Grid, both views: every case under `tests/probe/r11u799repro` reads STRICT_EQUAL. In
  every cell (192 runs) no object key stands above both golden's and the base's count.
- `R11U799_OFF` and both switches give the base's bytes on every cell (190 runs).
- Exit status 0 for our binary and `uhdm-dump` on every legal cell. One cell was
  dropped: a package reading a unit parameter, which slang rejects (LRM).
- Stages surelog and uhdm2rtlil on the pass binary: `regressions=0 conversions=0
  changes=0`. The content moved in 3 EQUAL rows (Scr1SvTests, param_unit_narrow_fold,
  unit_scope_param_slice, both flag sets). In each, the bound clone is now parented at
  its reference, as golden writes it. The object-key difference against golden shrank
  in each (Scr1SvTests 134 to 130 keys, param_unit_narrow_fold 4 to 0,
  unit_scope_param_slice 4 to 2), and no key was added.

## Gate and content scan (the pass binary)

- Gate run over the stages probe, surelog, uhdm2rtlil and svtests: exit 0. Every stage
  reads `regressions=0 conversions=0 changes=0`. The probe stage also reports
  `only-fresh=31`: this pass's 31 cases, all EQUAL. That matches the prediction made
  before the gate.
- Content scan against the base's control sweep: `content moved: 31`, and all 31 are
  this pass's new cases (ONLY_SWEEP).
  - Scr1SvTests, param_unit_narrow_fold and unit_scope_param_slice read STRICT_EQUAL
    under `--canon-fullname 2`. They differ from the control in bytes only by the
    clone's parent, which now matches golden (see above).
  - Two rows read RAW_STRICT_EQUAL: the probe case t07_nested_struct_dag16 and the
    sv-tests row tnoc. The law does not fire in either (trace). Run outside the sweep,
    the base binary and the pass binary write identical bytes for both. The difference
    is between the sweeps, not caused by this pass.

## Surelog bug (LRM-decidable, not filed)

`package p; localparam A = 16; endpackage localparam [p::A:0] MAP = 5;` gives
`MAP` the value `UINT:1` of size 1. The declared range is `[16:0]` (LRM 6.20.1, 26.3:
`p::A` is 16), so MAP must be 17 bits wide and equal to 5. Case y04.
