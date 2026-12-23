# v11u519 — verification of pass 519 (six laws: function-run stamps, typed call-valued parameters, three spans)

Final base **6a1c95e87** (v1.88 matrix: passes 494-517 landed). Implementer patch /tmp/r11u519.patch
(made against 0543368e9), applied at 733379ff0, rebased onto 0e5518acd (pass 516; one conflict in the
return arm of `stampEvalFuncLocals497`: § evalFuncRetFillReached516's fill block kept first, then
§ evalFuncNestedRetTs519's typespec choice replaces the plain `put(r, tsOfVar(tf->Return()))`), then onto
6a1c95e87 (pass 517, applied cleanly). Verified patch /tmp/r11u519.verified.patch = `git diff 6a1c95e87`
of /tmp/wt_v11u519b. No source change beyond the implementer's (rebase only). Pristine =
/tmp/pris_6a1c95e87.bin (md5 d8ac2bcb9c1ab569e700acb204ba8ed7); verified binary md5
710e71f183e60ea5e7ee9b7a678bfab7 (Release, in-tree deps). Verdict = uhdm-cmp, then uhdm-strictcmp;
golden = Surelog v1.88 with the check_probe.py arguments.

## Verdict: ACCEPT

No pristine-right, patched-wrong cell on 90 attack cases, the implementer's 42 grid cases, 237
residue cases of passes 497/515/516 and 20 random probe cases; no row away on any gate stage.

## Full stage at 6a1c95e87 (verified binary against the master's control rows of 6a1c95e87)

| stage | result | movers |
|---|---|---|
| probe (34165 cases) | EQUAL 30969, STRICT_NOTEQUAL 2042, NOT_EQUAL 1154 (as the control) | regressions 0; 23 conversions STRICT_NOTEQUAL -> EQUAL (r11u515 P/p04, P/p05 as claimed, plus r10uvm60 b6_reached, r11u131 qc/q01 q03 q04, r11u141verify c03_iface_param, r11u167 rs/r09, r11u173verify c03_member_arg_user_fn, r11u177verify B/b01 b04 b05, r11u195 S/s05 s14 s24, r11u236 N/n10, r11u246 PA/p02 p03, r11u500 TB/tb26, r11v131 qc/c15, r11v21 v15, v11u264 VR/vr31, v11u500 a35); 7 changes toward (one differing object fewer: r11u137 fc06, r11u294 ps25, r11u497 A/a03, r11u515 CA/p04, r11u516 F/f04, r11v131 d12, v11u294 vs16); 98 new cases (35 r11u519 + 63 v11u519) all EQUAL |
| uhdm2rtlil (both modes) | CMP_EQUAL 1164 / 1160 | regressions 0; 16 conversions STRICT_NOTEQUAL -> CMP_EQUAL = exactly the claim (function_loop, func_forloop_onehot, many_functions, ReturnFunctionCall, func_clog2_const_eval, always_comb_attribute_instance, lrm_for_multi_init_step, function_signed_implicit_port, d/t) |
| Surelog suite minus the fenced tests (794 tests, both modes) | as the control | regressions 0, conversions 0, changes 0 |
| sv-tests (2346) | EQUAL 1931, DIFFERENT 10 | regressions 0, conversions 0, changes 0 |
| downstream (1533) | IDENTICAL 1327, EQUIVALENT 81, DIVERGENT 35, STATUS_DIFF 22 | 0 verdict changes against the control; not identical and not excused 0 |

The 23 probe conversions are typed call-valued parameters (§ typedParamFoldTs519) the implementer's
606-case sample did not include; each was STRICT_NOTEQUAL line/file/fullname/depth(1-4) at the base.

## Switch-off identity

- `R11U519_OFF=1` = pristine bytes on all 42 implementer grid cases, the 90 attack cases, 237 residue
  cases (tools/probe r11u497, v11u497, r11u515, v11u515, r11u516, v11u516), 20 random probe cases
  (seed 519) at both 733379ff0 and 6a1c95e87, and on 20 random uhdm2rtlil tests x 2 modes at 733379ff0
  (same work-directory path, wiped before each binary).
- Each `R11U519_<LAW>_OFF` alone restores the pristine bytes on its own grid, except where a case
  exercises two laws: T t12 (also RETNAMETS, as the implementer states), the FN attack cases (they
  declare `localparam int P = f(..)`: RETNAMETS + TYPEDPARAMTS), FD e09 (FORDECLLIST + TYPEDPARAMTS),
  R q07 (NESTRETTS + TYPEDPARAMTS).
- Random uhdm2rtlil: the patched binary moves const_fold_func d/t only (RETNAMETS; CMP_NOTEQUAL on
  both, dump-identical: typespec identity).

## Attack grid (tools/probe/v11u519repro/cases; EQUAL cases moved to tests/probe/v11u519repro/cases)

pristine 6a1c95e87 -> verified binary; W = not equal, R = EQUAL.

| law | W->R (the law works) | R->R | W->W (residue) |
|---|---|---|---|
| § blockAttrSkipsToBegin519 | b02 fork, b03 generate if, b04 function body, b05 if/else branches, b07 valued multi-line attribute, b08 fork join_none + nested begin, b09 task body, b11 for body, b12 generate for | b01 named block, b10 named begin + named fork (untouched) | b06 `lbl : (* a *) begin` (labelled: abstains; NOT_EQUAL both, same bytes) |
| § forInitDeclListSpan519 | e02 two runs, e03 run starting at the 2nd declarator, e04 integer, e05 int unsigned, e06 three over three lines, e07 task body, e11 generate scope | - | e01 byte, e08 bit [3:0], e10 longint (NOT_EQUAL both: decompile of the loop bound, dump diff 34->18, 36->20, 34->18 toward), e09 in a function folded by a parameter (63->33 toward) |
| § evalFuncRetNameTs519 | g_int g_integer g_byte g_shortint g_longint g_bit8 g_logic8 g_uint g_reg4 g_sbit | g_typedef, g_task_out_same_name (a local besides f), g_two_funcs_same_local (f called from g's run) | g_enum, g_struct (member writes), g_pkg_static (static package function, integer loop var): dump diff unchanged |
| § evalFuncNestedRetTs519 | q01 three levels, logic | q04 with arguments, q05 module int | q02 byte/int/logic chain, q08 bit under logic: the moved typespec sits on a constant golden does not write (neutral); q07 fold through a typed parameter (10->8 toward); q06 shortint SNE fullname same bytes; q03, q09, q10, q11 callee in another package (imported or qualified): stamp not reached, bytes identical to pristine |
| § typedParamFoldTs519 | integer byte shortint longint bit [7:0] int unsigned int signed, f returning logic [7:0] into `int` P, interface (one and two instances, one overridden), `$unit` function, two modules with P/f of the same name, parameter-port call `#(parameter int P = p::f(1))`, package function with a `return t` local, two parameters folding the same call, P used in a range, `.P(Q)` with Q folded, two instances one overridden | v_defparam (defparam'd constant: abstains), v_pkg_param (package parameter) | v_logic8 (logic [7:0] P, int return: abstains, SNE type same bytes), v_ret_bit_param_logic (abstains), v_assign_other_scope (P read by `assign` in a generate scope: 20->18 toward, SNE line), v_gen_param (14->12 toward), v_typedef_param, v_struct_param, v_real_param, v_defparam_call (dump unchanged or identical) |
| § tfItemSignedDimSpan519 | u01 two names, u03 parameter range, u05 task output, u07 interface task unsigned, u09 inout, u10 two packed dims, u12 second formal | u04 `reg signed [7:0]` (keyword type, untouched), u08 module non-ANSI port (untouched) | u06 package function (16->4 toward, NOT_EQUAL); u11 `input unsigned a;` (no dimension: abstains); u02 unpacked non-ANSI formal (slang-uhdm rejects, both) |

Residue sets of the earlier passes (tools/probe r11u497/v11u497/r11u515/v11u515/r11u516/v11u516,
237 cases): 1 W->R, 8 R->R, 224 W->W; 4 W->W move: v11u497 k45_inst_override_param_call toward (48->44),
r11u497 B/b15, v11u497 k48, v11u515 A/a23 dump-identical (typespec identity). v11u497 k35 has no golden
(Surelog killed) on either binary.

## Residues and risks, ranked

1. § evalFuncNestedRetTs519 picks the callee by NAME in the caller's scope listing (`t2->VpiName() ==
   os->name`). A callee in another package with a same-named function in the caller's scope (q09)
   would take the wrong return type, but the stamp is not reached there today (q03, q09-q11 bytes
   identical to pristine). If a later pass makes cross-package returns reach the stamp, match the
   callee by file and line as `tfOf` does.
2. Typed parameters the replay leaves at the parameter's own typespec: generate scope (t11, v_gen_param),
   `assign y = P` in another scope (v_assign_other_scope), typedef/struct/real types.
3. For-init lists of non-int keyword types (byte, bit vector, longint, logic): the loop-bound
   decompile, not the span (e01 e08 e10, d04).
4. The implementer's residues (ArrayExprFuncArg, func_longint_lcg_eval, func_pow_64bit_eval,
   FuncStruct and the not-attempted sub-clusters) are unchanged.
