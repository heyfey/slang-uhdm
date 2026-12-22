# v11u796repro: verifier of pass 796 (typedef-of-typedef chain copies)

Verdict per law:

| law | verdict |
|---|---|
| § impTdOfTdChainCopy796 (`R11U796_TDTDCHAIN_OFF`) | ACCEPT-WITH-FIX: the instance clause took the PARAMETER's package; golden instances each link at the package of the typedef it copies (fix § tdTdLinkOwnHome796v) |
| § pkgTdOfTdBitMidAlias796 (`R11U796_BITMIDALIAS_OFF`) | ACCEPT-WITH-FIX: two places where the new alias moved an object away from golden or added one golden lacks (fixes § pkgTdOfTdBitMidHeadFirst796v, § foldCloneSkipsBitMidAlias796v); its abstention "a packed array of a typedef" also caught a plain 2-D vector (gap, fix § tdTdTwoDimVector796v) |

Base: the pushed head 2e72ad0276 (land793.bin). Patch moved over 793 by the
master (rebased.bin, md5 610f293c637a, the same binary as the master's
lc796/rebased.bin). Verified binary: the tree's build, md5 24a891f3e64f.
No independent second verifier: this pass is the verifier.

## Measure

Every cell is judged per typespec object by key: own kind, name and span,
the ancestor chain up to the first non-typespec ancestor and one more, and
the vpiInstance (tool `tsobj` of pass 791's verifier, `keym.py` and
`abovecls.py` in the verifier's scratch). A definition module_inst's name is
normalised (golden writes it empty, ours `work@top`; the strict comparator
does the same). ABOVE = keys where ours exceeds both golden's and the base's
count; DROP = keys where the agreement with golden falls. An ABOVE key is
classed INSTONLY when the same key without the instance is not above golden
and base (an instance-only move), NEWOBJ otherwise. idlist195 (kind, name,
parent kind) is run beside it.

## Item 1: the merge

The implementer's 25 cells (8 equal cases, grids T and Y) on land793.bin and
rebased.bin, both views: every verdict as the implementer reported (t01, t06,
t09, t10, t14 CMP_FAIL -> STRICT_EQUAL; t17, t19 -> STRICT_NOTEQUAL line;
t02, t07, t24 equal, same bytes; the rest as listed). All exits 0.
`R11U796_OFF=1` = the base's bytes on 25/25 in both views; each switch alone
moves exactly the cells of its law. The probe cases of passes 789 and 793 and
their verifiers are inside the neighbour run below: every one keeps the
base's bytes (one 789 cell, D/d11_dim_out_of_range, is rejected by slang in
both binaries alike).

## Item 2: per object, the converted cells and the implementer's instance-only claims

On the verified binary, grids T and Y, both views: ABOVE 0 and DROP 0 on
every cell except t16 (1 INSTONLY: `up::f0_t`, which the base parents at the
generate instance with TOP, now DEF, golden's instance for that object,
whose parent golden has at the leaf's definition module). t01 and t09 read
ABOVE 1 before the module-name normalisation only. idlist195's excess in
t12, t15, t16 is the base's 4:11-4:15 chain under the reader constant
(residue R1): every object the laws add is at a golden key with its span.

The implementer's R7 (pass 402/408 unit-import and class chains: r11u409
IM/im11, v11u409 VI/vi04, v11u402 VI2/vj03, r11u408 UC/uc02; also v11u796
I/i05_unit): law A's third link is golden's object (the key without the
instance is at golden's count), instanced DEF where golden has TOP. Its
instance comes from § ownAliasTargetInstOfHead791 (a same-name link takes
its head's instance), and the head is the base's DEF (R7). Per object the
cells move toward golden (im11 under golden 37 -> 15, uc02 53 -> 32, vj03
34 -> 12, vi04 37 -> 15), DROP 0. Kept as the named residue R7: it closes
when the 402 chain's head takes TOP.

## Items 3 to 5: the attack grid (held-out, 72 cells after the fixes, both views)

Grids under tests/probe/v11u796repro/cases (equal) and
tools/probe/v11u796repro/cases (residues):

- V, base type (depth 2, one module importer): reg, logic signed, 2-D bit,
  logic scalar, integer, byte, packed union, `[W-1:0]`, bit signed, logic,
  `[7:4]`, `[0:3]`, depth 4.
- W, the parameter: an initialiser expression, set from an int parameter,
  set from another parameter of the type, two parameters, a parameter and a
  localparam, a depth-2 and a depth-1 parameter, a parameter array, sized,
  unsized based, cast.
- I, the importer: interface, program, a package with its own parameter of
  the type, a class in a package, `$unit` import, generate-if import,
  function-body import, two importers, one importer twice, different
  overrides, a read in an expression, a port width, a child's override, an
  explicit export, generate-for import (3 iterations), a module instantiated
  in a generate-for, a qualified read with no import, two homes with one
  typedef name, a home nobody imports, a header import, generate-if/else.
- A, law A without a parameter (bit against logic): a variable, a port, a
  struct member, a function return and argument, no user, a class property,
  a module parameter; middles over bit signed, 2-D, byte, scalar bit, a
  generate-for, an interface, depth 3.
- C, X: the cells of the fixes below.

Results on the verified binary: 32 cells STRICT_EQUAL in both views (28
converted, 4 logic twins equal before and after): V v01 v02 v03 v04 v09 v10
v11 v12 v13; W w01 w02 w03 w05 w06 w08 w09 w10; I i13 i19 i20; A a03 a05 a06
a07 (bit and logic) a12; C c02; X x01 x05. Abstentions with the base's bytes
in both views (measured): V v05 logic scalar, v06 integer, v07 byte, v08
packed union, T t05 int, t08 struct, t18/t21/t22 qualified target, t20
packed array of a typedef, S/r09 and r12 (scratch). t07 (enum) keeps the
base's bytes; the pair t01/t07 differs in the base type only.

Not measured: a home package in another compilation unit (item 5; two
files, the cell runner takes one; the probe gate compiles `--single-unit`).
`$unit` typedefs used by a package parameter are rejected by slang
("cannot reference compilation unit item from within a package").

### Breaks found and fixed

1. § tdTdLinkOwnHome796v (`R11V796_LINKHOME_OFF`). Law B instanced every link
   at the elaborated package of the PARAMETER. Golden instances each link
   at the elaborated package of the typedef it copies: I/i03 and X/x02 (a
   parameter of package t typed by up's `ff_t`) have every link at up, ours
   had t (12 objects at an instance golden never uses, r11u473 MC/mc08 the
   same 12, the master's y02 `p1::Q1` 12); X/x01 (the target is p0's typedef
   read through `import p0::*`) has the `f0_t` links at p0. Pairs x01/x05
   (the target's home) and x02/x06 (the parameter's home). Fixed in the three
   writers and the § 133 Lhs copy: the head takes the head typedef's home,
   the later links the target typedef's (the twin chain's second link where
   a copy follows another chain).
2. § pkgTdOfTdBitMidHeadFirst796v (`R11V796_HEADFIRST_OFF`). Law A's alias
   opens the path by which § topPkgTdDefWalkKeepsDef231's walk from a
   definition package's param_assigns reaches the target's TOP listing and
   re-points it to the definition package. Golden reaches the head typedef
   BY NAME at the first package by name that declares it: with two packages
   declaring `ff_t` (I/i18, C/c01, c03 with the later package first in the
   file, c05, scratch r02/r03 with names zz/aa, r05 three packages, r08
   different targets, r12 the earlier `ff_t` an int), only the first
   package's target listing is DEF and the later ones keep TOP. Ours gave
   DEF to the later package's listing too (the logic twin does the same in
   the base: residue of § 231's walk, not this pass's). The fix: law A
   abstains in a package when a package whose name sorts before it declares
   a typedef of the head's name (pair c01/c02, the head renamed). Residue:
   the first package, when only a LATER package holds the parameter
   (C/c06): golden DEF, ours TOP, the base's bytes.
3. § foldCloneSkipsBitMidAlias796v (`R11V796_FOLDCLONE_OFF`). A/a04_func_bit:
   § evalFuncFoldRetTs497 clones the declared return typespec under a folded
   call's constant for every return type; golden writes no typespec there for
   a bit return (its logic twin a04_func_logic has the three-link chain:
   evalFunc clones for a logic return only, § 516's verifier reading). The
   base's surplus clone held two links; with law A's alias it grew a third
   (`up::f0_t`, an object golden lacks). The fold's clone now does not follow
   that alias (detached for the copy): the base's two links. Abstention.
4. § tdTdTwoDimVector796v (`R11V796_TWODVEC_OFF`), a gap, not a break: the
   abstention "the target's own target is a packed array of a typedef" was
   coded as "its element is not a scalar keyword" and also caught `typedef
   bit [1:0][3:0] f0_t`. Golden copies that chain like a one-dimensional
   vector's: V/v04_2d CMP_FAIL -> STRICT_EQUAL, the master's y02 `PM`
   (missing typespecs 167 -> 35). Pair v04_2d / r11u796 T/t20_d2_pkdarr.

Coverage: of the grid's cells where golden copies a chain under an import
copy (V, W, I with an importer; 48 cells), the verified laws give golden's
objects at golden's keys in 38. They miss in 10:
- the generate-scope importers i06, i15, i22;
- a function-body import, i07;
- a class, i04;
- `$unit`, i05 (R7);
- a reader constant's chain, i11, i12 (R1);
- the parameter array w04;
- the cast w07.

## Item 6: neighbours

The probe directories of passes 112, 133, 231, 243, 250, 279, 284, 402, 408,
409, 467, 478, 587, 624, 708, 737, 760, 762, 769, 771, 787, 788, 789, 790,
791, 793 and their verifiers whole, plus every probe case (tests/probe and
tools/probe, through scripts/fence.py) with a package typedef whose target
is an earlier typedef of the package: 5340 cases, both views, land793.bin
against the verified binary. See the gate section for the counts.

## Items 7 and 8: rows and the master's cells

Rows (our binary only, the row's recorded command line in the worktree's
corpus copy, base against verified): SimpleUVM, SeqDriver, MiniAmiq,
ApbSlave, Scoreboard, BuildUVMPkg (both flag sets), BlackBePipeInt, Rggen,
LargeValue2Struct, ParamOverload2, StructUnsizedVal, the 30 ibex rows,
2DParameterOfInstance, lrm_package_export, prim_lfsr_perm: see the gate
section.

The master's cells, typespecs golden / base / verified (both views alike in
counts below, parse view):

| cell | typespecs g/b/v | ABOVE | DROP | missing by key b -> v | all objects g/b/v |
|---|---|---|---|---|---|
| lc796 y01 | 143 / 69 / 138 | 0 | 0 | 96 -> 27 | 950 / 572 / 687 |
| lc796 y02 | 182 / 31 / 169 | 6 (span only) | 0 | 167 -> 35 | 1233 / 327 / 558 |
| lc791 y02 | 475 / 246 / 393 | 0 | 0 | 393 -> 246 | 2653 / 1467 / 1713 |

y02's 6 ABOVE are golden's chains in p1's listings under the Rhs constant of
`PS = -4'sd2`, whose span ours writes 6:23-6:29 and golden 6:23-6:24 (the
base's constant): without spans ABOVE 0.

What golden still has and ours lacks (typespecs, by object):
- y01 (26):
  - 12 depth-1 chains of `PC` (`parameter b_t PC`, pass 409's shape, left
    by the master's condition 2: the same rule, a clause with the pair
    T/t02 against T/t01).
  - 9 chains under reader constants (`d ^ PA[W-1:0]`, `t + LB`, the port
    expression `d + PA`): the same copy under the constant a read folds
    to, written by the reader's writer (R1); another writer.
  - 3 import_typespecs and 2 module listing entries: other writers.
- y02 (29):
  - 9 `PM` chains in the generate block `g` (`import p0::PM` in a generate
    block, its param_assign): the same rule on another importer, the
    generate scope's listing (pair I/i06 against T/t10, the import in a
    generate block against the module).
  - 10 reader-constant chains (`assign v = PS` in the interface, `g.w + Q1`):
    other writer (R1).
  - 10 import_typespecs, listing entries and a variable's typespec: other
    writers.

## Residues

- R1 (implementer's): a reader constant's chain (span of the typedef name,
  no alias); I/i11, i12, y01, y02.
- R7 (implementer's): the 402/408 chains' head DEF where golden TOP.
- V1 (new): the generate-scope importers (I/i06, i15, i22), the function
  import (i07), the class (i04): law B does not reach those listings.
- V2 (new): C/c06, the first package's target listing reached by name from a
  later package's parameter (golden DEF, base and verified TOP).
- V3 (new): the logic twin of break 2 (base: golden TOP, ours DEF on the
  later package's target listing); § 231's walk, not this pass's.
- V4 (new): A/a04_func_bit, § 497's surplus clone of a bit return (two
  links golden lacks, the base's).
- The implementer's R2 to R6 stand.

Surelog bugs: none found. Golden's head lookup by name across packages
(break 2) is a quirk Surelog reproduces in every cell, not an LRM matter
the verifier can decide (both packages are legal; the lookup is internal to
the database writer).

## Switch-off identity

On the verified binary, 124 cells (grids T, Y, V, W, I, A, C, X, scratch Q,
R, S, the master's y01, y02), both views: `R11U796_OFF=1` = the base's bytes
124/124; every switch of the pass set (`R11U796_TDTDCHAIN_OFF`,
`R11U796_BITMIDALIAS_OFF`, `R11V796_HEADFIRST_OFF`, `R11V796_LINKHOME_OFF`,
`R11V796_FOLDCLONE_OFF`, `R11V796_TWODVEC_OFF`) = the base's bytes 124/124;
`R11V796_OFF=1` = rebased.bin's (the implementer's) bytes 124/124. No exit
other than 0 in any cell or mode.

## Gate (verified binary; prediction written before the run)

Prediction: probe: no regression, no conversion or change of a committed
row; the only-fresh rows are the implementer's 8 cases and the verifier's 32,
all EQUAL. surelog, uhdm2rtlil, svtests: regressions=0 conversions=0
changes=0. Content scan: only the 40 new cases.

Results (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit
0):

- probe: regressions=0 conversions=0 changes=0 only-fresh=40
  only-committed=0. The 40 fresh rows are the 8 cases of r11u796repro and
  the 32 of v11u796repro, all EQUAL.
- surelog and uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

Movers against the prediction: none.

Content scan against the control sweep of the base: 62286 pairs differ in
bytes. Of these, 62244 are STRICT_EQUAL and 2 RAW_STRICT_EQUAL (a 123 probe
case and the tnoc sv-tests row, both read equal). The 40 ONLY_SWEEP rows are
the pass's 40 new cases. Content moved on no committed row, as predicted.

Neighbours (5340 cases, both views, base against verified):
- 5303 SAME;
- 16 rejected alike (rc 3/3 or 4/4);
- 21 DIFF, all under tools/probe.

Per object, the 21 DIFF cells read DROP 0. Every one has ABOVE 0 except
R7's four (im11, vi04, vj03: 3 each; uc02: 10; instance only) and r11v458
VA/va04 (1 instance only, 0 without spans), which converts to STRICT_EQUAL.
r11u469 IR/ir12 moves to STRICT_NOTEQUAL fullname and r11u217verify P/p02 to
STRICT_NOTEQUAL endcol; the others stay CMP_FAIL closer to golden.

Rows (53, ours only): 48 byte-identical. The 5 rejected by slang in both
(rc 3) are the control's SLANG_REJECT rows.

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with this pass
applied on the head (the verifier's base was older: passes 794
and 795 stand between and touch other files). Both modes,
collection on.

- The pass's 40 cases: STRICT_EQUAL in both modes, byte-identical
  to the verified binary's databases.
- Two held-out cells written before the verifier's fixes, kept
  under `landing/`: z01 (a parameter, a localparam and a depth-1
  parameter typed through a typedef of a logic typedef in one
  package, with an explicit import in a parameterised child and
  wildcard imports in a module instantiated twice and in the top)
  and z02 (a signed vector and a two-dimensional bit vector, each
  through a typedef of a typedef, a package importing the home
  with its own parameter of the type, an interface importer, a
  generate block's explicit import). Both fail `uhdm-cmp` before
  and after and move toward golden by objects: golden's objects
  missing by key go from 403 to 288 and from 928 to 697 in the
  default mode (930 to 699 in the elaborated mode for z02). No
  key above golden's and the head's count, none of golden's
  objects lost. What is left is named in the residues above
  (depth-1 chains, chains under reader constants, the generate
  block's import).
- One older held-out cell moves, the cell of pass 791 with an
  import chain and class properties: golden's objects missing by
  key go from 1293 to 1047 (1210 to 969 in the elaborated mode),
  none above, none lost.
- 132 further held-out cells of passes 745 to 795 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. Probe: no conversion or change. The pass's 40 cases are
fresh and EQUAL. No row of the Surelog, uhdm2rtlil, downstream and
sv-tests stages changes status.

Content scan against the head's sweep: no database outside the
pass's new cases changes even in bytes.
