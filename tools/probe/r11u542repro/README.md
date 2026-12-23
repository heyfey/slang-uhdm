# r11u542: five laws from pass 539's census, ranks 12, 13, 18, 19 and 25 (Surelog v1.88)

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). Taken at 004a09789, rebased onto 84089ceea (passes 538 and 540 landed); every
number below was measured at 84089ceea against the control /tmp/int538 and the pristine binary of that
commit. Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Heads taken (pass 539's census, tools/probe/r11u539repro/census.md)

| rank | head | tests | this pass |
|---|---|---|---|
| 12 | constant / constant / `endcol` strict | func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr, unpacked_3d_subarray_actual | § boundSysCallFoldSpan542: the first three to CMP_EQUAL, strict-equal; unpacked_3d_subarray_actual is a residue (below) |
| 13 | constant / constant / `vpiParent` | pkg_func_case_return_by_name, FuncStructVal, ibex_alu, TimeLiteralScaling | § pkgSubEnumSubstStoredValue542: pkg_func_case_return_by_name to CMP_EQUAL, strict-equal, downstream EQUIVALENT -> IDENTICAL; the other three are other faces (residues) |
| 18 | operation / <null> / under param_assign | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select, StructParamConstFunction | § pkgInitCallArgBindsOwnRhs542: the head moves on all four (the next one is the elaborated call fold of the struct-returning function, golden a 130-bit BIN constant, ours the func_call) |
| 19 | constant / constant / `INT` | negative_lsb_range_select | § boundNegLitIsInt542: the head moves (the next one is the folded `cyc_init(2)`, golden BIN `0000000000`, ours UINT:0) |
| 25 | io_decl / <null> / under function | tf_formal_member_write_in_branch, comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write | § unitSubCondWindowBinds542: all three to CMP_EQUAL, strict-equal (and func_local_read_before_write_loop, predicted from the $unit-function scan) |

Not taken: rank 14 (a cast in an instance port actual folds: typeparam_cast_bound_type,
TypeParamCastBoundType, genvar_exprfold_ancestor_shadow; more layers follow it), rank 21 (generate-scope
function calls), rank 27 (pattern operand vpiSize: Surelog's expandPatternAssignment sizes operands in
order until the first one it cannot reduce, CompileHelper.cpp:6048-6080; our § inlineUnpackedArrayPattern
NoFirstSize91 site sizes operand 0 only; typedef_unpacked_array_elem_select also differs in a shared
range operation).

## Laws

`R11U542_OFF` drops all five. On all 63 grid cases, `R11U542_OFF` and the five switches set together each
give databases byte-identical to the pristine 84089ceea binary's (126 pairs, 0 differ).

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § boundSysCallFoldSpan542 | R11U542_BOUNDSYSSPAN_OFF | src/TypeEmit.cpp, makeTypespec's `emitBound` (the non-operation fold arm) | compileClog2 / compileBits mint the constant with no location (CompileExpression.cpp:2906-2926, :6646-6651); compileExpression's tail stamps it with the expression's first child (:4526-4528), the whole subroutine call | A packed range bound that folds from a system call (`[$clog2(D):0]`, `[$bits(P):0]`, `[7:$clog2(D)]`, a macro, a parenthesis around it) spans the whole call, not its first token. An operation bound keeps the left-operand anchor. |
| § boundNegLitIsInt542 | R11U542_BOUNDNEGINT_OFF | same arm | reduceExpr's unary-minus arm (UHDM ExprEval: INT, the operand's size, vpiIntConst), stamped at the operator token by the same tail | `logic [3:-2]`: the bound `-2` is `INT:-2` size 64 ct 7 at the `-`, where we wrote `UINT:-2` ct 9. A negated name (`-P`, N n5) abstains. |
| § unitSubCondWindowBinds542 | R11U542_UNITCONDBIND_OFF | src/ExprEmit.cpp, the NamedValue no-bind gate (`unitSubNoBind9`) | a `$unit` subroutine is on no late-binding list (UhdmWriter::lateBinding, UhdmWriter.cpp:3374, runs for packages and modules), but compileConditionalStmt compiles an `if` condition with pexpr = the statement's own parent (CompileStmt.cpp:1336-1338) and bindVariable climbs that chain to the function's Io_decls / Variables (CompileExpression.cpp:3800-3808) | In a `$unit` function or task, a reference in a top-level `if` / `case` condition (condBindDepth5 at ctrlBodyDepth28 == 0), under operations, a bit-select or a call argument included, binds its formal or local. An else-if, a loop body, an assignment and a return operand stay bare; a cast operand stays bare. |
| § pkgSubEnumSubstStoredValue542 | R11U542_PKGENUMVAL_OFF | src/ExprEmit.cpp, the r10fsv3 S7 arm (a `pkg::ENUM` read in a package subroutine body) | getValue hands back the enum_const's own value (CompileType.cpp:1440-1470 writes it from the written literal) | The substituted constant is the enum constant's stored value (`3'b000` BIN size 3; an implicit member INT at the enum width; `8'h1f` HEX; an unsized `1` UINT 64, the FuncStructVal cells the arm was measured on) and is parented at its consumer, a case_item included. Read off the emitted enum_const; an unmapped one abstains. |
| § pkgInitCallArgBindsOwnRhs542 | R11U542_PKGINITARGBIND_OFF | src/ExprEmit.cpp, the unqualified function-call-argument arm (`fcArgPos32 && !fcArgFold32`) | UhdmWriter::lateBinding's package arm binds `ref->Actual_group(p->Rhs())` (UhdmWriter.cpp:3894-3902) | In a package parameter's definition-view initializer, a bare argument naming a same-package parameter the call does not fold (a struct-pattern value) binds that parameter's def Rhs (golden `cfg_pkg::MinimalOpt` -> operation 17:33). A module-side argument is not reached. |

## Grid (cmp/strict, pristine 84089ceea -> this pass; home = where the case lives now)

tests/probe/r11u542repro/cases holds the 48 cases that read EQ/EQ on this pass (LAW file per case);
tools/probe/r11u542repro/cases holds the 15 residues. `grid.sh BIN OUT CASE_DIR...` reruns them.

| grid | cases | moved to EQ/EQ | already EQ/EQ (controls) | residues (first differing object, this pass) |
|---|---|---|---|---|
| E (sys-call bound span) | 24 | e1-e4, e6-e11, e16, e17, e19, e20, e24 (16, all EQ/NE before) | e5_minus1, e13_funcarg, e15_struct, e23_typedef_minus | e12 `$bits(int)` (sys_func_call kept, cmp), e14 typedef clone (golden bare constant, no loc), e18 unpacked dim `[$clog2(D):0]` (endcol, another site), e21 / e22 (typedef bare ref, parenthesised ref: ref_typespec) |
| N (negative bound) | 5 | n1, n2, n3 | n6_negop | n5 `[3:-P]` |
| F ($unit condition binds) | 14 | f1, f4, f5, f7, f9, f11, f12, f13 | f2 module, f3 package, f8 loop body, f10 cast, f14 bit-select | f6 task (task_call, another head) |
| P (package enum value) | 12 | p1, p2, p5, p8, p9, p11, p12 | p3 module, p4 same package, p6 import, p10 ternary | p7 cross-package PARAMETER (golden a constant `3'b001`, ours a ref_obj) |
| A (package init call arg) | 8 | a6 | - | a1-a4, a8 (elaborated call fold), a5 (fullname), a7 qualified arg (parameter) |

## Movers (predicted by name before measuring; all observed)

uhdm2rtlil, `--mode both`, 118 tests (the 24 head rows, the 37 rows whose sources declare a top-level
function or task, 60 random CMP_EQUAL rows): regressions 0, conversions 16 rows = 8 tests, all
strict-equal: func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr
(STRICT_NOTEQUAL endcol -> CMP_EQUAL); tf_formal_member_write_in_branch,
comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write,
func_local_read_before_write_loop, pkg_func_case_return_by_name (CMP_NOTEQUAL -> CMP_EQUAL).

Surelog suite, `--mode both`, 46 tests (the 4 head rows, Scr1, Scr1SvTests, 40 random): regressions 0,
conversions 0, changes 0.

Probe, 320 cases (300 random, the 10 STRICT_NOTEQUAL and 10 EQUAL cases whose sources hold a sys-call
range bound): regressions 0, conversions 3 (r11u261repro/cases/A/a15_param_port_type,
r11u404repro/cases/PS/ps02, v11u110repro/brk/v5/k11_logic_param_range: STRICT_NOTEQUAL endcol -> EQUAL).

sv-tests, 40 random rows: EQUAL 40 of 40, regressions 0, changes 0.

Downstream (checked for breaks), 13 rows (the movers and the head rows): no row moved away;
pkg_func_case_return_by_name EQUIVALENT -> IDENTICAL; the other 12 unchanged (10 IDENTICAL,
pkg_struct_param_const_function EQUIVALENT, pkg_struct_param_default_const_function and
struct_param_member_bit_select DIVERGENT as in the control).

## Residues of the heads

- unpacked_3d_subarray_actual (rank 12): the folded base of `o_flat[(i*2+w)*4 +: 4]` in a
  generate-loop instance actual; golden spans the left operand `(i*2+w)` (54-61), ours starts there and
  ends after the value's digits. The emitting site was not located.
- negative_lsb_range_select, pkg_struct_param_*, struct_param_member_bit_select, StructParamConstFunction:
  the next head is the elaborated constant-function fold (see the table above).
- FuncStructVal, ibex_alu, TimeLiteralScaling (rank 13): other faces (an INT-encoded fold without a
  location, a `1'b0` operand, a time-literal decompile).
