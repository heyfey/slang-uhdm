# v11u539: verifier of pass 539 (§ callFoldStateUnknown539, § callFoldDecLitUint539)

Verdict: **ACCEPT-WITH-FIX**. Base fd1081876 (the implementer's base). Verified binary = this tree.
Direction in every note: golden = Surelog v1.88, ours = slang-uhdm.

## Reproduction

The implementer's grid (32 cases, tests/probe/r11u539repro/cases/FL + tools/probe/r11u539repro/cases/FL)
reproduced cell for cell: pristine 5 cmp-equal / 2 strict-equal, r11u539 25 / 19. On the verified
binary: 25 / 20 (l04_for_never_runs EQ/NE -> EQ/EQ through the fix SAMEVALUE below).

## What broke, and the fixes (all in src/ModuleEmit.cpp, `fixOn(539, ...)`)

| fix | switch | what broke on r11u539 | cells |
|---|---|---|---|
| the stale literal that is still the value | R11V539_SAMEVALUE_OFF | the law poisons an unmodelled statement that does not change the value (loop false on entry, `if`/`case` arm not taken, `while` that never runs); the poisoned call takes the unlocated tryEval constant, golden keeps the stored literal's clone with its span: pristine EQUAL -> STRICT_NOTEQUAL `file` | a03 a19 a24 a25 e09 e11 |
| statements Surelog cannot reduce | R11V539_UNSUPPORTED_OFF | (1) ExprEval::evalStmt has no arm for `forever` / `foreach` (default arm sets invalidValue, ExprEval.cpp:8351-8358; golden drops the elaborated cont_assign): the law's tryEval value 3 turned downstream IDENTICAL -> DIVERGENT. (2) Surelog's case_stmt arm (ExprEval.cpp:8085-8109) never runs a `default` item and matches by int64 equality: where slang takes the default the law's value is not Surelog's. Gate cases r11u497repro/cases/C/c02_case_default and v11u521repro/cases/R/q11_deep_nested_body went EQUAL -> NOT_EQUAL | f07 (downstream), c02, q11 (probe stage) |
| values above INT64_MAX | R11V539_INT64_OFF | the rewrite reads `int64_t get_value` (ExprEval.cpp:8677); golden drops the cont_assign for `64'd18446744073709551615`, the law's `UINT:18446744073709551615` made downstream IDENTICAL -> STATUS_DIFF | d08 (downstream) |
| the target's size | R11V539_LHSSIZE_OFF | not a break (pristine also wrong): golden's size is the cont_assign target's width (adjustSize), the law wrote the return width; every implementer cell had target width = return width | d02 d03 d04 d12 d14 d15 d21 d24 d27 d29 d31 d32 d33 e02 e04 |
| disengaged optional | under R11U539_DECLITUINT_OFF | `*lv.as<uint64_t>()` on `65'sd18446744073709551615` (65 represented bits) dereferenced nullopt: a different UINT on every run (4 runs, 4 md5s). The literal is now read unsigned (its stored value is its digits: `8'sd200` is DEC:200) and a failed read abstains | d10 |

The SAMEVALUE fix replays the body with the law off when the law acted, and keeps that replay's
literal when slang's constant evaluation of the call gives the same value at the return width.
The UNSUPPORTED fix makes the law abstain for the whole call when the body holds a `forever`, a
`foreach`, a pattern case, a non-plain case (casez, casex, inside) or a case whose default arm
assigns. Costs (back to the pristine bytes, no row below pristine): a09_for_case_ret and
a21_case_local_int (r11u539 EQ/EQ, EQ/NE -> NE/NE), g02_case_default_match_label (EQ/NE -> NE/NE),
e07_loop_same_computed (r11u539 EQ/EQ -> EQ/NE: the loop recomputes the starting value, golden
unlocated, ours the stale literal).

## Attack grid (96 cases; cmp/strict, pristine | r11u539 | verified; downstream pristine -> verified)

Cases: a = loops and state, d = sized-decimal returns, e = targets and same-value shapes,
f = scopes and loop kinds, g = case forms. f03_continue was dropped: Surelog does not finish
(`continue` in a for loop, 120 s).

| case | pristine | r11u539 | verified | downstream | home |
|---|---|---|---|---|---|
| a01_for_never_bit | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| a02_for_never_hex | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| a03_for_never_int | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a04_for_local_unread | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a05_for_local_read_int | NE/NE | NE/NE | NE/NE | DIVERGENT -> IDENTICAL | tools/probe |
| a06_dowhile_ret | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a07_repeat_ret | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a08_while_break | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| a09_for_case_ret | NE/NE | EQ/EQ | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| a10_for_if_return | NE/NE | NE/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| a11_nested_for_local | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| a12_local_array_read | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| a13_early_return_then_loop | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a14_recursion | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a15_param_call | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| a16_gen_cond | NE/NE | NE/NE | NE/NE | DIVERGENT -> IDENTICAL | tools/probe |
| a17_port_actual | NE/NE | NE/NE | NE/NE | EQUIVALENT -> EQUIVALENT | tools/probe |
| a18_nested_call_loop | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| a19_if_nochange_int | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a20_if_nochange_bit | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| a21_case_local_int | NE/NE | EQ/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| a22_compound_local | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| a23_ret_unvalued_bit | NE/NE | NE/NE | NE/NE | DIVERGENT -> IDENTICAL | tools/probe |
| a24_while_nochange | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a25_for_never_local_int | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a26_incr_local | NE/NE | NE/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| a27_genscope_loop_local | NE/NE | NE/NE | NE/NE | DIVERGENT -> IDENTICAL | tools/probe |
| a28_pkg_loop_fn | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a29_loop_then_literal_ret | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a30_loop_ret_in_body_dec | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| a31_unvalued_loop | NE/NE | NE/NE | NE/NE | EQUIVALENT -> EQUIVALENT | tools/probe |
| d01_signed_big | NE/NE | NE/NE | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| d02_mask | NE/NE | NE/NE | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| d03_scalar_logic | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d04_unsized_based | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d05_binary | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d06_integer | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d07_bit_scalar | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d08_wide | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d09_wider_lit | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d10_signed_lit_wide | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| d11_wide65 | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d12_uppercase | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d13_signed_ret_small | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d14_reg_return | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d15_implicit_ret | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d16_xlit | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| d17_unsized_dec | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d18_octal | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d19_longint | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d20_byte | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d21_typedef_ret | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d22_struct_ret | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d23_enum_ret | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d24_formal_passthru | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d25_nested_int_inner | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d26_nested_logic_inner_int_outer | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d27_unvalued_actual | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d28_unvalued_bit | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d29_genscope_mask | NE/NE | NE/NE | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| d30_pkg_param_ret | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| d31_noargs | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d32_narrow_lhs | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d33_packed_2d | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d34_signed_neg_lit | NE/NE | NE/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| d35_int64_max | NE/NE | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| d36_above_int64 | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| e01_lhs_concat | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| e02_lhs_var | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| e03_lhs_implicit | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| e04_lhs_struct_net | NE/NE | NE/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| e05_lhs_select | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| e06_loop_same_literal | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| e07_loop_same_computed | EQ/NE | EQ/EQ | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| e08_if_taken_same | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| e09_never_genscope | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| e10_never_dec_logic | NE/NE | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| e11_case_not_taken | EQ/EQ | EQ/NE | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| e12_signed_never | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| f01_param_bound_two_inst | EQ/EQ | EQ/EQ | EQ/EQ | IDENTICAL -> IDENTICAL | tests/probe |
| f02_interface_fn | NE/NE | NE/NE | NE/NE | EQUIVALENT -> EQUIVALENT | tools/probe |
| f04_local_copy_to_ret | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| f05_named_block_loop | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| f06_call_in_loop | NE/NE | EQ/EQ | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| f07_forever_break | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| f08_two_calls_same_fn | NE/NE | EQ/NE | EQ/EQ | DIVERGENT -> IDENTICAL | tests/probe |
| f09_if_formal_ret_literal | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| f10_if_formal_taken | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| f11_foreach_local | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| f12_forever_ret_var | EQ/NE | EQ/NE | EQ/NE | DIVERGENT -> DIVERGENT | tests/probe |
| g01_case_label_match | NE/NE | EQ/NE | EQ/NE | DIVERGENT -> IDENTICAL | tests/probe |
| g02_case_default_match_label | NE/NE | EQ/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| g03_casez | NE/NE | NE/NE | NE/NE | IDENTICAL -> IDENTICAL | tools/probe |
| g04_case_inside | EQ/NE | EQ/NE | EQ/NE | IDENTICAL -> IDENTICAL | tests/probe |
| g05_case_in_loop_default | NE/NE | NE/NE | NE/NE | DIVERGENT -> DIVERGENT | tools/probe |
| g06_case_default_noassign | NE/NE | EQ/NE | EQ/NE | DIVERGENT -> IDENTICAL | tests/probe |

Totals (pristine -> r11u539 -> verified): 34 cells NE -> EQ on the verified binary (32 strict),
0 cells below pristine. r11u539 had 6 strict breaks on this grid (a03 a19 a24 a25 e09 e11), 2
downstream breaks (f07, d08), 1 nondeterministic database (d10) and 2 gate-case breaks (c02, q11).
Downstream over the 128 grid cases on the verified binary: DIVERGENT -> IDENTICAL 32,
IDENTICAL -> IDENTICAL 83, EQUIVALENT -> EQUIVALENT 4, DIVERGENT -> DIVERGENT 9, 0 breaks.
The 68 cmp-equal cases are in tests/probe/v11u539repro/cases/A with LAW files; the 28 others stay in
tools/probe/v11u539repro/cases/A.

## Residues (still not equal, first difference golden vs ours)

| case | first difference |
|---|---|
| d08_wide, d09_wider_lit, d11_wide65, d36_above_int64 (d10_signed_lit_wide: cmp-equal, strict residue) | golden drops the elaborated cont_assign (evalFunc fails on a value over 64 bits or above INT64_MAX); ours folds or keeps it |
| e01_lhs_concat, e03_lhs_implicit, e05_lhs_select | golden folds to UINT:9 size 8 (return width); ours keeps the func_call (the fold sites take only a named target) |
| a10_for_if_return | a return under an `if` inside a for loop: hasReturn does not see it, both binaries fold the pre-loop literal (golden 7) |
| a26_incr_local | `t++` in a loop is not an AssignmentExpression: the law does not see the write, the stale literal stands |
| a05, a23, a27 | the poisoned call reaches the tryEval fold, whose shape differs (int return INT vs UINT, typespec) |
| a09, a21, g02, g03, g05 | case forms the law now abstains on (above): pristine bytes |
| a12, a16, a17, a31, f02, d18, d23, d25, d26, d30, d34 | not this law's: local arrays, generate conditions, port actuals, the unvalued-actual replay, interfaces, octal / enum / nested / package-parameter / unary returns |

## Switch-off identity (verified binary, 188 databases: the 32 implementer cases, the 96 attack cases, 20 random probe cases, 20 random uhdm2rtlil rows x 2 modes; same work paths, old output deleted first)

| config | against | differ |
|---|---|---|
| pristine run twice | itself | 0 of 188 |
| R11U539_OFF=1 | pristine fd1081876 | 0 of 188 |
| R11U539_STATEUNKNOWN_OFF=1 + R11U539_DECLITUINT_OFF=1 | pristine | 0 of 188 |
| R11V539_OFF=1 | r11u539 binary | 1 of 188 (d10: r11u539's database is nondeterministic) |
| R11V539_SAMEVALUE_OFF / LHSSIZE_OFF / UNSUPPORTED_OFF / INT64_OFF | verified | 16 / 20 / 8 / 3, each only its own cells |

## Gate on the verified binary (base fd1081876, against the fd1081876 control rows)

| stage | rows | moved | detail |
|---|---|---|---|
| probe (full) | 35585 | 1 + 93 new | v11u287repro/cases/VM/mi_lit_xor NOT_EQUAL -> STRICT_NOTEQUAL (toward golden); 93 new cases (25 r11u539 + 68 v11u539): EQUAL 70, STRICT_NOTEQUAL 23, NOT_EQUAL 0 |
| uhdm2rtlil, both modes | 3066 | 2 | func_local_array_elem_fold d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 | FuncLocalArrayElemFold d/t, TfItemUnpackedLocal d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| sv-tests | 2346 | 0 | generated/rsd/rsd.sv read TIMEOUT once (Surelog side; control SURELOG_CRASH, re-run alone SURELOG_CRASH) |
| downstream | 1533 | 1 | func_local_array_elem_fold DIVERGENT -> IDENTICAL |

Every mover is one the implementer predicted, plus one probe case toward golden.
