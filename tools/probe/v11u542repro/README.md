# v11u542: adversarial verification of pass 542 (Surelog v1.88)

Verifier of r11u542 (tools/probe/r11u542repro/README.md). Base 84089ceea, the implementer's patch applied,
both binaries rebuilt; every number below measured on this pass's binaries. Direction: LHS / `<` / golden
= Surelog v1.88, RHS / `>` = ours.

## Verdict: ACCEPT-WITH-FIX

Two of the five laws broke legal SystemVerilog that the pristine binary read EQUAL; four verifier fixes,
each under its own switch (`R11V542_OFF` drops all four):

| fix | switch | site | what broke (pristine EQ/EQ -> r11u542 NE/NE) | Surelog |
|---|---|---|---|---|
| § unitCondSymIsSubLocal542v | R11V542_UNITCONDSYM_OFF | src/ExprEmit.cpp, § unitSubCondWindowBinds542's window | F g21: a `$unit` PARAMETER in a `$unit` function's `if` condition bound to the parameter; h05: a NAMED-block local bound | bindVariable (CompileStmt.cpp:3275-3336) reads Io_decls / Variables off a uhdmfunction / uhdmtask and Variables off an unnamed uhdmbegin only, and a `$unit` subroutine's parent chain has no module_inst: only a formal, a subroutine local or an unnamed-block local binds (the evCtrlBindSym108 set) |
| § unitCondConcatOperandBare542v | R11V542_UNITCONDCAT_OFF | same | F g18 `priority case ({a, b})`, h01 `if ({a, b} == 2'b11)`, h04, h07 `$onehot({a, b})`, h09 case item `{a, b}`, h14, h17: every operand of a plain concatenation bound | the concatenation arm compiles its operands with the operation as pexpr BEFORE it sets the operation's VpiParent (CompileExpression.cpp:4002-4010), so the walk stops; a replication `{2{a}}` parents first (:4035) and binds (h02, golden bound) |
| § pkgEnumSubstDecompileIsValue542v | R11V542_PKGENUMDEC_OFF | src/ExprEmit.cpp, § pkgSubEnumSubstStoredValue542's arm | not a break of a pristine-EQUAL cell: a sized-decimal member (`A = 4'd8`) read `4'd8` where golden reads `8` (P q02, q05, q11, q19: NE/NE on both binaries; EQ/EQ with the fix) | the substituted constant comes from the Value, whose decompile is the digits of an INT / UINT value (LValue::decompiledValue, Expression/Value.cpp:925-950); a BIN / HEX / OCT value keeps size'base (StValue::decompiledValue, :1881-1899) |
| § pkgEnumSubstStmtOperandNoParent542v | R11V542_PKGENUMPAR_OFF | same | the law parents the constant at ANY consumer; golden leaves an assignment's and a return's operand parentless (p8, p9, q02, q08, q17, q19 dumps). Neither judge reads vpiParent, so p8 / p9 read EQ/EQ either way; the fix makes the dumps identical to golden | parented only at a case_item, an operation or a call argument (golden p12 `g(sp::B)` -> func_call) |

## Reproduction (implementer's grid, 63 cases)

| | count |
|---|---|
| EQ/EQ on r11u542 | 48 (tests/probe/r11u542repro) |
| of which moved from not-EQ/EQ | 34 (E 15, N 3, F 8, P 7, A 1) |
| controls already EQ/EQ, byte-identical | 14 |
| residues, NE either judge | 15, first objects as the implementer's table |

One count in the implementer's README is off: grid E moved 15 cases (e1-e4, e6-e11, e16, e17, e19, e20,
e24), not 16. Every Surelog citation in the five law comments was checked against the pinned source and holds
(CompileExpression.cpp:2906-2926 is the $bits / $size / $clog2 dispatch, :6646-6651 the $clog2 mint,
:4526-4528 the location tail, :3800-3808 the call into bindVariable, whose body is CompileStmt.cpp:3275-3336;
CompileStmt.cpp:1336-1338; CompileType.cpp:1440-1470; UhdmWriter.cpp:3374 and :3894-3902).

## Attack grid (131 cases, cmp/strict, pristine -> final)

tests/probe/v11u542repro/cases holds the 91 cases that read EQ/EQ on the final binary (LAW file per case:
the grid's law plus every verifier fix whose switch changes the case's bytes); tools/probe/v11u542repro/cases
holds the 40 others. `grid2.sh OUT CASE_DIR...` reruns them on $PRIS and $PATCHBIN (or $SLANG_UHDM).

| grid (law) | cases | axes | wrong->right | right->right | right->wrong (final) | wrong->wrong |
|---|---|---|---|---|---|---|
| E § boundSysCallFoldSpan542 | 30 | $size of an array / an array parameter, $high / $low / $left / $right of a variable and a parameter, $countones, $signed, $unsigned, nested `$clog2($bits(P))`, a package typedef and struct member, a $unit typedef, a function return and argument type, ascending, both bounds, an interface, a generate block, an overridden instance, $bits of a typedef and a variable, a literal and an expression argument, a user function, a wire, 2-D packed, a procedural local | 13 | 2 | 0 | 15 |
| N § boundNegLitIsInt542 | 20 | ascending `[-2:3]`, `[-1:-4]`, `[3:-0]`, `[1:-10]`, a package / $unit typedef, function return / argument / local, unpacked dim, `-3'sd2`, `(-2)`, `-(2)`, an overridden `[W:-2]`, a struct member, a typed parameter, non-ANSI ports, an interface, a generate block, a procedural local, a package variable | 11 | 3 | 0 | 6 |
| F § unitSubCondWindowBinds542 | 45 | case items, else-if, nested if, ternary / call / cast / bit-select / member / index conditions, assert, case inside, unique if, priority case, while, do-while, for, static and void functions, tasks, a $unit variable and parameter, named and unnamed block locals and a shadowing local, concatenation and replication in every condition column | 24 | 16 | 0 (9 on the r11u542 binary: g18 g21 h01 h04 h05 h07 h09 h14 h17; and h15 EQ/NE -> NE/NE) | 5 |
| P § pkgSubEnumSubstStoredValue542 | 22 | class method in a package, sized decimal / hex / octal / binary / negative int / parameter-valued / implicit members, 1-bit two-state, if / case / multi-item case / case-inside-ternary / call argument / concatenation / return in a case / loop body / task, a module and a $unit function | 14 | 2 | 0 | 6 |
| A § pkgInitCallArgBindsOwnRhs542 | 14 | two struct arguments, `parameter` keyword, a function-initialised struct, an imported struct, an unpacked array argument, a nested call, the call in an operation, the result read in a module, a package body call, $unit and module parameters, two uses, a struct-returning call, an int parameter | 4 | 2 | 0 | 8 |

## Residues of the attack grid (wrong on both binaries; first differing object)

- E: $high / $low / $left / $right (x02-x05, x25) golden returns the referenced range's own bound (compileBound
  returns lr / rr) at its declaration span; $countones (x06), `$clog2($bits(P))` (x07), $signed (x11), a typed
  parameter's own range (x13) and $bits of a variable (x23) keep a sys_func_call or an operation in golden;
  $size (x01, x30) and a package function (x26) fold elsewhere; $unsigned spans its argument (x12).
- N: unpacked dimension (m04), sized / parenthesised operand (m06, m07, m08), a typed parameter's and a package
  variable's range keep the unary operation in golden (m11, m20).
- F: tasks called from always (g07, g19, g28: task_call, the r11u542 f6 head); h12 a concatenation argument of
  a call (ref_typespec of the operation); h15 an assert over a concatenation (STRICT, walk diverged).
- P: q01 a class method (enum_typespec span), q04 a parameter-valued enum (the enum_const's own value), q06 /
  q07 golden folds the whole return operation, q16 a $unit function (ref_obj kept), q21 an octal member (the
  enum_const's own value, UINT:15 vs OCT:17).
- A: b02 b05 b06 b13 the elaborated call fold; b04 an imported argument; b07 endcol of the folded call in an
  operation; b10 / b11 $unit and module parameters (not reached).

## Switch-off identity

| check | pairs | differ |
|---|---|---|
| R11U542_OFF=1 vs pristine 84089ceea, both grids | 194 | 0 |
| the five R11U542_* switches together vs pristine | 194 | 0 |
| R11V542_OFF=1 vs the r11u542 binary | 194 | 0 |
| the four R11V542_* switches together vs the r11u542 binary | 194 | 0 |
| R11U542_OFF=1 vs pristine, 20 random probe cases + 20 random uhdm2rtlil tests (both modes), same work directory | 58 databases | 0 |

Each law switch alone leaves its own grid byte-identical to pristine; each fix switch alone changes only the
cases named in the fix table (UNITCONDSYM 3, UNITCONDCAT 11, PKGENUMDEC 12, PKGENUMPAR 13 of 194).

## Gate on the final binary (base 84089ceea, against the control rows of 84089ceea)

| stage | rows | moved away (break) | conversions | other changes |
|---|---|---|---|---|
| probe, full (tests/probe incl. the 48 r11u542 and 91 v11u542 cases) | 35924 | 0 | 3 STRICT_NOTEQUAL -> EQUAL (r11u261repro/cases/A/a15_param_port_type, r11u404repro/cases/PS/ps02, v11u110repro/brk/v5/k11_logic_param_range) | 0; the 139 new cases all EQUAL |
| uhdm2rtlil, whole corpus, both modes | 3066 | 0 | 16 rows -> CMP_EQUAL strict-equal: func_downward_loop, func_unused_local_undriven, iface_member_in_instance_actual_expr (STRICT_NOTEQUAL endcol); tf_formal_member_write_in_branch, comb_task_loop_var_shadows_outer_loop, func_local_nested_struct_field_write, func_local_read_before_write_loop, pkg_func_case_return_by_name (CMP_NOTEQUAL); d/t each | 0 |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 | 0 | 0 |
| sv-tests | NOT RUN to the end | - | - | - |
| downstream | NOT RUN | - | - | - |

The sv-tests stage was stopped at 2050 of 2346 rows (Claude Code reaped the background job when the machine
ran low on memory; no csv was written; the progress counter at 2050 read DIFFERENT=4, within the control's
5 DIFFERENT rows of 2346, so no DIFFERENT row was added by then), and the downstream stage never started. Both must run on the
final binary before landing: the master's landing sweep, or a rerun of this pass's stage script.

The implementer's mover claims reproduce exactly (uhdm2rtlil 16 rows, probe 3 of the claimed 3; Surelog 0
moved). The verifier fixes move no gate row: the four fixed faces have no corpus or probe instance outside
this pass's cases.
