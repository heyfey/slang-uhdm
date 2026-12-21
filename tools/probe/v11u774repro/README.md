# v11u774repro: verification of pass 774 (r11u774repro)

Verifier of r11u774repro. Base: the pushed head ce319eb3a5 (passes 769,
771, 772 and 773 landed as verified); pass 774 as the master moved it
onto that base. Base binary: the master's landing build of the head.

## Verdict

| law | verdict | what changed |
|---|---|---|
| impCloneRetEnumOperandFold774 | ACCEPT-WITH-FIX | one fix of mine at the law's site (below); the law's own code is unchanged |
| cloneHomeLoopVarClsListing774 | ACCEPT | nothing changed |
| cloneClsScopedFormalWritten774 | ACCEPT | nothing changed |

The fix: § cloneInsideSetKeepsParent774v (src/StmtEmit.cpp, inside law
oobClsRetEnumOperandFold762's constant builder; switch below). Law 1
reuses law 762's constant builder, and with it the rule of
oobClsRetEnumInsideSetNoParent762v: a folded member of an `inside` set has
no parent. That rule belongs to the CLASS listing. In an importing
package's copy, golden's member keeps its parent operation. On the moved
patch the copy's two constants of `return detail inside {N_LOW, N_HIGH};`
had no parent: STRICT_EQUAL by the strict comparator, STRICT_NOTEQUAL
parent (4 objects) by `--parent 3`, and the idlist showed reached
`constant ^-` keys above golden's count. With the fix the copy's member
takes its operation as parent; the class listing keeps the 762v rule.
Pair A/a11_inside (with the import) against A/a21_inside_no_importer
(the same source without `import up::*;`), both views. Switch
`R11V774_CLONEINSIDEPAR_OFF` (and `R11V774_OFF`): the moved patch's bytes.

## Merge and rows (item 1)

The tree's build had the master's md5 (rebased.bin, 74e9f8eb...) before
my first edit. The moved patch's three source hunks read as the
implementer's (no conflict).

The 21 open UVM rows of sv-tests, on the base, on the moved patch and on
the verified binary (all exit 0):

- base: 21 CMP_FAIL. Past stage one (the strict walk without uhdm-cmp's
  gate), 19 rows first diverge at golden array_typespec `edges_t`
  uvm_phase.svh 443:11 against our placeholder `pred` 917:40 (law 2's
  object). The other 2 (uvm_many_to_one, uvm_use_models_pipelined_get_put)
  diverge at golden's ref_typespec `edges_t` against our range 443:23
  (the copy of `edges_t` with the typedef_alias, the implementer's
  residue). The implementer saw the enum constant at
  uvm_component.svh 3426:48 first; on this base (with the verified 771)
  the walk reaches law 2's object first.
- verified: 18 CMP_FAIL, 3 CMP_EQUAL with STRICT_NOTEQUAL actual
  (uvm_messaging_example, uvm_priority_arbitration,
  uvm_priority_grab_lock). Past stage one, 19 rows stop at the fourth
  cause (the argument `succ` of `visited.exists(succ)` in the importer
  copy of `uvm_phase::sync`, uvm_phase.svh 1782:29: golden binds the
  ref_var `visited` 1771:13). The 2 rows stop where they stopped.
- order-free distance of reached keys to golden, base to verified:
  every row moves toward golden, by 8 (uvm_use_models_pipelined_get_put)
  to 66 (uvm_test_init) keys. Keys above golden's count that the base
  lacks: 4 per row, all law 3's renames: the base's
  `unsupported_typespec 'size_t'` at 191:58 and 206:39, `'node_type'` at
  162:39 and `'size_t'` at 150:66 now carry golden's name
  (`uvm_cache::size_t`, `uvm_lru_cache::node_type`,
  `uvm_lru_cache::size_t`). Same objects, same count; golden parents them
  to a ref_typespec, ours to nothing, as on the base.
- the verified binary writes the moved patch's bytes on all 21 rows (my
  fix does not reach UVM). Law 2's walk is therefore deterministic: two
  binaries in two runs write one md5 per row.
- with `R11U774_OFF=1`: the base's bytes on all 21 rows.
- the 8 packet rows (generated/easyUVM/top and the 7 testbenches rows of
  pass 772) and the 12 sampled EQUAL UVM rows: base and verified write
  the same bytes, STRICT_EQUAL. Suite rows: BuildUVMPkg and MiniAmiq in
  both modes STRICT_EQUAL with the base's bytes; SimpleUVM, SeqDriver,
  ApbSlave (both modes) and Scoreboard (default) run from their own test
  directory in this worktree: the base's bytes (their verdict against
  the main checkout's golden is the gate's).
- time: BuildUVMPkg 3.7 s base, 3.4 to 3.6 s verified; one UVM row
  sequentially (uvm_messaging_example, two runs each on a loaded
  machine): base 24.2 s and 19.6 s, verified 16.7 s and 12.3 s; each
  binary wrote one md5 in both runs.

## Law 1 (item 2): § impCloneRetEnumOperandFold774

Grid A, both views, 21 cells:

| cell | golden in the importer copy | base | verified |
|---|---|---|---|
| a01 local `int N_LOW` shadows the constant | folds (100) | ref | ref (gap) |
| a02 formal `int N_LOW` | folds (100) | ref | ref (gap) |
| a18 package function, local shadows | folds | ref | ref (gap) |
| a03 class property `int N_LOW` | folds | ref | folds = golden |
| a04 base class property | folds | ref | folds = golden |
| a05 home imports q1 (M_B=6), importer imports q2 (M_B=9) | folds 6 | ref | EQUAL |
| a06 `up::N_LOW` operand | as base | EQUAL | EQUAL, bytes kept |
| a07 `logic [3:0]` enum, `4'hc` | folds | ref | EQUAL |
| a08 class localparam operand | no enum | EQUAL | bytes kept |
| a09 `(detail != N_LOW) && on` | folds | ref | EQUAL |
| a10 `f(N_LOW) + detail` | folds the call | ref | ref (another rule) |
| a11 `detail inside {N_LOW, N_HIGH}` | folds, parent operation | ref | EQUAL (my fix) |
| a12 return in begin-end | as base | EQUAL | bytes kept |
| a13 static method | folds | ref | EQUAL |
| a14 parameterized class | folds | ref | EQUAL |
| a15 chain importer (bp imports ap) | folds | ref | EQUAL |
| a16 interface importer | no copy | CMP_FAIL elsewhere | bytes kept |
| a17 derived class in the importer | folds | ref | EQUAL |
| a19 return in a case item | as base | EQUAL | bytes kept |
| a20 `{detail, N_LOW}` | folds | ref | EQUAL |
| a21 a11 without the import | no copy | EQUAL | bytes kept |

The worst case the master named, a fold of a name that is not the enum
constant there, does not happen against golden. Surelog resolves the name
through the package even where a local, a formal or a class property
shadows it, and folds it in the copy (a01, a02, a03, a04, a18). The law
folds the property cases (its reference is unbound in the copy) and keeps
the base's reference for the local and the formal (bound there): a gap
golden shows, not a break. A second package's constant of the same name
in the importer (a05): golden folds the home package's value, as the law
does. Coverage: of the 14 cells where golden folds in the copy, the law
reproduces 11 (gaps a01, a02, a18). The master's y01: every return of an
out-of-body method or package function in the copies takes golden's
count (lines 26, 29, 46, 55); the `inside` in a begin-end (39) and the
bare `return A2;` (32) keep the base's bytes, as golden's listing does.
Its elaborated view brings back importer function copies the base drops
(`c::both`, `c::is_one`, `pf`, `d::mine` in q and r: golden 4, base 2 or
3, verified 4) with every key at golden's count.

## Law 2 (item 3): § cloneHomeLoopVarClsListing774

Grid B, both views, 20 cells. EQUAL from not equal: b01 (one variable
name in two loops over different arrays), b02 (nested loops), b07 (string
key), b08 (enum key), b09 (a base class's property in a derived class's
method), b12 (task), b15 (two importers), b16 (bare class-keyed property),
b20 (two classes, one method name). Bytes kept, EQUAL on base: b03
(`[i, j]`), b05 (queue), b06 (dynamic array), b13 (in-body), b14 (fixed
array of handles), b18 (bare scalar loop over `int m_w[4]`). Bytes kept,
not equal: b04 (`[, j]`), b17 (a local `ph p;` before a bare
`foreach (m_pred[p])`: the next cause, base's bytes as the brief
requires). Toward golden, still not equal: b10 (two specializations of a
parameterized class: the home object takes golden's `edges_t`), b11 (a
local before a dotted loop: golden's class_typespec 8:5), b19 (a module
and a package function iterating too: the method's home object as
golden; the package function's home objects keep the base's placeholder,
golden 3 against ours 4 at 14:23).

What the walk retypes: in every changed cell, base against verified, the
only object key that differs is the placeholder `unsupported_typespec
'<var>' ^ref_var` that the law erases (one per home object; b01 and b02
two). No other object changes kind, name or parent. The neighbour
directories r11u248repro, r11u244repro, v11u238repro, v11u244repro,
v11u258repro, v11u265repro, r11u753repro, v11u753repro: byte-identical
base against verified in both views, except v11u265 VB/vb02 (gate
conversion) and v11u258 VA/va16 (tools: STRICT_EQUAL both views).
y02 and y03: the home object of each loop takes golden's typespec; the
remaining `unsupported_typespec 's'` keys differ from golden only in
their parent (golden a ref_typespec, ours the ref_var, as on the base).

`--parent 3` (item 7): on cells where uhdm-cmp is equal on the base, the
count rises on the cells law 2 converts (b16 3 to 6, b15 3 to 12). The
base's walk stops at the retyped object, and the verified walk runs on
through parent differences the base has too: base against verified, the
only key that differs is the erased placeholder. No parent changed.

## Law 3 (item 4): § cloneClsScopedFormalWritten774

Grid C, both views, 15 cells. EQUAL from CMP_FAIL: c01 (`output`), c02
(`ref`), c03 (`const ref`), c04 (no default), c06 (`cache::size_t lo,
hi`), c07 (`input cache::size_t lo, cache::size_t hi`, the second
inheriting the direction), c12 (task). With a direction keyword golden
spans the whole type, without one the qualifier; both formals of c06 and
c07 as golden. Toward golden, still not equal: c16 (enum typedef of the
class), c17 (packed struct typedef), c18 (a parameterized class's
`cache::word_t`): the copy's object takes golden's name and span; the
rest of each cell differs as on the base. Bytes kept: c05 (unpacked
dimensions: golden writes `cache::size_t` 7:32-7:39, ours another
object: gap), c09 (`up::size_t`: a package qualifier, not this law), c11
(return type `cache::size_t`: EQUAL on base), c13 (in-body), c19 (module
importer: EQUAL on base). The idlist's new keys in law 3's cells are the
base's objects renamed (`'size_t' ^-` to `'cache::size_t' ^-`); golden
parents them to a ref_typespec, on the base too.

## Master's cells (item 5)

| cell | view | base | verified | objects beyond golden (base/verified) | golden's missing (base/verified) |
|---|---|---|---|---|---|
| y01 | parse | CMP_FAIL | CMP_FAIL | 36/18 | 98/80 |
| y01 | elab | CMP_FAIL | CMP_FAIL | 44/16 | 222/140 |
| y02 | parse | CMP_FAIL | CMP_FAIL | 99/97 | 86/86 |
| y02 | elab (Surelog UH0725, not evidence) | CMP_FAIL | CMP_FAIL | 97/95 | 86/86 |
| y03 | parse | CMP_FAIL | CMP_FAIL | 80/79 | 70/70 |
| y03 | elab | CMP_FAIL | CMP_FAIL | 78/77 | 70/70 |

Every moved key of the three cells moves to golden's count. y01's
new-key lines are law 3's renames of `c::idx_t` (34:23, 34:41).

## Index and slips (item 6)

- tests/LAWS.md listed `R11U774_IMPCLONEENUM_OFF` under law 2: no site
  reads a wrong switch. scripts/law_index.py takes a README's switches
  within 15 lines of a law's name, and the implementer's README named the
  switch on its line 24, 15 lines above law 2's heading. I moved the
  switch to the line before (tools/probe/r11u774repro/README.md, text
  unchanged). Each switch alone reverts exactly its law's cells (below).
- CLAUSES of the implementer, line by line: the boundaries with a
  minimal pair are p01/p15 (in-body), p02/p01 (inside an if), p03/p01
  (assignment), p06/p01 (module importer), q01/q02, q03/q04, q11/q12,
  r01/r02 and r04/r01 (direction). The lines p05/p01, p07/p01, p08/p01,
  p09/p13, p10/p14, p11/p14, p16/p01, r06/r01, r07/r08 and r09/r01 name
  two cells where golden does the same thing: coverage of the clause,
  not a boundary. The line vb02/q02 names two unrelated sources. They
  stay as delivered; my own CLAUSES holds my fix's pair and the gaps.
- The two Surelog errors: see below.

## Switch-off identity

- 1440 neighbour cases (the eight directories above, passes 762, 407,
  127, 772, 768, 36, 183, 234 with their verifiers, and pass 774's own),
  both views: with `R11U774_OFF=1` the verified binary writes the base's
  bytes on 1437. The other 3 have no database on either binary: slang
  rejects r11u244 F/f19 (exit 3), and r11u753 L/h3 and L/s08 exit 4 on
  both with identical bytes. With `R11V774_OFF=1`: the moved patch's
  bytes on the same 1437.
- each switch alone, over the 100 cells of both passes (both views):
  `R11U774_IMPCLONEENUM_OFF` reverts to the base exactly grid A and P,
  `R11U774_CLONEHOMELV_OFF` exactly grid B, Q, X/x01, y02 and y03,
  `R11U774_CLONESCOPEDFML_OFF` exactly grid C and R. y01 needs two
  switches (laws 1 and 3). `R11V774_CLONEINSIDEPAR_OFF` gives the moved
  patch's bytes on a11, both views.
- Neighbours the verified binary moves (beyond pass 774's own cases):
  tests v11u265 VB/vb02 (STRICT_EQUAL both views, the gate's
  conversion); tools r11u772 N/n01, n02, v11u762 G/g15, v11u258 VA/va16
  (STRICT_EQUAL both views); tools v11u772 Y/y02_full, y02_nohere,
  y02_nolq, landing/z02 (law 3 renames `list_t` to golden's `ph::list_t`
  at a formal of class `hop`; y02_nohere now passes uhdm-cmp, stops at
  a local `ph::cnt_t` endcol, not this pass's); tools r11u774 X/x01
  (STRICT_EQUAL elaborated, its parse view the next cause).

## Surelog bugs (both in the elaborated view, both need an importing package)

1. `foreach` over a member of a class property in an out-of-body method.
   bugs k1 (scratch record):
   `class ph; int m_succ[ph]; ph m_end; int n; extern function void add(); endclass`
   `function void ph::add(); foreach (m_end.m_succ[s]) n++; endfunction`
   plus `package ap; import up::*; int k; endpackage`. `-parse
   -elabuhdm`: `[ERR:UH0725] Unresolved hierarchical reference "".`,
   exit 4. Controls that pass: no importer; a formal `w.m_succ`; the
   same loop in-body. LRM 1800-2017 12.7.3: the array of a foreach may
   be any array reference, a class member through a handle (8.4) included.
2. A member read through a formal typed by a typedef of its own class.
   `class cache; typedef cache this_t; int m; extern function void
   take(this_t c); endclass` with `function void cache::take(this_t c);
   m = c.m; endfunction` and the same importer. `-elabuhdm`:
   `[ERR:UH0725] dut.sv:8:9: Unresolved hierarchical reference "c.m".`,
   exit 4, with `this_t` or `cache::this_t` written. Controls that pass:
   no importer; the formal typed `cache`; the method in-body. LRM 6.18
   (a typedef of a class names that class type) and 8.4 (member access
   through a handle).

## Residues

- law 1: a01, a02 (a local or a formal shadowing the constant: golden
  folds, ours the reference), a10 (golden folds the call `f(N_LOW)`),
  the implementer's p04 and p12.
- law 2: b17 (bare loop with a shadowing local: the next cause, UVM
  uvm_phase_hopper.svh 758), b10 (other objects of a parameterized class),
  b19 (a package function's home objects), the implementer's q05, q09.
- law 3: c05 (unpacked dimensions), the implementer's r03, r05.
- the fourth cause of the 19 rows: the implementer's X/x01.

Cases: tests/probe/v11u774repro/cases/A (10), B (9), C (7), all
STRICT_EQUAL in both views; residues under
tools/probe/v11u774repro/cases.

## Gate (probe, surelog, uhdm2rtlil, svtests on the verified binary)

Prediction, written before the gate: probe regressions=0, conversion
v11u265repro VB/vb02, only-fresh the 27 cases of r11u774repro and the 26
of v11u774repro. surelog and uhdm2rtlil: no mover. svtests:
regressions=0; uvm_messaging_example, uvm_priority_arbitration and
uvm_priority_grab_lock leave DIFFERENT (uhdm-cmp now equal, strict not);
no other mover. Content scan against the head's control: the pass's new
cases, vb02, the 21 open UVM rows, and the usual PATH_ONLY rows, t07 and
tnoc.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds pass 776
(landed after the verifier's base was made; it changes
src/TaskFuncEmit.cpp at another site); no conflict, the line
counts of the three sources equal the patch's and each file's
change equals the verifier's tree line for line. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0:

- The 53 equal cases of this pass (27 of the implementer, 26 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes. Two
  of them (r11u774repro Q/q03, v11u774repro B/b02) are evidence in
  the parse view alone: in the elaborated view Surelog reports
  `[ERR:UH0725]` on a foreach over a dotted class property (its
  error on a legal source), so that golden does not count.
- Three held-out cells of the master, `landing/z01` to `z03`. z01
  (enum constants in the returns of out-of-body methods, formals
  written `c::idx_t`, a derived class in an importing package, a
  third package importing that one) stays not equal and moves
  much nearer golden (order-free distance 628 to 468 parse, 1509
  to 904 elaborated; golden's objects missing 98 to 80 and 222 to
  140). z02 and z03 (foreach over properties, bare and dotted, in
  out-of-body methods copied by two importers) move nearer by the
  placeholder the second law removes (198 to 190 and 152 to 148
  parse); z02's elaborated view has Surelog's `[ERR:UH0725]`: not
  evidence.
- A named residue on z01 and on one held-out cell of pass 772
  (two classes' array typedef locals: its `list_t` placeholders
  become `ph::list_t`): the placeholders the third law renames
  (`c::idx_t` at 34:23 and 34:41, four each) carry golden's name
  and span and no parent, where golden's stand under a
  ref_typespec; the head's objects had no parent either, under
  the old name. The count of golden's name is golden's (14 of 14
  on the 772 cell); the distance to golden falls on both cells.
- 79 further held-out cells of passes 745 to 776 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 774 and 775 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: the probe case
v11u265repro VB/vb02_foreach_member from STRICT_NOTEQUAL to EQUAL,
three UVM rows of sv-tests from DIFFERENT to STRICT_NOTEQUAL
(uvm_messaging_example, uvm_priority_arbitration,
uvm_priority_grab_lock) and its 53 cases fresh and EQUAL. The
other movers of the gate are pass 775's. Content scan against the
head's sweep: beside both passes' cases and conversions, content
moved in the 21 open UVM rows of sv-tests (this pass: each toward
golden by the verifier's key tables) and in one probe case of
pass 775; nowhere else.
