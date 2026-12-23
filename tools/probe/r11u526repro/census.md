# r11u526 census: the 42 downstream DIVERGENT / STATUS_DIFF rows

Direction: golden = Surelog v1.88 (`-`), ours = slang-uhdm (`+`). Source of
every row: the HEAD control downstream runs at 05e128883 and 5da6720e2 (the same verdicts for all 42) (its netlists, the
plugin's log) and the dump of the cached golden database beside our
`slang.uhdm`, ids, files and spans stripped. "Responsible object" is the first
object the plugin reads differently on the netlist's path. "Verdict, this
pass" is the downstream stage on this pass's binary (README.md, measurements).
Clusters as in pass 523's census: K1 packed_array_var shapes, K4 constant
values and encodings, K5 hierarchical paths and port actual select kinds, K6
typespecs of typedefs / type parameters, K7 other.

| test | verdict at base | verdict, this pass | symptom (golden / ours) | responsible UHDM object | golden | ours | cluster | fixed or residue |
|---|---|---|---|---|---|---|---|---|
| block_local_packed_struct_array_dyn_write | STATUS_DIFF OK/READ_FAIL | STATUS_DIFF OK/READ_FAIL | READ_FAIL: `Could not resolve struct member access slots[sel].key[0][cnt*32+:32]`, procmux double driver | block-local packed_array_var `slots` vpiRange; hier_path element `key` | range present; `ref_obj key` under a var_select | no range; `indexed_part_select key[j]` | K1+K5 | residue |
| enum_funcsized_member_replication | DIVERGENT OK/OK | DIVERGENT OK/OK | 30-bit ports / 1 bit | package typedef `ext_dec_lc_state_t` kind + parameter value encoding | packed_array_typespec + alias; `UINT:5` constType 9 | logic_typespec; `INT:5` constType 7; extra package typedef | K4/K6 | residue |
| enum_sized_cast_member | STATUS_DIFF OK/NO_GATES | IDENTICAL OK/OK | enum arms 0..4 / all 0 | enum_const values of size-cast members | `UINT:k` size 3 | `INT:0` size 64 | K4 (v1.88 enum cast reduce) | fixed (§ enumCastInitReduced526) |
| func_local_array_elem_fold | DIVERGENT OK/OK | DIVERGENT OK/OK | `64'h0300..01` / 0 | module cont_assign folded function constant | `UINT:216172782113783809` | `UINT:0` | K4 (function-run replay, pass 521) | residue |
| func_local_packed2d_outer_partselect | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | function-local `m` unresolved | `'0` constant; return ref actual | `'0` size -1; `logic_var m` | 24-bit BIN; `part_select m` | K6 | residue |
| func_local_typedef_unpacked_array | DIVERGENT OK/OK | DIVERGENT OK/OK | packed result / 1-bit elements | function-local array_var typespec | `array_typespec (perm_t)` | anonymous array_typespec + vpiArrayType | K6 | residue |
| gen_scope_iface_member_clk_actual | STATUS_DIFF OK/NO_GATES | IDENTICAL OK/OK | memory not driven (NO_GATES) | hier_path `p.d[w][k]` trailing element | `var_select d` exprs [w, k] | `bit_select d[w]` index k | K5 | fixed (§ ifacePathMultiSelVarSel526) |
| genscope_fifo_dyn_write | DIVERGENT OK/OK | DIVERGENT OK/OK | packed_elem_width 16 / 1 | gen-scope `fifo_mem_q` element over a type parameter; gen-scope assignment | logic_var with range; assignment present | logic_typespec, no range; assignment missing | K1/K6 | residue |
| genscope_func_stream_slice_param | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `lrotcol.out [15:0]` / 1 bit | def-view func_call arguments in a gen named_begin | bit_select arguments | none | K7 | residue |
| genscope_func_typedef_multirange | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | same | same | same | same | K7 | residue |
| genvar_param_slice_by_struct_array_member | DIVERGENT OK/OK | DIVERGENT OK/OK | DataDefault value | package param_assign Rhs | operation (concat) | folded BIN constant | K4 | residue |
| hier_child_param_read | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `v = 11` / 0 | elab param_assign of overridden `o.P` | `'{11, 12}` | `'{0, 3}` | K4 | residue |
| iface_2d_member_elem_select | STATUS_DIFF OK/NO_GATES | IDENTICAL OK/OK | `\p.a (a_flat)` / x | hier_path `p.d[w][0]`, `i.y[w]` elements | `var_select d` [w, 0]; `bit_select y` | `bit_select d[w]`; hier_path | K5 | fixed (§ ifacePathMultiSelVarSel526) |
| iface_array_port_elem_member_elem_read | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | valid select swapped | struct_typespec instance of an interface typedef | instance `work@types` | `work@fi` | K6 | residue |
| iface_array_slice_actual | STATUS_DIFF OK/READ_FAIL | IDENTICAL OK/OK | READ_FAIL: `Could not find wire 'b' for bit select` | port high_conn `.rx(b[0:1])` (both views) | `part_select b` [0:1], vpiDefName b | `bit_select b`, index `UINT:0` / `0:1` | K5 | fixed (§ ifaceArrSliceConnPartSel526) |
| iface_method_nested_query_call | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | nested call folded | hier_path `flit_vc_if[i].valid` element | `ref_obj flit_vc_if[i].valid` | `ref_obj valid` | K5 | residue |
| inside_wildcard_pattern_member | DIVERGENT OK/OK | EQUIVALENT OK/OK | wildcard bits folded to 0 | package parameter value of `(dev_w)'('b??1?_????)` | `BIN:??1?????` size 8 | `UINT:0` size 32 | K4 (v1.88 wildcard cast image) | fixed (§ unkBinCastWildcardImage526) |
| instance_array_port_split | DIVERGENT OK/OK | IDENTICAL OK/OK | per-element re-slice | instance-array element high_conn (UDP-shaped ordered list) | `ref_obj work@top.onebit` (whole) | `part_select` / `bit_select` per element | K5 | fixed (§ arrayElemUdpFormConnWhole526) |
| local_param_shadows_import | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | `CoproInstr` value 0 | tagged-pattern constants of the local parameter; extra elab parameter | sized, unparented | extra parameter, parented | K4 | residue |
| lrm_assign_pattern_lhs | STATUS_DIFF NO_GATES/OK | STATUS_DIFF NO_GATES/OK | golden NO_GATES | assignment Lhs `'{x, y, z}` | `unsupported_expr` | operation 75 | K7 (Surelog cannot) | residue |
| lrm_type_operator | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `sv` unsigned / signed | `type(s)` localparam and nets typed by type() | no typespec | logic_typespec | K6 | residue |
| lrm_unit_scope | DIVERGENT OK/OK | DIVERGENT OK/OK | `z` 1 bit / 6 | port typespec `$unit::word_t`; `$unit::unit_mix` call | `unsupported_typespec`; `ref_obj` | `logic_typespec`; `func_call` | K6 | residue |
| net_whole_assign_genscope_inst | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `Mask = 4'hb` / memory | function-local array_var `m` typespec | array_typespec (mask_t) | anonymous | K6 | residue |
| packed_typedef_elem_leaf_width | DIVERGENT OK/OK | DIVERGENT OK/OK | packed_leaf_width 4 / missing | port `logic_net ptr` typespec | `logic_typespec (Idx)` | anonymous logic_typespec | K6 | residue |
| param_2d_unpacked_default_map | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | IdTable not folded | function return `ret` | `ref_var` | `packed_array_var` | K6 | residue |
| param_array_wildcard | DIVERGENT OK/OK | DIVERGENT OK/OK | DAM x-bits / zeros | elab param_assign of the override `{17'bx, 15'b...}` | x-extended `64'bxxx...` | zero-extended `64'b000...x` | K4 | residue |
| param_packed_2d_elem_select_int_typespec | DIVERGENT OK/OK | DIVERGENT OK/OK | element select width | package param_assign constants | vpiSize 20 | vpiSize 32 | K4 | residue |
| pkg_param_cast_width | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | 264-bit constant / all x | package enum typespec instance, tagged-pattern constants | enum ts in sha3_pkg | kmac_pkg | K4/K6 | residue |
| pkg_struct_param_const_function | STATUS_DIFF NO_GATES/CRASH | EQUIVALENT NO_GATES/NO_GATES | CRASH: plugin `stoull` out_of_range | package param_assign Rhs of `default_cfg(32, 32, 1, MinimalOpt)` | `BIN:` 130 bits, decompile bits, constType 3 | `UINT` size 32, decompile `5070602402093509226712814059523` | K4 (wide call fold) | fixed (§ pkgElabCallFoldWide526) |
| pkg_struct_param_default_const_function | STATUS_DIFF NO_GATES/CRASH | DIVERGENT NO_GATES/NO_GATES | CRASH: same | same | same | same | K4 (wide call fold) | moved (§ pkgElabCallFoldWide526), residue: other objects |
| struct_alias_array_pattern | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | packed_elem_width 96 / missing | parameter typespec of `rule_t [1:0] AddrMap` | `struct_typespec (rule_t)` | int / packed_array_typespec | K6 | residue |
| struct_member_typeparam_array | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `width_o = 40` / 1 | `type_parameter bundle_t` typespec | `struct_typespec` | `logic_typespec` | K6 | residue |
| struct_param_indexed_member_read | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | latency read X | package typedef alias `grp_fmt_alias_t` kind and range | packed_array_typespec, folded range | logic_typespec, unfolded range | K6 | residue |
| struct_param_member_bit_select | STATUS_DIFF OK/CRASH | DIVERGENT OK/OK | CRASH: plugin `stoull` out_of_range | package param_assign Rhs of `build(CFG)` | `func_call build` (argument the pattern) | `UINT` size 32, decompile `780314572380908642369544` | K4 (wide call fold) | moved (§ pkgElabCallFoldWide526), residue: other objects |
| struct_port_array_elem_member_partsel | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | `local_rep` not driven | hier_path `nd_req_i.d_req[d-2].reps[31:0]` elements | `bit_select (nd_req_i.d_req[d - 2])`, hier_path | `bit_select` with a doubled full name, `ref_obj` | K5 | residue |
| struct_unpacked_array_member_genvar | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | field_combo not resolved | ref_obj `next_c` vpiActual; struct typespec range | `logic_var` actual | none | K5 | residue |
| typaram_pav_dims | DIVERGENT OK/OK | DIVERGENT OK/OK | packed_elem_width 16 / missing | module typedef ref_typespec name | `work@m.data_t` | `data_t` | K6 | residue |
| typaram_struct_array_pattern_write | DIVERGENT OK/OK | DIVERGENT OK/OK | element d_i[8] / d_i[0] | tagged-pattern constants | unparented, sized | parented | K4 | residue |
| typaram_typedef_2d | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `wire [63:0] e` / 1 bit | typedef over a type parameter | logic_typespec `work@m.entry_t` | unscoped, extra vpiNetType | K6 (pass 525) | residue |
| valueless_param_ref_not_a_signal | STATUS_DIFF OK/READ_FAIL | STATUS_DIFF OK/READ_FAIL | READ_FAIL: `Module \repl ... not part of the design` | design top | `work@top` elaborated | no top (slang does not elaborate a top with a valueless parameter) | K7 (slang) | residue |
| yosys_issue_6120_default_assignment_pattern | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | `ini = 16'ha5a5` / x | `logic_var ini` vpiExpr; default pattern | pattern operation | none | K4 | residue |
| yosys_issue_6346_unsized_literal_bit31 | DIVERGENT NO_GATES/NO_GATES | DIVERGENT NO_GATES/NO_GATES | 40'h0080000000 / sign-extended | cont_assign constants `'h80000000`, `'sh80000000`; `('shFFFFFFFF == -1)` fold | HEX size 40; fold 0 | size -1 / INT:-2147483648; fold 1 | K4 | residue |

## Clusters taken by this pass

| object | law | rows |
|---|---|---|
| enum_const value of a cast initializer | § enumCastInitReduced526 | enum_sized_cast_member |
| hier_path trailing element of a multi-select interface member | § ifacePathMultiSelVarSel526 | gen_scope_iface_member_clk_actual, iface_2d_member_elem_select |
| interface-array slice as a port actual | § ifaceArrSliceConnPartSel526 | iface_array_slice_actual |
| instance-array element high_conn of an ordered connection list | § arrayElemUdpFormConnWhole526 | instance_array_port_split (and arraycells, EQUIVALENT -> IDENTICAL) |
| size cast of a wildcard binary / hex literal (package parameter) | § unkBinCastWildcardImage526 | inside_wildcard_pattern_member |
| elaborated package Rhs of a call wider than 64 bits | § pkgElabCallFoldWide526 | pkg_struct_param_const_function, pkg_struct_param_default_const_function, struct_param_member_bit_select (the three CRASH rows) |

The other 33 rows are residues with the object named in the table; none of
them moved on this pass's binary.
