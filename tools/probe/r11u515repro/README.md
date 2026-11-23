# r11u515: untyped parameter folded from one call carries the stored-under type

Base 74db0c453 (the v1.88 matrix, passes 494 to 513). Two deliverables: the census of every
not-equal uhdm2rtlil and Surelog-suite row at HEAD (census.md, census_rows.json, census510.py,
census_table.py), and one law from the largest open head. No independent verifier has run on
this pass yet; no full tests/sweep.sh run (the master gates at landing).

## Census (census.md)

859 rows (uhdm2rtlil 588 CMP_NOTEQUAL + 68 STRICT_NOTEQUAL, Surelog 189 + 14; fenced names dropped
by word boundary), re-run with the pristine binary: every status equal to the control. Top heads:
1 ref_typespec -> null under constant 76 rows / 40 tests; 2 constant vpiDecompile 65 / 33;
3 constant vpiSize 44 / 22; 4 ref_typespec under logic_typespec 42 / 21 (pass 510's).

Rank 1 split by the golden constant's slot (tools: the census row's cmp log, the golden dump):

| slot of the typed constant | view | rows |
|---|---|---|
| assignment Rhs (function body stamp, pass 497's replay misses: class methods, recursion, loops) | def | 17 |
| operation operand | elab 12, def 10 | 22 |
| param_assign Rhs | elab 6, def 6 | 12 |
| return_stmt condition / typespec_member default / range bounds / cont_assign / pattern / var init / case item / call argument | | 4 / 4 / 6 / 3 / 2 / 2 / 2 / 2 |

The elab param_assign rows (RepeatStmt, Func128Bits, func_tern_hint) are a fold of a call;
the def param_assign rows (ibex_ex_block, ibex_if_stage, typaram_sig_header_localparam) are a
different face: an enum parameter's value constant typed with a FUNCTION FORMAL's typespec,
stamped when a call actual reads the parameter (evalFunc enters the formals, ExprEval.cpp:8427).

## Law: § paramFoldRetTs515 (switch R11U515_PARAMFOLDTS_OFF; R11U515_OFF drops the pass)

Surelog reduces an instance's parameter with CompileHelper::EvalFunc
(third_party/Surelog/src/DesignCompile/EvalFunc.cpp:48-85, from reduceExpr's func_call arm,
CompileExpression.cpp:4125). ExprEval::evalFunc (third_party/Surelog/third_party/UHDM/templates/
ExprEval.cpp:8615-8703) hands back the constant the run stored as the function's value, which
setValueInInstance stamped with the typespec of the variable it was stored under
(ExprEval.cpp:7876-7896; new in v1.88 through Surelog 481031e3b1, UHDM 9e76e2d): the function
name for `f = ..` and `return ..`, the local for `return t`; a logic return clones it
(clone_tree, ExprEval.cpp:8660). With no declared type the parameter keeps that object: the
elaborated param_assign Rhs lists a ref_typespec named after the instance or scope, pointing at a
clone of the declared typespec, and the value is as wide as that type.

Implementation (src/TaskFuncEmit.cpp, inside `stampEvalFuncLocals497`, beside
§ evalFuncFoldRetTs497): Trig497 records every parameter with an implicit type (no type, no
range, no signing) whose initializer, past implicit conversions, is one non-system call; the
497 replay's `retOwner` of that call gives the variable the value was stored under; the
post-pass finds the elaborated param_assign (module, interface, generate scope) by its Lhs
location, and when its Rhs is a constant with no typespec attaches the reference
(full name = the scope) and a clone of that variable's typespec, and re-sizes a UINT/INT value to
the variable's width. A copy of that constant at a cont_assign of the same scope (same span) is
typed the same way. Abstains: a typed parameter, a call under an operator, a call the replay does
not reach or does not finish (Func128Bits), a parameter our emission does not fold, class
parameters.

## Grid (golden = Surelog v1.88; verdict = uhdm-cmp, then the strict comparator)

P (the parameter read by a generate condition), gate copies in tests/probe/r11u515repro/cases/P
with LAW files; residues in tools/probe/r11u515repro/cases/P:

| cell | shape | pristine | law |
|---|---|---|---|
| p01 | `localparam P = f(3)`, `f = x + 1`, logic [7:0] | NOT_EQUAL | EQUAL |
| p02 | `return x + 1` | NOT_EQUAL | EQUAL |
| p03 | int return (golden size 32, ours was 64) | NOT_EQUAL | EQUAL |
| p04 | `localparam int P = f(3)` (abstains) | STRICT_NOTEQUAL line | STRICT_NOTEQUAL line |
| p05 | `localparam logic [7:0] P = f(3)` (abstains) | STRICT_NOTEQUAL line | STRICT_NOTEQUAL line |
| p06 | `return t`, t logic [3:0] (typed by t, size 4) | NOT_EQUAL | EQUAL |
| p07 | `return 8'd5` | NOT_EQUAL | EQUAL |
| p08 | `localparam Q = f(P)` in two instances with overrides | NOT_EQUAL | EQUAL |
| p09 | header `parameter P = f(3)` | NOT_EQUAL | EQUAL |
| p10 | `f(3) + 1` (abstains) | NOT_EQUAL | NOT_EQUAL |
| p11 | package parameter read from a module | NOT_EQUAL | NOT_EQUAL (same bytes) |
| p12 | parameter in a generate block | NOT_EQUAL | NOT_EQUAL |
| p13 | `pk::f(3)` package function | NOT_EQUAL | EQUAL |
| p14 | `int w = f(4)` variable (control) | EQUAL | EQUAL |
| p15 | `repeat` loop body (RepeatStmt's shape) | NOT_EQUAL | EQUAL |
| p16 | `logic signed [3:0]` return of -1 | NOT_EQUAL | NOT_EQUAL (typed now; the value differs, the dump diff grows only in the weakly-referenced tail) |

CA (the same sources with `assign y = P`, tools/probe/r11u515repro/cases/CA): every cell keeps
its pristine verdict (p05 p11 p14 EQUAL, p04 STRICT line, the rest NOT_EQUAL); dump diffs shrink
on 10 cells (p01 86 -> 57 lines), none grows.

Residues, first differing object (golden vs ours):
- CA p01-p03 p06-p09 p13 p15 p16: the elaborated `assign y = P` — golden writes a fresh
  cont_assign whose Rhs is adjustSize's copy of P's typed value (writeCont_assign,
  UhdmWriter.cpp:2251-2281); ours shares the definition's cont_assign (`ref_obj P`). Site:
  ModuleEmit.cpp emitContAssigns, the untyped-param arm's "CONST-FUNCTION-initialized params keep
  the def CA share" guard, a v1.87 rule; v1.88 folds when evalFunc finishes, which our emission
  cannot know before the 497 replay runs (design-final). Next: run the replay's reach test at
  emission, or mint the elaborated cont_assign in this post-pass.
- p10: `f(3) + 1` golden folds the param to UINT 5 size 64 untyped; ours keeps the func_call.
- p11: the package parameter's elaborated read in the generate condition (operation operand).
- p12: generate-scope parameter: golden's def func_call span is the callee name (6:20-6:21) and
  the elaborated value is sized 32 typed by the return type; ours 6:20-6:24 and the int typespec.
- p16: signed logic return of -1: golden UINT:15 (evalFunc masks a non-BIN value), ours INT -1.
- p04: typed `int` parameter: golden points at the return typespec (2:22), ours at the
  parameter's own (5:14), strict only (pass 497's a03).
- Corpus: Func128Bits (the replay does not reach calcBaseAddrs: no trace line); EvalFunc (one
  more param folds typed, next head `log2RATIO2 = vbits(RATIO)` UINT vs our INT encoding of
  `$clog2`); asym_ram_sdp_read_wider / write_wider (the function-body stamp face first).

## Measurements (binary v2 = this patch; pristine = 74db0c453)

Predicted before measuring: RepeatStmt d/t, Func128Bits d/t, func_tern_hint d/t to EQUAL;
asym_ram_sdp_* head move only.

- uhdm2rtlil, 390 names (the 330 not-equal + 60 random CMP_EQUAL), both modes, 780 rows:
  func_tern_hint default/testflags CMP_NOTEQUAL -> CMP_EQUAL (strict equal); no other status or
  strict change; the 120 random EQUAL rows stay EQUAL.
- Surelog suite, 104 not-equal names, 208 rows: RepeatStmt d/t and FuncStatic d/t CMP_NOTEQUAL
  -> CMP_EQUAL (strict equal). FuncStatic was not predicted: rank 3 (vpiSize), `localparam value1
  = accumulate1(2)` with `return acc` (int local): the law's width (32) and typespec. Func128Bits
  did not move (replay does not reach the call). First-divergence change on one other row:
  EvalFunc vpiSize -> UINT (closer).
- Probe boundary: 318 cases (300 random of results/golden_probe.csv + the 18 whose source has an
  untyped `param X = f(` line): identical verdicts and strict fields on both binaries (EQUAL 290,
  STRICT_NOTEQUAL 18, NOT_EQUAL 10).
- Switch checks: R11U515_PARAMFOLDTS_OFF=1 and R11U515_OFF=1 each write databases byte-identical
  to the pristine binary on all 32 grid sources.
- Converted rows: 6 (func_tern_hint d/t, RepeatStmt d/t, FuncStatic d/t). Grid: 9 cells to EQUAL.
- Gate copies (scripts/check_probe.py --filter r11u515repro, v2): 10 EQUAL (strict equal), p04 and
  p05 STRICT_NOTEQUAL line(1) / line(4), as on the pristine binary.
