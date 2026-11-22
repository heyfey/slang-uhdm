# v11u508 — adversarial verification of pass 508 (§ lintEnumParamTs508)

Base 71b211f37 (v1.88 matrix). Patch /tmp/r11u508.patch (86 files) applied clean. Patched binary built in
this worktree (md5 98b0822cad8b530f26693d08865614fa); pristine /tmp/pris_71b211f37.bin
(61eac4d3a06b5278cd49bac9b4fd7add). Control sweep /tmp/int505. Strict comparator: this worktree's
build/uhdm-strictcmp.

## Verdict: ACCEPT

No pristine-right, patched-wrong cell on 360 grid cells (42 attack cases and the implementer's 48, each in
4 modes) or on 3602 gate rows. No fix was needed; the patch ships unchanged apart from
this pass's directory, its cases and tests/LAWS.md.

## 1. The lint, read in full (third_party/Surelog/third_party/UHDM/templates/UhdmLint.cpp, UHDM ffb2734, 393 lines)

UhdmLint has ten leave* hooks. Eight read the model and call the error handler only. Two reach ExprEval,
and every write to the model happens inside ExprEval.

Writers (in place on an existing object unless stated):

| # | site | what it writes | reached from the lint |
|---|---|---|---|
| W1 | ExprEval.cpp:383-399 getValue | a new parented ref_typespec on a param_assign's typeless `operation` Rhs (the law's stamp) | leaveEnum_typespec (UhdmLint.cpp:214-232) via size -> reduceExpr; leaveSys_func_call `$past` (UhdmLint.cpp:317-338) only through `pkg::name` (inst = nullptr) |
| W2 | ExprEval.cpp:452-461 getValue | `result->Operands(...)`: the Rhs operands replaced by flattenPatternAssignments' flattened list, when the Rhs is an assignment pattern of a struct type | same path, once W1 or an earlier stamp gave the Rhs a typespec |
| W3 | ExprEval.cpp:874-878, 1018-1032 flattenPatternAssignments | a ternary's operand slots; a tagged pattern's size -1 constant re-valued (UINT, mask, size); new parentless ref_typespec on the clone (1046-1049) | under W2 |
| W4 | ExprEval.cpp:2837-2858 decodeHierPath | the same stamp as W1 on a param_assign Rhs reached through `P.member` | an enum range `[S.w-1:0]` |
| N  | many (ExprEval.cpp:133, 168, 424, 1752, 1861, 2031, 2094-2136, 2513, 2609-2619, 2697-2704, 2799-2806, 2956-2965 ...) | new objects only (constants, ranges, logic_typespecs, ref_typespecs) owned by the serializer, never linked into the tree | every reduction; they are the unreferenced tail (p09, a08, a32, a36: bytes differ, EQUAL) |

The lint's own code writes nothing: no setter, no Make, no Erase in UhdmLint.cpp.

Throw / abort / print sites:

| # | site | condition | Surelog reaches | ours reaches |
|---|---|---|---|---|
| T1 | UhdmLint.cpp:112 checkMultiContAssign | `assigns->size() - 1` on a non-null EMPTY Cont_assigns of a module_inst: at(0) throws std::out_of_range | only if it writes an empty vector | not reached: 0 crashes over every row and case run here (a37 generate-only cont_assigns) |
| T2 | UhdmLint.cpp:201 leaveLogic_net | ranges->at(0) on an empty Ranges vector | same | not seen |
| T3 | UhdmLint.cpp:257 DetectSequenceInst | Operands()->at(1) of an implication with < 2 operands / null Operands | no (implication has 2) | no (a17, a38) |
| T4 | ExprEval.cpp:420 getValue | `*e->Enum_consts()` null deref for an enum_typespec without constants in a scope walked by name | no | no (a36: forward-declared enum + an enum-constant bound, no crash) |
| T5 | ExprEval.cpp:876-877, 915, 946 flattenPatternAssignments | ops->at(1/2) of a ternary, null tagged-pattern typespec, null struct Members | no | no (a27, a03-a05, a23, a26, a31, a33, a34) |
| P1 | every leave* hook | serializer error handler (UHDM_* lint messages) | logs | silenced by runLint508, restored after |
| P2 | ExprEval.cpp:8721 vPrint | std::cout | debugger helper, never called | never called |


Placement (uhdm_main.cpp): `runLint508` is defined at the § lintEnumParamTs508 comment; it is called
right before `synth_.listenDesigns` under `-synth`/`-formal` and, otherwise, after § parseViewSizeExprEval228
and before § fpLineFiller120 and Save. The only pass between the two call sites is § parseViewSizeExprEval228,
which is guarded by `!synthSubset`, so both paths lint the same model Surelog lints (after its elaborator and
adjuster, before SynthSubset; UhdmWriter.cpp:5341-5344). Lint-minted objects that copy an operation's
location (ExprEval.cpp:2132-2136) are seen by § fpLineFiller120, as Surelog's are. `R11U508_TRACE=1` on
p07 prints the stamp once in each of default, --elabuhdm, --synth and --synth --formal.

## Attack grid (cases/AT; golden Surelog v1.88 `-parse -nobuiltin -nocache -sv [-elabuhdm|-synth|-synth -formal]`)

gridv.sh BIN OUTDIR MODE CASEDIR... (MODE def | elab | synth | formal). "stamps" = golden-only
ref_typespec-under-operation blocks in the dump diff (r11u508repro/stamps.py), pristine / patched.
The verdict is the same in all four modes for every case (column "4 modes").

| case | face | stamps | pristine | patched | 4 modes | lives in |
|---|---|---|---|---|---|---|
| a01 | typedef-typed (int unsigned) params | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a02 | logic [7:0]-typed params | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a03 | struct param, enum [S.w-1:0] (hier path, W4) | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a04 | struct param '{default:4} | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a05 | $bits(struct param) bound | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a06 | class param in package class | 1 / 1 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a07 | interface, two overriding instances | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a08 | generate-scoped param | 0 / 0 | EQUAL | EQUAL | yes | tests/probe |
| a09 | untyped middle of a chain (c typed, b untyped) | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a10 | module overridden per instance (3) | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a11 | enum in a function | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a12 | enum in a package class | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a13 | $past(x, D), module D (lint W via sys_func_call) | 0 / 0 | EQUAL | EQUAL | yes | tests/probe |
| a14 | $past(x, p::D) | 0 / 0 | EQUAL | EQUAL | yes | tests/probe |
| a15 | parameter type T as enum base + typed bound | 1 / 0 | NOT_EQUAL | STRICT_NOTEQUAL | yes | tests/probe |
| a16 | sized enum constants (lint size check) | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a17 | sequence/implication + multi cont_assign (other lint hooks) | 0 / 0 | EQUAL | EQUAL | yes | tests/probe |
| a18 | logic signed [15:0], unary minus | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a19 | concat-typed param, part-select bound | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a20 | cast int'(a+1) Rhs | 0 / 0 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | yes | tests/probe |
| a21 | q::y * 2 through another package | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a22 | unpacked int array param A[1] | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a23 | module struct param, [S.w-1:0] | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a24 | three enums over one param | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a25 | child module, override + default | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a26 | S.w + S.d into a typed param | 2 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a27 | ternaries, two typed params | 2 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a28 | $clog2(a+12)+a | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a29 | module alias base typedef logic [b-1:0] | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a30 | enum-typed param in an operation | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a31 | nested struct param, [S.r.hi:S.r.lo] | 2 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a32 | for-generate params | 0 / 0 | EQUAL | EQUAL | yes | tests/probe |
| a33 | struct '{w:8, default:3} | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a34 | unpacked array of struct param S[1].w | 1 / 0 | NOT_EQUAL | STRICT_NOTEQUAL | yes | tests/probe |
| a35 | module port param + always_comb cast | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a36 | forward typedef enum + enum-const bound (T4) | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a37 | generate if/else cont_assigns (T1) | 1 / 0 | NOT_EQUAL | EQUAL | yes | tests/probe |
| a38 | ##D in sequence, $past in cover | 0 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a39 | package function returning the enum | 1 / 0 | NOT_EQUAL | STRICT_NOTEQUAL | yes | tests/probe |
| a40 | two instances, enum var initialised | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a41 | int unsigned base, e0 = b, shift Rhs | 1 / 0 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |
| a42 | module-scope param class | 1 / 1 | NOT_EQUAL | NOT_EQUAL | yes | tools/probe |

Cell classes (def; the other three modes identical): wrong->right 17, wrong->STRICT_NOTEQUAL 3 (a15, a34,
a39), right->right 5 (a08, a13, a14, a17, a32), STRICT_NOTEQUAL->same 1 (a20), wrong->wrong 16,
**right->wrong 0**. Byte movement on right->right cells: a08, a32 (and a36, p09 of the implementer's grid,
u2r func_packed_enum_array_reverse) differ in bytes only by the lint's unreferenced minted objects;
the dumps are identical.

The implementer's grid (cases/PT, 48) reproduced in all four modes: pristine 13 EQUAL, patched 33 EQUAL,
the same 20 movers (p07 p15 p16 p18 p21 p24 p25 p27 p29 p30 p31 p33 p34 p37 p38 p42 p43 p44 p46 p48),
p41 SURELOG_FAIL. Gate harness on `^(v11u508repro|r11u508repro)/` (54 gate cases): pristine 18 EQUAL,
1 STRICT_NOTEQUAL, 35 NOT_EQUAL; patched 50 EQUAL, 4 STRICT_NOTEQUAL (a15 line(3), a20 col(1), a34 endcol(1),
a39 fullname(1)).

## Residues on the patched binary (attack grid, first divergence golden vs ours), ranked

1. **enum_const vpiSize in a parameterised definition** (7: a07, a10, a25, a27, a29, a40, a41) — the stamp
   now matches (0 left); golden sizes the def-view enum consts with the default parameter (a07: 4), ours with
   an instance's override (6). The face of r11u508's p35.
2. **class-scope typedef enum not emitted** (3: a06, a12, a42) — golden `enum_typespec` under class_defn;
   a06, a42 keep a golden-only stamp because the lint never visits our missing typespec. r11u508's p45.
3. **enum range bound kept as operation / ref_obj where golden folds a typed constant** (5: a05, a19, a24,
   a33, a36).
4. **struct-typed parameter with an assignment pattern** (3: a23, a30, a31) — golden's module-scope Rhs is
   flattened at compile time with a parentless ref_typespec (a23), ours keeps tagged patterns; a31's top
   package copy is flattened by ours and not by golden (pre-existing, pristine has the same hunk); a30 value
   INT vs UINT of an enum-typed parameter. The lint's W2/W3 writers do not create any of these: each hunk is
   in the pristine diff too.
5. singletons: a11 function-local typedef `begin` (r11u508's p47), a35 ref_typespec on a port-range constant,
   a38 `##D` delay operand folded in golden.

## Gate rows (patched vs control /tmp/int505, main checkout harness, --jobs 2)

| stage | rows | control | patched | moves |
|---|---|---|---|---|
| sv-tests basejump family (whole) | 360 | 355 DIFFERENT, 5 SURELOG_ONLY | **328 EQUAL**, 27 DIFFERENT, 5 SURELOG_ONLY | 328 up, 0 down |
| sv-tests generated/tnoc | 1 | DIFFERENT | DIFFERENT | 0 |
| sv-tests non-basejump, 100 random (seed 5081) | 100 | 85 EQUAL, 1 STRICT_NOTEQUAL, 2 DIFFERENT, 9 BOTH_REJECT, 2 SURELOG_ONLY, 1 SURELOG_CRASH | same | 0, strict detail 0 |
| probe: every gate case whose dut.sv has `enum` (2585) + 300 random (seed 5082) | 2885 | 2603 EQUAL, 170 STRICT_NOTEQUAL, 112 NOT_EQUAL | 2603 EQUAL, 171 STRICT_NOTEQUAL, 111 NOT_EQUAL | 1 up (r11u184repro/cases/T/t06_header_param_width NOT_EQUAL -> STRICT_NOTEQUAL fullname(1)), 0 down, strict detail 0 |
| Surelog suite: 6 head names + 60 random EQUAL names (seed 5081), both modes | 132 | 122 CMP_EQUAL, 10 CMP_NOTEQUAL | same | 0 status, 0 strict |
| uhdm2rtlil: 2 head names + 60 random EQUAL names, both modes | 124 | 120 CMP_EQUAL, 4 CMP_NOTEQUAL | same | 0 status, 0 strict |

The 27 basejump rows left: 26 open at an ours-only `ref_typespec` under a module `parameter` (bsg_dff_reset
width_p, bsg_credit_to_token step_width_lp, ...), 1 (bsg_imod_range) at a golden-only `begin`. On
bsg_dff_reset the control-vs-patched dump diff is the 7-line stamp block alone (plus file paths), so the
26-row head is pre-existing, not lint-made. Row lists come from results-shaped control CSVs filtered by a
script that drops the fenced names by word boundary and never prints them.

## -synth, -formal, -elabuhdm on uhdm2rtlil rows

10 random uhdm2rtlil rows whose dut.sv has `enum` (seed 5084), modes default / --synth / --synth --formal /
--elabuhdm, against Surelog's golden with the same flag: pristine 7 EQUAL 3 NOT_EQUAL in each mode, patched
the same; 0 verdict changes. Bytes: 9 of 10 byte-identical in all four modes; func_packed_enum_array_reverse
differs in bytes only (identical dumps: minted unreferenced objects).

## Timing (Surelog-suite largest rows, --jobs 1, wall s / peak RSS MB, pristine -> patched)

| row | mode | wall s | peak RSS MB |
|---|---|---|---|
| BlackBePipeInt | default | 1.4 -> 1.3 | 118 -> 119 |
| BlackBePipeInt | testflags | 1.6 -> 1.7 | 116 -> 116 |
| Earlgrey_0_1 | default | 10.2 -> 10.5 | 768 -> 781 |
| Earlgrey_0_1 | testflags | 85.4 -> 80.0 | 1044 -> 1062 |
| MiniAmiq | default | 6.1 -> 6.6 | 296 -> 296 |
| MiniAmiq | testflags | 6.5 -> 5.6 | 296 -> 296 |
| SeqDriver | default | 6.6 -> 6.4 | 284 -> 286 |
| SeqDriver | testflags | 6.8 -> 7.3 | 287 -> 289 |
| Tnoc | default | 38.9 -> 39.1 | 1677 -> 1678 |
| Tnoc | testflags | 39.6 -> 39.5 | 1685 -> 1679 |

Sum of wall time 203.1 s -> 198.0 s; largest RSS change +18.1 MB (Earlgrey_0_1 testflags). The lint adds no measurable cost; verdicts of the 10 rows are unchanged (all CMP_NOTEQUAL, as in the control). Earlgrey_0_1 testflags, TIMEOUT in the control sweep, finishes in 80-85 s with --jobs 1 on either binary.

## Switch-off identity (same work-directory paths, old outputs deleted first; md5 of the database)

| set | R11U508_OFF=1 vs pristine | R11U508_LINT_OFF=1 vs pristine |
|---|---|---|
| grid (cases/AT + cases/PT, 90 cases) x def, elab, synth | 0 of 270 differ | 0 of 270 differ |
| 20 random probe cases (seed 5085) | 0 of 20 | 0 of 20 |
| 20 random uhdm2rtlil rows (seed 5085) | 0 of 20 | 0 of 20 |
| 5 random basejump rows (seed 5086) | 0 of 5 | 0 of 5 |

With the law on, the same 20 probe and 20 uhdm2rtlil cases are byte-identical to pristine too (0 of 40).

## Collateral audit

No results/*.csv edit; no fenced name in any patch file or script; no `getenv` outside LawSwitch.h; no new
header; the drivers (grid.sh, stamps.py) write only under the caller's directories.

## Files

- gridv.sh — the four-mode grid driver of this pass.
- cases/AT (tools/probe) — the 21 wrong->wrong cases; tests/probe/v11u508repro/cases/AT — the 21 EQUAL or
  STRICT_NOTEQUAL cases, LAW = lintEnumParamTs508.
