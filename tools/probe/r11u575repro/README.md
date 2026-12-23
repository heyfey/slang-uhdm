# r11u575repro — a constant call's condition that reads a parameter; a parameter folded from a select-written return value

Implementer pass 575. Base 0fe6cff50 (the pushed head 7d8ba1444 plus the verified patch of pass
573; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs.

## Where this comes from

Pass 573 left 31 rows one strict field (`line`) from equal: Surelog FuncInModule (both modes)
and 29 rggen cells under tests/probe/r10rgg6repro, r10rgg7repro, r10vrgg6repro. Its verifier
traced the field to § typedParamFoldTs519 abstaining: the replay of law 497 (`Emu497`) gave up
at the for-loop condition `i < N`, because `Emu497::pureExpr` lets a condition read no
parameter (law 497's golden d01 and c08, measured on `if` conditions of a function called from
a continuous assignment). The hypothesis to prove or refute: a loop condition reading a
parameter is pure for the replay.

## What the grid proved: the context decides, not the reader

Grid (golden = Surelog v1.92): a function `f(int x)` with a local `int r`, `return r`, and one
reader of one value, called from `localparam int Q = f(2)` (context P) or `assign y = f(2)`
(context C). Readers: `fs` for stop condition, `fi` for initializer, `fp` for step, `wh` while,
`dw` do-while, `rp` repeat count, `if`, `cs` case expression, `tn` ternary condition. What is
read: `mp` a module parameter, `lp` a module localparam, `ov` a parameter an instance overrides,
`pp` a package parameter `p::K`, `fm` a formal, `lt` a literal; for a package function `op` its
own package's parameter (unqualified) and `xp` another package's `q::K2`; for an interface
function `mp` / `lp` of the interface. Homes: module (PM, CM), package (PK, CK), interface
(PI, CI). Hand cells X: x01-x03 (a bare `if (N)` / `if (N > 2)` under an override), x04 (a nested
callee's loop), x1p / x1r / x1g / x1c (a literal stored after the condition, called from a
parameter, a declared range `logic [f(2):0] v`, a generate `if (f(2) > 3)`, a continuous
assignment). Generator: `gen_grid.py <out>` (P/C cells); the X and A cells are hand written.

What golden does (measured on the cells named):

| context | reader | reads mp / lp / ov / interface param | reads p::K (qualified) | reads own package param (unqualified) | Surelog source |
|---|---|---|---|---|---|
| P: parameter initializer (also declared range, generate header) | fs wh dw rp if cs tn | evaluated, the instance's value (x01 x03: the override's arm), the fold binds the local `r` (PM PI fs/wh/dw/rp `line` before, EQUAL now), a literal after the condition is stamped (x1p x1r x1g) | evaluated (PM *_pp) | evaluated (PK *_op) | CompileExpression.cpp:4251 calls CompileHelper::EvalFunc (EvalFunc.cpp:48-85) with the instance, Reduce::Yes; evalStmt reduces each condition with reduceExpr (ExprEval.cpp case :8099-8104, if :8142-8147 via reduceStmtExpr :8045, repeat :8192-8200, for :8234-8244, while :8291-8298, do-while :8321-8343); its ref_obj arm (:6527) takes getValue (:324-497), whose scope walk finds nothing in evalFunc's placeholder scope (param_assigns cloned from m_exprEvalPlaceHolder, emptied at EvalFunc.cpp:74-81) and ends at the functor (:495-497), which reads the instance (EvalFunc.cpp:57-61) |
| C: continuous assignment | fs wh dw if tn fp (an OPERATION over the parameter) | stops: golden keeps `func_call`, nothing after stamped (r11u497 d01 d03 d11 d12 c08; CM CI fs/wh/dw/if/tn/fp; x1c) | evaluated, golden folds `y` (CM *_pp, CK *_xp) | stops (CK fs/wh/dw/if/tn/fp _op) | measured; not decoded further (the 497 replay's rule) |
| C | rp, cs (a BARE parameter) | evaluated with the declared literal (CM rp_ov folds 8 = 4 x 2, not 5 x 2) | evaluated | evaluated (CK rp_op, cs_op) | measured (the r11u497 d02 / d10 rule for a bare `if (PD)` extends to repeat and case) |
| P and C | fi (initializer), for step `i = i + N` in P | evaluated (an assignment's right-hand side reads parameters, r11u497 d04) | | | |

So the hypothesis holds in the context it was raised in, for every reader, and for a wider set
of reads than asked; it is false in the continuous-assignment context, where d01 and c08 were
measured. The law keys on the context the replay already models (`paramRoot521`, the calls of
§ paramActInstVal521: parameter initializers, declared ranges, generate headers) and leaves the
continuous-assignment runs exactly as they were (d01, c08 and every C cell keep their bytes).

## Law 1 — § paramRootCondReads575 (switch R11U575_CONDPARAM_OFF)

src/TaskFuncEmit.cpp, `Emu497::condParams575()`: in a run whose root is a parameter initializer,
a declared range or a generate header (`paramRoot521`), the replay's condition reads (`if`,
`case` expression and items through `evalCond521`, for stop condition, while, do-while, repeat
count) evaluate with parameters allowed (`pureExpr(..., params = true)`), i.e. slang's value in
the instance, overrides included. Every other run is unchanged. What the run reaches is then
stamped by the laws that already ride on the replay: § typedParamFoldTs519 binds the typed
parameter's folded value to the local it was stored under (the target rows),
§ evalFuncLocalLitTs497 stamps the literals after the condition (x1p x1r x1g, PM if/cs/tn),
§ paramFoldRetTs515 types an untyped parameter's fold.

## Law 2 — § paramFoldSelBin575 (switch R11U575_PARAMBIN_OFF), residue (a) of the brief

The select arm of setValueInInstance stores `BIN:<bits>` at the variable's width with the bare
bits as decompile (§ evalFuncSelBinForm553, which writes it on a folded continuous assignment);
evalFunc hands that object back (ExprEval.cpp:8615-8703) and an instance's parameter folded from
the call keeps it, decompiled `<w>'b<bits>`. Grid A (golden):

| cell | shape | golden elaborated Rhs | pristine | new |
|---|---|---|---|---|
| a01 | `localparam [2:0] C = F(3'b101)`, F: `F = 0; F[0] = d[0];` | `3'b001` BIN size 3 | NOT_EQUAL | EQUAL |
| a02 | `[7:0]` parameter | `3'b001` size 3 (the stored width stays) | NOT_EQUAL | EQUAL |
| a03 | `[1:0]` parameter | `2'b01` size 2 (truncated) | NOT_EQUAL | EQUAL |
| a04 | `int` parameter | `3'b001` size 3 | NOT_EQUAL | EQUAL |
| a05 | untyped localparam | `3'b001` | NOT_EQUAL | EQUAL |
| a06 | a whole store after the select write (control) | UINT | EQUAL | EQUAL |
| a07 | func_upto's loop (`i + S < HI`, `if (S == 1) F[i] = ..`) | `3'b001` | NOT_EQUAL | EQUAL (both laws) |
| a08 | top module, no instance | `3'b001` | NOT_EQUAL | EQUAL |
| a09 | `t[1] = d[0]; return t;` (a local) | `3'b010` | NOT_EQUAL | EQUAL |
| a10 | `assign y = C;` beside it | BIN | NOT_EQUAL | STRICT_NE name (the cont_assign's ref_obj: another rule) |
| a11 | package localparam | BIN in the package listing | NOT_EQUAL | NOT_EQUAL (the law walks instances only: residue) |
| a12 | generate-block localparam (the parameter object carries the value too) | BIN | NOT_EQUAL | STRICT_NE endcol (the func_call's span: another rule) |
| a14 | a nested callee does the select write | BIN | NOT_EQUAL | EQUAL |
| a15 | two instances, the select write under `if (S == 1)` | BIN / UINT per instance | NOT_EQUAL | EQUAL |
| a17 | Tnoc's `get_active_ports` (generate-loop localparam `bit [4:0]`, member writes) | `5'b10101` .. | NOT_EQUAL | EQUAL |
| a16 | `logic [C:0] v` reads it | the range bound is BIN too | NOT_EQUAL | NOT_EQUAL (the range bound reading the value: residue) |

Implementation: the replay's `retBin553` per call is recorded per parameter and elaborated scope
(`binPa575`), and after § typedParamFoldTs519 every elaborated param_assign whose Rhs is a
non-negative integer constant becomes `BIN:<bits>` at min(stored width, Rhs size), decompile
`<w>'b<bits>`, vpiBinaryConst; a generate block's parameter object takes the same value.

## Grid totals (205 cells; tests/probe/r11u575repro/cases: 107 gate cases with LAW files; tools/probe/r11u575repro/cases: 96 residues and unrelated controls)

| transition (pristine -> new) | cells |
|---|---|
| STRICT_NE line -> EQUAL (PM PI PK fs/wh/dw/rp over mp lp ov pp op, x04) | 29 |
| NOT_EQUAL -> EQUAL (x1p_fs, x1p_if; A a01-a05 a07-a09 a14 a15 a17) | 13 |
| NOT_EQUAL -> STRICT_NE (a10, a12) | 2 |
| EQUAL -> EQUAL (controls: every C cell that was EQUAL, P literal / formal readers, fi, fp) | 63 |
| unchanged not equal | 98 |

Every cell whose bytes changed moved toward golden (the dump difference shrank on all 78 of
them, none grew). No cell left EQUAL. The P-context `if` / `case` / ternary cells stay
NOT_EQUAL on a residue that is not this law (below).

Switch-off identity: with `R11U575_OFF=1`, and with both law switches set, the new binary writes
databases byte-identical to the pristine binary's on all 204 grid cells (408 comparisons).

## Target rows

| row | base | new |
|---|---|---|
| FuncInModule default, testflags | STRICT_NE line(1) | CMP_EQUAL (both) |
| 28 rggen cells (r10rgg6repro 23, r10rgg7repro s_sat_n1/n2/n4, r10vrgg6repro v_shared_fnname, v_two_inst_same_n) | STRICT_NE line (NOT_EQUAL in the committed baseline) | EQUAL |
| r10vrgg6repro/cells/v_iface_chain | STRICT_NE line | STRICT_NE line (residue below) |
| uhdm2rtlil func_upto (both modes, residue a) | CMP_NOTEQUAL | CMP_EQUAL |

## Residues

- r10vrgg6repro/cells/v_iface_chain: the call `f1(N)` in an INTERFACE (with or without an
  override): the argument constant's ref_typespec, golden the parameter's `int` (2:29, the
  argument is the parameter's value object, parented at its param_assign), ours the formal's
  `int n` (4:43). The same body in a module is EQUAL. Not decoded.
- P-context `if` / `case` / ternary cells (PM PI PK if/cs/tn, x01-x03, also with a literal
  condition): the returned body literal `r = 5` has size 32 in golden, 64 in ours. evalFunc
  returns the very literal the run stored and the parameter's elaboration resizes it in place
  (adjustSize, CompileHelper.cpp:4385). Not landed.
- C context (the 497 replay, not this law): golden runs past a bare parameter as a repeat count
  or a case expression (definition literal) and past a package-qualified `p::K` in any condition
  (CM rp, cs, *_pp; CK *_xp); the replay abstains there.
- Residue (b) of the brief: v11u573 c02 (`acc = acc + 8 - x`): golden INT because the last
  reduction is ExprEval's vpiSubOp arm, which always writes `INT:` size 64 (ExprEval.cpp:4744-4778;
  vpiMultOp :4780-4815 too; vpiAddOp :4509-4578 writes UINT unless an operand is INT, Dec, String
  or Real). Landing it needs a constant-type model of the whole replay (every reduceExpr arm
  the run passes through); not landed. c16 (unpacked-array formal: golden UINT:2 with the local's
  `int` typespec, ours `32'b..10` BIN with the array typespec): not decoded. Neither moved.
- Residue (c) packed_func_formal_elem_width: `assign s0 = SUB[0]` (a select of a packed 2-D
  parameter in an elaborated continuous assignment): golden the element's constant
  `16'b0000000000000010`, ours the bit_select. Not taken (a reader of a parameter's value, not
  the evaluator).
- Residue (d) pkg_struct_param_default_const_function: not taken.
- a11 (a package's parameter) and a16 (a range bound reading the BIN parameter) of grid A.

## Movers

On/off byte scan (`onoff.py --off R11U575_OFF`, the binary of this pass, 42832 rows: both suites
in both modes and every probe case of the base, fence-filtered): 56 rows differ, then each
attributed by setting one law switch:

- § paramRootCondReads575 (54 rows): Surelog FuncInModule, Rggen, MultiDimParamFuncCall,
  ParamUnpacked2DDefault, EvalFuncCont (both modes); uhdm2rtlil func_upto,
  packed_func_formal_elem_width, const_func_case_chain, func_unpacked_table_param,
  param_2d_unpacked_default_map (both modes); probe: the 29 target cells plus
  r10rgg6repro/cells/rec_p2_n4_yes_typed_param, r10rgg7repro/cells/m_sat_13x,
  r10vrgg5repro/v3_retlast, v4_single, v8_postzero.
- § paramFoldSelBin575 (4 rows): uhdm2rtlil func_upto (both modes), Surelog Tnoc (both modes:
  seven `ACTIVE_PORTS` of tnoc_fabric, the shape of grid A a17, EQUAL with the law; Tnoc's first
  uhdm-cmp divergence is unchanged).

Every changed row was judged against golden (default mode; dump-difference lines pristine ->
new): FuncInModule CMP_EQUAL (both modes), func_upto CMP_EQUAL (both modes), the 28 target cells
EQUAL, v_iface_chain unchanged STRICT_NE line; Rggen 353327 -> 353305, MultiDimParamFuncCall 419
-> 417, ParamUnpacked2DDefault 597 -> 592, packed_func_formal_elem_width 406 -> 404,
const_func_case_chain 1076 -> 1070, func_unpacked_table_param 1306 -> 1294,
param_2d_unpacked_default_map 1005 -> 1000, rec_p2_n4 1590 -> 1588, m_sat_13x 358 -> 332,
v3_retlast / v4_single / v8_postzero 266 -> 262 (all stay not equal). EvalFuncCont (CMP_EQUAL in
the baseline) changes bytes and not its dump or its verdict: the replay now finishes
`num_out`'s `while ((width + num_out - 1) / num_out > MAX_WIDTH)`, so § paramFoldRetTs515
re-types NUM_OUT's fold with a fresh ref_typespec to the same typespec § constFuncFoldReturnTs514
gave (both binaries deterministic, three runs each; uhdm-dump identical; STRICT_EQUAL to golden).

## Full gate (tests/sweep.sh, the frozen binary of this pass, baselines of 7d8ba1444)

    probe       regressions=0 conversions=29 changes=1 only-fresh=149 only-committed=0
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0
    exit 0

This pass: probe 28 rggen cells NOT_EQUAL -> EQUAL (the committed baseline still reads NOT_EQUAL,
pass 573 is not promoted), r10vrgg6repro/cells/v_iface_chain NOT_EQUAL -> STRICT_NE line(1) (pass
573's move, left at its residue here), 107 cases of this pass (only-fresh: 105 EQUAL, a10
STRICT_NE name, a12 STRICT_NE endcol); surelog FuncInModule (both modes) CMP_NOTEQUAL ->
CMP_EQUAL; uhdm2rtlil func_upto (both modes) CMP_NOTEQUAL -> CMP_EQUAL. Pass 573's, on the base
and not promoted: v_paramport_default -> EQUAL, StructParamConstFunction and
pkg_struct_param_const_function (both modes) -> CMP_EQUAL, its 42 only-fresh cases.

## Drivers

`gen_grid.py <out dir>` writes the P/C grid; `grid.sh <work dir> <case dir>...` judges cases
(SLANG_UHDM names the binary, JOBS the parallelism); `onoff.py --workdir <dir> [--off <switch>]`
compares the binary's bytes with a switch on and off over both suites in both modes and every
probe case (fence-filtered). No machine path is named; locations come from arguments and the
environment.
