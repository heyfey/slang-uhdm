# Pass 837 (implementer): nested uhdm2rtlil rows, types, calls kept or folded, strict fields

Base: the head of `dev/slang-v12.3-surelog-v2.3-uhdm-v2.3-uhdm2rtlil-v0.71.5`
with every pass up to 830 (pins slang v12.3, Surelog/UHDM v2.3). Direction in
every diff: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Step 0: the rows on the base binary

44 tests, both modes (`default`, `testflags`), the base binary run on each
row's own command line in this tree, compared with the row's golden. Columns:
our exit status, uhdm-cmp, the strict comparator's verdict, the object-key
distance (keys only golden has / keys only ours has; key = kind, name, parent
kind and name). Both modes read the same on every row (column "testflags").

| head | row | default | testflags |
|---|---|---|---|
| 4 | sv_tests/22.5.1--define_expansion_1 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=7/4 | same |
| 4 | sv_tests/22.5.1--define_expansion_10 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_14 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_15 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_16 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_17 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_2 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 4 | sv_tests/22.5.1--define_expansion_3 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/2 | same |
| 6 | sv_tests/cast_op | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL type] keys=0/3 | same |
| 6 | sv_tests/isunbounded_function | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL type] keys=0/6 | same |
| 6 | sv_tests/isunknown_function | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL type] keys=0/28 | same |
| 6 | sv_tests/rtoi_function | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL type] keys=1/4 | same |
| 6 | sv_tests/unpacked-structures-members-default-value | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL type] keys=4/2 | same |
| 7 | slang_issues/issue_1759_compat_vcs_allow_default_0_in | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=1/5 | same |
| 7 | slang_issues/issue_896_width_port_trunc_not_flagging_for | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=0/8 | same |
| 7 | sv_elab_issues/issue_196_unroll_limit_exhausted_on_constant_function | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=2/28 | same |
| 7 | yosys_issues/issue_50_bram_initialization | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=35/81 | same |
| 9 | sv_tests/typedef_test_14 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=3/1 | same |
| 9 | sv_tests/typedef_test_8 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=3/1 | same |
| 9 | sv_tests/typedef_test_9 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/1 | same |
| 10 | slang_issues/issue_1283_slang_analysis_multiclocked_property_doesn_t | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL col] keys=2/2 | same |
| 10 | slang_issues/issue_329_double_backtick_in_macros | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL col] keys=0/0 | same |
| 11 | yosys_issues/issue_5533_read_verilog_doesn_t_support_imports_h0 | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL name] keys=1/3 | same |
| 11 | yosys_issues/issue_5533_read_verilog_doesn_t_support_imports_h1 | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL name] keys=1/3 | same |
| 13 | slang_issues/issue_1883_unexpected_error_when_connecting_packed_struct | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=2/4 | same |
| 13 | sv_tests/parameter_range | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=1/3 | same |
| 15 | sv_elab_issues/issue_191_release_builds_fail_test_regress_sv_r26 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=6/2 | same |
| 15 | sv_elab_issues/issue_259_abort_in_variables_cc_123 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=6/2 | same |
| 16 | slang_issues/issue_1725_clocking_event_control_rejects_iff_condition | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL depth] keys=4/0 | same |
| 17 | sv_tests/preproc_test_8 | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL endcol] keys=0/0 | same |
| 18 | sv_tests/debug-directives | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=0/1 | same |
| 19 | yosys_issues/issue_5010_opt_mem_pass_is_not_respecting_tc | rc=0 cmp=EQ strict=[STRICT_NOTEQUAL line] keys=0/0 | same |
| 22 | slang_issues/issue_995_struct_when_translating_stuct_expression_and | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=7/0 | same |
| 23 | sv_elab_issues/issue_179_support_implication_operator_in_always_block | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=6/0 | same |
| 28 | sv_elab_issues/issue_78_width_cast_of_expression_not_propagating_v0 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=1/2 | same |
| 29 | slang_issues/issue_1126_request_for_sign_compare_and_useless_v1 | rc=4 cmp=NE strict=[NOT_EQUAL stage1] keys=8/1 | same |
| 30 | yosys_issues/issue_4151_yosys_optimization_alters_circuit_functionality_h0 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=2/2 | same |
| 34 | slang_issues/issue_2029_conditional_operator_with_matches_is_constant | rc=4 cmp=NE strict=[NOT_EQUAL stage1] keys=13/0 | same |
| 35 | slang_issues/issue_1782_slang_fails_nested_token_paste_macro | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=26/4 | same |
| 36 | sv_elab_issues/issue_70_feature_unimplemented_xor_x_n_1 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=3/1 | same |
| 40 | slang_issues/issue_1705_concatenation_lhs_assignment_loses_signedness_fl | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=2/2 | same |
| 41 | slang_issues/issue_2057_instance_passed_as_an_argument_to | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=5/7 | same |
| 43 | slang_issues/issue_565_errors_with_module_range_specification_and | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=15/32 | same |
| 45 | yosys_issues/issue_3773_yosys_synthesis_breaks_cpu_functionality_v2 | rc=0 cmp=NE strict=[NOT_EQUAL stage1] keys=0/1 | same |

rc=4 is "unsupported constructs encountered" with a database written
(issue_2029: a `matches` conditional; issue_1126: a `$bits(...)'(...)` cast).

## Step 0: the regrouping by mechanism

Each first difference reduced to a minimal source (the grid cases below hold
them; `M<k>` names the mechanism).

**M1, the typespec of an untyped parameter (head 4, 8 rows).** Minimal source
`cases/PT/p01`: `module sink #(parameter Q = 102) ...; sink #(.Q("B")) u ...`.
Golden types Q from its DECLARED default (int_typespec at the declaration,
both views, and the elaborated param_assign's STRING constant points at that
int_typespec); ours a bare string_typespec, because `makeParamTs`
(ParamEmit.cpp) reads the bound initializer, which for an overridden
parameter is the OVERRIDE. The reverse (`p03`: default "A", override 5)
shows the same rule at a second site: the elaborated cont_assign's folded
copy of Q gets its typespec from the end-of-write drain
(ModuleEmit.cpp, `pendingParamCloneTs`), whose own shortcut `implicitMP`
mints an int_typespec for every untyped module parameter without asking
`makeParamTs` (golden: the string_typespec). Surelog: the implicit type is
the declaration's (CompileHelper::compileParameterDeclaration types an
untyped parameter from its default's constant kind; the override value only
replaces the Rhs). After it in the 8 rows: the port `vpiHighConn` ref_objs of
a macro-expanded instance (head 5's ground, another pass).

**M2, the elaborated cont_assign of a whole-Rhs system call ExprEval does
not reduce (head 6: rtoi_function, isunbounded_function, isunknown_function;
3 rows).** Minimal: `assign o = $rtoi(21.37);`. UhdmWriter::writeCont_assign
(UhdmWriter.cpp:2254-2295, the `simplified == false` arm) runs reduceExpr on
the Rhs and clones the cell only when that returns a constant (or the Rhs
holds an unsized constant). ExprEval has no arm for `$rtoi`,
`$isunbounded`, `$isunknown`: golden's elaborated module lists the
DEFINITION's cell. Ours: `containsOperation` (EmitHelpers.h) calls every
`$`-call an operation, so a fresh elaborated cell with slang's folded value.

**M3, the elaborated cont_assign of a whole-Rhs variable read (heads 6, 23:
cast_op, unpacked-structures-members-default-value, issue_179; 3 rows).**
Minimal: `integer c = 0; assign o = c;` (golden folds to the initial value,
fresh cell) against `int a = int'(2.1*3.7); assign o = a;` (golden keeps the
definition's cell: the initializer is not one ExprEval reduces) and a struct
member default `p1.lo` (golden folds to the member's default). Ours:
`constVarRhs` (ModuleEmit.cpp emitContAssigns) folds what slang evaluates.

**M4, `$bits` fold of a type or a parameter (heads 9, 13: typedef_test_8, 9,
14, parameter_range, issue_1883; 5 rows).** `$bits(myalias)` of a `$unit`
typedef of a typedef: golden keeps the call in the definition (its typespec
the resolved logic_typespec), ours folds; `$bits(p)` of an untyped parameter
in a cont_assign: golden's elaborated cell folds (UINT:16), ours shares the
call; `$bits(pkg::st_t)` in an instance-array range: golden folds, ours keeps
the call.

**M5, fold-or-keep of a port connection / parameter argument (heads 7, 15,
36; 7 rows):** issue_1759 (`'{default:'0}` actual of an unpacked port: golden
a constant 32'd0, ours the pattern), issue_896 (`2**USED_A - 1` in an actual:
golden a constant 3 under the `&`), issue_196 (`$ln(1.0*N)` argument),
issue_50 (a `log2(...)` param_assign Rhs), issue_70 (gate-array range `N-1`:
golden keeps the operation), issue_191_r26 / issue_259 (`ns_con[NorthIdx]`
interface-array actual: golden keeps the ref_obj index, ours a constant).
These stand under ports and instances (the other passes' ground) except the
parameter / gate-range sites.

**M6, preprocessor and attribute spans (strict, heads 10, 17, 19; 4 rows):**
issue_329 (a `` `` ``-pasted parameter name: column), preproc_test_8 (a
nested `` `define `` body: column), issue_5010 (`(* keep=1 *)` before an
instance: golden's module_inst starts on the line after the attribute),
issue_1283 (a property's `|->` operation column). debug-directives (head 18)
is a `__FILE__` string: the path of the checkout, harness noise.

**M7, single rows:** issue_5533 h0/h1 (an exported imported typedef: golden
names it `misc_types::yn_t`), issue_1725 (a clocking-block member read
`intf.cb.ready`), issue_995 (a typedef in a `begin` block), issue_2029
(`matches`: unsupported), issue_1782 (a param_assign operation of nested
token pastes), issue_1705 (a function with a concatenation Lhs folded into a
localparam), issue_1126 (`$bits(x)'(...)` cast typespec), issue_78
(`(width_gp)'(...)` cast typespec), issue_4151 (`bit` vs `logic` typespec of
an implicit declaration), issue_2057 (assertion objects under the elaborated
module), issue_565 (a port range of a module array), issue_3773 (a
ref_typespec under an operation).

| mechanism | rows | nearest row (key distance) | after it in those rows |
|---|---|---|---|
| M1 untyped param typespec | 8 | define_expansion_2 (5/2) | port HighConn ref_objs (head 5) |
| M4 `$bits` fold | 5 | parameter_range (1/3) | - |
| M5 port actual / param arg fold | 7 | issue_70 (3/1) | ports (other passes) |
| M2 sys call kept | 3 | rtoi_function (1/4) | - |
| M3 variable read fold | 3 | cast_op (0/3) | - |
| M6 spans | 4 (+1 path noise) | issue_329 (0/0) | - |
| M7 single rows | 14 | issue_3773 (0/1) | - |

Order taken: M1 (8 rows, one rule), then M2 and M3 (one function each, the
writer's reduce of a whole Rhs), then M4.

## The laws

Four laws, each at one shared function, each with a switch; `R11U837_OFF`
drops the pass. With every switch off (and with `R11U837_OFF`) the binary
writes the base's bytes on all 56 grid cells in both views (224 runs,
byte-identical). Grids: `cases/PT`, `cases/SC`, `cases/CV`, `cases/BA`
(equal cells under `tests/probe/r11u837repro/cases/`, residues under
`tools/probe/r11u837repro/cases/`), each run in the default view and in
`-elabuhdm` / `--elabuhdm`. The clauses and their cases are in `CLAUSES`.

### § untypedParamTsFromDefault837 (`R11U837_PARAMTSDEFAULT_OFF`)

Sites: `declaredDefaultIsString837` (EmitHelpers.h), read by `makeParamTs`
(ParamEmit.cpp, the untyped string-literal decision) and by the
`pendingParamCloneTs` drain (ModuleEmit.cpp, its `implicitMP` int shortcut).
Rule: an untyped parameter with a written default is typed from that
default's kind (string literal, read through parentheses, gives
string_typespec; anything else int_typespec). An override replaces only the
value. Surelog: CompileHelper::compileParameterDeclaration types the
parameter when it compiles the declaration; the override reaches only the
param_assign Rhs. Grid PT: p01, p03, p06, p07, p08, p09, p13 go from CMP_FAIL
to STRICT_EQUAL in both views. p02, p04, p05, p11, p14, p15, p16 were equal
and stay equal. Residues: p10 (an override by a localparam string; the
elaborated copy keeps the localparam's value) and p12 (a macro-written
override; the instance port HighConn ref_objs, head 5).

### § caSysCallUnreducedShares837 (`R11U837_SYSUNRED_OFF`)

Sites: `sysCallUnreduced837` / `exprEvalUnreducible837` (EmitHelpers.h), read
by emitContAssigns (ModuleEmit.cpp: the sysFold block, the implicit net's
computed test, and shareCell301's plain-Lhs operation term). Rule: in the
elaborated module, a cont_assign whose whole Rhs is a `$` system call that
holds a call ExprEval::reduceExpr does not implement (anything but $bits
$size $high $low $left $right $clog2 $signed $unsigned, ExprEval.cpp
6519-6990), or an explicit cast of a floating operand (the vpiCastOp arm's
get_value fails on a REAL, ExprEval.cpp:6160), shares the definition's cell.
UhdmWriter::writeCont_assign (UhdmWriter.cpp:2254-2295) clones only when the
reduce gives a constant. Abstains when the Rhs holds an unsized literal
(DetectUnsizedConstant clones it: s07). Grid SC: s01, s03, s04, s09, s11,
s12, s13, s14, s15 go to STRICT_EQUAL in both views. s02 and s16 (reduced
calls) were equal and stay equal. Residues: s05 (select Lhs), s06 (net
declaration assignment, elab view), s07, s08 (generate), s10 (interface).

### § caConstVarFoldReducibleInit837 (`R11U837_CONSTVAR_OFF`)

Site: the constVarRhs block of emitContAssigns (ModuleEmit.cpp), with
`exprEvalUnreducible837`. Rule: a whole-Rhs read of a variable with an
initializer folds to the initializer's value in the elaborated cell whether
or not the variable is written procedurally. The base's "only if never
written" guard (never measured on a pair) is removed. It keeps the shared
cell when the initializer is not one ExprEval reduces (same predicate as
above). Grid CV: v02, v03, v04, v05, v08, v11, v12 go to STRICT_EQUAL in
both views. v01, v06, v07 were equal and stay equal. Residues: v09
(`$rtoi(2.5)` initializer: moved toward golden, the elaborated variable's
vpiExpr is missing), v10 (`int'(9)`: the fold's size 32 against 64 and its
location), v13 (a read in a generate), v14 (a real variable: name).

### § bitsAliasOfAliasKeeps837 (`R11U837_BITSALIAS_OFF`)

Sites: `bitsArgAliasOfAlias837` (ExprEmit.cpp), read by `srlgBitsFoldArg`
(the DataType arm, definition view only) and by the `$bits` fold (the
elaborated cont_assign / net declaration Rhs fold is loc-less). Rule:
`$bits(t)` of a TYPE argument naming a typedef whose target, read through
its array dimensions, is another typedef's name is not sized by the
definition compile. Golden keeps the call in the definition view, and the
elaborated cell is the reduce's own loc-less constant. A one-level typedef
(a01), a package typedef named directly (a07), a vector of a built-in type
(a10) and a variable of the chained type (a08) fold as before. A type
parameter (slang's TypeAlias too) is not a typedef: the law abstains and
pass 53's type parameter laws decide (r11u57 e3_shadow57, r11v53 x1, x9,
x10, x11, x15; a first gate run caught these six regressing, the abstention
restores their bytes). Grid BA: a02,
a04, a05, a09 go to STRICT_EQUAL in both views. Residues: a03 (a chain
declared inside the module: the typedef's own span and vpiTypedefAlias) and
a06 (`typedef t0 [3:0] t`: golden a packed_array_typespec, ours a
bit_typespec). Both are moved toward golden (gn 33 to 11, 101 to 79).

### Neighbours

The probe cases of the laws at the touched sites (passes 9, 27, 53, 95, 131,
160, 164, 301, 428, 515, 557, 582, 604, 643, 645, 651, 682: 1048 cases, both
views) were compared byte for byte, base against the patched binary. Two
cases moved: r11u428 SC/sc08 (`$countones(4'b1011)`: STRICT_NOTEQUAL type /
CMP_FAIL to STRICT_EQUAL) and SC/sc13 (`$onehot`, `$isunknown`: strict-equal
before and after, gn 43 to 0). Both move toward golden.

## Results on the rows

Tests converted (STRICT_EQUAL in both modes, from NOT_EQUAL or
STRICT_NOTEQUAL): sv_elab_issues/issue_179 (M3), sv_tests/cast_op (M3),
sv_tests/isunbounded_function (M2), sv_tests/rtoi_function (M2),
sv_tests/typedef_test_8, typedef_test_9, typedef_test_14 (M4): 7 tests, 14
rows. Moved toward golden: the 8 define_expansion rows (keys 5/2 to 3/0; the
rest is the macro instance port HighConn, head 5) and isunknown_function
(keys 0/28 to 0/16; the rest is the elaborated typespec of `parameter [3:0]
val0 = 4'b000x`). Every other row is unchanged. No grid cell holds an object
that neither golden nor the base holds (idlist23 keys, all cells).

Left as residues (not taken): M5 (port and parameter-argument folds, the
ports passes' ground), M6 (preprocessor spans), M7 single rows,
unpacked-structures-members-default-value (a struct member default read),
parameter_range and issue_1883 (`$bits` of a parameter and of a package
struct in a range).

Prediction before the gate: conversions in the uhdm2rtlil stage are the 7
tests above (14 rows). The probe stage gains the new cases and r11u428
SC/sc08. Possible further conversions in the surelog and sv-tests stages
are rows with a whole-Rhs `$rtoi`/`$countones`/`$isunknown`-style call, a
read of a procedurally written initialised variable, or `$bits` of a typedef
chain. Regressions: 0.

No independent verifier has run on this pass yet.
