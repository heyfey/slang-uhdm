# Pass 870 (verifier): a `randsequence` inside a written block

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

Verdict: **ACCEPT-WITH-FIX**. randSeqBeginScopeDecl870 ACCEPT with one fix (the full
name in an out-of-block method body, § randSeqOobBodyChainName870v); randSeqForkListLost870
ACCEPT with one abstention (a `disable` of an enclosing scope inside the fork, elaborated
view, § randSeqForkDisableAbstain870v); `randSeqItem870` ACCEPT.

Base: the pushed head d2dcb9e7da; the implementer's patch moved onto it by the master
(no conflict; the pass touches src/StmtEmit.cpp only, which passes 865 and 866 did not
touch). Binaries: base = the slot's pristine build, rebased = the implementer's patch on
this base, verified = this tree's build (both fixes).

## 1. Reproduction (implementer's grid, 30 cells, both views)

Every claim of the implementer's grid table reproduced on the rebased binary: 26 cells
CMP_FAIL on the base and STRICT_EQUAL after, in both views; a09, a14, a23 and a26 equal
before and after with the same bytes. Exit status 0 for our binary, `uhdm-dump` and both
comparators in every cell. With `R11U870_OFF=1`, and with the two switches together, the
bytes equal the base's in 30 of 30 cells in each view. a25 reads STRICT_NOTEQUAL under
`--parent 1` only (the parent of a package `int_typespec`): background, not the pass.

## 2. Is a rule written twice (master item a)

* `randSeqItem870`: one test, read at three sites (the begin's filing, the fork's
  scan, pass 401's subroutine-body cut). Written once.
* § randSeqBeginScopeDecl870: one lambda, called for a list item and for a begin's
  single body. Written once.
* "A statement list that is not a written begin's and holds a randsequence lists
  nothing" stands at two sites: the fork (randSeqForkListLost870, an early `return b`)
  and the subroutine body (pass 401's randSeqListRule401v). They are NOT one decision
  in bytes, and merging them would move pass 401's output. The difference is this. The
  fork still emits its items and leaves them unlisted. The body cut `break`s and emits
  nothing. Golden keeps what an unlisted item makes outside the list: X x09 (a disable
  in a lost fork) holds golden's REACHED implicit net `work@top.sib`, and ours has it
  because the fork emits. X x08 (a disable inside a task body that also holds a
  randsequence) holds golden's net `work@top.tb`, and ours lacks it on the base and
  after (same bytes): pass 401's residue, not this pass's. The merge (emit, do not list,
  in the body too) is the next step for pass 401's rule; it was not done here.
* The early `return b` skips only the last six lines of the Block case (the
  `Stmts(stmts)` calls). The guards above it are RAII. Cells over what the return skips,
  all STRICT_EQUAL in both views: f01 (named fork, end label), f02 (attribute), f03
  (typedef and initialized variable, `join_none`), f04 (`join_any`), f05 (fork in a
  class task), f06 (fork in a generate loop), f07 (a fork nested in the lost fork), f08
  (`wait fork` / `disable fork` after), f11 (fork in a function), f12 (a task call in
  the fork), f13 (two instances).

### Receiver table (golden / base / verified, both views)

| receiver | cell | golden | base | verified | law |
|---|---|---|---|---|---|
| written begin | a01, many | sequence_decl in vpiSequenceDecl | none | = golden | randSeqBeginScopeDecl870 |
| named begin | a03, s03 | same | none | = golden | randSeqBeginScopeDecl870 |
| begin of a production's code block of an outer randsequence | r19 | the outer one filed, the inner absent | none | = golden | randSeqBeginScopeDecl870 |
| fork / named fork | a07, a21, f01-f13 | list lost, items emitted | listed | = golden | randSeqForkListLost870 |
| fork with a disable of an enclosing scope (elab view) | x05, x07, x10, x11, f09 | list lost, block refs bound to the instance var | listed, binding right | base's bytes (abstains) | randSeqForkDisableAbstain870v |
| function / task / class method body | r01, r02, a14, a26 | lists nothing | = golden | same bytes | randSeqListRule401v |
| constructor body | r03 | lists nothing | lists the others (emitCtorBody27) | same bytes (residue) | none |
| begin in a constructor | a19, o02 | filed | none | = golden | randSeqBeginScopeDecl870 |
| initial / always / final slot, if / else arm, case item, randcase item, for / foreach / while / do / repeat / forever body, wait, event and delay control, labeled slot, generate initial | a09, r04-r18, r20, r26 | holds nothing, golden written with ERR:UH0703 | = golden | same bytes | randSequenceDropped401 |
| out-of-block method's begin | b08 | `K::t.go` | none | = golden after the fix | randSeqOobBodyChainName870v |

The single-slot goldens carry `ERR:UH0703` (the harness takes them as no golden), so
those cells stay under tools/probe as coverage. A sequence or property is no receiver.

### `randSeqItem870` true for any Block whose body is a RandSequence (master item a)

The only Block whose body is a bare RandSequence is slang's implicit one. A written
`begin randsequence ... end` keeps the implicit block inside it (r21 inside a fork, r22
inside a task body, r23 begin in begin, r27 named begin in a task body: all filed in the
written begin, STRICT_EQUAL). A labeled randsequence (`lb:`) in a begin (a24), in a fork
(r24) and as a slot (r26) behaves as unlabeled, and `lb` is no scope in golden. An
attribute in front (r25) behaves the same.

## 3. Attack grid (tests/probe/v11u870repro/cases/V, X, RS; tools/probe/v11u870repro/cases/V, X)

88 cells written for this pass (the 4 RS copies are pass 401's verifier residues), each
in both views with golden from Surelog under the memory and time caps. Axes: receiver
(r01-r27), name and scope (b01-b17: a first production that is not the named one, an
escaped name, a named fork with a named begin, a package class, a parameterized class
and its specialization, a nested class, static and automatic methods, an extern method,
a module function, a program, two generate forms, two instances, two randsequences with
declarations between, the same name twice, an interface task), span (s01-s05: lines, a
comment, an end label, a macro for the keyword, a macro for the whole statement),
nothing else (n01-n04: a call, a local, break and return, rand join in productions),
the begin's other items (o01-o05: an initializer before it, `super.new` then a begin,
`this.d = new[3]` beside it, a declaration only, two randsequences only), the fork's
tail (f01-f13), and the disable family (x01-x13).

Result on the verified binary, both views, of 112 cells (the implementer's 30, mine 82
at that point; x12 and x13 came after, both STRICT_EQUAL):

* STRICT_EQUAL: 110 of 112 in the parse view (CMP_FAIL: r03, x08), 105 of 112 in the
  elaborated view (CMP_FAIL: r03, x08 and the five abstention cells x05, x07, x10, x11,
  f09). Base: STRICT_EQUAL in 25 cells per view (the controls and the slot cells).
* Right on the base and wrong after: 0.
* Cells with an object key (kind, name, parent) that neither golden nor the base has:
  0 in each view; with line:col in the key as well: 0.
* Exit status: 0 for our binary, `uhdm-dump` and both comparators in every cell (the
  comparators' 1 and 255 only on not-equal cells).
* Surelog: `ERR:UH0703` in the 18 single-slot cells (a09, r04-r18, r20, r26), clean
  elsewhere; no cell passed 60 s or 2 GB.

Residues (not equal on the verified binary; the same bytes as the base or the base's
list, never a new object): r03 (constructor body, pass 401's rule not applied in
emitCtorBody27, same bytes); x08 (a task body with a randsequence loses golden's
implicit net from a disable, pass 401's cut, same bytes); x05, x07, x10, x11, f09
elaborated view (the abstention: the base's list); the single-slot cells are equal but
carry Surelog's error.

## 4. Fixes

### § randSeqOobBodyChainName870v (R11V870_RSOOBNAME_OFF; src/TaskFuncEmit.cpp, pass 432's walk)

Golden V/b08 (`task K::t()` declared `extern` in a `$unit` class) names the begin's
sequence_decl `K::t.go`, and the base had none. The implementer's law wrote `K::t::go`
(STRICT_NOTEQUAL, fullname). The block's own variable in the same place is `K::t.k`
(X/x01, golden and ours): pass 432's walk (unitOobBodyRefChainName432) re-stamps
the body's declared objects with the dotted chain, and it did not know the new
object. The fix is one more arm of that walk, for a sequence_decl. Pair: V/b08 against
X/x12 (the same task defined in the class: golden `work@K::t::go`). The boundary at
the walk's own clause: X/x13 (a package class's out-of-block task: golden
`pk::K::t::go`, not dotted, equal before and after the fix).

### § randSeqForkDisableAbstain870v (R11V870_FORKDISABLE_OFF; src/StmtEmit.cpp, the fork scan)

Golden X/x05: `begin : outer fork disable outer; randsequence ...; join w = 4; end`. In
the elaborated view golden binds the definition's `w` (after the fork) to the instance's
`int_var work@top.w`; X/x03 (the same with `w = 1;` in place of the disable) binds the
`logic_net`. The base lists the disable and binds the int_var (wrong list, right
binding); the implementer's law hid the list and bound the logic_net. That is a
reference neither golden nor the base writes. Decoded: our `--elabuhdm` runs UHDM's
ElaboratorListener over our model, as Surelog runs it over its own. Surelog's fork holds
the whole list in memory, and the list is refused only when the database is read. X/x06
(the same disable, no randsequence, listed) is STRICT_EQUAL on the base.

I tried writing the sequence_decl into the fork's vector, as Surelog does, and letting
the reader refuse it. Golden's file holds `sequence_decl 'main' ^fork_stmt` in the
definition and in the elaborated clone. That build did not cure x05: the elaborated
clone of our fork came out with no items at all, and I did not decode why. So the fix
is an abstention, and that build is not in the patch. In the elaborated view, when a
`disable` anywhere inside the lost fork names a scope that encloses the fork (a named
block, the task: X x05, x07 nested in a begin, x10 the task, x11 two levels up, V f09),
the law abstains and the fork keeps the base's list. A sibling block's disable (X x09,
not bound by disableTargetScopeChain405) keeps the law, and so does the definition
view (f09 parse STRICT_EQUAL).

## 5. Switch-off identity (verified binary, 112 cells, both views)

* Every switch of the pass off (`R11U870_OFF=1 R11V870_OFF=1`, and the four switches
  named one by one): the base's bytes in 112 of 112 cells, each view.
* Only the verifier's switches off (`R11V870_OFF=1`, and the two named): the
  implementer's bytes (rebased binary) in 112 of 112 cells, each view.
* Neighbours (passes 401, 405, 432, 800, 856, 861, 131; 1305 case directories, both
  views): base against verified, the same bytes in every case but pass 401's four
  verifier residues RS vs01, vs02, vs03, vs08. Those move CMP_FAIL to STRICT_EQUAL in
  both views (golden clean) and are gated here as tests/probe/v11u870repro/cases/RS
  copies. (The nine cases where both binaries exit 4 are slang rejects in both.)

## 6. The master's other items

* (b) name, full name and span: every cell in section 3 STRICT_EQUAL but b08 (fixed).
  The definition view of a generate block carries the sequence_decl too (b11, b12,
  a17, parse view). Two randsequences keep their written order in vpiSequenceDecl
  (b14, o05, a11, b15 the same name twice). The macro forms (s04, s05) match golden's
  span. "Nothing else": n01-n04 and a02, a15 show no object of ours inside the
  randsequence that golden lacks, and none the other way.
* (c) the twelve UVM rows: their goldens come only from the cache (cache dir status
  `OK|`). On GoogleSet1Of6 18.17.6_1, run by hand with our binary only: the object list
  of the verified binary against the base differs by exactly one key,
  `sequence_decl 'main' 30:7 ^begin ''`. The conversions are read from the gate. The
  four rows slang rejects: 18.17.2_0 (20:20), 18.17.2_2 (20:18), 18.17.3_0 (19:20),
  18.17.6_2: `use of undeclared identifier` (the tests' own `switch` / undeclared names).
* (d) randsequence rows of the three corpora, from the control sweep: Surelog suite, the
  20 chapter-18.17 rows in the default mode (12 open, the targets; 8 EQUAL, which must
  keep their bytes), 4 SLANG_REJECT, RsCaseItemSemicolon EQUAL, ProceduralNameChecks
  and UndefinedProduction SLANG_REJECT. uhdm2rtlil: no gated row holds a randsequence
  (only `orig.sv` copies). sv-tests: 11 chapter-18.17 rows EQUAL, 4 `_fail` rows and
  the keyword row BOTH_REJECT.
* (e) the gated cases of the pass: Surelog clean in all 29 of the implementer's and
  all 64 of mine (a09 and my slot cells carry ERR:UH0703 and stay under tools/probe).
  IEEE 1800-2017 18.17 makes every source legal. That a fork and a task body lose their
  statements is structure golden lacks (an absent list), not a wrong value. The pass
  reproduces it, and no internal record is owed.
* (f) unreached objects: on a20 and f03 the strict comparator with `--parent 1` reads
  STRICT_EQUAL, so no reached object points at an unlisted statement. Not emitting the
  unlisted items does NOT give the same reached bytes: golden x09 holds the reached
  implicit net a disable in the lost fork mints. The implementer's emission stays.
* (g) the slip: the implementer's README states it plainly (section "Slip"), and its
  numbers come from the second run (cached goldens). I ran no Surelog on a suite row.

## 7. Gate (verified binary; stages probe surelog uhdm2rtlil svtests)

Prediction, written before the gate: probe gains the implementer's 29 cases and my 64
as fresh EQUAL rows (only-fresh=93), and no committed case moves. surelog: the twelve
chapter-18.17 conversion lines (default mode, CMP_NOTEQUAL to CMP_EQUAL), nothing else.
uhdm2rtlil and svtests: no mover. The census of deaths: the four known cells only.

Result (exit 0), the movers as predicted:

* probe: `regressions=0 conversions=0 changes=0 only-fresh=93 only-committed=0`.
* evidence cells: `runs=144726 deaths=4 exit5=4 exit4=281`; the four deaths (two
  cells, both views, `std::get: wrong index for variant` in slang's compilation) and
  every exit4 line are the control's, line for line; new deaths 0.
* surelog: `regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0`, the
  twelve chapter-18.17 rows of the implementer's list, default mode, CMP_NOTEQUAL to
  CMP_EQUAL.
* uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
* svtests: `regressions=0 conversions=0 changes=0`.

Content scan against the control sweep of the base (two jobs): 75912 pairs with
different bytes; 75805 STRICT_EQUAL; 105 moved = the 93 fresh probe cases of the two
passes (ONLY_SWEEP) and the twelve converted rows (NOT_EQUAL against the control, equal
to golden in the gate); 2 RAW_STRICT_EQUAL, read by hand: sv-tests tnoc (no
`randsequence` in its 46 sources, so no law of the pass can fire; 26 bytes longer, the
work directory's name) and r11u123canon t07_nested_struct_dag16 (no `randsequence`).
No row outside the pass moved.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 869 and 868; the base
binary is that head's, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`, written before the
patch was read): a randsequence in the begin of an initial (z01), in a
named begin of a class task (z02), in a fork beside an assignment (z03)
and two in one always block (z04). All four are not equal on the base
and STRICT_EQUAL on the patched binary, in both views.

Held-out cells of earlier landings: 296 in the definition view, 294 in
the elaborated view. 295 and 293 give the base's bytes; the one other is
`v11u844 z04`, on which Surelog dies and neither binary is compared.

The pass's own cells, 118 a view: the 93 gated cases are STRICT_EQUAL in
both views. Of the 25 evidence cells 18 are equal before and after in
both views, five move from not equal to STRICT_EQUAL in the definition
view (a fork that a `disable` names: f09, x05, x07, x10, x11; in the
elaborated view they stay not equal, the verifier's abstention) and two
stay as the base has them (r03 the constructor body, x08 the task body
a `disable` names).

By object keys, every object of the database counted: 130 cells nearer
to golden, 59 the same, 47 with more of golden's keys missing than on
the base, and z03 with them. All 47 are cells with a randsequence in a
fork: golden's file holds the fork's statements, UHDM's reader refuses
the list when it reads the file (`adding wrong object type
(sequence_decl) in a stmt group`), and the statements stay in the
database with no object that reaches them. The law writes the fork
with no statement, as the database reads. Counted over the reached
objects no cell is further from golden: in each of the 47 the reached
objects beyond golden fall to 0, and golden's reached objects are all
there. No key above golden's and the base's count, no new unreached
object, no death.

### The landing gate

One gate for passes 870 and 867, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=185 only-committed=0
    evidence    runs=145555 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=54 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Twelve of the 54 conversions of the Surelog stage are this pass's, the
verifier's twelve lines; the others are pass 867's. 93 of the 185 fresh
probe cases are this pass's (29 of the implementer, 64 of the
verifier), all EQUAL.
Content scan against the control
sweep of the head: every moved database is one the scan of this pass's
verifier or of pass 867's verifier names (the 54 conversions, fourteen
open Unisim tests in both modes and ParamLine `@7` with the test's
flags, which are pass 867's), and none else.
