# r11u537 — six more sites of the golden `ref_typespec` under a constant (census rank 1)

Base 9e7fd8fa6 (the v1.88 matrix, passes 494-535; the work started at 3487ab117 and was
rebased and re-measured at 9e7fd8fa6). Cluster: pass 528's census rank 1 (`ref_typespec` on
the golden side, `<null>` on ours, under a `constant`; 51 rows / 27 tests at c9d570ba6) minus
what passes 521 and 530 took. Six switched laws (`R11U537_OFF=1` drops the pass). No
independent verifier has run on this pass; no full tests/sweep.sh run (the master gates at
landing).

Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## The rank-1 rows at the base, re-split by the constant's slot

At 3487ab117 the 51 census rows read: 45 rows / 24 tests keep the head (NoReducTypespec d/t
CMP_EQUAL since pass 530; GenerateElseBlockNestedIf d/t and cond_pattern_packed_struct_array_elem
d/t STRICT_NOTEQUAL). Every remaining head is `ref_typespec` (uhdm-cmp, pristine databases).
The golden-only typed constants of every row (a census of both dumps, the weakly-referenced
tail included because uhdm-cmp reaches a typespec's ranges through `ref_typespec::Actual`):

| slot of the typed constant | tests | this pass |
|---|---|---|
| function-body pattern operand handed back by `a[k]` | ArrayVarName, PatternInFunction, PatternAsFunctionArgument | § evalFuncPatElemTs537 |
| `?:` arm literal of a recursive package function | package_task_func | § evalFuncTernArmCallsTs537 |
| cont_assign constant of `P.m`, struct typedef in a module or $unit (testflags) | StructLocalParam t, StructParameter t, struct_param_field_wide t | § patMemberReadModTs537 |
| top module's elaborated PORT copy of a bare int-parameter packed bound | foreach_index_signed_shift, pkg_param_table_varselect_partsel | § topPortBoundIntParamTs537 |
| definition-view param_assign Rhs of an OVERRIDDEN enum parameter | ibex_ex_block (ibex_alu, ibex_multdiv_fast), ibex_if_stage (ibex_compressed_decoder), typaram_sig_header_localparam (leaf) | § pkgEnumParamDefRhsOv537 |
| elaborated array_var UNPACKED bound, bare int parameter | unpacked_2d_row_port_actual | § elabVarUnpackedBoundIntParamTs537 |
| call actual typed by the formal (`f(pkg::P)`), var-port initializer fold, nested member read in a range, part-select operands, case-item constants, typespec_member defaults | PkgParamAsFunctionArg, func_port_implied_dir, GenForStructParamBound, GenForIfaceLocalparamNestedGen, ibex_tracer, StructParamFuncBodyFieldCompare, StructParamPatternInitCast, const_func_case_chain, genloop_inst_no_override_pkg_param_child, param_shadows_wildcard_import, BlackBePipeInt | residue (grids A, V) |

Surelog 8dfd7792f8 (CompileHelper::getValue's re-attach, third_party/Surelog/src/DesignCompile/
CompileExpression.cpp:1427-1505) is NOT the producer of any face handed out here: it attaches
only to a typeless constant whose declaring parameter is a single-range ASCENDING
`logic_typespec` (`ok && lv < rv`, :1497), and no row above has that shape. The producers
are the ones each law names.

## The laws

1. **§ evalFuncPatElemTs537** (`R11U537_PATELEM_OFF`, src/TaskFuncEmit.cpp, Emu497). UHDM's
   bit-select reduce of a name whose value is a vpiAssignmentPatternOp returns
   `ops->at(index_val)` itself (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6802-6805):
   for `int a [2] = '{0, 1}; return a[1];` (and a pattern actual of a fixed-size unpacked
   formal) the stored value is the pattern's own literal, and setValueInInstance's stamp
   (ExprEval.cpp:7882-7896) types it with the return typespec (or the local it is stored
   under). The replay keeps each unpacked local's pattern, picks the operand at a constant
   index and stamps it; the stamp is applied in the function listing (through the operation:
   our pattern operands can be unparented) and on a module continuous assignment's func_call
   actual. Only a local declared `[N]` / `[0:N-1]`, a constant index, a literal operand.
2. **§ evalFuncTernArmCallsTs537** (`R11U537_TERNARMCALLS_OFF`, src/TaskFuncEmit.cpp). The
   vpiConditionOp reduce (ExprEval.cpp:5150-5199) reduces only the taken arm, so its calls run:
   `g = i == 0 ? 1 : Y * g(i - 1)` recurses down to the literal arm, which § ternArmEncKeeps533
   selects and which this law applies where it stands when the store is an assignment (pass
   533 applies a `return`'s). A condition with a call abstains.
3. **§ patMemberReadModTs537** (`R11U537_MODMEMBERTS_OFF`, src/ModuleEmit.cpp,
   stampPatMemberReadTs498). hierarchicalSelector types the member value with the
   typespec_member's own typespec wherever the struct was declared (ExprEval.cpp:3947-3971,
   :4021-4033); § patMemberReadTs498 looked members up in packages only. The elaborated
   instances, the design's $unit typespecs and the definitions are now read too.
4. **§ topPortBoundIntParamTs537** (`R11U537_TOPPORTBOUND_OFF`, src/ModuleEmit.cpp,
   emitTopPorts). The top module's elaborated port copy of `input logic [L:0]` over a signed
   `int` parameter gets the bare ref to a span-less signed int_typespec that
   § elabPortBoundIntParamTs109 gives a child instance's port copy (same predicate,
   resolved in the port's scope). Abstains on an object the definition port keeps.
5. **§ pkgEnumParamDefRhsOv537** (`R11U537_DEFENUMOV_OFF`, src/ParamEmit.cpp). The definition
   view's param_assign is compiled from the declaration (CompileHelper::compileParameterDeclaration,
   third_party/Surelog/src/DesignCompile/CompileHelper.cpp:3704), so an OVERRIDDEN
   `parameter pkg::e_t P = pkg::A` keeps § pkgEnumParamDefRhs's enum typespec; slang's
   initializer of an overridden parameter is the override actual, so the member is read off
   the declaration's default syntax (a bare or package-qualified member name).
6. **§ elabVarUnpackedBoundIntParamTs537** (`R11U537_VARUNPACKBOUND_OFF`, src/TypeEmit.cpp,
   buildUnpackedRanges). An elaborated array_var's unpacked bound written as a bare signed
   `int` parameter of its own body (not overridden) carries a ref named after the variable to a
   span-less signed int_typespec (golden unpacked_2d_row_port_actual `[RoundsPerClock:0]`).
   `int unsigned` (u05) and an overridden parameter (u04) stay bare, as golden.

`R11U537_TRACE=1` prints one line per firing.

## Grid (tools/probe/r11u537repro/run_grid.sh; golden = Surelog v1.88; d = default, e = -elabuhdm; pristine 9e7fd8fa6 -> this patch)

| cells | pristine | law |
|---|---|---|
| C c01 c02 c03 c05 | NOT_EQUAL | EQUAL |
| C c04 (child port, § elabPortBoundIntParamTs109's) | EQUAL | EQUAL |
| D d01 d02 d03 d07 d08 d11 | NOT_EQUAL | EQUAL |
| D d04 d06 d09 | NOT_EQUAL | STRICT (the elaborated fold constant's location) |
| D d05 | NOT_EQUAL | NOT_EQUAL (stamp right; the pattern operand's size 64 vs golden 32) |
| D d10 (procedural call, no run) | EQUAL | EQUAL |
| E e01-e04 | NOT_EQUAL | EQUAL |
| E e05 (positional pattern) | NOT_EQUAL | NOT_EQUAL |
| T t01 | NOT_EQUAL | EQUAL |
| T t02-t06 | NOT_EQUAL | NOT_EQUAL (golden's folded Rhs IS the body literal, located, UINT) |
| B b01 b06 (overridden by a parameter) | NOT_EQUAL | STRICT fullname (b02-b05 b07's pre-existing residue) |
| B b02-b05 b07 | STRICT fullname | STRICT fullname |
| B b08 | EQUAL | EQUAL |
| U u01 u02 u03 u06 u07 | NOT_EQUAL | EQUAL |
| U u04 (overridden) u05 (`int unsigned`) | EQUAL | EQUAL |
| A a01-a04, V v01-v05 | unchanged | residues / controls (no law) |

Switch: `R11U537_OFF=1` writes databases byte-identical to the pristine binary on all 51 grid
sources.

Gate copies: tests/probe/r11u537repro/cases (35 cases with LAW files; scripts/check_probe.py
`--filter '^r11u537repro/'` from the worktree: 25 EQUAL, 10 STRICT_NOTEQUAL: B b01-b07
fullname, D d04 d06 d09 file). Residues and controls without a law stay here in
tools/probe/r11u537repro/cases (A a01-a04, D d05, E e05, T t02-t06, V v01-v05).

## Measurements (binary = this patch at 9e7fd8fa6; control /tmp/int535, its csv rows)

Predicted at 3487ab117 before measuring: ArrayVarName d/t, PatternInFunction d/t,
PatternAsFunctionArgument d/t, foreach_index_signed_shift d/t, StructLocalParam t,
StructParameter t, struct_param_field_wide t, typaram_sig_header_localparam d/t,
package_task_func d/t convert; ibex_ex_block d/t, ibex_if_stage d/t,
unpacked_2d_row_port_actual d/t head moves.

- Surelog suite, 64 names (the rank-1 tests + every source with a law's shape, fenced names
  dropped), 128 rows: ArrayVarName d/t CMP_NOTEQUAL -> CMP_EQUAL; EvalFunc d/t
  STRICT_NOTEQUAL (line) -> CMP_EQUAL (not predicted; § evalFuncTernArmCallsTs537 by switch).
  No other change.
- uhdm2rtlil, 187 names (rank-1 tests, 60 random CMP_EQUAL, shape hits), 374 rows:
  PatternAsFunctionArgument d/t, PatternInFunction d/t, package_task_func d/t,
  unpacked_2d_row_port_actual d/t (predicted a head move; its part-select operands were
  tail objects), StructLocalParam t, StructParameter t, struct_param_field_wide t
  CMP_NOTEQUAL -> CMP_EQUAL (strict equal); foreach_index_signed_shift d/t -> STRICT_NOTEQUAL
  type, typaram_sig_header_localparam d/t -> STRICT_NOTEQUAL line,
  pkg_param_table_varselect_partsel d/t -> STRICT_NOTEQUAL fullname (not predicted;
  § topPortBoundIntParamTs537 by switch: `output logic [NumRoundsHalf:0][DataWidth-1:0]`).
  ibex_ex_block d/t, ibex_if_stage d/t stay CMP_NOTEQUAL with the head moved off rank 1
  (ibex_ex_block: `1'b0` at ibex_alu.sv:266:68 golden BIN/size 1 vs ours an unlocated INT:0;
  ibex_if_stage: ibex_pkg.sv:720 `[LfsrWidth-1:0]` golden folded INT:31 vs ours the operation).
- Downstream (uhdm2rtlil plugin), 71 tests (60 random + the moved rows): IDENTICAL 71 of 71,
  no verdict change against the control.
- Probe, 1272 cases (300 random, every case under r11u521repro v11u521repro r11u530repro
  v11u530repro, every probe source with a law's shape): 5 NOT_EQUAL -> EQUAL
  (r11u137repro/grid/eb/eb02_func_local_array: § evalFuncPatElemTs537;
  r11u139netbind/cases/ca/c06_structparam_member, r11u183dec/cases/b/s02,
  r11u192repro/evidence/residue/pat_m02, v11u301repro/cases/VC/vc06_paren_param_width_ctl:
  § patMemberReadModTs537), 2 NOT_EQUAL -> STRICT_NOTEQUAL endcol
  (r11u192repro/evidence/residue/pat_m04, pat_m05: § patMemberReadModTs537); 0 regressions.
- sv-tests, 40 random rows: no change.
- Switch: `R11U537_OFF=1` = pristine bytes on all 51 grid sources; each mover above was
  attributed by its own `R11U537_<LAW>_OFF`.
- Converted rows: 15 (Surelog 4, uhdm2rtlil 11); 6 more rows CMP_NOTEQUAL -> STRICT_NOTEQUAL.

## Residues (first differing object, golden vs ours)

- T t02-t06 (module function `?:` / package non-recursive): golden's folded param_assign or
  cont_assign Rhs IS the body's arm literal (located, UINT); ours a fresh unlocated INT.
- D d05: the pattern operand's size (golden 32, ours 64) when the call is a localparam's.
- E e05: a POSITIONAL module-typedef pattern member read (`'{4'h3, 1'b1}`, P.b): the member
  value's typespec.
- A a01 a04 (uhdm2rtlil PkgParamAsFunctionArg): the definition-view func_call actual
  `pkg::P` typed by the FORMAL's typespec (evalFunc set-args, ExprEval.cpp:8464-8470), and the
  elaborated fold typed by the return type.
- V v01 v03 (uhdm2rtlil func_port_implied_dir): a port variable's initializer fold
  `output integer w = bar(4)` typed by the function's return typespec object itself.
- ibex_tracer: case-item constants typed by the declaring package parameter's logic_typespec;
  ibex_ex_block / ibex_if_stage: the heads named above (rank 2 and rank 5 faces).
