# Pass 813, verifier (v11u813repro)

Base: 9f7b505a28 (passes 809 and 810 in it; the implementer wrote the pass
on b224c34f5b, the master moved it with `git apply -3`).  Pins slang v12.3,
Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.  Direction in every diff: LHS,
`<`, golden = Surelog; RHS, `>` = ours.  Every cell in both views (parse:
`--single-unit --nobuiltin`; elaborated: `--elabuhdm`), our binary's exit
status read on every run (no run of the base, the moved patch or the
verified binary exits otherwise than the others; slang rejects the same 14
cells on all three).

## Verdict

- § implicitEnumPatSubstCompiled813: ACCEPT-WITH-FIX.  Fix
  § implicitEnumLiteralInit813v (`R11V813_LITINIT_OFF`): the law wrote the
  stored enum_const copy (source text as decompile, INT form) for a member
  whose value is written as an expression, another member or a parameter,
  where golden writes the value (grid W).  Such a member now abstains.
- § fwdPkgReadByCompileOrder813: ACCEPT-WITH-FIX.  Fixes
  § fwdPkgCycle401Abstain813v (`R11V813_CYCLE401_OFF`): the 401 clause's
  compiled-after side had no clean cell (every one carries EL0514), it now
  keeps the declaration order's decision; § fwdPkgReadDeclPkg813v
  (`R11V813_DECLPKG_OFF`): the 401 decision of an importer's copy read the
  importer's order, now the declaring package's (L/l_whole_enum_qual_daca
  moved three keys away from golden before the fix).
- Residue held over for the master: the substituted constant of the
  elaborated listing stands without a parent in 92 cell-views where golden
  parents it at the pattern operation (below, "Parents").

## Reproduction (item 1)

| what | golden / base / moved patch / verified |
|---|---|
| FuncStructVal default | NOT_EQUAL / NOT_EQUAL stage1 / STRICT_EQUAL 21152 / STRICT_EQUAL 21152 (bytes of the moved patch) |
| FuncStructVal testflags | NOT_EQUAL / NOT_EQUAL stage1 / STRICT_EQUAL 41662 / STRICT_EQUAL 41662 (bytes of the moved patch) |
| FuncStructVal, `R11U813_IMPLENUM_OFF` or `R11U813_FWDORDER_OFF` alone | uhdm-cmp not equal in both modes (both laws needed) |
| FuncStructVal, `R11U813_OFF=1` / `R11V813_OFF=1` | the base's bytes / the moved patch's bytes, both modes |
| 17 cases of tests/probe/r11u813repro | 15 CMP_FAIL to STRICT_EQUAL, a14 and w01 equal on both, both views |
| tools/probe/r11u813repro c04 | STRICT_EQUAL on the moved patch, the base's bytes on the verified binary (EL0514 cell, § fwdPkgCycle401Abstain813v) |
| the implementer's 14 probe conversions and 3 changes | reproduced on the verified binary (cell runner, both views) |

Switch identity on 281 cells (the 96 cells the moved patch changes, my 145
residue cells and 40 cases), both views: `R11U813_OFF=1` gives the base's
bytes on 562 of 562 cell-views; `R11V813_OFF=1` gives the moved patch's
bytes on 562 of 562.

## Neighbours (item 5)

Search by tokens: every `dut.sv` under tests/probe and tools/probe whose
source (comments stripped) declares two or more packages of which one body
names another as `<name>::` (an import is written that way too), 6074 cells,
joined with every cell of the probe directories of passes 227, 401, 218dec,
232, 454, 465, 542, 730, 775, 808 and their verifiers: 7091 cells, 14182
cell-views, base against the moved patch byte for byte.  192 cell-views (96
cells) differ, 28 have no database on either binary, exit statuses equal
everywhere.  26 of the 96 are the pass's own, 70 neighbours (r11u218dec,
r11u227, v11u227, r11u232, v11u232, r11u233verify, r11u401, r11u730,
v11u730, v11u808, r11v11u9).  On the verified binary 188 of the 192 still
differ (c04, c08 return to the base's bytes).

The 70 neighbours, both views, against golden (`idlist23` keys, with and
without the parent): 23 per view go to STRICT_EQUAL, 47 stay not equal;
no key lost, no key above both golden's and the base's count without the
parent, no cell farther from golden by keys or dump lines.  With the parent
44 cell-views per view carry one key above: the parentless substituted
constant (r11u227 FW 16, v11u227 BF 17, v11u232 LX 6, r11u232 OL 4,
r11v11u9 b1 1; below).  The three changed cases (r11u227 fw18 type,
v11u227 bf33 type, v11u232 lx04 file) differ from golden in a typespec
binding and a file field the law does not write; their law object equals
golden's.

The cases of passes 811, 812 and 814 (their worktrees, read only: 457
cells, 914 cell-views): the verified binary writes the base's bytes on 910,
4 have no database on either.

## Attack grid (items 2 to 4)

185 cells (cases/E, W, M, R, O, P, I, L, files/F1), both views, base against
the verified binary against golden.  Axes and what golden writes:

- E, enum base (none, int, int unsigned, integer, byte, bit, bit [1:0],
  logic, logic [1:0], a typedef'd base), each in both declaration orders:
  golden substitutes in every one; the stored size follows the base (64
  for no base, 32 for int, 2 for logic [1:0] ...).  The law fires on the
  unwritten base only and converts both orders; the typedef'd base and
  `int unsigned` differ on the base already in the enum_const itself
  (size 64 against 2, UINT against INT: other cause, base bytes).
- W, value of the read member (unwritten, after a written one, after a
  negative one, `= 5`, `= 32'd5`, `= 'h5`, `= 2+3`, `= K0 + 1`, `= KP`),
  implicit and int base, both orders.  Golden's substituted constant:
  unwritten INT:1 size 64 "1"; `32'd5` INT:5 size 32 "5"; `= 5` UINT:5
  size 64 "5" in both listings; `2+3` UINT:5 size 64 "5"; `K0 + 1` UINT:3
  size 64 "3"; `KP` UINT:6 size 32 "6"; `'h5` HEX:5 size -1 "'h5".  The
  moved patch wrote "2 + 3", "K0 + 1" with INT:3, "KP" with INT:6 size 64:
  fixed by § implicitEnumLiteralInit813v (base bytes there, the 227 span
  only).  `= 5`: the elaborated listing's copy is size 32 (golden 64), as
  the base writes for `enum int` (w_dec_int): residue.  `'h5`: the base's
  keyed arm keeps the reference for every base form: other cause.
- M, member form: keyed, positional, nested pattern, two parameters, a
  `parameter`, int member read from the enum, wildcard import (all
  converted, both orders); `default:` key and type key (abstain; the
  `default:` cell moves a span only, toward golden); cast, `?:` with a
  literal and a parameter condition, explicit import (`import eq::K1`), a
  packed array of the enum (toward golden, not equal: other causes); an
  unpacked array pattern (span only).  No index key in the grid.
- R, reader site: a function body, a function's localparam, a struct
  member default (law does not fire, base bytes); a module that imports,
  reads `rd::C` qualified (converted); a module parameter default, a
  generate-for of three iterations, a generate-if, an interface, a second
  package importing the reader (toward golden, not equal); a module's own
  pattern (abstains, m01).
- O, orders: three-package chains both ways, a type alias through a third
  package (converted), cycles of three in three declaration orders and a
  cycle through a function body (toward golden, not equal; the parent-free
  key above is the base's importer copies, as in c05, c07).
- I, importer copies of a whole initializer (importer first, middle,
  last; converted: golden folds the copies too) and of a pattern (the
  base's copy model, c05 shape).
- L (law 2), the read package declared before or after the reader and
  compiled before or after it (a cycle of two, of three), an enum member
  or a parameter, by `eq::` or an import, at four sites: a pattern member,
  a whole initializer, a function body, a typedef range.
- files/F1, two files in both file orders and both cycle orders.

Coverage, law 1: of the cells where golden substitutes an implicit-base
enum member in a package parameter's keyed or positional member written
inside the reader (unwritten or literal value), the verified binary
reproduces it in all (E none 2, W unw/after/sized 6, M 16, R modimp,
modqual 4, O via_mid_type, P 3, L 4 and the implementer's 15: converted
both views).

### Law 2, the table per site (golden)

| site, name | dbcb | dacb | dbca (cycle) | daca (cycle of three) |
|---|---|---|---|---|
| pattern member, enum (227) | constant | constant | ref_obj spanning `eq::` | ref_obj |
| pattern member, parameter | constant (qual parentless; import parented at the param_assign) | same | ref_obj `eq::N` | ref_obj |
| whole initializer, enum (401) | folds | folds | EL0514 | EL0514 |
| whole initializer, parameter | folds (equal on the base) | same | EL0514 | EL0514 |
| function body, typedef range | the law does not fire: base bytes in all 32 cells | | | |

dbcb: declared before and compiled before the reader; dacb: declared after,
compiled before; dbca: declared before, compiled after; daca: declared after,
compiled after.  The 401 clause: no clean cell exists on the compiled-after
side (L whole_*_dbca, _daca, r11u813 c03, c04, c08: all EL0514), so the
clause stands on a13 / a14 (golden folds in both declaration orders, the
base only in a14) and on I/i1, i2, i3 (importer copies); the compiled-after
side keeps the base's decision.  The 227 clause stands on c06 / c05 and on
L/l_pat_enum_qual_dbca (declared before, compiled after: golden spans
`eq::`, the verified binary too).

The parameter rows are the table of the brief's (f): a read of another
package's parameter in a package pattern member folds exactly when the
parameter's package is compiled before the reader, whatever the
declaration order; we write a bound ref_obj in the definition listing
(qualified) or the base's import copies (import).  Not taken here: another
site (the member's ParamEmit / ExprEmit road for parameters).  The master's
y01 and y02 hold it: golden / base / verified differ only by the span of
three references (`cfg_c::BASE`, `cfg_b::EN`, `low_cfg::LV`, now golden's
span), keys unchanged, no key above.

### Compile rank (item 4)

`pkgCompileRank813` is the order of pass 808's package list.  Golden's
elaborated package list against the order the objects inside show (the
side of an EL0514, the fold or the unresolved read): the same in every cell
read: two-package cycles (c01..c08, L dbca), three-package cycles (O cyc3_a,
b, c; L daca), a cycle through a function body (O cyc_fn, cyc_fn_b), import
only (c05, c06), `::` only (a13), two files in both file orders and both
cycle orders (files/F1: rd.sv eq.sv and eq.sv rd.sv convert in both views;
rd.sv cyc.sv toward golden; cyc.sv rd.sv EL0514, base bytes), both views
and FuncStructVal's two modes.  No cell where the two orders differ.  A
`$unit` item read by a package: slang rejects it (LRM 26.3), no cell.

## Parents (item 2 (d))

Definition listing: golden's substituted constant has no parent, ours
neither.  Elaborated listing: golden parents it at the pattern operation in
92 cell-views where ours has none (FuncStructVal both modes; r11u227 FW,
v11u227 BF, v11u232 LX, r11u232 OL, r11v11u9 b1: 44 cells per view; P/p6).
Golden parents it there only when the parameter is read from another scope
during elaboration (a module reading `P.y` in fw01, a function call on the
parameter in p6 and FuncStructVal; not in a15 or the module parameter
default of R/r_modpar), and then parents every member constant of the
pattern, the literal siblings (fw01 `y: 1` at 6:10, FuncStructVal 105:25)
and a written-base enum member (P/p7: the base binary leaves it
parentless) alike.  The base writes all of them parentless: the substituted
constant follows the base's model of its siblings.  I did not give it a
parent: the rule (when golden's elaboration reparents a package pattern) is
a rule of every member and of the base's written-base substitution, not of
this law.  Pair p6 / p7.

## Residues

- Elaborated-listing parent of package pattern member constants (above).
- `= 5` (unsized literal) value: size 32 in the elaborated listing (golden
  64), the base's form for `enum int` too.
- Expression, member and parameter values (W w_expr, w_mem, w_par): golden
  substitutes the value's decimal text; abstains (base bytes, span only).
- Cross-package parameter read in a pattern member (L pat_param, y01,
  y02, the implementer's V v01 v02 and r11u227 fw02 fw20): the table above.
- The base's importer copies (c05, c07, O cyc3_a, cyc3_c, I/i4): golden
  writes none (c05 shape) or parents them at the tagged_pattern.
- Cast, `?:`, explicit import, packed array of the enum, module parameter
  default, generate, interface, importer package: toward golden, other
  causes behind.
- `enum int unsigned`, a typedef'd enum base: the enum_const itself.

## Surelog bugs

None confirmed.  Every whole-initializer read of a package compiled later
in a cycle is EL0514 (`Undefined variable: eq::K1`); the LRM (26.3) does
not order package elaboration inside a cycle, so it is not decidable.

## Gate prediction (written before the gate)

- probe: regressions=0; conversions: r11u218dec FW f04; r11u227 FW fw01
  fw05 fw06 fw13 fw14 fw15 fw22; r11u232 OL ol12; r11u401 PE pe12 pe13;
  v11u232 LX lx00 lx01 lx03 (14); changes NOT_EQUAL to STRICT_NOTEQUAL:
  r11u227 fw18, v11u227 bf33, v11u232 lx04; fresh: 17 r11u813 and 40
  v11u813 cases, all EQUAL.
- surelog: FuncStructVal default and testflags CMP_NOTEQUAL to EQUAL; no
  other row.
- uhdm2rtlil, svtests: no verdict change.

## Gate

One gate on the verified binary (stages probe, surelog, uhdm2rtlil,
svtests), exit 0, every mover as predicted:

- probe: regressions=0 conversions=14 changes=3 only-fresh=57
  only-committed=0 (the 14 and 3 above; fresh: 17 r11u813 and 40 v11u813
  cases, all EQUAL).
- surelog: regressions=0 conversions=2 changes=0 (FuncStructVal default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL).
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0 (BOTH_REJECT=330
  DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48
  TIMEOUT=1 of 2346).

Content scan of the gate against the base's control sweep (base810,
`--canon-fullname 2`): 71128 pairs differ in bytes, 71042 STRICT_EQUAL,
84 moved: 57 ONLY_SWEEP (the 57 fresh cases), 2 RAW_STRICT_EQUAL (sv-tests
tnoc and one probe pair: known), 27 NOT_EQUAL:

| row | reading |
|---|---|
| FuncStructVal default, testflags; 14 probe conversions; r11u227 fw18, v11u227 bf33, v11u232 lx04 | gate movers |
| r11u123canon t07 | noise: base and verified binary write the same bytes run alone twice (md5 equal); the comparator's canon walk overflows |
| v11u227 BF bf02, bf03, bf20, bf21, bf23, bf25, bf26 (open) | toward golden: the member's unbound ref_obj becomes golden's constant (2 keys toward), no key lost, none above golden's and the base's count without the parent; dump lines to golden 170/174/148/180/180/164/180 -> 154/158/132/164/164/148/164; with the parent the elaborated copy stands parentless (Parents) |
| v11u232 LX lx02 (open) | toward golden: 5 keys toward, none lost, none above without the parent; dump lines 4325 -> 4261 (parse), 11438 -> 11374 (elaborated) |

No uhdm2rtlil row and no sv-tests row moved in content (tnoc aside): no
downstream verdict can move.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 807, 812 and 811
landed (the merged sources hold exactly the verifier's change:
src/law/LawState.h keeps pass 811's section and this pass's; every other
file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: that head's build.

- The pass's own 228 single-file cells (the 57 gate cases of both
  directories and 171 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 57 gate cases
  STRICT_EQUAL in every view (55 own cells from not equal). 111 cells
  move; by differing dump lines every one is nearer to golden.
- One residue cell, r11u813repro C c07 (a two-package cycle: package a
  reads `b::E1` as a whole initializer, package b imports a), counts more
  lines as a multiset than on the base (96 to 102) and fewer by the
  ordered difference (122 to 106): golden's own objects are all there now
  (lines only golden holds: 15 to 2), and the surplus is the base's copy
  of the parameter in the importing package, which golden does not write
  and which now carries the folded constant too (the residue "the base's
  importer copies" above).
- 164 held-out cells of earlier landings and of this one, parse and
  elaborated view: 162 keep the base's bytes. `landing/z01` (three
  packages against their dependency order, reading parameters in a sum, a
  keyed pattern, a range, enum values and a function) and `landing/z02`
  (a chain of three packages against their order with imports, a struct
  sized by two packages and two instances) move in the span of three
  references and stay not equal with the same count of differing lines:
  golden holds no reference there, it folds the read of another package's
  parameter in a pattern member (the residue named above), so the span of
  ours is neither nearer nor further. Two older held-out cells
  have no golden in the elaborated view (Surelog v2.3 dies of a
  segmentation fault on them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost that the base holds. 9 own residue cells hold a key
  above golden's and the base's count, each named above: C c05, I i4,
  O cyc3_a and cyc3_c, P p6, R r_modpar_bwd and r_modpar_fwd, the
  substituted constant without a parent where golden parents it at the
  pattern operation or writes no importer copy; C c07, the folded
  constant in the importer copy; C c03, a cell Surelog reports EL0514
  on, which is no evidence.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=14 changes=3 only-fresh=57 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: FuncStructVal in both modes and the 14 probe cases
named in the gate section above. The three changes (r11u227repro FW
fw18, v11u227repro BF bf33, v11u232repro LX lx04) go from NOT_EQUAL to
STRICT_NOTEQUAL. The 57 fresh probe cases read EQUAL.

Content scan against the head's control sweep: content moved in 84
pairs: the 57 fresh cases, the 14 conversions, the 3 changes,
FuncStructVal in both modes and 8 open probe cases, each nearer to
golden as line multisets on both sides (lines only golden holds / lines
only ours holds, before and after):

    v11u227repro BF bf02   51 / 53    44 / 46
    v11u227repro BF bf03   47 / 61    41 / 55
    v11u227repro BF bf20   48 / 40    39 / 31
    v11u227repro BF bf21   53 / 61    46 / 54
    v11u227repro BF bf23   51 / 63    44 / 56
    v11u227repro BF bf25   48 / 56    39 / 47
    v11u227repro BF bf26   53 / 61    46 / 54
    v11u232repro LX lx02   3641 / 480 3590 / 471

No other row moved.
