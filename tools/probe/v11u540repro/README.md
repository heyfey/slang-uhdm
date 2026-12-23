# v11u540 — verification of pass 540 (r11u540): ACCEPT-WITH-FIX

Verifier pass for r11u540. Base 1254ec2e8 (passes 494-537 landed). Every number below was measured on that base, with
the implementer's patch applied and this pass's fix on top. Direction in every note: golden = Surelog v1.88, ours =
slang-uhdm.

Verdict: **ACCEPT-WITH-FIX**. Two of the three laws hold on every attack cell. § dotForeachMemberTsVar540 broke four
cells on legal SystemVerilog, and the fix § dotForeachPathStructOnly540v (R11V540_DOTFEPATH_OFF, src/StmtEmit.cpp)
repairs all four.

## Reproduction

The implementer's grid (32 cases, tests/probe/r11u540repro + tools/probe/r11u540repro) reproduces cell for cell with
this pass's own binaries: 22 gate cases STRICT_EQUAL, a10 STRICT fullname, and the residues a02, a03, a07, b04, b05,
b09 and b11 unchanged from pristine. b07 and b12 move toward golden (dump diff 63 -> 35, 79 -> 51 lines). The claimed
movers reproduce as well (see the gate table).

## The break and the fix

§ dotForeachMemberTsVar540 typed the loop variable as golden's `ref_var` / `unsupported_typespec` whenever the
iterated array was a struct FIELD. decodeHierPath answers the member's typespec only when it walks from a plain name
through STRUCT members. For the four cases below, golden keeps the `int_var`:

| case | shape | pristine | r11u540 | with the fix |
|---|---|---|---|---|
| F r12_union_field | `foreach (o.f[i])`, f a member of a packed union | STRICT_EQUAL | CMP_FAIL (loop var ref_var) | STRICT_EQUAL |
| F r24_union_then_struct | `o.s.f[i]`, o a packed union | STRICT_EQUAL | CMP_FAIL | STRICT_EQUAL |
| F r27_iface_port_struct | `b.v.f[i]`, b an interface port | CMP_FAIL | CMP_FAIL, the loop variable newly wrong (dump diff 84 -> 93) | CMP_FAIL, byte-identical to pristine |
| F r17_pkg_var_base | `p::gv.f[i]` (package-scoped base) | CMP_FAIL | CMP_FAIL, the loop variable newly wrong (15 -> 24) | CMP_FAIL, byte-identical to pristine |

The fix walks the loop list's MemberAccess / ElementSelect chain. The law fires only if every member container is a
packed or unpacked struct, the root is a NamedValue, and the written name has no `::` separator. `gv.f[i]` with gv
imported from a package (r25) stays a law cell (golden ref_var, STRICT_EQUAL). So do `o.m[1].f[i]` (r26) and every
implementer FE case.

## Attack grid (pristine 1254ec2e8 -> verified binary; in parentheses: dump diff lines vs golden)

Gate cases are under tests/probe/v11u540repro/cases (every CMP_EQUAL cell). Residues (CMP_FAIL) are under
tools/probe/v11u540repro/cases. grid2.sh runs Surelog once and both binaries per case.

| grid | case | shape | pristine | verified |
|---|---|---|---|---|
| B | q01_two_overrides | two instances, two widths | STRICT fullname (98) | STRICT_EQUAL (42) |
| B | q02_netdecl | `wire w2 = $bits(T)` | CMP_FAIL (60) | CMP_FAIL (60) |
| B | q03_genblk | `assign` in a generate block | CMP_FAIL (56) | CMP_FAIL (56) |
| B | q04_body_typeparam | body `parameter type T` | STRICT fullname (30) | STRICT_EQUAL (2) |
| B | q05_interface | interface instance | STRICT line (39) | STRICT line (39) |
| B | q08_struct_override | `#(s_t)` package struct | CMP_FAIL (56) | CMP_FAIL (28) |
| B | q09_passthrough | `mid #(T)` -> `inner #(.T(T))` | STRICT fullname (87) | STRICT_EQUAL (59) |
| B | q11_concat_lhs | `assign {a,b} = $bits(T)` | CMP_FAIL (41) | CMP_FAIL (41) |
| B | q13_uninstantiated_def | two instances, one output open | STRICT fullname (102) | STRICT_EQUAL (46) |
| B | q14_top_itself | type-parameterised top | STRICT_EQUAL (28) | STRICT_EQUAL (0) |
| B | q15_int_override | `#(int)` | STRICT fullname (32) | STRICT_EQUAL (4) |
| B | q16_pkg_scoped | `$bits(pk::t6)` | STRICT_EQUAL (40) | STRICT_EQUAL (40) |
| B | q17_bits_literal_type | `$bits(logic [3:0])` | STRICT endcol (44) | STRICT endcol (44) |
| B | q19_inst_array | instance array `i1 [1:0]` | STRICT fullname (104) | STRICT_EQUAL (48) |
| B | q20_two_bits_assigns | two type parameters, two cells | STRICT fullname (102) | STRICT_EQUAL (46) |
| B | q21_shadow_bits_var | `$bits(x)`, x of type T | STRICT file (38) | STRICT file (38) |
| B | q22_size_typeparam | `$size(T)` | STRICT type (56) | STRICT type (56) |
| B | q23_delay | `assign #1 w = $bits(T)` | STRICT fullname (76) | STRICT fullname (76) |
| F | r01_union_elem | `e_t [3:0] f`, e_t a packed union | CMP_FAIL (102) | CMP_FAIL (91) |
| F | r02_2d_struct | `foreach (o.f[i,j])`, `e_t [3:0][1:0]` | CMP_FAIL (22) | STRICT_EQUAL (0) |
| F | r03_initial | initial block | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r04_function | in a function, local base | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r05_func_arg_base | formal argument base | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r06_iface_member | interface instance member (not a Field) | CMP_FAIL (44) | CMP_FAIL (44) |
| F | r07_unpacked_logic | `logic f [4]` in an unpacked struct | CMP_FAIL (20) | STRICT fullname (14) |
| F | r08_unpacked_2d | `e_t f [2][3]`, `foreach (v.f[i,j])` | CMP_FAIL (48) | CMP_FAIL (38) |
| F | r09_unpacked_int | `int f [4]` | CMP_FAIL (21) | STRICT fullname (14) |
| F | r10_enum_ff | enum element, always_ff | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r11_elem_select_path | `o[0].f[i]` | STRICT fullname (10) | STRICT fullname (10) |
| F | r12_union_field | f a member of a packed UNION | STRICT_EQUAL (2) | STRICT_EQUAL (2) |
| F | r14_dyn_member | `int f []` | CMP_FAIL (2) | CMP_FAIL (2) |
| F | r15_unpacked_vec | `logic [3:0] f [4]` | CMP_FAIL (40) | STRICT fullname (14) |
| F | r16_queue_member | `int f [$]` | CMP_FAIL (8) | CMP_FAIL (8) |
| F | r17_pkg_var_base | `p::gv.f[i]` | CMP_FAIL (15) | CMP_FAIL (15) |
| F | r18_nested_foreach | nested foreach `o.f[i].x[j]` | CMP_FAIL (22) | STRICT_EQUAL (0) |
| F | r19_packed_typedef_arr | `ea_t f`, ea_t = `e_t [3:0]` | CMP_FAIL (109) | CMP_FAIL (106) |
| F | r20_unpacked_member_in_task | unpacked member in a task | CMP_FAIL (19) | CMP_FAIL (14) |
| F | r21_unpacked_of_packed_arr | `e_t [1:0] f [4]` | CMP_FAIL (49) | CMP_FAIL (43) |
| F | r22_bit_elem_enum_int | `enum int` element | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r23_class_member | class property | CMP_FAIL (18) | CMP_FAIL (18) |
| F | r24_union_then_struct | `o.s.f[i]`, o a union | STRICT_EQUAL (2) | STRICT_EQUAL (2) |
| F | r25_pkg_var_imported | `gv.f[i]`, gv imported from a package | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r26_unpacked_in_union_parent | `o.m[1].f[i]` | CMP_FAIL (11) | STRICT_EQUAL (0) |
| F | r27_iface_port_struct | `b.v.f[i]`, b an interface port | CMP_FAIL (84) | CMP_FAIL (84) |
| P | p01_or | `f(Seed) | d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p02_minus | `f(Seed) - d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p03_mul | `f(Seed) * d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p04_shl | `f(Seed) << d[2:0]` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p05_eq | `f(Seed) == d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p06_tern_netcond | `d[0] ? f(Seed) : 0` | STRICT line (2) | STRICT line (2) |
| P | p07_concat | `{f(Seed), d}` | STRICT line (2) | STRICT line (2) |
| P | p08_nested | `g(f(Seed)) ^ d` | CMP_FAIL (16) | CMP_FAIL (16) |
| P | p09_xor_const | `f(Seed) ^ 32'd3` (rebind kept) | STRICT_EQUAL (0) | STRICT_EQUAL (0) |
| P | p10_two_inst_override | `f(Seed) ^ d`, two instances, one override | STRICT line (4) | STRICT_EQUAL (0) |
| P | p11_param_init | `localparam L = f(Seed) ^ 3` | CMP_FAIL (53) | CMP_FAIL (53) |
| P | p12_procedural | `always_comb y = f(Seed) ^ d` | STRICT_EQUAL (0) | STRICT_EQUAL (0) |
| P | p13_arg_expr | `f(Seed + 1) ^ d` | STRICT_EQUAL (0) | STRICT_EQUAL (0) |
| P | p15_deep | `(f(Seed) ^ d) + 1` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p16_netdecl | `wire w = f(Seed) ^ d` | STRICT_EQUAL (4) | STRICT_EQUAL (4) |
| P | p17_unary_not | `~f(Seed) ^ d` | STRICT line (2) | STRICT line (2) |
| P | p18_two_calls | `f(Seed) + f(Seed)` | STRICT_EQUAL (0) | STRICT_EQUAL (0) |
| P | p19_lp_operand | `f(Seed) ^ K`, K a localparam | STRICT_EQUAL (0) | STRICT_EQUAL (0) |
| P | p20_partsel | `f(Seed) ^ d[15:0]` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p21_localparam_arg | `f(LS) ^ d`, LS a localparam | STRICT line (2) | STRICT_EQUAL (0) |
| P | p22_pkg_func | `pk::f(Seed) ^ d` | CMP_FAIL (4) | STRICT_EQUAL (0) |
| P | p23_tern_constcond | `Seed > 3 ? f(Seed) : d` | STRICT line (2) | STRICT line (2) |
| P | p24_tern_net_arm | `Seed > 3 ? f(Seed) ^ d : d` | STRICT line (2) | STRICT line (2) |
| P | p25_cmp_lt | `f(Seed) < d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p26_shr_amount | `d >> f(Seed)` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p27_two_params | `f(Seed) ^ f(S2) ^ d` | STRICT line (4) | STRICT line (4) |
| P | p28_logic_param | `logic [7:0]` parameter | CMP_FAIL (2) | STRICT_EQUAL (0) |
| P | p29_netarg | `f(Seed, d) ^ d` | STRICT line (2) | STRICT_EQUAL (0) |
| P | p30_genblk | `f(Seed) ^ d` in a generate if | STRICT_EQUAL (0) | STRICT_EQUAL (0) |

Per law (73 attack cases):
- PARAMREBIND moves 14 of 29 P cells, all from STRICT line (or CMP_FAIL) to STRICT_EQUAL, and moves nothing else.
  The movers are every binary operator beside a net, variable or part select (`| - * << == <`, a `>>` amount),
  a deeper operation, two instances with an override, a logic parameter, a localparam actual, a package function
  and a call with a net actual.
- BITSTPSHARE moves 9 of 18 B cells. 7 go to STRICT_EQUAL: two overrides, a body type parameter, a pass-through,
  an uninstantiated output, `#(int)`, an instance array, two type parameters. q14 (a type-parameterised top) was
  already strict equal, and its dump diff drops from 28 to 0. q08 (`#(s_t)`) moves toward golden.
- DOTFEVAR (with the fix) moves 17 of 26 F cells. 12 go from CMP_FAIL to CMP_EQUAL (9 STRICT_EQUAL; r07, r09 and
  r15 STRICT fullname, the a10 face). r01, r08, r19, r20 and r21 move toward golden: in each the loop variable now
  matches golden, and the remainder is the member's own typespec.

No attack cell goes from pristine-right to verified-wrong.

## Residues (first differing object, golden first)

| case | object |
|---|---|
| P p06, p07, p17, p23, p24, p27 | the parameter's ref_typespec line: golden keeps the declaration typespec under a ternary, a concatenation, a unary operator and a chain of two calls; the law's path test (binary operators only) abstains, as at the base |
| P p08 | `g(f(Seed)) ^ d`: the nested call's formal int_typespec (golden 1:24, ours 3:43) |
| P p11 | `localparam L = f(Seed) ^ 3`: golden folds to a constant, ours keeps the operation |
| B q02, q03 | `wire w2 = $bits(T)` and an assign in a generate block: golden folds the elaborated cell to a constant, ours keeps the sys_func_call |
| B q05 | interface instance: line of the shared cell |
| B q11 | `assign {a,b} = $bits(T)`: ref_typespec of the concatenation LHS |
| B q17, q21, q22, q23 | endcol / file / type / fullname faces of `$bits(logic[3:0])`, `$bits(x)`, `$size(T)`, a delayed assign (unchanged from pristine) |
| F r01, r19 | the member typespec (golden packed_array_typespec, named `p::ea_t` in r19); the loop variable is already right |
| F r08, r20, r21 | the unpacked member's array_typespec (range, Elem ref_typespec) |
| F r06, r27 | interface member: golden lists a logic_net for the loop variable (unchanged from pristine) |
| F r14, r16, r23 | dynamic, queue and class-property members (unchanged from pristine; not the law's) |
| F r17 | `p::gv`: golden class_var over an unsupported_typespec, ours ref_obj (unchanged from pristine) |
| F r11 | `o[0].f[i]` STRICT fullname (unchanged from pristine) |

## Switch-off identity (same `-o` path, md5)

- 125 cases (the 32 implementer cases, 73 attack cases, 20 random probe cases, seed 540): `R11U540_OFF=1` equals
  pristine on 125 of 125. Each switch alone gives pristine bytes on exactly its own movers: PARAMREBIND on 22 (FT 8,
  P 14), BITSTPSHARE on 17 (TB 8, B 9), DOTFEVAR on 24 (FE 7, F 17). On every other case each switch alone equals
  the verified binary. `R11V540_DOTFEPATH_OFF=1` moves exactly r12, r17, r24 and r27, back to the r11u540 bytes.
- 20 uhdm2rtlil rows (14 random, seed 5400, plus the 6 predicted movers), both modes, 38 databases, same work
  directory: `R11U540_OFF=1` equals pristine on 38 of 38. DOTFEVAR alone restores foreach_member_update_range and
  foreach_struct_member_array. PARAMREBIND alone restores func_longint_lcg_eval and func_pow_64bit_eval. BITSTPSHARE
  alone restores positional_type_param and struct_member_typeparam_array (each in d/t). The other 26 databases are
  unchanged under every switch.

## Gate (verified binary, against the 1254ec2e8 control rows)

| stage | rows | regressions | conversions |
|---|---|---|---|
| probe (full) | 35635 | 0 | 1: r11u500repro/cases/TB/tb15_contassign STRICT_NOTEQUAL -> EQUAL; plus 79 new cases: r11u540repro 22 EQUAL + 1 STRICT_NOTEQUAL (a10), v11u540repro 41 EQUAL + 15 STRICT_NOTEQUAL |
| uhdm2rtlil (whole corpus, both modes) | 3066 | 0 | 14: foreach_member_update_range, foreach_struct_member_array (CMP_NOTEQUAL -> CMP_EQUAL), func_local_2d_unpacked_array, func_local_typedef_unpacked_array, func_longint_lcg_eval, func_pow_64bit_eval, positional_type_param (STRICT_NOTEQUAL -> CMP_EQUAL), d/t each, all strict equal |
| Surelog suite minus the fenced tests (both modes) | 1758 | 0 | 2: PositionalTypeParam d/t STRICT_NOTEQUAL -> CMP_EQUAL (strict equal) |
| sv-tests (all) | 2346 | 0 | 0 |
| downstream (full) | 1533 | 0 verdict moves | 0 |

The tb15_contassign conversion is not in the implementer's README. It is an `assign w = $bits(T)` cell (§ caBitsTypeParamShares540).
