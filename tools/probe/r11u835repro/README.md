# Pass 835 (implementer): the nested uhdm2rtlil tests, the constants

Base: wt/B at 11cb68fb40 (pushed head 544ae154b2 plus the harness change that
brings uhdm2rtlil's nested corpora into the gate). Pins slang v12.3, Surelog
and UHDM v2.3. Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+`
= ours.

Targets: the census heads 1, 2, 12, 27, 31 and 37 of the first nested sweep
(53 tests, 106 rows; the brief counts 52).

## Step 0: every row on the base, both modes

Every row: our binary exit 0 in both modes; uhdm-cmp NOT_EQUAL (255), the
strict comparator `NOT_EQUAL stage1`. Key distance = object keys of
`idlist23` (kind, name, line:col, parent kind and name) only in golden /
only in ours, default ; testflags. The first difference is the same object in
both modes for every row.

| head | test | rc d/t | verdict d/t | first difference (golden vs ours) | keys g-only/o-only d ; t |
|---|---|---|---|---|---|
| 1 | sv_tests/array_queries | 0/0 | NOT_EQUAL/NOT_EQUAL | constant in cont_assign: golden span of the range bound, `vpiDecompile:0 vpiConstType:9`; ours no span, neither field | 4/4 ; 4/4 |
| 1 | sv_tests/array_queries_multi_dim | 0/0 | NOT_EQUAL/NOT_EQUAL | the same (`$right(arr, 2)`) | 6/12 ; 6/12 |
| 1 | sv_tests/arrays-packed-quering-functions-high | 0/0 | NOT_EQUAL/NOT_EQUAL | the same (`$high`, decompile 7) | 1/1 ; 1/1 |
| 1 | sv_tests/arrays-packed-quering-functions-left | 0/0 | NOT_EQUAL/NOT_EQUAL | the same (`$left`, 7) | 1/1 ; 1/1 |
| 1 | sv_tests/arrays-packed-quering-functions-low | 0/0 | NOT_EQUAL/NOT_EQUAL | the same (`$low`, 0) | 1/1 ; 1/1 |
| 1 | sv_tests/arrays-packed-quering-functions-right | 0/0 | NOT_EQUAL/NOT_EQUAL | the same (`$right`, 0) | 1/1 ; 1/1 |
| 1 | sv_tests/number_test_10, _11 (`1'bx`, `1 'b x`) | 0/0 | NOT_EQUAL/NOT_EQUAL | constant in the elaborated cont_assign: golden `32'b0...0X` BIN size 32; ours `0` UINT | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_12 (`1'bz`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `32'b0...0z` BIN; ours UINT 0 | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_13, _14 (`4'bxxxx`, `4'bzzzz`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `32'b0...0xxxx` / `zzzz` BIN; ours UINT 0 | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_16 (`4'Sb0000`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `32'b0000` BIN:0000; ours UINT 0 | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_2, _4, _5, _6, _7, _8, _9 (`'0`, `'b0`, `'b 0`, `1'b0`, `1'B0`, `1 'b 0`, `1'b1`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `32'b0` / `32'b1` BIN; ours UINT | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_3 (`'1`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `4294967295` UINT; ours `-1` INT | 0/0 ; 0/0 |
| 1 | sv_tests/number_test_59, _60, _61, _62, _64, _65, _66, _67, _68, _69, _70, _71, _72 (`'h0` ... `32'hZZ`) | 0/0 | NOT_EQUAL/NOT_EQUAL | golden `32'h<digits as written>` HEX; ours UINT or INT decimal | 0/0 ; 0/0 |
| 1 | yosys_issues/issue_604_yosys_fails_to_ignore_the_following | 0/0 | NOT_EQUAL/NOT_EQUAL | constant in the elaborated param_assign of an override `.LUT_MASK(4'b0110)` of an untyped parameter: golden `4'b0110` BIN size 4; ours `6` INT size -1 | 0/0 ; 0/0 |
| 2 | sv_tests/number_test_24 ... _36 (`'d0`, `'d 0`, `32'd1`, `32'D1`, `32 'd 1`, `32'sd1`, `32'Sd1`, `32'dx`, `32'dx_`, `32'dx__`, `32'dX`, `32'dz`, `32'dZ`) | 0/0 | NOT_EQUAL/NOT_EQUAL | constant in the elaborated cont_assign: golden INT (ct 7); ours UINT | 0/0 ; 0/0 |
| 2 | sv_elab_issues/issue_38_issue_with_memory_inference_on_variables | 0/0 | NOT_EQUAL/NOT_EQUAL | constant of a param_assign `localparam integer NB = N == 1 ? 0 : $clog2(N)-1`: golden INT:0; ours UINT:0 | 0/0 ; 0/0 |
| 12 | sv_elab_issues/issue_93_references_to_constants_from_packages_not_s0 | 0/0 | NOT_EQUAL/NOT_EQUAL | constant in the elaborated cont_assign `assign out = value` (`const int value = 3` of an imported package, `out` 4 bits): golden size 4; ours 32 | 0/1 ; 0/1 |
| 12 | yosys_issues/issue_2691_verilog_modules_can_t_override_global | 0/0 | NOT_EQUAL/NOT_EQUAL | the initializer `8'h42` of a variable of a local 4-bit typedef: golden size 4; ours 8 | 0/0 ; 0/0 |
| 27 | slang_issues/issue_1169_syntax_error_when_enum_is_declared | 0/0 | NOT_EQUAL/NOT_EQUAL | the enum constant a reference to an enum value of an ANSI port's anonymous enum binds: golden a fresh `enum_const` parented at the ref_obj, no span, decompile `1`; ours the typespec's own (span, `4'd1`) | 5/0 ; 5/0 |
| 31 | sv_tests/localparam_logic | 0/0 | NOT_EQUAL/NOT_EQUAL | typespec of the folded read of `localparam [10:0] p`: golden a fresh `logic_typespec` with range 10:0 (unlocated constants); ours the parameter's int_typespec | 4/1 ; 4/1 |
| 37 | slang_issues/issue_972_slang_incorrectly_claims_that_a_parameter | 0/0 | NOT_EQUAL/NOT_EQUAL | order of the module_inst's parameters: golden starts with `X` (the macro-expanded `PARAM_DECL`), ours with `J` | 0/0 ; 0/0 |

Did a pin move them? These rows were never in the gate. The release pair
(land799.bin with Surelog v1.96) differs in the same objects on the minimal
cells U/u01 and R/q01: neither slang v12.3 nor Surelog v2.3 made them.

## Step 0: the regrouping by mechanism

Minimal sources: `cases/U/*`, `cases/G/*` (the $unit grid) and `cases/R/*`
(one cell per remaining mechanism), every one CMP_FAIL on the base with the
row's first difference.

| # | mechanism (Surelog step; exporter function) | rows (tests) | nearest row | after it |
|---|---|---|---|---|
| M1 | A `$unit` parameter read by name in elaboration answers Surelog's **Value round trip**: `CompileHelper::getValue` (CompileExpression.cpp:1109) finds no value in the instance and mints from the component's `Value` (`c->VpiValue(sval->uhdmValue()); VpiDecompile(sval->decompiledValue()); VpiConstType(sval->vpiValType()); VpiSize(sval->getSize())`, the arms after the netlist loop), a Value the $unit compile (CompileFileContent.cpp:160-200, Reduce::Yes) stored with `ExprBuilder::fromVpiValue(c->VpiValue(), c->VpiSize())` (ExprBuilder.cpp:979): BIN and HEX stay string Values (decompile `<size>'b`/`'h<digits>`), OCT turns UINT, DEC and INT turn INT (x digits parse to 0), UINT stays. No span, no typespec. Then `writeCont_assign`'s `adjustSize` at the whole-name Lhs (UhdmWriter.cpp:2273-2300). Ours: `emitContAssigns`' typed-parameter mint arm (ModuleEmit.cpp, "Typed non-overridden param ref") re-encodes slang's ConstantValue as UINT/INT decimal | 80 (40 number_test) | number_test_10 (0/0) | nothing (key distance 0) |
| M2 | `$left/$right/$low/$high` of a declared range folds to a COPY of the range bound constant (span of the bound literal, decompile, ct 9). Ours: a fresh constant with no span, no decompile, no const type | 12 (6) | arrays-packed-quering-functions-high (1/1) | array_queries, _multi_dim: further query folds (`$size`, `$increment`, unpacked dims) |
| M3 | `adjustSize` of a constant against its consumer's typespec: a package `const int` read into a 4-bit Lhs (size 4); a variable initializer of a typedef'd 4-bit type (HEX size 4) | 4 (2) | issue_2691 (0/0) | - |
| M4 | an override actual of an UNTYPED parameter keeps its literal encoding (`4'b0110` BIN size 4) | 2 (1) | issue_604 (0/0) | - |
| M5 | the kind of a reduced `?:` / `$clog2(N)-1` value of an `integer` localparam (INT, vpiSubOp) | 2 (1) | issue_38 (0/0) | - |
| M6 | an enum value read by name off an ANSI port's anonymous enum: a fresh enum_const at the reference | 2 (1) | issue_1169 (5/0) | - |
| M7 | the order of a module's parameters when a macro expands to some of them | 2 (1) | issue_972 (0/0) | - |
| M8 | the typespec of a folded read of a ranged implicit-typed localparam (`setRange`'s logic_typespec) | 2 (1) | localparam_logic (4/1) | - |

Order by rows they would convert: M1 (80), M2 (12), M3 (4), M4, M5, M6, M7,
M8 (2 each).

## The M1 grid (sites of the Value round trip, both views)

Cells `cases/G/g01..g08`: one value form per cell (`1'bx`, `32'H7fFF`,
`'d5`, `'1`, `32'o17`, `4'b1010`, `32'd9`, untyped `32'H7fFF`), each with
the sites S1 whole-name 32-bit Lhs, S2 whole-name 8-bit Lhs, S3 select Lhs
`o[15:0]`, S4 module localparam `L = foo` (its param_assign, and `o = L`),
S5 `foo + 1`, S6 a generate-if body, S7 two instances of a child.

Golden, both views alike: S1, S2, S3, S6, S7 all hold the round-trip
constant (S2 then `adjustSize`'s: HEX/INT/OCT take size 8 in place, UINT
masked, BIN truncated to its low digits without size prefix); S4's
param_assign holds the round trip WITH the initializer's span and the
typespec, and `o = L` shares it; S5 is the evaluator's arithmetic.

Base: S1, S2, S7 wrong for every form but OCT and UINT 0 (slang's decimal);
S3 and S6 keep a reference where golden folds (every form: a reduce-or-keep
decision, not an encoding); S4 wrong for BIN, DEC, `'1`; S5 right.

## The laws

Three laws, one per mechanism M1, M2, M3, each switched; with all three
switches set, every cell of this pass gives the base's bytes in both views
(73 of 73). Clauses and their cases: `CLAUSES`.

| law | switch | site | rule |
|---|---|---|---|
| `§ unitReadValueRoundTrip835` | `R11U835_UNITVALUE_OFF` | `UhdmExporter::unitReadValueRoundTrip835` (ParamEmit.cpp), called from `emitContAssigns`' typed-parameter arm (ModuleEmit.cpp) and from the param_assign fold of a module parameter whose whole initializer names a `$unit` parameter (ParamEmit.cpp) | M1: the Value round trip (`ExprBuilder::fromVpiValue`, then `getValue`'s mint) of the `$unit` parameter's reduced constant, then `adjustSize` at the whole-name Lhs or at the parameter's type |
| `§ rangeQueryBoundCopy835` | `R11U835_RQBOUND_OFF` | `rangeQueryBoundLit835` and the sysFold arm of `emitContAssigns` (ModuleEmit.cpp) | M2: `$left/$right/$low/$high` of a variable or net whose selected dimension has literal bounds is a copy of that bound literal (its span, decompile, vpiUIntConst), sized at the Lhs width (UHDM ExprEval's bound-query arm hands back the range's own bound node, ExprEval.cpp:6681-6693; adjustSize clones it) |
| `§ constAdjustAtTarget835` | `R11U835_ADJUSTTARGET_OFF` | `UhdmExporter::adjustConstAtTarget835` (ParamEmit.cpp; `srlgTsKOf835` shares the classification with the first law), called at a module variable's based-literal initializer (emitInstance) and at the constVarRhs read (emitContAssigns) | M3: `CompileHelper::adjustSize` (CompileHelper.cpp:4539) on a constant cloned into a typed target: HEX/OCT take the width, BIN at logic is cut to its low digits, BIN with x/z widens, UINT is masked; DEC and INT abstain, and so does a variable typed by a type parameter |

## Measured

Cells (prun, both views, against the base `pristine.bin`): every cell of
U, Q, R/q01-q02, K/k03-k05, R/c02-c04, V the law fires on reads STRICT_EQUAL
in both views and its object keys (idlist23) equal golden's; the 40 equal
cases moved to `tests/probe/r11u835repro/cases/` with LAW files (30 that
convert, 10 boundary partners the base already had right and still has).
Per cell (`cmpca.py`, every top-view cont_assign and param_assign Rhs):
no cell the base had right turned wrong; G grid: S1, S2, S4, S7 now golden's
for every form, S3 and S6 unchanged (abstentions).

Rows (`rowrun.sh`, the 106 rows, both modes): 94 STRICT_EQUAL (the 80
number_test rows, the 8 rows of arrays-packed-quering-functions-*, 2 of
array_queries, issue_93 and issue_2691 in both modes). array_queries_multi_dim
reads uhdm-cmp equal and strict `type` at `$increment` (golden keeps the
sys_func_call, ours folds) and golden drops the cont_assign of the unpacked
element `arr[3] = a`; both on the base already. Objects (keys) in ours that
neither golden nor the base has: 0 in every row.

Neighbouring laws (probe directories of passes 164, 301, 404, 414, 424,
427, 503, 582, 636, 793, r10v64, r10v68, r10earl106, r10vearl106: 615
cases, both views): 1228 of 1230 byte-identical to the base; the two others
are `tests/probe/r11u164repro/cases/RQ/q07_high_var` (both views), which
moves from STRICT_NOTEQUAL `file` to STRICT_EQUAL by this pass's second law
(the shape of residue Q/q04).

## Prediction for the gate (written before it ran)

- probe: the 40 new cases EQUAL in both modes; `r11u164repro/cases/RQ/q07_high_var`
  converts (STRICT_NOTEQUAL to EQUAL, both modes); no other row moves.
- uhdm2rtlil: the 94 nested rows of `rows.it3` convert (47 tests, both
  modes); array_queries_multi_dim moves from NOT_EQUAL to STRICT_NOTEQUAL;
  the other 12 target rows stay NOT_EQUAL; no row leaves EQUAL.
- surelog: no status change; content may move in rows that read a `$unit`
  parameter, query a declared range or initialize a module variable with a
  based literal.
- svtests: the original sv-tests number tests (chapter 5.7) and array query
  tests (chapter 7 and 20) may convert or move in content; no row leaves
  EQUAL.

## The first gate, and the amendment it brought

The gate on the first final binary (all four stages) read:
probe `regressions=1 conversions=3 changes=0 only-fresh=40`; surelog
`regressions=0 conversions=0 changes=0`; uhdm2rtlil `regressions=0
conversions=94 changes=2` (the 94 predicted, array_queries_multi_dim in
both modes to STRICT_NOTEQUAL `type`); svtests `regressions=0 conversions=0
changes=0`. Against the prediction: two more probe conversions of the
second law's shape (`v11u164repro/cases/RQ/r04_high_dim2`,
`r13_var_implicit`), and one regression,
`v11u110repro/brk/v1/b11_nonlocal_param_init` (EQUAL to NOT_EQUAL): the
variable-init half of the third law sized `rt_t x = 8'h5a` at the instance's
type (6 bits) where golden keeps 8. A variable typed by a type parameter is
adjusted by Surelog at the parameter's DEFAULT type in the definition
(cells `V/v13`, `V/v14`: 4 bits, unoverridden and overridden alike) and not
at all when that default names another type parameter (b11). The law now
abstains on every type-parameter variable (v13 and v14 stay as on the base,
residues); b11 reads the base's bytes again.

Prediction for the second gate (written before it ran): probe the 40 new
cases EQUAL and the three conversions above, no regression; surelog,
uhdm2rtlil and svtests as in the first gate.

## The gate

Final binary, stages probe surelog uhdm2rtlil svtests, exit 0:
probe `regressions=0 conversions=3 changes=0 only-fresh=40` (the 40 new
cases; `r11u164repro/cases/RQ/q07_high_var`,
`v11u164repro/cases/RQ/r04_high_dim2`, `r13_var_implicit` STRICT_NOTEQUAL to
EQUAL); surelog `regressions=0 conversions=0 changes=0`; uhdm2rtlil
`regressions=0 conversions=94 changes=2`; svtests `regressions=0
conversions=0 changes=0`. As predicted.

Content scan against the control sweep of the base: 139 rows moved in
content, 40 of them the new probe cases (only in this sweep), 3 the probe
conversions, 96 uhdm2rtlil rows of 48 tests, every one a target row (the
47 converted tests and array_queries_multi_dim). No row of the surelog or
sv-tests stage moved; no row outside this pass's targets moved.

No independent verifier has run on this pass yet.

## Residues (cases under `cases/`, no LAW file)

- M1: `U/a01` (select Lhs) and `U/a02` (generate block) keep the base's
  arm; `U/a03` untyped unsized; `U/a04` real Lhs; `U/u03` a package
  parameter read through an import (golden round-trips too); `U/u07` a
  module parameter whose value is UINT (`'1`: golden copies the
  param_assign, the base's copy arm excludes UINT).
- M2: `Q/q04` implicit-net Lhs: golden's Rhs is the range's own bound object
  (no typespec to clone at), ours a copy at the same span, one key differs
  as on the base; `Q/q06` a parameter bound (golden INT); `Q/q08`, `R/q03`
  unpacked dimension (golden drops the element's cont_assign); `Q/q15` a
  named vector typedef; `Q/q16` a parameter dimension argument; `Q/q07`,
  `Q/q14` the base's own residues.
- M3: `V/v13`, `V/v14` a variable typed by a type parameter (golden adjusts
  at the default type, the law abstains);
  `K/k06` select Lhs; `K/k07` negative (golden an unlocated INT);
  `K/k08` generate block; `K/k10` a based initializer that is also read
  (golden's initializer is the object the read adjusted); `K/k11` byte
  (golden keeps the reference); `R/c01` package const through an import
  (one typespec key, as on the base).
- M4-M8 (2 rows each): not taken by this pass; cells `R/o01`, `R/i01` with
  the grid `T/*` (the base writes INT for `$clog2(N)-1` alone, t01, and for
  an `int` ternary, t04, but UINT for the `integer` ternary that picks a
  subtraction, i01, t03, t06), `R/e01`, `R/p01`, `R/l01`.
