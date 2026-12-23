# v11u523 — adversarial verification of r11u523 (six laws on variable kinds, the gen-scope const-var fold and package pattern parameters): ACCEPT-WITH-FIX

Base 020eec0c1 (v1.88 matrix, passes 494-520, 518 and 522 landed). r11u523's patch was made and first verified
at 182147173 and re-applied at 020eec0c1 (src clean; tests/LAWS.md regenerated). Pristine = the master's
020eec0c1 binary (the 182147173 binary for the first grids); this tree's binary built in-tree (Release).
Verdict = uhdm-cmp, then uhdm-strictcmp (`--max 0`); NET = uhdm2rtlil's Yosys flow
(scripts/downstream_uhdm2rtlil.py `yosys_lane`, downstream Surelog flags) on golden's and our database, RTLIL and
gate-level netlist byte-compared. dd = `uhdm-dump` diff lines, golden against ours. Direction: `<` / golden =
Surelog v1.88, `>` = ours.

## Verdict

ACCEPT-WITH-FIX. Every number of tools/probe/r11u523repro/README.md reproduced (grid cells, the 12 downstream
movers, the two uhdm2rtlil row changes, 14 cases moved: 13 EQUAL + 1 STRICT_NOTEQUAL file). One break class (the
`var` keyword) and two over-reaches found and fenced; the full gate at 020eec0c1 has no row away.

## Fixes (all under fixOn(523, ...); R11V523_OFF gives the unfixed pass back)

The three fences live in src/EmitHelpers.h (`varKwFence523`, `tdDimsFence523`, `bodyNetFence523`), called at
the law sites in src/TypeEmit.cpp (emitArrayVar, unpackedArrayLeafIsNet) and src/ModuleEmit.cpp (the gen-scope
variable loop, the interface instance variable loop).

| fence | switch | laws it fences | rule (golden, Surelog v1.88) | cells |
|---|---|---|---|---|
| `var` keyword | R11V523_VARKW_OFF | § arrElemPackedAggWrap523, § ifcVarPackedAggWrap523, § genVecTypedefPackedVar523 | a BODY declaration spelled with `var` does not reach makeVar_'s wrap (ElaborationStep.cpp:2206-2217): `var s_t [1:0] r [2]` / `var e_t [1:0] r [2]` keep a packed_array_var over a packed_array_typespec with no ranges, `var s_t [1:0] y` in an interface the same, `var nib_t [1:0] w` in a generate block a logic_var over a logic_typespec | **BREAK** VG/vg13_gen_var_kw_vec_td: pristine NET_SAME, unfixed NET_DIFF (dd 124 -> 191); away on the database (dd up) VA/va26, VA/va27 (222 -> 250), VI/vi09 (128 -> 171), VI/vi13 (125 -> 188) |
| typedef holding dims | R11V523_TDDIMS_OFF | § arrElemPackedAggWrap523, § ifcVarPackedAggWrap523 | a typedef that already is a packed array of an aggregate (`typedef e_t [1:0] ea_t; ea_t [2:0] a [2]`, `typedef s3_t [1:0] sa_t`) builds a packed_array_var, which makeVar_ does not wrap: golden is a bare packed_array_var on the typedef's packed_array_typespec (the written dims dropped). A vector typedef (`logic [3:0]`, `logic [1:0][3:0]`) is not fenced | away on the database: VA/va16 (192 -> 238), VA/va32 (326 -> 372), VI/vi14 (198 -> 201) |
| body net | R11V523_NETENUM_OFF | § arrElemPackedEnumIsVar523 | a BODY net declaration `wire e_t [1:0] w [2]` stays an array_net (of enum_nets in golden); a PORT `input wire e_t [1:0] i [2]` is the array_var (VA/va29, the law kept) | VA/va12_wire_enum_net: kind array_net -> array_var (dd 82 -> 186; the unfixed pass happened to give NET_SAME, the fence returns the pristine bytes, NET_DIFF) |

Every fenced cell reads byte-identical to the pristine binary on the fixed binary (dd and NET equal to pristine).

## Attack grid (136 new cases; pristine 182147173 -> unfixed pass -> fixed binary)

Cell movement against pristine on the database (verdict, then dd) and the netlist (NET): better / same / away.
Inputs: tools/probe/v11u523repro/cases (residues) and tests/probe/v11u523repro/cases (EQUAL / STRICT);
driver grid.py here.

| group | law | axes | n | unfixed better / same / away | fixed better / same / away | EQUAL+STRICT pristine -> fixed | NET_SAME pristine -> fixed |
|---|---|---|---|---|---|---|---|
| VA | § arrElemPackedAggWrap523, § arrElemPackedEnumIsVar523 | 2-D unpacked, 2-D packed, union, alias of struct, signed struct, initializer, class, package, block-local, ports in / out / `input wire` / `output var` / output struct / output vector typedef, body `wire`, body `var`, package vector typedef, bit typedef, 2-D vector typedef, typedef holding dims, gen if / for, interface array, type parameter, ff member write, ascending ranges, enum-member struct, parameter dims | 34 | 27 / 5 / 2 (+3 database-away with NET won: va12, va26, va27) | 24 / 10 / 0 | 1 -> 1 | 1 -> 20 |
| VI | § ifcVarPackedAggWrap523 | initializer, union, modports, instance array, parameter dims, logic control, vector typedef, gen block, `wire` + `var`, 2-D packed, header port, package struct ff, `var` enum, typedef holding dims, unpacked, two instances | 17 | 11 / 3 / 3 | 11 / 6 / 0 | 1 -> 4 | 11 -> 12 |
| VG | § genVecTypedefPackedVar523 | case block, nested for, 2-D, initializer, bit typedef, unpacked, block-local typedef, `wire`, typedef of typedef, parameter dims, signed, ff element write, `var`, 2-D vector typedef, enum control, package typedef + init | 16 | 11 / 4 / 1 (**vg13 NET_SAME -> NET_DIFF**) | 11 / 5 / 0 | 1 -> 2 | 2 -> 10 |
| VC | § genCaConstVarIntKind523 | 20 kinds (bit, bit [3:0], byte, byte unsigned, shortint, int, int unsigned, longint, integer, integer unsigned, time, reg [3:0], logic signed, enum, struct, typedef int, vector typedef, shortreal, real, realtime) x gen-local / module variable; written in a process; const; case block; mixed parameter expression | 45 | 20 / 25 / 0 | 20 / 25 / 0 | 5 -> 19 | 20 -> 37 |
| VT | § pkgPatParamSubst523 | shuffled member order, member = parameter, `default:` inside D, unscoped import, variable initializer, initial, ff reset, function, typedef of another package, localparam array, unsized literals, two uses, packed target, index + default keys, nested struct, 2-D, nested pattern, module parameter, cont_assign, member-keyed pattern, generate, hex literals, initial twice, task | 24 | 17 / 6 / 1 (vt05 dd) | 17 / 6 / 1 (vt05 dd) | 0 -> 0 | 7 -> 17 |

Away cells of the unfixed pass: vg13 (netlist), va16, va32, vi09, vi13, vi14 (database), plus va12, va26,
va27 (database kind wrong, netlist won); all nine take a fence below and read pristine bytes on the fixed
binary. vt05 stays (residue 4: neither side right, NET_SAME on both). vt17 (`'{default: '{default: p::D}}`)
is rejected by Surelog's build of the case on both binaries alike. The law-abstain cells (VT member =
parameter, `default:` inside D, nested struct, module parameter, unscoped name; VC int kinds; VA / VI / VG
unions and bit typedefs) are byte-identical to pristine.

Cases moved to tests/probe/v11u523repro/cases (scripts/check_probe.py, fixed binary at 020eec0c1): 26 =
EQUAL 23 + STRICT_NOTEQUAL 3 (VC/vc15_nib_t_genlocal line(3), VG/vg08_genif_wire_vec_td name(2) — the same on
pristine —, VI/vi04_iface_inst_array endcol(12)). The implementer's 14 read EQUAL 13 + STRICT_NOTEQUAL 1
(GG/gg04 file(1)), as claimed. The other 110 stay in tools/probe/v11u523repro/cases.

## Residues (both wrong, ranked by reach)

1. The `var` keyword shape (va26, va27, vi09, vi13): golden packed_array_var over a packed_array_typespec,
   no ranges; ours (pristine) logic_var / struct_var.
2. Typedef holding aggregate dims under more dims (va16, va32, vi14): golden bare packed_array_var on the
   typedef's typespec; ours (pristine) logic_var.
3. Packed unions as element (va03, vi02) and bit vector typedefs (va14, vg05): the laws abstain;
   emitPackedStructArrayVar / emitVectorTypedefArrayVar take struct/enum leaves and logic typedefs only.
4. § pkgPatParamSubst523 in the var-initializer / net-decl-assign home (vt05): golden expands the
   `'{default: p::D}` pattern into one operation per element with a `work@top`-named typespec ref and no
   tagged_pattern; ours keeps the tagged_pattern (dd 746 -> 777, NET_SAME both).
5. `wire e_t [1:0] w [2]` (va12): golden array_net of enum_nets; ours array_net of logic_nets. The
   unfixed pass's array_var happened to synthesize like golden; the fence trades that netlist cell (and
   va26 / va27's, STATUS_DIFF on pristine) for the database kind. No corpus row depends on it (downstream
   below: all 12 movers kept).
6. VC int kinds (shortint, int, longint, integer, typedef int): the fold stays (law abstains) and the
   constant face differs (14 dd lines), as the implementer's gc11.

## Switch-off identity

- At 182147173 (unfixed patch): R11U523_OFF=1 and all seven switches set together = the pristine binary, md5,
  on 84 inputs (the 34 implementer cases, 18 random probe cases, 32 uhdm2rtlil rows: 20 random + the 12
  movers). Each switch alone changes exactly its law's cases (AGG: ga01 ga02 ga04 ga06 ga07,
  enum_array_unpacked_elem_write, unpacked_array_typedef_packed_elem, ff_whole_array_reset_varselect_elem_write;
  VEC: ga04; ENUMVAR: ga06, unpacked_array_typedef_packed_elem; IFC: gi01-03, the two iface_array rows; GENVECTD:
  gg01 gg02 gg04, genscope_packed_be; GENCAVAR: gc01 gc06 gc07 gc08 and the four genscope rows; PKGPAT: gt01
  gt02 gt06, array2d_row_default_elem_write, array_default_struct_pattern).
- At 020eec0c1 (fixed binary, pristine = the master's 020eec0c1 binary): R11U523_OFF=1 and all ten switches
  set together (seven R11U523, three R11V523) = pristine, md5, on 96 inputs (52 probe inputs: the 34
  implementer cases, 18 random, plus 12 attack cells; 33 uhdm2rtlil rows; ibex_core wrote no database
  through the md5 driver's command line on every configuration including pristine, so 96 of 97). Each
  R11U523 switch alone changes the same inputs as at 182147173, plus IFC on uhdm2rtlil
  iface_method_genvar_arg_always_ff. Each R11V523 switch alone, and R11V523_OFF=1, changes exactly its
  fenced cells (VARKW: va26 va27 vi09 vi13 vg13; TDDIMS: va16 va32 vi14; NETENUM: va12) and nothing else;
  the unfenced neighbours (va29 `input wire` port, va31 / vg14 2-D vector typedefs) keep the law.

## Gate at 020eec0c1 (fixed binary, against the master's 020eec0c1 control rows)

| stage | rows | same | toward | away | movers |
|---|---|---|---|---|---|
| probe (tests/probe, worktree's tree) | 34449 control + 40 new | 34449 | 0 | 0 | new 40: EQUAL 36, STRICT_NOTEQUAL 4 (each its claimed status) |
| uhdm2rtlil, both modes | 3066 | 3060 | 6 | 0 | iface_array_elem_struct_member_elem_field d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal; iface_method_genvar_arg_always_ff d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal (§ ifcVarPackedAggWrap523, not in the implementer's claim); iface_array_elem_member_elem_write d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL endcol(16) |
| Surelog suite minus the fenced tests, both modes | 1588 | 1588 | 0 | 0 | — |
| sv-tests | 2346 | 2346 | 0 | 0 | — |
| downstream | 1533 | 1521 | 12 | 0 | to IDENTICAL: array2d_row_default_elem_write, array_default_struct_pattern, enum_array_unpacked_elem_write, genscope_packed_be, iface_array_elem_member_elem_write, iface_array_elem_struct_member_elem_field (DIVERGENT); genscope_memory_byte_enable_write, genscope_two_procs_same_reg, unpacked_array_typedef_packed_elem (STATUS_DIFF); ff_whole_array_reset_varselect_elem_write, genscope_memory_pipe_shift_sync, genscope_reg_decl_init (EQUIVALENT) |

Downstream totals: DIVERGENT 29, EQUIVALENT 76, IDENTICAL 1342, SLANG_REJECT 66, STATUS_DIFF 18, SURELOG_FAIL 2.
Promotion candidates for the master: the 6 uhdm2rtlil rows and the 12 downstream rows above.

## Residue and control case index (tools/probe/v11u523repro/cases)

- § arrElemPackedAggWrap523: va01_enum_pk_unp2d, va02_struct_pk2_unp, va03_union_pk_unp, va04_alias_of_struct, va06_struct_pk_unp_init, va07_class_prop, va08_pkg_var, va09_block_local, va10_input_struct_port, va13_pkg_vec_td, va14_bit_vec_td, va15_enum_pk_dyn_control, va16_td_dims_plus_dims, va17_signed_struct, va18_genif_struct_pk_unp, va19_genfor_enum_pk_unp, va20_iface_arr_var, va21_typeparam_elem, va22_ff_member_write, va23_enum_pk_unp_range_asc, va24_struct_pkg_enum_member, va25_param_dims, va26_var_kw_struct, va27_var_kw_enum, va28_wire_struct, va31_vec2d_td_unp, va32_struct_td_dims_plus_dims, va33_inout_port_struct, va34_output_vec_td_port
- § arrElemPackedEnumIsVar523: va11_enum_ports_in_out, va12_wire_enum_net, va29_input_wire_enum_port, va30_output_var_enum_port
- § genCaConstVarIntKind523: vc01_bit_genlocal, vc04_shortint_genlocal, vc04_shortint_modvar, vc05_int_genlocal, vc05_int_modvar, vc06_int_unsigned_genlocal, vc06_int_unsigned_modvar, vc07_longint_genlocal, vc07_longint_modvar, vc08_integer_genlocal, vc08_integer_modvar, vc09_time_genlocal, vc09_time_modvar, vc12_e_t_genlocal, vc13_s_t_genlocal, vc13_s_t_modvar, vc14_myint_t_genlocal, vc14_myint_t_modvar, vc16_shortreal_genlocal, vc17_real_genlocal, vc18_realtime_genlocal, vc20_integer_unsigned_genlocal, vc20_integer_unsigned_modvar, vc90_genfor_reg_read_written_proc, vc91_genif_const_var, vc93_genif_struct_var_init_read
- § genVecTypedefPackedVar523: vg01_gencase_vec_td, vg03_genif_vec_td_2d, vg04_genif_vec_td_init, vg05_genif_bit_td, vg06_genif_vec_td_unp, vg07_genif_local_td, vg09_genif_td_of_td, vg10_genfor_param_dim, vg11_genif_signed_vec_td, vg12_genif_ff_elem_write, vg13_gen_var_kw_vec_td, vg14_gen_vec2d_td, vg15_gen_enum_pk, vg16_gen_pkg_vec_td_unp_init
- § ifcVarPackedAggWrap523: vi02_iface_union_pk, vi03_iface_modport_port, vi07_iface_vec_td, vi08_iface_gen_struct_pk, vi09_iface_wire_struct_pk, vi10_iface_struct_pk2d, vi11_iface_port_struct_pk, vi12_iface_pkg_struct_pk_ff, vi13_iface_var_kw_enum, vi14_iface_td_dims_plus_dims, vi15_iface_struct_pk_init, vi16_iface_struct_pk_unp, vi17_iface_two_instances
- § pkgPatParamSubst523: vt01_param_order_shuffled, vt02_member_is_param, vt03_param_default_key, vt04_unscoped_import, vt05_var_initializer, vt06_initial_block, vt07_ff_reset, vt08_function_return, vt09_other_pkg_typedef, vt10_localparam_array, vt11_unsized_literals, vt12_two_uses, vt13_packed_array_target, vt14_index_key_plus_default, vt15_nested_struct_param, vt16_2d_array, vt17_nested_pattern_default, vt18_param_in_module_param, vt19_contassign, vt20_struct_member_key, vt21_gen_scope_use, vt22_param_hex_literal, vt23_class_pkg_default, vt24_param_used_in_task
