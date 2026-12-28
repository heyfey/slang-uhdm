# Pass 850 (verifier): four laws for nested uhdm2rtlil rows

Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.
Base: the master's scratch commit (pushed head 6d65b4ec8a plus pass 846 as
verified); the implementer's patch applied on it with `git apply -3` (no
conflict).  Golden Surelog v2.3, both views (default and `-elabuhdm`),
every cell judged by the cell runner (uhdm-cmp, then the strict
comparator) and by object keys (idlist23: kind, name, line:col, parent).

## Verdict

| law | verdict | fix |
|---|---|---|
| § litOpArgBare850 | ACCEPT-WITH-FIX | § litOpArgKnown850v (R11V850_LITKNOWN_OFF), § litOpArgCondArm850v (R11V850_CONDARM_OFF) |
| § castParenParamDeclTs850 | ACCEPT-WITH-FIX | § castParenParamKinds850v (R11V850_CASTKIND_OFF); the width reference has one writer for both views (merge, no byte moved) |
| § genClsNoDefTypeParam850 | ACCEPT-WITH-FIX | § genClsTpDefaultTs850v (R11V850_TPDEFAULT_OFF), § genClsBodyErr850v (R11V850_BODYERR_OFF), § genClsEnumTd850v (R11V850_ENUMTD_OFF) |
| § classCallNoFold850 | ACCEPT-WITH-FIX | § clsKeepArgParent850v (R11V850_KEEPARGPAR_OFF) |

## Reproduced

* The four rows (uhdm2rtlil yosys_issues issue_3773 v2, sv_elab_issues
  issue_78 v0, issue_191 r35, issue_289), both modes: CMP_FAIL on the base,
  STRICT_EQUAL on the implementer's binary and on the verified binary; exit
  0 for ours and for uhdm-dump everywhere.
* The implementer's 40 cases, both views: every case under tests/probe
  STRICT_EQUAL; the residues as described, except BR r02 / r03, which are
  STRICT_EQUAL on the verified binary (§ castParenParamKinds850v).
* The master's cells y01 to y04 (default view lines golden/ours, base ->
  implementer -> verified):
  y01 94 -> 59 -> 66 (CMP_FAIL throughout; the conditional `f(1 ? 2 : 3)`
  gets the base's stamp back: § litOpArgCondArm850v abstains), y02 74 -> 62
  -> STRICT_EQUAL both views, y03 145 -> 11 -> STRICT_EQUAL both views, y04
  STRICT_NOTEQUAL -> STRICT_EQUAL -> STRICT_EQUAL.

## Is a rule written twice

* § litOpArgBare850 stands in `argCtxOk`, the one predicate that decides
  whether a call's actual wears the formal's typespec, beside §
  constOpArgBare750 (operation actual of a PACKAGE callee whose leaves are
  literals or parameters).  Both say "an operation reduceExpr folds is
  bare"; they overlap on a package callee with literal leaves (same
  answer).  Not merged: 750's parameter-leaf clause has its own pairs
  (`P - 1` and `P + 1` behave differently for a module callee, the ground
  of passes 843 and 845), so one predicate would carry both clause sets.
* § castParenParamDeclTs850 re-wrote, in the elaborated arm of the size
  cast, the definition arm's reuse of the parameter's declaration
  int_typespec and the reference it hangs on it.  Merged: one lambda
  (`parenRef850`, ExprEmit.cpp) writes the reference for both arms; the
  definition arm reuses the object, the elaborated arm copies it.  Byte
  identical on all 302 runs of the grid and on the neighbour cases.
  Pass 846's cast code binds the width's SCOPE (§ pkgLetCastWidthBind846),
  not the typespec: no overlap.
* § genClsNoDefTypeParam850 widens § genericClassNoDefaultListed408's
  admission in the same function (`genericClassNoDefault408`): one site.
* § classCallNoFold850 is one predicate (`classCallKeeps850`) read by the
  module keep list, the generate-scope keep list (where § r191ConstCallKeeps
  and the others stand) and `constCallFold`.  § letDefaultNoFold846 records
  its "do not fold" in `tryFoldConst` for a let's default, another site
  and another construct: no overlap.

## What broke and the fixes

1. `f(1'bx ? 2 : 3)`, `f(4'bx + 1)`, `f(8'hzz & 8'h0f)`, `f(1 / 0)`,
   `f((1'bx ? 2 : 3) + 1)`: STRICT_EQUAL on the base, CMP_FAIL on the
   implementer's binary (golden stamps the operation: reduceExpr does not
   fold an unknown value).  § litOpArgKnown850v: the law fires only when
   slang's value of the actual and of every condition is known and no
   literal leaf has an x or z bit.  5 right-to-wrong cells -> 0.
2. `f(1 ? 2 : 3)` (y01 line 12): golden stamps the selected ARM constant
   (size the formal's width), the implementer's binary stamped nothing.
   § litOpArgCondArm850v: a top conditional whose selected arm is a literal
   abstains (the base's stamp on the conditional stays: residue LR).
3. `class D #(type T = int, type U)` (y03): slang's invalid specialization
   forces every type parameter to the error type, the defaulted one too;
   golden writes the default's typespec.  § genClsTpDefaultTs850v writes a
   built-in default's typespec; a typedef or class default keeps the class
   out of the listing (base).
4. A method body using the unset type parameter (`T v;`, `T'(2)`): the
   listing wrote a logic_typespec golden lacks (an object neither golden
   nor the base has).  § genClsBodyErr850v: such a class abstains.
5. An enum member (`typedef enum {A, B} e_t; e_t e;`): the listing writes
   the typedef unnamed and unlisted (new objects; the base does the same
   for `class D #(int N)`).  § genClsEnumTd850v: such a class abstains.
6. A class call kept in a generate scope (`if (1) begin : g ... assign t =
   C#(4)::f(1);`): a new func_call whose literal actual had no parent
   (golden parents it).  § clsKeepArgParent850v parents it.
7. Gap closed: `(LW)'(a)` with LW `logic [3:0]`, `integer`, `bit [3:0]`
   (y02's LW, the implementer's residues BR r02 r03): golden a copy of the
   declaration typespec without vpiExpr.  § castParenParamKinds850v.

## Grid (held out: 116 cells of the verifier, both views)

Axes: L (the actual's form: every literal form with x/z, division by
zero, conditional with literal / operation / cast / unary / nested arm,
true / false / x condition, conditional under an operation, unary minus,
signed cast inside, signed and byte formals, named argument, a task in an
initial block, always_comb, a parameter default, a generate condition, a
generate-for with a genvar and with literals, an instance port, two
instances, `$display`, a package callee, two calls in one assignment);
B (int, integer, bit, logic, signed, ranged untyped, untyped override,
two instances with overrides, double parentheses, two casts, a function
body, an initial block, an instance's always_comb, an interface, a
generate-if and generate-for, a parameter default, a port connection);
G (type parameter with default before and after the one without, default
naming the other, a typedef or a class, value parameter without default
beside, extends, package, enum member, localparam type, a variable of a
specialization, a continuous assignment call, a property, two
parameters, a constraint, a local and a cast in a method body, a typedef
of int); K (parameter actual, typedef of a specialization, two calls, a
generate-if, a generate-for with a genvar, a nested call, a net
initializer, a literal operation actual, a concatenation, a cast, a base
class's method, two instances, a package function, a virtual class, an
interface, an initial block, a call through a function body).
What all cells share: one file, `--nobuiltin`, a top module, 8-bit
outputs; the classes are unit-scope except g08 / k03.

On the verified binary: 0 cells right on the base and wrong after; 0
cells with an object key neither golden nor the base has (idlist23, both
views, every grid and the implementer's cases).  Every switch moves only
its own cells (12 switches, default view, the cells listed per switch).
Exit 0 everywhere except K k09 (slang rejects `C::f` of a generic class,
exit 3 on both binaries).

The base binary dies (signal 11) on `class D #(type T); int k; endclass`
with `D #(int) h;` in a module, elaborated view (tests/probe/v11u850repro/
cases/G/gn05_var_of_spec): the verified binary writes it STRICT_EQUAL; with
R11U850_GENCLSTP_OFF the death is back.  Not this pass's.

## Switch-off identity

* R11U850_OFF=1 and R11V850_OFF=1: the base's bytes on 150 of 151 cells
  per view (k09 writes no database; gn05 elaborated dies with the base).
* R11V850_OFF=1: the implementer's bytes on 150 of 151 cells per view.

## Residues

* LR: a top conditional whose selected arm is a literal (golden stamps
  the arm); `(4'bx == 4'b1) + 1` (golden folds an x comparison).
* GR: typedef or class defaults, bodies using the unset parameter, enum
  members (the class stays unlisted, as on the base).
* KR: two calls in one assignment (KA of the implementer), a module
  instantiated twice with `C#(M)::f(1)`, a call through a function body;
  kr04: the literal actual of a class call at module scope is unparented
  (R1: base and verified alike, golden parents it at the func_call: the
  call is the definition's own object, so no law of this pass creates it).
* K kp02 (generate-for): STRICT_EQUAL, but two weakly referenced
  gen_scope_array copies golden and the base list are gone (not compared).
* The y02 dump lists the copies at another position of the weakly
  referenced list than golden's (serialization order: golden mints them
  at elaboration, ours at emission); neither comparator reads that order.

## Census (tools/probe of the main tree, both views)

The verified binary on every dut.sv / dut.v under tools/probe, both views,
3 jobs: 66160 runs; 0 deaths by a signal; 58 exit 5 (an exception: a
`real` assigned `'1`, sequence repetition and `first_match` cells of
passes 113, 404, 847, 851); 2 exit 3 with an exception text
(v11u511repro slfail CQ/cq04_param); 260 exit 4.  The base binary on the
same files gives the same exit status on every run: 0 deaths the base
does not have.  The two `let` cells of v11u840repro do not die.

## The eight rows left

Byte-identical on the base and the verified binary, both modes; keys as
the implementer's table (golden-only / ours-only, default mode): 240 h0
2/1, 995 7/0, 2057 5/7, 2029 19/6 (exit 4), 1152 16/12, 67 36/0, 565
15/32, 1883 2/4.

## Prediction of the gate's movers (written before the gate)

* regressions=0 in every stage.
* probe: pass 846's movers (3 CONVERSION v11u514repro VL/l05,
  v11u574repro lt/l09, lt/l13; 2 CHANGE lt/l07, lt/l12; 71 fresh cases of
  r11u846repro and v11u846repro); pass 850's CONVERSION v11u276repro
  VC/vc03_class_static, v11u410repro VP/vp03, v11u479repro VC/vc19 and the
  fresh cases of r11u850repro (28) and v11u850repro (54).
* surelog: pass 846's 4 CONVERSION (various/elab_sys_tasks.sv under Yosys
  and YosysTestSuite, both modes); none of 850.
* uhdm2rtlil: pass 846's issue_3960 (both modes); pass 850's issue_3773 v2,
  issue_78 v0, issue_191 r35, issue_289 (both modes); possibly a row with a
  parenthesized width over a logic, integer or bit parameter.
* svtests: none.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary: exit 0.

* probe: regressions=0 conversions=6 changes=2 only-fresh=153 (all EQUAL):
  pass 850's v11u276repro VC/vc03_class_static, v11u410repro VP/vp03,
  v11u479repro VC/vc19; pass 846's v11u514repro VL/l05, v11u574repro
  lt/l09, lt/l13 and changes lt/l07, lt/l12; fresh 71 (846) + 28 + 54.
* surelog: regressions=0 conversions=4 (846: elab_sys_tasks.sv, Yosys
  and YosysTestSuite, both modes).
* uhdm2rtlil: regressions=0 conversions=10: 850's issue_3773 v2,
  issue_78 v0, issue_191 r35, issue_289 and 846's issue_3960, both modes.
* svtests: regressions=0 conversions=0 changes=0.

As predicted, no other mover.  Content scan against the control of the
pushed head plus 845: 176 rows moved, every one a gate mover above, a
fresh case, Verilator/t_gen_for.v default (pass 846's) or the two rows
that read RAW_STRICT_EQUAL in every scan (t07, tnoc).  No open row moved.

No independent verifier other than this one ran on this pass.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 846, 843 and
851, above task 853 of the same landing: the merge was clean, and the
pass's four directories are the verifier's. The tree's build is the
landing binary. Base binary: the build of the head with task 853.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): 232 keep the base's bytes in both views. One moves
  toward golden, the second landing cell of pass 841 (a class static
  call at a continuous assignment in a generate block): from a
  structural difference to a strict one in the definition view (29 ->
  22 differing dump lines), 91 -> 77 lines in the elaborated view, by
  place there ours-only 3 -> 1 with nothing added past golden and
  nothing lost that golden has. The landing cells of the seven
  landings before this one keep their bytes.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read): z02 (a cast to a parenthesised
  parameter of every kind), z03 (a class with a type parameter with
  and without a default) and z04 (a class static call in a continuous
  assignment) are STRICT_EQUAL in both views, from a structural
  difference (z04: a strict one in the definition view). z01 (literal
  operations as actuals) moves 94 -> 66 differing dump lines (308 ->
  280): the conditional whose selected arm is a literal, a constant
  the base writes too, and a generate-block variable's parent stay.
- The pass's own 113 cells, in both views and again as one compilation
  unit. Of the 82 gate cases, in the definition view 56 go from a
  structural difference to STRICT_EQUAL, 12 from a strict one, 14 keep
  their bytes. In the elaborated view 65, 2 and 14, and on one the
  base dies with a segmentation fault where the database is
  STRICT_EQUAL now (G/gn05_var_of_spec: a variable of a class
  specialization whose type parameter has no default). The head dies
  there too: the death is not this pass's, the pass ends it.
- Of the 31 residue cells none stands further from golden than on the
  base: 26 keep their bytes in the definition view, 3 become
  STRICT_EQUAL, 2 move. One cell is flagged by object keys in the
  elaborated view, K/kp02_gen_for (STRICT_EQUAL by both comparators):
  golden and the base list three generate-scope arrays that nothing
  reaches, the pass lists one. By place among reached objects:
  golden-only 6 -> 0, ours-only 3 -> 0.
- Every `dut.sv` and `dut.v` under `tools/probe` on the landing binary,
  in both views (66,510 runs): no run ends by a signal or a timeout.
  Four end inside slang, the listed ones. No death that is not listed.

### The landing gate

One gate for this pass and task 853 below it, on the landing binary of
the two, all five stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=110 only-committed=0
    evidence    runs=66510 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 3 probe conversions (v11u276repro
VC/vc03_class_static, v11u410repro VP/vp03, v11u479repro VC/vc19), 82
of the fresh probe cases and the 8 uhdm2rtlil conversions (yosys_issues
issue_3773 v2, sv_elab_issues issue_78 v0, issue_191 r35 and issue_289,
both modes). The downstream verdict of issue_78 v0 moves from
EQUIVALENT to IDENTICAL. Content scan against the control sweep of the
head: beside the fresh cases, 11 rows moved content, all of this pass
and the ones the verifier's scan named (the three probe movers and the
four converted tests in both modes). Eight sv-tests rows differ by path
only, as in every scan. No row reads SLANG_CRASH.
