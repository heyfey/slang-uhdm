# v11u497 — adversarial verification of pass 497

Base e7209f124 (v1.88 matrix with passes 494 and 495). Implementer patch /tmp/r11u497.patch
(three laws: § evalFuncLocalLitTs497, § evalFuncFoldRetTs497, § evalFuncXorReduces497).

## Verdict: ACCEPT-WITH-FIX

Three pristine-right -> patched-wrong cells on legal SystemVerilog (k14, k50, h12), plus
over-stamps (a typespec golden does not have) in nine further cells and in two uhdm2rtlil
rows that my own first fix broke; and, found by the master's full gate on the first verified
patch (applied over pass 496), 20 rows of pass 301's family that moved away (16 probe, Surelog
YosysOldOpen x2, uhdm2rtlil AssignTypedefedFunctionCall x2), also wrong in the implementer's
patch. Nine verifier fixes, all inside § evalFuncLocalLitTs497 (src/TaskFuncEmit.cpp), each
under `fixOn(497, "R11V497_<X>_OFF")`:

| switch | rule (ExprEval of the v1.88 UHDM) | cells |
|---|---|---|
| R11V497_DOTCALL_OFF | a call through a hierarchical / interface-port name (`b.f(a)`) is not a func_call reduceExpr evaluates | k14 (pristine EQUAL, patched NOT) |
| R11V497_WIDELIT_OFF | `get_value` refuses a based constant wider than 64 bits: setValueInInstance takes its untyped arm | k50 (pristine STRICT, patched NOT) |
| R11V497_PARAMACT_OFF | a call to a function the DEFINITION declares, whose actual is a declared parameter, runs with the parameter's declared literal (any literal form), not the instance override; a parameter inside an operation, or one declared by an expression, leaves the formal unvalued; a package / $unit function keeps the instance value (r11u232 FA) | h12 (pristine STRICT, patched NOT), h09 h10 k24 k51 over-stamps |
| R11V497_SHADOW_OFF | evalFunc seeds `vars` from the caller scope's param_assigns before its own Variables(), and `emplace` keeps the first entry: a callee's PLAIN assignment to a local whose name the caller chain already stored is not stamped (a declaration initializer, `int k = 0` of a for header, still is: uhdm2rtlil nested_func_loopvar_collision, h21) | h13 h14 h15 k62 k63 |
| R11V497_CALLFAIL_OFF | a call whose evaluation hands back no constant (`leaks_formal`) sets the shared invalidValue: no later call of the same reduced expression runs, and a body's statement list stops after that statement | h04 h18 h19 k42 |
| R11V497_PROGRAM_OFF | no call of a program's continuous assignment is evaluated | k15 |
| R11V497_INCLDEF_OFF | a literal key is a span, shared by every copy of an `include`d function: only the definition whose function the run evaluated is stamped | k25 |
| R11V497_VARINIT_OFF | a module / package / generate / $unit VARIABLE initializer is not a reduced root: `int w = mk();` and `{mk(), 8'd1}` leave mk's `return 6` bare; only a call under an operator runs (`$clog2(8) + mk()`) | r11u301 CV c02 c04 c11 c13-c17 c19 c20, v11u301 VV vv04 vv07 vv09 vv10, r11u183 h15, r10v111 b2 (pristine EQUAL, patched NOT); uhdm2rtlil AssignTypedefedFunctionCall |
| R11V497_NETINIT_OFF | a net declaration assignment runs its call only when the call IS the initializer (`wire [15:0] w = oh(a)` stamped); under an operator it does not (`wire [15:0] w = oh(a) & {16{b}}`), though the same `assign` right-hand side does | v11u497 n01 (pristine EQUAL, patched NOT), n03; Surelog YosysOldOpen omsp_frontend `one_hot16(irq_num) & {16{..}}` |

## Fence breach (implementer)

The implementer's Surelog row list (/tmp/r497m_final2/surelog_list.txt) contains fenced test
F3 by exact name, and their surelog.csv carries its two rows: their verify_golden run dispatched
F3. The patch itself has 0 whole-word hits for F1-F4. Every run here used the list without F3
(81 tests).

## Binaries

Pristine /tmp/pris_e7209f124.bin was deleted from /tmp during the session; pristine was rebuilt
in this worktree from e7209f124's sources: /tmp/v11u497_pris.bin (md5 a962f693). Patched (the
implementer's patch as delivered) /tmp/v11u497_patched.bin (9f950f90). Final (this tree)
/tmp/v11u497_fix8.bin (84d08611; the first delivery was fix6, f1b3eef7). Control /tmp/int495 was gone; /tmp/int496 carries pass 496
and is not this base, so every comparison below is binary against binary on the same rows,
plus the committed v1.87 baselines in results/.

## Reproduction of the implementer's numbers

| set | rows | patched = implementer's final csv | pristine -> patched | pristine -> final | patched -> final | away |
|---|---|---|---|---|---|---|
| probe (cluster + boundary + 191/195 families) | 1652 | 1652 of 1652 | 399 NOT->EQUAL, 53 NOT->STRICT, 1 STRICT->EQUAL | 400 NOT->EQUAL, 52 NOT->STRICT, 1 STRICT->EQUAL | +1 (v11u457 VK vk05 STRICT->EQUAL), 0 lost | 0 |
| of them, r11u191* / r11u195 / v11u195 families | 187 | | | 165 EQUAL, 11 STRICT, 11 NOT | 0 lost | 0 |
| pass-301 family (r11u301, v11u301, r11u183 h15, r10v111 b2) | 245 | | 16 EQUAL->NOT (away) | 1 NOT->STRICT (vv01), 0 away | +16 back, +1 | 0 |
| master gate's 20 rows (16 probe above, YosysOldOpen x2, AssignTypedefedFunctionCall x2) | 20 | | 20 away | 20 at pristine status (STRICT_NOTEQUAL x2, CMP_EQUAL x2, EQUAL x16) | | 0 |
| surelog (81 tests x 2 modes) | 162 | 162 of 162 | 20 ->CMP_EQUAL, 6 ->STRICT | same | 0 changes | 0 |
| uhdm2rtlil (143 tests x 2 modes) | 286 | 286 of 286 | 72 ->CMP_EQUAL, 20 ->STRICT | same | 0 changes | 0 |

Statuses: probe pristine 424 EQUAL / 27 STRICT / 1201 NOT; patched 824 / 79 / 749; final
825 / 78 / 749. Rows equal to their committed v1.87 status: probe 433 -> 823 -> 824 (53 rows
have no v1.87 row); surelog 74 -> 94 -> 94 (24 none); uhdm2rtlil 48 -> 84 -> 84 (144 none).

Intermediate fixes that were measured and refined: fix1-3 lost 12 probe rows (r11u232 FA,
v11u232 FX: parameter default `'0` and a cast around the parameter; then the package
function arm), fix5 lost 4 uhdm2rtlil rows (genvar_nested_func_loopvar,
nested_func_loopvar_collision: the for-header declaration); the final binary loses none.

## Attack grid (87 cases; golden = Surelog v1.88)

EQUAL and STRICT_NOTEQUAL cases on the final binary: tests/probe/v11u497repro/cases (44, LAW
files); the rest: tools/probe/v11u497repro/cases (49). Net-initializer cells added after the
master's gate (pristine / patched / final): n01_netdecl_and EQUAL / NOT / EQUAL, n02_assign_and
NOT / EQUAL / EQUAL, n03_netdecl_bare NOT / EQUAL / EQUAL, n04_assign_bare NOT / EQUAL / EQUAL,
n06_assign_sel_actual_and NOT / EQUAL / EQUAL, n05_netdecl_int_lit slang rejects. The 87
cells below are unchanged between fix6 and fix8. Every case on every binary rc 0 or 3
(slang reject), no timeout, no crash.

| cell | pristine | patched | final |
|---|---|---|---|
| h01_second_operand_unvalued | NOT | EQUAL | EQUAL |
| h02_first_operand_valued | NOT | NOT | NOT |
| h03_depth3_first_operand | NOT | EQUAL | EQUAL |
| h04_plus_two_calls_ports | NOT | NOT | EQUAL |
| h05_xor_two_calls_const | NOT | NOT | NOT |
| h06_plus_two_calls_const | NOT | NOT | NOT |
| h07_second_operand_valued | NOT | NOT | NOT |
| h08_depth3_valued | NOT | NOT | NOT |
| h09_three_inst_param | NOT | NOT | NOT |
| h10_one_inst_param_override | NOT | NOT | NOT |
| h11_param_expr_actual | NOT | NOT | NOT |
| h12_localparam_actual | STRICT | NOT | STRICT |
| h13_same_local_name | NOT | NOT | NOT |
| h14_same_local_name_unvalued | NOT | NOT | EQUAL |
| h15_distinct_formal_same_local | NOT | NOT | NOT |
| h16_distinct_local_same_formal | NOT | NOT | NOT |
| h17_chain6_distinct | NOT | NOT | NOT |
| h18_body_failed_call_stops | NOT | NOT | EQUAL |
| h19_nested_arg_fail | NOT | NOT | EQUAL |
| h20_second_call_after_valued | NOT | NOT | NOT |
| h21_shadow_decl_init | NOT | NOT | NOT |
| h22_shadow_for_init | NOT | NOT | NOT |
| k01_recursion | NOT | EQUAL | EQUAL |
| k02_loop_many | NOT | NOT | NOT |
| k03_loop_lit_in_body | NOT | STRICT | STRICT |
| k04_static_local | NOT | EQUAL | EQUAL |
| k05_struct_ret | EQUAL | EQUAL | EQUAL |
| k06_unpacked_ret | NOT | NOT | NOT |
| k07_string_param | NOT | NOT | NOT |
| k08_real_ret | NOT | NOT | NOT |
| k09_void_func | EQUAL | EQUAL | EQUAL |
| k10_task_initial | EQUAL | EQUAL | EQUAL |
| k11_dpi | NOT | EQUAL | EQUAL |
| k12_class_static | NOT | NOT | NOT |
| k13_pkg_import | NOT | EQUAL | EQUAL |
| k14_iface_port | EQUAL | NOT | EQUAL |
| k15_program | NOT | NOT | NOT |
| k16_genfor_branches | NOT | STRICT | STRICT |
| k17_range_nested | NOT | NOT | NOT |
| k18_module_var_read | NOT | EQUAL | EQUAL |
| k19a_comp_or | NOT | NOT | NOT |
| k19b_comp_and | NOT | NOT | NOT |
| k19c_comp_shl | NOT | NOT | NOT |
| k19d_comp_mod | NOT | NOT | NOT |
| k19e_comp_ashr | NOT | NOT | NOT |
| k19f_comp_sub | NOT | STRICT | STRICT |
| k19g_comp_mul | NOT | STRICT | STRICT |
| k19h_comp_div | NOT | STRICT | STRICT |
| k19i_comp_shr | NOT | NOT | NOT |
| k20_shadow_formal | NOT | EQUAL | EQUAL |
| k21_shadow_modvar | NOT | EQUAL | EQUAL |
| k22_clog2_body | NOT | NOT | NOT |
| k23_bits_body | NOT | NOT | NOT |
| k24_param_override_owner | NOT | NOT | NOT |
| k25_include_two_mods | NOT | NOT | EQUAL |
| k26_macro_lit | NOT | EQUAL | EQUAL |
| k27_macro_func_two_mods | NOT | EQUAL | EQUAL |
| k28_case_gen | NOT | NOT | NOT |
| k29_genfor_bound | NOT | NOT | NOT |
| k30_enum_lit | NOT | EQUAL | EQUAL |
| k31_signed_neg | NOT | EQUAL | EQUAL |
| k32_type_param_local | NOT | NOT | NOT |
| k33_unique_if_case | NOT | NOT | NOT |
| k34_casez | NOT | NOT | NOT |
| k35_break_continue | SL_FAIL | SL_FAIL | SL_FAIL |
| k36_do_while | NOT | EQUAL | EQUAL |
| k37_foreach | NOT | STRICT | STRICT |
| k38_init_from_call | NOT | EQUAL | EQUAL |
| k39_default_formal | NOT | EQUAL | EQUAL |
| k40_xor_body | NOT | EQUAL | EQUAL |
| k41_xnor_body | NOT | EQUAL | EQUAL |
| k42_xor_cont_two | NOT | NOT | NOT |
| k43_xor_gen_tern | NOT | NOT | NOT |
| k44_xor_param | NOT | NOT | NOT |
| k45_inst_override_param_call | NOT | NOT | NOT |
| k46_pkg_ret_two_levels | NOT | NOT | NOT |
| k47_cond_nonreduce_then_lit | NOT | EQUAL | EQUAL |
| k48_ret_name_assign_loop | NOT | NOT | NOT |
| k49_funcs_mutual | NOT | NOT | NOT |
| k50_wide_lit | STRICT | NOT | STRICT |
| k51_two_inst_same_def | NOT | NOT | NOT |
| k52_static_method_param | EQUAL | EQUAL | EQUAL |
| k53_side_effect_modvar | NOT | EQUAL | EQUAL |
| k54_interface_internal | NOT | NOT | NOT |
| k55_genif_per_inst | NOT | EQUAL | EQUAL |
| k62_deep_chain | NOT | NOT | NOT |
| k63_call_tree | NOT | NOT | NOT |

Totals (pristine / patched / final): EQUAL 5 / 25 / 31, STRICT 2 / 6 / 8 (finals include
h12 k50 back), right->wrong 0 / 3 / 0. k35 (`break`/`continue` in a loop): Surelog writes no
database. Grid axes: recursion (k01, k49 mutual), 300000-iteration loop (k02), 1000-iteration
body literal (k03), static local and side effects (k04, k53), struct / unpacked / string /
real returns (k05-k08), void function, task (k09, k10), DPI (k11), class static methods (k12,
k52), package / interface port / program / interface-internal functions (k13 k14 k15 k54),
generate loop / if per instance (k16, k55), nested calls in a range (k17), module variable
reads (k18), compound operators | & <<= %= >>>= -= *= /= >>= (k19a-i), shadowing (k20 k21
h13-h16 h21 h22), $clog2 / $bits (k22 k23), instance overrides (k24 k45 k51 h09-h12),
include / macro (k25-k27), case-generate and generate-loop bounds (k28 k29), enum, negative,
wide literals (k30 k31 k50), type parameters (k32), unique case / casez / do-while / foreach
(k33 k34 k36 k37), initializer calls, default formals (k38 k39), XOR / XNOR in bodies,
continuous assignments, generate conditions and parameters (k40-k44, h05), call order and
failed calls (h01-h08, h17-h20), 20-deep chain and 16383-call tree (k62 k63).

## Residues (final binary, grid; first differing object)

1. Elaborated cont_assign fold constant (value or typespec owner): h02 h07 h08 h13 h15 h16
   h17 h21 h22 k19a-e k19i k23 k33 k46 k48 k49 k62 k63 (19 cells), and the instance fold with
   the declared parameter (h09 h10 k24 k45 k51: golden's u1 folds to the declared-arm literal).
2. param_assign fold of a call (k06 k07 k08 k44).
3. Pre-existing cont-assign actual stamps (h05 h06 h20: pristine stamps them too; k42 the
   ref_obj actual `a` golden types).
4. Range / generate-header evaluation objects (k17 k28 k29).
5. One each: k02 (the replay's 200000-step cap stops before `t = 5`; golden stamps it), k12
   (class static method call), k15 (program object), k22 ($clog2 local), k32 (type-parameter
   local net), k34 (casez), k54 (interface port var), h11 (operation over a parameter).

## Switch-off and identity checks (final binary; 223 sources: 163 grid = my 87 + the
implementer's 76, 20 random probe cases, 20 random uhdm2rtlil tests x 2 modes; one -o path,
deleted before each run)

Final binary fix8, 472 sources: 412 grid (every dut.sv under tests/ and tools/probe/v11u497repro,
r11u497repro, tests/probe/r11u301repro and v11u301repro), 20 random probe cases, 20 random uhdm2rtlil
tests x 2 modes.

| configuration | compared with | identical |
|---|---|---|
| R11U497_OFF=1 | pristine | 472 of 472 |
| R11U497_EVALLOCAL_OFF + FOLDRETTS_OFF + XORGATE_OFF | pristine | 472 of 472 |
| R11V497_OFF=1 | patched (implementer's) | 472 of 472 |
| patched, R11U497_OFF=1 | pristine | 472 of 472 |
| final | patched | 435 of 472 (37 grid differ) |

Each switch alone, databases that differ from the final binary's (grid / probe / uhdm2rtlil):
R11U497_EVALLOCAL_OFF 137/0/4, R11U497_FOLDRETTS_OFF 54/0/2, R11U497_XORGATE_OFF 1/0/0,
R11V497_SHADOW_OFF 6/0/0, WIDELIT_OFF 1/0/0, DOTCALL_OFF 1/0/0, PARAMACT_OFF 7/0/0,
PROGRAM_OFF 1/0/0, INCLDEF_OFF 1/0/0, CALLFAIL_OFF 5/0/0, VARINIT_OFF 14/0/0, NETINIT_OFF
1/0/0. Return codes over 8968 runs: 0 (8892) or 3 = slang reject (76); no timeout, no crash.

## Wall time (seconds, two runs each; binary fix6 — fix7/fix8 add one path walk per
variable / net initializer call)

| design | pristine | patched | final |
|---|---|---|---|
| Tnoc | 36.6, 36.0 | 33.5, 36.8 | 37.4, 36.6 |
| Earlgrey_0_1 | 8.7, 12.1 | 11.2, 11.1 | 11.0, 9.0 |

Largest grid case (k02, 300000 iterations): 0.13 s pristine, 0.19 s patched and final.

No tests/sweep.sh run (the master runs the gate at landing); no sv-tests or downstream stage.
