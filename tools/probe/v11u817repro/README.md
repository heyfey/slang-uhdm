# Pass 817 (verifier): a parameter explicitly imported at file scope keeps one copy

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Verdict

* § unitExplicitImportOneCopy817, switch `R11U817_UNITXIMP_OFF` (the design
  listing): ACCEPT-WITH-FIX. The remembered names were keyed by the slang
  SYNTAX TREE. With `--single-unit` (the gate's setting for every suite row
  of several files) slang gives one tree for all files, so an explicit item
  of one file dropped and shadowed another file's wildcard clones: the
  implementer's own two-file cell M/m01 (and M/m09, the same in a FILES
  cell) reads golden `K K L`, base `K K L`, implementer's binary `K L`
  (base STRICT_EQUAL, pass CMP_FAIL; reached objects golden holds removed).
  Fixed under § unitExplicitImportFileKey817v (`R11V817_UNITFILE_OFF`): the
  names and the clones are keyed by the ROOT file of the import declaration
  (macro location mapped to its original, `include chain walked up, as
  unitInclClassImports468 does for the class site).
* § unitExplicitImportOneCopy817, switch `R11U817_CLSXIMP_OFF` (the class
  listing): ACCEPT. The class site was already per root file (it filters the
  compilation-unit items by the class's buffer).
* § specArgPairsOrderedList817 (`R11U817_SPECORD_OFF`): ACCEPT. 14 held-out
  specialization cells (one, two, three formals, value and type, defaults,
  fewer arguments, by name, two by name, typedef, extends, member of a class,
  nested `C #(3, D #(4), 5)`, class of a package, two specializations plus a
  default one, explicit-then-wildcard and explicit-only): 13 reach
  STRICT_EQUAL in both views from CMP_FAIL, golden's actual for every formal
  equal to ours; the 14th (S/s25, `import p::*; import p::PA; import p::*;`)
  stays CMP_FAIL for the duplicate-wildcard residue below.

## Step 1: the merge (rebased.bin = the master's build of the moved patch)

41 cells (the 26 own cases, the 5 residue cells, the 9 targets and the
tools copy of vu04) in four modes (default, elab, each with and without
`--single-unit`): the 9 targets and the 26 cases STRICT_EQUAL in all four,
the residues CMP_FAIL (as the implementer wrote). `R11U817_OFF=1`: the
base's bytes on 168 of 168 runs (42 cells with m01, four modes). Each
switch alone turns back its own site only (D and U cells by UNITXIMP, C and
VC/VF/VI/VS cells by CLSXIMP, S s02 s03 and VS vs15 by SPECORD).

Neighbour passes (252, 408, 423, 459, 467, 468, 513, 806, 810, 813 and
their verifiers, tests/ and tools/, 1273 cells, both views, `--single-unit`,
rebased.bin and the verified binary alike): 1229 byte-identical, 31 rejected
by slang on both binaries (multi-file cells run by dut.sv alone) and 2 with
exit status 4 on both (r11u423 g1a/g1b, identical), 13 move: the 9 targets
plus v11u252 vu04_wild_and_explicit, v11u423 VC/vc11, v11u467 VU/vu07,
v11u806 X/z12_unit_both, the implementer's named movers. The 26 multi-file
(FILES) cells of the tree with an explicit import item, run with all their
files in four modes: byte-identical to the base except this pass's M cells.

## Step 2: the clauses on golden pairs (held-out grid, tools/probe/v11u817repro/cases and tests/probe/v11u817repro/cases)

Axes: order (`import p::K, p::*;` and `import p::*, p::K;` in one
declaration, x x w, w x w, two names, an item after the class), packages
(wildcard q then explicit p, explicit q then wildcard p, two wildcards and
an explicit), the kind of the name (unsized, typedef-typed, struct,
string, unpacked array, localparam, type parameter, enum value, class,
function, typedef), the reader (class, class extending another, nested
class, a class in a module / interface / program / package, a module, a
generate block, a package function), the scope of the item (file, module
header, module body, function, package, re-exporting package), the unit
(two files, both orders, with and without `--single-unit`), the
specialization forms above, and typedef-typed parameters for the
unreached typespecs (U).

Design listing (the parameters directly under `design`) on every cell:
golden's count of every name on the verified binary except the type
parameter residue (ours writes a package type parameter at 0:0). Class
listing: golden's count on every cell except (a) duplicate file wildcards
(A/a04, S/s25: slang folds two identical `import p::*;` into one symbol, the
class reads one, golden lists both; the d06 residue), (b) a class in an
INTERFACE (B/b03: golden counts the file items for the class twice, ours
four times, L 4 against 2, the base 4 too), (c) a class declaring its own
parameter of the imported name (O/o01 to o03: golden lists only its own,
Surelog's insertParameter drops the import clones when the own declaration
follows; ours keeps one clone, the base two). Each moves toward golden from
the base; none is a key above golden's and the base's.

Cells: 72 (of which 24 STRICT_EQUAL in both views and kept as gate cases),
both views, single-unit added for the 8 multi-file cells. Every exit status
0 (our binary, uhdm-dump, uhdm-cmp, the strict comparator).

## Step 3: the three sites (module 806, design 817, class 817)

On every cell where the design and the class listings reach golden, the
module listing does too, except where the module listing was already not
golden's on the base and stays so: B/b08 (a function's own import: the
module lists golden's file wildcard copies in another order), B/b12 (golden
copies the file items into every generate scope, ours none), A/a04 and
S/s25 (duplicate wildcards), K (type parameters), and with `--single-unit`
M/m07 and M/m08 (the module listing of pass 806 reads the whole tree's
items: module `other` of b.sv lists none where golden lists K L four times;
`top` lists K twice where golden lists K L L K L L). No cell has one site
moving away from golden. The three sites carry the same three steps over
their own vectors; one function (drop the clones of N from a parameter and
a param_assign vector, list, remember N when a param_assign exists) could
serve all three; pass 806's site is not refactored here.

## Step 4: the removals (reached and unreached)

Reached (uhdm-dump before `weaklyReferenced`, each object keyed by its
path): no cell, no mode, has an object golden and the base hold that the
verified binary lacks; the implementer's binary had 17 such paths on each
of the 8 multi-file cells under `--single-unit` (fixed). Above golden and
the base: the elab span of a class_typespec parent (29:26 against 29:8,
present on the base in S/s26 without any explicit item) and A/a09 elab
(the class member reads `work@C::K` of q, golden folds q's 7; the base bound
p's K): toward golden.

Unreached (idlist23, all objects): VC/vc07 and VU/vu08 golden 24, base 26,
pass 20 `bit_typespec 'f_t' ^ref_typespec`. Minimal pair: U/u01_typed_x
(`parameter f_t A` imported explicitly, one clone dropped) golden 20 base
22 pass 16 (elab 18/18/14), against U/u04_typed_w (wildcard, nothing
dropped) where the three agree, and against C/c01 (an `int` parameter)
where golden, base and pass agree after the drop (int_typespec 10/13/10).
So the drop of a TYPEDEF-typed clone takes more typedef copies than
golden's drop does (ours writes the typedef copy per reference of the
clone; golden's stay weakly referenced). They are unreached, the verdict
is STRICT_EQUAL in all four U cells; named residue, no law (COMMON:
unreached objects do not decide, no save-time step).

## Step 5: the pairing

S cells above: golden's actual for every formal equals ours on the 13
equal cells; the copy without parent and full name is written by golden
and by ours with the same fields where it is reached. y02 (the master's
held-out): the three `box_c #(P, logic [3:0])` typespecs pair `logic [3:0]`
with `H` like golden's three (the base paired `T`); golden holds a fourth,
unreached, typespec pairing `T` that neither binary writes.

## Step 6: suite rows

Rows whose own source files hold an explicit import item: 53 row-modes of
the surelog and uhdm2rtlil suites; 10 not run (BlackParrotMuteErrors,
IncompTitan, ibex_lockstep, ibex_top, ibex_top_tracing; read from the gate);
43 run on their control command lines (the worktree's corpus copy), two at a
time: 29 byte-identical to the base, 14 rejected by slang on both binaries
(as in the control). No mover.

## Master's y01 and y02 (both views)

y01: design, base_c and item_c listings reach golden (A once, the wildcard's
B C, D); no key above golden and the base; three unreached keys below
(typespec copies, the U residue). y02: design and class listings reach
golden's count except the type parameter T (residue); module, program and
instance listings unchanged from the base (no type parameter copies: the
residue); two keys away from golden, both unreached: the typedef residue
(`int_typespec 9:13`) and `ref_typespec ^type_parameter 'T'` (g 14, base 5,
pass 2: the base's three were the WRONG pairing `T`, now `H` like golden).

## Surelog reading recorded (not filed)

`package p; parameter int A = 16; endpackage package q; parameter int A = 4;
endpackage import q::A; module top(output int v); import p::*; assign v = A;
endmodule`: Surelog v2.3 and v1.96 fold `v = 4` (q's A, the file scope's
explicit import), no error; slang gives 16. IEEE 1800-2017 26.3: a
wildcard-imported identifier becomes locally visible in the scope that
imports it when it is referenced and not locally declared or explicitly
imported THERE; name resolution (23.9) looks in the local scope before the
enclosing one, so the module's own wildcard gives p::A = 16. A Surelog bug,
older than v2.3, at pass 806's site; not a target.

## Residues (verified binary)

1. Duplicate file wildcards (A/a04, S/s25, D/d06): slang folds them.
2. Interface container (B/b03): golden counts the file items twice for a
   class in an interface, ours four times.
3. A class's own declaration of the imported name (O/o01 to o03).
4. Package type parameters at 0:0 and not copied into classes and modules
   (K cells, C/c09, D/d07, D/d10, y02).
5. A class member initializer reading an imported parameter (golden folds
   to a constant, ours a ref_obj), on the base without any explicit item
   (A/a13); first difference of the A, B, M, O/o05, O/o06 cells.
6. Generate scopes (B/b12): golden copies the file items into each scope.
7. Module listing under `--single-unit` across files (M/m07, M/m08): 806.
8. Unreached typedef copies of a dropped clone (U, VC/vc07, VU/vu08).

## Gate prediction (written before the gate)

probe: regressions=0, conversions=9 (the implementer's 9 targets), changes=0,
only-fresh=50 (the implementer's 26 and these 24); surelog, uhdm2rtlil,
svtests: no mover.

## Gate (probe surelog uhdm2rtlil svtests, the frozen verified binary; exit 0)

    probe:      regressions=0 conversions=9 changes=0 only-fresh=50 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The 9 conversions are the 9 targets (NOT_EQUAL -> EQUAL); the 50 fresh
rows (the implementer's 26 and these 24) all read EQUAL, strict equal.
Observed movers = predicted.

## Content scan (the gate against the control sweep of the base, base813)

71537 pairs differ in bytes; 71476 STRICT_EQUAL; content moved in 59: the
9 targets (NOT_EQUAL against the base's database, as converted rows read)
and the 50 new cases (ONLY_SWEEP). No other row, open or equal, moved. Two
pairs read RAW_STRICT_EQUAL, the known noise of every scan: probe
r11u123canon arms/t07_nested_struct_dag16 (no import item) and sv-tests
tnoc. No uhdm2rtlil row's bytes moved, so no downstream verdict can move.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 814, 815 and 816
landed (the merged sources hold exactly the verifier's change; every
other file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: that head's build.

- The pass's own 98 single-file cells (50 gate cases and 48 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`): 40 gate cases go from not equal to STRICT_EQUAL and
  10 keep the base's bytes, in every view. Of the residue cells 38 move
  and stay not equal, 9 keep the base's bytes not equal and 1 is equal
  on both. No cell reads further from golden than on the base. No run
  dies.
- 172 held-out cells of earlier landings and of this one, parse and
  elaborated view: 170 keep the base's bytes. `landing/z01` (explicit
  and wildcard unit imports of two packages, read by classes, an
  interface and a module with its own import) and `landing/z02` (unit
  imports in three declarations, read by generic classes, a program and
  two instances of a parameterized module) move toward golden and stay
  not equal (differing dump lines against golden, parse view: 1853 to
  1299 and 2275 to 1190). Two older held-out cells have no golden in
  the elaborated view (Surelog v2.3 dies of a segmentation fault on
  them).
- By object keys, reached objects: no cell gains a key above golden's
  count and the base's, and the count of reached keys beyond golden
  falls or stays in every cell. 71 cell-views hold fewer of some key
  than golden where the base held golden's count or more. Read in the
  dumps on one cell of each kind, each is a residue the verifier names,
  which the base's surplus copies covered in the count:
  - the folded member initializer (A a01: golden writes a constant with
    its reference and int_typespec where ours writes a reference to
    `K`; the base differs the same way);
  - struct-typed parameters (K k03, k12: 27 `KS` parameters in golden
    and in ours, one of them under another parent);
  - the package type parameter (`landing/z02`: 8 `T` type parameters in
    golden and in ours; golden names two pairs by the class);
  - golden's copies of the file's items in every generate scope (B b12:
    the base is below golden there too).
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=9 changes=0 only-fresh=50 only-committed=0
    surelog     regressions=0 conversions=0 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 9 conversions are the targets; the 50 fresh probe cases read EQUAL.

The one change of the Surelog stage is not the pass's: the open row
Earlgrey_f49474bc read `SLANG_REJECT rc=-9` in the testflags mode because
the kernel's out-of-memory killer ended the exporter's run (the machine
was building beside the sweep). Measured again alone on the landing
binary, the run exits 0, reads CMP_NOTEQUAL as in the baseline, and its
database has the bytes of the control sweep's, as the default mode's has
in the sweep. The row's baseline is not changed.

Content scan against the head's control sweep: content moved in 59
pairs, the 9 targets and the 50 new cases. No other row moved, open or
equal.
