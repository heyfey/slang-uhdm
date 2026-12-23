# v11u668repro: verification of pass 668 (generate scopes)

Verifier of r11u668repro, on the implementer's tree at base 1bea6bcdb (Surelog
and UHDM v1.96). Golden is Surelog v1.96's database. LHS / `<` is golden, RHS
/ `>` is ours.

## Verdict per law

| law | verdict | fix (switch) |
|---|---|---|
| § regionItemBlockNotLifted668 | ACCEPT WITH FIX | § regionBlockProgramAbstains668v (`R11V668_REGIONPROGRAM_OFF`) |
| § defGenArrElemKeywordKind668 | ACCEPT | none; one named surplus (below) |
| § connParamSelFoldBin668 | ACCEPT WITH FIX | § connSelConstParentAbstains668v (`R11V668_CONNSELPARENT_OFF`) |
| § connIpsWidthReduceEnc668 | ACCEPT | none |
| § genCaParenParamCastFolds668 | ACCEPT WITH FIX | § genParenCastNestedAbstains668v (`R11V668_GENPARENCASTNEST_OFF`), § genParenCastLocOuterParen668v (`R11V668_GENPARENCASTLOC_OFF`) |

`R11V668_OFF=1` turns every fix off (the implementer's bytes); `R11U668_OFF=1`
turns the pass off (the base's bytes).

## What broke and the fixes

1. **§ regionItemBlockNotLifted668 in a program** (ra11): `program top; generate
   initial begin ... end endgenerate endprogram` read STRICT_EQUAL on the base
   and CMP_FAIL with the law in both modes: the law dropped the process from
   the program's definition, golden keeps it there (5 of golden's objects
   lost). The same text in a module (ra11m) is not listed by golden, as the
   law says. Fix: § regionBlockProgramAbstains668v, the law abstains in a
   program definition (ModuleEmit.cpp at the law). An interface's region
   (ra12, the master's r07) is not reached by the law: unchanged.

2. **§ connParamSelFoldBin668 under a constant parent** (the master's g04 and
   ga01, ga05, ga06, ga08, ga11, ga14, ga26, ga27, ga28, ga33, ga34): golden's
   Reduce::Yes folds the select's PARENT when the parent is itself constant:
   `i[3:0] + 'h1` is one constant UINT of the operation (located at the first
   operand) where the law wrote a BIN constant under the operation (a reached
   key neither golden nor the base has, and in the elaborated view two
   parentless copies of it); `s ^ ~i[3:0]` folds `~i[3:0]` (ga06); `4'(i[1:0])`
   folds the cast (ga08); `i[0] ? c : 1'b0` keeps the chosen branch (ga28).
   A parent with a port operand keeps the parent and folds the select (ga02,
   ga07, ga13, ga30, ga31, ga35, ga36, ga11b, the implementer's g01 g03 g06
   g08 g10), as the law does. Fix: § connSelConstParentAbstains668v. The
   whole actual of the elaborated connection is recorded
   (`connRoot668v()` in LawState.h, set beside elabConnEmit21 in
   ModuleEmit.cpp); the helper finds the select's parent there (implicit
   conversions read through, an explicit cast is a parent) and abstains when
   the parent evaluates to a constant or the select is a conditional's
   condition. Where the select is not found in the recorded actual it folds
   only when its UHDM parent is not an operation (a guard; the instance-array
   cells ga21 ga37 g12 fold there as the law did). The law's concatenation
   abstention stays: in `{s[1:0], i[1:0]}` (ga03) golden folds the select but
   leaves the constant with NO parent, which the law would write under the
   operation (an idnew key on a first try of this fix): residue.
   Which pass owns the shape: a folded bit-select of a non-genvar parameter
   (where golden locates the bit) stays out of this law as the implementer
   left it (passes 663 and 666); this fix only narrows 668.

3. **§ genCaParenParamCastFolds668 in a nested generate block** (cb1 cb2 cb4
   cb6, ca07): golden folds the parenthesized parameter width only in a
   generate block directly in the module. One level deeper (a generate-if in
   a generate-if: cb2 against cb0, a minimal pair; a generate-if in a
   generate-for; a named begin in a generate-if; a child instantiated twice
   with a nested block) golden reuses the declaration's int_typespec with the
   ref_obj, as in the module body; the law wrote a fresh integer_typespec
   (an idnew key). Fix: § genParenCastNestedAbstains668v (the existing
   `genNestedScopeEmit24` flag). The cells are residues: ours differs there
   on the base (as in the module body, the implementer's c01-c08 residues).

4. **§ genCaParenParamCastFolds668's location with doubled parentheses**
   (ca05 `((N))'(a)`): golden spans the typespec over what the OUTER
   parentheses hold (`(N)`, 3:17-3:20), the law over the name. Fix:
   § genParenCastLocOuterParen668v; ca05 converts to STRICT_EQUAL.

## The master's two findings

- **g04**: settled by fix 2. Golden writes, for `.a(i[3:0] + 'h1)`, ONE
  constant for the whole operation (UINT, size 4, at the select's span) and
  for `.a({2'b00, i[1:0]})` one BIN constant for the whole concatenation:
  golden folds the parent, not the select. On the verified binary g04 is the
  base's bytes in both modes (pn=SAME, idnew empty, no parentless constant).
- **c01**: NEARER. The moved objects are golden's: the two generate-block
  casts now carry golden's integer_typespec UINT:4 at 3:17 and 6:17 parented at
  their ref_typespec, and the weakly referenced list holds golden's 37 entries
  (the base 30): sorted, it equals golden's but for the module-level cast
  (integer_typespec 8:15 against golden's int_typespec 1:24), the base's
  residue. The dump lines rose (25 to 29, 181 to 231) because uhdm-dump now
  prints golden's weak chains (typespec, ref_typespec, operation,
  cont_assign, gen_scope, gen_scope_array) whose order around that residue
  differs. **c02** forms, golden: `N'(a)` bare: the named int_typespec (N)
  UINT:4 (bare is a boundary: c05/c11 of the implementer); `(N + 1)'(a)`: an
  integer_typespec whose vpiExpr keeps the operation, not folded (the law
  takes a parameter name only: a boundary of golden); `(pk::PW)'(a)`: golden
  FOLDS it like a module parameter (integer_typespec UINT:4): the law's
  "parameter of the module" is narrower than golden there (the implementer's
  c17 is the named abstention; a gap, not a boundary); `(LN)'(a)` a localparam
  of the block: golden reuses LN's declaration typespec with a ref_obj (a
  boundary, the implementer's c10/c19).

## The master's 21 cells on the verified binary

Exit 0 in all 42 runs. STRICT_EQUAL converted 11 per mode (22, as on the
implementer's binary): c03 g01 g03 m01 m03 m04 r01 r02 r03 r04 w01; r05 r06
r07 equal before and after. idnew prints nothing in any cell in either mode
(g04 printed one key default, two elaborated on the implementer's binary).
m02 stays at one line: `bit signed [3:0] m1 [4]`, the elaborated element
typespec misses vpiSigned (another site, the implementer's m13 residue).
m05 stays: `b8_t m0 [4]` (a typedef element: another arm, the base's) and
`time m3 [2]` (time_var / time_typespec and an array_net in the elaborated
scope: the named abstention).

## Held-out grid (grid scripts in the verifier's scratch; cases below)

Axes: G — the select's base (genvar, module parameter, localparam of the
block, package parameter), form (part, bit), place in the actual (whole,
operand of a constant and a non-constant operation, unary, nested constant
subexpression, cast, replication, concatenation constant and not, ternary
condition and branch, index of a select, call argument), connection (named,
ordered, instance array), place of the instance (generate-for of two and
three, generate-if, module level, two levels down twice, chain of three).
R — process kinds (always with event control, always_latch, final, initial
with repeat, do-while, assertion action block, always_comb calling a
function), begin against no begin for each, program, interface, region with
a generate-if inside, two regions, a module twice and in a generate-for of
three, an instance array of a chain. M — keywords with signing (integer
unsigned, shortint signed, longint unsigned, bit signed scalar, logic
signed, time), ascending packed and unpacked, two unpacked dimensions,
parameter dimensions in a generate-for of three, a genvar dimension, two
declarators, dynamic and queue, interface, nested block, generate case,
module level, a child twice in a generate-for of three, an instance array,
a chain of three. W — operators `/ % & ^` unary minus, a bare parameter,
`-:` with `- + <<`, nested, sized, ordered, generate-if, instance array, two
levels twice, operand of an operation, generate-for of three, chain of
three. C — nested cast, two casts, logic parameter, doubled parentheses,
interface, nested blocks, net declaration assignment, cast in a
concatenation, type parameter, `$signed`, part-select left side, unsigned
parameter, genvar width, a port actual, instance array, chain of three,
generate-for of three.

Totals on the verified binary: 124 cells, 248 runs, exit 0 in all. 85
read STRICT_EQUAL in both modes (cases under
tests/probe/v11u668repro/cases); 39 are residues or decoding cells
(tools/probe/v11u668repro/cases). No cell reads STRICT_EQUAL on the base and
not on the verified binary.

Per law, held-out cells (both modes): R 10 converted to STRICT_EQUAL, 10
equal on the base and after (the single-statement twins, the program, the
interface), none open; M 17 converted, 2 equal on base, 6 open (time,
logic signed, bit signed scalar, shortint signed end column, dynamic and
queue arrays, the nested block: none of them the keyword clause's,
the signed ones the elaborated vpiSigned site); G 16 converted, 2 equal on
base, 19 open (the constant-parent cells the fix abstains on, the
concatenation, the call argument, the package parameter, the index operand,
the ordered connection's end column, ga38's instance-array full name of the
base); W 10 converted, 1 equal on base, 7 open (`/ % & ^` unary minus: the
law takes the five operators only, golden reduces these too, residues
wa01-wa05; ordered and instance array: an end column and a full name of the
base); C 14 converted, 3 equal on base, 7 open (the nested blocks the fix
abstains on, the net declaration assignment, the interface's default mode).

Named keys (idnew) on the verified binary:
- M ma15 `bit [3:0] m [4], n [2]` (both modes): `range 3:9`, `constant 3:10`,
  `constant 3:12` under bit_typespec — the second declarator gets its own
  element typespec with its range. The logic arm the law extends writes the
  same per-declarator typespec on the base (ma15b, `logic`, STRICT_EQUAL with
  4 objects beyond golden); the cell converts to STRICT_EQUAL.
- C cb5 (elaborated, rchBeyond 1 to 2): two of golden's parameter typespecs
  (int_typespec 1:22, golden parents them at ref_typespec) are reached
  without a parent through golden's weak chain the law now writes; the base
  wrote the same two objects unreached and without a parent. Not a new
  object.

## Unreached objects, elaborated view (base / implementer / verified)

Reported, not deciding (the master's instruction of 2026-12-11).

| law | cell | shape | base | impl | verified |
|---|---|---|---|---|---|
| R | ra13 | twice, generate-for of three | 485 | 293 | 293 |
| R | ra14 | instance array of a chain | 81 | 81 | 81 |
| M | ma06 | child twice, generate-for of three | 34 | 34 | 34 |
| M | ma21 | instance array | 42 | 42 | 42 |
| M | ma22 | chain of three | 24 | 24 | 24 |
| G | ga23 | two levels, twice, generate-for of three | 226 | 202 | 202 |
| G | ga21 | instance array | 165 | 157 | 157 |
| G | ga29 | chain of three | 36 | 30 | 30 |
| G | ga37 | instance array, twice | 107 | 87 | 87 |
| W | wa15 | two levels, twice | 130 | 130 | 130 |
| W | wa17 | generate-for of three | 87 | 87 | 87 |
| W | wa14 | instance array | 172 | 172 | 172 |
| W | wa18 | chain of three | 76 | 76 | 76 |
| C | cb5 | child twice | 53 | 29 | 29 |
| C | ca07 | generate-for of three, twice, nested | 67 | 43 | 67 |
| C | cc1 | instance array | 66 | 52 | 52 |
| C | cc2 | chain of three | 29 | 22 | 22 |
| C | cc3 | generate-for of three | 72 | 27 | 27 |
| master | c03 | twice and generate-for | 129 | 115 | 115 |
| master | g03 | instance array, twice, chain | 640 | 596 | 596 |
| master | r06 | twice and generate-for | 308 | 308 | 308 |
| master | m04 | child twice | 32 | 32 | 32 |

No cell rises. The falls are objects the base wrote and golden has nowhere:
the definition's duplicate processes of a region (R), the part_select with
its range constants under a folded actual (G), the reused declaration
typespec's ref_obj (C).

## Switch-off identity

- Probe stage, two sweeps of the verified binary through the sweep lock:
  `R11U668_OFF=1` against the implementer's sweep of the base binary: 49420
  of 49420 common databases byte-identical; `R11V668_OFF=1` against the
  implementer's gate (its final binary): 49420 of 49420 byte-identical. The
  85 cases of this directory are not in those sweeps; they are covered below.
- Cells: every held-out cell, the master's 21 and the implementer's 121, both
  modes (532 runs): `R11U668_OFF=1` writes the base binary's bytes and exit
  status, `R11V668_OFF=1` the implementer binary's, in every run.

## Gate prediction (before the run)

Probe: only-fresh = the implementer's 79 and the verifier's 85 new cases,
all equal; no regression. Surelog: CONVERSION GenRegionMultiItem in both
modes (a `generate` region holding `always ... begin` items: the region law;
it is in a module). uhdm2rtlil: CONVERSION bit_typed_memory_genscope,
gen_region_bare_always, genscope_unpacked_array_inst_driven_dynread,
genvar_shadows_child_port, both modes (eight lines). sv-tests: no mover (no
sv-tests row has a `generate` region but two that both tools reject; the
other laws need an elaborated port actual of a parameter select, an
unpacked array in a generate block or a parenthesized parameter cast in a
generate block, none of which an sv-tests row converts on the
implementer's grid).

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests): exit 0

```
probe:      regressions=0 conversions=0 changes=0 only-fresh=164 only-committed=0
surelog:    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
uhdm2rtlil: regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
svtests:    regressions=0 conversions=0 changes=0
```

Movers, exactly as predicted: GenRegionMultiItem (Surelog suite, both modes);
bit_typed_memory_genscope, gen_region_bare_always,
genscope_unpacked_array_inst_driven_dynread, genvar_shadows_child_port
(uhdm2rtlil, both modes). Probe only-fresh: the implementer's 79 and this
directory's 85 cases, all equal. sv-tests: no mover.

## Content scan against the control sweep of 1bea6bcdb

375 pairs moved content: 164 ONLY_SWEEP (the new cases of r11u668repro and
v11u668repro), 10 the gate's conversions (GenRegionMultiItem and the four
uhdm2rtlil rows, both modes), and 201 others: surelog ApbSlave (STRICT_NOTEQUAL
col), MiniAmiq, Scoreboard (default), SeqDriver, SimpleUVM, Tnoc (RAW),
uhdm2rtlil ibex_* (18 rows) and prim_lfsr_perm, both modes, 157 sv-tests
rows (UVM and constraint rows of chapter-16 and chapter-18, the generated UVM
classes and examples, the UVM testbenches, uvm_files, tnoc), and one probe
case (r11u123canon t07, RAW). Every one of them is checkout-path noise: the
pristine binary rerun in this worktree on the row's own command line
(absolute output path) reads STRICT_EQUAL under `uhdm-strictcmp
--canon-fullname 2` against the gate's database in 201 of 204 reruns, and
the three walks too large for it (Tnoc both modes: byte-identical; sv-tests
tnoc: STRICT_EQUAL under the raw walk); the probe case is byte-identical to
this tree's `R11U668_OFF=1` sweep. No open row moved.

## Slips

- The first held-out run used relative case paths and produced nothing; rerun
  with absolute paths.
- Two cells were invalid SystemVerilog as first written (ma04 `^m[a]` on an
  array, wa09 a part-select out of range); rewritten, both equal.
- The first build of fix 2 also dropped the law's concatenation abstention
  and read implicit and explicit conversions alike: ga03 gained a constant
  under the operation where golden's has no parent, ga08 kept the wrong fold
  (idnew keys); the second build restored the abstention and treats an
  explicit cast as a parent. That build then lost the instance-array folds
  (g12, ga21, ga37: the element actual is not the recorded expression); the
  third build added the fallback on the UHDM parent. Three builds in all.

## Landing check (master, land-change 1a)

On the landing binary (the verified patch on the head after passes
669 and 667; the save collects what no walk reaches): the 21 held-out
cells of `landing/` and the first pair of every law's clause table, 39
cells, in both modes. Every run exits 0. Per mode: 21 cells convert to
STRICT_EQUAL, 9 were and stay equal, 9 stay open (one of them, two
elaborated, now differs in strict fields only). No per-key count rises
above golden's and the base's in any cell, no new object without a
parent; reached objects beyond golden over all cells fall from 528 to
156, and golden's objects a cell lacks rise in none. The dump of five
cells is longer against golden's than the base's was (`landing/c01`,
and elaborated `landing/c03` and three clause cells that now read
STRICT_EQUAL): the printer orders golden's weakly referenced typespecs
differently; by objects each is nearer or equal.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog: 2 conversions (GenRegionMultiItem, both modes).
uhdm2rtlil: 8 conversions (bit_typed_memory_genscope,
gen_region_bare_always, genscope_unpacked_array_inst_driven_dynread,
genvar_shadows_child_port, both modes). Downstream and sv-tests: no
row changed. Probe: 164 new cases, all equal. Content scan against
the control sweep: the ten converted rows moved; no open row moved.
