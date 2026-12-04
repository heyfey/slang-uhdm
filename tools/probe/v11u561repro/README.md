# v11u561repro — verifier of pass 561 (typed-constructor class prefix)

Verdict: **ACCEPT-WITH-FIX**.

Direction in every diff below: LHS, `-`, golden = Surelog v1.92; RHS, `+` = ours.

## Reproduction

The implementer's patch applied cleanly to the base; the rebuilt binary is
byte-identical (md5) to the implementer's frozen binary. Its grid
(tools/probe/r11u561repro/README.md) reads as reported.

Switch-off identity (58 cases: the implementer's grid and targets, the
v11u411 residues and this pass's attack grid; the two Surelog-rejected
SR cases excluded), each database compared byte for byte:

| verified binary with | against | result |
|---|---|---|
| `R11U561_OFF=1` | pristine | 58 same |
| `R11U561_CTORPREFIX_OFF=1` | pristine | 58 same |
| `R11U561_CTORPREFIX_OFF=1 R11U411_TYPEDCTOR_OFF=1` | pristine with `R11U411_TYPEDCTOR_OFF=1` | 58 same |
| `R11U561_CTORSCOPED_OFF=1` (g01, g15, g08, AT/b01, b05, b07) | pristine | 6 same |
| `R11U561_CTORMACRO_OFF=1` (g03, g16, AT/c01, c03) | pristine | 4 same |
| `R11V561_OFF=1`, `R11V561_CTORUNIT_OFF=1` | the implementer's binary | 58 same |
| (no switch) | the implementer's binary | 56 same; AT/b05, b07 differ (the fix) |

## What broke

A gap of § typedCtorScopedPrefix561, not a pristine-right cell: a class
reached through `$unit::C::new(...)` (AT/b05, AT/b07 `$unit::C#(2)::new(k)`).
Surelog's Class_type's first child is the `$unit` keyword, so classNewPrefix
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4947-4952) writes
`vpiPrefix: ref_obj ($unit)` spanning `$unit::C` (golden
`ref_obj (work@top.$unit), line:6:15, endln:6:23`). The implementer's head
walk read no name from slang's `UnitScope` keyword name and fell through to
the untyped form (no prefix): NOT_EQUAL on pristine and on the pass.

Fix: in the head walk of § typedCtorScopedPrefix561, a `UnitScope` head names
the prefix `$unit` (switch `R11V561_CTORUNIT_OFF`, `lawFixOn(561, ...)`, so
`R11U561_OFF` and `R11V561_OFF` drop it too). Both cases read STRICT_EQUAL.

No pristine-right, patched-wrong cell was found.

## Attack grid (Surelog v1.92 goldens; pristine / pass 561 / verified)

| case | shape | pristine | pass | verified |
|---|---|---|---|---|
| AT/a01 | class property initializer `B o = C::new(3);` | NOT_EQUAL | EQUAL | EQUAL |
| AT/a02 | function local declaration initializer; task output assignment | NOT_EQUAL | EQUAL | EQUAL |
| AT/a04 | program, `C#(P)::new(P)` with a program localparam | NOT_EQUAL | EQUAL | EQUAL |
| AT/a05 | type-parameter class, positional and named (`.T(logic [3:0])`) | NOT_EQUAL | EQUAL | EQUAL |
| AT/a07 | multi-line call, comment and spaces between name, `#( )` and `::` | NOT_EQUAL | EQUAL | EQUAL |
| AT/a08 | macro actual, call actuals, empty middle actual | NOT_EQUAL | EQUAL | EQUAL |
| AT/a09 | class with no constructor, `C::new` and `C::new()` | NOT_EQUAL | EQUAL | EQUAL |
| AT/a10 | class declared in the module; static factory `C::new` inside the class | NOT_EQUAL | EQUAL | EQUAL |
| AT/a11 | generate loop, always block, if, for | NOT_EQUAL | EQUAL | EQUAL |
| AT/a12 | two instances of a module with the call | NOT_EQUAL | EQUAL | EQUAL |
| AT/a13 | class method, actuals a property and `this.k + s` | NOT_EQUAL | EQUAL | EQUAL |
| AT/a14 | `import pk::*` with `pk::C#(.W(2))::new` and `C#(3)::new` | NOT_EQUAL | EQUAL | EQUAL |
| AT/a16 | module parameter actual | NOT_EQUAL | EQUAL | EQUAL |
| AT/b01 | `pk::C5::new` (package typedef of a specialization), `pk::C#(pk::C5::W)::new` | NOT_EQUAL | EQUAL | EQUAL |
| AT/b02 | macro for `C#(3)`, for the parameter, for a comma list of actuals | NOT_EQUAL | EQUAL | EQUAL |
| AT/b04 | actual `this` and `null`; call in a class declared in an interface | NOT_EQUAL | EQUAL | EQUAL |
| AT/b05 | `$unit::C::new(1)` | NOT_EQUAL | NOT_EQUAL | EQUAL (fix) |
| AT/b06 | parameterized base, `C::new`, `C#(3)::new` | NOT_EQUAL | EQUAL | EQUAL |
| AT/b07 | `$unit::C#(2)::new(k)` in a function | NOT_EQUAL | NOT_EQUAL | EQUAL (fix) |
| AT/c01 | `` `MK(C#(3), 1) ``, nested macro | NOT_EQUAL | EQUAL | EQUAL |
| AT/c02 | two-line statement macro with `pk::C`; `` `PC::new `` with PC = `pk::C` | NOT_EQUAL | EQUAL | EQUAL |
| AT/c03 | macro class name in a class method | NOT_EQUAL | EQUAL | EQUAL |
| tools AT/a15 | untyped `new(f(2), 3)`, `new(1, )`, `new(.b(4))`, `new` (control) | EQUAL | EQUAL | EQUAL |
| tools AT/a03 | array element, `this.` member, inside a constructor | NOT_EQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL (residue) |
| tools AT/a06 | `typedef C CT` at file scope of an imported class; `CT::new`, `C::new` | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL (residue) |
| tools AT/b03 | fork, case, foreach, do-while | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL (residue) |

Surelog v1.92 rejects a nonblocking `o <= C::new(1)` (syntax error; removed
from b03), as the implementer found for a return value and a call actual.

## Residues (none is the law's; every prefix and actual matches golden)

- AT/a03: the left-side `bit_select arr[0]` inside a class constructor spans
  the index only in golden (8:9-8:10) and the whole select in ours (8:5-8:11).
- AT/a06: golden lists the file-scope `typedef C CT` (`class_typespec CT`)
  under the module and the instance; ours does not (a `$unit` typedef of a
  class).
- AT/b03: the `foreach (a[i])` loop variable over a class-handle array is an
  `int_var` in golden, a `class_var` in ours.
- The implementer's residues GP/g08, g09, g14 and the seven
  class_member_test rows were not re-decoded beyond reading them.

## The old laws of pass 411

v1.92 no longer has the program exception: AT/a04 (program) reads the same
prefix form as a module, unbound, no net; with `R11U561_CTORPREFIX_OFF` the
411 laws (including § typedCtorNotProgram411v) return the pristine bytes.

## Gate

One full gate (five stages) on the verified binary at base 8ec22d870, exit 0:

    probe       regressions=0 conversions=16 changes=0 only-fresh=32 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT 16, EQUIVALENT 52, IDENTICAL 1388,
                SLANG_REJECT 68, STATUS_DIFF 9 of 1533; not excused 0)
    svtests     regressions=0 conversions=2 changes=0

Movers: probe r11u411repro TC/tc01-tc06, v11u411repro VT/vt01-vt04,
vt07-vt11, v11u224repro HX/hx07 (16, NOT_EQUAL -> EQUAL); fresh, all EQUAL:
r11u561repro GP (10) and v11u561repro AT (22); sv-tests
chapter-8/8.8--typed_constructor.sv and 8.8--typed_constructor_param.sv.
Exactly the implementer's movers (its surelog and uhdm2rtlil conversions
were pass 558's, promoted on this base) plus this pass's cases.
