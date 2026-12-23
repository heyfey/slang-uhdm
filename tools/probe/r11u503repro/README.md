# r11u503 — § xorReduces503, § litOwnSign503, § xzLitWidens503: the three largest rules of the v1.88 `constant / vpiDecompile` cluster

Base b9b80e80e (v1.88 matrix, passes 494 to 501 landed). Control sweep /tmp/int501. LHS is
always golden (Surelog v1.88), RHS ours. No independent verifier has run on this pass yet.

## Census (census503.py, classify503.py, census_rows.json)

`census503.py <control> <out>` runs uhdm-cmp on every not-equal row of the control (probe
NOT_EQUAL, Surelog / uhdm2rtlil CMP_NOTEQUAL, sv-tests DIFFERENT; Surelog rows limited to
results/golden_surelog.csv; fenced names excluded by word boundary) and keeps the rows whose
first difference is a golden `constant` with a `vpiDecompile` line ours lacks. For each one it
records the golden constant and our object at that slot. `classify503.py` groups them by
fold shape.

344 rows (pass 501 counted 411 on /tmp/int498): probe 256, Surelog 6, uhdm2rtlil 76, sv-tests 6.

| shape (golden vs ours at the head) | rows | Surelog / UHDM source | this pass |
|---|---|---|---|
| ours keeps a `^` operation (vpiOpType 30), golden UINT | 51 | UHDM 3a17780 (Surelog 79057dfaab, 4c69f969e3): `case vpiBitXorOp` | § xorReduces503 |
| sized x/z binary literal widened (`32'b0…0X` vs `1'bX`, `8'b0000zzz1` vs `4'bz1`) | 33 | Surelog f5b4881cad, adjustSize x/z arm | § xzLitWidens503 |
| unsigned sized literal keeps its own form in an `int` target (`4'b1010` vs INT:-6) | 16 | Surelog f5b4881cad, adjustSize sigil test | § litOwnSign503 |
| other values / sizes (wdims range `1` vs `3`, `$bits`, function folds, struct tables) | 54 | several (c99b16d9bd, 84bc612985, UHDM d3ddcdb …) | residue |
| ours keeps a `-` in a range (constant-function multidim param, rggen) | 38 | 39ddda3310 | residue |
| function-local `'0` sized by the local (`'0` vs `000…0` size 320) | 33 | UHDM 7c42de4 / 3e54aa9 family | residue |
| ours keeps a func_call (constant function folds) | 24 | UHDM 01422ac, f2588e4 … | residue (4 of them, v11u287 VM `*_xor`, are XOR: moved) |
| ours keeps a cast (op 67) | 17 | UHDM ffc047f, daa95e1 | residue |
| constant type differs (BIN vs UINT and others) | 30 | several | residue |
| the rest (sys_func_call, ref_obj, selects, unbased in golden) | 48 | several | residue |

## Law 1 — § xorReduces503 (R11U503_XORREDUCES_OFF; fence R11U503_XORFENCE_OFF)

UHDM 3a17780 gave `ExprEval::reduceExpr` a `case vpiBitXorOp`
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:4624-4655; `wideBitop` :140-175).
It folds like `&` / `|`: both operands are reduced, then `UINT:<v0 ^ v1>` at size 64, with a
bit-string path above 64 bits. `~^` (op 31) still has no case. v1.87 had no case, and the
exporter modelled `^` as an operator reduceExpr leaves alone. The law takes `^` out of that set
at every model site:
- `red72ReduceLeavesOp` (src/EmitHelpers.h): the cont_assign fold (tryFoldConst, § caReduceLeavesOpKept475) and the pattern detector both read it;
- § genCaConstRhsWhole433's reducer (gcApply433 / gcSlang433 / gcCtSlang435): the generate-scope cont_assign;
- srlgReduceOpFold86: the elaborated parameter's operation subtree;
- keepOp287v (src/ModuleEmit.cpp): a parameter under `^` no longer poisons evalFunc (golden v11u287 VM lp_xor folds `f(5)` to UINT:6).

The fence (xorFence503, src/ExprEmit.cpp, tryFoldConst) covers operands reduceExpr cannot
reduce. Golden keeps the operation for these. Their `&` twins are kept by golden too and are
wrong on the base binary as well. The fence keeps the operation for:
- a user call given a select;
- a range select;
- a select of a select;
- a function-valued parameter read twice;
- a member of a cast-valued parameter;
- a parameter whose default holds x/z.

Without the fence, 9 probe cases that are EQUAL or STRICT_NOTEQUAL on the base left equality:
- v11u248repro R r19, r25, r29;
- v11u246repro PE e20;
- r11u151struct D2 d03, d07;
- r11v140repro tdc t10;
- r11v124repro pv v20;
- v11u252repro VU vu11.

With the fence all 9 are back, and the 6 folded cases that a first, wider fence lost are kept:
- r11v11u10 v9, v15, v19, v20 (`P[0].m0 ^ P[1].m1`);
- r11v11u9 g12 (`L.R ^ N[0]`, `L = build()`);
- r11u232 FA fa29 (`q::cnt(M) ^ 1`).

## Law 2 — § litOwnSign503 (R11U503_LITSIGN_OFF)

Surelog f5b4881cad, CompileHelper::adjustSize
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4486-4502). A binary constant counts
as signed when its own decompile carries the `'s` sigil after the quote. Only a decompile with
no quote falls back to the typespec stamped on it. v1.87 read the parameter's `int` stamped on
the literal, so `parameter int P = 4'b1010` read in a cont_assign was two's-complemented to
INT:-6. Now it keeps `4'b1010` at size 4.

- srlgAdjustSize (src/ParamEmit.cpp): the sign test reads `SrlgOvEnc::litSg`. srlgLitEnc records the written literal's sigil there; when the encoding came from a constant, the test reads the constant's decompile.
- Override half: an override actual reaches adjustSize as the instance Value's constant. Its decompile is written by StValue::decompiledValue with the `s` dropped, so `.F(4'sb1010)` into `int F` keeps `4'b1010` (golden SL s07).

## Law 3 — § xzLitWidens503 (R11U503_XZWIDEN_OFF)

Surelog f5b4881cad, CompileHelper::adjustSize (CompileHelper.cpp:4413-4450), which runs before
any value is read. A binary constant whose digits hold x / z / ? and that goes into a WIDER
target is rewritten:
1. its leftmost x/z digit extends it to its own size;
2. zeros extend it to the target width (the sign digit instead, for a `'s` literal);
3. it is written as `BIN:<v>` with decompile `<w>'b<v>` and size w.

v1.87 kept the literal. The law covers four sites:
- slAdjustBinConst (src/EmitHelpers.h): the cont_assign literal leg (`assign o = 1'bx` on 32 bits). Its clone keeps the signed int_typespec of a `'s` literal, because the early return skips the sign clear.
- The § elabUnszXzTypedAdjust427 sized branch (src/ParamEmit.cpp): the elaborated parameter of a typed module parameter. The pass-427 drain and § typedParamXzLitSize407 leave such a constant at its widened size (`xzWidened503`, src/law/LawState.h).
- § xzOvLitKeepsText427: a typed parameter's sized binary override actual.
- The elaborated package listing: the param_assign Rhs and the parameter's own value.

## Grid (cases XR, SL, XZ; pristine b9b80e80e vs final)

The 38 equal cases are in tests/probe/r11u503repro/cases/ (LAW files). The 16 residue cells
stay in tools/probe/r11u503repro/cases/.

| verdict (strict, uhdm-cmp) | cells |
|---|---|
| SNE/FAIL -> SEQ/PASS | 17: SL s01 s02 s06 s07 s08; XR x01 x02 x06 x23; XZ z01 z02 z03 z04 z05 z07 z09 z14 |
| SEQ/PASS -> SEQ/PASS (controls and abstentions) | 21: SL s03 s04 s05 s11 s13; XR x03 x04 x05 x08 x09 x11 x12 x13 x14 x15 x16 x18; XZ z10 z11 z12 z13 |
| SNE/FAIL on both (residues) | 16, below |
| moved away | 0 |

Switch checks (byte comparison of the .uhdm):
- R11U503_OFF=1: 204 files (all 54 grid cells and 150 probe cases of the shape set) are byte-identical to pristine.
- R11U503_XORREDUCES_OFF on XR, R11U503_LITSIGN_OFF on SL, R11U503_XZWIDEN_OFF on XZ: 0 differ from pristine.

## Predicted and measured movers (control /tmp/int501)

Predicted before building: the census rows of the three shapes (XOR 51, SIGN 16, XZ 33
including Surelog BinarySize d/t and sv-tests number_test_10 .. 14).

| corpus | rows measured | moved toward golden | moved away |
|---|---|---|---|
| probe: cluster 256, random sample 300, every case with `^`, an x/z binary literal or a `'sb` / `'b1` literal (3808); 4208 distinct | 4208 | 63: NOT_EQUAL -> EQUAL 50, NOT_EQUAL -> STRICT_NOTEQUAL 13 | 0 |
| Surelog (3 cluster tests + 40 random, both modes) | 86 | 2: BinarySize/default, BinarySize/testflags CMP_NOTEQUAL -> CMP_EQUAL | 0 |
| uhdm2rtlil (38 cluster tests + 40 random, both modes) | 156 | 0 (none predicted) | 0 |
| sv-tests (6 cluster rows, generic/number, chapter-5/5.7, chapter-11/11.4) | 105 | 0 | 0 |

All 63 probe movers are census rows. 59 are in the predicted shapes. The other 4 are
v11u287repro VM lp_xor, ml_xor, mu_xor, pk_xor, which the census classified as func_call
heads; their callee holds the `^`.

Predicted rows that did not move:
- SIGN 3: r10earl52 v3_earl52, r10earl o, p (a $unit / untyped head);
- XOR 12: e01, f22, Ua07, n01, r13, o09, o32, o41, vi05, vx06, vx08, vx10;
- XZ 19.

The sv-tests number_test_10 .. 14 rows are $unit parameters: residue.

## Residues (first differing object, golden first)

Grid cells:
- SL s09 `p::P` (package `int P = 3'b101`) read in a module cont_assign: golden `32'b101`, ours `3'b101`. The package read path is not modelled.
- SL s10 `integer P = 2'b10`, s14 `shortint P = 2'b11`: golden size 2, ours 16 / 32. adjustSize has no arm for these typespecs. This is the v1.87 rule, not modelled at the read.
- SL s12, XZ z15, z17, and sv-tests number_test_10 .. 14 are `$unit` parameters: golden widens or keeps the literal in the compilation unit's param_assign and parameter value, ours does not. The $unit listing is written outside emitParameters' package branch.
- XZ z16 package parameter read by `assign o = p::P`: the cont_assign's constant keeps `4'bz1`. The package half fixed the param_assign.
- XR x07 package `B = A ^ 4` read in a module: our constant carries a ref_typespec golden lacks (LHS `<null>`).
- XR x10 `4'b10x1 ^ 4'b0001`: golden UINT:3, from get_value's non-strict parse of the digits before the x. Ours keeps the operation, because slang's value has unknown bits.
- XR x17 80-bit `A ^ B`: golden is wideBitop's bare 80-digit BIN, ours UINT with decimal digits. The wide arm is not modelled (it is new for `&` / `|` too).
- XR x19, x20, x21: the head is the 24-bit localparam's constant typespec (`ref_typespec` vs ours none), not this law.
- XR x22 `L ^ '1`: golden UINT:4, reading `'1` as 1. Ours keeps the operation (the unbased-operand model).
- XZ z06 `1'sbx`: the definition-view int_typespec of the literal carries vpiSigned in golden.
- XZ z08 `4'b1x0x` into 2 bits: golden truncates to `0x` (the logic-branch truncation of an x/z literal, not modelled).

Probe rows that did not move:
- XOR in a generate-local or ternary-arm cont_assign: e01, f22, Ua07, vx06, vx10.
- XOR with a select Lhs: o09, o32, o41 (§ selOpFoldReducibleKinds269v writes `&` / `|` there neither).
- Wide XOR: vx08.
- r13 `L ^ '0`: golden keeps the operation.
- n01 (21 vs 16) and vi05 (UINT vs INT): value and encoding faces of other operators in the same tree.
- XZ in an UNTYPED parameter read into a wider net: v11u427 VX vx01 .. vx21, `parameter P = 4'b0` overridden then read; golden `8'b00001x0x`, ours `4'b1x0x`.
- XZ `$unit` parameters: r11u404 UX ux10 .. ux21, r11u401 nx01, sv-tests number_test_*.
- XZ signed `4'sb1x01` sign-extension: r11u412 UP up07.
- XZ other: r11u491 OB ob22, v11u407 VX vx02, vx06, v11u487 VV vv08 (reader-width faces).
