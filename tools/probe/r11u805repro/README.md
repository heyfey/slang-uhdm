# Pass 805 (r11u805repro): four new uhdm2rtlil v0.71.5 tests

Implementer's record. Direction everywhere: LHS, `<`, `-`, golden = Surelog
v2.3; RHS, `>`, `+` = ours.

## Step 0 (written before any source edit)

Measured on the base binary (the build of 57f2a4245c) against the cached
goldens of the harness, both modes of the uhdm2rtlil stage (default:
`--single-unit`; testflags: `--single-unit --nobuiltin`). Dump line counts
after the checkout path in `file:` is normalised (golden / ours). Every
target was also run through Surelog v1.96 and the release exporter (slang
v12.2) to say what moved: all four tests are new in uhdm2rtlil v0.71.5 and
none was equal on the released matrix either (release exporter against
Surelog v1.96: uhdm-cmp NOT_EQUAL on all four).

| Test | Mode | Verdict | -golden / +ours | Surelog v1.96 vs v2.3 golden |
|---|---|---|---|---|
| func_struct_member_select_write | default, testflags | CMP NOT_EQUAL | 40 / 32 | identical |
| param_real_distinct_instances | default, testflags | CMP NOT_EQUAL | 24 / 50 | identical |
| shift_fold_port_actual | default, testflags | CMP NOT_EQUAL | 68 / 67 | one size (64 in v1.96, 9 in v2.3) |
| shift_selfdet_concat | default, testflags | CMP NOT_EQUAL | 72 / 96 | 98 lines: v2.3 moved it |

1. **func_struct_member_select_write.** First difference: the struct
   typespec `rec_t`'s members in the definition view. Golden's member `a`
   holds vpiExpr (default and actual value) = the bit_select `v[0]` of
   `f_bit`'s body (`ret.a[3] = v[0];`), member `b` the part_select `v[7:0]`
   of `f_pos`'s body (`ret.b[k*8 +: 8] = v[7:0];`, the last continuous
   assignment's call that reaches a member write). Ours: both members bare.
   Shape: a function called as the rhs of a continuous assignment whose
   body is `rec_t ret; ret = r; ret.<m>[<sel>] = <rhs>; return ret;`.
   Nearest law: § memberActualLeak (TaskFuncEmit.cpp, with the 633 and 666
   extensions in ExprEmit.cpp): it stamps only a LHS that is a member access
   of a named variable and only in the LEADING run of such assignments, so
   the leading `ret = r;` ends the run and a select of the member is not a
   member access. Neither slang v12.3 nor Surelog v2.3 moved it (Surelog
   v1.96 writes the same bytes): a boundary of the older law.
2. **param_real_distinct_instances.** First difference: the elaborated
   `K = int'(GAIN * 4.0)` param_assign of `u1`/`u2`. Golden's Rhs is the
   cast operation (opType 67) whose ONE operand is a REAL constant 13.0
   (13.6 for u2) located at `GAIN` (8:27-8:31), with the cast typespec
   being the localparam's `int` (8:14); ours keeps the operand as the
   unfolded `GAIN * 4.0` operation (8:27-8:37) and types the cast with the
   cast's own `int` (8:22). Shape: a real parameter override folded inside
   a cast of a localparam initializer. Nearest laws: § elabWholeRealParamInt582
   / § ovRealParamValue582 (ParamEmit.cpp; a real parameter's own value) do
   not reach an operand of an operation. Surelog v1.96 writes the same: new
   test, not moved by either pin.
3. **shift_fold_port_actual.** First difference: the elaborated port
   high_conn of `lowmask u(e[P:0] | (p ? 1'b1 << P : 1'b0), o)` inside
   `rnd #(.P(8))`: golden folds `P` to a constant (8, typed with the
   parameter's int) in `e[P:0]` and `1'b1 << P` to a 9-bit constant 256;
   ours keeps ref_obj P and the shift operation. Shape: a parameter
   reference inside an operation of a port actual of a parameterised
   instance. Nearest law: § portConnParamFoldAtActual152 and
   § hpSelPortConnFoldChain284 (port-actual folds of a whole actual).
   Surelog v2.3 changed the fold's size (64 in v1.96 to 9).
4. **shift_selfdet_concat.** First difference: the definition view of
   `mid`: golden has the vpiRefModule `sink u` with its two ports, ours
   lacks the ref_module. Then the elaborated view: golden folds
   `{1'b1 << P, 1'b0}` to a 2-bit constant 00 in the port actual and in the
   continuous assignments (self-determined shift, Surelog v2.3). Surelog
   v2.3 moved it (98 dump lines between v1.96 and v2.3 goldens).

Order of work as the brief sets it: 1, 2, 3, 4; stop after three laws.

## Verdict

Three laws, two targets converted in both modes
(func_struct_member_select_write, param_real_distinct_instances: uhdm-cmp
equal, STRICT_EQUAL, no object key above golden's and the base's count).
shift_fold_port_actual and shift_selfdet_concat are not taken (three laws
reached); their decode so far is under "Not taken" below. No independent
verifier has run yet.

## Laws

### § memberSelectLeaks805 (R11U805_SELLEAK_OFF)

Site: `buildMemberActualLeak` (src/TaskFuncEmit.cpp) and the stamp at the
continuous-assignment evaluation site of § memberActualLeak
(src/ExprEmit.cpp). Surelog: `ExprEval::setValueInInstance`
(UHDM templates/ExprEval.cpp:7961-7968, :8429-8438) decodes a hier_path LHS
with `decodeHierPath(..., ReturnType::MEMBER)`; `r.a[1:0]` is a hier_path
whose last element is a select of `a`, which still resolves to the
typespec_member, so the reduced rhs is stored as the member's
Actual_value. The base stamped only a plain member access.

| Clause | Kind | Evidence |
|---|---|---|
| LHS a select (bit, part, indexed, chained) of a member access of a named variable | B | s02_part (stamps) / s10_var_part (`r[1:0] = ...`: no stamp) |
| a bare-formal rhs under a select LHS ends the run | A | s24_part_formal_rhs (golden stamps the formal's part-select ACTUAL `x[1:0]`; § memberLeakFormalIsActual666 does not reach that actual form, as its member twin s27 shows on the base) |

Coverage (cells where golden stamps through a select): s02 s03 s04 s05 s07
s08 s14 s15 s16 s17 s18 s25 s26 and the target: all reproduced; s24 not
(abstention).

### § wholeFormalAsgKeepsLeakRun805 (R11U805_WHOLEFORMAL_OFF)

Site: `buildMemberActualLeak` (src/TaskFuncEmit.cpp). Surelog: evalStmt's
assignment arm (ExprEval.cpp:8784-8794) reduces the rhs and takes
setValueInInstance's return as the new invalid flag; for a whole-variable
LHS that return is the incoming flag (:8531-8535). A bare formal reduces to
its bound actual without invalidating, so the evaluator walks on to the
member writes after `ret = r;`. An operation over a non-constant (`~z`)
invalidates and ends the walk. The base ended its prefix at the first
statement that is not a member write.

| Clause | Kind | Evidence |
|---|---|---|
| a whole-variable blocking assignment whose rhs is a bare formal keeps the run; an operation rhs ends it | B | s06_whole_member (`r = z;` stamps) / s20_whole_op (`r = ~z;` none) |
| the assignment stands in the statement list, not under an `if` | B | s06_whole_member / s11_if_whole (`if (k[0]) r = z;` none) |
| a literal rhs or a module-scope name ends the run | A | s12_whole_lit (`r = '0;`: golden stamps and also folds the call), s28_whole_net_rhs (`r = z0;`: golden stamps) |
| a later stamp whose rhs reads the variable so written ends the run | A | s23_whole_then_read (golden stamps the stored actual `y`) |

Coverage: s06 s07 s13 (another local `t = q;`) s21 (a concatenation actual)
s25 s26 and the target reproduced; s12 s28 s23 not (abstentions).

### § elabRealCastOperandFolds805 (R11U805_REALCAST_OFF)

Site: emitParameters, the elaborated param_assign (src/ParamEmit.cpp, just
before § elabParamOpTsAnyType618). Surelog: compileExpression reduces every
recursion level (§ elabParamOpSubtreeFold86's decode); the real arithmetic
under the cast mints a REAL constant (`std::to_string`, size 64,
vpiRealConst, no typespec); the vpiCastOp arm of reduceExpr
(ExprEval.cpp:6160-6200) calls get_value on that constant, which fails for
a real, and breaks with the cast standing. The constant is stamped by
populateCoreMembers at the first child of the operand node.

| Clause | Kind | Evidence |
|---|---|---|
| the cast operand is real-valued (an integral operand folds the whole cast) | B | r19_int_param_real_lit (`int'(G * 4.0)`) / r05_cast_int_ov (`int'(G * 4)`) |
| a declared parameter type types the kept cast; untyped keeps the cast's own | B | r01_cast_mul_ov / r07_untyped_lp |
| a module-scope parameter, not a subroutine-local one | B | r01_cast_mul_ov / r24_func_local (golden keeps the base's tree) |
| the cast is the root of the initializer | A | r21_cast_not_root (`int'(G * 4.0) + 1`: golden keeps the operation, ours a constant 14) |
| the operand is a binary or prefix-unary operation, a name or a real literal | A | r22_cond_operand (`int'(B ? G : 1.0)`: golden the selected arm's constant at `G`) |
| a module listing, not a package one | A | r23_package |

Span rule, all measured: `G * 4.0` at `G` (r01), `4.0 * G` at `4.0` (r10),
`(G * 4.0)` inside the cast's parentheses at `G` (r11), `G * 4.0 + 1.0` at
`G * 4.0` (r15), `-G` at the `-` (r18), `G` at itself (r03), `3.25 * 4.0`
at `3.25` (r12). Typespec: `longint'` cast typed with the parameter's `int`
too (r17). Also equal: default value (r02), `+` (r06), a generate-for of
three instances (r13), a top module (r14). The integral keyword cast of a
module parameter (`int'(G)`, `int'(G * 4)`) folds the whole cast in golden
and keeps the operation in ours on the base (r05, r08): a separate cause,
not taken (the exporter's `foldTypeCasts` refuses keyword casts in module
parameter initializers).

## Grid

Cases: tests/probe/r11u805repro/cases/S (22) and cases/R (17), each EQUAL
(uhdm-cmp equal and STRICT_EQUAL) on the final binary in the parse view and
the elaborated view (`-elabuhdm` / `--elabuhdm`). Residues:
tools/probe/r11u805repro/cases/S s12 s23 s24 s27 s28 and cases/R r05 r08
r21 r22 r23, each byte-identical to the base. Every cell in both views:
exit 0, Surelog log free of `ERR:` / `SNT:`, no object key (type, name,
parent type, `idlist23`) above both golden's and the base's count.
With `R11U805_OFF` (and with the three law switches) the binary writes the
base's bytes on every cell (98 runs) and on the four targets in both modes.

Held-out neighbours, both views, byte-identical to the base (1022 runs):
tests/probe r11u633repro v11u633repro r11u666repro v11u666repro
r11u549repro (the § memberActualLeak family) and r11u582repro v11u582repro
r11u522repro v11u522repro r11u612repro r11u618repro r10earl85repro (the
elaborated parameter casts and folds).

## Predicted movers (written before the gate)

- uhdm2rtlil: func_struct_member_select_write and
  param_real_distinct_instances convert in both modes; no other row moves
  (the only other corpus source with a real-operand keyword cast in a
  parameter, mixif_vhdl_real_to_sv, is SLANG_REJECT).
- probe: the 39 cases of tests/probe/r11u805repro enter EQUAL; no other
  case moves (the neighbour directories read byte-identical).
- surelog and sv-tests: no conversion, no regression. Content moves are
  possible only in rows with a function called from a continuous
  assignment that writes a select of a struct member or begins with
  `<var> = <formal>;` (Scr1SvTests and sv-tests generated/scr1 are the
  known memberActualLeak rows), or with a module parameter initialised by a
  keyword cast of a real.

## Gate (stages probe, surelog, uhdm2rtlil, svtests on the final binary)

Exit 0. probe `regressions=0 conversions=0 changes=0 only-fresh=39`;
surelog `regressions=0 conversions=0 changes=0`; uhdm2rtlil
`regressions=0 conversions=4` (func_struct_member_select_write and
param_real_distinct_instances, default and testflags, CMP_NOTEQUAL ->
CMP_EQUAL); svtests `regressions=0 conversions=0 changes=0`. As predicted.
The downstream stage was not run (the master's landing gate runs it); the
two converted rows are the only uhdm2rtlil rows whose bytes moved.

Content scan against the base's control sweep: 43 rows moved, the 39 new
probe cases (ONLY_SWEEP) and the four converted uhdm2rtlil rows; no open
row moved. Two pairs read RAW_STRICT_EQUAL (the raw walk, for size):
tests/probe r11u123canon arms/t07_nested_struct_dag16 (no pass-805 trace
fires on it) and sv-tests generated/tnoc (no pass-805 trace fires on it
either: the final binary run on the row's command line with the trace on).

## Not taken

- shift_fold_port_actual: golden folds the parameter `P` inside the port
  actual `e[P:0] | (p ? 1'b1 << P : 1'b0)` of a parameterised child (a
  constant typed with the parameter's int) and the shift to a 9-bit constant
  256 (Surelog v2.3 sized it 9 where v1.96 wrote 64).
- shift_selfdet_concat: two causes. (a) The definition view lacks
  `sink u({1'b1 << P, 1'b0}, port)`'s ref_module: the udp-shape reader
  (src/EmitHelpers.h `udpShapedInstanceSyntax` / `isNetLvalueSyntax`) takes
  any concatenation as a net_lvalue without looking inside, so a first
  positional terminal `{b, 1'b0}` reads as a UDP output; golden lists the
  ref_module (cells, not committed: `sink u({b, 1'b0}, port)` and
  `sink u({b, 15'b0}, port)` lose it, `.in({b, 1'b0})` and `b | 1'b0` keep
  it). § udpFormNetLvalueFirst176 already applies the deep test to the
  swallow, not to this reader. Next hypothesis: the deep concatenation test
  in udpShapedInstanceSyntax, pair `{b, 1'b0}` / `{b, b2}`. (b) Surelog v2.3
  folds `{1'b1 << P, 1'b0}` to a 2-bit 00 (self-determined shift) in the
  port actual and the continuous assignments.
