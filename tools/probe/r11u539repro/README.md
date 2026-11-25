# r11u539: census at 9e7fd8fa6, and the constant-function replay's loops and sized decimal returns (Surelog v1.88)

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). The census was taken at 9e7fd8fa6. The laws were then rebased onto fd1081876
(pass 537 landed) and every number below was measured there. Direction in every note: LHS / `-` /
golden = Surelog v1.88; RHS / `+` = ours.

## Census

census.md has the ranked table of the 668 not-equal rows (339 tests, 182 heads), the passes 528-538
that named each head's tests, the 21 rows pass 537 moved, and the movement since pass 528's census.
Rank 1 (`ref_typespec <null> under constant`, 45 rows) was pass 537's. This pass took rank 2
(`constant / constant / vpiDecompile`, 38 rows, 19 tests), the largest head no live pass works on.
Its largest face with a downstream divergence is a constant function whose for loop accumulates.

## Laws

`R11U539_OFF` drops both laws. On all 32 grid cases, `R11U539_OFF` and the two switches together each
give databases byte-identical to the pristine binary's (64 pairs, 0 differ).

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § callFoldStateUnknown539 | R11U539_STATEUNKNOWN_OFF | src/ModuleEmit.cpp, UhdmExporter::constCallFold (the all-constant replay: `forgetWrites539`, the ForLoop arm, the default arm, the return-variable assignment) | ExprEval::evalStmt runs a for_stmt to its condition (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8195-8262) and a while_stmt likewise (:8277), and every assignment stores through setValueInInstance (:8155-8165) | In the all-constant replay (`unvaluedFormals8` unset), a for loop with no return whose body writes the return variable poisons. A while loop already poisoned through writesRetVar. Every other name that such a loop, or any statement the replay does not model, writes becomes UNKNOWN, so a later read of it poisons. A return-variable assignment the replay cannot value (`f = f + 8'd1`), or a compound one (`f += k`), poisons instead of keeping the earlier literal. The poisoned call takes the existing slang tryEval fold, which is Surelog's computed value. |
| § callFoldDecLitUint539 | R11U539_DECLITUINT_OFF | src/ModuleEmit.cpp, `decLitUint539` (called at the module and the generate-scope cont_assign folds of constCallFold) | ExprEval::evalFunc's return path, logic_typespec return: the stored constant is cloned and, when it is not vpiBinaryConst, rewritten to `UINT:<v & mask>`, decompile `<v>`, vpiUIntConst, size = the return width (ExprEval.cpp:8653-8684) | A sized decimal literal (`8'd9`, `8'sd3`, DEC) handed back as the folded value of a function with a logic or reg vector return type keeps its span but reads UINT, decimal, at the return width. It abstains on a bit, int, integer, struct or enum return type, and on a hex literal. |

## Grid (tests/probe/r11u539repro/cases/FL and tools/probe/r11u539repro/cases/FL; cmp/strict, pristine fd1081876 -> this pass)

| case | pristine | this pass | home |
|---|---|---|---|
| c01_if_local_then_return | NE/NE | EQ/NE | tests/probe |
| l01_for_integer | NE/NE | EQ/EQ | tests/probe |
| l02_for_decl_header | NE/NE | EQ/EQ | tests/probe |
| l03_for_local_then_return | NE/NE | EQ/EQ | tests/probe |
| l04_for_never_runs | NE/NE | EQ/NE | tests/probe |
| l05_for_array_fill | NE/NE | NE/NE | tools/probe |
| l06_for_compound | NE/NE | NE/NE | tools/probe |
| l07_pkg_function | NE/NE | EQ/EQ | tests/probe |
| l08_nested_for | NE/NE | EQ/EQ | tests/probe |
| l09_int_return | NE/NE | NE/NE | tools/probe |
| l10_param_init | NE/NE | NE/NE | tools/probe |
| l11_genscope | NE/NE | EQ/EQ | tests/probe |
| l12_for_break | NE/NE | EQ/EQ | tests/probe |
| l13_net_actual | NE/NE | NE/NE | tools/probe |
| l14_formal_bound | NE/NE | EQ/EQ | tests/probe |
| l15_writes_counter_only | NE/NE | EQ/EQ | tests/probe |
| s01_straight_literal | NE/NE | EQ/EQ | tests/probe |
| s02_straight_only_ret | NE/NE | EQ/EQ | tests/probe |
| s03_straight_two_ret | NE/NE | EQ/EQ | tests/probe |
| s04_straight_compound | NE/NE | EQ/NE | tests/probe |
| s05_hex_literal | EQ/NE | EQ/NE | tests/probe |
| s06_bit_return | EQ/NE | EQ/NE | tests/probe |
| s07_signed_dec | NE/NE | EQ/EQ | tests/probe |
| s08_logic_return_wider | NE/NE | EQ/EQ | tests/probe |
| s09_int_return_dec | EQ/EQ | EQ/EQ | tests/probe |
| s10_param_init_dec | NE/NE | NE/NE | tools/probe |
| s11_genscope_dec | NE/NE | EQ/EQ | tests/probe |
| w01_while_control | EQ/EQ | EQ/EQ | tests/probe |
| w02_while_never_runs | EQ/NE | EQ/NE | tests/probe |
| w03_while_counter_only | NE/NE | EQ/EQ | tests/probe |
| w04_while_net_actual | NE/NE | NE/NE | tools/probe |
| w05_while_local_then_return | NE/NE | EQ/EQ | tests/probe |

Pristine: 5 cmp-equal / 2 strict-equal of 32. This pass: 25 / 19. No case moves away from golden.
The 25 cmp-equal cases moved to tests/probe/r11u539repro/cases/FL with LAW files.
scripts/check_probe.py `--filter '^r11u539repro/'` reads them as EQUAL 19 and STRICT_NOTEQUAL 6 on this
binary, and as EQUAL 2, STRICT_NOTEQUAL 3 and NOT_EQUAL 20 on the pristine one.

## Residues (still not equal, stay in tools/probe/r11u539repro/cases/FL)

| case | first difference (golden vs ours) |
|---|---|
| l05_for_array_fill | ref_typespec on the folded constant (golden types it by the return logic_typespec, ours has none): the Emu497 stamp does not run a loop whose variable is a function-scope `integer` initialised in the for header (§ evalFuncLoopBodyRunsOnce287 cannot evaluate the condition) |
| l06_for_compound | the `integer k` typespec reached through the stamp (golden integer_typespec, ours logic_typespec) |
| l09_int_return | an int return: golden INT:16, ours UINT:16 (the tryEval fold reads the value converted to the unsigned output) |
| l10_param_init, s10_param_init_dec | `assign y = P` with `localparam P = f(...)`: golden folds the parameter to its value constant, ours keeps ref_obj P (the parameter path, not constCallFold) |
| l13_net_actual, w04_while_net_actual | a port actual to a function that never reads its formal: golden folds (12), ours keeps the call (§ srlgUnvaluedActualLitRetFold8's loop refusal) |
| c01, l04, s04, w02 (STRICT_NOTEQUAL, in the gate) | file / span of the folded constant: golden keeps the stored literal's clone (l04, w02: the loop never runs; c01: the arm literal), ours the unlocated tryEval constant |
| s05 (control), s06 (control) | `8'h2a` type; `bit [7:0]` return full names: not this pass's laws, equal under uhdm-cmp on both binaries |

## Predicted movers, by name before measuring

FuncLocalArrayElemFold d/t, TfItemUnpackedLocal d/t, func_local_array_elem_fold d/t (rank 2, the
for-loop face): CMP_NOTEQUAL -> CMP_EQUAL. Downstream: func_local_array_elem_fold DIVERGENT -> IDENTICAL.
No other row.

## Measured (this pass's binary against the fd1081876 control /tmp/int537)

| set | rows | moved | detail |
|---|---|---|---|
| census rows, Surelog suite (80 tests x 2 modes, verify_golden `--filter`) | 160 | 4 | FuncLocalArrayElemFold d/t, TfItemUnpackedLocal d/t: CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| census rows, uhdm2rtlil (259 tests x 2 modes) | 518 | 2 | func_local_array_elem_fold d/t: CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| random CMP_EQUAL uhdm2rtlil rows (seed 539, sample.py) | 60 tests / 120 rows | 0 | |
| downstream (the 60 above + 7 rank-2 tests, `--jobs 2`, EQUIV_MEM_GB=6) | 67 | 1 | func_local_array_elem_fold DIVERGENT -> IDENTICAL |
| random probe cases | 300 | 0 | |
| random sv-tests rows | 40 | 0 | |

Every mover was predicted, and nothing moved that was not.
