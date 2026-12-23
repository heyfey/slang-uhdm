# r11u572repro: census head "golden constant, ours constant, first differing field vpiSize" (implementer pass 572)

Base 5ce8f7dd2 (1bbe95718 plus the verified patch of pass 570). Matrix slang
v12.2, Surelog / UHDM v1.92. Direction in every diff: LHS / `-` / golden =
Surelog v1.92; RHS / `+` = ours. No independent verifier has run on this
pass yet.

## Target rows and clusters

Sixteen rows, eight tests, each in default and testflags. The head is a
shared first differing field, not a shared rule: the eight tests fall in
eight clusters. Four laws close two tests (four rows) and move a third one
layer on; the rest are named residues.

| cluster | test | first divergence (golden / ours) | rule | Surelog v1.92 source | this pass |
|---|---|---|---|---|---|
| AT | ParamUnsignedLiteralSignext | `parameter byte p_byte = 2'b11` elaborated Rhs: size 2 / 8 | adjustSize has no BIN arm for a byte / shortint / longint / integer typespec; HEX takes the target width and is rendered `<w>'h..` | src/DesignCompile/CompileHelper.cpp:4449-4688 (BIN arm :4529-4683 acts on logic_typespec / int_typespec only; last arm :4685-4686) | § atomTypedLitElabAdjust572 |
| OB | ParamUnsignedLiteralSignext (second layer, strict `type`) | `parameter p_untyped = 1'b1` read by a cont_assign: int_typespec (declaration span) / bare logic_typespec [0:0] | setRange rewrites the value typespec only `if (lr \|\| rr)`; a [0:0] range rewrites nothing | CompileHelper.cpp:6386-6410 | § untypedOneBitLitNoSetRange572; the test converts |
| RE | RealLiteralSeparators | `localparam real R1 = 236.123_763_e-12; assign a2 = R1;` shared constant: size 64 / 32 | adjustSize's get_value is invalid for a vpiRealConst, so the size is never set | CompileHelper.cpp:4528; UHDM templates/ExprEval.cpp:2245-2248 | § realParamReuseKeepsSize572; the test moves to residue R-RE below |
| UC | ComplexExprSize | `assign out = $unsigned({(~^$unsigned((~&(8'ha4))))})`: BIN:0 size 1, no decompile / 32 binary digits | v1.92 `$unsigned` returns the reduced argument itself; a concatenation reduces to a BIN at its own width with no decompile; adjustSize only truncates (logic) or takes min (int) | UHDM templates/ExprEval.cpp:6388-6487 and :5320-5470; CompileHelper.cpp:4449 | § unsignedConcatArgKept572; the test converts |
| R-RE | RealLiteralSeparators (after RE) | `localparam real R3 = 2.1_5e2` (whole value 215.0): golden UINT:215 size 32 at the param_assign (real_typespec) and a separate copy at the cont_assign; ours REAL:215.000000 size 64, shared | a whole-valued real becomes an unsigned Value somewhere in the elaboration (not located: ExprBuilder.cpp:537 sets a double; LValue::uhdmValue Value.cpp:880 would print REAL:) | residue, case tools/probe/r11u572repro/cases/RE/re08_integral_value_residue |
| CS | CastStructMemberSize | range bound `pt.LO` (member of a struct parameter, 10:38): golden the pattern member constant `4` at 7:49 with int_typespec, size 32 / ours UINT:4 size 64 at the reference | member read of a struct parameter substituted by a copy of the pattern member's constant | same family as pass 568's residue D (iface_member_packed_elem_select); getValue's member path, CompileExpression.cpp:1341-1372 | residue |
| CA | CompoundAssignRhsAlias | the `b = 2` constant in the body of `f_add_b` (15:55): size 32 / 64; later A_SUB INT / UINT | evalFunc keeps the RHS constant of `b = 2` itself as b's value, `return b` hands that object back and the return typing resizes it in place (32); the definition body's constant carries the side effect | UHDM templates/ExprEval.cpp:8377-8700 (evalFunc, return-value arm :8622-8690) | residue (needs evalFunc's object aliasing modelled) |
| PD | ParamDefaultRefsComplexOverride | `child #(.AW(\`W(0)))`: AW golden UINT:13 size 32 (AW's implicit int_typespec) / ours INT:13 size -1; CW = AW golden UINT:13 size 64 no typespec / ours INT size 32 | the complex override reduces `$clog2(...)` to UINT then adjustSize at AW's int typespec; CW's default takes the Value at 64 | DesignElaboration complex-value path (not located line by line) | residue |
| IB | ibex_cs_registers | `parameter logic [PMP_ADDR_MSB:0] PMPRstAddr[...]` (imported `int unsigned` package parameter as a packed bound of an unpacked-array parameter, 25:20): golden UINT:33 size 32 with a copy of the package parameter's int_typespec / ours UINT:33 size 64, no typespec | the package-parameter substitution of § pkgBoundValueConst9 (TypeEmit.cpp) is not reached for this position; grid g/q2 reproduces it in 6 lines; the same family: `logic [p::W:0] x` (scoped, net range) golden size 32 + typespec + span `p::` to the `W` start, ours size 64 at `p`; `localparam logic [W:0] X` with `import p::*` inside the module golden constant, ours ref_obj | TypeEmit pkg bound arms | residue |
| SA | struct_array_param_pattern | `key_sel_e'('0)` inside a package localparam pattern (32:63): UINT:0 size 64 / size 3 | a cast of an unbased fill to an enum type reduces to UINT at 64 | not decoded | residue |

## Laws

| law | switch | Surelog v1.92 source | rule | abstains |
|---|---|---|---|---|
| § atomTypedLitElabAdjust572 | R11U572_ATOMLIT_OFF (R11U572_OFF drops the pass) | src/DesignCompile/CompileHelper.cpp:4449-4688 | in § paramInitAdjustSizeElab52's elaborated block (ParamEmit.cpp), a typed parameter whose canonical type is an integer atom other than `int` (byte, shortint, longint, integer; signed or not) with an unsigned sized `'b` / `'h` literal default runs ovEnc8 + srlgAdjustSize(SrlgTsK::Other) + srlgOvRender: BIN keeps its own size, HEX takes the declared width and renders `<w>'h<digits>` | `int` (the arm before), signed, decimal, octal literals, x/z digits, unsized / unbased fills, overridden, package and definition views (the block's own gates) |
| § untypedOneBitLitNoSetRange572 | R11U572_ONEBITLIT_OFF | CompileHelper.cpp:6386-6410 | in patchParamTypespecs (ParamEmit.cpp), the readFold arm that binds a bare logic_typespec to an elaborated untyped parameter's value does not fire when the parameter's range is [0:0] (an untyped parameter with a one-bit sized literal, or `parameter [0:0] P`): the value keeps the parameter's own typespec | a typed parameter (ob07, another difference), any other range (ob10 `[1:1]`, ob05 two bits) |
| § realParamReuseKeepsSize572 | R11U572_REALREUSE_OFF | CompileHelper.cpp:4528 with UHDM templates/ExprEval.cpp:2245-2248 | in § elabCaReusesParamValueConst's reuse of a parameter's value constant at a cont_assign (ModuleEmit.cpp), a vpiRealConst is not re-sized to the integral Lhs width | every other encoding (unchanged), a real Lhs (already no resize) |
| § unsignedConcatArgKept572 | R11U572_UNSCAT_OFF | UHDM templates/ExprEval.cpp:6388-6487, :5320-5470; CompileHelper.cpp:4449 | in the sysFold arm of the elaborated cont_assign (ModuleEmit.cpp), `$unsigned(<concatenation>)` whose operands are all sized literals without x/z or unary reductions, no wider than the Lhs, folds to BIN:<concat bits> at the concat's width with no decompile, location-less, parented at the cont_assign | `$signed` (uc08), a replication (uc09: its reduce writes a decompile), a bare literal argument (uc13: the definition's own constant re-sized in place), any other operand, a concat wider than the Lhs (the existing truncation, uc07) |

None of the four extends an existing law's predicate; each is a new arm
beside the nearest law: § paramInitAdjustSizeElab52 / § typedLitElabAdjustLogic427
(AT), § readFoldUntypedSizedLitParam r10oth4 (OB), § elabCaReusesParamValueConst
r10oth5 (RE), § rangeQueryDeclNetSize164's sysFold arm, whose v1.87 note
cited ComplexExprSize as 32 binary digits (UC). No state; traces
`R11U572_TRACE=<dir>`.

## Grid (tests/probe/r11u572repro/cases/{AT,OB,RE,UC}; residues and NOT_EQUAL controls under cases/ here)

Driver: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh plus
build/uhdm-strictcmp). Pristine = the base binary.

| case | pristine | pass 572 |
|---|---|---|
| at01_byte_bin_unread | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at02_byte_bin_read | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at03_shortint_hex | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at04_longint_bin | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at05_integer_hex | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at06_byte_unsigned_hex | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at07_shortint_bin_read_wide | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at08_int_bin_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at09_byte_dec_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at10_byte_signed_control | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| at11_byte_hex_full | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at12_byte_xz_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at13_child_header_param | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at14_child_overridden_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| at15_bit_scalar_control | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| at16_pkg_byte_control | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| ob01_b1_whole | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob02_b0_whole | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob03_h1 | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob04_in_sum | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob05_two_bit_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| ob06_ranged00 | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob07_typed_control | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_NOTEQUAL |
| ob08_child | PASS_CMP/STRICT_NOTEQUAL | PASS_CMP/STRICT_EQUAL |
| ob09_unread_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| ob10_ranged11_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| ob11_ranged00_wide_lit | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| re01_logic32 | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re02_logic8 | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re03_int | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re04_real_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re05_wire16 | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re06_separators | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re07_child | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| re08_integral_value_residue | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| re09_int_param_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc01_hex_wire32 | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc02_int | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc03_two_hex | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc04_bin_mix | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc05_complex | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc06_reduction | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc07_narrow_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc08_signed_control | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| uc09_repl_control | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |
| uc10_equal_width | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc11_child | CMP_FAIL/NOT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc12_xz_control | PASS_CMP/STRICT_EQUAL | PASS_CMP/STRICT_EQUAL |
| uc13_literal_residue | CMP_FAIL/NOT_EQUAL | CMP_FAIL/NOT_EQUAL |

Every law cell converts; no control moves. Switch-off identity: with
`R11U572_OFF=1` the pass binary writes the pristine bytes on all 49 grid
cases.

Grid residues (first differing object, golden / ours): at10 `byte P =
2'sb11` decompile 255 / -1; at15 scalar `bit P = 2'b11` size 2 / 1 (the
same BIN no-arm rule at a `bit` target, not taken: the § 427 bit arms own
that kind); at16 a package byte parameter bit-selected in a cont_assign,
decompile `1` / `1'b1`; ob11 `parameter [0:0] P = 4'b0001` decompile
`1'b0001` / `1'b1`; uc08 `$signed({8'ha4})` INT:4294967204 / BIN 32 digits;
uc09 `$unsigned({2{4'h5}})` BIN:01010101 size 8 with decompile / 32 digits;
uc13 `$unsigned(8'ha4)` the definition argument constant re-parented and
sized 32 / a fresh BIN; re08 cluster R-RE.

## Movers

Predicted before the gate (on/off byte comparison of the pass binary over
the 621 probe cases that mention an atom-typed or real parameter,
`$unsigned` or a one-bit untyped parameter, plus a filtered harness over
the corpus tests with those shapes):

- surelog: ComplexExprSize d/t and ParamUnsignedLiteralSignext d/t convert;
  RealLiteralSeparators d/t change bytes and stay CMP_NOTEQUAL (R-RE).
- probe: r11u425repro/cases/OB/ob02 converts (STRICT_NOTEQUAL to EQUAL);
  v11u160repro/cases/CP/y06 stays STRICT_NOTEQUAL (type at object 33 now
  equal, the next difference is a `name` at object 39); v11u487repro/cases/VV/vv08
  stays NOT_EQUAL (its constant's typespec is now golden's int_typespec;
  the remaining head is the x-extension `8'b0000000X`); the 40 new cases
  under r11u572repro.
- uhdm2rtlil, sv-tests: none predicted.

Observed: exactly the predicted set (below).

## Sweep summary (full gate, `tests/sweep.sh`, exit 0)

    probe       regressions=0 conversions=31 changes=13 only-fresh=58 only-committed=0
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's movers: surelog ComplexExprSize default/testflags and
ParamUnsignedLiteralSignext default/testflags CMP_NOTEQUAL -> CMP_EQUAL;
probe r11u425repro/cases/OB/ob02 STRICT_NOTEQUAL type -> EQUAL,
v11u160repro/cases/CP/y06 STRICT_NOTEQUAL type -> name; 40 new cases
r11u572repro, all EQUAL. The other 30 conversions, 12 changes and 18 fresh
probe rows are pass 570's (on the base, not yet promoted).
RealLiteralSeparators stays CMP_NOTEQUAL at residue R-RE.
