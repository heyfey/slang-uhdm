# v11u504 — verification of pass 504 (§ retAddKeepsCallFormalLeak504, § retNamedCallArgFormalTs504, § retSysArgCallStamps504)

Base da25e935e (v1.88 matrix). Implementer's patch r11u504 applied clean (2 source files changed: src/ExprEmit.cpp,
tests/LAWS.md; plus its cases and README). Pristine binary = da25e935e; patched binary built in this worktree
from the patch. The control sweep the implementer measured against was rotated away during the
verification, so every comparison below is pristine vs patched, both run here on the same case set.

## Verdict: ACCEPT

No pristine-right -> patched-wrong cell on 166 new attack cases, on the implementer's 23 grid cells or on the
9992-case probe set; every headline number reproduced. One comment-only correction: the code comment of
§ retAddKeepsCallFormalLeak504 cited ExprEval.cpp:5793-5801 for the leak check; the check is at
third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6494-6508 (as the implementer's README says).
No behaviour change, no new switch.

Sources re-read: ExprEval.cpp:6494-6508 (leaks_formal walk over the callee's Io_decls, constants exempt),
:4102 (exprRefsName), :8412-8428 and :8464-8470 (evalFunc binds formals in Io_decls order, stamps the
reduced actual with the formal's typespec); CompileExpression.cpp:4516-4523 (trailing reduce),
:6607-6611 (generic system call hands `reduce` to its arguments), :4063-4080 and :6752-6770 (`$bits`,
`$size`, `$clog2`, `$high`/`$low`/`$left`/`$right`, `$typename` take their own compile paths).

## Reproduction (pristine vs patched)

| stage | set | pristine -> patched | byte identity |
|---|---|---|---|
| implementer grid | 23 cells (19 tests/probe + 4 tools/probe) | 11 NOT_EQUAL -> EQUAL (FL p04 p08 p09 p10 p12, FN n01 n04, FS s01 s02 s06 s07); 8 controls EQUAL stay; 4 residues (FL p01 p03 p07 p11) unchanged | 12 of 23 identical (the 8 controls + 4 residues) |
| probe, implementer's 523 + every case whose dut.sv contains `function` or `return` + both passes' cases | 9992 cases (9807 pre-existing) | pre-existing: 135 toward (134 to EQUAL, r11u300 RX/h38 NOT_EQUAL -> STRICT_NOTEQUAL), 0 away; the 135 are exactly the implementer's movers, all inside its 523 set | 9671 of 9807 identical; the 136 changed = the 135 movers + r11u300 RS/s07_extern_below (residue, stays NOT_EQUAL) |
| probe totals | 9992 | EQUAL 8528 -> 8766, NOT_EQUAL 716 -> 480, STRICT_NOTEQUAL 748 -> 746 | |
| Surelog | the implementer's 27 tests x 2 modes (fence-filtered list, 0 dropped) | verdicts identical (29 CMP_EQUAL, 4 STRICT_NOTEQUAL, 20 CMP_NOTEQUAL, 1 SLANG_REJECT) | 53 of 53 databases identical |
| uhdm2rtlil | the implementer's 22 + 20 random rows x 2 modes | verdicts identical (66 CMP_EQUAL, 16 CMP_NOTEQUAL, 2 SLANG_REJECT) | 82 of 82 identical |
| sv-tests | the implementer's 50 rows | verdicts identical (30 EQUAL, 20 DIFFERENT) | 20 kept databases dump-identical (the binary files differ only by the work-directory path) |

## Switch-off identity (pristine binary vs patched binary with the switch set, same cwd, same output path length, old output deleted)

| set | R11U504_OFF=1 | one switch alone |
|---|---|---|
| implementer grid, 23 cells | 23 of 23 identical | ADDKEEPSCALL_OFF 17, NAMEDRETTS_OFF 14, RETSYSARG_OFF 16 identical (the rest are cells the other two laws still move) |
| attack grid, 166 cases | 166 of 166 identical | — |
| 20 random probe cases (10 with `function`/`return`, 10 any) | 20 of 20 identical | each switch alone 20 of 20, except v11u300 VA/va21 (a § 504 kind-1 mover the other laws keep moving) |
| 42 uhdm2rtlil rows x 2 modes | 82 of 82 databases identical to pristine | — |

## Attack grid (tests/probe/v11u504repro/cases, 146 EQUAL; tools/probe/v11u504repro/cases, 20 residues)

Golden = Surelog v1.88. E = EQUAL, S = STRICT_NOTEQUAL, N = NOT_EQUAL; pristine > patched.

| group | axis | cases | cells |
|---|---|---|---|
| VK | kind-1 callee (`a + 1`, `2 + a`, `a + b`, `a + a`, based literal, bit/logic/unsigned return, default formal, output formal, inout/caller local actual, two callers, import user, cross package, automatic/static, unused package) under every caller context: direct, `+ 1`, `*`, concat, ternary condition / arm, unary `-`, `!`, `\|`, `==`, `^`, `<<`, `int'()`, `8'()`, `$signed`, `$unsigned`, `$clog2`, `$bits`, `$size`, `$countones`, `$isunknown`, `$onehot`, `f(f(x))`, `f(x) + f(x)`, if-arm return; controls: no formals, package-variable or package-parameter operand, block local beside the formal | 50 | E>E 16, N>E 30, N>N 3, S>S 1 |
| VN | named argument calls over callee bodies add / sub / mul / concat / select / compare / returned formal; mixed positional+named; defaulted (omitted, `.b()`, positional default); expression and literal actuals; in an operation, under `$countones`, in a cast, in an if arm, as an assignment, in a task, in a module continuous assignment, in a package parameter, cross package, class static callee, out-of-block class method caller, import user, bit/part-select actuals, output formal | 28 | E>E 7, N>E 16, N>N 4, S>E 1 |
| VS | user call under `$bits`, `$size`, `$clog2`, `$signed`, `$unsigned`, `$high`, `$left`, `$onehot`, `$onehot0`, `$countbits`, `$typename`, `$rtoi`, `$isunknown` (ternary), `$countones` over bit/part selects, nested calls, operations inside and outside, literal actual, two actuals; callee kinds 1/2/3/4, mul and select callees, class static callee, cross package, import user; controls: if arm, local assignment, module continuous assignment | 36 | E>E 9, N>E 22, N>N 2, S>E 2, S>S 1 |
| VX | upper-case names, callee declared after the caller, `import q::*` in the caller's package, same function name in two packages, class method / out-of-block / static method callers, two importers, two instances, interface and generate callers, ref and const ref formals, formal named like a package parameter, caller formal named like the callee's other formal, typedef formals, struct-member actual, `void'()`, named calls (upper case, single, kind-3, in concat, in ternary), system calls nested, through two user calls, in an interface caller, an import clone, an out-of-block method, compared; controls: module / class / `$unit` functions; kind-0 bodies (formal plus local, loop, ternary, nested call, paren, three formals, cast, named block) | 40 | E>E 15, N>E 21, N>N 4 |
| VC | outside the window: module parameter, localparam, package parameter, continuous assignment, packed range, module function, `$unit` function, interface function, class static, generate localparam, cont-assign `$countones` | 12 | E>E 6, N>E 1 (c07, a cont assign over the package caller), N>N 2, S>S 3 |
| total | | 166 | 93 toward (90 N>E, 3 S>E), 0 away, 53 E>E, 20 not equal on both |

All 53 E>E cells are byte-identical pristine vs patched; the 101 changed cells moved toward golden (93) or
stayed not equal on both binaries (8); the other 12 not-equal cells are identical (below).

## Residues (patched binary, ranked by cases)

1. Nested user call: the inner `func_call` of `f(f(x))` lacks golden's `ref_typespec (p::c)` stamp — VK k19,
   VS s14 (`$countones(f(f(x)))`), VX x25 (`$countones(g(f(x)))`, closer on patched: 14 -> 7 dump lines).
2. Named / defaulted arguments: VN n11 (`.b` omitted) and n12 (`.b()`): golden stamps the default constant
   with b's int typespec, ours bare (n11 closer on patched); VN n10 (`f(x, .b(y))`): golden writes a `constant 0`
   argument where ours writes `y`.
3. Named-argument call to a callee that returns a formal (kind 3): golden replaces the call by the actual
   (VN n_ret_named, VX x21); § pkgRetCallPassArgShare457 abstains on named calls; patched now stamps the kept
   call's actuals (both wrong, patched 51 -> 65 dump lines on x21).
4. Kind 4 / literal actual under a system call: golden shares the callee's constant (VS s35 STRICT, s16);
   ours keeps the call.
5. Outside the three laws (identical on both binaries): VK k34 (block local `a2` beside the formal: golden
   stamps the `1` constant), VK k44 and VX x14 (package parameter in the callee body: golden folds it, x14 even
   when the formal shadows it), VX x36 (nested call in the callee body), VC c03 (UINT vs INT package parameter),
   VC c05 (packed range span); STRICT: VC c01 c02 c12, VK k42.
6. The implementer's residues, re-measured: FL p01 p03 p07 p11, r11u300 RS/s07_extern_below, RX/h38 (STRICT).

## Fence

Corpus lists came from the implementer's name lists filtered through the FENCED= line by word boundary
(0 dropped); the harnesses filter by name before opening a test. No fenced name is printed here. The
implementer's README records its own breach of class "an unfiltered tree-wide source read of the Surelog
test tree (regex match, nothing printed)"; the later scans used the word-boundary filter.
