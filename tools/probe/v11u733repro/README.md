# Pass 733, verifier (v11u733): § unpTdParamNamedClone733, § unvaluedTableSelKeeps733, § tableCallArgBare733, § multiDimTdRetTwin733

Base dfb763931 (Surelog and UHDM v1.96).  Implementer: tools/probe/r11u733repro.
Cells are run by the campaign's cell runner in both modes (`-parse` / ours
default; `-elabuhdm` / `--elabuhdm`), judged by the object lists (kind, name,
line, parent kind) of golden, the base and the patched binary and by the
order-free distance of the dumps (multiset of lines, ids normalised).

## Verdict per law

| Law | Verdict |
|---|---|
| § unpTdParamNamedClone733 | ACCEPT-WITH-FIX (§ unpTdCloneShape733v) |
| § unvaluedTableSelKeeps733 | ACCEPT-WITH-FIX (§ keptSelIdxParent733v) |
| § tableCallArgBare733 | ACCEPT |
| § multiDimTdRetTwin733 | ACCEPT-WITH-FIX (§ unpTdCloneShape733v) |

## The target row

uhdm2rtlil func_unpacked_table_param, both modes, verified binary:
STRICT_NOTEQUAL `line` (CMP_NOTEQUAL on the base).  The strict comparator
lists two objects, both the same field: the int_typespec the constant `0` of
the second `for (int unsigned i = 0; ...)` of get_permutations (line 22) is
stamped with (golden the first loop's, 19:12; ours its own, 22:12).  The
object lists of golden and ours are identical (748 / 664 keys); the
order-free dump distance is 2 (that one line).  The loop of get_idx (the
second function) is stamped with its own typespec in golden and ours.  The
`_weaklyReferenced` tail of the dump is in another order, not other content.
That field is pass 729's forInitStampFirstOfName729: its round-one hunks
(a per-subroutine map, first for-init typespec by name) applied alone on top
of the implementer's tree (a scratch binary, reverted by exact reverse
edits) give CMP_EQUAL / STRICT_EQUAL in both modes on this row.  The row's
bytes are identical on the implementer's binary and on the verified one.

## The verifier's fixes

### § unpTdCloneShape733v (R11V733_CLONESHAPE_OFF)

src/ParamEmit.cpp (`unpTdCloneShape733v`, read by `unpTdParamAlias733`) and
src/TaskFuncEmit.cpp (the return twin).  The clone law and the twin law
build the typedef's listing again; that is golden's object only where the
typedef is written with its own dimensions over a keyword element, each
dimension a literal or a simple name (or a range of two literals):

- alias of a typedef (`typedef tab_t alias_t`): golden types the parameter
  by the alias's listing, no clone (x03 / x04, x01 / x02).  The law wrote
  `array_typespec 'alias_t' ^parameter` (golden 0, base 0, ours 1) and two
  more copies under ref_typespecs (master's h03 B).
- typedef-name or enum element (`typedef b_t t_t [3]`, `typedef enum ...
  t_t [3]`): golden types the parameter by the listing (w17 / w12, w14); the
  law wrote 13 keys above golden and base (w12).  The twin law over such an
  element wrote keys above both (t02, t03; pair t05 / t02).
- a size or bound written as an expression (`[N+1][W*2]`, `[W+0]`,
  `[0:N-1]`): golden's clones keep the expression (an operation over a
  ref_obj); the listing builder folds it to a constant at the expression
  (the base's listing does the same, one object), so every clone copied the
  fold: `constant 10:32 / 10:37 ^operation` golden 0, base 3 / 2, ours 6 / 6
  (master's h03 D).  Now abstained: x16, x13, x07, x08, x11, x19 read the
  base's bytes.

### § keptSelIdxParent733v (R11V733_IDXPARENT_OFF)

src/ModuleEmit.cpp, after the generate-scope continuous assignment's right
side is set.  A select kept by § unvaluedTableSelKeeps733 inside a generate
scope whose index reads a parameter (`T[NR-1][i]`, `T[Z][i]`) carried the
parameter's value clone parented at the param_assign (`constant 12:21
^param_assign`, golden 0, base 0, ours 4 per instance: grid I, Z z02 z04);
golden parents it at the operation or the select.  The fix re-parents it.
The base writes the same wrong parent for a wire's select (Z z01, `w[NR-1][i]`,
unchanged by the pass): not this pass's.

## The master's items

1. Row: see above.  With 729's law beside this pass: CMP_EQUAL / STRICT_EQUAL,
   both modes (scratch binary, not delivered).
2. h01: the `constant '' 0:0 ^operation` key 57 / 14 / 58 is the b3_t
   listing's synthetic `1` of the literal size `[2]` (5:22 in Y): golden
   leaves it unparented, the base and ours parent it at the operation
   (item 7); every split cell Y y01..y13 reads golden +1 on that key and
   golden -1 on the unparented key, the base the same object.  No object of
   the pass.  First divergences of h01 by pair against the row's form
   (grid Y, a literal actual in a generate-for, y02 STRICT_EQUAL):
   `3 + 4` actual (y03) equal; localparam actual (y04) STRICT_NOTEQUAL line,
   the abstention a14's (the actual's typespec); no argument (y05) equal;
   three-dimension byte table (y11, y12) equal; `logic [3:0]` element (y10)
   equal; the read in a sum or a cast (y08, y07, y01): golden keeps the
   select inside the operation, the law takes only a whole right side (A,
   named; base folded it too).  h01 numbers: 2343 -> 400 / 2721 -> 634,
   golden's objects missing 398 -> 78 / 421 -> 90, unchanged by the fixes.
3. h03: after § unpTdCloneShape733v no key is above golden and the base
   (was seven).  Default 2864 -> 2053, golden's missing 475 -> 341, beyond
   golden 102 -> 73; elaborated 2934 -> 2102, 476 -> 341, 111 -> 82.  Per
   form: alias (B) and expression dimensions (D) abstain; rng_t (C, `[0:N-1]`)
   abstains; vec_t, the module typedefs and the one-dimension row_t keep the
   clone; package (G) and `$unit` (H) typedefs abstain as before.
4. h02: grid I (one instance, two, NR and W overridden, SEED overridden,
   through a middle module, in `if (1)`): golden writes one clone and one
   kept call per instance, the overrides alike; the SEED override (no
   dimension) is on the law's side and reads as i01.  After the index fix
   every I cell is STRICT_NOTEQUAL `line` (the 729 loop stamp) except i03 /
   i07 (an override of a dimension parameter: CMP_FAIL, golden marks the
   param_assign overridden, the implementer's d04 abstention).  h02 itself
   reads its select through a cast (`8'(T[NR-1][i])`): the law does not take
   it.  The larger plain diff in default mode (2757 against 2396) is
   alignment: the object lists move toward golden (missing 370 -> 187,
   beyond 52 -> 31, order-free 2068 -> 969, no key above golden and base).
5. h04: grid F, one form per cell against the row's form f00: byname, two
   arguments, table argument (C = inc(A)), nested (D = inc(two(3,1))), named
   arguments all read as f00 (golden keeps the select: unvalued).  F
   (pattern) is valued in golden: the select folds, as ours.  G = A is
   unvalued in golden (it keeps the select), the law folds it (A, named,
   f06).  Every F cell shares one residue: golden's unparented clone of
   tab_t at `inc`'s formal (20:38), absent in base and ours.  f04's lost
   `ref_typespec ^constant` key is the base's typespec on A's literal actual
   26:28, which golden does not write either (key coincidence).
6. Shared cont_assign (grid S, generate-for of 1, 3, 11; module scope; two
   instances; always_comb): default mode, golden lists one cont_assign at the
   definition and the elaborated top module shares it (the base wrote a
   second one); in a child instance and in the elaborated mode golden and
   ours write one per instance.  Every S cell is STRICT_EQUAL both modes with
   the cont_assign keys equal to golden's per parent.
7. The listing's unparented `INT:1` (golden / base / patched): h01 13 / 12 /
   12, h02 23 / 23 / 23, h03 16 / 8 / 8, h04 4 / 4 / 4; the pass writes none
   more than the base.  Its source: TypeEmit.cpp, the size-form range parents
   the synthetic 1 unless the size is a name; golden leaves it unparented for
   a literal size too.  Not this pass's ground.
8. Neighbours (3441 case directories of passes 167, 196, 273, 406, 557, 572,
   620, 691, 698, 708, 709, 714, 719 to 728, implementer's and verifier's),
   base against the verified binary, both modes, bytes: one mover,
   tools/probe/r11u720repro/residue/row2/u01 (CMP_FAIL -> STRICT_EQUAL both
   modes, toward golden).  Four cells write no database on both binaries.
9. B pairs rerun on both binaries in both modes; b01 / b07 (package) and
   b01 / b10 (packed): golden writes a named clone on both sides, moved to A;
   b01 / a01 and a01 / c04 varied more than one property: replaced by V v01 /
   v02 and a01 / a03; e01 (own dimensions, golden unnamed) is a B pair with
   b01.
10. Switch-off identity: see below.

## Attack grids (scratch cases under tools/probe/v11u733repro/cases and tests/probe/v11u733repro/cases)

X typedef forms (alias, expression and range dimensions, 1 and 2 dimensions,
pattern and call values); Y the row's construct split from h01; I instances
and overrides; F function forms; S where the read stands; W where the
parameter stands (generate-if, generate-for, two parameters, unread, whole
read, read in a function, `parameter` keyword, signed element, three child
instances, enum and typedef-name elements); T return twins by element; V
value form; Z index forms.  What every cell shares: one source file, a
module typedef, `int` / `int unsigned` / logic keyword element unless the
cell varies it, values that fit the element.

## Residues (tools/probe/v11u733repro/cases)

- Y y01 y07 y08: a select inside a cast or an operation (golden keeps it).
- F f00..f08: golden's clone of the typedef at a function's table formal.
- F f06: a table copied from an unvalued table.
- I: the loop stamp of pass 729 (STRICT_NOTEQUAL line); i03 i07 the d04
  abstention.
- X x02 x04 x06 (alias), x07 x08 x11 x13 x16 x19 (expression dimensions),
  W w11 w12 w14 (typedef-name and enum elements), T t02 t03: abstentions of
  § unpTdCloneShape733v.  X x05 x09 x10 x12 x14 x17 x18 W w17 w09: a pattern
  table read into a narrower port (golden sizes the folded constant at the
  port, the base too).  W w13: an unused typedef of the element's shape
  makes the base point the element at that typedef.  W w01..w03: a
  parameter in a generate block.  Z z01: the base's parent of a substituted
  index of a wire select.
- T t02: Surelog folds a two-dimension call over a typedef-name element to
  `UINT:3`, vpiSize 48 (the last element written, not the array value).

## Switch-off identity (verified binary, 152 cells, both modes, bytes)

With R11U733_OFF and R11V733_OFF set the verified binary writes the
base's bytes on every cell, with R11V733_OFF alone the implementer's.
Each single switch moves only cells in which its law traces
(R11U733_UNPTDCLONE_OFF 112 cells, R11U733_TABLEARG_OFF 68,
R11U733_UNVALSEL_OFF 68, R11U733_RETTWIN406_OFF 80,
R11V733_CLONESHAPE_OFF 15, R11V733_IDXPARENT_OFF 10).

## Predicted movers of the gate (written before it ran)

- uhdm2rtlil func_unpacked_table_param default and testflags: CMP_NOTEQUAL
  -> STRICT_NOTEQUAL (line).
- probe: the 32 implementer's and 34 verifier's new cases (only-fresh), no
  other change.
- surelog, svtests: none.

## Gate and content scan

The verifier's gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`) on the verified binary: exit 0. probe: regressions=0,
only-fresh=66 (all EQUAL). surelog: regressions=0, no mover.
uhdm2rtlil: regressions=0, changes=2: func_unpacked_table_param in
the default mode and with the test's flags, CMP_NOTEQUAL to
STRICT_NOTEQUAL (`line`, two objects). svtests: regressions=0, no
mover. Content scan against the control sweep of the base: the 66
new cases and the row in both modes moved, nothing else.

## Slips

- A switch-identity script wrote 19 empty files into the worktree root
  (relative output paths); removed by literal path before anything else
  ran.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 731 and 730
(one conflict, in src/ModuleEmit.cpp: pass 730 added a block after
the condition this pass extends; both kept). The landing binary
against the head's binary, default mode and elaborated mode, on the
four held-out cells (`landing/`), the first B pair of every law (12
cells) and the suite row's source: every run exits 0, both tools
accept every cell in both modes, no cell is further from golden.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/h01_table_forms_and_reads | 2343 to 400 | 2721 to 634 |
| landing/h02_instances_and_overrides | 2068 to 969 | 2528 to 1377 |
| landing/h03_typedef_scopes_and_shapes | 2864 to 2053 | 2934 to 2102 |
| landing/h04_function_forms_and_values | 2230 to 243 | 2438 to 409 |
| the row (func_unpacked_table_param) | 1028 to 2, STRICT_NOTEQUAL line (was CMP_FAIL) | 1991 to 64, STRICT_NOTEQUAL line (was CMP_FAIL) |

None of the four held-out cells reads equal: each holds forms the
laws abstain on (a read inside a cast or a sum, a table copied from
a table, an alias, expression dimensions, a typedef-name element).
h03 holds no key above golden and the base after the verifier's
shape fix (it held seven on the implementer's binary). Of the 12 pair
cells 7 convert in each mode and one is equal before and after.

Named count: the size-form range constant `1` of a typedef listing
is parented at its operation where golden leaves it without a parent
(the base's listing builder; item 7 above). The clones this pass
writes copy that listing, so the key `constant ^operation` reads
above golden and `constant` without a parent below it by the same
number (h01: 58 against golden's 57; the first cells of three laws:
12 against 10 and 2 against 4). The comparators read those cells
STRICT_EQUAL; the total of such constants is golden's.

The suite row does not convert by this pass: the one field left is
the typespec stamped on the initial value of a function's second
for-loop variable of one name, which is the ground of pass 729 (in
flight). The verifier measured the row STRICT_EQUAL in both modes on
a scratch binary with that pass's loop-variable law beside this
patch.

The pass's own 151 cells (tests/ and tools/, both pass directories)
on the landing binary against the verified binary, both modes: all
151 give the verified binary's bytes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. No conversion. Changes: uhdm2rtlil
func_unpacked_table_param in the default mode and with the test's
flags, CMP_NOTEQUAL to STRICT_NOTEQUAL (`line`, two objects); its
downstream row goes from EQUIVALENT to IDENTICAL. The 66 new probe
cases read EQUAL. Content scan against the control sweep of the head:
content moved in that row (both modes) and nowhere else.
