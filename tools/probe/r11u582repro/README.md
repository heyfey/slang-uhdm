# r11u582repro: census head "golden constant, ours constant, first differing field vpiDecompile" (implementer pass 582)

Base 4da2dc707 (the pushed head 799d27662 plus the verified patch of pass
579). Matrix slang v12.2, Surelog / UHDM v1.92. Direction in every diff: LHS
/ `-` / golden = Surelog v1.92; RHS / `+` = ours. No independent verifier has
run on this pass yet.

## Target rows and clusters

Sixteen rows, eight tests, each in default and testflags. The head is a
shared first differing field (`vpiDecompile` under a constant, golden-only),
not a shared rule. For each test the constant that differs, its producer on
each side, and the cluster:

| cluster | tests | the constant (first divergence) | golden's producer | ours | this pass |
|---|---|---|---|---|---|
| R | RealLiteralSeparators | elaborated param_assign Rhs of `localparam real R3 = 2.1_5e2` (and its read `assign a4 = R3`): golden UINT:215 size 32 decompile "215", a separate copy at the cont_assign | NetlistElaboration::elab_parameters_ (NetlistElaboration.cpp:521-560) mints the Rhs from the instance Value; LValue::set(double) (Expression/Value.cpp:1104-1119) stores a whole double as an integer; adjustSize sizes it at the typespec's Bits (32 for real) | the real literal's constant REAL:215.000000 decompile "215.000000", shared with the cont_assign | closed: § elabWholeRealParamInt582 + § caWholeRealParamCopy582, converts in both modes |
| A | TypeParamPortBits, typeparam_port_bits_localparam | elaborated param_assign Rhs 31:7 / 33:7: golden `64'b...0101...0100000` BIN with the struct typespec | UHDM ExprEval evalFunc of a struct-returning function whose body is a pattern, foldPatternToConstant (as pass 568 named it) | UINT:21474836512 | residue (unchanged; = r11u553 R2, r11u568 A) |
| D | iface_member_packed_elem_select | range bound constant 16:69 under range 60:40-60:78: golden `9'h004` HEX size 9 with the member's logic_typespec | a copy of the struct pattern member literal (getValue's member path) | UINT:4 size 64 at the reference's span | residue (unchanged; = r11u568 D) |
| E | bits_type_param | definition-view param_assign Rhs 15:40: golden UINT:3 | `$bits(entry_t)` computed with the type parameter's DEFAULT in the definition listing | 50 (the override) | residue (unchanged; = r11u568 E) |
| F | BlackParrotComplex | elaborated param_assign Rhs 82:17 of `parameter A = A3[2]` with `parameter int A3[0:2] = {1, 2, 3}` (a concatenation, not a pattern): golden `1'b0` BIN size 1 | Surelog's misevaluation of a bit select on the concatenation's value (it also instantiates `BAD`) | UINT:3 size 64 | residue (unchanged) |
| G' | Rggen | function-local `list = '0;` in `rggen_or_reducer.get_sub_n_list` (14:19), `bit [N-1:0][15:0] list`: golden a 400-bit zero BIN (N*16 of one instance), decompile the 400 digits | the fill's width taken from the shared definition typespec as one instance sized it | `0` size 1 | residue; reduced: cases/RG/z01_func_fill_inst_width (there golden writes the definition width 16 where ours writes the instance's 400: the same mechanism seen from the other side) |
| I | yosys_issue_6406_sv_casts | elaborated continuous-assignment fold of `8'(3) - W'(5)`: golden INT:-2 size 8 decompile "-2" | ExprEval's signed fold of size casts (no masking) | UINT:254 | residue (unchanged; = r11u568 I) |

Cluster R is the only one whose rule could be stated generally and proven
in this pass. It is a general rule of the producer, not of the test: the
instance Value of every whole real parameter value is an integer.

## Laws

| law | switch | rule | abstains |
|---|---|---|---|
| § elabWholeRealParamInt582 | R11U582_WHOLEREAL_OFF (R11U582_OFF drops the pass) | the elaborated (instance) param_assign Rhs of a parameter that is not overridden, whose emitted Rhs is a REAL constant and whose value is whole, is the instance Value's integer: UINT:<v> masked to the typespec's Bits when not negative, INT:<v> when negative; decompile the number, vpiUIntConst / vpiIntConst, size Bits (real / shortreal 32, realtime 64, an integral type its width) | package listings and a package parameter's import copy, a real expression we emit as an operation, a value outside the 64-bit range |
| § ovRealParamValue582 | R11U582_OVREAL_OFF | the override road's real arm (ParamEmit, unnamed before, wrote every override as the truncated UINT size 32) follows the same Value: a value with a fraction stays REAL:%f size 64 decompile %f vpiRealConst; a whole value is UINT masked to Bits (a realtime 64), a negative one INT | a value outside the 64-bit range (keeps the old arm's bytes) |
| § caWholeRealParamCopy582 | R11U582_CAWHOLEREAL_OFF | a continuous assignment whose whole Rhs names a real-typed parameter whose elaborated Rhs is an integer constant (UINT / INT), onto a whole-name integral Lhs, gets a fresh copy: adjustSize's uniquify clone (CompileHelper.cpp:4530-4544), UINT masked to the Lhs width, size the Lhs width, the source constant's span, a ref to a clone of the source constant's typespec | a select Lhs (adjustSize gets no typespec and returns the parameter's own object: § caSelLhsParamReuseAnyEnc301 already shares it), a parameter without a default (noDefOvRhs road), an interface's cont_assign (another emitter road) |

Code: src/ParamEmit.cpp (wholeRealBits582 beside cliOverrideConst; the law
after the elaborated Rhs emit in emitParameters; the override arm),
src/ModuleEmit.cpp (the gate after the read classification and the copy
before the typed-parameter arm in emitContAssigns; the typespec drain before
the pendingParamCloneTs loop in emitTopPorts). State: src/law/LawState.h
section "pass 582" (wholeRealCopyTs582). Trace: `R11U582_TRACE=<dir>`.

Surelog v1.92 source read: NetlistElaboration.cpp:470-560 (the three
param_assign roads: the overridden one from compileExpression, the default
one from `instance->getValue` + adjustSize, the complex one); Value.cpp
1104-1119 (`LValue::set(double)`: `modf(val, &intpart) == 0.0` -> Integer
when negative, Unsigned otherwise, `u_int = val`); CompileHelper.cpp
4449-4710 (adjustSize: a UINT is masked to Bits(ts) and takes that size, an
INT takes the size, a REAL is invalid for get_value and keeps its 64);
UHDM ExprEval.cpp:1415-1421 (real / shortreal typespec: 32 bits).

## Clauses and their evidence

Cases: tests/probe/r11u582repro/cases/{WR,OR} (judged EQUAL on this pass's
binary), residues tools/probe/r11u582repro/cases/{WR,OR,RG}. Every pair below
differs in the one line shown.

§ elabWholeRealParamInt582

| clause (as in the code) | evidence |
|---|---|
| value whole: `std::trunc(*d582) == *d582` | B: tests/probe/r11u582repro/cases/WR/w01_real_whole vs WR/w02_real_frac (`2.0` / `2.5`: golden UINT:2 size 32 / REAL:2.500000 size 64); WR/w03_real_whole_unread vs WR/w30_real_frac_unread (the same, not read) |
| value source: `cv.isReal()` / `isShortReal()`, else the RealLiteral initializer of an integral parameter | B: WR/w07_int_whole vs WR/w26_int_frac (`int R = 2.0` / `2.5`: golden UINT:2 size 32 / REAL:2.500000 size 64: the Value is the initializer's, not slang's converted integer) |
| width `wholeRealBits582`: real / shortreal 32, realtime 64, integral its width | B: WR/w34_real_big_unread vs tools/probe/r11u582repro/cases/WR/w35_realtime_big_unread (`real` / `realtime` 1.0e10: golden UINT:1410065408 size 32 / UINT:10000000000 size 64; w35 is a residue for its time_typespec, the constant is right); WR/w07_int_whole vs WR/w29_byte_whole (`int` / `byte`: 32 / 8); WR/w24_logic8_whole (`logic [7:0] = 300.0`: UINT:44 size 8) |
| `topView` | the definition listing of every cell keeps the literal (golden and ours: decompile as written, REAL); the elaborated listing of the same cell converts |
| `!inPackage && !isImported` | B: WR/w38_pkg_unread_module vs tools/probe/.../WR/w39_pkg_unread_package (`module pk` / `package pk`: golden UINT:2 size 32 / REAL decompile "2.0" size 32). A: the package listing (w39, w15) and the import copy (w27, golden UINT:2 size 32 in the importing module's elaborated listing) are residues: other producers this law does not reach |
| `rhs` is a `vpiRealConst` constant | A: a real expression we emit as an operation: residues WR/w09_real_expr_whole (`1.5 + 0.5`: golden UINT:2), WR/w10_real_expr_frac (golden folds `1.5 + 0.25` to REAL:1.750000: the fold itself is missing), WR/w18_neg_whole (`-2.0`: golden INT:-2), WR/w28_ref_neg; a parameter read as a parameter's value, WR/w11_real_ref_whole (`R = A`: golden UINT:2, ours a ref_obj) |
| range `> -9.2e18 && < 1.8e19` | A: residue WR/w42_out_of_range_unread (`1.0e20`: an undefined double-to-integer conversion in Surelog; golden UINT:0 size 32) |
| negative -> INT, unmasked | measured on the override road (OR/o03_ov_neg_whole: INT:-2 size 32); on this road a negative real never reaches us as a constant (w18, w28 are operations) |

§ ovRealParamValue582

| clause | evidence |
|---|---|
| fraction -> REAL:%f size 64 | B: OR/o01_ov_frac vs OR/o02_ov_whole (`#(.R(2.5))` / `#(.R(2.0))`: golden REAL:2.500000 size 64, shared with the read / UINT:2 size 32 and a copy); OR/o05_ov_frac_unread vs OR/o06_ov_whole_unread; WR/w14_override_frac_default_whole |
| negative -> INT | B: OR/o02_ov_whole vs OR/o03_ov_neg_whole (`2.0` / `-2.0`: UINT:2 / INT:-2) |
| mask to Bits | B: OR/o02_ov_whole vs OR/o04_ov_big_whole (`2.0` / `1.0e10`: UINT:2 / UINT:1410065408); OR/o08_ov_real_whole_big_unread vs tools/probe/.../OR/o07_ov_realtime_whole (`real` / `realtime`: size 32 masked / size 64 unmasked; o07 is a residue for its time_typespec only) |
| range | A: as above (no override cell; the old bytes stay) |

§ caWholeRealParamCopy582

| clause | evidence |
|---|---|
| the parameter's elaborated Rhs is UINT / INT and the parameter is real-typed | B: WR/w01_real_whole vs WR/w02_real_frac (golden a fresh UINT copy at the cont_assign / the REAL object shared, § realParamReuseKeepsSize572); WR/w08_real_intlit (`real R = 2`, an integer literal: the same copy) |
| whole-name integral Lhs | B: WR/w01_real_whole vs WR/w36_sel_lhs (`assign o = R` / `assign o[7:0] = R`: a copy / the parameter's own object parented at the cont_assign) |
| size and mask at the Lhs | B: WR/w37_plain_lhs8 vs WR/w44_lhs32_300 (Lhs 8 / 32 bits, `300.0`: UINT:44 size 8 / UINT:300 size 32); WR/w40_two_reads (one copy per read) |
| override road (`ovParamRhs == &sym`) | OR/o02, o03, o04, o09, WR/w13 (golden the same copy; ours minted slang's REAL) |
| `!noDefOvRhs` | A: residue tools/probe/.../OR/o10_ov_nodefault_whole (no default: golden UINT:2 size 32 location-less, the shared object; ours REAL:2.000000) |
| an interface's cont_assign | A: residue WR/w17_iface_whole (the param_assign is right; the interface's elaborated cont_assign is not re-emitted on our side for an int parameter either: pre-existing) |

## Grid and coverage

Driver: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh plus
build/uhdm-strictcmp). Verdicts, pristine > pass 582:

| cells | verdict |
|---|---|
| WR w01 w03 w06 w07 w08 w12 w13 w19 w20 w22 w23 w24 w29 w31 w33 w34 w36 w37 w38 w40 w43 w44; OR o01 o02 o03 o04 o05 o08 o09; WR w14 | NOT_EQUAL > STRICT_EQUAL |
| WR w02 w26 w30, OR o06 (controls) | STRICT_EQUAL > STRICT_EQUAL |
| WR w04 w05 w25 w35 w41, OR o07 | NOT_EQUAL > NOT_EQUAL: the constant is now golden's; the rest is the shortreal / realtime typespec kind (golden short_real_typespec / time_typespec, ours real_typespec), pre-existing |
| WR w17 w21 | NOT_EQUAL > NOT_EQUAL: the param_assign is now golden's; w17 the interface cont_assign, w21 `assign o = R + 1` (golden folds 2 + 1 to UINT:3 size 32 from the integer Value, ours REAL:3.000000) |
| WR w09 w10 w11 w15 w16 w18 w27 w28 w32 w39 w42, OR o10 | NOT_EQUAL unchanged (residues above; w16: the generate-scope param_assign is missing on our side, pre-existing) |

Coverage, from the elaborated param_assign Rhs of each cell (golden vs ours,
`parhs` in the pass notes):
- § elabWholeRealParamInt582: golden writes a whole real value as the
  integer in 33 cells (w01 w03 w04 w05 w06 w07 w09 w11 w12 w16 w17 w18 w19
  w20 w21 w22 w23 w24 w25 w27 w28 w29 w31 w33 w34 w35 w36 w37 w38 w40 w41
  w42 w44); the law reproduces 26 (not w09 w11 w16 w18 w27 w28 w42). Cells
  where we act and golden does not: 0.
- § ovRealParamValue582: 11 override cells (o01-o09, w13, w14); golden's
  constant is reproduced in 11 (o07's typespec kind aside). Act where
  golden does not: 0.
- § caWholeRealParamCopy582: golden copies in 22 cells (w01 w04 w05 w06
  w08 w12 w13 w17 w19 w20 w23 w25 w31 w33 w37 w40 w43 w44 o02 o03 o04
  o09); reproduced in 21 (not w17). Act where golden does not: 0 (w36, w02).

## Residues (first differing object after this pass)

Cluster R, cells:
1. Real expressions (w09, w10, w18, w28): golden folds real arithmetic and
   negation in the elaborated param_assign (`1.5 + 0.5` -> UINT:2 size 32;
   `1.5 + 0.25` -> REAL:1.750000; `-2.0` -> INT:-2); ours keeps the
   operation. Next step: the elaborated parameter fold of a real-typed
   operation is the instance Value (this law's rule applies to its result).
2. `R = A` (w11, w32): golden the Value constant, ours a ref_obj.
3. Package listing (w15, w39: decompile "2.0", size 32, REAL) and the import
   copy (w27: UINT:2 size 32 in the importing module): other producers.
4. Generate scope (w16): our elaborated gen_scope lacks the param_assign.
5. Interface cont_assign (w17): not re-emitted on our side (an `int`
   parameter shows the same gap).
6. `assign o = R + 1` (w21): golden folds from the integer Value (UINT:3
   size 32), ours from slang's real.
7. shortreal / realtime typespec kinds (w04 w05 w25 w35 w41 o07).
8. Out of range (w42) and no-default override (o10).

Other clusters: A, D, E, F, G', I as in the cluster table; their first
differing objects are unchanged by this pass.

## Movers

Predicted before the scan, from a scan of real-typed parameters in both
suites (`real|realtime|shortreal` parameters; 13 tests) and of the probe
set: RealLiteralSeparators (both modes; the only test with a whole real
module parameter read whole in an elaborated module); the pass's own
cases; candidates to check, expected unchanged: realexpr, real_param_logand
(fractional values), real_param_condition (an operation), BuildUVMPkg and
the Opentitan family (package parameters, abstained),
v11u491repro/VA/va24 (an override `'h5` of a real parameter: the override
value is an integer, not a real). Observed: exactly RealLiteralSeparators
(default, testflags) and 30 cases of this pass (the four controls w02 w26
w30 o06 do not move). va24 measured alone: dump identical.

## On/off scan

`onoff.py` (each switch alone against the pass binary, R11U582_OFF
against the pristine binary of the base), probe set plus both suites in
both modes, fence-filtered, under heavy.lock:

    rows=43841 same=43809 DIFF=32 TIMEOUT=0 OFFDIFF=0

The 32 DIFF rows: surelog RealLiteralSeparators default and testflags
(WHOLEREAL, CAWHOLEREAL), and 30 cases of tests/probe/r11u582repro, each
moved by the laws its LAW file names (o02, o09, w08, w13, w43 move only by
CAWHOLEREAL: their param_assign was already UINT size 32 through the old
override arm or slang's integer value; o01 o03 o05 o08 w14 only by OVREAL;
o04 by both). OFFDIFF=0: with R11U582_OFF every row's bytes equal the base
binary's. Switch-off identity on the grid (every case here and the residue
cases, R11U582_OFF and the three switches together): 110 runs, 0 differ.

## Gate

One full gate (`tests/sweep.sh --workdir`, frozen pass binary, under
heavy.lock) on the base 4da2dc707 plus this patch. Expected movers of this
pass: RealLiteralSeparators default and testflags (CONVERSION) and the new
cases of tests/probe/r11u582repro. The base also carries pass 579's
unpromoted movers (not this pass's). The gate's lines are reported with the
patch; the master records them at landing.
