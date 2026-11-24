# r11u523 census: downstream DIVERGENT and STATUS_DIFF rows at 455fb46d9 (rebased on 182147173)

Direction: golden = Surelog v1.88 (`-`), ours = slang-uhdm 455fb46d9 (`+`).
Source of every row: the HEAD control downstream run (the master's
`/tmp/int520/downstream/<test>`, the same base), its two netlists
(`surelog/<t>_synth.v`, `slanguh/<t>_synth.v`), the cached golden database and
our `slang.uhdm`, dumped and diffed with ids, spans and files stripped
(`ctx.py`: every differing hunk with its owner chain). "Responsible object" is
the first object the plugin reads differently on the netlist's path, which is
often not uhdm-cmp's first difference (the def-view listing of a package, for
example, comes first in the dump but is not what the plugin synthesizes).

Verdicts at 455fb46d9: DIVERGENT 35, STATUS_DIFF 22 (57 rows). Pass 518 (182147173) moved
iface_array_port_param_size STATUS_DIFF -> IDENTICAL; at 182147173 DIVERGENT 35, STATUS_DIFF 21.
The last column of the measurement is in README.md: 12 of these rows (and 3 EQUIVALENT ones) read
IDENTICAL on this pass's binary.

| test | verdict | netlist symptom (golden / ours) | responsible UHDM object | golden | ours | cluster |
|---|---|---|---|---|---|---|
| array2d_row_default_elem_write | DIVERGENT | element writes after a row default kept / lost | def-view `tagged_pattern` (`'{default: p::D}`) vpiPattern | the package value: operation 75 + struct typespec, member literals | `ref_obj p::D` | K3 pkgPatParamSubst |
| array_default_struct_pattern | DIVERGENT | `vec = 10'h2b5` / all ones | same | same | `ref_obj p::D` | K3 |
| genscope_two_procs_same_reg | STATUS_DIFF OK/NO_GATES | DFF on q_reg / q tied 0 | gen-scope `cont_assign` Rhs (`assign q = q_reg`) | `ref_obj q_reg` | constant `BIN:0` (the reg's initializer) | K2 genCaConstVarIntKind |
| genscope_memory_byte_enable_write | STATUS_DIFF OK/NO_GATES | memory read path / constant 0 | gen-scope `cont_assign` Rhs (`assign q = q_reg`) | `ref_obj q_reg` | constant `BIN:0` x16 | K2 |
| enum_array_unpacked_elem_write | DIVERGENT | `wire [23:0] \we[0]` / 1 bit | `array_var we` vpiReg | `packed_array_var` (vpiRange [NR-1:0], vpiElement enum_var -> q_e) | `logic_var` over a `logic_typespec` | K1 arrElemPackedAggWrap |
| unpacked_array_typedef_packed_elem | STATUS_DIFF OK/READ_FAIL | read fails on ours | `array_var we_o` vpiReg (module body and the child's port array_var) | `packed_array_var` + enum_var element | `logic_var` | K1 |
| iface_array_elem_struct_member_elem_field | DIVERGENT | `wire [31:0] \f[1].flit` / 1 bit | interface_inst vpiVariables `flit` | `packed_array_var` (range, struct_var element -> flit_t) | `struct_var` over a `packed_array_typespec` | K1 ifcVarPackedAggWrap |
| genscope_packed_be | DIVERGENT | packed_elem_width 8 / `'1` fills one bit per element | gen_scope vpiVariables `be` | `packed_array_var` (typespec be_t, range, logic_var element) | `logic_var` over a flat `logic_typespec` | K1 genVecTypedefPackedVar |
| genscope_fifo_dyn_write | DIVERGENT | packed_elem_width 16 / one bit per word | gen_scope `logic_var fifo_mem_q` (type-parameter element) | `logic_var` with vpiRange [3:0], no typespec | `logic_var` with a `logic_typespec`, no range | K1 (type-param element; residue) |
| block_local_packed_struct_array_dyn_write | STATUS_DIFF OK/READ_FAIL | read fails on ours | block-local `packed_array_var slots` vpiRange; hier_path element `key` | range present; `ref_obj key` -> var_select | no range; `indexed_part_select key[j]` | K1 + K5 |
| packed_typedef_elem_leaf_width | DIVERGENT | packed_leaf_width 4 / missing | port `logic_net ptr` typespec | `logic_typespec (Idx)` + vpiElemTypespec chain | anonymous `logic_typespec` | K6 |
| typaram_pav_dims | DIVERGENT | packed_elem_width 16 / missing | module typedef `data_t` ref_typespec and the pav typespec | `ref_typespec (work@m.data_t)` | `ref_typespec (data_t)` | K6 |
| typaram_typedef_2d | DIVERGENT | `wire [63:0] e` / 1 bit | typedef `entry_t` over a type parameter | logic_typespec named `work@m.entry_t`, net typed by it | `entry_t` unscoped, `vpiNetType` 36 extra | K6 |
| hier_child_param_read | DIVERGENT | `v = 11` / 0 | elab `param_assign` of the overridden `o.P` | `'{11, 12}` | `'{0, 3}` (the default) | K4 (value) |
| func_local_array_elem_fold | DIVERGENT | `64'h0300..01` / 0 | module cont_assign folded constant | `UINT:216172782113783809` | `UINT:0` | K4 |
| enum_funcsized_member_replication | DIVERGENT | 30-bit ports / 1 bit | package typedef + parameter value encoding | `UINT:5`, constType 9 | `INT:5`, constType 7; an extra package typedef | K4 |
| enum_sized_cast_member | STATUS_DIFF OK/NO_GATES | enum values 0..4 / all 0 | `enum_const` values | `UINT:k`, size 3 | `INT:0`, size 64 | K4 |
| inside_wildcard_pattern_member | DIVERGENT | wildcard bits kept / folded 0 | package parameter value (`(dev_w)'('b??1?_????)`) | `BIN:??1?????` | `UINT:0` | K4 |
| param_array_wildcard | DIVERGENT | DAM x-bits / zeros | elab param_assign constant | x-pattern | zero-filled pattern | K4 |
| param_packed_2d_elem_select_int_typespec | DIVERGENT | element select width | package param_assign constants | vpiSize 20 | vpiSize 32 | K4 |
| genvar_param_slice_by_struct_array_member | DIVERGENT | DataDefault value differs | package param_assign Rhs | operation (concat) | folded BIN constant | K4 |
| pkg_param_cast_width | DIVERGENT | 264-bit constant / all x | package enum typespec instance, tagged-pattern constants | enum ts in sha3_pkg | in kmac_pkg | K4 |
| pkg_struct_param_const_function | STATUS_DIFF NO_GATES/CRASH | plugin crashes on ours | package parameter value of a struct-returning call | `BIN:...` folded | `UINT:0` | K4 |
| pkg_struct_param_default_const_function | STATUS_DIFF NO_GATES/CRASH | same | same | same | same | K4 |
| struct_param_member_bit_select | STATUS_DIFF OK/CRASH | plugin crashes on ours | package param `CFG_FN` value | none (unfolded call) | `UINT:0` | K4 |
| struct_param_indexed_member_read | STATUS_DIFF OK/NO_GATES | latency read X / folded | tagged-pattern constants in the struct parameter | sized constants | extra/unsized | K4 |
| local_param_shadows_import | STATUS_DIFF OK/NO_GATES | `CoproInstr` value 0 in the paramod name | tagged-pattern constants of the local parameter | sized | extra lines | K4 |
| yosys_issue_6346_unsized_literal_bit31 | DIVERGENT | 40'h0080000000 / sign-extended | cont_assign constants (`'sh80000000`) | `HEX:80000000`, size 40 | `INT:-2147483648`, size -1 | K4 |
| yosys_issue_6120_default_assignment_pattern | DIVERGENT | `ini = 16'ha5a5` / x | `logic_var ini` vpiExpr; cont_assign default pattern | pattern operation | none / different pattern | K4 |
| typaram_struct_array_pattern_write | DIVERGENT | element read d_i[8] / d_i[0] | tagged-pattern constant | sized | extra lines | K4 |
| typeparam_nested_member_port_actual | DIVERGENT | `st1_req [56:0]` / [2:0] | typespec_member `req` typed by the type parameter | logic_typespec of the bound type under `req` | type_parameter's default | K6 |
| gen_scope_iface_member_clk_actual | STATUS_DIFF OK/NO_GATES | clock connection lost | hier_path `p.d[w][k]` element | `var_select d` [w][k] | `bit_select d[w]` | K5 (pass 518 territory) |
| iface_2d_member_elem_select | STATUS_DIFF OK/NO_GATES | `\p.a (a_flat)` / x | hier_path `p.d[w][0]`, `i.y[w]` | `var_select`, `bit_select` actual | `bit_select`, `hier_path` actual | K5 |
| iface_array_elem_member_elem_write | DIVERGENT | `\f[2].flit` written / not | hier_path `f[0].flit[0]` element 0 | `bit_select f[0]` | `ref_obj f[0]` | K5 |
| iface_array_port_elem_member_elem_read | DIVERGENT | valid select / swapped | struct_typespec instance of an interface typedef | instance `work@types` | `work@fi` | K6 |
| iface_array_port_param_size | STATUS_DIFF OK/NO_GATES | interface array of 2 / 1 | interface_array range constants | | | K5 (converted by pass 518) |
| iface_array_slice_actual | STATUS_DIFF OK/READ_FAIL | read fails | port high_conn `flit_if[0:1]` | `part_select` | `bit_select` | K5 |
| iface_method_nested_query_call | STATUS_DIFF OK/NO_GATES | nested call folded | hier_path `flit_vc_if[i].valid` element | `ref_obj flit_vc_if[i].valid` | `ref_obj valid` | K5 |
| instance_array_port_split | DIVERGENT | per-member split | instance-array member port high_conn | `ref_obj onebit` (whole) | `part_select` per member | K5 |
| struct_port_array_elem_member_partsel | STATUS_DIFF OK/NO_GATES | `local_rep` driven / not | hier_path `nd_req_i.d_req[d-2]` element full name | `nd_req_i.d_req[d - 2]` | `work@mid.gen_dim....d_req` | K5 |
| struct_unpacked_array_member_genvar | STATUS_DIFF OK/NO_GATES | field_combo resolved / not | ref_obj `next_c` vpiActual | `logic_var` actual | none | K5 |
| func_local_packed2d_outer_partselect | STATUS_DIFF OK/NO_GATES | function local m resolved | `'0` constant and return ref actual | `vpiSize -1 '0`; `logic_var m` | 24-bit BIN; `part_select m` | K6 |
| func_local_typedef_unpacked_array | DIVERGENT | packed result 0x0E090403 / 1-bit elements | function-local `array_var p` typespec / vpiReg | `array_typespec (perm_t)`, no reg | anonymous array_typespec + int_var reg | K6 |
| net_whole_assign_genscope_inst | DIVERGENT | `Mask = 4'hb` / memory | function-local array_var `m` typespec (mask_t), typedef parent | same as above | same | K6 |
| struct_alias_array_pattern | DIVERGENT | packed_elem_width 96 / missing | parameter typespec of `rule_t [1:0] AddrMap` | `struct_typespec (rule_t)` | `int_typespec` / packed_array_typespec | K6 |
| struct_member_typeparam_array | DIVERGENT | `width_o = 40` / 1 | `type_parameter bundle_t` typespec | `struct_typespec` | `logic_typespec` | K6 |
| typeparam_genscope_struct | DIVERGENT | `\gen_outs[0].k [13:0]` / [1:0] | gen-scope `k` | `struct_net` | `struct_var` | K6 |
| typeparam_struct_sibling_member_offset | DIVERGENT | `req [18:0]` / [8:0] | typespec_member `ar` over a type parameter | bound type | default | K6 |
| positional_type_param | DIVERGENT | `w = 8'h20` / 1 | `type_parameter T` of `i1` (positional override) | bound to `logic [31:0]` | default `logic` | K6 |
| dyn_elem_field_ff_override | STATUS_DIFF OK/NO_GATES | packed_elem_width 26 / 2 | `typespec_member sbe` ref_typespec | `struct_typespec (sbp::sbe_t)` | `logic_typespec` | K6 |
| lrm_type_operator | DIVERGENT | `sv` unsigned / signed | `type(s)` localparam and nets typed by type() | no typespec | logic_typespec | K6 |
| lrm_unit_scope | DIVERGENT | `z` 1 bit / 6 | port typespec `$unit::word_t`; `$unit::unit_mix` call | `unsupported_typespec`; `ref_obj` | `logic_typespec`; `func_call` | K6 |
| param_2d_unpacked_default_map | STATUS_DIFF OK/NO_GATES | IdTable folded / not | function return `ret` | `ref_var` | `packed_array_var` | K6 |
| genscope_func_stream_slice_param | DIVERGENT | `lrotcol.out [15:0]` / 1 bit | def-view func_call arguments in a gen named_begin | `bit_select matrix_indices` arguments | none | K7 |
| genscope_func_typedef_multirange | DIVERGENT | same | same | same | same | K7 |
| lrm_assign_pattern_lhs | STATUS_DIFF NO_GATES/OK | | assignment Lhs `'{x, y, z}` | `unsupported_expr` | operation 75 | K7 (Surelog cannot) |
| valueless_param_ref_not_a_signal | STATUS_DIFF OK/READ_FAIL | | design / top | `work@top` elaborated | `unnamed`, no top (slang does not elaborate a top with a valueless parameter) | K7 |

## Clusters (by responsible object)

| cluster | object | tests | taken by this pass |
|---|---|---|---|
| K4 | constant values and encodings (parameter values, folded calls, enum constants, literal sizes) | 17 | no: passes 521 (ref_typespec under constants) and 522 (constant value forms) |
| K6 | typespec of typedefs / type parameters / typed parameters | 17 | no (one object each) |
| K5 | hier_path elements and port actual select kinds | 9 | no: pass 518 (interface port actuals, hierarchical paths) |
| K1 | packed_array_var shape of a packed array over a typedef outside the module body | 6 (+3 K6 neighbours) | yes: three homes (array_var element, interface variable, generate-scope vector typedef) |
| K2 | gen-scope cont_assign fold of a const-initialised variable | 2 | yes |
| K3 | keyed-pattern value naming a package struct parameter | 2 | yes |
| K7 | other (def-view gen function arguments, Surelog unsupported, slang top selection) | 4 | no |

The four targets whose uhdm2rtlil row is not CMP_NOTEQUAL (dyn_elem_field_ff_override,
positional_type_param, typeparam_nested_member_port_actual, typeparam_struct_sibling_member_offset):
their DOWNSTREAM-lane databases (flags `-DSYNTHESIS -filterprotected`) read CMP_EQUAL too, and
the strict comparator's first difference is the netlist's cause in all four. The plugin follows
a `ref_typespec`'s actual where uhdm-cmp only compares kind-level content:

| test | strict first difference | golden | ours |
|---|---|---|---|
| dyn_elem_field_ff_override | #87 type: the actual of typespec_member `sbe` | `struct_typespec sbp::sbe_t` (8:11) | `logic_typespec` (31:5) |
| positional_type_param | #169 fullname: `type_parameter T` of `i1` | `work@dut.i1.T` bound to `logic [31:0]` (14:11) | `work@inner.T`, the default `logic` (9:35) |
| typeparam_nested_member_port_actual | #57 line: the logic_typespec under the type-parameter member `req` | the bound type (16:38) | the default (19:27) |
| typeparam_struct_sibling_member_offset | #64 line: same, member `ar` | bound (10:27) | default (19:5) |

All four are cluster K6 (a type-parameter-bound typespec read through a struct member or an
instance's type parameter); the uhdm-cmp blindness is that the logic_typespec kind matches while
the plugin reads the RANGE of the object the ref points at. Not taken by this pass.
