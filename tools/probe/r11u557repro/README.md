# r11u557repro — three things slang v12.2 changed under the exporter, given back as v12.1's

Implementer pass 557. Base b7f6e66cc (slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The question and the answer

47 rows were EQUAL on slang v12.1 and left EQUAL when the slang pin moved to v12.2
(probe cases of passes 244, 420, 436, 521, 539, 553; FuncLocalArrayElemFold and
TfItemUnpackedLocal; func_local_array_elem_fold; sv-tests chapter-5/5.10-structure-replication).
Surelog did not change for them, so the landed laws are still the specification. Three slang
v12.2 commits explain all of them; each law gives the exporter the v12.1 tree or evaluator back.

| group | first divergence (golden / ours) | slang v12.2 commit | law |
|---|---|---|---|
| 539 FL, 539 A, 553 A/B, 521 V | folded `constant` / `func_call` (cont_assign Rhs) | c8d3b14a1 | § requireConstantEval557 |
| 244 F, 436 VR | `begin` wrapper / the body's first statement directly under the function | ef65ce82b | § subBodyListUnwrap557 |
| 420 ST, 420 VT, sv-tests 5.10 | `vpiMultiAssignmentPatternOp` (76) / `vpiAssignmentPatternOp` (75) | bb7c1c743 | § repStructPatRebuild557 |

## The laws

| law | switch | site |
|---|---|---|
| § requireConstantEval557 | R11U557_REQCONST_OFF | src/EmitHelpers.h `tryEval557`, `rc557`; every `ASTContext::tryEval` of the emitters (190 sites) and the 12 EvalContexts the emitters build |
| § subBodyListUnwrap557 | R11U557_BODYLIST_OFF | src/EmitHelpers.h `body557`; every read of a subroutine's body (59 sites) |
| § repStructPatRebuild557 | R11U557_REPSTRUCT_OFF | src/EmitHelpers.h `repPat557`; the entry of `emitExpr` (ExprEmit.cpp) and the § unpackedStructVarPosInit420 count sizing (ModuleEmit.cpp) |

`R11U557_OFF` drops all three. With any switch set the output is the pristine binary's, byte for
byte (78 cases: this grid and the F, VR, ST, FL cases, `cmp` of the .uhdm files).

### § requireConstantEval557

slang v12.2 (c8d3b14a1, `VariableDeclStatement::evalImpl`, source/ast/statements/MiscStatements.cpp:74)
fails the evaluation of a STATIC local's declaration unless `EvalFlags::RequireConstant` is set;
`ASTContext::tryEval` (ASTContext.cpp:280) and a default-flagged `EvalContext` do not set it. So
every fold of a call to a non-automatic function that declares a local (`integer k;`) stopped,
and the elaborated cont_assign kept the `func_call`. Surelog's reduction
(`ExprEval::evalFunc`, third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8377) never
reads a variable's lifetime. The flag's only reader in slang v12.2 is that check, so an
evaluation with the flag is exactly slang v12.1's (static initializers skipped with
ConstEvalStaticSkipped, as before). Every exporter evaluation now carries it.

The 539 same-value fix (ModuleEmit.cpp, `R11V539_SAMEVALUE_OFF`) and the call-fold fallback both
read `tryEval`, which is why the strict rows (a19, a24, a25: the literal's own location) came
back only once every site carried the flag, not with the cont_assign fallback alone.

### § subBodyListUnwrap557

slang v12.2 (ef65ce82b, `Statement::bindItems`, source/ast/Statement.cpp:362-389) returns a
body of two or more items as an `InvalidStatement` over the `StatementList` when any item is bad;
v12.1 returned the list with the bad item inside it. `bindItems` is called only for a subroutine
body (`SubroutineSymbol::getBody`, SubroutineSymbols.cpp:55), the wrapper carries no syntax, and
`InvalidStatement` has no `visitStmts`, so every emitter read of the body (the begin wrapper
of § invalidBlockLocFromSyntax244 / § genClsNoDefRangeSyntax436, the item walk, every visitor) lost
the list. Surelog compiles the body item by item from its parse tree (CompileHelper::compileFunction
/ compileTask, third_party/Surelog/src/DesignCompile/CompileStmt.cpp:2653 / :2284). `body557`
hands back the list (only an `Invalid` with no syntax over a `List`), the v12.1 tree exactly.

### § repStructPatRebuild557

slang v12.2 (bb7c1c743, `ReplicatedAssignmentPatternExpression::forStruct`,
source/ast/expressions/AssignmentExpressions.cpp:1732) binds a STRUCT-typed `'{N{a, b}}` as a
`SimpleAssignmentPattern` of N copies of the items and drops the count; v12.1 kept a
`ReplicatedAssignmentPatternExpression` of the count and the items bound to the first members'
types. Surelog compiles the text: `vpiMultiAssignmentPatternOp` over the count and a concat of one
replica (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4707). `repPat557` rebuilds
the v12.1 node once per expression: the expansion's first replica (bound to the same member types
v12.1 used) and the syntax's count bound again. It abstains when the count is not a literal (a
literal binds the same in any scope; a parameter needs the declaring scope): grid R/r05.

## Grid (tools/probe/r11u557repro/cases, driver grid.sh; pristine / new)

| cell | shape | pristine | new |
|---|---|---|---|
| S/s01 | non-automatic function, `integer` loop local | NE | EQUAL |
| S/s02 | the same, automatic (control) | EQUAL | EQUAL |
| S/s03 | static local WITH an initializer | NE | NE (residue) |
| S/s04 | explicit `static` local in an automatic function | NE | EQUAL |
| S/s05 | package non-automatic function, while loop | NE | EQUAL |
| S/s06 | static-local function folding a variable initializer | EQUAL | EQUAL |
| B/b01-b03 | bad item in a class method / task (controls: slang does not wrap these) | EQUAL | EQUAL |
| R/r01 | unpacked struct var `'{3{7}}` | NE | EQUAL |
| R/r02 | `'{2{5, 6}}` | NE | EQUAL |
| R/r03 | typedef'd unpacked struct | NE | EQUAL |
| R/r04 | packed struct net | NE | NE (residue) |
| R/r05 | parameter count (abstains) | NE | NE (residue) |
| R/r06 | procedural assignment | NE | EQUAL |

The cells that judge EQUAL on the new binary are under tests/probe/r11u557repro/cases with a `LAW`
file; the residues stay here.

## Residues

- S/s03: golden folds `integer k = 2; f = k + n;` to 3, so Surelog applies a static local's
  initializer. slang skips it in a constant function (v12.1 and v12.2 with the flag alike), the
  value is x and the call is kept. First difference: `cont_assign` Rhs, golden `constant` UINT:3 /
  ours `func_call (f)`. Not a v12.2 regression; a separate law (run the initializer) is needed.
- R/r04: a packed struct net's replicated pattern goes through the net-decl cont_assign fold before
  `emitExpr`, and the case also differs in the struct's member `ref_typespec` full names
  (`work@top.ab_t.a` / `ab_t.a`) and the cont_assign's `vpiParent`. First difference
  `module_inst > cont_assign` (vpiParent). Not reached by this pass.
- R/r05: count is a parameter; the law abstains (see above). First difference
  `struct_var(s) > operation` vpiOpType 76 / 75.

## Predicted and observed movers

Predicted: the 47 target rows; func_local_array (census0 rank 3, its `func1` is non-automatic);
possibly census0 rank 10 (BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM: the subroutine
`begin` wrapper). The other rank-3 tests' functions are automatic, out of law 1's reach.

Observed (full gate on the final binary):

- all 47 target rows: 34 probe cases EQUAL, the 6 that were STRICT_NOTEQUAL before the slang move
  back to their exact pre-move rows (`differ:file(1)` / `differ:line(1)`), FuncLocalArrayElemFold
  and TfItemUnpackedLocal (both modes), func_local_array_elem_fold (both modes), sv-tests
  chapter-5/5.10-structure-replication;
- 66 probe cases NOT predicted by name, all `r10v160repro` (59), `r10uvm14repro` (2),
  `r10uvm160repro` (2), `r10uvm162repro` (2) and `r10v158repro` (1), i.e. class-method bodies
  with an unresolved scoped name. Each one is byte-identical to pristine with only
  R11U557_BODYLIST_OFF set (so § subBodyListUnwrap557 alone moves it), and each was EQUAL in the
  probe baseline before the slang v12.2 move (75dd39808~1). They are rows the same slang commit
  moved; pass 555 works on this ground;
- BuildUVMPkg (both modes): EQUAL before the slang move, converted by the same law (census0 rank 10).
  MiniAmiq, SeqDriver, SimpleUVM and Scoreboard/default stay open in the slot worktree: their first
  difference here is a `__FILE__` string (UVM's uvm_get_to_lock_dap.svh), which slang resolves
  through the worktree's symlinked third_party to the main checkout's path while the golden holds the
  worktree path. That is the slot's layout, not the law; the main tree measures them;
- func_local_array did not move: it was CMP_NOTEQUAL before the slang move too; first difference
  `cont_assign` Rhs, golden `constant` UINT:2 / ours `func_call (func1)`, a fold the exporter
  declines before evaluating (not this pass).

## Sweep (final binary, one full gate)

    probe       regressions=0 conversions=100 changes=6 only-fresh=12 only-committed=0
    surelog     regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (IDENTICAL=1387 EQUIVALENT=53 DIVERGENT=16; not excused=0)
    svtests     regressions=1 conversions=1 changes=0

The svtests regression is chapter-5/5.6.4--compiler-directives-debug.sv: the pristine binary reads
the same DIFFERENT in this worktree. Its `__FILE__` constant holds the main checkout's path on our
side (symlinked third_party) and the worktree's path in the cached golden (the cache key is
relative; this test's content is not). Not a database difference made by this pass; the main
tree's gate measures it. The gate's exit code 1 is that row alone.

The 12 only-fresh rows are this pass's cases (tests/probe/r11u557repro), all EQUAL.
