# Pass 845 (implementer): where golden writes the constant an expression reduces to

Base: the master's scratch commit 1eda214c94 (pushed head 12047b6149 plus
passes 840 and 842 as verified). Rows: the 8 nested tests of uhdm2rtlil the
brief names. Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## 0. Step 0 (written before any source edit)

### 0.1 The rows on the base binary, both harness modes

Measured with the base binary (the build of the base's sources) on each
row's own command line (`cmds.txt` of the control sweep), golden from the
cache; uhdm-cmp, then the strict comparator; key distance = idlist23 keys
(type, name, line:col, parent type and name) only golden has / only ours has.
Exit status 0 for our binary, uhdm-dump and both comparators on every row.
The default and testflags modes give the same reading on every row.

| row | cmp | strict | keys g/o | first difference |
|---|---|---|---|---|
| slang_issues/issue_1759 | NE | NOT_EQUAL | 1 / 5 | elaborated port actual `.data('{default:'0})` (unpacked array of `logic [31:0]`): golden a constant `32'd0` UINT:0 size 32, no const type, at the pattern's span 12:16-12:29; ours keeps the assignment pattern |
| slang_issues/issue_1705 | NE | NOT_EQUAL | 2 / 2 | `localparam [7:0] res = f(8'h5a)`, `f` assigns a concatenation Lhs `{tmp1, tmp2}`: golden's elaborated param_assign Rhs is a parentless `struct_var` typed by `reg signed [2:0]`'s logic_typespec; ours the constant 8'b00101101 (slang's correct value) |
| sv_elab_issues/issue_196 | NE | NOT_EQUAL | 2 / 28 | `int'($ceil($ln(1.0*N) / $ln(1.0*F)))`: golden folds each `1.0*N` argument of `$ln` to a REAL constant inside the kept calls; then a generate-for whose body holds only `$info`: ours writes three gen_scope_arrays golden does not |
| sv_elab_issues/issue_38 | NE | NOT_EQUAL | 0 / 0 | `localparam integer NB = N == 1 ? 0 : $clog2(N)-1`: the elaborated param_assign constant golden INT:0 (const type 7), ours UINT:0 (9), and the range bounds that read NB |
| yosys_issues/issue_3618 | NE | NOT_EQUAL | 1 / 8 | `assign o = to_int(narrow(X))`: golden gives the inner func_call a ref_typespec and keeps the elaborated module's cont_assign the definition's; ours writes no typespec and an elaborated cont_assign folded to a constant |
| slang_issues/issue_1782 | NE | NOT_EQUAL | 36 / 18 | macro-written param_assigns (`int DIN_INT = '{4,4}`), selects of them, macro-written declarations' locations: many kinds |
| yosys_issues/issue_50 | NE | NOT_EQUAL | 45 / 91 | a `log2(...)` param_assign Rhs, then dozens of differences |
| sv_tests/parameter_range | NE | NOT_EQUAL | 1 / 3 | elaborated `assign nbits = $bits(p)` with `parameter p = 16'h1234`: golden a loc-less constant UINT:16 of size 32 (the Lhs width); ours keeps the sys_func_call. The ONLY difference of the row |

Slang v12.3 or Surelog v2.3: every one of these rows was first measured on
the v12.3/v2.3 matrix (the nested corpora were added by the gate coverage
correction); none is a row the pin move opened.

The two held-out cells of the master (lc842 y05, y06) are not equal on the
base in both views (CMP_FAIL); they stand on casts at continuous
assignments and on overrides of untyped parameters, which none of the rows
above needs (no row of mine reduces to either).

### 0.2 The exporter's functions that decide "this expression is written as its constant"

| function | file | site it serves | evaluates on |
|---|---|---|---|
| `reduceYesFold841` (+ `foldableOp841`, `firstChildSpans841`) | ModuleEmit.cpp (static) | elaborated port actual (inside `hcConstFolds809`), elaborated gate-array bound | UHDM's own `ExprEval::reduceExpr` over the UHDM tree |
| `hcConstFolds809` shift arm | ModuleEmit.cpp | elaborated port actual, a left shift | slang ConstantValue + a size table |
| the cast fold of `foldOne` (§ 664-era cast fold in gen scopes) | ModuleEmit.cpp:45036 | a gen scope's cont_assign `T'(const)` | `ExprEval::reduceExpr` |
| `ev487` / `ev489u` | ParamEmit.cpp | dependent parameter values | a re-implementation of the evaluator on slang expressions |
| `foldSigned9` (in the param_assign emission) | ParamEmit.cpp:34485 | the kind (INT/UINT) of a folded parameter value | a re-implementation of the evaluator's per-operator kind |
| the pattern-default fold (`'{0,1}` -> `2'd1`) | ParamEmit.cpp:34534 | a typed parameter's pattern value | slang ConstantValue |
| `srlgOperandsOf49` / § castReducesOperand842 | ParamEmit.cpp:58553 | operands of a reduced cont_assign | slang |
| § caConstVarFoldReducibleInit837 (`exprEvalUnreducible837`) | ModuleEmit.cpp:71271, EmitHelpers.h | a variable read at an elaborated cont_assign | slang + the evaluator's set |
| the `$bits` fold (`bitsKeep`, `localParamArg`) | ExprEmit.cpp:64515-64990 | every `$bits` call | slang + Surelog's compileBits rules |

Only `reduceYesFold841` and the gen-scope cast fold run UHDM's own
evaluator; every other one is a transcription of a part of it on slang's
expressions.

### 0.3 The regrouping by mechanism

| mechanism (Surelog step: a lead) | rows | nearest | after it |
|---|---|---|---|
| M1 `$bits` of a module parameter in an elaborated continuous assignment: writeCont_assign's reduce (UhdmWriter) folds the Rhs whole, sized at the Lhs (exporter: ExprEmit's `$bits` arm, `bitsKeep` for a Parameter argument) | parameter_range | parameter_range (1/3) | nothing (the only difference) |
| M2 the kind of an elaborated typed parameter's value whose Rhs is a conditional: the evaluator's vpiConditionOp arm hands back the selected operand, whose own arm gives the kind (exporter: ParamEmit's `foldSigned9`, a binary operation only) | issue_38 | issue_38 (0/0) | to be read |
| M3 an assignment pattern at an elaborated port actual: NetlistElaboration's high_conn calls `expandPatternAssignment` with the port's typespec (CompileHelper.cpp:5876, logic_typespec arm: a constant `<w>'d<v>` UINT, no const type, at the pattern's span) (exporter: no site; the param_assign's pattern fold of ParamEmit is the same step at another site) | issue_1759 | issue_1759 (1/5) | the weakly referenced order of the port's typespecs (pass 841's reading) |
| M4 a constant function whose body assigns a concatenation Lhs: golden's param_assign Rhs is a variable object | issue_1705 | | Surelog's function evaluator (not a target: section 6) |
| M5 a user call nested in another call | issue_3618 | | not taken |
| M6 arguments of a kept system call folded; a generate region that holds only an elaboration task | issue_196 | | the generate scopes are structure (pass 846's ground) |
| M7 many | issue_1782, issue_50 | | not taken |

Order taken: M1, M2, M3 (one row each, each the row's first difference).
None of M1 to M3 is served by `reduceYesFold841` as it stands: M1 is
Surelog's compileBits / writeCont_assign reduce of a system call, not an
operation; M2's value is built from slang's ConstantValue and its kind is
decided by `foldSigned9` (a second copy of the evaluator's per-operator
kind rule); M3 is `expandPatternAssignment`, a step of its own (the
evaluator's vpiAssignmentPatternOp arm does not reduce: ExprEval.cpp:6486
"Don't reduce these ops").

## 1. The refactor: the fold in the shared header, no byte changed

`foldableOp841`, `firstChildSpans841` and `reduceYesFold841` moved from
ModuleEmit.cpp (static) to src/EmitHelpers.h (inline), unchanged but for
one parameter: the file copy of a substituted parameter's span
(`cpFile125`, a static of ModuleEmit.cpp with twins in other sources) is
now a functor (`fileFrom`) the caller passes; both callers pass
`cpFile125`. No switch: it is not a behaviour.

Proof, before any new site: the base binary against the refactor's build,
every `dut.sv` under tests/probe and tools/probe of r11u/v11u 809, 837, 841
and 842 (1255 cells), parse view and `--elabuhdm`: 2508 databases byte
identical; one cell (tools/probe/v11u841repro/cases/C/c24_udp_array) exits
4 on both binaries in both views (slang-uhdm's "unsupported constructs:
gate primitive"), as on the base.

## 2. The laws

Every law is switched (`R11U845_OFF` drops the pass). With `R11U845_OFF=1`
the final binary writes the base's bytes on all 3204 cells of the probe
directories of the passes whose laws stand at the sites touched
(r11u/v11u 61, 95, 124, 133, 193, 200, 242, 422, 429, 475, 515, 522, 539,
643, 682, 809, 837, 841, 842 and this pass), both views: 6406 databases
byte identical, c24_udp_array exits 4 on both binaries as on the base.

### 2.1 § bitsParamElabFolds845 (ExprEmit.cpp, `R11U845_BITSPARAM_OFF`)

`$bits(p)` of a module parameter in an elaborated continuous assignment is
folded exactly as the base already folds `$bits` of a localparam there
(UhdmWriter's writeCont_assign reduce of the Rhs: a location-less constant
UINT:<width>, sized at the Lhs). The law is one clause added to the
existing `bitsKeep` test, so the rule "a parameter is folded as a
localparam" is written once and reaches every site the localparam fold
reaches.

| cell | base | final | golden |
|---|---|---|---|
| b01 `parameter p = 16'h1234`, b03 `[7:0]`, b04 `int`, b05 unsized, b07 Lhs 8 bits, b23 real, b24 typed and overridden | CMP_FAIL | STRICT_EQUAL both views | folds |
| b26 `{$bits(p), 1'b0}` (and tests/probe/r11u630repro/cases/P/p24_bits) | equal | equal (abstains: not the whole Rhs) | keeps the call inside the concatenation the reduce aborts on |
| b02 localparam, b08/b18 generate-if, b10 in an operation, b14 a process, b19 | equal | equal | |
| b22 a string parameter | equal | equal (abstains) | keeps the call |
| b21 a package parameter | not equal | unchanged (abstains) | keeps the call |
| b06 overridden, no declared type | not equal | unchanged (abstains) | the default's width 16 where slang gives the override's |
| b15 two instances, the second overridden untyped | gn 40 | gn 20 | u1 folds, u2 is b06 |
| b09/b17 generate-for, b13/b16 net declaration assignment, b20 port actual, b25 a select Lhs | not equal | unchanged | golden folds; the localparam forms (b16, b17) are not equal on the base either: sites the `$bits` fold does not reach for any argument (not this law's) |

### 2.2 § condArmValueKind845 (ParamEmit.cpp, `R11U845_CONDARMKIND_OFF`)

The kind (INT/UINT) of an elaborated parameter value whose initializer is a
conditional is the kind of the arm the condition selects: UHDM's
`ExprEval::reduceExpr` reduces the condition and hands back the selected
operand's reduction, so `foldSigned9` and the shift rule are asked of that
arm. Golden: t11 `integer NB = N == 1 ? 0 : $clog2(N)-1` INT:0, t17 the same
with `$clog2(N)` UINT:1, t15 (N = 1, the literal arm) UINT, t13 inside a
generate-for. The selected arm is found by `condSelectedArm845` (the
conditions slang folds).

Grid TK (header `localparam integer NB = <cond>` read in a range bound):
t02, t08, t12, t13, t15, t16, t17 equal on base and final; t11 converts; t01,
t04-t07, t09, t10, t14 move (gn 12 to 8 parse view, 25 to 21 elaborated) and
stay not equal on the range bound that reads NB (residue 4.2); t03 (`int
NB`) unchanged.

### 2.3 patDefaultElemFold845 (REJECTED at landing and cut from the pass: golden's fold of a default pattern at a port is a wrong value by IEEE 1800-2017 10.9.1, Surelog's fault, not copied; see tools/probe/v11u845repro/README.md section 14)

An elaborated port actual `'{default: v}` of an unpacked array port whose
element is `logic [w-1:0]` is the constant `<w>'d<v>`, UINT, no const type,
at the pattern's span, with v = 0 for a zero default and all ones for any
other (NetlistElaboration's high_conn hands expandPatternAssignment the
port's typespec, which is the element's logic_typespec; its logic arm sets
each bit to the default's value). It extends the base's packed-port fold at
the same site (p07, equal on the base). Golden: p01 `'0` 32'd0, p02 `'1`,
p03 `1`, p04 `5` all 32'd4294967295, p05 an 8-bit element 8'd0, p09 a
positional connection, p11 a parameter default. All convert, both views.
Abstains: p06 `int` and p12 `bit` elements (golden keeps the pattern),
p08 positional members (golden packs `'{1,2,3,4}` as 32'd16909060, a rule
not modelled), p10 (an instance in a generate-for: the elaborated actuals
fold, the cell stays not equal on the definition view's ref_module high
conn, a base difference).

### 2.4 Generality

| law | kinds of site golden shows | kinds reached | written once |
|---|---|---|---|
| bitsParamElabFolds845 | 6 (cont_assign, generate-if, process, generate-for, net declaration assignment, port actual, select Lhs counted with cont_assign) | the 3 the localparam fold reaches (cont_assign whole and in operations, generate-if, process); the other 3 are missing for localparams too | yes: one clause of the existing `$bits` keep test |
| condArmValueKind845 | 2 (the parameter's value, a read of it in a range bound) | 1 (the value, in a header, a body and a generate scope) | yes: one helper used by both kind rules of the param_assign site |
| patDefaultElemFold845 | 1 (an elaborated port actual; named and positional connections, generate instances) | 1 | yes: one arm beside the packed fold of the same site |

## 3. Neighbours

The base binary against the final, every cell of the directories above,
both views: every tests/probe cell byte identical; the cells that move are
tools/probe/r11u242repro/cases/T/t03, tools/probe/v11u242repro/cases/X/x21,
x25, x26 (package conditionals: gn 62 to 46, 142 to 110), v11u837
SG/bits_p (converts), v11u842 R/r01_integer_tern_sub (= t01, gn 12 to 8).
Every one moves toward golden; none holds an object neither golden nor the
base has (idlist23).

## 4. Residues

1. b06 `parameter p = 16'h1234` overridden by `#(.p(8'h12))`, `$bits(p)`:
   golden 16 (the default's width), slang 8.
2. t01 `localparam integer NB = N == 1 ? 0 : $clog2(N)-1` read in
   `[NB:0]`: golden's bound INT:0 at size 32; ours UINT. Following the
   conditional in `analyzeParamEnc` was measured: t01 then differs only in
   the size (32 against 64), and t03 (`int NB`, golden UINT with an
   int_typespec) leaves golden's bytes, so it was taken out.
3. p08 `'{1,2,3,4}` at an unpacked port: golden 32'd16909060.
4. b09, b13, b20, b25 (and the localparam b16, b17): sites the `$bits` fold
   does not reach.

Rows not converted: issue_38 (residue 2 is its only difference),
issue_1705 (section 5), issue_196 (generate regions that hold only `$info`,
structure), issue_3618, issue_1782, issue_50 (not taken).

## 5. Surelog bug candidate

issue_1705: `localparam [7:0] res = f(8'h5a)` with a constant function that
assigns a concatenation Lhs: golden's param_assign Rhs is a parentless
struct_var instead of the value (IEEE 1800-2017 13.4.3, 6.20.2: a parameter
is assigned the value of a constant expression; a constant function call is
one). Not a target.

## 6. Stages and the gate

Stages uhdm2rtlil and surelog on the final binary (one run for the three
laws): regressions=0 in both; uhdm2rtlil conversions=12 (the base's 8 plus
issue_1759 and parameter_range in both modes), surelog conversions=2 (the
base's ptest011.v). The run exited 1 only on the stale law index (the index
was regenerated after it).

Prediction for the gate, written before it: regressions=0 in every stage;
probe: the base's movers (1 CONVERSION of r10earl_repro, 5 CHANGE of
r11u585/v11u585, 253 fresh cases of r11u840/v11u840/r11u842/v11u842) plus
23 fresh cases of r11u845repro, no other row; uhdm2rtlil: the 12
conversions above; surelog: the 2 above; svtests: no regression, a
conversion only on a row that takes `$bits` of a module parameter in a
continuous assignment, a conditional parameter or a default pattern at an
unpacked port.

The first gate run (on a build without the whole-Rhs clause of § 2.1)
read REGRESSION r11u630repro/cases/P/p24_bits (`{$bits(A), 1'b0}`: golden
keeps the call, the law folded it) in its probe stage and was stopped
there. The clause "the call is the whole Rhs of the continuous assignment"
was added with the pair b01/b26; p24 and b26 are the base's bytes again,
the BP grid reads as before, the rows as before. The gate was then run
again on the new final binary.

Gate (final binary, stages probe surelog uhdm2rtlil svtests): exit 0.
probe regressions=0 conversions=1 changes=5 only-fresh=276 (the base's
movers and 23 cases of this pass); surelog regressions=0 conversions=2
(the base's); uhdm2rtlil regressions=0 conversions=12 (the base's 8,
issue_1759 and parameter_range in both modes); svtests regressions=0
conversions=0. As predicted.

Content scan against the control of the base (control/base842): 33 rows
moved: the 23 fresh cases; issue_1759 and parameter_range (both modes,
converted); issue_38 (both modes, the value kind of § 2.2, still not
equal on the range bound: residue 2); port_default_pattern_unpacked_array
(both modes: the elaborated actuals u0-u3 now golden's constants,
`'{default: 8'hA5}` 8'd255 included; the row stays not equal on the
definition view's high conn of the generate-for instance u3, the base's
difference p10 shows; key distance 4/16 to 5/1, the one more golden-only
key is that definition-view operation, which the base's elaborated
operation used to match by key); Earlgrey_f49474bc (both modes, a mover
of the base).

## 7. No independent verifier has run on this pass yet.
