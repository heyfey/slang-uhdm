# r11u564repro — the type operator `type(...)` that Surelog v1.92 compiles

Implementer pass 564 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. No independent verifier has run on this pass yet (the
verify-pass of slot C follows it).

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Surelog `3b93f35f06` "Compile the type operator type(expr) (#4267)" made
v1.92 compile `type(expr)` where a data type stands. Two rows carry it, both
new to us on this matrix: the Surelog test `TypeOperator` and the uhdm2rtlil
test `lrm_type_operator` (the same source), both modes, baseline
`CMP_NOTEQUAL decompile:`. What does v1.92 write for each form, and what do
we write?

## The first divergences (pristine binary)

`TypeOperator` mixes three forms:

* `var type(a) t;` — golden types `t` (net in the definition, variable in the
  elaborated view) with a `logic_typespec` at the port `a`'s own type span
  `logic [5:0]` (4:18-4:29) with its range; ours wrote a range-less
  `logic_typespec` at the operator's span 6:7-6:14 (the 1-bit fallback v1.88
  had).
* `localparam type ST = type(s);` — golden's type_parameter and `ST sv;`
  point at a `logic_typespec` at `s`'s type span (4:39-4:57, signed, range
  [3:0]); ours at 7:24-7:31, range-less (the first divergence uhdm-cmp
  reports).
* `if (type(a) == type(logic [5:0]))` (an if-generate) — golden's
  gen_if_else condition is a `constant` `UINT:1`, size 1, decompile `1`,
  spanning 13:7-13:35; ours an `operation` vpiEqOp over the two operators.

## The laws

### § typeOpNameTakesDeclTs564 — switch `R11U564_TYPEOPNAME_OFF`

Source: `CompileHelper::compileTypespec`, case `paType_reference`
(third_party/Surelog/src/DesignCompile/CompileType.cpp:2287-2313, new in
3b93f35f06): the operand compiles to a `ref_obj`, and
`CompileHelper::getObject` answers the name. In the elaborated view the
instance answers with its net (not a typespec), so the loop falls back to the
definition (ctx nullptr); there getObject takes the component's port, else
its signal of that name (CompileExpression.cpp:270-282), and compiles that
declaration's type node again (:286-291).

Rule: a declaration written `type(<name>)` (a variable, a net, a type
parameter's default) whose name is a port, net or variable of the same module
takes a FRESH typespec built from the named declaration's own type syntax:
its kind, span and ranges, unparented, one object per use and per view (the
weaklyReferenced tail of golden lists one per view). Implemented at the head
of `makeTypespec` (src/TypeEmit.cpp) as `makeTypespec(<named declaration>)`;
the definition-view net of a non-ANSI header keeps that typespec too (law
224's TypeReference clause in `defNetOmitsTypespec224`, src/ModuleEmit.cpp,
stands aside for it).

Abstains: an operand that is not a bare name; a name that is not a module
port, net or variable (a parameter, a typedef); a declaration outside the
module body (generate block, subroutine); an operator written outside the
declaration's own module (an override `#(.T(type(e)))` written in the
parent names the parent's `e`: case a33 puts a same-named net in the child,
and the law must not bind it).

### § typeOpVarNoSign564 — switch `R11U564_TYPEOPSIGN_OFF`

Rule: a variable declared with a type operator carries no `vpiSigned`,
whatever the type's signing: Surelog reads a variable's vpiSigned off the
declaration's own signing syntax (the rule `namedTy9` in `makeVar` already
applies to a typedef name), and `type(...)` has none. Golden `int_var t`
(a04, `int x; var type(x) t;`) and `logic_var t` (a19, over a `logic signed`
port) carry no vpiSigned where ours wrote `vpiSigned:1`. It moves the
residues a10 and a20 one field toward golden as well.

### § typeOpDataTypeIsInner564 — switch `R11U564_TYPEOPDT_OFF`

Source: the same case's `else` arm (CompileType.cpp:2351-2353): an operand
that is not an Expression goes straight to `compileTypespec`; v1.92's
`compileParameterDeclaration` (CompileHelper.cpp:3829-3842) and
`collectParams_` (DesignElaboration.cpp:2742-2761) unwrap
`parameter type T = type(...)` to it.

Rule: `type(<data type>)` (a data type written in place, not a name) is the
inner data type's typespec, spanned at the inner type, as if written without
the operator: for a variable or net (a28, and the non-ANSI definition net
a30), a body localparam type (a29), a header parameter's default (a15, via
`makeTypeParamDefaultTs`) and an override actual (a34).

### § typeOpEqualityFolds564 — switch `R11U564_TYPEOPEQ_OFF`

Source: `CompileHelper::foldTypeEquality` (CompileExpression.cpp:7856-7902),
called from `compileExpression` for every Expression / Constant_expression
node (:1935-1942).

Rule: `type(x) ==|=== type(y)` folds to a constant, true when the two
typespecs have the same UHDM kind (logic vs bit vs each integer atom), the
same signing and the same width (:7883-7893); `!=|!==` the negation. The
constant is `UINT:1`/`UINT:0`, decompile `1`/`0`, size 1, vpiConstType 9,
spanning the left operand's start to the right one's end, parented at the
holder (:7894-7901). Surelog's grammar takes `type(...)` as an operand only in
an if-generate condition (a procedural `if`, a continuous assignment, a
`case` and a cast are syntax errors on v1.92: a22 a25 a16 a13), so the law
sits at the if-generate condition site of `emitDefGenStmts`, which emits
from syntax; each operand is resolved with slang as a type in the module
body. Operand kinds are mapped from slang's resolved type: a scalar or
packed array of `logic`/`reg` is logic, of `bit` is bit, a predefined
integer type is its atom; anything else abstains, as does a name operand that
is not a top-level port, net or variable of the module.

Only the condition of an if-generate written directly in the module body
folds. The same condition in an else-if link (a37), inside a
`generate ... endgenerate` region (a38) or under a generate block (a21) is
kept by golden as an `operation` over two `unsupported_expr` operands (those
arms are compiled by compileGenStmt, which never reaches the fold); the law
abstains there (residues, see below).

## Supersedes

§ typeRefExprIsTextRef401 (src/ExprEmit.cpp) writes a type operator used as
an operand as an unbound `ref_obj` named by its text; it remains the
behaviour wherever the fold abstains (it described the v1.88 rejection, and
v1.92 still rejects every procedural form). Law 224's `TypeReference →
namedTypeNet` clause (src/ModuleEmit.cpp, the v1.88 untyped net) remains for
every operand the two typing laws above abstain on.

## The grid

`drivers/grid.sh <binary> <workdir>` runs every case (tests/probe cases and
the residues here) through scripts/converge.sh and both comparators.

| case | form | pristine | pass 564 |
|---|---|---|---|
| a01_portvar | `var type(a) t` over an ANSI port | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a02_localvar | `var type(x) t` over a body variable | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a03_typedefvar | `var type(x) t` over `nib_t x` | CMP_FAIL | CMP_FAIL |
| a04_intvar | `var type(x) t` over `int x` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a05_lparam | `localparam type ST = type(s)`, `ST sv` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a06_geneq | gen-if `type(a) == type(logic [5:0])`, true | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a07_genneq_false | gen-if `!=`, false | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a08_geneq_mismatch | gen-if logic vs bit, false | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a09_nonansi | `var type(a) t` over a non-ANSI port | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a10_paramval | `var type(P) t` over a parameter | CMP_FAIL | CMP_FAIL |
| a11_exprop | `var type(a+b) t` over logic ports | CMP_FAIL | CMP_FAIL |
| a12_typedefname | `var type(nib_t) t` | CMP_EQ STRICT_NOTEQUAL | CMP_EQ STRICT_NOTEQUAL |
| a13_cast | cast `type(a)'(b)` | SURELOG_FAIL | SURELOG_FAIL |
| a14_alwaysvar | `automatic type(a) t` without `var` | SLANG_FAIL | SLANG_FAIL |
| a15_paramtype_default | header `parameter type T = type(logic [3:0])` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a16_case | `case (type(a))` | SURELOG_FAIL | SURELOG_FAIL |
| a17_twoinst | `var type(a) t` in two instances | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a18_lparam_var | localparam type and `var type(a)` together | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a19_signedvar | `var type(s) t` over a signed port | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a20_intexpr | `var type(a+b) t` over int variables | CMP_FAIL | CMP_FAIL |
| a21_shadowgen | gen-if fold under a generate block | CMP_FAIL | CMP_FAIL |
| a22_procif | procedural `if (type(a) === type(...))` | SURELOG_FAIL | SURELOG_FAIL |
| a23_intcmp | gen-if `type(a) == type(int)`, int port | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a24_signcmp | gen-if `!==`, signed vs unsigned | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a25_assigncmp | `assign w = type(a) == type(...)` | SURELOG_FAIL | SURELOG_FAIL |
| a26_twoname | gen-if `type(a) == type(b)` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a27_bitcmp | gen-if bit vs bit, no else | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a28_vardatatype | `var type(logic [3:0]) t` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a29_lparamdatatype | `localparam type T = type(logic [3:0])` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a30_nonansi_dt | `var type(logic [3:0]) t`, non-ANSI header | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a31_nonansi_local | `var type(x) t`, non-ANSI header | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a32_ovr_pos | override `#(type(d))` (guard) | CMP_EQ STRICT_NOTEQUAL | CMP_EQ STRICT_NOTEQUAL |
| a33_ovr_named_samename | override `.T(type(e2))`, child has `e2` (guard) | CMP_FAIL | CMP_FAIL |
| a34_ovr_dt | override `.T(type(logic [5:0]))` | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a35_paramwidth | `var type(a) t` over `[W-1:0]`, two instances | CMP_FAIL | CMP_FAIL |
| a36_typedefparam | gen-if over a parameter-sized port | CMP_FAIL | CMP_EQ STRICT_EQUAL |
| a37_elseif | gen-if fold in an else-if link | CMP_FAIL | CMP_FAIL |
| a38_region | gen-if fold inside `generate ... endgenerate` | CMP_FAIL | CMP_FAIL |

Cases that read EQUAL on the pass binary live in
`tests/probe/r11u564repro/cases/A/` with a `LAW` file; `a32_ovr_pos`
(STRICT_NOTEQUAL on both binaries, a `fullname` difference of the override
copy that is not this pass's) is there as the guard that the name law
abstains on an override. The residues and the forms Surelog or slang rejects
stay in `cases/A/` here.

## Out of scope

* Surelog v1.92 rejects (syntax error, no database): the cast
  `type(a)'(b)` (a13), `case (type(a))` (a16), a procedural
  `if (type(a) === type(...))` (a22), `assign w = type(a) == type(...)`
  (a25); sv-tests `chapter-6/6.23--type_op_compare.sv` stays SLANG_ONLY.
* slang rejects `automatic type(a) t;` without `var` (a14).

## Residues (first differing object, golden first)

* a03 — `nib_t x; var type(x) t;` (a typedef-typed declaration): golden's
  typespec of t is a copy of the typedef's `logic_typespec (nib_t)` carrying
  `vpiTypedefAlias -> ref_typespec (nib_t)`; ours is the typedef's shared
  object (the same as pristine). uhdm-cmp: `ref_typespec: (nib_t)`.
* a10 — `parameter P = 3; var type(P) t;`: golden's operand reduces to a
  constant (CompileType.cpp:2316-2338): no typespec on the definition net,
  `int_var t` with an `int_typespec` at the operator's span in the
  elaborated view; ours types the net and writes a `logic_var`.
  uhdm-cmp: `decompile:` (the net's ref_typespec).
* a11, a20 — `var type(a+b) t;` over logic / int variables: golden writes no
  typespec at all (the operand is an operation, neither arm of the case
  fires) and a `logic_var`; ours a typespec. (VarType, over reals with
  initialisers, folds to a real constant in golden and is already EQUAL.)
* a12 — `var type(nib_t) t;` (a typedef name): STRICT_NOTEQUAL `type` on
  both binaries, untouched.
* a21, a37, a38 — `type(a) == type(...)` as the condition of an if-generate
  under a generate block (a21), of an else-if link (a37) or inside a
  `generate ... endgenerate` region (a38): golden keeps the `operation`
  vpiEqOp with two `unsupported_expr` operands (vpiValue the source line's
  text); ours the operation with no operands. The fold abstains; untouched.
* a35 — `var type(a) t;` over a parameter-sized port `[W-1:0]` in two
  instances: golden's elaborated typespec is the definition's compile, its
  range left unreduced (`operation W-1` with an unbound `ref_obj W`); ours
  the instance's reduced constant. Pristine was further (the 1-bit
  fallback).
* a33 — an override `#(.T(type(e2)))`: CMP_FAIL on both binaries at a
  `constant` of the child's `assign q = '0` (not this pass's ground); the
  case is the guard that the name law abstains (our database is identical
  to pristine's).

## Movers

Predicted before the gate, from a scan of every corpus source for `type(`
(through scripts/fence.py): the type operator is written in the Surelog
tests TypeOperator and VarType, the uhdm2rtlil test lrm_type_operator, and
sv-tests chapter-6 6.23--type_op.sv and 6.23--type_op_compare.sv; no probe
case of an earlier pass writes it (only comments do).

* CONVERSION surelog TypeOperator default and testflags, uhdm2rtlil
  lrm_type_operator default and testflags (measured beforehand through
  verify_golden.py --filter: all four CMP_EQUAL, strict equal).
* VarType (`var type(a+b) c` over reals) and 6.23--type_op.sv (the same
  shape): no law fires (an operation operand; a `real_var` has no signing),
  database unchanged.
* 6.23--type_op_compare.sv: SLANG_ONLY (Surelog rejects it); our database
  changes (§ typeOpDataTypeIsInner564 types its header default
  `type(logic[11:0])`), the status cannot move.
* The probe cases of this pass (new rows), nothing else.

## Switch-off identity

With `R11U564_OFF=1` the pass binary writes, byte for byte, the pristine
binary's database on every case of this pass (41 sources: the 23 cases under
tests/probe/r11u564repro, 14 of the 15 here (slang rejects a14), TypeOperator,
VarType and the two sv-tests 6.23 sources): 0 differ. With each switch alone on
TypeOperator: `R11U564_TYPEOPNAME_OFF` and `R11U564_TYPEOPEQ_OFF` each break
the row's equality, `R11U564_TYPEOPSIGN_OFF` and `R11U564_TYPEOPDT_OFF` leave
it equal (the test has no signed `type(...)` variable and no data-type
operand; their cases are a04 a19 and a15 a28 a29 a30 a34).

## Gate

Full gate (`tests/sweep.sh`, all five stages, cached goldens) on the pass
binary:

    probe       regressions=0 conversions=0 changes=0 only-fresh=23 (this pass's cases, all EQUAL but a32 STRICT_NOTEQUAL)
    surelog     regressions=0 conversions=2 changes=0
                CONVERSION TypeOperator default   CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION TypeOperator testflags CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=2 changes=0
                CONVERSION lrm_type_operator default   CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION lrm_type_operator testflags CMP_NOTEQUAL -> CMP_EQUAL
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Observed movers = predicted movers: the four target rows, and the 23 new
probe rows. The gate exited 1 for one reason only: tests/LAWS.md had been
generated before the last README edit, and the law index reads the
switches a README names (`law index STALE`). Regenerated, `law_index.py
--check` reads current and the probe stage rerun alone exits 0; the data
stages are unaffected by the index. No independent verifier has run.
