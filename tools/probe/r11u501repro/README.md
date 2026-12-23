# r11u501 — § classStaticCallBinds501: a static call through a compilation-unit class is a linked func_call (v1.88)

Base cc7a03478 (v1.88 matrix, passes 494 to 499 landed). Control sweep /tmp/int498. No independent
verifier has run on this pass yet.

## Census (tools/probe/r11u501repro/census.md)

First uhdm-cmp divergence of 3177 rows: probe NOT_EQUAL 1882, uhdm2rtlil CMP_NOTEQUAL 640, sv-tests
DIFFERENT 562, Surelog CMP_NOTEQUAL 93 (the baseline tests minus the fenced names; 128 rows of tests new
in v1.88 are outside results/golden_surelog.csv and were not censused). Top ten (LHS golden):

| rank | head | rows | probe / surelog / uhdm2rtlil / sv-tests |
|---|---|---|---|
| 1 | constant, vpiDecompile golden-only | 411 | 319 / 6 / 80 / 6 (many constant-fold rules, pass 500's `$bits` among them) |
| 2 | func_call, vpiFunction golden-only | 177 | 17 / 9 / 0 / 151 — **this pass** |
| 3 | func_call, vpiArgument golden-only | 163 | 161 / 0 / 2 / 0 (119: `return f(x)` kept as a call) |
| 4 | logic_typespec, vpiRange golden-only | 127 | 93 / 8 / 26 / 0 |
| 5 | constant, vpiParent golden-only | 95 | 89 / 2 / 4 / 0 |
| 6 | ref_typespec, vpiName golden-only | 93 | 89 / 0 / 4 / 0 |
| 7 | hier_path, vpiActual golden-only | 91 | 73 / 2 / 16 / 0 |
| 8 | constant, vpiSize golden-only | 79 | 44 / 8 / 24 / 3 |
| 9 | module_inst, vpiName golden-only | 66 | 62 / 0 / 4 / 0 |
| 10 | union_typespec, vpiTagged golden-only | 62 | 47 / 2 / 2 / 11 |

Rank 1 breaks into many unrelated folds. Rank 2 is one Surelog commit, so this pass takes rank 2:
golden `func_call (Cls::f)` linked to the class's function where ours wrote the v1.87 bare
`ref_obj (Cls::f)` with its arguments dropped. 160 of the 177 rows are `process::self()` (UVM: 151
sv-tests, 9 Surelog rows); 17 are probe cases (`C::mk()`, `item::sget()`, `cp#(...)::g()`).

## The rule (Surelog bc5730cbe4 "Bind a call to a static method of a class", new in v1.88)

- third_party/Surelog/src/DesignCompile/CompileExpression.cpp:6925-6928: in compileComplexFuncCall's
  class_scope arm, when getTaskFunc missed (`call == nullptr`), the first written segment names no
  package (`pack == nullptr`), an argument list follows (`paList_of_arguments`: `C::f()` yes, a bare
  `C::f` no), and `design->getClassDefinition(<first>)` or `("work@" + <first>)` finds a class, a
  `func_call` is minted (:6951) at the class-name token (:6953), named `<first>::<last>` with its
  arguments (:7036-7041). Always a func_call, a task too.
- The keys are literal: a compilation-unit class registers as `work@C`
  (src/DesignCompile/ResolveSymbols.cpp:160-165), a builtin class as its bare name
  (src/DesignCompile/Builtin.cpp:392); a package class is `pkg::C` (ResolveSymbols.cpp:121-131) and a
  module class `work@top::C` (:180-194), which never match. So a module-local `C` shadowing a $unit `C`
  binds the $unit class (sc26).
- src/DesignCompile/CompileDesign.cpp:287-345 `bindPendingClassMethodCalls`, run once after the class
  phase (:455): the class's own `getTask_funcs()` (:298-305) by name; a function links
  (`fc->Function`, :342), a task or an inherited method stays unlinked. A class with param_assigns
  (:314-337) gets a CLONE of the method carrying one param_assign per parameter, parented at the call.
  The list is cleared (:345), so a call compiled later (at elaboration) is never bound.
- src/DesignCompile/CompileDesign.cpp:424-427: the builtin classes are registered after modules and
  programs compile and before the class phase (:452). A builtin-class call fires only when compiled
  with the classes (an in-body class method) or at elaboration.

## The law (switch R11U501_CLSCALL_OFF; R11U501_OFF drops the pass)

Predicate `unitClassStaticCall501` and frontier `inElabGenScope501` (src/EmitHelpers.h); sites:

- src/ExprEmit.cpp, the § staticScopedCall12 class-scope call arm: beside § 26's out-of-body hit, the
  v1.88 arm mints the func_call (the § 26 code path: class-token span, § 144 argument window), named
  arguments in WRITTEN order (no callee at compile time; a07, sc37), the link to the unit class's
  own function through subMap or the § 26 deferred bind, no link for a task / an inherited method /
  an elaboration-time compile (elaborated gen scope, gen-scope process, elaborated port HighConn,
  elaborated module-variable initializer).
- src/ExprEmit.cpp, § classCallResultMemberRef413: `C::mk().s` builds the base call (sc15).
- src/TypeEmit.cpp, the syntax road (definition listing of a generate body): the same func_call,
  named, at the class token, linked (sc30).
- src/ModuleEmit.cpp, the port call HighConn: the class function is not listed on the module and
  the call's actuals keep their binding (sc36).
- Abstains: a parameterized class, a class with a parameter / localparam, a class after a file-level
  import of a package that declares parameters (all Surelog's clone road, residue); a builtin class
  outside an in-body class method and outside elaboration (sv-tests 9.7--process_cls_*, UVM
  out-of-body `uvm_sequencer_base::wait_for_grant`: golden ref_obj).

## Grid (cases SC; golden v1.88, pristine cc7a03478 vs final)

| cases | shape | pristine | final |
|---|---|---|---|
| sc01-sc03, sc10, sc11, sc14, sc17, sc18, sc20, sc23-sc25, sc29 | args / no args / task / cont assign / in another class / nested / void stmt / operand / two classes / self call / class task / class property arg / function local init | NOT_EQUAL | EQUAL |
| sc09 | inherited static method `D::bf(1)` (unlinked) | NOT_EQUAL | EQUAL |
| sc15 | `C::mk().s` | NOT_EQUAL | EQUAL |
| sc16 | call in a package function | NOT_EQUAL | EQUAL |
| sc26 | module-local `C` shadows $unit `C` | NOT_EQUAL | EQUAL |
| sc28, sc30, sc32 | gen-for process, gen-if cont assign (def view linked, elab unlinked), gen-block function | NOT_EQUAL | EQUAL |
| sc31, sc33 | child instance (under a generate, plain) | NOT_EQUAL | EQUAL |
| sc34, sc40 | module variable initializer (elab only, unlinked) | NOT_EQUAL | EQUAL |
| sc36 | port actual `.i(C::f(i))` | NOT_EQUAL | STRICT_NOTEQUAL (depth: one object fewer, below) |
| sc37 | named arguments | NOT_EQUAL | EQUAL |
| sc39 | class uses a package type, no import | NOT_EQUAL | EQUAL |
| sc04, sc05, sc06, sc12, sc21, sc27 | controls: package class in package, `p::C::f`, module class, typedef alias, no parens, package named `C` | EQUAL | EQUAL |
| sc07, sc08, sc19, sc22, sc38 | residues: parameterized class (`#(16)`, `#()`, named), localparam, file-level import of a parameter package | NOT_EQUAL | NOT_EQUAL |
| sc13 | control: extern out-of-body (§ 26), function fullname | STRICT_NOTEQUAL | STRICT_NOTEQUAL |

33 cells moved to tests/probe/r11u501repro/cases/SC with LAW files; sc07, sc08, sc13, sc19, sc22, sc38
stay here. With R11U501_OFF=1 or R11U501_CLSCALL_OFF=1 the final binary writes the pristine bytes on
all 39 cells.

Pass 513 (§ classCallParamClone513, tools/probe/r11u513repro/README.md) converted the clone-road
residues sc07, sc08, sc19, sc22, sc38: they moved to tests/probe/r11u513repro/cases/SC.

## Movers (final binary vs control /tmp/int498)

Predicted before building: the 177 rank-2 rows; every sv-tests UVM row (151, all DIFFERENT) and the 9
Surelog UVM rows (BuildUVMPkg, MiniAmiq, Scoreboard default, SeqDriver, SimpleUVM); the probe cases
that write `<unit class>::f(...)`.

| stage | measured set | back (to EQUAL / STRICT) | still not | moved away |
|---|---|---|---|---|
| probe | 1406 cases writing `X::f(` with a class `X` + 300 random | 42 (39 EQUAL, 3 STRICT_NOTEQUAL) | 81 of the shape set (16 of the 17 cluster rows went EQUAL; vr33 is a parameterized class) | 0 |
| sv-tests | 151 UVM rows + 17 rows writing `X::f(` + 60 random | 0 rows to EQUAL; all 151 UVM rows moved their head past `process::self` | 151 (next head: `array_var` vpiArrayType, uvm_component::m_set_cl_verb::values, census rank 12) | 0 |
| Surelog | the 9 cluster rows + 17 control rows | 0 to CMP_EQUAL; 9 of 9 heads moved past `process::self` (BuildUVMPkg, Scoreboard, SimpleUVM: array_var; MiniAmiq, SeqDriver: ref_typespec under a constant) | 9 | 0 |
| uhdm2rtlil | the 16 tests declaring a class + 40 random (112 rows) | 0 | class_static_method_param (parameterized class) | 0 |

The 42 probe movers are back at their v1.87 baseline status (38 EQUAL, 3 STRICT_NOTEQUAL), and one
beyond it: v11u314repro/cases/VS/vs12_plain_arr_ctl STRICT_NOTEQUAL(fullname) -> EQUAL. Movers: r11u413
CM cm01 cm02 cm04 cm05 cm07 cm09 cm12, r11u477 CD cd21, r11u479 PC pc01 pc03 pc05 pc08 pc09 pc14,
r11u483 IV iv15, v11u152 KW w04_static_call, KX x01_call_then_new x07_call_copy, v11u236 A a07
(STRICT), v11u276 VC vc03_class_static (STRICT), v11u288 VS vs06_class_func, v11u299 VP
vp15_static_cls_nodir, v11u314 VS vs04_2d vs05_2d_last vs12_plain_arr_ctl, v11u411 VM vm04, v11u413
VC vc01 vc02 vc05 vc11 vc14, v11u453 VC vc01, v11u477 VP vp10, v11u479 VC vc02 vc04 vc05 vc08 vc10
vc15 vc16 vc17 vc19 (STRICT).

In one sv-tests UVM row (chapter-16/16.10--property-local-var-uvm) the multiset of class-scope
`func_call` names and the count of linked `process::self` calls (24) and remaining
`ref_obj process::self` (22, out-of-body callers) are identical golden vs ours.

Boundary: the 300 random probe cases, 0 verdict moved; databases ON vs pristine and OFF vs pristine
byte-identical on all 300 when each case runs alone (in a batch loop the first four cases of the list
differed once in both directions; r10buvm2repro/a4_macro differs run to run on the pristine binary
itself). The 60 random sv-tests rows and the 40 random uhdm2rtlil tests: 0 moved.

## Residues

- Parameterized class / class with param_assigns (sc07, sc08, sc19, sc22, sc38; probe
  v11u274repro/cases/VR/vr33_class_struct_param, v11u429repro/cases/VC/vc05 (file-level
  `import p::*` of a package with `parameter RB`); uhdm2rtlil class_static_method_param; Surelog's
  own ClassStaticMethodCall, not in the v1.87 baseline). Golden: `func_call` whose vpiFunction is a
  CLONE of the method (`function: (work@top.f)`, parent the call) carrying `vpiParamAssign` rows (Lhs
  the class parameter, Rhs the call's override or the default), CompileDesign.cpp:314-337. Ours keeps
  the v1.87 ref_obj.
- sc36 STRICT (depth): golden's walk holds 83 objects, ours 82; at #69 golden reaches the parent's
  `logic_net i` (an extra edge under the elaborated HighConn's argument), ours the next `ref_obj i`.
- Not measured: a builtin-class call in a class PROPERTY initializer, and `process::self().x`
  (the § 413 site does not apply the builtin gate).
