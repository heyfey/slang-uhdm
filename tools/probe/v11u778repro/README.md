# Verifier of pass 778 (v11u778repro): ACCEPT-WITH-FIX for laws 1 and 3, ACCEPT for law 2

Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base = the pushed head (passes 769 and
771 to 776 landed); base binary = the master's landing build of it. The implementer's pass was moved onto this base
by the master without conflict (the two sources and three landed files changed, 84 new files); the moved tree's
build is "rebased" below, the verified tree's build "verified".

| law | verdict | what changed |
|---|---|---|
| § genScopeConstReadSizedTs778 (`R11U778_GENSIZEDREAD_OFF`) | ACCEPT-WITH-FIX | it typed a member read only under `$bits` (and `$left` `$right` `$low` `$high` `$increment` `$dimensions` `$unpacked_dimensions` `$typename`): golden leaves the operand bare there. Four cells that read STRICT_EQUAL on the base fell to CMP_FAIL on rebased (M m40 m41 m44 m45, both views). Fix: § genScopeConstReadTypeQuery778v |
| § genTernArmKeptParamRead778 (`R11U778_TERNPARAMARM_OFF`) | ACCEPT | none in code; the comment and 626's rewritten clause said the orphaned ternary is unreached and collected: it is reached and saved (below) |
| § scopedCallIdxDirectClassDrop778 (`R11U778_SCOPEDCALLDIRECT_OFF`) | ACCEPT-WITH-FIX | the clause "the first segment names the method's outermost class" is narrower than golden: a `$unit` class that inherits the static method drops the index too (T t02, t19). Fix: § scopedCallIdxUnitPrefixClass778v |

## 1. The merge and the 37 conversions (item 1)

The moved tree's `git diff HEAD` holds exactly the pass (src/ExprEmit.cpp, src/ModuleEmit.cpp, the three landed
files, 84 new files). All 37 conversions the implementer names (its gate log's CONVERSION lines minus pass 776's
nine base movers) read on rebased and on verified: base CMP_FAIL, patched STRICT_EQUAL, in BOTH views (74 of 74
cell-views). By object keys against golden: 35 cells hold exactly golden's keys or fewer extras than the base.
The two cells with "extra objects the comparator never reaches", r11u22 grid d18 and r11v22 adv v10, are law 2
cells:

| cell | object ours holds that golden does not | golden's at the same place | the base's own emission of the same expression |
|---|---|---|---|
| r11v22 adv/v10 `($clog2(W) == 6) ? 32'd7 : '0` | `ref_obj W ^sys_func_call $clog2` inside the orphaned ternary | a folded `constant 33` typed `int` | the same ref_obj where the base keeps such a ternary (K k01 `($clog2(W) == 6) ? a : '0`, base) |
| r11u22 grid/d18 `(P == PNone) ? 32'd5 : {24'd0, a[s +: 8]}` | `constant 8` (the part-select width) without a parent inside the orphan | the same constant parented at the indexed_part_select | the same parentless width on the base (K k02 signal arm, K k03 626's own literal-condition cell, STRICT_EQUAL on base) |

Both objects sit inside the ORPHANED ternary, which the strict comparator does not descend into from the design;
both are the base emitter's own output for the same expression (rows K k01-k06, base = patched bytes there).
Golden holds the orphan too (its elaborated clone, parameters folded). Named residue of the emitter, not of law 2.

## 2. Law 2: why the clone (item 3)

The implementer's text ("the orphan clone is never reached by any walk and is collected at the save") is wrong:
golden's installed arm keeps `vpiParent` = the original ternary operation (gen-scope cont_assign at the same
span), the UhdmListener walk follows `vpiParent`, so golden's database keeps that ternary and its subtree, and so
does ours (the `unreach` tool lists no unreached object in any of the 74 cell-views, golden or ours). Without the
clone the arm's parent would be the cont_assign: the object set would lack golden's ternary and `--parent 2`
would read the arm's parent kind wrong. That is why the law writes the clone; the comment in the source and 626's
rewritten CLAUSES line are corrected.

Grid N (held-out, both views): the condition a parameter (n01), a literal twin (n02, base-equal, unchanged), an enum
localparam (n03), a package parameter (n04), an expression of two parameters (n06), an unsized arm (n07), a hex arm
(n11), the false branch (n13), a nested conditional (n10), two instances with different overrides (n14): all convert
CMP_FAIL to STRICT_EQUAL in both views. Unchanged (base bytes, law does not fire, residues of 626's site): a genvar
condition (n05), a generate-for over a parameter condition (n15), an interface (n16), a parameter arm (n08), a
signed arm (n12, 626's abstention). Object keys: no FLAG on any N cell. The two abstentions (signed arm n12,
genvar condition n05 with n15) are written as A lines of law 2 in this directory's CLAUSES.

Held-out evidence from pass 780's independent copy of the same lift (read only, its tree, not copied): its eight
cells T t01-t08 on base and verified, both views: t01 t03 t05 t06 t07 convert to STRICT_EQUAL, t02 (literal
condition) base-equal and unchanged, t04 (signed arm) and t08 (genvar condition) unchanged CMP_FAIL: the same
boundaries as n12 and n05 here. Of the cells 780 saw move without converting, r11v22 adv/v03 reads STRICT_EQUAL in
both views on the verified build (one of the 37), as do r11u137 hb08 and r11u146 hp/g7.

The unpredicted conversions r11u433 GR/gr13 and v11u433 VW/vw18: STRICT_EQUAL both views, both law 2 (its switch
alone returns the base bytes). gr13: golden's keys exactly (86/86). vw18: no key beyond golden's; one golden key
missing, the `int_typespec` of the folded `W` inside golden's orphaned ternary (ours keeps the reference: residue 3).

## 3. Law 1 (item 2)

Held-out grid M (`localparam q_t QP = '{u: 8'h05, v: 8'd9}`, member `v` read; names unlike the implementer's):
typed and converted, both views: decimal m01, binary m02, hex m25, concatenation m06, bit-select m07, cast m09, an
unnamed block m12, a case block m13, a net initializer m16, a kid's default m26, `$clog2` m30 m34; the abstention
holds for a whole read in another block (m20) and in the same block (m22, both equal with the law on or off); a whole
read at MODULE level does not abstain and golden types (m21, converts only with the law). Signed member m03: equal
on and off. Residues (patched no worse by keys, base equally wrong): x digits m04 (default view), a nested member
`QP.n.v` m05 (624's nested-read abstention), a three-iteration generate-for m10 and a nested block m11 (column
order; elaborated view of m11 converts), a block localparam holder m15 (bytes unchanged), a package parameter m17,
an imported one m18 (fullname of an older typing, unchanged by the law), an instance override m19 m27 (golden
types both instances' operands: the default's in `work@top.l1`, the override's in `work@top.l2`; the law types the
same count as golden, the cells stay CMP_FAIL on other objects), an arm that reads the member m28.

The break: under `$bits(QP.v)` (m08, a kid m33) the law typed the operand; golden leaves it bare (with
`R11U778_GENSIZEDREAD_OFF` alone m08 and m33 read STRICT_EQUAL). Measured per function (golden's typed member
constants, base, rebased): `$bits` 0/0/1, `$high` 0/0/1, `$left` 0/0/1, `$right` 0/0/1, `$low` 0/0/1, `$increment`
0/0/1, `$dimensions` 0/0/1, `$unpacked_dimensions` 0/0/1, `$typename` 0/0/1, `$size` 1/0/1, `$clog2` 1/0/1. Four
of these (m40 m41 m44 m45) read STRICT_EQUAL on the BASE and CMP_FAIL on rebased: regressions no gate row had.
The same rule holds for 624's unsized operand (m29 `$bits`, base typed, golden bare).

### § genScopeConstReadTypeQuery778v (`R11V778_TYPEQUERY_OFF`, src/ModuleEmit.cpp, 624's scan)

A member read only as the argument of `$bits`, `$typename`, `$left`, `$right`, `$low`, `$high`, `$increment`,
`$dimensions` or `$unpacked_dimensions` is not collected as a read (sized or unsized). Pairs: Q/m08 `$bits` bare
against Q/m34 `$clog2` typed (one token apart); Q/m29 against Q/m35, unsized; `$size` stays a read (M/m36 typed
in golden, against m08). Guarded by `lawFixOn(778, ...)`: `R11U778_OFF=1` or `R11V778_OFF=1` turns it off.
Verified: m08 m29 m33 convert; m40 m41 m44 m45 back to the base's bytes and STRICT_EQUAL.

## 4. Law 3 (item 4)

Held-out grid T (`keyer::pick()` into `st.slot[...]`): converts in both views: `$unit` class t01, a call with an
argument t11, a parameterized class's default specialization `keyer#()::pick()` t12, an `initial` in a module t16,
a method of the derived class called through it t17, the class declared after its use t18, the base class
named directly beside a derived one t21. Keep the render, base-equal and unchanged: package wildcard import t14,
named import t15, package-qualified t20, an index inside an operation t04, a part-select t05. STRICT_NOTEQUAL
fullname on a typedef'd struct member's ref_typespec (older, not this law): a struct variable in an always block
t06, a continuous assignment t07, a port connection t10 (all three converted from CMP_FAIL by the law's name).
Residues (base bytes, another render site, base equally wrong): a two-dimensional select's second index t03
(golden `st.slot[0]`, ours `st.slot[0][keyer::pick()]`), a hierarchical reference through an interface port t08
and an instance t09 in a continuous assignment (golden `i.slot`, `u.slot`; ours `[keyer::pick()]`). A generic class
without `#()` (`keyer::pick()`) is rejected by slang (illegal outside the class): not a cell.

The gap: t02 `subkeyer::pick()` with `subkeyer extends keyer`, both in `$unit`: golden `st.slot`, the law kept
`st.slot[subkeyer::pick]` (the method's class is `keyer`, the first segment `subkeyer`). And t19, `subkeyer extends
kp::keyer`: golden drops too, though the method's class is a package class.

### § scopedCallIdxUnitPrefixClass778v (`R11V778_UNITPREFIX_OFF`, src/ExprEmit.cpp, the law's predicate)

The first segment is the boundary: when it names a class declared in a compilation unit whose base chain holds the
called method's class, the index drops. Pairs: T/t02 (drops) against T/t22, the same call through `typedef subkeyer
sk_t` (keeps `[sk_t::pick]`); T/t19 (drops) against T/t20 `kp::keyer::pick()` (keeps `[kp::pick]`). 314's README
paragraph is extended with this.

## 5. The master's y01 and y02 (item 6)

y01 (sized struct members in generate-block localparams, a unary, an addition, a conditional, a whole read, a
generate-for over the genvar, two instances): base bytes = patched bytes in both views; no law fires (every read
is a generate-block LOCALPARAM's value, which 624's scan and law 1 do not collect: the residue "block localparam
holder", m15). Golden types 21 member constants, base and patched 13. y02 (class-scope calls as hierarchical
select indexes): base = patched bytes both views. Golden: `b.d` (interface port, `$unit` class), `u0.b.d`
(instance path, call with argument), `b0.d[pc::idx]` (imported package class), `b0.d[alias_t::idx]` (alias); ours
on the base and patched: `b.d[cfg::idx()]`, `u0.b.d[cfg::width(2)]`, `b0.d[pc::idx()]`, `b0.d[alias_t::idx()]`.
Every path of y02 is a continuous assignment's hierarchical reference, which the base renders at another site
(with the parentheses); neither 314's render nor law 3 reaches it: the residue t08/t09, named for the next pass.

## 6. Switch-off identity and neighbours (items 2, 5, 7)

Neighbour run: every case directory under tests/probe and tools/probe of passes 22 (r11u, r11v), 137, 146, 217,
287, 312, 314, 433, 498, 530, 537, 570, 583, 624, 626 and 683 (implementers and verifiers) plus both 778
directories, 4284 cells, both views, five databases a cell-view: base, verified, verified with `R11U778_OFF=1
R11V778_OFF=1`, rebased (the implementer's build), verified with `R11V778_OFF=1`.

- Every switch of the pass off = the base's bytes: 4284 of 4284 cells, both views (8568 cell-views).
- Only the verifier's switches off = the implementer's bytes: 4284 of 4284, both views.
- Exit status: identical for all five binaries on every cell; 0 everywhere except cells slang rejects (status 3 or
  4 on every binary, the base's included).
- Bytes moved (base against verified): 133 cells, of which those that run (exit 0) and lie outside the 778
  directories: 48 = the 37 conversions + 11. Each of the 11 read against golden, both views, by keys:

| cell | default | elab | keys (golden/base/verified total; beyond golden base/verified) |
|---|---|---|---|
| v11u314 VS/vs18_inherited_static | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | 40/40/40; 3/0 (§ scopedCallIdxUnitPrefixClass778v: `derived::sget()` of an inherited method; a gate conversion the implementer did not have) |
| r11u626 V/w32_dec8_pcond | -> STRICT_EQUAL | -> STRICT_EQUAL | toward, 1/0 |
| r11u626 V/w32_genfor | CMP_FAIL both | -> STRICT_EQUAL | toward, 1/0 |
| v11u626 B b08 b10 bp02 bp09 | -> STRICT_EQUAL | -> STRICT_EQUAL | toward, 1-2/0 |
| r11v22 adv/v05 | CMP_FAIL both | CMP_FAIL both | golden's keys missing 12 -> 6 (default), 16 -> 6 (elab); beyond 1/1 |
| v11u624 G/g03, G/g09, landing/q03 | CMP_FAIL both | dump equal to the base's, bytes reordered | missing 2 -> 1, beyond 5/5 |

  No cell further from golden, no key above golden's and the base's count, no new unreached object.
- `--parent 3` on every moved cell that `uhdm-cmp` reads equal on the base (g09 elab, m04 m10 m16 m28 elab): the
  count of objects whose parent differs from golden's does not rise (0/0, 3/3, 1/1, 0/0).
- The two landed clause lines: 624's rewritten line names b17 and b18 (both exist; b18's whole read is the
  shared-operand side, G g01/g17 of r11u778 the typed one); 626's names w32_dec8_pcond and w32_dec8_lcond (exist;
  pcond now STRICT_EQUAL both views). 314's README paragraph is true to the cells (S s01 s05 s06 s08 s09 drop, s02
  s03 s04 s07 s10 keep, SC sc01 converts) and is extended with the verifier's widening.

## 7. Gate

Prediction (written before the gate): probe stage `regressions=0`, conversions = the implementer's 37 plus
v11u314 VS/vs18_inherited_static (38), fresh rows = the implementer's 24 cases and this verifier's 30 under
tests/probe/v11u778repro (all STRICT_EQUAL in both views on the verified build); surelog, uhdm2rtlil and sv-tests
stages: `regressions=0 conversions=0 changes=0`. Content scan against the control of the head: the 38
conversions and the 54 fresh rows, nothing else (plus the known r11u123canon t07 and sv-tests tnoc noise).

Gate on the verified build (stages probe, surelog, uhdm2rtlil, svtests), exit 0:

- probe: `regressions=0 conversions=38 changes=0 only-fresh=55 only-committed=0`. The 38 conversions are exactly
  the predicted ones (the implementer's 37 and v11u314 VS/vs18_inherited_static). The 55 fresh rows are the
  implementer's 24 and this verifier's 31 cases (the prediction said 30: a miscount of the same set; every fresh row
  is a 778 case and reads EQUAL).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- svtests: `regressions=0 conversions=0 changes=0` (BOTH_REJECT=330 DIFFERENT=25 EQUAL=1931 SLANG_ONLY=1
  STRICT_NOTEQUAL=3 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 of 2346).

Content scan against the control of the head (strict comparator built against UHDM v1.96): 60966 pairs, 60871
STRICT_EQUAL; content moved 93 = the 38 conversions (control NOT_EQUAL to the sweep), the 55 fresh rows (ONLY_SWEEP)
and the two known RAW_STRICT_EQUAL rows (r11u123canon t07, sv-tests tnoc). No suite row, no sv-tests row, no UVM
row and no open probe row moved; no uhdm2rtlil row's bytes moved (no downstream verdict can move).

## 8. Residues, ranked

1. Hierarchical references in a continuous assignment (interface port, instance path) indexed by a class-scope
   call: rendered `[C::m()]` at another site (T t08 t09, y02): golden drops for a `$unit` class and writes `[C::m]`
   otherwise. Several open cells of y02's kind.
2. Generate-block localparam holders of a member read (M m15, y01): golden types the member operand; not collected.
3. The orphaned ternary's interior is the base emitter's (K k01 k02 k05 k06; d18 and v10 among the conversions):
   a `$clog2(P)` / `$bits(S.m)` / `$size(S.m)` argument stays a reference where golden's elaborated clone folds it,
   a part-select width stays parentless, a cast's int_typespec stays parentless.
4. `$high` `$left` `$right` `$low` of a member in a constant condition (M m31 m37 m38 m39): golden keeps the
   ternary (Surelog does not reduce them on a member); law 22's fence counts them reducible: the base mints an INT
   constant, law 2 installs the arm (golden's own operand object). Both wrong; no object neither golden nor the
   base holds.
5. Law 2 at 626's site only: a genvar condition (N n05), a generate-for (n15), an interface (n16) keep the ternary
   where golden installs the arm.
6. Second index of a multi-dimensional select (T t03).

Surelog bugs: none found.

Note: the source comment of § genScopeConstReadTypeQuery778v names its cells as `cases M m08 m34 m29 m35 ...`;
the equal ones stand under tests/probe/v11u778repro/cases/Q (moved after the build; the comment was left as built
so that the verified binary is the tree's build). The README was edited after the gate (the gate's numbers only);
the law index was regenerated after that edit.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head; the verified patch was
applied on the head plus pass 777 (verified beside it; its three
sources are not this pass's two): no conflict, the line counts
equal the patch's and each of the five changed files equals the
verifier's tree. On the landing binary that holds both passes,
against the landing binary of the head plus pass 777, both modes,
every run of our binary exits 0:

- The 55 equal cases of this pass (24 of the implementer, 31 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`: the
  bytes of the head in both modes; no law of the pass fires on
  them, as the verifier found. z01 (a package struct, a struct
  parameter and a struct localparam read in generate-if blocks
  inside a conditional, a unary and an addition, read whole in
  the other branch, in a generate-for; two instances, one
  overridden) holds every member read in a generate block's
  LOCALPARAM, a holder the first law does not collect: golden
  types 21 member constants, ours 13. z02 (class-scope calls as
  select indexes of paths through an interface port and an
  instance, in continuous assignments) is another render site:
  golden drops the index for the `$unit` class, ours writes it
  with the call's parentheses. Both are the residues the verifier
  ranks first and second.
- 87 further held-out cells of passes 745 to 777 and seven pair
  cells of pass 750: the control's bytes in both modes. No cell
  holds an object neither golden nor the head has.

### The landing gate

One full gate for passes 777 and 778 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: 38 probe cases from
NOT_EQUAL to EQUAL and its 55 cases fresh and EQUAL; no row of
the Surelog, uhdm2rtlil, downstream and sv-tests stages moves by
this pass (the three sv-tests rows that change their detail are
pass 777's). Content scan against the head's sweep: beside both
passes' cases and these 38 conversions, content moved in the 21
open UVM rows of sv-tests (pass 777); nowhere else.
