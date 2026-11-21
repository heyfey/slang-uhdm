# v11u501 — adversarial verification of pass 501 (§ classStaticCallBinds501)

Base cc7a03478. Implementer patch /tmp/r11u501.patch (81 files, applies clean). Binaries built in
this worktree: pristine = /tmp/pris_cc7a03478.bin (given), patched = the implementer's patch as
delivered, fixed = patched + the two fixes below. Control sweep /tmp/int498.

## Verdict: ACCEPT-WITH-FIX

No attack cell went pristine-right -> patched-wrong at the case level (0 breaks in 45 cases). Two
cells already NOT_EQUAL on both binaries had the law write a wrong link, fixed here:

1. **Nameless callee (R11V501_NAMEBIND_OFF).** Surelog writes a `static function automatic`
   class method with NO name (golden VA va28: `function: (work@U)`), and
   bindPendingClassMethodCalls looks the method up by name (CompileDesign.cpp:298-305), so the
   call stays unlinked. The patched binary linked it. `clsBindName501` (src/law/LawState.h) checks
   the emitted callee's vpiName against the call's method name at the three link points (the
   ExprEmit arm, the TypeEmit syntax road, `drainScopedCallBind26` in src/UhdmExporter.cpp).
   va28: NOT_EQUAL -> EQUAL.
2. **Parameter value (R11V501_PARAMCALL_OFF).** A call in a parameter's value (header
   `parameter`, body or package `localparam`) is the class_scope node's call: golden VA va29 /
   va30 / va31 / va18 write `func_call (U::f)` with its arguments, spanning `U::` (class token to
   method token, 5:22-5:25 over `U::f(3)`, the pristine ref_obj's span) and NO vpiFunction. The
   patched binary spanned the class token (5:22-5:23) and linked. `inParamAssign501`
   (src/EmitHelpers.h) keeps the span and drops the link. The definition-view param_assign now
   equals golden; the cases stay NOT_EQUAL on the elaborated view (residue 2).

Both fixes are read only inside the law's arm (the call is in `clsCalls501` or `fire501` is set),
so `R11U501_OFF=1` and `R11U501_CLSCALL_OFF=1` still write the pristine bytes, and
`R11V501_OFF=1` writes the implementer's bytes.

## Reproduction (fixed binary; the patched binary read the same except where noted)

| measurement | claim | measured |
|---|---|---|
| implementer grid, 39 cells | 32 to EQUAL, sc36 STRICT_NOTEQUAL, 6 controls kept, 6 residues | 32 / 1 / 6 / 6, same on patched and fixed |
| grid, switches off | 39 of 39 pristine bytes | 39 of 39 (CLSCALL_OFF) |
| probe movers vs control | 42 (39 EQUAL, 3 STRICT_NOTEQUAL), 0 away | 42 (39 / 3), the same 42 names, 0 away |
| sv-tests 16.10--property-local-var-uvm, 16.11--sequence-subroutine-uvm | head past process::self | control head `func_call (process::self)` 214:15 vs `ref_obj`; ours `array_var uvm_component::m_set_cl_verb::values` 3061:17 |
| Surelog MiniAmiq, SeqDriver | head to ref_typespec under a constant | control `func_call (process::self)` 879:14; ours `ref_typespec` (both) |
| Surelog BuildUVMPkg, Scoreboard, SimpleUVM | head to array_var | control `func_call (process::self)`; ours `array_var ...m_set_cl_verb::values` (all three) |
| Surelog 5 UVM tests x 2 modes | 0 to EQUAL | 9 CMP_NOTEQUAL + Scoreboard testflags SLANG_REJECT, as control |
| uhdm2rtlil, 16 class tests + 40 random, both modes (112 rows) | 0 away | 112 rows, 0 changed (status and strict) |
| sv-tests, 198 non-UVM rows with `class` or `::` + 10 random UVM rows | 0 away | 208 rows, 0 changed vs control |

## Probe stage filtered to `class` or `::` (fixed binary vs control)

14670 probe cases whose dut.sv has the word `class` or `::` (fenced names excluded): 14595
unchanged, 42 toward golden (the implementer's 42), **0 away**, 33 new (the implementer's moved
cases: 32 EQUAL, sc36 STRICT_NOTEQUAL). No STRICT_NOTEQUAL row changed its strict detail. Totals:
EQUAL 12886, STRICT_NOTEQUAL 934, NOT_EQUAL 850. The 56 cases under tests/probe/r11u501repro and
tests/probe/v11u501repro through scripts/check_probe.py: 54 EQUAL, 2 STRICT_NOTEQUAL (sc36 depth,
va04 fullname = pristine's).

## Switch-off identity

| set | check | result |
|---|---|---|
| 39 grid + 32 VA + 13 VB cells | fixed + R11U501_CLSCALL_OFF = pristine | 84 of 84 |
| 20 random probe cases (class/:: set) | fixed + R11U501_OFF = pristine; + CLSCALL_OFF = pristine; + R11V501_OFF = patched | 60 of 60 |
| 2 UVM sv-tests rows (16.10, 16.11), same output path, old output deleted | fixed + R11U501_OFF = pristine | 2 of 2 |

## Attack grid (45 cases; VA no builtins, VB builtins on both sides)

Cells pristine -> fixed. Patched column only where it differs.

| case | axis | pristine -> fixed | patched |
|---|---|---|---|
| va01 | static task and function of one class | NOT_EQUAL -> EQUAL | |
| va02 | derived class overrides a static function; both called | NOT_EQUAL -> EQUAL | |
| va03 | `Base::vf(a)` (virtual, super-style) from a derived method | NOT_EQUAL -> EQUAL | |
| va04 | extern static function, out-of-body (§ 26 path) | STRICT_NOTEQUAL kept (fullname) | |
| va05, va06 | parameterized class with default / without default (named) | NOT_EQUAL kept (abstain) | |
| va07 | nested class `Outer::Inner::f(2)` and `Outer::g(2)` | NOT_EQUAL -> EQUAL | |
| va08 | package class method and package function calling a unit class | NOT_EQUAL -> EQUAL | |
| va09 | module function body | NOT_EQUAL -> EQUAL | |
| va10 | class property initializer (instance and static) | NOT_EQUAL kept (residue 1) | |
| va11 | constraint block | EQUAL kept | |
| va12 | fork/join, function and task | NOT_EQUAL -> EQUAL | |
| va13 | default arguments, none / one written | NOT_EQUAL -> EQUAL | |
| va14, va15 | package class through `import p::*` in module / file-level `import p::C` | EQUAL kept | |
| va16 | forward `typedef class Fw;`, class after the module | NOT_EQUAL -> EQUAL | |
| va17 | class implementing an interface class | NOT_EQUAL -> EQUAL | |
| va18 | localparam + instance override `#(.P(U::f(5)))` | NOT_EQUAL kept (residue 2) | def-view call spanned `U` and linked (fixed: `U::`, unlinked) |
| va19 | always_ff case expression and item | NOT_EQUAL -> EQUAL | |
| va20 | void function as statement and `void'(...)` | NOT_EQUAL -> EQUAL | |
| va21 | `U::mk(4).get()` | NOT_EQUAL -> EQUAL | |
| va22 | interface body and program body | NOT_EQUAL -> EQUAL | |
| va23 | class with typedef and static const member | NOT_EQUAL -> EQUAL | |
| va24 | nested class calling its outer class | NOT_EQUAL -> EQUAL | |
| va25 | gen-for cont assign | NOT_EQUAL kept (residue 3) | |
| va26 | two instances of one leaf | NOT_EQUAL -> EQUAL | |
| va27 | static task with output arguments | NOT_EQUAL -> EQUAL | |
| va28 | recursive `static function automatic` | NOT_EQUAL -> EQUAL | NOT_EQUAL (linked a nameless callee) |
| va29, va30, va31 | body localparam, header parameter, package localparam | NOT_EQUAL kept (residue 2) | span `U` + link (fixed: def view equal) |
| va32 | instance parameter override only | NOT_EQUAL kept, bytes = pristine (residue 2) | |
| vb01 | in-body `process::self()` and `process::self().status()` | NOT_EQUAL -> EQUAL | |
| vb02, vb04 | module initial, module fork/join_none | EQUAL kept (ref_obj) | |
| vb03 | in-body method, fork/join | NOT_EQUAL -> EQUAL | |
| vb05 | class property initializer `process pr = process::self();` | NOT_EQUAL kept (residue 1) | |
| vb06 | package function / package class static | NOT_EQUAL kept (head: `process` typespec, unrelated) | |
| vb07 | out-of-body task | EQUAL kept (ref_obj) | |
| vb08 | `std::process::self()` | NOT_EQUAL kept (head: `std::process` variable, unrelated) | |
| vb09 | `process::self().srandom(5)` in a module | EQUAL kept | |
| vb10 | `process::self().srandom(7)` in an in-body method | NOT_EQUAL -> EQUAL | |
| vb11 | gen-for `initial p = process::self();` (elaboration) | NOT_EQUAL -> EQUAL | |
| vb12 | package class in-body method | NOT_EQUAL -> EQUAL | |
| vb13 | unit class call and process::self in one method | NOT_EQUAL -> EQUAL | |

Totals: 26 to EQUAL (va28 by the fix), 9 EQUAL / STRICT kept, 10 residues, 0 breaks.

Moved to tests/probe/v11u501repro/cases/VA (23 cases, LAW `classStaticCallBinds501`): every VA case
EQUAL or STRICT_NOTEQUAL on the fixed binary. The 9 VA residues stay in
tools/probe/v11u501repro/cases/VA; the 13 VB cases need builtins, which the probe stage does not
run, so they stay in tools/probe/v11u501repro/cases/VB (run with builtins on both sides).

## Residues, ranked

1. Class property initializer (va10 `int x = U::f(2);`, vb05 `process pr = process::self();`):
   golden `func_call (U::f)` at the class token with the argument; ours (pristine and fixed) the
   v1.87 `ref_obj (work@D::x::U::f)` without arguments. The property initializer is emitted on
   another road the law does not reach.
2. Parameter value at elaboration (va18, va29-va32): golden keeps `func_call (U::f)` unfolded,
   unlinked, under the elaborated param_assign and the instance override; ours folds it to a
   constant. The definition view is right after fix 2.
3. Gen-for cont assign (va25): golden keeps `func_call (U::f)` with `ref_obj gl[0].g` in the
   elaborated gen_scope; ours folds to a constant (pristine folded too; golden-diff 37 -> 30).
4. Parameterized classes (va05, va06, and the implementer's sc07, sc08, sc19, sc22, sc38): the
   clone road, abstained by the law.
