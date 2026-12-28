# Pass 851 (implementer): a failure of the exporter on `first_match`, then five nested tests of uhdm2rtlil

Base: the scratch commit aa67f72339 (the pushed head 85795e2661 plus pass
847 as verified). Base binary: the build of exactly those sources.
Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

## Step 0: the rows on the base (written before any source edit)

Every row was run with the base binary on the `slang:` line of its
`cmds.txt` (control sweep of 85795e2661) from the test's directory, in
both modes (default; testflags = `--nobuiltin`), against the cached
golden; chain: uhdm-cmp, then the strict comparator. Object keys:
`idlist23` (kind, name, line:col, parent kind and name), multiset
difference. Every run: exit status 0. Both modes read the same.

| row | uhdm-cmp | strict | golden-only keys | ours-only keys | first difference |
|---|---|---|---|---|---|
| slang_issues/issue_329_double_backtick_in_macros | equal | STRICT_NOTEQUAL col | 6 | 6 | `parameter x_width` 12:23-12:30 (golden) against 12:25-12:32 (ours): the column of a name pasted from a pasted actual (`WIDTH_PARAM(``port``)`) |
| sv_tests/preproc_test_8 | equal | STRICT_NOTEQUAL endcol | 2 | 2 | `assign arm = `DEEPER;` where DEEPER is defined by the expansion of INCEPTION(7): golden constant 12:17-18, cont_assign ends 12:19 (the expanded text `(7)`); ours 12:16-17 and 12:17 |
| slang_issues/issue_1782_slang_fails_nested_token_paste_macro | NOT equal | stage 1 | 36 | 18 | `parameter int DIN_INT = '{4,4}` of an overridden module: golden keeps the default as an assignment-pattern operation, ours writes no Rhs (slang rejects the default: 10.9.1, 32 elements for `int`); behind it the lines of names declared by a macro whose expansion runs `DEF` (a `define inside an expansion): golden 22:49, ours 8:24 |
| sv_tests/isunknown_function | equal | STRICT_NOTEQUAL type | 0 | 16 | the elaborated param_assign's Rhs constant of `parameter [3:0] val0 = 4'b000x` read only as `assign u0 = $isunknown(val0)`: golden binds the parameter's located int_typespec 8:12-17, ours a fresh loc-less logic_typespec [3:0] (4 x (typespec, range, 2 bounds) = 16 ours-only keys) |
| sv_tests/unpacked-structures-members-default-value | equal | STRICT_NOTEQUAL type | 4 | 2 | `assign lo_o = p1.lo` with `struct { bit [3:0] lo = c; ...} p1`: golden's elaborated Rhs is the member default `c` folded (constant 4'h5 at 9:17), ours the hier_path `p1.lo` |

None of the five was moved by a pin: they are nested tests the gate
reads since the coverage correction (no earlier measurement).

### Minimal sources and the regrouping by mechanism

Cases under `tools/probe/r11u851repro/cases/`:

| mechanism | rows | minimal source | nearest row | after it |
|---|---|---|---|---|
| U. which reads of a parameter take its elaborated value's typespec away (the fold harvest of `paramCaFoldRead`): Surelog's `CompileHelper::setRange` rewrites the value constant's typespec only for a name UHDM's `ExprEval::reduceExpr` values; its sys_func_call arm values the argument of `$bits $size $high $low $left $right $clog2 $signed $unsigned` only (UHDM templates/ExprEval.cpp:6519-6990). Ours harvests every name inside a whole right side slang can fold, a `$isunknown` / `$countones` argument included. | isunknown_function | U/u01_isunk_x (u03 `4'b0000`, u04 `$countones`: the same) | isunknown_function (0/16) | nothing seen |
| M1. a `define written by a macro expansion (a macro body that defines a macro, or calls one that does): Surelog's preprocessor places the expanded text in its own output, ours (the pp166 model of Surelog's text) does not know the define, so the defined macro's tokens and the lines after it read slang's arithmetic | preproc_test_8; issue_1782 (behind P) | M/m01_def_in_expansion (preproc_test_8), M/m02_def_then_decl (issue_1782's net lines: golden 7:15, ours 3:15) | preproc_test_8 (2/2) | - |
| M2. a name pasted from an actual that is itself a pasted formal (`` `WIDTH_PARAM(``port``) ``): golden's column is the column in Surelog's expanded line (`parameter integer x_width`: 23), ours 2 further | issue_329 | M/m03_paste_arg | issue_329 (6/6) | - |
| P. an ill-formed default of an overridden parameter (`parameter int D = '{4,4}`, IEEE 1800-2017 10.9.1: a pattern for `int` needs 32 elements): slang reports it when the default is used and gives no bound expression when it is overridden; golden keeps the operation. Needs what slang does not give (a bound initializer). | issue_1782 | P/p01_int_param_pattern | - | M1 |
| S. a member default folded through a struct variable's member (`p1.lo` reduced to the default of `lo`): golden's reduce of a hier_path to a member's default expression | unpacked-structures-members-default-value | S/s01_member_default | (4/2) | - |

Pass 836's ground C (an escaped identifier `\inst_``NAME`, Surelog does
not substitute the formal) is NOT the ground of issue_329, preproc_test_8
or issue_1782: none of them has an escaped identifier; their names are
substituted alike by both tools, only the columns (329, 8) and the lines
(1782) differ.

Order by rows: U (1 row, the nearest), M1 (1 row, and a part of 1782),
M2 (1 row), S (1 row), P (not a target).

The failure first (the brief's first task), below.

## The failure: `first_match` and the other constructs Surelog leaves unsupported

Our binary on `a |-> first_match(##[1:2] b)` (tools/probe/v11u847repro/cases/D/w12_fm,
w45_fmseq): exit 3, `vector::_M_range_check: __n (which is 1) >= this->size() (which is 1)`.

Cause (gdb, `catch throw`): `UHDM::DetectSequenceInst::enterOperation`
(UHDM templates/UhdmLint.cpp, the lint that uhdm_main runs before the
save as Surelog does) reads `object->Operands()->at(1)` of every
implication operation (`|->`, `|=>`). `UhdmExporter::emitAssertionExpr`
(src/ModuleEmit.cpp) has no arm for slang's `FirstMatch`, `StrongWeak`,
`Conditional` and `Case` assertion kinds, nor for a parenthesized match
with a repetition: it returned no object, the Binary arm pushed only the
left operand, and the implication had one operand. The vector is UHDM's
(not patched); the function that fills it is emitAssertionExpr, and the
fix stands there: every kind returns an object.

What golden writes (the specification): Surelog's compileExpression has
no arm for these nodes either and falls back to an `unsupported_expr`
(CompileExpression.cpp:4807-4832: `UH0700 Unsupported expression`, value
`STRING:<the source line>`, located at the node it stopped on: the
construct's keyword token `first_match`, `strong`, `weak`, `if`, `case`),
parented at the expression's parent. Its log carries that `ERR:UH0700`
for every such cell; the database is written and is the specification of
the object (the gate's probe stage takes a golden with a database).

Grid F (first_match: a ranged delay, a concatenation, `[*n]`, `[->n]`,
`[=n]`, `throughout`, `within`, `intersect`, `and`, `or`, a named
sequence, match items, a parenthesized match, `|=>`, the left side of an
implication, a concatenation's operand, inside parentheses; in a
property, a sequence declaration with and without its own clock, assert,
assume, cover property, cover sequence, `disable iff`, inline, a
generate block), grid N (the same shapes without `first_match`), grid K
(`strong`, `weak`, property `if`/`else`, `if` alone, `case`, `strong` as
an `and` operand, a match with `[*2]` over a name and over a sequence).
Both views, 59 cells.

| | base | pass |
|---|---|---|
| runs that end without a database | 44 (22 cells x 2 views: F f01, f02, f04-f15, f17, f21, f25; K k01-k05, k09) | **0** |
| cells STRICT_EQUAL | 26 x 2 | 49 x 2 |
| F/f13, f14 (match items inside first_match), K/k05 | no database | CMP_FAIL, the same residue as their twins without first_match / repetition (N/n13, n14, K/k07: a property's local variable `x`, another mechanism) |
| K/k09 `(b ##1 c, x = d)[*2]` | no database | CMP_FAIL: golden wraps the sequence in an operation of no operator type (abstention of § seqMatchRepDropped851) |
| F/f26 (generate block) | CMP_FAIL | unchanged: the base lists no property_decl in a generate scope (another mechanism) |
| N cells | as base | bytes unchanged |

Objects neither golden nor the base has (idlist23 keys, per cell, both
views): 0 in every cell where the base wrote a database. In the 22 cells
where the base wrote none, the keys above golden's are
`assert_stmt '' ^module_inst ''`, `assume '' ^module_inst ''` and
`property_decl 'q1' ^module_inst ''` (golden `^module_inst 'work@top'`):
the base writes exactly these on every twin without the keyword (N/n01:
STRICT_EQUAL, the same keys), the known parent of a property_decl that
no comparator reads (named in the brief, not a target).

### § assertKeywordUnsupported851 (`R11U851_ASSERTUNSUP_OFF`; emitAssertionExpr's default arm, src/ModuleEmit.cpp)

A sequence or property expression of kind FirstMatch, StrongWeak,
Conditional or Case is an `unsupported_expr`: spans its keyword token
(found through plain parentheses: F/f25 golden 3:27-3:38 inside `(...)`),
value `STRING:` + the line of the compiled file at the object's line
(the readLine rule of § sysCallTypeArgLineText825v, in the static helper
srlgCompiledLine851), parent the expression's parent. Equal cases:
tests/probe/r11u851repro/cases/F, K, N/n02.

### § seqMatchRepDropped851 (`R11U851_SEQMATCHREP_OFF`; emitAssertionExpr's SequenceWithMatch arm)

`(seq, x = e)[*n]` drops the repetition with the match items (the rule of
§ seqMatchItemsDropped404, which abstained on a repetition): golden K/k05
equals golden K/k07 but for the `[*2]`'s span. Abstention K/k09.

## § sysCallArgNotValued851 (`R11U851_SYSARGNOREAD_OFF`; paramCaFoldRead's whole-fold harvest, src/ParamEmit.cpp) — mechanism U

The step of Surelog: `CompileHelper::setRange` (through `getValue`)
rewrites an elaborated parameter's value typespec to a loc-less
`logic_typespec` for every name UHDM's `ExprEval::reduceExpr` values when
it reduces a continuous assignment's right side. Its sys_func_call arm
values the arguments of `$bits $size $high $low $left $right $clog2
$signed $unsigned` only (templates/ExprEval.cpp:6519-6990, the set of
exprEvalUnreducible837); any other system call is left as it is. The
exporter's function that decides the read is paramCaFoldRead (one
predicate every elaborated parameter typespec site reads through
readFold9 / caReadFold9 in patchParamTypespecs); its whole-fold harvest
read every name inside a right side slang can fold, a `$isunknown` /
`$countones` argument included. The law: in that harvest a system call
outside the set reads nothing.

Grid V and U (both views, 25 cells): golden keeps the LOCATED declaration
typespec for `$countones`, `$isunknown`, `$onehot`, `$onehot0`,
`$countbits`, a select argument, `$clog2($countones(P))`,
`$countones(P) & 4'd1`, a ranged untyped, typed, untyped sized-literal
parameter, a localparam, a child instantiated twice; the loc-less bare
one for `$clog2`, `$bits`, `$signed`, and when P is also read whole
(V/v16). Right on the base 8 x 2, right after 21 x 2 (v01, v03, v04, v05,
v09, v10, v12, v14, v17, v18, v19, u01, u03, u04 converted; v07 nearer,
CMP_FAIL on another difference), right before and wrong after 0. Not
reached: V/v15 (a generate scope: the select-only harvest), v06 and v20
(CMP_FAIL on other differences, typespec unchanged and right), U/u02
(golden's bit-select of an x literal: `1'b72`, a constant-text matter).
Row: sv_tests/isunknown_function STRICT_EQUAL in both modes.

## § ppDefineInExpansion851 (`R11U851_PPDEFEXP_OFF`; the pp166 model's define table, src/UhdmExporter.cpp) — mechanism M1

A `define written by a macro's expansion is registered in the model of
Surelog's preprocessed text: read from the model's rebuilt text of the
expansion (actuals substituted), with the expansion's file and line.
Before, the model skipped every define located in a macro buffer and a
later use fell back to slang's arithmetic.

Grid M (both views): m01, m05 (a function-like define), m06 (used twice),
m07 (redefining a file define), m08 (used inside another macro), m09 (a
nested call writes it), m10 (an operand) convert to STRICT_EQUAL; m04 (no
actual substituted) and m11 (the define written in the file) equal on
both, bytes unchanged for m11; m12 (used in a generate-for) nearer
(46 to 18 dump lines; left: the size of a folded constant in the
iterations, pass 843's ground); m02 (issue_1782's lines) and m03
(issue_329) unchanged: other mechanisms. Row: sv_tests/preproc_test_8
STRICT_EQUAL in both modes.

## Neighbours

Every gate case with an assertion, a nested define, or a system call of
the unreduced set (1000 cases, both views), base against the pass, bytes:
one case moved, tests/probe/r11u143verify/cases/p139_ca/ca15_countones_param
(`assign a = $countones(P)`), STRICT_NOTEQUAL to STRICT_EQUAL in both
views (law U). Every other case byte-identical.

## Rows left, and why

| row | after this pass | mechanism | minimal source |
|---|---|---|---|
| slang_issues/issue_329 | unchanged (6/6) | M2: the column of a name pasted from an actual that is itself a pasted formal; golden's column is the column in Surelog's expanded line. Not pass 836's ground C (no escaped identifier). Left for a pass on the pp166 model's paste handling. | M/m03_paste_arg |
| slang_issues/issue_1782 | unchanged (36/18) | P: an ill-formed default `parameter int D = '{4,4}` of an overridden parameter; slang gives no bound initializer (IEEE 1800-2017 10.9.1: an assignment pattern for `int` needs 32 elements; slang reports it when the default is used), golden keeps the operation. Needs what slang does not give: not a target. Behind it M3: the line of a declaration that follows, in a multi-line macro body, a call of a macro that expands to directives (golden 7:15, ours 3:15) | P/p01_int_param_pattern, M/m02_def_then_decl |
| sv_tests/unpacked-structures-members-default-value | unchanged (4/2) | S: Surelog's reduce of a continuous assignment's right side values `p1.lo` as the member's default (ExprEval decodeHierPath, member->Default_value(), templates/ExprEval.cpp:3572-3796) and clones the cont_assign with that constant (golden s01 4'h5 at the default's place, s03 a literal default, s04 `p1.lo + 4'd1` folded to INT:6, s07 even with `lo` written in an always_comb) where the member has a default and the struct is anonymous (s02 no default, s06 a typedef'd struct, s05 a procedural read: not folded). It is the constant an expression reduces to, its size and its text (passes 843/845's ground): passed on with the grid | S/s01-s07 |

## The gate (stages probe, surelog, uhdm2rtlil, svtests; exit 0)

| stage | result |
|---|---|
| probe | regressions=0; the 43 cases of this pass EQUAL; CONVERSION r11u143verify/cases/p139_ca/ca15_countones_param (§ sysCallArgNotValued851). Seven more conversions and three changes read with our bytes unchanged against the base binary (checked on l14, h29_pkg_type, w9b): rows of the committed baseline that the base already moved, not this pass |
| surelog | regressions=0 conversions=0 |
| uhdm2rtlil | regressions=0; CONVERSION sv_tests/isunknown_function and sv_tests/preproc_test_8 (both modes). issue_1283, issue_1725, issue_5533_h0/h1 convert too: STRICT_EQUAL on the base binary already (baseline lag) |
| svtests | regressions=0 conversions=0 changes=0 |

No run of this pass's binary died by a signal or an exception in the
gate. No independent verifier has run on this pass yet.

## Surelog bugs seen

None decided from the LRM in this pass. U/u02: golden's elaborated
`val0[0]` of `4'b000x` is a constant `1'b72` (BIN:72): a select of an x
bit gives the text `72`; recorded, a constant-text matter.
