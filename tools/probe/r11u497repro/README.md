# r11u497 — a call evaluation leaves the declared typespec on the literal it stores

Base e7209f124 (the v1.88 matrix with passes 494 and 495). Target: the v1.88 residue the 494
READMEs call R1 — the golden has a `ref_typespec` ours lacks on a constant (the right-hand side
of a function- or task-local assignment, an initialiser, a `return`) or on a call actual.
Census of the control sweep /tmp/int495 (first uhdm-cmp difference `ref_typespec` golden-only,
RHS null): 1141 probe cases, 42 surelog tests, 103 uhdm2rtlil tests (by mode: 1015 probe rows
on a constant, 96 on a logic_typespec element, 20 on a ref_obj, the rest on ports/operations).
No independent verifier has run on this pass yet.

## Verdict

Three switched laws. Rule decoded from UHDM's ExprEval (Surelog's bundled UHDM), proven on a
76-case golden grid, measured on the cluster, the named corpus rows and a 300-case boundary.
Numbers are in "Movers" below. The cluster is wider than one rule: of the rows that stay not
equal, most carry a different v1.88 face with the same first object (struct-pattern parameter
members, fold values, fold encodings; see Residues).

## Law 1 — § evalFuncLocalLitTs497 (switch R11U497_EVALLOCAL_OFF)

Surelog 481031e3b1 "Bump UHDM: ExprEval struct-local member writes reach the whole value"
(#4161) pulls UHDM 9e76e2d. `ExprEval::setValueInInstance`
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:7876-7896) now ends its
integer-valued, plain-name arm with: if the stored constant `c` has no typespec, attach a fresh
`ref_typespec` to `local_vars[lhsname]` (else the Lhs expression's own typespec). `c` is the
reduced right-hand side, and `reduceExpr` hands a constant back as itself, so `t = 5;` (and
`int t = 5;`, compiled as the same assignment, src/DesignCompile/CompileStmt.cpp:1278-1293)
stamps the body's own literal in place. `evalStmt`'s return arm (ExprEval.cpp:8263-8275) stores
the returned value through the same call under the function's name, whose `local_vars` entry is
the return typespec (evalFunc, ExprEval.cpp:8535-8550); formals are entered at :8427. The
compound `+= -= *= /=` copy (UHDM #1162, ExprEval.cpp:7415) is stamped instead of the literal;
every other compound operator stores and stamps the literal.

When Surelog runs `evalFunc` (measured on the grid):

| context | evaluated | cells |
|---|---|---|
| continuous assignment, whole Rhs or under a reducing operator | yes | a01 a02 a07 b01 e03 e04 e07-e11 |
| parameter value, instance override | yes | a03 b16 b12 |
| declared-type range, generate condition | yes | b02 b03, r11u48 g2 |
| a package function's DIRECT `return` (Reduce::Yes, § pkgRetTopCallArgFormalTs8) | yes | d06 d07 (nested `return` d08: no) |
| call under `===`, `c ? f() : 0` with a non-literal condition, beside a module variable or net | no | e06 e05 e01 e02 e12 |
| always / initial / task / call from a procedurally called function | no | a04 a14 a16 c17 d09 |

What the run reaches: an unvalued formal read, a parameter read on a right-hand side, a select
or member Lhs, a real or x/z literal do not stop it (a08 c01 d04 c06 c07 c13 b13; a string
literal is stamped, d05 d06). A condition that does not reduce stops it (b05 c16), and so does
any operation over a parameter in a condition (d01 d03 d11 d12 c08); a bare parameter name reads
its definition literal (d02, d10 under an override). A system task or call statement stops it
(c05). `if` takes its arm by `value > 0` (c09), `case` compares items in order and never runs
`default` (c02), loops run (b06 c10 c12), nested calls are run and stamped (b04 c11).

Where the stamp is: the definition listing of a module, interface or program (shared by its
instances), the generate scope's listing (c14), the compilation unit's listing, and a package's
elaborated listing only (a12 b12 d07: the `getUnElabPackage()` twin in AllPackages is never
evaluated).

Implementation (src/TaskFuncEmit.cpp, `UhdmExporter::stampEvalFuncLocals497`, called after
`stampEvalFuncLeftovers` in src/UhdmExporter.cpp): `Trig497` collects the evaluated calls (an
AST walk with statements off that skips subroutines, statement blocks and classes, gates every
call with § evalFuncOpReduceGate195's path test, plus the syntax of declared-type dimensions and
generate headers bound again in their scope, plus a package function's direct returns); `Emu497`
replays each call with slang's EvalContext under the rules above and records every literal it
stores; the post-pass attaches a `ref_typespec` to the matching emitted constant (by span) under
an assignment or `return` of the evaluated function, pointing at the Lhs variable's (or the
return variable's) own typespec. Anything the replay cannot model stops the run early (unknown
statements, recursion, tasks, class methods, non-input formals): a stamp can be missed, never
added. `R11U497_TRACE=1` prints one line per stamp and a `keys N stamped N folds N` summary.

## Law 2 — § evalFuncFoldRetTs497 (switch R11U497_FOLDRETTS_OFF)

`evalFunc` hands back the constant stored as the function's value (ExprEval.cpp:8608-8650):
the very object the run stored, so a folded continuous assignment's constant carries the type of
the variable that value was first stored under (a literal's stamp, a local's stored constant, a
fresh reduced constant stamped by its Lhs — the function name for `return <expr>`). The
elaborated cont_assign keeps a clone: its `ref_typespec` is named after the instance and points
at a CLONE of that typespec (in the weakly-referenced tail, parented at the ref_typespec).
Golden a07 b10 c02 c18 d04. The replay tracks that owner per local; where our emission already
folded the cont_assign Rhs to a constant without a typespec, the post-pass attaches it. A fold
our emission keeps as a call, or folds to another value, abstains.

## Law 3 — § evalFuncXorReduces497 (switch R11U497_XORGATE_OFF)

Surelog 4c69f969e3 (#4182) pulls UHDM 3a17780 "ExprEval: bitwise XOR, and bitwise ops / shifts
on constants wider than 64 bits", which gives `reduceExpr` a `vpiBitXorOp` case
(ExprEval.cpp:4624-4655) reducing both operands. A call under `^` is now evaluated and its
actuals stamped: § evalFuncOpReduceGate195's operator list (src/ExprEmit.cpp) gains
`BinaryXor` (XNOR has no case and stays refused). Golden r11u195 cases/C/c01 (`r = r ^
g(x[i*2+:2])`, bare in v1.87, stamped in v1.88), G g07 g11-g14, v11u195 E e39; grid E e03 e12
for the trigger.

## Grid (golden = Surelog v1.88)

76 cases, five grids (A contexts, B shapes, C control flow, D parameters, strings and the
package-return trigger, E operators above the call). Gate: tests/probe/r11u497repro/cases (51
cases with LAW files: 36 NOT_EQUAL -> EQUAL, 14 controls EQUAL on both binaries, a03
STRICT_NOTEQUAL). Evidence: tools/probe/r11u497repro/cases (24 still NOT_EQUAL, b07 rejected by
slang). "Golden stamps" names the literals golden types when not every reached one; verdict =
uhdm-cmp, then the strict comparator; pristine = /tmp/pris_e7209f124.bin.

| cell | shape | golden stamps | pristine | new |
|---|---|---|---|---|
| A/a01_cont_nonconst | `assign y = f(a)`, unvalued actual, `t = 5` | every literal reached | NOT_EQUAL | EQUAL |
| A/a02_cont_const | `f(3)` folds | every literal reached | NOT_EQUAL | NOT_EQUAL |
| A/a03_param_call | `localparam P = f(3)` | every literal reached | NOT_EQUAL | STRICT_NOTEQUAL |
| A/a04_always_call | call only in always_comb | none | EQUAL | EQUAL |
| A/a05_uncalled | never called | none | EQUAL | EQUAL |
| A/a06_decl_init | `int t = 5;` initialiser | every literal reached | NOT_EQUAL | EQUAL |
| A/a07_return_lit | `return 7;` | every literal reached | NOT_EQUAL | EQUAL |
| A/a08_after_read | `t = x` (unvalued) then `u = 5` | every literal reached | NOT_EQUAL | EQUAL |
| A/a09_if_untaken | if/else on a valued formal | t = 1, t = 3 | NOT_EQUAL | NOT_EQUAL |
| A/a10_logic_local | `logic [3:0] m; m = 4'd2` | every literal reached | NOT_EQUAL | EQUAL |
| A/a11_two_calls | two cont_assigns | every literal reached | NOT_EQUAL | EQUAL |
| A/a12_pkg_func | package function | every literal reached | NOT_EQUAL | EQUAL |
| A/a13_for_init | `for (int i = 0 ..)` init | every literal reached | NOT_EQUAL | NOT_EQUAL |
| A/a14_task_call | task from always_comb | none | EQUAL | EQUAL |
| A/a15_bin_lit | `1'b1` | every literal reached | NOT_EQUAL | EQUAL |
| A/a16_call_in_func | callee of a procedurally called function | none | EQUAL | EQUAL |
| B/b01_nested_expr | `f(a) + 1` | every literal reached | NOT_EQUAL | EQUAL |
| B/b02_range_call | `logic [f(2):0] v` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b03_genif | `if (f(1) > 3)` generate | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b04_nested_callee | `return g(x) + u` | every literal reached | NOT_EQUAL | EQUAL |
| B/b05_cond_unvalued | `if (x > 0)` unvalued, then `u = 3` | t = 1 only | NOT_EQUAL | EQUAL |
| B/b06_while_case | while + case over valued formal | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b07_netdecl | `wire int w = f(a)` (slang rejects) | every literal reached | SLANG_FAIL | SLANG_FAIL |
| B/b08_compound | `t += 1` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b09_unbased | `m = '1` | every literal reached | NOT_EQUAL | EQUAL |
| B/b10_ret_unbased | `return '0` | every literal reached | NOT_EQUAL | EQUAL |
| B/b11_two_inst | two instances, `f(P)` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b12_pkg_param | `localparam Q = f(2)` in a package | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b13_real_string | real local then `t = 5` | t only | NOT_EQUAL | EQUAL |
| B/b14_typedef_local | typedef-typed local | every literal reached | NOT_EQUAL | EQUAL |
| B/b15_ret_assign_name | `f = 9;` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| B/b16_param_override | `#(.P(f(2)))` | every literal reached | NOT_EQUAL | EQUAL |
| B/b17_static_func | static function | every literal reached | NOT_EQUAL | EQUAL |
| B/b18_assign_same_twice | `t = 5; u = t; t = 6` | every literal reached | NOT_EQUAL | EQUAL |
| C/c01_op_unvalued | `t = x + 1` then `u = 5` | every literal reached | NOT_EQUAL | EQUAL |
| C/c02_case_default | `case` with `default` | t = 0 only | NOT_EQUAL | EQUAL |
| C/c03_compound_xor | `t ^= 4'b0001` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c04_incr_then_if | `k++` then `if (k == 2)` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c05_display_stops | `$display` then `u = 5` | t only | NOT_EQUAL | EQUAL |
| C/c06_elem_assign | `arr[0] = 1` then `u = 5` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c07_member_assign | `s.p = 4'd1` then `u = 5` | every literal reached | NOT_EQUAL | EQUAL |
| C/c08_defparam_cond | `if (P > 2)` under an override | none | EQUAL | EQUAL |
| C/c09_negative_cond | `if (x - 5)` = -2 | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c10_outer_loopvar | `for (i = 0 ..)` outer var | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c11_call_in_cond | `if (g(x) > 1)` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c12_ret_in_loop | `return 5` inside a loop | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c13_xz_lit | `t = 4'bx01x` | u only | NOT_EQUAL | EQUAL |
| C/c14_gen_func | function in a generate block | every literal reached | NOT_EQUAL | EQUAL |
| C/c15_iface_func | interface function | every literal reached | NOT_EQUAL | NOT_EQUAL |
| C/c16_while_unvalued | `while (t < x)` unvalued | t = 1 only | NOT_EQUAL | EQUAL |
| C/c17_proc_and_cont | one cont, one initial | f only | NOT_EQUAL | EQUAL |
| C/c18_sized_formal_assign | `x = 7` on a formal | every literal reached | NOT_EQUAL | EQUAL |
| D/d01_param_cond_top | `if (P > 2)` top | none | EQUAL | EQUAL |
| D/d02_param_cond_bit | `if (PD)` bare bit param | else arm | NOT_EQUAL | NOT_EQUAL |
| D/d03_param_cond_sub_noovr | `if (P > 2)` in a child | none | EQUAL | EQUAL |
| D/d04_param_rhs | `t = P` | every literal reached | NOT_EQUAL | EQUAL |
| D/d05_string_local | `s = "ab"` | every literal reached | NOT_EQUAL | EQUAL |
| D/d06_string_ret | pkg `return g(x)`, g `return "x"` | every literal reached | NOT_EQUAL | EQUAL |
| D/d07_pkg_ret_call | pkg `return g(x) + 1`, nothing calls h | every literal reached | NOT_EQUAL | EQUAL |
| D/d08_pkg_ret_nested_stmt | pkg `if (..) return g(x)` | none | EQUAL | EQUAL |
| D/d09_mod_ret_call | module `return g(x)`, called from always | none | EQUAL | EQUAL |
| D/d10_param_cond_ovr_bit | `if (PD)` with `#(.PD(1))` | else arm (declared PD = 0) | NOT_EQUAL | NOT_EQUAL |
| D/d11_localparam_cond | `if (L > 2)` module localparam | none | EQUAL | EQUAL |
| D/d12_pkg_param_cond | `if (L > 2)` package localparam | none | EQUAL | EQUAL |
| E/e01_plus_var | `f(a) + o` (module variable) | none | NOT_EQUAL | NOT_EQUAL |
| E/e02_plus_port | `f(a) + a` (port) | none | NOT_EQUAL | NOT_EQUAL |
| E/e03_xor_lit | `f(a) ^ 1` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| E/e04_concat | `{f(a), 8'h0}` | every literal reached | NOT_EQUAL | EQUAL |
| E/e05_tern_port | `c ? f(a) : 0` | none | EQUAL | EQUAL |
| E/e06_caseeq | `f(a) === 1` | none | EQUAL | EQUAL |
| E/e07_minus_lit | `2 - f(a)` | every literal reached | NOT_EQUAL | EQUAL |
| E/e08_tern_lit | `1 ? f(a) : 0` | every literal reached | NOT_EQUAL | NOT_EQUAL |
| E/e09_paren_mul | `(f(a) * 2) + 1` | every literal reached | NOT_EQUAL | EQUAL |
| E/e10_cast | `int'(f(a))` | every literal reached | NOT_EQUAL | EQUAL |
| E/e11_nested_call | `f(f(a))` | every literal reached | NOT_EQUAL | EQUAL |
| E/e12_xor_var | `f(a) ^ o` | none | EQUAL | EQUAL |

## Movers

Predicted: the rows of the control census whose typed-constant differences are all in
function bodies (probe 273, uhdm2rtlil 80, surelog 18 rows) plus the cont_assign folds whose
value we already match. Measured on the final binary (statuses against /tmp/int495; "v1.87" =
the committed results/golden_*.csv row):

| set | rows | EQUAL / CMP_EQUAL now | STRICT_NOTEQUAL now | still not | back to the v1.87 status | moved away |
|---|---|---|---|---|---|---|
| probe cluster (R1 head in the control) | 1141 | 363 | 52 | 726 | 379 | 0 |
| probe boundary (300 random other cases, seed 497) | 300 | 268 (unchanged) | 16 (unchanged) | 16 (unchanged) | — | 0 |
| probe r11u191*/r11u195/v11u195 families outside the cluster | 162 | 145 (1 was STRICT) | 10 | 7 | 154 | 0 |
| surelog cluster, 42 tests x 2 modes | 84 | 20 new (+2 already) | 6 | 56 | 26 | 0 |
| surelog boundary, 40 tests x 2 | 80 | unchanged | unchanged | unchanged | — | 0 |
| uhdm2rtlil cluster, 103 tests x 2 | 206 | 72 | 20 | 114 | 36 (116 rows have no v1.87 row) | 0 |
| uhdm2rtlil boundary, 40 tests x 2 | 80 | unchanged | unchanged | unchanged | — | 0 |

Named rows of the brief (default and testflags read the same):
- surelog: FuncArgDirection CMP_EQUAL; PackageBind CMP_EQUAL; ArrayVarName, EvalFunc,
  FuncInModule, StructParamFuncBodyFieldCompare, StructParamPatternInitCast still not (Residues).
  Other surelog movers to CMP_EQUAL: DefaultPatternInt, DefaultPatternModule, FuncArgs,
  FuncDeclScope, FuncRetArray, FuncSideEffect, TopFunc, TypedefRangedFunctionReturn; to
  STRICT_NOTEQUAL: ArrayExprFuncArg line(1), FuncNoArgs col(2), FuncStruct name(2).
- uhdm2rtlil: func_local_compound_xor, ImportedFunctionCallInModuleAndSubmodule,
  SelectGivenBySelectOnParameterInFunction, struct_param_func_loop, VarInFor CMP_EQUAL;
  const_arg_loop STRICT_NOTEQUAL col(4) (the 494 R2 local span); func_upto, PatternInFunction
  still not. All 46 uhdm2rtlil tests that moved (default mode): 2DeclarationsInFor
  CastInFunctionToParameterWidth DeclarationInFor Function2Returns FunctionColonReference
  FunctionOnDesignLevel FunctionWithoutReturn GenScopeFunction
  ImportedFunctionCallInModuleAndSubmodule ReturnFunctionCall
  SelectGivenBySelectOnParameterInFunction TypedefedFunctionReturn
  TypedefedRangedFunctionArgument TypedefedRangedFunctionReturn VarInFor cfg_func_width_loop
  const_arg_loop const_func_block_var func_3d_packed_return func_block
  func_dyn_select_local_write func_for_loop_step_n func_forloop_onehot
  func_formal_shadows_module func_if_cond_self_determined func_incomplete_case_default
  func_inline_selfloop func_local_compound_xor func_local_slice_write_ssa
  func_localparam_2darray_index func_loop_accum_ops func_loop_break_return_var
  func_loopvar_bitselect func_nested_loop_init_outer_var func_oldstyle_port_case_bitsel
  func_plane_bitsel func_scope_loopvar_nested func_struct_arg_member_bitsel
  func_table_index_var_select func_varsel_trailing_partsel function_loop function_mixed
  genvar_nested_func_loopvar many_functions nested_func_loopvar_collision
  struct_param_func_loop.
- the 494 R1 cases (tools/probe, evidence; uhdm-cmp on the law-7 binary): fa04 fa07 fa08
  fa19 va02 now pass; va13 va17 va20 vb05 vd05 vd08 not (va13: ours stamps the cont_assign
  actual of `sf(a) + o`, golden leaves it bare — Residues 5).

The 52 cluster rows at STRICT_NOTEQUAL are judge-equal; their strict details are other faces:
the 494 R2 tf-item local span (r10fiot a6 a7 a9 `col`), a stamped typespec's location where
golden points at an equivalent typespec of another copy (r10earl63 abl_c `line`), the fold
encoding (r10vrgg9 v_pred_pkgfn `file`), fullname/name of the clone ref_typespec.

## Residues

Probe cluster, 726 rows still NOT_EQUAL, first divergence on the final binary (census of
the same rows; a row can carry several of the faces):

1. 265 rows: a STRUCT-PATTERN PARAMETER's member constant is typed by the member's typespec
   (`localparam cfg_t LIT = '{u: 300, ...}`, `param_assign/operation/constant`; r10rgg6,
   r11u109, r11u250, r11u252, v11u287 grids). Not a call evaluation: another v1.88 cluster
   (the pattern fold commits, 585445e4f3 / ff115a5c7e / 01422ac in UHDM).
2. 178 rows: an ELABORATED continuous assignment's constant typed golden-only. Mostly a member
   read of such a struct parameter (`assign o = C.n`, `p::B.DAT`: r11u268, r11u133, r11v55)
   — the same face as 1; the rest a fold whose VALUE or LOCATION we do not match (grid a09
   a13 b06 b08 b11 c03 c04 c09 c10 c11 c12 d10: our fold replay reads the instance value or
   mints a loc-less constant where golden hands back the run's own object), a fold we keep
   as a call (b15 `f = 9`, c06, c15 interface), and the fold ENCODING (a02 b12 d02: golden
   `UINT`/vpiUIntConst, ours `INT`/vpiIntConst).
3. 96 rows: a `ref_typespec` under a logic_typespec (an element typespec reference,
   r11u108 f5 grid) — another face.
4. 59 rows: a `typespec_member`'s default expression typed (struct member defaults).
5. 20 rows: a ref_obj ACTUAL of a continuous-assignment call stamped with the formal's
   typespec (r11u155 UF `f(i) ^ g(i)`, r11u201, v11u201 X). v1.88's XOR reduce and the
   constantOperands rule reach the cont-assign actual-stamp laws too (§ modportArgOwnBodyFn239v's
   list in src/UhdmExporter.cpp, § callArgCopyReduceOpModel248, genTernOpsEvalable22 in
   src/ModuleEmit.cpp still read XOR as unreduced); grid e01 e02 e03 e08 show both
   directions. Not changed here.
6. 23 rows: range / port high_conn constants (17 + 6), a call in a range or port actual
   whose fold constant is typed.
7. 22 rows with a function-body face left: ArrayVarName / PatternInFunction
   (`return a[1]` hands back the PATTERN OPERAND `1`, which the return stamps with the return
   typespec — the replay stamps only literals written as the stored value), package class
   methods and import clones (r11u457 ic07, kc23, vk08: AllPackages / class listings), an x
   literal stamped in a package return (kc19 `4'b1x`), `$unit` class methods.
8. 63 rows whose first divergence is not a typespec (constant vpiDecompile 59, vpiSize 4):
   v1.88 fold values.

Grid residues (first differing object, golden vs ours): a02 b12 d02 constant UINT vs INT;
a09 b06 c04 c09 c10 c11 c12 a13 b08 b11 c03 d10 the folded constant's value or span; b15 c06
c15 golden folds, ours keeps the call; b02 the range bound constant in the weakly-referenced
tail; b03 the function object (generate-condition evaluation); e01 e02 e08 ours stamps the
actual `a`, golden does not; e03 golden stamps it, ours does not; a03 (STRICT) the
param_assign fold's typespec points at the function's return typespec in golden, at the
parameter's own type in ours.

Corpus residues: EvalFunc, FuncInModule (a parameter fold `localparam X = log2(..)` typed with
the return typespec and sized 32: the param_assign analogue of law 2, plus a range fold);
StructParamFuncBodyFieldCompare, StructParamPatternInitCast (face 1/4); func_upto (a
logic_typespec range, face 3); ArrayVarName, PatternInFunction (face 7).

## Switch checks

- `R11U497_OFF=1`: the final binary writes byte-identical databases to the pristine binary on
  176 sources (the 75 grid cases slang accepts, 80 cluster cases, the 21 cases the last
  refinement moved); `R11U497_EVALLOCAL_OFF=1 R11U497_FOLDRETTS_OFF=1 R11U497_XORGATE_OFF=1`
  together: the same 176, identical.
- Each switch alone drops its own law: on a07, `R11U497_FOLDRETTS_OFF` leaves the body stamp
  (trace `keys 1 stamped 1 folds 0`), `R11U497_EVALLOCAL_OFF` leaves the fold (`stamped 0
  folds 1`).
- Runtime: Tnoc (surelog corpus) 56 s against pristine's 63 s (each evaluated subroutine is
  walked alone; a design-wide walk per subroutine timed out in an early draft).
- No full tests/sweep.sh run (the master runs the gate at landing); no sv-tests stage was run.
  No independent verifier ran.
