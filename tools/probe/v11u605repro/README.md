# Verification of pass 605 (v11u605repro)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Base 08af23f66 with the implementer's patch (tools/probe/r11u605repro).

## Verdict

| law | verdict |
|---|---|
| § predWalkThroughEarlyParented605 (R11U605_PREDWALK_OFF) | ACCEPT-WITH-FIX: two clauses golden shows were missing (below) |
| § cloneBareBuiltinIsMethodCall605 (R11U605_BAREBUILTIN_OFF) | ACCEPT (one named abstention added: a named import's copy) |
| § predLateExprOperand605v (R11V605_LATEEXPR_OFF, verifier fix) | new, under § 605's walk |
| § predWalkRandcaseBreaks605v (R11V605_RANDCASE_OFF, verifier fix) | new, under § 605's walk |

Both fixes run only while § predWalkThroughEarlyParented605 is on
(`on605 && fixOn(605, ...)`), so `R11U605_PREDWALK_OFF` and `R11U605_OFF`
still give the base's walk.

## What broke (pristine right, implementer's binary wrong)

Judged by the reference comparison (tools/objcmp.py: every ref_obj /
ref_var / method_func_call / func_call keyed by its header and its parent's
header, its `vpiActual` header compared golden / pristine / patched; every
object counted golden / pristine / patched), never by a verdict.

1. A cast or a bare concatenation in a predicate.  Golden v1.94 binds a
   name under `int'(..)`, `signed'(..)`, `32'(..)`, `t'(..)`, a nested cast
   or `{..}` LATE (the package entry wins) in every predicate: an `if`
   predicate, an assertion, a `while` / `do-while` condition, a `repeat`
   count.  A replication `{2{..}}` keeps the formal.  Surelog compiles a
   cast operand with `pexpr = nullptr` (CompileExpression.cpp:3401) and a
   primary concatenation's operands before the operation is parented
   (:4176-4193); a replication is parented first (:4210-4220).  The
   implementer's law made the loop conditions early and the if / else /
   loop arms transparent, so 50 cells moved from golden's package entry to
   the formal (sh_cast_*, x_c*, x_cat_*).  The `if`-predicate cells at the
   top were wrong on pristine too (a gap of § 81).
   Fix: § predLateExprOperand605v, `R11V605_LATEEXPR_OFF`, in
   `condPredEarlyBound81`: below the predicate a CastExpression,
   SignedCastExpression or a ConcatenationExpression that is not the list
   of a MultipleConcatenationExpression returns "late".
2. A `randcase` item above the predicate.  Golden takes the package entry
   (randcase items are compiled under a case_stmt not parented yet,
   CompileStmt.cpp:1531-1566).  The implementer's walk made the arms around
   it transparent, so 28 cells (if / while / repeat / do inside a randcase
   item, in a task and a function, and an if inside a randcase inside an if)
   moved to the formal.
   Fix: § predWalkRandcaseBreaks605v, `R11V605_RANDCASE_OFF`: above a
   predicate a RandCaseStatement breaks the chain.

After the fixes: 0 references or objects moved away from golden in 2508
grid cells.

## Held-out grid (tools/gA.py, gA2.py, gA3.py, gB.py; tools/run.sh, tab.sh)

Built from the construct's axes; names `cs` (shadowed), `c`, `x`, `a`, `rv`
(none of the implementer's).  Binaries: pristine (base), p605 (the
implementer's), v (verified).  Columns: cells slang accepts; cells where
every reference is golden's on v; the same on pristine; cells where p605
added a reference or object away from golden (breaks); the same on v; cells
still holding a wrong reference on v; cells the pass moved to golden.

| axis | cells | all refs golden (v) | (pristine) | breaks p605 | breaks v | still wrong v | fixed |
|---|---|---|---|---|---|---|---|
| A1 n: two enclosures nested, both orders (15 x 14) x if / while | 420 | 420 | 202 | 0 | 0 | 0 | 218 |
| A1 n3: three deep | 24 | 24 | 16 | 0 | 0 | 0 | 8 |
| A1 s: 19 enclosures x 21 positions (unique / priority if, assertion action block, else-if depth 3, case inside, for init / cond / step, ternary, return) | 399 | 399 | 251 | 0 | 0 | 0 | 148 |
| A1 t: task: fork, wait, delay, @, randcase, case inside x wait / # / @ / randcase weight | 81 | 76 | 55 | 2 | 0 | 5 | 21 |
| A1 sh: predicate shape (bare, op, !, same twice, ternary, call, parens, inside, cast, $bits, reduction, &&, member, select, method, size(), foreach array, assignment in condition, return) | 155 | 145 | 93 | 5 | 0 | 10 | 52 |
| A2 x: shapes 2 (casts of 6 forms, concat, replication, streaming, index, selects, unary, **, $clog2, $countones, inside range, $size, nested call) x if / while / repeat / assignment x top / else / for | 240 | 230 | 161 | 45 | 0 | 10 | 69 |
| A2 y: event expressions, delays, wait x 6 enclosures | 66 | 44 | 41 | 0 | 0 | 22 | 3 |
| A2 z, zf: randcase enclosures (task, function) | 50 | 50 | 38 | 26 | 0 | 0 | 12 |
| A3 q, qc: cast / concat / replication in case expr, case item, assert, do, else-if, call arg; contexts | 240 | 240 | 157 | (not run) | 0 | 0 | 83 |
| A3 r: randcase nesting x 8 positions | 56 | 56 | 40 | (not run) | 0 | 0 | 16 |
| A1 c, ct: contexts (package function, TF-item local, class method in body, static, out-of-body, constructor, nested class, module, interface, program, $unit, generate; task) | 300 | 280 | 236 | 0 | 0 | 20 | 44 |
| A1 e: shadowed entry (parameter, localparam, class handle, typedef, function, enum constant, string, imported from another package) | 81 | 81 | 61 | 0 | 0 | 0 | 20 |
| A1 d: formal direction (output, inout, ref, const ref, default) | 45 | 45 | 20 | 0 | 0 | 0 | 25 |
| A1 b, i: block local, loop variable; no / two importers | 17 | 17 | 13 | 0 | 0 | 0 | 4 |
| B r: receiver (queue, dynamic, associative, fixed, string, enum, class handle, event, mailbox, struct, queue of struct, packed) x builtin x 7 positions; statement forms | 241 | 241 | 241 | 0 | 0 | 0 | 0 |
| B h, i: homes (function, task, class in body, static, out-of-body function / task, constructor); importers (module, 1 / 2 / 3 packages, named, export chain, $unit, none, chain) | 48 | 45 | 45 | 0 | 0 | 3 | 0 |
| B b, w: receiver binding (local, formal, block, named block, static, package variable, shadowed, property in / out of body, this., obj., select, foreach key); with clause, parens, two, default argument, called / never called | 45 | 44 | 44 | 0 | 0 | 1 | 0 |
| total | 2508 | 2437 | 1714 | 78 | 0 | 71 | 723 |

Step B is judged on objects (references do not move there): the
method_func_call count golden / ours per cell.  Golden converts in 230
cells; v reproduces 227 (226 by count, plus w_with whose count differs by a
pre-existing parent of the `with` operation); the 3 others are a named
import's copy (abstention below).  Where golden does not convert (104
cells) v adds nothing.  No ref_obj or func_call left loose in the dumps:
objAddedBad = objRemovedBad = 0 in every cell.

Wrong on v, golden has what ours lacks (coverage gaps, named, not fixed):
- `@(cs)` / `@(posedge cs)` / `@(cs or c)` / `@(c iff cs)` / `@(cs + 1)`:
  golden keeps the formal (an event expression is early); ours takes the
  package entry on pristine and v alike (27 cells).  Residue:
  tools/probe/v11u605repro/cases/y_ev_top.
- `$bits(cs)` in a predicate: ours writes the reference twice where golden
  has one (pre-existing; the pass moves both copies to golden's io_decl:
  toward).  Residue: cases/x_bits_top_wh.
- Step B under a named import (`import p::f;`): golden converts in the
  copy; ours names that copy's locals `imp1::f::..` (golden `p::f::..`)
  and does not convert.  Residue: cases/i_que_pn (CLAUSES abstention).
- Program context (`g`'s return reference duplicated) and the `with`
  iterator `item`: unrelated to the pass.

## Switch identity (bytes)

On 2693 cells slang accepts (the four grids, the implementer's 170 cases
and residues, r10uvm81repro, r10uvm148repro): `R11U605_OFF=1` gives the
pristine binary's bytes in 2693 of 2693.  `R11U605_PREDWALK_OFF` gives
pristine bytes in every cell where step B does not act (2427); the 266
where it differs are exactly the cells where `R11U605_BAREBUILTIN_OFF`
gives pristine bytes (no cell needs both laws).  `R11V605_LATEEXPR_OFF`
acts in 188 cells, `R11V605_RANDCASE_OFF` in 78, both only where step A
acts.  `condPredEarlyBound81` with the switch set: the new arms all require
`on605`, the base's `if (!inPred)` arm is reached as `else if (!inPred)`
and its `else` arm unchanged; the switch is read once per call.

The older cases: r10uvm81repro/{c5_bindpos81, c7_uvminit81,
v81d_earlybound}, r10uvm148repro/{g148_a_prod, g148_e_early} change bytes,
STRICT_EQUAL on both binaries, 2 / 3 / 2 / 2 / 3 references moved TO
golden, 0 away; c4, c6, g148_b, g148_d identical bytes.

## SimpleUVM reproducibility

Five runs of the pristine binary and five of the implementer's binary
(same arguments as the gate, one work directory): ten identical databases
(one md5, identical uhdm-dump), and the patched bytes equal the pristine
bytes.  Not reproducible between runs: not observed.  A likely cause of the
implementer's difference: some databases depend on the length of the `-o`
path (measured on four uhdm2rtlil rows, below), so runs written to
different paths can differ.

## Clauses

The implementer's CLAUSES lines 1-25 hold (pairs reread; minimal).  Added:
the four B lines of the two fixes and the abstention of step B under a
named import (tools/probe/r11u605repro/CLAUSES).

## Sample of the converted sv-tests rows (reference comparison)

28 rows, golden / pristine / verified, the whole database: 12 of the 131
STRICT_NOTEQUAL -> EQUAL rows (chapter-16 3, chapter-18 4, generated 3,
testbenches 2) and the 16 uvm-examples rows that were DIFFERENT.
- References or objects the pass moved away from golden: 0 in 28 rows.
- References moved to golden: 2 per row (the two `cs` of `uvm_init`); in
  the uvm-examples rows also `q.max` -> method_func_call (object level).
- References still wrong on the verified binary although the row reads
  EQUAL (the verdict does not see them): a reference present on both sides
  with another actual: 4 in each 1800.2 row (`val` of
  `uvm_reg_single_bit_bash_seq::bash_kth_bit`, golden bit_var, ours a
  bit_select); 46 to 340 in the uvm-examples rows (UVM 1.2).  Besides
  these, about 300 (1800.2) to 4000 (uvm-examples) references sit under
  another parent (an index inside a hier_path: golden's parent the
  hier_path, ours the bit_select) and pair up one-sided in the comparison.
  That is what the next pass on the UVM chain inherits.
- uvm_param_vif_config_db: uhdm-cmp's first difference on pristine was
  `method_func_call (max)` uvm_printer.svh:1527 (step B); on the verified
  binary uhdm-cmp reads equal: the difference is gone, the row stops at the
  strict difference the implementer named (`string_in` bound to another
  importer's io_decl).

## Prediction for the gate (written before it ran)

- probe: regressions=0; conversion r10v182repro/v182_g_names; only-fresh
  190 (the implementer's 170 and these 20 cases, all EQUAL).
- surelog: regressions=0, no verdict moves.
- uhdm2rtlil: regressions=0, no mover.
- sv-tests: regressions=0; the implementer's 147 conversions (131
  STRICT_NOTEQUAL -> EQUAL, 15 DIFFERENT -> EQUAL, uvm_param_vif_config_db
  DIFFERENT -> STRICT_NOTEQUAL); nothing outside the 152 UVM targets.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0.

    probe       regressions=0 conversions=1   changes=0 only-fresh=190 only-committed=0
    surelog     regressions=0 conversions=0   changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0   changes=0 only-fresh=0 only-committed=0
    sv-tests    regressions=0 conversions=147 changes=0

Observed = predicted: probe r10v182repro/v182_g_names NOT_EQUAL -> EQUAL and
the 190 new cases EQUAL; sv-tests the same 147 rows as the implementer's
gate (131 STRICT_NOTEQUAL -> EQUAL: chapter-16 24, chapter-18 63,
generated 33, testbenches 11; 15 uvm-examples DIFFERENT -> EQUAL;
uvm_param_vif_config_db DIFFERENT -> STRICT_NOTEQUAL); no mover outside the
targets.  uvm_tb_build_ss_tb TIMEOUT as in the baseline.

Bytes moved with the verdict unchanged (pristine against the verified
binary, same arguments, an output path of the same length):
- uhdm2rtlil: 0 of 604 rows whose source holds a package.  Four rows
  (struct_param_func_config default and testflags,
  ff_whole_array_reset_varselect_elem_write testflags,
  genfor_local_unpacked_array_pattern_assign testflags) first read
  "moved": they do not move between binaries; their database depends on
  the length of the `-o` path (struct_param_func_config: the names of
  two ref_typespec objects; the others: the serialization only).  Pristine
  and verified give the gate's bytes when written to a path of the same
  length.  A finding for the harness, not for this pass.
- Surelog suite: BuildUVMPkg (CMP_EQUAL): the two `cs` references of
  `uvm_init` move to golden's io_decl (2 fixed, 0 away).  MiniAmiq and
  SeqDriver: `q.max` in the importer's copy of `uvm_table_printer::emit`
  becomes golden's method_func_call, the minted func_call goes (0
  references or objects away from golden).  Scoreboard, SimpleUVM: same
  bytes.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 600, 603 and 602 (no
conflict; none of them stands in the two source files). Judge: the
reference and object comparison of this directory
(`tools/objcmp.py`: every reference's actual and every object count,
keyed by content, golden v1.94 against the base binary (the head)
against the landing binary), never the verdict.

Pairs rerun: the 43 cells of the B lines of
`tools/probe/r11u605repro/CLAUSES`: 21 cells go to STRICT_EQUAL (17
from a deeper strict walk, 4 from a uhdm-cmp difference), 20 keep the
base's bytes and were STRICT_EQUAL (among them the cast, concatenation
and randcase cells of the verifier's two fixes), 2 are not equal
before and after with the base's bytes. Over the 43: 136 references,
17 wrong on the base, 0 on the landing binary; 0 introduced, 0 objects
added beyond golden or removed below it.

Held-out cells (cases/landing, 24): the two laws inside functions the
grids did not build: two formals under two predicates (w01); the same
name in a predicate and in an assignment (w02); `do`, `repeat` and
`forever` in one task (w03); an if in a for in an if, a while in a
case item in an else (w04, w05: golden's late binding, unchanged);
predicates that call another package function, with a conditional and
logical operators (w06, w07); a class method in body and out of body
(w08, w09); a class handle formal and the shape of `uvm_init` (w10,
w11); an automatic and a static function (w12); two packages with the
same names (w13); the same function in a module (w14); two built-ins
in one expression, in an if and a loop, as an index and an argument,
enum methods, a dynamic and an associative array, the bare and the
parenthesized form side by side (w15 to w20); two importing packages
(w21); a class method under an importer (w22); both laws in one
function and in an out-of-body method (w23, w24).

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 15 (7 from a deeper strict walk, 8 from a uhdm-cmp difference) |
| STRICT_EQUAL before and after, one reference moved to golden's actual (w02) | 1 |
| the base's bytes, STRICT_EQUAL before and after | 7 |
| not equal before and after at another object (w17: a built-in as an index) | 1 |
| references the landing binary binds away from golden | 0 |

Over the 24 cells: 16 references wrong on the base, all 16 golden's on
the landing binary; 0 introduced; 0 objects added beyond golden or
removed below it. One first draft was replaced (slang rejects a
built-in on a fixed-size array).

### The landing gate

Exit 0, `regressions=0` in the five stages. Probe: one conversion
(`r10v182repro/v182_g_names` NOT_EQUAL to EQUAL) and 190 new cases,
all EQUAL. Surelog suite and uhdm2rtlil: no verdict moves. sv-tests:
147 rows move, the 147 the verifier read: 131 STRICT_NOTEQUAL to
EQUAL, 15 DIFFERENT to EQUAL, `uvm_param_vif_config_db` DIFFERENT to
STRICT_NOTEQUAL. The stage now reads 1936 EQUAL, 18 DIFFERENT, 1
STRICT_NOTEQUAL; `uvm_tb_build_ss_tb` is the TIMEOUT the baseline
records.

Bytes against the control sweep: BuildUVMPkg, MiniAmiq and SeqDriver
in the Surelog suite (both modes each; verdicts unchanged), nothing in
uhdm2rtlil, nothing in the downstream stage.
