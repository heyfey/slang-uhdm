# r11u561repro — the typed-constructor head that Surelog v1.92 moved

Implementer pass 561 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. No independent verifier has run on this pass yet (the
verify-pass of slot A follows it).

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Pass 411's laws (§ typedCtorClassArgNet411, § typedCtorNotProgram411v)
transcribe what Surelog v1.88 wrote for a typed constructor call
`C::new(args)`: one argument, a ref_obj named by the class, bound to an
implicit module wire, the written actuals dropped. Fifteen probe cases of
those laws and the two sv-tests rows chapter-8/8.8--typed_constructor.sv and
8.8--typed_constructor_param.sv left EQUAL when the goldens moved to v1.92.
What does v1.92 write, and which commit changed it?

## The answer: Surelog 2e69963163

`2e69963163` "Report incompatible unpacked-array and class-handle
assignments" (#4303) says it in its message: "`C::new` was compiled with the
class scope as a constructor ARGUMENT, bound to a fabricated net named C. It
is now the method_func_call's Prefix (a ref_obj naming the class) and the
arguments start after it." (`git -C third_party/Surelog log v1.88..v1.92 -S
classNewPrefix` names this commit alone.)

The head of every target (tc01, pristine binary): golden has no `logic_net
work@top.C` under the module (our `+  |vpiNet: logic_net (work@top.C)`), the
method_func_call `new` carries `vpiPrefix: ref_obj (work@top.C)` where we
carry `vpiArgument: ref_obj (work@top.C)` with `vpiActual: logic_net`, and
when the call has actuals golden lists them (`- constant 5`) where we
dropped them.

## The laws

### § typedCtorClassPrefix561 — switch `R11U561_CTORPREFIX_OFF`

Source: `CompileHelper::classNewPrefix`
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4943-4955), called
by `CompileExpression` for `paClass_new`
(src/DesignCompile/CompileExpression.cpp:2209-2227) and by the `= new`
statement of `CompileHelper::compileBlockingAssignment`
(CompileHelper.cpp:5232-5241).

Rule: a typed constructor call `C::new`, `C#(...)::new(...)` is a
`method_func_call` named `new` whose PREFIX is a ref_obj named by the class
identifier (the first child of the Class_type), spanning the Class_type (the
name with its parameter list), unbound (no vpiActual, no net anywhere); its
arguments are the written actuals after the class scope, compiled exactly as
those of an untyped `new(...)` (compileTfCallArguments). It supersedes on this
matrix § typedCtorClassArgNet411 and § typedCtorNotProgram411v: where the new
law fires the old one does not; the old laws stay in the source with their
switches and fire again when `R11U561_CTORPREFIX_OFF` is set (the v1.88
output). The 561 law no longer depends on `R11U411_TYPEDCTOR_OFF`.

### § typedCtorScopedPrefix561 — switch `R11U561_CTORSCOPED_OFF`

Source: classNewPrefix (CompileHelper.cpp:4947-4952): `name =
fC->Child(classType)`, `populateCoreMembers(classType, classType, ref)`.
A scoped class name `pk::C`, `Outer::Inner` is one Class_type whose first
child is its FIRST identifier: the prefix is the ref_obj `pk` (`Outer`),
spanning the whole `pk::C` (`Outer::Inner`, `pk::C#(3)`). Pass 411 abstained
on a scoped name (its residue v11u411 VT/vt05 converts).

### § typedCtorMacroPrefix561 — switch `R11U561_CTORMACRO_OFF`

Surelog writes the prefix whether the class name came from a macro or not;
pass 411 abstained on a macro-written name. Our setLoc maps the span as for
every macro-expanded expression and the grid reads it equal (GP/g03: the
whole `T::new(V)` from a macro, span 8:9-8:10 on both sides; GP/g16: the
class name alone from a macro).

`R11U561_OFF` drops the whole pass.

## The grid (Surelog v1.92 goldens; drivers/grid.sh)

| case | shape | pristine | pass 561 |
|---|---|---|---|
| GP/g01 | `pk::C::new(7)` | NOT_EQUAL | STRICT_EQUAL |
| GP/g02 | `C#(4)::new(1)` in an interface | NOT_EQUAL | STRICT_EQUAL |
| GP/g03 | `` `MK(C, 9) `` = `C::new(9)` from a macro | NOT_EQUAL | STRICT_EQUAL |
| GP/g04 | `C::new(x, y + 1)` (signal and expression actuals) | NOT_EQUAL | STRICT_EQUAL |
| GP/g05 | `C::new(k)` in a class method, actual a formal | NOT_EQUAL | STRICT_EQUAL |
| GP/g07 | `C::new(5)`, `C::new()` with default formals | NOT_EQUAL | STRICT_EQUAL |
| GP/g10 | `C::new(k + 1)` in a package function | NOT_EQUAL | STRICT_EQUAL |
| GP/g12 | `C#(.T(2))::new(.v(1))`, `C#(2)::new` | NOT_EQUAL | STRICT_EQUAL |
| GP/g15 | `pk::C#(3)::new(1)` | NOT_EQUAL | STRICT_EQUAL |
| GP/g16 | `` `CLS::new(4) `` (class name from a macro) | NOT_EQUAL | STRICT_EQUAL |
| tools GP/g06 | `B o = C::new(3);` a block declaration (control) | STRICT_EQUAL | STRICT_EQUAL |
| tools GP/g08 | `Outer::Inner::new(6)` | NOT_EQUAL | NOT_EQUAL (residue) |
| tools GP/g09 | `B o = C::new(8);` a module variable | NOT_EQUAL | NOT_EQUAL (residue) |
| tools GP/g14 | `B o = new(8);` a module variable (control of g09) | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SR/sr01 | `return C::new(11);` | Surelog syntax error | out of scope |
| tools SR/sr02 | `rd(C::new(12))` | Surelog syntax error | out of scope |
| r11u411 TC/tc01-tc06 | the pass 411 cases | NOT_EQUAL | STRICT_EQUAL |
| v11u411 VT/vt01-04, vt07-11 | the v11u411 cases | NOT_EQUAL | STRICT_EQUAL |
| tools v11u411 VT/vt05 | `pk::C::new` (411 residue) | NOT_EQUAL | STRICT_EQUAL |
| tools v11u411 VT/vt06 | `C#(4)::new` in an interface (411 residue) | NOT_EQUAL | STRICT_EQUAL |
| v11u224 HX/hx07 | `rw.parent = d::new;` | NOT_EQUAL | STRICT_EQUAL |

The cases that judge STRICT_EQUAL moved to
tests/probe/r11u561repro/cases/GP/ with LAW files; the pass 411 cases and
hx07 carry `typedCtorClassPrefix561` as an added line of their LAW files.

Switch-off identity: on all 31 grid and target cases, the pass binary with
`R11U561_OFF=1` and with `R11U561_CTORPREFIX_OFF=1` writes a database
byte-identical to the pristine binary's; `R11U561_CTORSCOPED_OFF=1` on
g01/g08/g15 and `R11U561_CTORMACRO_OFF=1` on g03/g16 likewise.

## Out of scope

Surelog v1.92 rejects `C::new` anywhere but the right side of an assignment
(cases SR/sr01 `return C::new(11)`, SR/sr02 `rd(C::new(12))`: syntax errors,
no database). slang accepts both.

## Residues

- GP/g08 `Outer::Inner::new(6)`: the prefix now matches; the first
  differing object is the variable `Outer::Inner o` — golden
  `unsupported_typespec (Outer::Inner)` on a `logic_var`, ours a
  `class_typespec` on a `class_var` (a nested-class type reference, not this
  law).
- GP/g09 `B o = C::new(8);` and its untyped control GP/g14 `B o = new(8);`
  at module scope: the first differing object is the class_var's vpiExpr
  `method_func_call new` — golden lists the actuals (and for g09 the prefix
  `work@top.o.C`), ours none; the class_var's class_typespec spans
  `B o = new(8)` (4:3-4:15) in golden, the type name alone in ours. The
  module variable initializer is emitted by ModuleEmit (the `config_db#(...)
  misc2 = new;` arm), another site, untouched here.
- The seven sv-tests rows generic/member/class_member_test_2, _3, _4, _6,
  _7, _8, _9 are not this rule: none has a constructor call. Their first
  differing object is the design's `vpiTaskFunc: task (myclass::subtask)`
  (golden lists the out-of-body class method `task myclass::subtask(...)`
  written at file scope under the design; ours does not) — the subject of
  pass 560 (out-of-body class methods at file scope), left to it.

## Movers

Predicted (every source of the gate's corpora with a typed constructor call
outside a comment or a `function C::new` definition, fence-filtered; UVM has
none): the 15 target probe cases, v11u224repro HX/hx07, the new GP cases, and
the sv-tests rows chapter-8/8.8--typed_constructor.sv and
8.8--typed_constructor_param.sv. The Surelog corpus copies of the two chapter-8
tests (third_party/tests/Google) and the uhdm2rtlil sv_tests copies are not
rows of the baselines.

Observed (one full gate, five stages, on the pass binary; exit 0):

    probe       regressions=0 conversions=33 changes=0 only-fresh=42 only-committed=0
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT 16, EQUIVALENT 52, IDENTICAL 1388,
                SLANG_REJECT 68, STATUS_DIFF 9 of 1533; not excused 0)
    svtests     regressions=0 conversions=2 changes=0

The conversions of this pass: probe r11u411repro TC/tc01-tc06,
v11u411repro VT/vt01-vt04, vt07-vt11, v11u224repro HX/hx07 (16, NOT_EQUAL ->
EQUAL); the ten new cases r11u561repro GP/g01, g02, g03, g04, g05, g07, g10,
g12, g15, g16 (fresh, EQUAL); sv-tests chapter-8/8.8--typed_constructor.sv and
8.8--typed_constructor_param.sv (DIFFERENT -> EQUAL). Predicted = observed.

The other conversions of the gate are the base's, not this pass's: the base
commit holds pass 558 (non-ANSI port expressions) whose rows are not promoted
in its baselines yet. The pristine binary of the base alone converts exactly
those rows (probe filter over the 17 port-expression cases: conversions=17;
Surelog ExplicitPort, ExplicitPortExpressions, ExplictiPorts, PortExpr in both
modes: conversions=8; uhdm2rtlil lrm_header_port_expr in both modes:
conversions=2), and pass 558's 32 new cases are the rest of only-fresh.
