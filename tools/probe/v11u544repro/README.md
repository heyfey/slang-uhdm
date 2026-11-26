# v11u544: verification of pass 544 (four laws in src/ExprEmit.cpp)

Verifier pass. Verdict: **ACCEPT-WITH-FIX**. Final base fd6796083 (passes 543 and 541 landed; the
implementer's patch was taken at c862089fc and rebased by the verifier, no conflict in src/).
Pristine binary = fd6796083's. Direction in every note: golden = Surelog v1.88.

## Reproduction (implementer's grid, tests/probe/r11u544repro + tools/probe/r11u544repro, 64 cases)

Reproduced cell for cell: g27 17 cells 3 -> 16 EQ (n strict NE, o residue), g14 17 cells 1 -> 13,
g21 7 cells 1 -> 2, g14c / g28 / g31 0 moved.  Citations checked: CompileHelper.cpp:6048-6080
(the operand walk, `if (invalidValue) return` after `adjustOpSize`), :5567-5579 (the
`uhdmarray_typespec` arm), :4620 (`compileTfCall`), NetlistElaboration.cpp:1527-1530 (`Reduce::Yes`),
UHDM templates/ExprEval.cpp:5615 (vpiCastOp), :5664 (type parameter by name), :5797-5800
(64-bit mask), :5858-5927 (logic arm).  All accurate.

## Breaks found and fixed (pristine right, patched wrong)

| case | law | what broke | fix (switch) |
|---|---|---|---|
| A/a02_wide_unp | § patOpSizeRun544 | `typedef logic [99:0] wt [3]; v = '{1, 2, 3}`: patched sized operands 1, 2 at 100; golden 64.  The walk returns after sizing an operand wider than 64 bits (`shift >= 64`, CompileHelper.cpp:6073-6075) | an operand sized over 64 bits ends the run (`R11V544_WIDEOP_OFF`); also a38 (65 bits) |
| A/a16_unp_struct_elem | § patOpSizeRun544 | `localparam st_t SP = '{4'd1, 4'd2}; a = '{SP, 8'd5, SP}` (unpacked array of a packed struct): patched sized the third operand; golden does not (cmp EQ -> NE).  A packed-struct parameter initialized by a pattern does not reduce | `patOpReduces544` refuses a packed-STRUCT parameter whose declared initializer is an assignment pattern (`R11V544_STRUCTPARAM_OFF`).  Measured boundary: a literal-initialized struct (a35), a union (a42) and a packed-array pattern parameter (a36) do reduce and stay sized |

And one wrong -> wrong-differently cell of § patOpUnpackedElemWidth544, fixed because the law's own
rule was wrong: a typedef OF a typedef of an unpacked array (`typedef int row_t [2][2]; typedef row_t
tab_t;`, a14; three levels, a39) was sized 128, golden 32.  The alias chain is now unwrapped before
the dimensions collapse (`R11V544_ALIASCHAIN_OFF`).  Both cells still NE on other fields (residue:
tab_t's array_typespec span / TypedefAlias).

## Attack grid (tools/probe/v11u544repro/cases, EQ cases moved to tests/probe/v11u544repro/cases)

100 cases: A positional patterns (42), B casts in port actuals (42), C gen-block calls (16).
Final binary against the fd6796083 pristine: wrong -> right 26, right -> wrong 0, changed but
still not equal 10 (all closer to golden by dump-diff distance, a11 equal distance), unchanged 64.
Columns: pristine / patched cmp/strict; switches that change the patched bytes
(PATSIZERUN PATUNPELEMW CONNCASTFOLD DEFGENCALLARGS R11V544_OFF).

| case | pristine | patched | class | switches |
|---|---|---|---|---|
| A_a01_mixed_net | NE/NE | EQ/EQ | wrong>right | 1.... |
| A_a02_wide_unp | EQ/EQ | EQ/EQ | same | ....1 |
| A_a03_wide_packed | NE/NE | NE/NE | same | ..... |
| A_a04_w64_packed | NE/NE | NE/NE | same | ..... |
| A_a05_loop_func | NE/NE | NE/NE | same | ..... |
| A_a06_pkg_func | NE/NE | NE/NE | same | ..... |
| A_a07_struct_param | NE/NE | NE/NE | same | ..... |
| A_a08_big_param | NE/NE | NE/NE | same | ..... |
| A_a09_xlit | EQ/EQ | EQ/EQ | same | ..... |
| A_a10_enum | EQ/EQ | EQ/EQ | same | ..... |
| A_a11_ternary | NE/NE | NE/NE | chg | 1.... |
| A_a12_port_actual | NE/NE | NE/NE | same | ..... |
| A_a13_repl_default | NE/NE | NE/NE | same | ..... |
| A_a14_td_of_td_2d | NE/NE | NE/NE | chg | .1..1 |
| A_a15_anon_2d | EQ/EQ | EQ/EQ | same | ..... |
| A_a16_unp_struct_elem | EQ/NE | EQ/NE | same | ....1 |
| A_a17_override | NE/NE | EQ/EQ | wrong>right | 1.... |
| A_a18_genvar | NE/NE | NE/NE | same | ..... |
| A_a19_always_packed | EQ/EQ | EQ/EQ | same | ..... |
| A_a20_func_ret | EQ/NE | EQ/NE | same | ..... |
| A_a21_var_init | NE/NE | NE/NE | same | ..... |
| A_a22_unbased_mid | NE/NE | NE/NE | same | ..... |
| A_a23_cast_elems | EQ/EQ | EQ/EQ | same | ..... |
| A_a24_sysfunc | EQ/EQ | EQ/EQ | same | ..... |
| A_a25_concat_sel | EQ/EQ | EQ/EQ | same | ..... |
| A_a26_unp_enum | NE/NE | NE/NE | same | ..... |
| A_a27_real_param | NE/NE | NE/NE | same | ..... |
| A_a28_unp_td_3d | NE/NE | EQ/EQ | wrong>right | .1... |
| A_a29_unp_td_of_unp_td | NE/NE | NE/NE | chg | .1... |
| A_a30_pkg_unp_td | NE/NE | NE/NE | chg | .1... |
| A_a31_signed_param_mid | NE/NE | NE/NE | same | ..... |
| A_a32_param_of_enum_type | EQ/EQ | EQ/EQ | same | ..... |
| A_a33_iface_scope | EQ/EQ | EQ/EQ | same | ..... |
| A_a34_unp_struct_target | NE/NE | NE/NE | same | ..... |
| A_a35_struct_param_lit | NE/NE | EQ/NE | wrong>right | 1.... |
| A_a36_packed_arr_param_pat | NE/NE | EQ/NE | wrong>right | 1.... |
| A_a37_wide_struct_target | NE/NE | NE/NE | same | ..... |
| A_a38_w65_unp | EQ/EQ | EQ/EQ | same | ....1 |
| A_a39_td_chain3 | NE/NE | NE/NE | chg | .1..1 |
| A_a40_td_of_td_1d_rows | NE/NE | NE/NE | chg | 1.... |
| A_a41_struct_param_first_packed | NE/NE | NE/NE | same | ..... |
| A_a42_union_param | NE/NE | NE/NE | chg | 1.... |
| B_b01_param_plus | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b02_param_expr | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b03_unsigned_param | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b04_td_signed_lit | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b05_enum | NE/NE | NE/NE | same | ..... |
| B_b06_struct | NE/NE | NE/NE | same | ..... |
| B_b07_unsigned_kw | NE/NE | NE/NE | same | ..... |
| B_b08_signed_kw | NE/NE | NE/NE | same | ..... |
| B_b09_byte | NE/NE | NE/NE | same | ..... |
| B_b10_integer | NE/NE | NE/NE | same | ..... |
| B_b11_shortint | NE/NE | NE/NE | same | ..... |
| B_b12_longint | NE/NE | NE/NE | same | ..... |
| B_b13_w70 | NE/NE | NE/NE | same | ..... |
| B_b14_w64 | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b15_td_net | EQ/EQ | EQ/EQ | same | ..... |
| B_b16_nested_plus | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b17_concat | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b18_neg | NE/NE | NE/NE | same | ..... |
| B_b19_neg_result | NE/NE | NE/NE | same | ..... |
| B_b20_localparam | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b21_wparam | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b22_ternary | NE/NE | NE/NE | same | ..... |
| B_b23_bit_td | NE/NE | NE/NE | same | ..... |
| B_b24_tp_int | NE/NE | NE/NE | same | ..... |
| B_b25_func | NE/NE | NE/NE | same | ..... |
| B_b26_func_plus | NE/NE | NE/NE | chg | ..1.. |
| B_b27_two_inst | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b28_genvar | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b29_integer_param | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b30_implicit_param | NE/NE | NE/NE | same | ..... |
| B_b31_signed_td | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b32_positional | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b33_trunc | NE/NE | NE/NE | same | ..... |
| B_b34_td64 | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b35_td100 | NE/NE | NE/NE | same | ..... |
| B_b36_pkg_td | NE/NE | NE/NE | chg | ..1.. |
| B_b37_unsigned_param_bare | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b38_int_kw_expr | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b39_tp_struct | NE/NE | NE/NE | same | ..... |
| B_b40_big_val | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b41_cast_in_cast | NE/NE | EQ/EQ | wrong>right | ..1.. |
| B_b42_def_view_param_override | NE/NE | EQ/EQ | wrong>right | ..1.. |
| C_c01_zero_args | EQ/EQ | EQ/EQ | same | ..... |
| C_c02_one_arg | EQ/EQ | EQ/EQ | same | ..... |
| C_c03_three_args | EQ/EQ | EQ/EQ | same | ..... |
| C_c04_named | NE/NE | NE/NE | same | ..... |
| C_c05_genfor | EQ/EQ | EQ/EQ | same | ..... |
| C_c06_gencase | EQ/EQ | EQ/EQ | same | ..... |
| C_c07_default_arg | EQ/EQ | EQ/EQ | same | ..... |
| C_c08_empty_arg | EQ/NE | EQ/NE | same | ..... |
| C_c09_nested_block | EQ/EQ | EQ/EQ | same | ..... |
| C_c10_task | NE/NE | NE/NE | chg | ...1. |
| C_c11_call_in_call | EQ/EQ | EQ/EQ | same | ..... |
| C_c12_void_stmt | NE/NE | EQ/EQ | wrong>right | ...1. |
| C_c13_else_branch | EQ/EQ | EQ/EQ | same | ..... |
| C_c14_expr_args | EQ/EQ | EQ/EQ | same | ..... |
| C_c15_two_instances | NE/NE | NE/NE | same | ..... |
| C_c16_hier_call | EQ/EQ | EQ/EQ | same | ..... |

## Residues (first divergence, final binary)

- A a03/a04/a08/a13/a18/a21/a22/a26/a27/a31/a34 etc.: not this law's field (unchanged bytes).
- A a11 (pattern under `?:`): golden folds each arm to a 32-bit constant (`32'd16909060`); we keep the
  patterns.  a14/a39/a29/a30: typedef-of-typedef array_typespec span and TypedefAlias.
- B b05/b06/b39 (enum / struct targets: golden's enum arm folds), b07/b08/b09-b12 (keyword casts),
  b13/b35 (width over 64), b18/b19 (negative), b22 (`?:` operand), b23 (bit typedef), b24 (type
  parameter `int`), b25/b26 (call operand), b30/b33 (bare implicit signed parameter), b36 (package
  typedef / package width): abstentions of § elabConnCastFoldReduced544, pristine bytes or closer.
- C c04 (named arguments), c10 (task call: the law also fills task_call arguments, closer to golden),
  c15 (two instances, gen-if on a parameter): other faces.

## Switch-off identity (final binary vs the fd6796083 pristine binary)

- `R11U544_OFF=1`: 164 of 164 grid cases (implementer 64 + attack 100) byte-identical; 20 random
  probe cases (seed 5441) 20 identical; 20 random CMP_EQUAL uhdm2rtlil tests (seed 5442) x both
  modes 40 of 40 identical.
- The four law switches set together: 164 of 164 identical.  Each switch alone changes only cells of
  its own law (column above).  `R11V544_OFF=1` changes exactly a02, a16, a38, a14, a39.

## Gate on the final binary at fd6796083 (control rows of fd6796083)

| stage | rows | moved | result |
|---|---|---|---|
| probe (worktree check_probe.py) | 36119 (control 36036 + 83 new) | 0 | new: r11u544repro EQUAL 30 + STRICT_NOTEQUAL 1 (g27 n), v11u544repro EQUAL 47 + STRICT_NOTEQUAL 5 (a16, a35, a36 fullname; a20 type; c08 col) |
| uhdm2rtlil, both modes | 3066 | 8 | CONVERSION: typedef_unpacked_array_elem_select, typedef_2d_unpacked_elem_select, typeparam_cast_bound_type, genvar_exprfold_ancestor_shadow, d/t, CMP_NOTEQUAL -> CMP_EQUAL strict-equal |
| Surelog suite minus the fenced tests, both modes | 1758 | 2 | TypeParamCastBoundType d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL (fullname 1) |
| sv-tests | 2346 | 0 | EQUAL 1936 |
| downstream | 1533 | 0 | verdicts unchanged |
