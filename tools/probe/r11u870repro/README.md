# Pass 870 (implementer): a `randsequence` inside a written block

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Step 0 (measured on the base binary, before any source edit)

Base: the pushed head 2124cf8e4b, its build (pristine). Rows run the gate's way
(`scripts/verify_golden.py --corpus surelog --mode default --filter 'chapter-18/18\.17'`,
golden from the cache, corpus of the main checkout), then uhdm-cmp, the strict
comparator and the object-key listing (idlist23, every object, keys = kind, name,
line:col, parent kind and name) of golden against ours.

| row (default mode) | exit | chain | first difference | keys golden-only / ours-only |
|---|---|---|---|---|
| GoogleSet1Of6 18.17.6--aborting-productions-break-and-return_1 | 0 | CMP_NOTEQUAL | `begin` under `begin`, RHS `<null>` | 4696 / 2458 |
| GoogleSet2Of6 18.17--random-sequence-generation-randsequence_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet2Of6 18.17.2--if-else-production-statements_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet2Of6 18.17.5--interleaving-productions-rand-join_3 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet3Of6 18.17--random-sequence-generation-randsequence_3 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet3Of6 18.17.1--random-production-weights_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet3Of6 18.17.4--repeat-production-statements_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet3Of6 18.17.5--interleaving-productions-rand-join_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet3Of6 18.17.7--value-passing-between-productions_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet4Of6 18.17.2--if-else-production-statements_3 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet5Of6 18.17.3--case-production-statements_1 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| GoogleSet5Of6 18.17.6--aborting-productions-break-and-return_3 | 0 | CMP_NOTEQUAL | same | 4696 / 2458 |
| the eight `_0` / `_2` twins | 0 | CMP_EQUAL, STRICT_EQUAL | - | 3 / 0 |
| 18.17.2 `_0` `_2`, 18.17.3 `_0`, 18.17.6 `_2` | - | SLANG_REJECT | not ours | - |

The testflags mode of these commands writes no database in either tool (nothing to do).

### The 4696 / 2458 keys are the UVM package's, and every EQUAL UVM row has them

The brief's lead (typespecs of the package owned by another parent in THESE designs)
does not hold. The EQUAL UVM row GoogleSet1Of6 18.16--random-weighted-case-randcase_1
(the same `class env extends uvm_env` / `task run_phase` / nested `begin` shape, with
`x = F();` where the 18.17 rows hold the randsequence) reads 4695 / 2458 keys between
its golden and ours, the same `bit_typespec 'uvm_field_flag_t' ^ref_typespec` against
`^parameter`, the same parentless constants of ours. Golden of 18.17.6_1 against golden
of 18.16_1 differs by 54 / 73 keys (the test's own lines). Taking the EQUAL row's
golden-only and ours-only key sets away from each 18.17 row's, EVERY ONE of the
twelve rows is left with exactly one key:

    golden-only:  sequence_decl 'main' <line of the randsequence>:7 ^begin ''
    ours-only:    (none)

So the package-wide distance is the background every UVM row carries (the comparators
read it equal: parents of shared typespecs and objects no walk judges); it is not
this pass's mechanism and not touched here. The twelve rows hold ONE difference.

(The reader's `Internal Error: adding wrong object type (sequence_decl) in a stmt group!`
is printed while reading the golden of a PLAIN twin, `_0`: there Surelog put the
sequence_decl into the function body's statement vector; it is not printed for the
twelve UVM rows, whose sequence_decl stands in a begin's vpiSequenceDecl.)

### Regrouping by mechanism

Surelog (CompileStmt.cpp:903) compiles EVERY `randsequence` statement to a
`sequence_decl` named by the production identifier in its parentheses. What becomes of
that object is decided by the container that receives it:

* `paSeq_block` (a WRITTEN `begin ... end` / `begin : n ... end`, CompileStmt.cpp:370-377)
  tests the compiled item for `uhdmsequence_decl` and files it in the block's scope
  `Sequence_decls` (parent the block), as a declaration: the block's statement list
  keeps every other statement.
* every other receiver puts it where a statement goes: `paPar_block` (fork, CompileStmt
  :447-470, no such test) pushes it into the statement vector; a subroutine body the
  same; a single-statement slot (an `if` arm, `initial`, a loop body) takes it as its
  statement. UHDM's `stmt` group refuses it (the reader drops the WHOLE vector that holds
  it, ERR:UH0703 in Surelog's log for a slot): a fork and a subroutine body list nothing,
  a slot holds nothing.

| mechanism | rows | nearest row | after it |
|---|---|---|---|
| M1 randsequence in a written begin: golden files a sequence_decl in the begin's vpiSequenceDecl, ours writes nothing | all 12 | all at 1 key beyond the UVM background | nothing (the background only) |
| M2 randsequence in a written fork: golden's fork lists no statement, ours lists the others | 0 suite rows (grid only) | - | - |

The minimal source of M1: tools/probe/r11u870repro/cases/SQ/a04_class_task_nested
(no UVM: a class task holding `y = 0; begin randsequence ... if (...) ...; end y = 3;`),
golden 6 dump lines from ours: the `sequence_decl` alone.

The existing texts of pass 401 (StmtEmit.cpp: the implicit block dropped, the
RandSequence arm writing nothing, the subroutine-body list cut of randSeqListRule401v)
are the "every other receiver" half of the same Surelog step; the written begin is the
half that was never written (v11u401repro README, residue 2: RS vs01, vs02, vs03, vs08).

What the eight sub-clauses of 18.17 hold (rand join, weights, repeat, case, if-else,
break/return, value passing): nothing of them reaches golden (the sequence_decl carries
only its name and span), so they convert together with M1.

Neither pin move made these rows: the shape is Surelog's (CompileStmt.cpp:370 and :903
at v2.3), and slang v12.3 gives the same implicit randsequence block as before. The
written-begin half was open since pass 401 (its verifier's residue 2).

## The laws (src/StmtEmit.cpp, `case StatementKind::Block`, the written-block arm)

One question every statement list asks of an element: `randSeqItem870` (slang binds every
randsequence in an implicit block of its own; the element is that block or the bare
statement). randSequenceDropped401's list cut (the subroutine body) now asks the same
function; its bytes do not move (pass 401's cases, both views, byte for byte: below).

* **§ randSeqBeginScopeDecl870** (`R11U870_RSBEGINDECL_OFF`) — a randsequence that is an
  item of a WRITTEN `begin` / `begin : n` is a `sequence_decl` in the block's
  vpiSequenceDecl: name = the production identifier written in the parentheses (none: no
  name), full name = the block's prefix joined with it (`joinRef`, as the block's
  variables: `work@top.main`, `work@top.nb.main`, `work@C::t::main`, `p::t::main`,
  `F.main`, `work@top.gb[1].main`; no name: the block's own), parent = the block, span =
  `randsequence` keyword to the end of `endsequence` (a label before it excluded). Nothing
  else is written for it; the block's other items are listed as before. Surelog:
  CompileStmt.cpp:903 (the object) and :370-377 (paSeq_block files it as a scope decl).
* **§ randSeqForkListLost870** (`R11U870_RSFORKLOST_OFF`) — a WRITTEN fork / named fork
  whose list holds a randsequence item lists NO statement (those before and after it, the
  declaration initializers' assignments included); it keeps its variables, name and join
  type. Surelog: paPar_block (CompileStmt.cpp:447-470) has no sequence_decl test and
  pushes it into the statement vector, which UHDM's stmt group refuses whole (the same
  refusal that empties a subroutine body, randSeqListRule401v). The items are still
  emitted and left unlisted (golden mints them).

`R11U870_OFF` drops both. Switch-off identity: every grid cell, both views, with
`R11U870_OFF=1` (parse view) and the two switches (elaborated view) is byte-identical
to the base binary (26 of 26 cells each, measured on the first build).

Clauses and their pairs: CLAUSES (every pair differs in the named property alone).

## The grid (tests/probe/r11u870repro/cases/SQ, tools/probe/r11u870repro/cases/SQ)

Sites a randsequence can stand at, both views (`-parse` / `-elabuhdm` against ours and
`--elabuhdm`), golden against base and final, chain verdict and object keys:

| cell | site | base (parse / elab) | final (parse / elab) |
|---|---|---|---|
| a01_init_mid | initial begin, items before and after | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a02_init_inner_only | a begin whose only item is the randsequence | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a03_init_named | `begin : nb` | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a04_class_task_nested | class task, nested begin (the rows' shape, no UVM) | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a05_class_ext_task_nested | the same in a class that extends another | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a06_func_nested | file-level function, nested begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a07_fork | fork, items before and after | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a08_if_arm_block | if arm begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a09_if_arm_direct (tools/probe) | if arm, the statement itself | STRICT_EQUAL / STRICT_EQUAL | same bytes |
| a10_loop_block | for body begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a11_two_rs | two randsequences in one begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a12_decl_block | a begin with a declaration | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a13_noname | `randsequence()` | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a14_class_task_direct | class task body directly | STRICT_EQUAL / STRICT_EQUAL | same bytes |
| a15_mod_task_nested | module task, nested begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a16_always_block | always begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a17_gen_for | generate for, three iterations | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a18_rs_last | randsequence as the last item | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a19_ctor_nested | class constructor, nested begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a20_fork_decl | fork with a declaration initializer | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a21_named_fork | `fork : nf ... join_any` | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a22_fork_begin | a begin inside a fork | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a23_fork_only | a fork whose only item is it | STRICT_EQUAL / STRICT_EQUAL | same bytes |
| a24_labeled_rs | `lbl: randsequence` | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a25_pkg_task_nested | package task, nested begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a26_mod_task_direct | module task body directly | STRICT_EQUAL / STRICT_EQUAL | same bytes |
| a27_if_arm_block_only | if arm begin holding only it | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a29_iface_initial | interface initial begin | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a30_gen_if_fork | generate-if, fork with an unsized literal | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| a31_init_inner_two | a begin holding it and one more item | CMP_FAIL / CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |

Coverage: golden shows the behaviour (a sequence_decl in a begin, or a fork's list lost) in
26 cells; the laws reproduce it in 26. Right on the base and wrong after: 0. Cells with an
object key (kind, name, line:col, parent kind and name) that neither golden nor the base
has: 0 of 30 in each view (idlist23). Surelog's log is free of `ERR:` / `SNT:` in every
cell but a09 (ERR:UH0703, the refusal of the sequence_decl in the if arm's slot itself:
coverage, not a pair side; kept under tools/probe), slang's free of errors.

Unreached objects (not deciding): in the fork cells (a07, a20, a21, a30) golden's file
keeps the fork's unlisted items (7 keys in a07: the two assignments, their constants and
refs, the sequence_decl, all unreached on reading); ours collects them at save. Base: 1
key (the sequence_decl) from golden, final: 7. The same as pass 401's subroutine-body
cells, which read this way on the base (a14 7 keys, a26 10 keys).

Invariants of the grid and the cell that flips each: the production list form (a01 one
production, a18 two), the name written or not (a13), a label (a24), a named block (a03),
the block's other items before / after / none (a01, a18, a02), declarations (a12, a20),
the scope kind (module a01, interface a29, class a04/a05/a19, package a25, file-level
function a06, generate a17/a30), the receiver (begin, fork, named fork, if arm, loop, task
body, slot), two randsequences (a11). Not varied: a macro-expanded randsequence (the
span goes through setLoc as every other statement's).

## Neighbours

Pass 401's randsequence cases (tests/probe/r11u401repro/cases/RS, tests/probe/v11u401repro
/cases/RS, tools/probe/v11u401repro/cases/RS), both views: rs01, rs02, vs04-vs07 byte for
byte the base's; the verifier's four residues vs01, vs02, vs03, vs08 (its residue 2, the
randsequence in a procedural block) move CMP_FAIL -> STRICT_EQUAL in both views.

## Rows after the laws

The twelve rows: CMP_EQUAL, STRICT_EQUAL; their key distance is now 4695 / 2458, exactly
the EQUAL UVM row 18.16 randcase_1's background (base 4696: the one sequence_decl). The
eight twins: byte-identical databases. What is left in the twelve rows: nothing.

## Gate (final binary, stages probe surelog uhdm2rtlil svtests; exit 0)

Predicted before the gate: the twelve Surelog rows convert, the probe stage gains this
pass's 29 cases as fresh EQUAL rows and no other case moves, no uhdm2rtlil or sv-tests
row moves (every other randsequence source of the suites stands in a subroutine body).

    probe      regressions=0 conversions=0 changes=0 only-fresh=29 only-committed=0
    surelog    regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

The twelve CONVERSION lines are the twelve rows of the step 0 table (default mode,
CMP_NOTEQUAL -> CMP_EQUAL). Evidence cells: 4 deaths, the two cells listed in
results/known_deaths.txt (inside pinned slang), none of this pass.

## Slip

The first step 0 run started `scripts/verify_golden.py` from this worktree without the
main checkout's `SURELOG_ROOT`: the UVM rows' golden key holds the corpus location, the
cache missed, and the harness ran Surelog on the 24 rows of chapter 18.17 (two at a time,
it finished, the harness stored the goldens under the worktree's location keys). Every
measurement above is from the second run with `SURELOG_ROOT` set (all goldens from the
cache, the same keys as the control sweep).
