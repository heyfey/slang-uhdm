# v11u797repro: adversarial verification of pass 797

Verifier of r11u797 (§ setCastMemberWidthFolds797, § patMemberReadSameDecl797)
on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Base: the pushed head 2f0581b9b4 (passes 769, 771 to 795), with the pass moved
onto it by the master. "Base" below is the master's landing build of that head,
"rebased" the tree's build with the implementer's patch, "verified" the tree's
build with this verifier's fix. Goldens are Surelog v1.96's: `-parse` (parse
view) and `-elabuhdm` (elaborated view); every cell named here was run in both.

## Verdict

| Law | Verdict |
|---|---|
| § setCastMemberWidthFolds797 | ACCEPT-WITH-FIX: too wide where golden's value is not known; fixed by § setCastFoldKnownValue797v |
| § patMemberReadSameDecl797 | ACCEPT (one named binding residue, older than the pass) |
| § setCastFoldKnownValue797v (verifier) | new, switch `R11V797_SETCASTVAL_OFF` |

## What broke and the fix

The first law removes caStructSetterCastMemberWidthNoFold301's early return
for every member-width setter cast. On a held-out grid (cases W) golden v1.96
does NOT fold everywhere: the instance keeps sharing the definition's unreduced
`hier_path I.y` (the base's bytes, since pass 301's return wrote exactly that),
while the rebased binary wrote a folded elaborated cont_assign that golden
lacks:

| Cell | Golden | Base | Rebased |
|---|---|---|---|
| W/w04 `Cfg.XLEN'(-2)` | shared unreduced read | same as golden | cont_assign + `UINT:254` + ref_typespec (4 objects golden lacks) |
| W/w21 signed member, `(-3)` | shared read | golden's | `UINT:253` cont_assign (4 objects) |
| W/w29 `(1 - 3)`, W/w31 `(V)` with V = -2 | shared read | golden's | `UINT:254` cont_assign (4 objects each) |
| W/w34 `Cfg = mk(8)` (a function) | shared read | golden's | `UINT:2` cont_assign (4 objects) |
| W/w40, w41, w42 (call override, concatenation, package localparam = call) | shared read | golden's | folded cont_assign |
| r11u700repro SC/sc05 (Cfg = `p::mk(8)`, two instances) | shared read | golden's | `UINT:5` in both instances (8 objects) |
| W/w05 `(4'bx01x)`, W/w32 `(8'b1z0x)` | folds to `BIN:xxxxx01x` typed by the member | shared read | the unreduced cast operation, its operand and a ref_typespec (objects golden lacks) |

The rule golden shows: the member-width cast is reduced only when its value is
known. The instance's struct parameter at the root of the width must be given,
after following parameter references and the instance's override, by an
assignment pattern; the cast operand must be non-negative with no x or z bit.
The same holds for a PARAMETER width (W/w26 `W'(-2)`, W/w33, W/w37
`W = Cfg.XLEN` with `Cfg = mk(8)`: golden keeps the read; W/w27 `W'(x)`: golden
folds to x): there the base's older fold path writes `UINT:254` or the
operation. That is a gap of the fold path older than this pass, left to the
next pass on that ground (named, not touched here).

§ setCastFoldKnownValue797v (`src/ModuleEmit.cpp`, in caStructParamSetter55,
switch `R11V797_SETCASTVAL_OFF`): under the first law, the width's root name is
looked up from the localparam's scope; the fold goes ahead only when that
parameter's initializer reaches an assignment pattern (structParamPattern55,
which follows the override and parameter references) and the cast operand
evaluates to an integer that is not negative-signed and has no unknown bit.
Otherwise pass 301's return stays (the base's bytes). For x/z the law abstains
(golden folds, our fold path would write the operation).

## Clauses

`CLAUSES` holds the fix's clauses with their pairs (each pair's `diff` is the
property alone; checked by diff) and the gaps found on the grids. The
implementer's file is kept. Of its lines: the law-1 pair c01/c02 is a
same-on-both demonstration (golden folds both on v1.96), not a boundary; the
boundaries of where the law folds are the fix's clauses.

| Law | Clause | Kind | Cases |
|---|---|---|---|
| setCastFoldKnownValue797v | Cfg given by a pattern vs a call | B | W/w35, W/w34 |
| setCastFoldKnownValue797v | pattern vs concatenation | B | W/w35, W/w41 |
| setCastFoldKnownValue797v | through a package localparam: pattern vs call | B | W/w45, W/w42 |
| setCastFoldKnownValue797v | the override decides (pattern default) | B | W/w43, W/w40 |
| setCastFoldKnownValue797v | the override decides (call default) | B | W/w39, W/w44 |
| setCastFoldKnownValue797v | operand 2 vs -2 | B | W/w46, W/w04 |
| setCastFoldKnownValue797v | x or z operand | A | W/w05, W/w32 |
| setCastMemberWidthFolds797 | positional pattern: golden folds, ours never reaches it | A | W/w08 |
| patMemberReadSameDecl797 | unpacked struct, positional pattern: golden folds and types, ours does not fold | A | R/r08, R/r09 |
| patMemberReadSameDecl797 | one macro writing typedef and read in two modules | A | R/r17 |

## Item 1: the merge and the pass's own cells

Own cells (14 cases, 9 converted baseline cases, the residue cells SW s03, s05,
s07, TI t06, t09, t13, SC c06), both views, rebased and verified:

- The 9 conversions (r11u109 f1/p03_ready; r11u301 SC c01, c04, c07, c09,
  c10, c12; v11u301 VC vc04, vc05) and the 14 own cases read STRICT_EQUAL in
  both views on both binaries.
- Residues as the implementer names them: c06, s05, s07, t13 keep the base's
  bytes; t06, t09 (parse view), s03 move toward golden and stay not equal on
  older differences.
- Every exit status 0 on all three binaries (a cell slang rejects exits 3 or 4
  on all three alike).
- Per object, by a key with the instance (kind, name, span, six ancestors with
  instance full names, the actual of a reference with its range values, a
  constant's value): no key above golden's and the base's in any own cell. The
  implementer's two flagged cells, by keys: SC/c05 and SW/s03, the new
  ref_typespec sits under the cont_assign's constant at golden's instance
  (`u0`, `u1`), bound to golden's member typespec; the other ref_typespec under
  `^constant` sits on the overridden parameter's folded value, which golden
  writes as an operation (older, unchanged).
- Passes 794 and 795 and their verifiers: every case of the four directories
  (tests and tools) gives the base's bytes on rebased and verified, both views.

## Switch-off identity

On 4,737 probe cells (the directories of passes 109, 146, 163, 301, 314, 427,
498, 537, 583, 624, 626, 778, 794, 795 and their verifiers whole, every probe
cell with a member-width cast `X.Y'(`, every cell with a struct typedef and a
member read of a pattern parameter, this pass's cells and y01, y02), both
views, on the verified binary:

- `R11U797_OFF=1`: the base's bytes on every cell.
- The three switches set: the base's bytes on every cell.
- `R11V797_OFF=1` or `R11V797_SETCASTVAL_OFF=1`: the rebased binary's bytes
  on every cell.
- Each implementer switch alone removes its own law only: on the 32 moved
  cells, `R11U797_SETCASTWFOLD_OFF` gives the base's bytes on the 20 law-1
  cells, `R11U797_SAMEDECLREAD_OFF` on the 12 law-2 cells.
- Two cells give no database on any binary (slang rejects): v11u146 hp/h2_genblk,
  v11u498 A/a02_union.

## Item 2: pass 301's grid on v1.96

All 309 cells of r11u301repro and v11u301repro (tests and tools), both views.
Golden v1.96 folds every member-width cast whose Cfg is a pattern and whose
value is known; no cell of pass 301's grid keeps the hier_path in golden.
Cells where the base kept the read and golden folds (now folded): SC c01, c04,
c05, c07, c08, c09, c10, c12; VC vc02, vc04, vc05, vc07; r11u109 f1/p03_ready.
What is left of pass 301's law on v1.96: its stated reason (the member path
does not evaluate) is gone; its early return is still reached under
§ setCastFoldKnownValue797v, where golden keeps the read for an unknown value
(a call-valued Cfg, a negative operand) and as the x/z abstention. So
`R11U301_SETCASTW_OFF` does not guard dead code with the fix in place.

## Item 3: law 1 on the held-out grid W (46 cells)

Axes varied: the width (a member, a nested member w01, a localparam-struct
member w22, a parameter control w26/w27/w33/w37, a literal control w28), the
setters (one of two, default w07, positional w08, nested pattern w09), the
value (literal, parameter w02, expression w03, negative w04/w29/w31, signed
w21/w30, x/z w05/w32, wider than the width w06, unsized w17, binary w38), the
struct (module-local, package w10, signed members w21), the reader (whole
assign, part-select w11, port actual w12, another localparam w13, always_ff
w23, an expression w24, generate-for w18, generate-if w25, a module in a
generate loop w19, interface w36), Cfg (default, override narrow w14, two
levels w15, wide member w16, call w34, concatenation w41, package localparam
w42/w45, override over a default w39/w40/w43/w44).

Coverage: of the cells where golden folds a member-width cast read whole by a
cont_assign, the verified binary folds in every one but the x/z cells (w05,
w32: abstention) and the positional pattern (w08: never reached, older).
Converted to STRICT_EQUAL in both views: w03, w06, w07, w10, w16, w17, w18,
w19, w20, w22, w25, w35, w38, w45, w46 (under tests/probe/v11u797repro); w11,
w23, w24, w28 equal on base and verified (controls). Not equal for older
reasons: w01, w02, w09, w14, w15, w30, w39, w43 (toward golden at the fold;
the remaining difference is the overridden or nested parameter's value, as in
c05).

## Item 4: law 2 on the held-out grid R (21 cells)

Axes varied: instances (two, three r16, an instance array r05, two levels
r14, a generate loop r12, generate in the leaf r13, bind into a module twice
r06), the typedef's place (module, generate block r04, macro r17/r18), member
width depending on a parameter (r01 different N, r02 same N, r03 one
instance), a type-parameter member (r15), two structs with one member name
(r07), an enum member (r11), unpacked (r08), positional (r09), a value that is
a cast of the instance's parameter (r10, r19, r20, r21).

No ref_typespec golden lacks under any read. STRICT_EQUAL in both views: r05,
r07, r11, r12, r13, r14, r18, r21 (r20 equal on both binaries: control).
r04 equal in the parse view. r01, r02, r06, r15, r16: the new ref_typespecs
are golden's at golden's instances; the cells stay not equal on older
differences (r01: the overriding instance's param_assign; r02, r06: full names
in the member range or the bound instance).

Named residue, r10 (`hi: 8'(N)`, u0 default N=1, u1 N=2): golden types u1's
constant with the member's typespec and u0's (`INT:1`, no decompile) with the
cast's span-less `logic_typespec`. The verified binary binds u0's to the
member's typespec. The base does the same in the one-instance control r19
(patMemberReadTs498's binding, older than this pass): the ref_typespec is
golden's object at golden's place, its binding the older gap.

## Item 5: objects the pass writes that golden lacks

Count, verified binary, every cell above, both views: 0 keys above golden's
and the base's, except two named objects, one per view each:

- r10: the u0 ref_typespec above (bound elsewhere than golden's; older
  binding, r19).
- r11u301 SC/c08 (interface home): the folded constant at golden's place and
  value carries no vpiDecompile where golden writes `2`; the base writes the
  same missing decompile for a parameter width in the interface home (W/w36).

## Item 6: neighbours

On the 4,737-cell selection the rebased binary moved 30 cells per view (plus
the master's y01, y02); the verified binary moves the same set minus
r11u700 SC/sc05, which now keeps the base's bytes. Per object (moved keys,
golden's count) every moved key in every one of these cells moves toward
golden; agreement with golden rises in each (for example g28 225 to 229 keys,
m14 155 to 157, c12 275 to 283, parse view):

- law 1 (19): r11u109 f1/p03_ready; r11u301 SC c01, c04, c05, c07, c08, c09,
  c10, c12; v11u301 VC vc02, vc04, vc05, vc07; r11u797 SW s02, s03, s04, s06;
  v11u642 G/g28 and landing/k14 (the interface read of pass 642, now
  STRICT_EQUAL).
- law 2 (11): r11u797 TI t01, t03, t05, t06, t07, t08, t09, t11; v11u537 M m08,
  m12, m14 (m08 and m14 now STRICT_EQUAL).

## Item 7: suite rows

Selection: grep of the Surelog and uhdm2rtlil corpus sources for a cast whose
width is a member path (`X.Y'(`: 7 Surelog rows, 3 uhdm2rtlil rows, Ariane2024
and the cva6_equiv sources, which no row uses) and for a struct typedef with a
`assign x = P.m;` read of a pattern parameter (18 more rows). The 28 small rows
(both modes, 56 row-modes) were run on the verified binary before the gate:
every one reads as in the control sweep (EQUAL, or SLANG_REJECT for
BlackParrotStructParam, CastStructMember, iface_array_port_struct_param_count).
The large rows (Ariane2024, pavona_equiv, ibex, the UVM rows, Rggen,
BlackBePipeInt) are measured by the gate and the content scan below (their
goldens are cached; no Surelog run of mine).

## Item 8: the master's y01 and y02

- y01: CMP_FAIL on all three binaries in both views (older differences). The
  verified binary moves 8 keys in the parse view and 14 in the elaborated view,
  every one golden's (the elaborated `assign w = I.y` in u0 and u1: cont_assign,
  `UINT:2`, ref to `w`, ref_typespec to the member's typespec); no key above
  golden's and the base's. The net declaration assignment (`wire st_t n = L`)
  keeps the base's bytes (s05's gap).
- y02: CMP_FAIL on all three. 8 keys move, all golden's: the ref_typespec of
  `P.hi` and `P.lo` reads in u0, u1 and both generate-loop instances
  `m.g[0].u`, `m.g[1].u`. The nested `O.in.hi` read and the package `Q.hi`
  keep the base's bytes; module `one` is unchanged.

## Surelog bugs

None found. Every Surelog run of these cells finished well under 60 seconds.

## Gate

Prediction (every stage but downstream): probe `regressions=0`, conversions:
the pass's 9 (r11u109repro f1/p03_ready; r11u301repro SC c01, c04, c07, c09,
c10, c12; v11u301repro VC vc04, vc05) plus v11u537repro M/m08, m14 and
v11u642repro G/g28, landing/k14 only if they stand in the probe baseline as not
equal (they are tools/probe cells: not rows, so expected none); fresh rows:
the implementer's 14 and this verifier's 28, all EQUAL. Surelog, uhdm2rtlil,
svtests: no mover.

Result, one gate on the frozen verified binary (stages probe, surelog,
uhdm2rtlil, svtests), exit 0:

| Stage | Result |
|---|---|
| probe | `regressions=0 conversions=9 changes=0 only-fresh=42 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The 9 conversions are exactly the predicted ones. The 42 fresh rows are the
implementer's 14 and this verifier's 28, all EQUAL. No suite row moves.

Content scan of the gate against the control sweep of the base: 62,461 pairs
differ in bytes; 62,408 STRICT_EQUAL; content moved in 51. Those 51 are the 9
conversions (8 STRICT_NOTEQUAL, c07 NOT_EQUAL against the control's
database) and the 42 fresh cases. The two RAW_STRICT_EQUAL pairs are not
the pass's:
- svtests tnoc: its database's bytes differ between every pair of control
  sweeps (base793, base795, base796), which is sweep noise.
- r11u123canon arms/t07_nested_struct_dag16: the verified binary writes the
  base binary's bytes exactly (three runs each). The control holds bytes
  of an older build.

No open probe row and no suite row moved.

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with this pass
applied on the head (the verifier's base was older: pass 796 stands
between and touches other files). Both modes, collection on.

- The pass's 42 cases and the 9 converted baseline cases:
  STRICT_EQUAL in both modes, byte-identical to the verified
  binary's databases.
- Two held-out cells written before the verifier's fix, kept under
  `landing/`: z01 (a configuration struct parameter with
  member-width casts in four pattern forms, read whole, by a member
  select and by a net declaration assignment, in a module
  instantiated with the default and with an override) and z02 (a
  module-local struct, a nested one and a package one, read by
  member in two instances, a generate loop and a module with a
  textually identical typedef). Both fail `uhdm-cmp` before and
  after and move toward golden by objects: golden's objects missing
  by key go from 66 to 59 and from 271 to 263 in the default mode
  (66 to 59 and 233 to 225 in the elaborated mode), none of
  golden's objects lost.
- In z01 the count of the key "reference under a constant" passes
  golden's (golden 7, head 6, landing binary 8). The two the pass
  adds are golden's (the folded `I.y` constant's reference in u0
  and in u1). The one golden lacks is the head's: the reference on
  the overriding pattern's constant in u1, which golden writes as
  an operation (named in the residues above).
- 128 further held-out cells of passes 745 to 796 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. Probe: the 9 conversions the verifier predicted
(r11u109repro grid/f1/p03_ready; r11u301repro SC c01, c04, c07,
c09, c10, c12; v11u301repro VC vc04, vc05), no change. The pass's
42 cases are fresh and EQUAL. No row of the Surelog, uhdm2rtlil,
downstream and sv-tests stages changes status.

Content scan against the head's sweep: the 9 converted cases and
the 42 new ones, and no other database changes even in bytes.
