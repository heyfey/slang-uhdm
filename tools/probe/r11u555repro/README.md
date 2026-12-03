# r11u555repro: the UVM head slang v12.2 moved (implementer pass 555)

Direction in every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.
No independent verifier has run on this pass yet.

Base: pass 557's patch on b7f6e66cc (slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71). The pass started on b7f6e66cc and changed base when the
master found its first law to be pass 557's (below).

Targets: the rows that were EQUAL on slang v12.1 and left EQUAL when the slang
pin moved to v12.2: the r10v160repro family, r10uvm14 / r10uvm160 /
r10uvm162, r10v158 v158_d, r10buvm31 g31a3; the Surelog suite's BuildUVMPkg,
MiniAmiq, SeqDriver, SimpleUVM, Scoreboard; 151 sv-tests rows that compile
uvm_pkg.

## Verdict

No law of this pass. The first layer is pass 557's § subBodyListUnwrap557.
On 557's binary every target row is EQUAL except:
- r10buvm31repro/g31a3: slang v12.2 rejects the source (out of scope);
- 22 sv-tests rows, whose next layer is `$unit` (compilation-unit) handling
  that Surelog v1.92 changed. That is pass 556's area, so it was not taken
  here. See Residues.

The pass adds four cases to the 557 law (tests/probe/r11u555repro/cases/B).

## Layer 1: the subroutine body slang v12.2 wraps (pass 557's law)

The smallest moved case is tests/probe/r10v160repro/z04_compunit. Golden's
function statement is a `begin` holding the local `t` and the assignment.
Ours wrote the assignment directly under the function and parented `t` at
the function. The r10v160 concatenation recovery itself was right.

The cause is slang commit ef65ce82b. `Statement::bindItems`
(source/ast/Statement.cpp:384-386) now returns an InvalidStatement over the
StatementList when a body of two or more items (scope initializers count)
holds a bad item. v12.1 returned the list with the bad item inside it.
bindItems is called only for a subroutine body
(SubroutineSymbols.cpp:55). InvalidStatement has no visitStmts. So the tf
body arm's `tfBodyStmt9 == &list` tests lost the begin wrap of a body with
declarations, and every `getBody().visit` scan saw nothing.

This pass decoded and implemented that rule independently as
§ badSubBodyListUnwrap555: a helper at every subroutine-body read, the same
sites and the same predicate as § subBodyListUnwrap557. Its full gate on
b7f6e66cc had regressions=0 on all five stages. It converted:
- probe: 75 cases, the 66 target cases plus r11u244repro F f11-f17 / f20 and
  v11u436repro VR vr04 / vr10, which the slang move had also moved;
- Surelog: 9 rows.

The law does not land because pass 557's is the same rule. The four cases
kept here add axes 557's cases lack:

| case | axis | 557 law off | 557 law on |
|---|---|---|---|
| b01_funclocal | the body is one local + one bad statement (the minimal begin-wrap face) | CMP_FAIL | EQUAL (cmp + strict) |
| b03_twostmt | no local, two statements, the FIRST bad | EQUAL | EQUAL |
| b05_nested | the bad statement inside an `if` of a three-statement body with return | EQUAL | EQUAL |
| b07_modfunc | a `$unit` class, two locals, a bad dotted call | CMP_FAIL | EQUAL (cmp + strict) |

## Measurements on pass 557's binary (this slot, hard-linked third_party)

- Surelog suite: MiniAmiq, SeqDriver, SimpleUVM (both modes) and Scoreboard
  default are all CMP_EQUAL, strict equal. BuildUVMPkg was measured EQUAL by
  pass 557.
- sv-tests, the 151 target rows: EQUAL=129, DIFFERENT=22, regressions=0.

Harness finding: the golden cache serves location-specific goldens under a
location-free key. SeqDriver, SimpleUVM and Scoreboard read CMP_NOTEQUAL on
557's binary when their goldens came from a cache entry built at another
checkout path. The first object that differs is a `__FILE__` string
constant, the absolute path of testbench.sv. `_reaches_outside` in
scripts/verify_golden.py misses these rows' `+incdir+.+<absolute>` argument,
so their key carries no location. Yet Surelog writes `__FILE__` as an
absolute path into the golden. When golden and ours share one location, all
three rows are EQUAL.

## Residues

- r10buvm31repro/g31a3: SLANG_FAIL, not a database question. slang v12.2
  (e7898cadb, "Convert associative array pattern default values to the
  element type") rejects `int two_aa[string][string] = '{default:0};` with
  `value of type 'int' cannot be assigned to type 'int$[string]'`. slang
  rejecting a source Surelog accepts is out of scope (AGENTS.md).
- 21 chapter-16 `*-uvm.sv` rows. First difference (golden vs ours):
  `ref_typespec (work@top.label)` under `logic_net (work@top.label)` with a
  `string_typespec` (golden), against RHS `<null>`. The source has a
  file-scope `string label = "...";` read by `uvm_info(label, ...)` in
  classes. Surelog v1.92 imports a `$unit` variable into each module whose
  text names it (CompileModule::importUnitScopeSignals_, commit 4bd606ca4b).
  This is pass 556's § unitVarImportedSignal556.
- generated/easyUVM/top.sv. First difference: golden lists the file-scope
  `import "DPI-C" function int sum(...)` on the design as `function (sum)`;
  ours lists nothing. Pass 556 names this as one of its residues (v1.92
  lists file-scope DPI functions on the design).

Trial build: pass 556's patch as delivered, applied on 557's base, with the
one LawState.h conflict resolved by keeping both sections. On it, the 22
rows read EQUAL=21, DIFFERENT=1, regressions=0. The one left is
easyUVM/top.sv, at the DPI face above. That build was only a measurement:
its sources were reverted and it is not part of this patch.
