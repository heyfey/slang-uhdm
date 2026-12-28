# Pass 850 (implementer): nested uhdm2rtlil rows that pass 846 left open

Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.
Base: the master's scratch commit 152626fe2f (pushed head 85795e2661 plus
task 848 and pass 846 as verified); base binary `pristine.bin` of that tree.

## Step 0 (written before any source edit)

### The rows on the base binary, both modes

Each row run with the `slang:` line of its `cmds.txt` (control sweep of the
pushed head) from the test's directory, our binary `pristine.bin`; golden the
cache directory the same file names.  `default` = `--single-unit`,
`testflags` = `--single-unit --nobuiltin`.  Exit status of ours / of
`uhdm-dump`, the chain's verdict (uhdm-cmp, then the strict comparator),
object keys (`idlist23`: kind, name, line:col, parent kind and name) only
golden has / only ours has.  Both modes read the same on every row.

| row | exit (ours / dump) | verdict | keys g-only / ours-only | first difference |
|---|---|---|---|---|
| yosys_issues issue_3773 v2 | 0 / 0 | CMP_FAIL | 0 / 1 | definition view only: the argument `2 ** (52 - 1)` of a module function call carries the formal's ref_typespec in ours, none in golden (the elaborated view is equal) |
| sv_elab_issues issue_78 v0 | 0 / 0 | CMP_FAIL | 1 / 2 | the typespec of `(width_gp)'(...)` (an untyped localparam of the parameter port list): golden the int_typespec of the localparam's declaration (7:5-7:28, its vpiExpr `ref_obj width_gp` without full name), ours an integer_typespec at the width (17:17) with its own ref_obj named `work@testcase.width_gp.width_gp` |
| sv_elab_issues issue_240 h0 | 0 / 0 | CMP_FAIL | 2 / 1 | elaborated `array_var gen[0].mem` lacks golden's `attribute ram_block`; the hier_path `gen[0].mem[addr]` on a left side spans 16:5-16:8 in golden (the head), 16:5-16:21 in ours; its bit_select spans the index (16:16-16:20) and is named by the path in golden, ours 16:12-16:21 named `work@top.gen[0].mem[addr].mem` |
| slang_issues issue_2057 | 0 / 0 | CMP_FAIL | 5 / 7 | the ref_typespec of a `property`-typed formal (`property q`): golden's has no actual, ours points to a logic_typespec it mints; the assertions and property_decls of the definition are parented at a module_inst named `work@top` in golden, unnamed in ours |
| slang_issues issue_995 | 0 / 0 | CMP_FAIL | 7 / 0 | `typedef struct packed signed {int a, b;} int64;` in an always_comb's begin: golden lists the struct_typespec with its members in the begin's vpiTypedef, ours lists nothing |
| sv_elab_issues issue_191 r35 | 0 / 0 | CMP_FAIL | 9 / 8 | a virtual class whose type parameter has no default, called `r35_cls#(bit)::func(0)`: golden lists the class_defn and its function in allClasses, binds the call's vpiFunction and keeps the func_call in the elaborated view (the top module lists the definition's own cont_assigns); ours lists no class, no vpiFunction, folds the calls to constants |
| sv_elab_issues issue_289 | 0 / 0 | CMP_FAIL | 9 / 8 | the same as issue_191 r35 |
| slang_issues issue_1883 | 0 / 0 | CMP_FAIL | 2 / 4 | instance-array range `[$bits(pkg::st_t)-1:0]`: golden folds `$bits(...)` to a constant, ours keeps the sys_func_call (a folded constant: passes 843/845's ground) |
| slang_issues issue_1152 | 0 / 0 | CMP_FAIL | 16 / 12 | a port that is an array of interfaces `bus iface [3:2]`: golden's array_typespec on the port and an interface_array, ours names the elements `iface[2]`, `iface[3]` |
| sv_elab_issues issue_67 | 0 / 0 | CMP_FAIL | 36 / 0 | explicit ANSI ports `.p1(r[3:0])`: golden's ports with low conn ref_obj, their typespecs and two initial blocks of assignments ours lacks |
| slang_issues issue_565 | 0 / 0 | CMP_FAIL | 15 / 32 | an instance array `M m [N-1:0] (.a, .b)`: golden's high conn per element is the whole `ref_obj a`, ours a bit_select and a constant per element |
| slang_issues issue_2029 | 4 / 0 | CMP_FAIL | 19 / 6 | `x matches 5 ? 0 : 2`: our exit 4 is "unsupported constructs encountered: complex conditional" (a conditional whose predicate is a pattern match, IEEE 1800-2017 12.6, legal): the conditional is written without its predicate's operation |

### Regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | after it |
|---|---|---|---|---|---|
| C. the formal's typespec on a call's actual: evalFunc's "set args" reduces every actual and stamps the formal's typespec on what reduceExpr returns: a NEW constant when the actual folds (the written actual stays bare), the written actual itself when it does not | UHDM templates/ExprEval.cpp evalFunc "set args" (9132-9200), reduceExpr per operator (sizedUnsignedFoldOverflows keeps an overflowing sized sum) | ExprEmit.cpp call-argument stamp (`constOpArgBare750` package clause, `opArgReadsNetVar236`) | 3773 v2 | 3773 (0/1) | none seen |
| B. a size cast whose width names a parameter binds the parameter's own typespec | compileTypespec of a cast's primary | ExprEmit.cpp size-cast arm (an integer_typespec + vpiExpr is minted at the width) | 78 v0 | 78 (1/2) | not known |
| G. a class whose type parameter has no default: listed, its function bound, calls not folded | Surelog compiles every class definition; slang gives no default specialization | the class listing (TypeEmit / UhdmExporter classes) and the call fold | 191 r35, 289 | (9/8) | the elaborated cont_assign shared with the definition |
| D. attribute on an array variable of a generate block (elaborated view); a hier_path's span on a left side | | | 240 h0 | (2/1) | |
| H. a property-typed formal; assertion parents | | | 2057 | (5/7) | |
| F. a typedef in a statement block | | | 995 | (7/0) | |
| E. a folded constant in an instance-array range | | | 1883 | (2/4) | pass 843/845's ground, not taken |
| I. interface-array port | | | 1152 | (16/12) | |
| J. explicit ANSI ports | | | 67 | (36/0) | |
| K. instance array with implicit named ports | | | 565 | (15/32) | |
| L. a conditional whose predicate is `matches` | | | 2029 | (19/6, exit 4) | |

Order taken: C, B (one object each from equal), then G (two rows), then
by nearness.

## Grids (golden Surelog v2.3, both views, base `pristine.bin` against the patched binary)

The grids were generated into the pass's scratch directory; every clause
they decided is a case below (`tests/probe/r11u850repro/cases`, equal) or a
residue (`tools/probe/r11u850repro/cases`).  On every grid no cell moved
away from golden, and no cell holds an object key (`idlist23`) more often
than both golden and the base.

* C (4 grids, 328 cells): a call's operation actual over literals.  Golden
  is bare for every operator (arithmetic, power, division, modulo, shifts,
  bitwise, logical, comparison, reduction, conditional, concatenation,
  replication, real and unbased literals, a cast or `$clog2` of a literal
  inside), for a module and a package callee, alone, as a second actual and
  in a nested call.  A cast at the top of the actual keeps the cast's own
  typespec; in a function body the actual is stamped; parameter leaves are
  mixed (`P - 1` bare, `P + 1` stamped: the fold ground of 843/845).
* B (2 grids, 132 cells): `(W)'(a)` against `W'(a)` for int, logic,
  untyped-literal, untyped-computed parameters and localparams, in a
  continuous assignment, a process, a generate block, a net declaration and
  under an instance.
* G (30 cells), G3 (6 cells): a class with a type parameter without default
  (`parameter type T`, `type T`, virtual or not) unused, called in a process
  and in a continuous assignment; and members that use the parameter.
* G2 (19 cells): a class static call in a continuous assignment: plain
  class, specialization, unit or package class; whole right side, under an
  operation, with a net actual; a module function for comparison.

## Laws

| law | switch | site | clauses |
|---|---|---|---|
| § litOpArgBare850 | R11U850_LITOPARG_OFF | ExprEmit.cpp `litOpArgBare850`, read in argCtxOk's module-scope arm | CLAUSES |
| § castParenParamDeclTs850 | R11U850_PARENCASTTS_OFF, R11U850_PARENCASTNAME_OFF (the reference's name) | ExprEmit.cpp size-cast arm: the re-emitted (elaborated) fallback and the definition-view parameter reuse; `parenCastRefNoName850` | CLAUSES |
| § genClsNoDefTypeParam850 | R11U850_GENCLSTP_OFF | UhdmExporter.cpp `noDefTypeParamOk850` in genericClassNoDefault408, the type parameter without typespec in emitClassParameters | CLAUSES |
| § classCallNoFold850 | R11U850_CLSCALLFOLD_OFF | ModuleEmit.cpp `classCallKeeps850`, read by the module and generate-scope keep lists and by constCallFold | CLAUSES |

## Result on the rows (patched binary, both modes)

| row | before | after |
|---|---|---|
| yosys_issues issue_3773 v2 | CMP_FAIL 0/1 | STRICT_EQUAL, keys 0/0 (§ litOpArgBare850) |
| sv_elab_issues issue_78 v0 | CMP_FAIL 1/2 | STRICT_EQUAL, keys 0/0 (§ castParenParamDeclTs850) |
| sv_elab_issues issue_191 r35 | CMP_FAIL 9/8 | STRICT_EQUAL, keys 2/2 (§ genClsNoDefTypeParam850, § classCallNoFold850) |
| sv_elab_issues issue_289 | CMP_FAIL 9/8 | STRICT_EQUAL, keys 2/2 (the same) |
| the 8 others | | unchanged |

The 2/2 keys of 191 and 289 are the residue R1 below: the comparator chain
reads them equal, the object keys do not.

## Residues

* R1 (191, 289, every class static call with a literal actual in a
  continuous assignment, grid G `_ca` cells): golden's literal actual is
  parented at its func_call, ours has no parent (in a process golden has
  none either).  The base has the same difference; it is not one of this
  pass's laws.
* KA: an operation over a class static call (`C::f(3) + 1`): golden keeps
  it, ours folds; keeping it made a second copy of a specialization's
  method (`C#(3)::f`) that golden does not have, so the law abstains.
* A literal leaf not written in the actual (a port-less let read that slang
  expands to its body's literal, `g(A + 1)`): golden keeps the formal's
  typespec; § litOpArgBare850 abstains (the first gate found it on
  tests/probe/v11u645repro/cases/AC/c04_user_unsized; that gate was stopped
  and run again on the fixed binary).
* CP: a parameter leaf (`P - 1` golden bare, ours stamped) and a cast at the
  top of the actual.
* BR: a net declaration's initializer (golden a fresh integer_typespec) and
  a logic-typed localparam width in a continuous assignment.
* GA: a class whose default-less type parameter types a member (property,
  argument, return, typedef): abstains, base and golden differ there in more
  than the listing.
* Rows not taken: 240 (D), 2057 (H), 995 (F), 1883 (E: 843/845's ground),
  1152 (I), 67 (J), 565 (K), 2029 (L).

## Prediction of the gate's movers (written before the gate)

* regressions: none in any stage.
* uhdm2rtlil: CONVERSION of sv_elab_issues issue_78 v0, issue_191 r35,
  issue_289 and yosys_issues issue_3773 v2; other rows only where they hold
  one of the four shapes (a literal-only operation actual of a module-scope
  call, a parenthesized parameter width in an elaborated continuous
  assignment, a class with a default-less type parameter, a class static
  call as a continuous assignment's whole right side).
* surelog and svtests: content moves, possibly conversions, only on rows
  holding those shapes (sv-tests chapter 8 class rows with a type parameter
  without default, rows calling `$clog2`-like literal expressions as
  module-scope call actuals); no status away from equal.
* probe: the fresh cases of r11u850repro (all equal); content moves in
  older cases only of the passes whose text stands at the sites (750, 668,
  408, 501, 513), toward golden.

No independent verifier has run on this pass yet (the verifier is a
separate seat of the campaign).
