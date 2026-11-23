# v11u513 — verification of pass 513 (§ classCallParamClone513, § classCallPartSelBound513)

Base c90079028 (v1.88 matrix). Implementer patch /tmp/r11u513.patch (r11u513), applied clean; verified
patch /tmp/r11u513.verified.patch = `git diff c90079028` of this tree. The verified binary was built in this
tree (Release, in-tree deps); the measurements used a frozen copy of it. The pristine binary is the
master's pris_c90079028.bin.

## Verdict: ACCEPT-WITH-FIX

No pristine-right / patched-wrong cell on the attack grid, and no row moved away in any stage. The
implementer's grid, cluster and probe numbers reproduce. The verifier adds six switched clauses (all under
`fixOn(513, ...)`, R11V513_OFF drops them, giving the implementer's bytes on all 90 grid cases). They
convert 18 attack cells the implementer's binary left wrong (wrong/wrong cells, not breaks), plus the
implementer's residue pc14. The most important of them: the second `R#(4)::f` of a module that already
wrote `R#(4)` (or `class D extends R#(3)` before `R#(3)::f`) abstained on the implementer's binary, because
slang shares one specialization between equal parameter lists and its initializer syntax is the first
spelling's (vc03, vc13, vc29, vc36).

## The part-select site (the implementer did not trace it): found, and wider than a part-select

`x[K::f(3):0]` is a `subroutine_call` under `constant_primary`
(third_party/Surelog/grammar/SV3_1aParser.g4:3572-3583, `constant_range: constant_expression COLON
constant_expression` :3350). Surelog compiles it in the `paSubroutine_call` case of compileExpression
(third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4053). That case's class_scope branch
(:4083-4108) names the func_call `K::f`, locates it at the class_scope node (`K::`, `R#(1)::`) and asks
getTaskFunc, which knows no class method, so the call is unlinked. The pending-call arm (:6880-6956), which
§ classStaticCallBinds501 and § classCallParamClone513 model, is reached only from `primary`'s
`complex_func_call` (an `expression`). So the rule covers every constant_expression position, not only a
part-select range. Measured: an indexed part-select WIDTH (`x[0 +: K::f(4)]`, vp01, vp15; the base is an
`expression` and stays linked, pc33, vp17), a packed dimension of a variable (vp02) and of a struct member
(vp19). A call in a call's argument (vp04) is an `expression` again and stays linked.

## Verifier clauses

| clause (law) | switch | site | rule, golden cases |
|---|---|---|---|
| constant contexts (§ classCallPartSelBound513) | R11V513_CONSTCTX_OFF | src/EmitHelpers.h `inConstCtx513v`; src/ExprEmit.cpp (both call-arm branches); src/TypeEmit.cpp syntax road (`boundCallNameSpan` or `inConstCtx513v(parent)`) | indexed part-select width and dimension `range`, reached through operations, get the part-select treatment: unlinked, span `K::`. VP vp01, vp02, vp09, vp15, vp19 |
| type override (§ classCallParamClone513) | R11V513_TYPEOV_OFF | src/ExprEmit.cpp | a keyword data type override (`R#(shortint, 6)`, `R#(byte)` beside a localparam, `.T(byte)`) compiles to no object in Surelog, so its slot reads the class's own Rhs: in vc05 W keeps 4 and the written 6 lands on no param_assign. VC vc05, vc20, vc30 |
| shared specialization (§ classCallParamClone513) | R11V513_OVSYN_OFF | src/ExprEmit.cpp | an override whose syntax no specialization parameter's initializer holds (slang reused the specialization of an earlier equal `#(...)`) is emitted from the written syntax. VC vc03, vc13, vc29, vc36 |
| syntax road overrides (§ classCallParamClone513) | R11V513_SYNOV_OFF | src/TypeEmit.cpp | the syntax road's written `#(...)` is emitted from its syntax instead of abstaining, for a class with no type parameter. The definition view of a generate block now links its copy (vc10, vc32, vc33 move their head into the elaborated view: see residues) |
| reduced override (§ classCallParamClone513) | R11V513_OVREDUCE_OFF | src/ExprEmit.cpp | Reduce::Yes on an operation over integer literals is a constant, size 64, located at the left operand (binary) or the operator (unary minus). `+` gives UINT, `-` `*` and negation give INT (pc14 `2+3` UINT:5, vc40 `5-2` INT:3, vc38 `2*3` INT:6, vc39 `2-5` INT:-3, vc21 `-2` INT:-2, vc35 named). Other shapes keep the operation (vc37 residue) |

## Attack grid (tests/probe/v11u513repro/cases, tools/probe/v11u513repro/cases; 57 cases)

| pristine | implementer | verified | n | cases |
|---|---|---|---|---|
| EQUAL | EQUAL | EQUAL | 4 | controls: vc12 (module-scope import only), vc15 (`typedef R#(5) R5; R5::f`: Surelog finds no class `R5`), vp03 (replication count is an `expression`), vp13 (`inside {[K::f(1):K::f(3)]}`) |
| NOT_EQUAL | EQUAL | EQUAL | 20 | vc01 nested class `O#()::I::f` (binds O's own f, quirk), vc04, vc06, vc07, vc09, vc11, vc14, vc17, vc18, vc19, vc22, vc25, vc26, vc28; vp04, vp05, vp06, vp07, vp08 |
| NOT_EQUAL | NOT_EQUAL | EQUAL | 18 | vc03, vc05, vc13, vc20, vc21, vc24, vc29, vc30, vc35, vc36, vc38, vc39, vc40; vp01, vp02, vp09, vp15, vp19 (the clauses above) |
| NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | 15 | residues below (tools/probe/v11u513repro/cases) |
| EQUAL | anything else | | 0 | no break |

Implementer's own 33 cases (32 + pc14) on the verified binary: 30 EQUAL (pc14 included), 3 STRICT_NOTEQUAL
(pc08, pc25, pc26, as claimed); the 32 outputs are byte-identical to the implementer's binary.

## Residues, ranked (first differing object; none is a pristine-right cell)

1. Elaborated view of a generate block (vc10, vc32, vc33, vc34): golden keeps the unlinked
   func_call in `g[0]`, ours folds the call to a constant. The plain class `K::f(i)` shows the same face on
   pristine. This is § classStaticCallBinds501's elaboration frontier, outside this law.
2. Constant-context calls slang folds (vp11 unpacked dimension, vp12 packed dimension on a clone-road
   class, vp14 class-property dimension): golden's unlinked `K::` func_call, ours a constant; vp18
   (function return dimension) first differs at an unrelated `'1` constant. The fold happens before the
   call arm, the same on pristine.
3. Override naming a parameter (vc23 module parameter = implementer pc15, vc27 localparam `R#(LP)`):
   golden's Rhs is a constant at the reference span, parented at the module's param_assign, with a
   `ref_typespec (work@top)` to a copy of the parameter's int typespec; ours the ref_obj.
4. Module localparam value `localparam int Q = R#(2)::f(1)` (vc08): golden keeps the func_call, ours the
   folded constant. The plain class `K::f(1)` has the same face on pristine.
5. `extern` method (vc16): Surelog's getTaskFunc finds the out-of-body `R::f` and re-parents that object
   under the call (CompileExpression.cpp:6900-6914), so the call never reaches the pending bind and gets no
   copy. Ours: the § 26/§ 32 out-of-body arm, unlinked. The plain class has the same face on pristine
   (STRICT_NOTEQUAL there).
6. `R#(nib_t, 2)` with a typedef type override (vc31): golden compiles the identifier as an expression and
   adds an implicit `logic_net work@top.nib_t`. Ours abstains (type parameter present).
7. `R#((1 << 3) - 1)` (vc37): golden INT:7 located over the parenthesised operand; ours the operation.
8. A unit-file import of a PACKAGE class in a part-select (vp10): golden's constant-primary func_call,
   ours a ref_obj. The same on pristine, outside the unit-class predicate.

## Switch-off identity (the verified binary, outputs compared byte for byte with the pristine binary)

- Grid, 90 cases (implementer's 33 + verifier's 57; vp16 dropped: Surelog rejects a call as a cast size):
  R11U513_OFF=1 90 of 90 identical; R11U513_CLSCLONE_OFF=1 + R11U513_PSELBOUND_OFF=1 90 of 90 identical;
  R11V513_OFF=1 equals the implementer's binary on 90 of 90.
- Each switch alone changes only the cases of its rule: CLSCLONE 67, CLONENAME 57, PSELBOUND 17,
  CONSTCTX 7, TYPEOV 3, OVSYN 4, SYNOV 4, OVREDUCE 6 (lists in the scratch logs).
- 20 random tests/probe cases (seed 5131): R11U513_OFF=1 20 of 20 identical; CLSCLONE+PSELBOUND 20 of 20.
- 20 random uhdm2rtlil rows x 2 modes (seed 513, same work directory, old output deleted first): 40
  databases, R11U513_OFF=1 40 of 40 identical, the verified binary (switches on) 40 of 40 identical, 40
  CMP_EQUAL each.

## Gate stages (pristine c90079028 binary vs the verified binary, --jobs 2)

| stage | rows | moved toward golden | moved away | databases changed, status kept |
|---|---|---|---|---|
| probe (scripts/check_probe.py, whole tests/probe of this tree) | 33539 | 73: 70 NOT_EQUAL -> EQUAL, 3 -> STRICT_NOTEQUAL (pc08, pc25, pc26). That is the implementer's 6 (r11u479 PC/pc18, r11u483 IV/iv24 iv25, v11u274 VR/vr33, v11u413 VA/va09, v11u493 Z/z09) + 29 of r11u513 + 38 of v11u513 | 0 | 11: the 5 NOT_EQUAL rows the implementer names (r11u314 SC/sc08, XT/xt07, v11u314 VS/vs09 vs22, v11u429 VC/vc05) + 6 rows with no class call (r11u199verify N/n05, r11u307 NR/r09, v11u257 G/vg07, v11u297 VN/vn05, v11u307 VD/vd23 vd25), see below |
| sv-tests (main checkout scripts/check_svtests.py, all rows) | 2346 | 9 DIFFERENT -> EQUAL: the nine cluster rows | 0 | (statuses only) |
| Surelog suite minus the four fenced tests, both modes | 794 x 2 = 1588 | 0 | 0 | 1: Scoreboard default (as claimed) |

The six probe rows without a class call: their uhdm-dump text is identical and only the serialized bytes
differ. They differ the same way with R11U513_OFF=1 and with the implementer's binary. A build of the
PRISTINE source in this tree, with one unused global added, writes the verified binary's bytes on all six
(md5 equal). So the given pristine binary was built differently (another tree or another dependency
build), and pass 513 does not cause the difference. A master comparing against a control sweep from its
own build should not see these six.

## Notes

- One pristine probe run aborted when the 15 residue cases moved to tools/probe in the middle of it; the
  pristine stage was rerun in full (33539 rows) and the numbers above are from that rerun.
- No independent second verifier ran on the verifier clauses.
