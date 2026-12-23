# v11u537 — adversarial verification of pass 537 (r11u537)

Base 9e7fd8fa6 (the v1.88 matrix, passes 494-535), the implementer's patch applied unchanged.
Verified binary = the r11u537 patch as delivered (no verifier change to src/).

## Verdict: ACCEPT

No pristine-right -> patched-wrong cell on 214 attack cells (107 cases x 2 modes), no
regression on any full stage, every claimed number reproduced.

Direction in every note: golden = Surelog v1.88 (LHS); ours = RHS. d = default, e = -elabuhdm.

## Reproduction (verified binary vs the control rows at 9e7fd8fa6)

| stage | run | moved toward golden | moved away |
|---|---|---|---|
| probe (full, 35492 cases incl. 101 new) | EQUAL 32451, STRICT_NOTEQUAL 2135, NOT_EQUAL 906 | 13: 10 NOT_EQUAL -> EQUAL, 3 NOT_EQUAL -> STRICT_NOTEQUAL | 0 |
| uhdm2rtlil (1533 tests x 2 modes) | | 11 CMP_NOTEQUAL -> CMP_EQUAL, 6 CMP_NOTEQUAL -> STRICT_NOTEQUAL | 0 |
| Surelog suite (879 tests x 2 modes, fenced names dropped) | | ArrayVarName d/t CMP_NOTEQUAL -> CMP_EQUAL, EvalFunc d/t STRICT_NOTEQUAL line -> CMP_EQUAL | 0 |
| sv-tests (2346) | EQUAL 1936, DIFFERENT 5 | 0 | 0 (0 changes) |
| downstream (1533) | IDENTICAL 1368, EQUIVALENT 66, DIVERGENT 21, STATUS_DIFF 10, SLANG_REJECT 66, SURELOG_FAIL 2 | 0 | 0 (0 verdict changes; not identical and not excused = 0) |

- uhdm2rtlil: exactly the claimed 17 rows (PatternAsFunctionArgument, PatternInFunction,
  package_task_func, unpacked_2d_row_port_actual d/t, StructLocalParam t, StructParameter t,
  struct_param_field_wide t -> CMP_EQUAL strict equal; foreach_index_signed_shift d/t type,
  pkg_param_table_varselect_partsel d/t fullname, typaram_sig_header_localparam d/t line ->
  STRICT_NOTEQUAL).
- Surelog suite: exactly the claimed 4 rows.
- Probe: the claimed 7 (r11u137repro/grid/eb/eb02_func_local_array, r11u139netbind/cases/ca/
  c06_structparam_member, r11u183dec/cases/b/s02, r11u192repro/evidence/residue/pat_m02,
  v11u301repro/cases/VC/vc06_paren_param_width_ctl -> EQUAL; pat_m04, pat_m05 -> STRICT endcol)
  plus 6 the implementer's 1272-case sample did not hold: r11u157hp/cases/g1/c02_contrhs,
  r11u192repro/evidence/residue/pat_m03, r11u274repro/cases/MR/mr09, mr10,
  r11u281repro/cases/TI/i01_local_tp_struct -> EQUAL; v11u435repro/cases/VM/vm14 ->
  STRICT_NOTEQUAL value.
- The implementer's 35 gate cases: 25 EQUAL, 10 STRICT_NOTEQUAL (B b01-b07 fullname, D d04 d06 d09
  file), as claimed. Their grid (51 sources, both modes): every cell as the README states.

## Switch-off identity

326 runs (the implementer's 51 grid sources, this pass's 92 first-round attack sources, 20 random
probe cases; both modes; one output path, deleted before each run):
`R11U537_OFF=1` = pristine bytes on 326 of 326. 138 runs differ pristine -> patched; each one is
switched back to pristine bytes by exactly one `R11U537_<X>_OFF` and left unchanged by the other five
(PATELEM 44, TERNARMCALLS 20, MODMEMBERTS 18, TOPPORTBOUND 24, VARUNPACKBOUND 24, DEFENUMOV 8);
the 188 unchanged runs are unchanged under every switch.
20 random uhdm2rtlil rows: not run separately; the full uhdm2rtlil stage above moved only the 17
attributed rows.

Instrumentation findings (bytes unaffected): § evalFuncTernArmCallsTs537's firings print as
`§ evalFuncPatElemTs537` in `R11U537_TRACE` (both laws feed `keys537`; the trace in `one537`
names only the pattern law), and § patMemberReadModTs537 has no `lawTrace`.

## The two Surelog sites the claim left open

§ topPortBoundIntParamTs537 and § elabVarUnpackedBoundIntParamTs537 have one producer:
CompileHelper::compileExpression's identifier arm (third_party/Surelog/src/DesignCompile/
CompileExpression.cpp:3480 `case VObjectType::slStringConst`). With `Reduce::Yes` and an
instance, the name's value comes from `instance->getValue(name)` (:3637-3638). When no binding
is found, the value is written as a fresh constant, and **only when the Value is signed** it gets
a bare ref_typespec (no fullname, no parent span) to a new span-less `int_typespec` with
`VpiSigned(true)` (:3823-3836). The elaborated port copy and the elaborated array_var's unpacked
range are both compiled through this arm against the instance, so both carry the same payload as
§ elabPortBoundIntParamTs109's child port copy.
The grid agrees: `int` / `int signed` get the ref; `int unsigned`, `shortint`, `byte`,
`longint`, `integer`, `bit [7:0]`, untyped and a based-literal initializer get none (pristine
already right, the laws abstain). `logic signed [31:0]` also gets the ref in golden (C c1_signed32,
U u1_signed32: golden `ref_typespec -> int_typespec vpiSigned:1` on the bound). The laws' `int`
keyword filter leaves it unstamped, so that cell is a residue, not a break.

## Attack grid (tools/probe/v11u537repro/grid2.sh; 107 cases)

Cells (both modes): law 54, moved (wrong -> STRICT) 11, residue 105, same 44, **BREAK 0**.
Per group: P (pattern element) law 4, moved 7, residue 31, same 2; T (ternary arm calls) law 8,
residue 16, same 2; M (module/$unit member typespec) law 10, residue 12, same 6; C (top port
bound) law 18, residue 10, same 16; B (overridden enum def Rhs) moved 4, residue 20, same 2;
U (array_var unpacked bound) law 14, residue 16, same 16.

Residue cells where a law fires were checked object by object. The script compares every constant
(span, size, value, typespec actual) of golden, pristine and patched, and lists each typed
constant the patch adds that golden lacks:

- 0 new wrong objects in the module, interface and $unit cells.
- 5 cells where a package parameter's fold returns the stamped literal itself (P p07; T t05 t15
  t20 t21): golden's literal object IS the param_assign Rhs (size 32, typed by the PARAMETER's
  typespec). Ours keeps two objects, and the patch types the elaborated package body's copy with
  the return/local typespec. This is the same face as the implementer's T t02-t06 / D d05
  residue (object sharing). Pristine was wrong (bare) and patched is wrong (another typespec), so
  it is not a break. It stays recorded here as the moved-wrong risk for whoever builds the
  sharing.

| case | d: pristine -> patched | e: pristine -> patched | cell |
|---|---|---|---|
| B/b11_ovr_enum_name | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b12_ovr_cast_expr | NOT_EQUAL -> STRICT: | NOT_EQUAL -> STRICT: | moved |
| B/b13_default_cast | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b14_import_bare_default | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b15_one_ovr_one_not | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b16_mod_enum | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| B/b17_defparam | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b18_ovr_positional | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b19_other_param_ovr | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b20_ovr_used_by_localparam | STRICT: -> STRICT: | STRICT: -> STRICT: | residue |
| B/b21_unit_enum | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| B/b22_ovr_arith | NOT_EQUAL -> STRICT: | NOT_EQUAL -> STRICT: | moved |
| B/b23_two_enum_params | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| C/c1_byte | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c1_integer | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c1_intsigned | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c1_intunsigned | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c1_longint | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c1_shortint | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c1_signed32 | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| C/c1_untyped | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c20_expr_bound | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c21_unpacked_port | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| C/c22_two_dims | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c23_nonansi | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c24_pkg_param | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| C/c25_imported_param | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| C/c26_right_bound | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c27_two_tops | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c28_bit_port | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| C/c29_wire_port | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c30_implicit_port | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c31_top_and_child | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c32_int_param_used_twice | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| C/c34_based_init | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m01_iface_typedef | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| M/m02_two_mods_same_name | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| M/m03_nested_member | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m04_unit_and_pkg_same_name | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| M/m05_genblk | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m06_param_to_child | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m07_int_member | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| M/m08_two_insts_override | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m09_pkg_control | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| M/m10_member_in_expr | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| M/m11_unit_typedef_child | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| M/m12_param_width_two_inst | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| M/m13_typedef_member | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| M/m14_same_child_twice | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p01_var_index | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p02_nested_pattern | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p03_default_pattern | STRICT: -> STRICT: | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p04_desc_range | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p05_reassigned | NOT_EQUAL -> STRICT: | NOT_EQUAL -> STRICT: | moved |
| P/p06_elem_written | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p07_pkg_localparam | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p08_param_operand | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p09_sum_elems | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| P/p10_loop_index | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p11_two_calls | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| P/p12_logic_elems | NOT_EQUAL -> STRICT: | NOT_EQUAL -> NOT_EQUAL | moved / residue |
| P/p13_iface_func | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p14_local_stored | NOT_EQUAL -> STRICT: | NOT_EQUAL -> STRICT: | moved |
| P/p15_two_funcs_same_local | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| P/p16_param_call | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p17_unpacked_logic_formal | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p18_index_param | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p19_pattern_formal_var_idx | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| P/p20_pattern_cast_elem | NOT_EQUAL -> STRICT:type | NOT_EQUAL -> NOT_EQUAL | moved / residue |
| P/p21_unsized_elem | NOT_EQUAL -> STRICT:fullname | NOT_EQUAL -> NOT_EQUAL | moved / residue |
| P/p22_neg_elem | STRICT:file -> STRICT:file | STRICT:file -> STRICT:file | residue |
| T/t11_calls_both_arms | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t12_nested_ternary_rec | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t13_call_in_cond | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t14_mod_recursive | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| T/t15_ret_and_assign | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t16_fib | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| T/t17_rec_int_ret | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| T/t18_param_cond | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t19_rec_false_literal | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| T/t20_rec_called_twice | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t21_untaken_call_side | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t22_iface_rec | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| T/t23_rec_contassign | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u1_bit8 | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_byte | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_integer | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_intunsigned | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_longint | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_shortint | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u1_signed32 | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u1_untyped | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u20_body_localparam | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u21_int_elem | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u22_wire_array | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u23_genblk | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u24_pkg_param | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u25_struct_elem | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u26_expr_bound | EQUAL -> EQUAL | EQUAL -> EQUAL | same |
| U/u27_both_bounds | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u28_child_two_inst | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u29_always_var | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u30_unpacked_bit | NOT_EQUAL -> EQUAL | NOT_EQUAL -> EQUAL | law |
| U/u31_iface | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u32_based_init | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u33_func_local | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |
| U/u34_neg_param | NOT_EQUAL -> NOT_EQUAL | NOT_EQUAL -> NOT_EQUAL | residue |

## Residues (first differing object, golden vs ours)

- P p01 p19 (index from a formal), p06 (element overwritten: golden still types the PATTERN's
  operand, and so does the law), p10 (loop index), p13 (interface function), p17 (logic [3:0]
  formal): the stamp is golden. Next face: the elaborated fold or the tail typespec's ranges.
- P p02 (nested pattern), p04 (`[1:0]`), p08 (parameter operand), p18 (index = parameter): the law
  abstains, golden types the operand.
- P p07, T t05 t15 t20 t21: the package shared-literal face above.
- T t11 (calls in both arms), t12 (nested `?:`), t13 (call in the condition), t18 (parameter
  condition): the law abstains. t22 (interface cont_assign recursion): stamp right, next face elsewhere.
- M m03 (nested member `P.x.y`), m06 (member read as an instance override actual), m08 m12
  (per-instance value / width), m14 (one definition, two instances): the law abstains or the
  read is not a cont_assign Rhs. m05 (generate block): stamp right, next face elsewhere.
- C c1_signed32 / U u1_signed32: `logic signed [31:0]` bound, golden typed (see the Surelog site).
- C c21 (unpacked port dimension), c24 (`pk::W`), c28 (`bit` port), c34 (based initializer);
  U u22 (wire array), u24 (`pk::R`), u25 (struct element), u31 (interface), u32 (based
  initializer), u33 (function local), u34 (negative bound: stamp right, next face elsewhere).
- B: b02-b05 b07 b11 b13-b15 b17-b20 keep the existing fullname residue (`work@top.u.p::e_t` vs
  `p::e_t`); b12 b22 (override by a cast) move NOT_EQUAL -> STRICT fullname; b21 ($unit enum) and
  b23 (two enum parameters) are NOT_EQUAL with nothing changed.

## Downstream verdict on every attack case

All 158 sources (this pass's 107, the implementer's 51) through
scripts/downstream_uhdm2rtlil.py with both binaries: 0 verdict changes (IDENTICAL 148, DIVERGENT 8,
EQUIVALENT 1, STATUS_DIFF 1 on both: the STATUS_DIFF is T t22, a CRASH on the slang lane with
both binaries).

## Gate copies

tests/probe/v11u537repro/cases: 66 cases (every attack case whose default-mode cell is EQUAL or
STRICT on the verified binary), LAW file = the law of its group. scripts/check_probe.py
`--filter '^(r11u537repro|v11u537repro)/'`: 101 cases, EQUAL 74, STRICT_NOTEQUAL 27 (this
pass: 49 EQUAL; 17 STRICT: fullname 11, type 3, file 2, line 1). The NOT_EQUAL residue cases stay
in tools/probe/v11u537repro/cases.
