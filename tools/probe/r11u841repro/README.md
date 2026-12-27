# Pass 841 (implementer): nested uhdm2rtlil rows, an actual folded or kept, spans of the preprocessor, single rows

Base: 36eb8d1b07 (the head a583cb4679 of
`dev/slang-v12.3-surelog-v2.3-uhdm-v2.3-uhdm2rtlil-v0.71.5` plus pass 837 as
delivered). Pins slang v12.3, Surelog/UHDM v2.3. Direction in every diff:
LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Step 0: the rows on the base binary

22 tests, both modes (`default`, `testflags` = `--nobuiltin`), the base
binary on each row's own command line in this tree, against the row's cached
golden. Columns: our exit status, uhdm-cmp, the strict comparator, the
object-key distance (keys golden only / ours only; key = kind, name, parent
kind and name, from idlist23). Both modes read the same on every row.

| row | rc | cmp | strict | keys | first difference |
|---|---|---|---|---|---|
| slang_issues/issue_1759 | 0 | NE | NOT_EQUAL | 1/5 | elab port HighConn `'{default:'0}`: golden constant 32'd0 (size 32), ours the pattern |
| slang_issues/issue_896 | 0 | NE | NOT_EQUAL | 0/8 | elab port HighConn `a1 & (2**USED_A - 1)`: golden folds the operand to INT:3 size 64 at the span of `2**USED_A`, ours the operation |
| sv_elab_issues/issue_196 | 0 | NE | NOT_EQUAL | 2/28 | elab param_assign `int'($ceil($ln(1.0*N)/...))`: golden folds the `$ln` arguments `1.0*N` to REAL constants; ours keeps them; then generate scopes |
| sv_elab_issues/issue_70 | 0 | NE | NOT_EQUAL | 3/1 | gate array `xor X[N-1:0]`: definition view golden keeps `N-1`, ours a constant 7; elab view the left bound INT:7 at `N` |
| sv_elab_issues/issue_191 r26 | 0 | NE | NOT_EQUAL | 6/2 | interface-array actual `ns_con[NorthIdx]`: def view golden index ref_obj, ours a constant decompiled `NorthIdx`; elab golden UINT:0 size 32 with an int_typespec, ours 64-bit text |
| sv_elab_issues/issue_259 | 0 | NE | NOT_EQUAL | 6/2 | the same as r26 |
| yosys_issues/issue_50 | 0 | NE | NOT_EQUAL | 35/81 | a `log2(...)` param_assign Rhs (function call) folded; many further differences |
| slang_issues/issue_329 | 0 | EQ | STRICT_NOTEQUAL col | 0/0 | a parameter named by a `` `` ``-pasted macro: column 23 against 25 |
| slang_issues/issue_1283 | 0 | EQ | STRICT_NOTEQUAL col | 2/2 | `$rose(a) \|-> ##[1:5] b` in a property: the operation's column 22 against 23 |
| sv_tests/preproc_test_8 | 0 | EQ | STRICT_NOTEQUAL endcol | 0/0 | `` `DEEPER `` defined inside a macro body: the cont_assign / constant span |
| yosys_issues/issue_5533 h0 | 0 | EQ | STRICT_NOTEQUAL name | 1/3 | an exported imported typedef: golden `misc_types::yn_t`, ours `yn_t` |
| yosys_issues/issue_5533 h1 | 0 | EQ | STRICT_NOTEQUAL name | 1/3 | the same |
| slang_issues/issue_1725 | 0 | EQ | STRICT_NOTEQUAL depth | 4/0 | `@(intf.cb iff intf.cb.ready)`: golden's hier_path of the clocking member |
| slang_issues/issue_995 | 0 | NE | NOT_EQUAL | 7/0 | a typedef in a `begin` block: golden lists the struct_typespec under the begin |
| slang_issues/issue_2029 | 4 | NE | NOT_EQUAL | 13/0 | `matches` (rc 4: unsupported): golden's operation tree, ours none |
| slang_issues/issue_1782 | 0 | NE | NOT_EQUAL | 22/4 | a param_assign Rhs of nested token pastes |
| slang_issues/issue_1705 | 0 | NE | NOT_EQUAL | 2/2 | a function with a concatenation Lhs in a localparam: golden a struct_var, ours a constant |
| sv_elab_issues/issue_78 | 0 | NE | NOT_EQUAL | 1/2 | `(width_gp)'(...)`: the cast's typespec int_typespec at the parameter, ours integer_typespec |
| yosys_issues/issue_4151 h0 | 0 | NE | NOT_EQUAL | 2/2 | an implicit net of a `bit` port: golden logic_typespec, ours bit_typespec |
| slang_issues/issue_2057 | 0 | NE | NOT_EQUAL | 5/7 | the ref_typespec of a property formal: ours an Actual golden does not write |
| slang_issues/issue_565 | 0 | NE | NOT_EQUAL | 15/32 | a module array's ports: HighConn ref_objs golden does not write |
| yosys_issues/issue_3773 v2 | 0 | NE | NOT_EQUAL | 0/1 | a function-call argument operation: ours a ref_typespec golden does not write |

The reading equals pass 837's on every row (issue_50 35/81, issue_1782 22/4,
issue_565 15/32 and issue_4151 2/2 are the new distances).

## Step 0: the regrouping by mechanism

**E1, the elaborated actual is compiled with Reduce::Yes (issue_896,
issue_1759; 2 rows).** Surelog's NetlistElaboration::elabSignal /
high_conn arm (`compileExpression(parent_comp, fC, Expression, ...,
Reduce::Yes, nullptr, parent)`, NetlistElaboration.cpp:1632) folds every
sub-operation whose operands reduce to constants; the constant is the
evaluator's (`ExprEval::reduceExpr`, its per-operator kind and size), placed
at its first operand's span. The exporter's one function for this site is
`UhdmExporter::hcConstFolds809` (ModuleEmit.cpp), which pass 809 wrote for
the left shift only and whose README names `P + 1` and `4'd8 >> P` as
residues. Minimal source: `m u(.a(x & (2**P - 1)))` (cases/HC). issue_1759's
`'{default:'0}` is the same call on an assignment pattern
(compileAssignmentPattern under Reduce::Yes: the element's value sized to
the element type), a second producer.

**E2, the index of an interface-array element actual (issue_191 r26,
issue_259; 2 rows).** `ns_con[NorthIdx]`, NorthIdx a localparam. The
exporter builds the index from the source TEXT in both views
(ModuleEmit.cpp, the def-view interface-port branch and the elaborated
`ifaceElemIndexRange` branch): `UINT:NorthIdx`. Golden: the definition view
keeps the compiled index (a ref_obj `work@top.u_router.NorthIdx`), the
elaborated view the parameter's value UINT:0 of vpiSize 32 with a
ref_typespec (named by the bit_select) onto a fresh loc-less int_typespec.
Minimal source: cases/IX.

**E3, a gate array's range (issue_70; 1 row).** `xor X[N-1:0] (...)`:
definition view golden keeps `N-1` (operation over ref_obj N), ours the
folded 7; elaborated view golden INT:7 at the span of `N`.

**E4, a parameter Rhs folded or kept (issue_196, issue_50, issue_1705,
issue_1782; 4 rows).** Arguments of `$ln` folded inside a kept call; a
function call folded; a function with a concatenation Lhs; nested token
pastes. Each also holds further differences (generate scopes in issue_196,
dozens in issue_50).

**E5, spans of the preprocessor (issue_329, preproc_test_8, issue_1283;
3 rows).** The column of a macro-pasted identifier, of a nested `define`
body, of a property's `|->`.

**E6, single rows (10 rows):** issue_5533 h0 and h1 (an exported imported
typedef's name), issue_1725 (clocking member hier_path), issue_995 (a
typedef in a begin block), issue_2029 (`matches`, unsupported in our
exporter), issue_78 (a width cast's typespec: pass 840's ground is the same
typespec of a width cast), issue_4151 (`bit` against `logic` of an implicit
net), issue_2057 (a property formal's ref_typespec), issue_565 (a module
array's HighConn), issue_3773 (a function-call argument's ref_typespec).

| mechanism | rows | nearest row (keys) | after it in those rows |
|---|---|---|---|
| E1 elaborated actual Reduce::Yes | 2 | issue_896 (0/8) | issue_1759: the weakly referenced order of the port's typespecs |
| E2 interface-array element index | 2 | issue_259 (6/2) | - |
| E3 gate array range | 1 | issue_70 (3/1) | - |
| E5 preprocessor spans | 3 | issue_329 (0/0) | - |
| E6 single rows | 10 | issue_3773 (0/1) | - |
| E4 parameter Rhs fold | 4 | issue_1705 (2/2) | generate scopes, many |

Order taken: E1 (one shared function, many sites), E2 (two rows, one
function), then E3 and the nearest single rows.

## The laws

Four laws, each written once at the function its sites go through, each
switched (`R11U841_OFF` turns all four off), each clause in `CLAUSES` with
its minimal golden pair or its named abstention. With every switch set the
binary writes the base's bytes on every grid cell (142 cells and 4 switches
plus the pass switch, both views: all SAME).

**§ hcReducibleOpFolds841** (ModuleEmit.cpp, `hcConstFolds809`, switch
`R11U841_HCOPFOLD_OFF`; cases tests/probe/r11u841repro/cases/HC). Surelog
compiles an elaborated port actual under Reduce::Yes
(NetlistElaboration.cpp:1632). Each parameter reference reads as its value.
The outermost operation whose operands all reduce is folded by UHDM's
`ExprEval::reduceExpr`, which gives each operator its kind and size. The
fresh constant takes the span of the expression's first child: the left
operand with its parentheses, or a unary operator's token. A conditional
returns its selected operand itself. The law builds the same tree (a
parameter's value as its param_assign constant, at the reference's span),
runs the same evaluator and writes its result. It abstains where the base
stays: a selected arm that is the value of a typed parameter (golden's copy
carries a typespec, h40), and a package parameter, whose constant is 64 bits
on the base where golden's is 32 (h38: the fold is right but for the size,
the case is a residue). Pass 809's left-shift arm is kept as it was (h44).
Its residues b01 `P + 1`, b06 `4'd8 >> P` and c07 now read STRICT_EQUAL, as
do pass 814's p25 and the v11u809 s08/s36 (tools/probe, not gated).

**§ ifaceElemIdxParam841** (ModuleEmit.cpp, the interface-port bit-select
of both views, switch `R11U841_IFIDXPARAM_OFF`; cases IX). The index of an
interface-array element actual that names a parameter. In the definition
view it is a ref_obj named through the port's path. In the elaborated view
it is the parameter's value, UINT of vpiSize 32. A parameter declared `int`
adds a ref_typespec (named by the bit-select) onto a fresh, unplaced, signed
int_typespec. The law abstains for an overridden parameter (golden's value
is 64 bits, x10), a sized parameter (golden INT of the declared width, x09)
and an index that is an operation (x05).

**§ gateArrBoundReduce841** (ModuleEmit.cpp, the gate-array range, switch
`R11U841_GATEARRBOUND_OFF`; cases GA). A gate array's bound written over a
parameter. The definition view keeps the written expression, its references
named through the array. The elaborated view gives a bare reference the
parameter's value (UINT, 32 bits, at its span; an `int` parameter adds
§ ifaceElemIdxParam841's typespec) and folds an operation the way
§ hcReducibleOpFolds841 does. A literal bound stays the base's constant. The
law abstains for an overridden parameter (the base's constant matches golden
there, g11) and a sized one (g12, residue).

**§ mergedPortImplicitIsLogic841** (TypeEmit.cpp, makeTypespec, switch
`R11U841_PORTIMPLLOGIC_OFF`; cases NP). Take a non-ANSI port declared with
no data type (`output o;`, `output [3:0] o;`) and re-declared two-state in
the body (`bit o;`). The port's typespec is a logic_typespec at the port
declaration. Only the body variable is bit. A port declaration that names
`bit` stays bit (p12, ANSI p11). A four-state or integer-atom body was
already logic (p02, p03, p05).

## Grid

142 cells (71 cases, parse and `--elabuhdm` views; uhdm-cmp, then the strict
comparator, against golden; every exit status 0 on both binaries and on
uhdm-dump):

| | cells |
|---|---|
| right on the base | 20 |
| right after | 130 |
| wrong after | 12 (6 residue cases under tools/probe, both views) |
| right on the base, wrong after | 0 |
| holding an object neither golden nor the base holds (idlist23) | 0 |

Every case that is STRICT_EQUAL in both views after the change is under
tests/probe/r11u841repro with its LAW file. The residues stay under
tools/probe/r11u841repro/cases.

## Neighbours

Each neighbour pass's probe directories were byte-compared against the base
binary, in both views (passes 809, 814, 804, 311, 518, 526, 662, 309, 402,
176, 171, 146, 303 and 531 for the ModuleEmit laws: 2454 cases; passes 180,
277, 627, 155, 547, 558, 836, 9, 137 and 648 for the TypeEmit law: 1551
cases). No case under tests/probe moved. Eleven cases under tools/probe
moved, all toward golden: r11u809 R/b01, b06, c07, v11u809 R/s08, s36,
r11u814 P/p25, v11u311 VP/vp08, VT/vt07 and v11u303 VT/vt11 are now
STRICT_EQUAL, while r11u311 GI/g30 and v11u518 ve/param_idx are closer.

## The rows after

| row | before | after |
|---|---|---|
| slang_issues/issue_896 | NOT_EQUAL 0/8 | STRICT_EQUAL, both modes |
| sv_elab_issues/issue_70 | NOT_EQUAL 3/1 | STRICT_EQUAL, both modes |
| sv_elab_issues/issue_191 r26 | NOT_EQUAL 6/2 | STRICT_EQUAL, both modes |
| sv_elab_issues/issue_259 | NOT_EQUAL 6/2 | STRICT_EQUAL, both modes |
| yosys_issues/issue_4151 h0 | NOT_EQUAL 2/2 | STRICT_EQUAL, both modes |
| the other 17 | as in step 0 | unchanged |

issue_78 (the typespec of a width cast `(width_gp)'(...)`) is pass 840's
ground and was not taken. issue_1759's `'{default:'0}` actual is the same
Reduce::Yes call on an assignment pattern: a second producer
(compileAssignmentPattern), not taken.

## Prediction for the gate

Conversions of this pass: the five rows above in both modes, 10
uhdm2rtlil rows, and the new probe cases of r11u841repro. The base carries
pass 837 as delivered, so its movers also appear and are not this pass's
(pass 837's README). Predicted regressions: 0. The other suite rows a law
can reach are elaborated port actuals, gate arrays over a parameter and
non-ANSI ports re-declared `bit`. In the surelog and sv-tests stages they
may move content (the scan names them) without leaving EQUAL.

The pre-gate stages on the final binary (`surelog uhdm2rtlil`) read
regressions=0. The surelog stage had 0 conversions. The uhdm2rtlil stage had
42 conversions. Ten of them are this pass's rows above. The other 32 are the
base's (pass 837 as delivered): issue_179, cast_op, isunbounded_function,
rtoi_function, typedef_test_8/9/14, array_queries_multi_dim and
define_expansion_1/2/3/10/14/15/16/17, both modes. The base binary and the
final binary write the same bytes on each of those rows (checked on
array_queries_multi_dim, define_expansion_1/10/17, cast_op and
typedef_test_8). The gate's prediction is therefore regressions=0, the same 42
uhdm2rtlil conversions, the probe stage's new cases of r11u841repro (and
r11u837repro's) and no sv-tests conversion.

No independent verifier ran in this pass. The master assigns one.

## The gate

One gate on the final binary: stages `probe surelog uhdm2rtlil svtests`, exit
status 0.

- **probe:** regressions=0, conversions=8, changes=1, only-fresh=110. The 8
  conversions and 1 change are pass 837's, as predicted. The 110 new cases
  are 43 of r11u837repro and 67 of r11u841repro, all EQUAL.
- **surelog:** regressions=0, conversions=0.
- **uhdm2rtlil:** regressions=0, conversions=42. These are exactly the 42
  read before the gate: 10 of this pass and 32 of the base.
- **sv-tests:** regressions=0, conversions=0.

The content scan compared the gate against the control of base 838 and found
167 moved databases. Most are the 110 new probe cases, the probe cases of
pass 837 and the 42 converted rows. Two more moved without changing status:

- **isunknown_function (both modes):** a base mover. The base binary writes
  the same bytes as the final one.
- **Tnoc (surelog stage, both modes; sv-tests tnoc):** this pass moved it,
  and it is still NOT_EQUAL. The final binary has 406 fewer golden-only
  object keys than the base (751682 against 752088). The ours-only keys are
  unchanged at 337441, and no object is new.
