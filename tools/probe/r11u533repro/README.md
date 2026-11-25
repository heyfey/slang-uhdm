# r11u533 — constant value forms: unsized binary x/z literals, unsized parameter values read by a cont_assign, `'0` parameters in a struct pattern, ternary-returning constant functions

Base d56b7638f (v1.88 matrix, passes 494 to 531 landed). Implementer pass; no independent verifier has
run on this pass yet. Direction everywhere: LHS = golden = Surelog v1.88; RHS = ours.

## Cluster worked and where each named residue stands

Pass 528's census ranks 2 (`constant` / `constant` `|vpiDecompile`, 40 rows / 20 tests) and 3 (`|vpiSize`,
28 / 14), and the residues earlier passes named. Every rank 2 / 3 row was re-run with the pristine binary
and its first divergence read: the rows are many single-test faces (casts, packed-table folds, function
locals, wide values), and the four sub-clusters below are the ones with one Surelog site each.

| sub-cluster (where the constant is made / read) | named witness | this pass |
|---|---|---|
| unsized BINARY literal with an x/z digit (`'b1z`, `'b01x`, `'b10z`) as a cont_assign / net-declaration Rhs | v11u529 UA ua18, ua19 | § unszBinXzPrefixMask533 |
| an untyped parameter whose value is an unsized based literal, read whole by a cont_assign | v11u529 UA ua08 | § caUnsizedParamReuseResize533 |
| the elaborated struct-pattern member reading a typed `'0` module parameter | r11u531 sp s03, s04; param_struct_pattern_cast_child_const | § patMemberUnbasedZeroParamBin533 |
| a constant function whose return is a ternary (INT vs UINT, the selected arm's stamp) | EvalFunc (`vbits`) | § ternArmEncKeeps533 |
| a folded call's value form = the stored body object (`return '1;`, `r = '0; r[3:0] = m;`) | r11u516 U u03 u04 u06 u07 u09, R r02 r06 r08; CompoundAssignRhsAlias, FuncLocalArrayElemFold, TfItemUnpackedLocal | residue (the replay tracks the stamp owner, not the stored object; needs value identity in Emu497) |
| wide arithmetic returns (64-bit truncated UINT) | r11u526 WS ws02, ws05 | residue (not worked) |

## The laws

### § unszBinXzPrefixMask533 (R11U533_UNSZBINXZ_OFF) — src/EmitHelpers.h slAdjustBinConst, src/ModuleEmit.cpp unszLitHasValue529 and the net-declaration arm

- Surelog: CompileHelper::adjustSize (third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4455) reads the
  value with UHDM ExprEval::get_value, whose vpiBinaryConst arm parses with NumUtils::parseBinary =
  std::from_chars (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:2162-2173, NumUtils.h:56-82):
  the leading [01] prefix is the value, and only a literal with no leading digit is invalid (`strict`
  defaults to true, ExprEval.h:104). An unsized literal (size -1) then reaches the `orig_size == -1` tail
  (CompileHelper.cpp:4588-4610): worth 1, a fresh UINT all-ones cell at the target width (BIN ones above 64);
  otherwise `c->VpiSize(size)` in place.
- Rule: `'b1z`, `'b01x`, `'b1x0`, `'sb1z` (prefix worth 1) on a cont_assign or net-declaration Lhs: the mask
  cell (golden ub01, ub02, ub04 narrow targets 8/4/1, ub05 int / 71-bit / signed 16, ua18, ua19). `'b10z`,
  `'b0z` (prefix worth other than 1): resized in place to the Lhs width (ub01 a3 a5, ub02 n3). A signed
  unsized binary on a net declaration resizes too (ua19 `'sb1010`, size 40).
- Abstains: `'bz1` (no leading digit, golden size -1, ub01 a4, ub02 n4); a negative signed literal; a sized
  literal (the § xzLitWidens503 arm); parameter values (ub03, residue below).

### § caUnsizedParamReuseResize533 (R11U533_UNSZPARAMREUSE_OFF) — src/ModuleEmit.cpp (the § elabCaReusesParamValueConst consumer), src/ParamEmit.cpp (the § unsizedBasedParamRhsSize106 post-pass)

- Surelog: writeCont_assign hands the parameter's own value object to adjustSize; a HEX / OCT constant ends
  in the last arm's in-place `c->VpiSize(size)` (CompileHelper.cpp:4613), a binary one in the `orig_size ==
  -1` tail (:4588-4610).
- Rule: `localparam R = 'h80000000; assign o = R;` — the shared constant (param_assign Rhs and cont_assign
  Rhs) reads the Lhs width, 40 (golden ua08 R, up02 R). Ours resized it in the reuse consumer and then the
  post-pass that restores -1 on unsized based literals undid it; the post-pass now keeps the size of a
  constant the reuse resized (its typespec handling unchanged).
- Abstains: no valid leading digit, a binary worth 1 (the clone arm), a select Lhs (§ caSelLhsParamReuseAnyEnc301),
  typed parameters (already sized, up01, up04 controls).

### § patMemberUnbasedZeroParamBin533 (R11U533_PATZEROBIN_OFF) — src/ParamEmit.cpp, the elaborated struct-pattern flatten (before RULE 2)

- Surelog: the pattern member's substituted value is the parameter's elaborated value object, which the
  typed unbased-fill fold has rewritten to BIN:0 / `<w>'b0` (adjustSize, CompileHelper.cpp:4588-4610; our
  typed-param unbased arm); the flatten only re-sizes it (adjustOpSize).
- Rule: `'{a: A, b: B}` with `logic [7:0] A = '0` (module parameter or localparam, typed as a plain packed
  vector): the member reads BIN:0, decompile `8'b0`, constType 3 (golden s03, s04, tz01, tz03); ours wrote
  UINT:0 / `0` (RULE 2's literal walk stops at IntegerLiteral).
- Abstains: `'1` (already the all-ones UINT, tz03 B), 'x / 'z, untyped, package, imported, overridden,
  typedef'd and multi-dimensional packed parameters (the raw `'0` arms).

### § ternArmEncKeeps533 (R11U533_TERNARMENC_OFF) — src/ParamEmit.cpp constCallEncoding, src/TaskFuncEmit.cpp Emu497::assign and the return-statement stamp walk

- Surelog: UHDM v1.88's vpiConditionOp arm (ExprEval.cpp:5150-5200) returns the SELECTED arm verbatim when it
  reduced to a sized constant or an unsized fill; the v1.87 `INT:<val>` size-64 re-wrap is left only for an
  arm that is not a constant. `$clog2` is UINT size 64 (ExprEval.cpp:6330-6371).
- Rule (encoding): a ternary body folds in its arms' own encoding when both arms classify alike (EvalFunc
  `vbits`: `(value == 1) ? 1 : $clog2(value)` UINT:5, ours INT:5; te01, te02, te04).
- Rule (stamp): the run's selected arm is the stored literal, so setValueInInstance stamps it with the return
  variable's typespec like a bare `return <literal>` (te01 `vbits(1)`'s `1`, te02 both arms).
- Abstains: arms that classify differently keep the v1.87 Int (te03, residue: golden takes the selected arm
  per call); a condition the replay cannot read; the typed-parameter producer (constCallProducer63) is
  unchanged.

## Grid (tests/probe/r11u533repro/cases, tools/probe/r11u533repro/cases)

Verdicts on the pristine d56b7638f binary and the final binary (uhdm-cmp / dump diff lines; the moved cases
read by scripts/check_probe.py `--filter '^r11u533repro/'` from this worktree: EQUAL 15 of 15, strict equal 15).

| grid | case | axis | pristine | final | law |
|---|---|---|---|---|---|
| UB | ub01_ca | cont_assign `'b1z 'b01x 'b10z 'bz1 'b0z 'b1x0 'sb1z` on 40 bits | NE 42 | EQUAL | unszBinXzPrefixMask533 |
| UB | ub02_nda | net declarations `'b1z 'b01x 'b10z 'bz1` | NE 20 | EQUAL | unszBinXzPrefixMask533 |
| UB | ub04_ca_narrow | `'b1z` / `'b1x` onto 8, 4, 1 bits | NE 20 | EQUAL | unszBinXzPrefixMask533 |
| UB | ub05_ca_int | `'b1z` onto int, 71 bits, signed 16 | NE 20 | EQUAL | unszBinXzPrefixMask533 |
| UB | ub03_param | typed parameters `'b1z 'b10z 'bz1` | NE 90 | NE 90 | residue |
| UP | up02_untyped | `localparam R = 'h80000000` read by a 40-bit cont_assign | NE 4 | EQUAL | caUnsizedParamReuseResize533 |
| UP | up01, up03, up04 | typed / instance-overridden / int / bit parameters (controls) | EQUAL | EQUAL | — |
| TZ | tz01_pat_inst | `'0` parameters of a child, one instance overridden | NE 128 | EQUAL | patMemberUnbasedZeroParamBin533 (with § patMemberPortListKeepsRef531) |
| TZ | tz03_pat_ones | `'1` and `'0` localparams in one pattern | NE 66 | EQUAL | patMemberUnbasedZeroParamBin533 |
| TZ | tz02_ca_direct | `'0` / `'1` read directly by a cont_assign (control) | EQUAL | EQUAL | — |
| TZ | tz04_concat | `{A, 8'h1}` with `A = '0` | NE 15 | NE 15 | residue |
| TE | te01_clog2 | `return (value == 1) ? 1 : $clog2(value)`, both arms run | NE 17 | EQUAL | ternArmEncKeeps533 |
| TE | te02_lits | `return (v > 3) ? 7 : 2`, both arms run | NE 24 | EQUAL | ternArmEncKeeps533 |
| TE | te04_assign | `vb = (value == 1) ? 1 : $clog2(value)` | NE 25 | EQUAL | ternArmEncKeeps533 |
| TE | te05_sub | `(a > b) ? a - b : b - a` (both INT, control) | EQUAL | EQUAL | — |
| TE | te03_mixed | `(v > 3) ? v - 1 : 2` (arms INT / UINT) | NE 17 | NE 10 | residue (stamp half only) |

The named witnesses, run from their own trees with the final binary: r11u531 sp s03, s04 (tools/probe/r11u531repro/cases/sp)
and v11u529 UA ua18, ua19 (tools/probe/v11u529repro/cases/UA) read EQUAL; ua08 reads EQUAL; r11u516 U / R, r11u526 WS
unchanged.

## Measurements

Final binary at d56b7638f + this patch, against the d56b7638f control (/tmp/int530). Predicted movers: the
grid, EvalFunc (ternary), param_struct_pattern_cast_child_const (`'0` pattern member), v11u529 ua08 ua18 ua19,
r11u531 s03 s04, and the 54 tests/probe cases whose function returns a ternary (scan of tests/probe; all in the
probe set below) as possible movers of § ternArmEncKeeps533.

| set | rows | moved | detail |
|---|---|---|---|
| probe: 300 random (seed 533) + every case of r11u516, v11u516, r11u522, v11u522, r11u529, v11u529, r11u531, v11u531 + the 54 ternary-return cases + the 6 cases with an unsized binary x/z literal | 639 | 0 | EQUAL 595, STRICT_NOTEQUAL 28, NOT_EQUAL 16, as the control |
| this pass's cases (tests/probe/r11u533repro) | 15 | — | EQUAL 15, strict equal 15 |
| Surelog suite, both modes: the rank 2 / 3 tests + EvalFunc* + the ternary-return tests (25 tests) | 50 | 2 | EvalFunc d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL `differ:line(1)` |
| uhdm2rtlil, both modes: the rank 2 / 3 tests + 60 random CMP_EQUAL rows (seed 533) | 160 | 2 | param_struct_pattern_cast_child_const d/t CMP_NOTEQUAL -> CMP_EQUAL strict-equal |
| downstream, the same 80 tests | 80 | 0 | IDENTICAL 67, EQUIVALENT 9, DIVERGENT 3, STATUS_DIFF 1, as the control (param_struct_pattern_cast_child_const IDENTICAL) |
| sv-tests, 40 random EQUAL rows (seed 533) | 40 | 0 | EQUAL 40 |

Measured and narrowed on the way: the first cut of § ternArmEncKeeps533 classified any arm and stamped under
any condition; it moved v11u515 A a08_enum_ret EQUAL -> NOT_EQUAL (`x == 3 ? C : A`: golden keeps INT:2 for
enum arms) and r11u287 EV k05_rettern STRICT_NOTEQUAL -> NOT_EQUAL (`(a3[1] != 0) ? 1 : 0`: golden leaves the
arm unstamped).  The law now takes literal or call arms only and stamps only under a condition over names,
literals and operators; both cases read their control status again.

Each law switch alone (R11U533_UNSZBINXZ_OFF, _UNSZPARAMREUSE_OFF, _PATZEROBIN_OFF, _TERNARMENC_OFF) gives the
pristine dump on its own grid's cells and the final dump on every other cell (md5, 18 cells).

## Residues (first differing object, golden first)

- TE te03 (`(v > 3) ? v - 1 : 2`, arms INT / UINT): golden A INT:4, B UINT:2 (per-call selected arm); ours
  INT for both (the encoding is per function, not per call).
- TZ tz04 (`{A, 8'h1}` with `A = '0`): the elaborated concat's operand order / vpiReordered (another face).
- UB ub03 (typed parameters `'b1z`, `'b10z`, `'bz1`): the parameter's own value forms (not this law's site).
- r11u516 U / R grids, CompoundAssignRhsAlias, FuncLocalArrayElemFold, TfItemUnpackedLocal: the folded call's
  cont_assign Rhs is a copy of the STORED object (`return '1;` -> BIN:11111111 at the literal, 3:12); ours an
  unlocated UINT. Emu497 records whose typespec the value carries, not which object it is.
- r11u526 WS ws02, ws05 and the other rank 2 / 3 single-test faces (CastSize64, PartSelectDeclRange,
  TypeParamPortBits, AnonEnumRanged, CastStructMemberSize, ComplexExprSize, ...): not worked.

## Switches

`R11U533_OFF=1` gives the pristine d56b7638f bytes on every grid cell (md5 of the dump, 33 cells including the
named witnesses).
