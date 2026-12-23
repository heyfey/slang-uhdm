# r11u534 census: the 104 downstream rows that are not IDENTICAL at b1f8cc091

Direction: golden = Surelog v1.88 (`-`, left), ours = slang-uhdm (`+`, right).
Source of every row: the downstream stage on the pristine binary of
b1f8cc091 (`--filter` the 104 targets; 21 DIVERGENT, 73 EQUIVALENT, 10
STATUS_DIFF, the same verdicts as the HEAD control), both lanes' RTLIL before
`hierarchy` (`*_nohier.il`), the netlists, the plugin's log, and the dumps of
the cached golden database beside our `slang.uhdm` (ids and spans stripped).

"RTLIL text kind" reads the two `_nohier.il` files after resolving yosys's
name table (`twines`): `names-only` equal once names are resolved (only the
numbering of the name table differs), `autoidx+src` equal modulo autoidx
counters and `src` spans, `order-only` the same lines in another order,
`content` a real difference (the first lines on each side are quoted).
"Responsible UHDM object" is the first object the plugin reads differently on
the netlist's path (DIVERGENT / STATUS_DIFF rows: pass 526's census,
re-checked: every one of the 31 is still there with the same verdict and the
same object); for an E1 row, the first dump difference.

Clusters. DIVERGENT / STATUS_DIFF as in passes 523 and 526: K1 packed_array_var
shapes, K4 constant values and encodings, K5 hierarchical paths and port
actual select kinds, K6 typespecs of typedefs / type parameters, K7 other.
EQUIVALENT rows by the kind of text difference: E1 no netlist difference
(name-table numbering, autoidx counters, line order); E2 a wide package
parameter's elaborated value; E3 typespec-derived attributes and widths
(`wiretype`, `packed_elem_width`, typaram module names); E4 parameter values
and constant forms; E5 expression shapes (select kinds, casts, hier_path);
E6 declarations, attributes and nets.

## Cluster ranking

Rows per cluster at d56b7638f (the control; b1f8cc091 reads the same), the
DIVERGENT / STATUS_DIFF clusters first, and what this pass's binary reads.

| rank | cluster | rows (DIVERGENT / STATUS_DIFF / EQUIVALENT) | object family | this pass |
|---|---|---|---|---|
| 1 | K6 typespecs of typedefs and type parameters | 8 / 3 / 0 (+K4/K6 2, K1/K6 1) | typedef-over-type-parameter typespecs, interface-typedef instance, function-local / port typedef names (pass 526 table) | residue (no row moved) |
| 2 | K4 constant values and encodings | 8 / 1 / 0 (+K4/K6 2) | wide or pattern parameter values, function-run folds, x-extension (pass 526 table) | residue |
| 3 | K5 hier_path elements and port-actual select kinds | 0 / 3 / 0 (+K1+K5 1) | hier_path element kinds and full names (pass 526 table) | residue |
| 4 | K7 other | 2 / 2 / 0 | Surelog cannot (`'{x,y,z}` Lhs), slang does not elaborate a valueless-parameter top, def-view func_call arguments in a gen block | residue |
| 5 | E1 no netlist difference | 0 / 0 / 25 | name-table numbering, autoidx counters, line order: parenting, sharing and fold encodings the plugin reads to the same netlist | residue (not a netlist effect) |
| 6 | E3 typespec-derived attributes and widths | 0 / 0 / 17 | `wiretype`, `packed_elem_width`, typaram module names from typedef / type-parameter typespecs (same family as K6) | residue |
| 7 | E4 parameter values and constant forms | 0 / 0 / 13 | override / default values and widths | 1 IDENTICAL (string_param_with_space, § strParamOvValue534); lrm_parameter_signed decoded (grid sgn) and left open |
| 8 | E5 expression shapes | 0 / 0 / 8 | select kinds, casts, hier_path, port actual concat | 1 IDENTICAL (lrm_const_cast, § constCastIsCastOp534) |
| 9 | E2 a multi-dimensional package parameter reference | 0 / 0 / 6 | elaborated `RndCnstLfsrPerm = RndCnstLfsrPermDefault` | 2 IDENTICAL (ibex_dummy_instr, ibex_if_stage, § mdimRefConcatKeepsRef534); 4 rows (ibex_core, ibex_lockstep, ibex_top, ibex_top_tracing) lose this difference and stay EQUIVALENT on the next one: the `PMPRstAddr` override in the hashed child paramod name |
| 10 | E6 declarations, attributes and nets | 0 / 0 / 4 | array_var attributes; Surelog's implicit nets named after called functions, an extra `NUMWAYS` net, a config-bound cell | 1 IDENTICAL (mem_decl_attrs, § elabArrayVarAttrs534) |

Verdicts on this pass's binary over the 104 rows: DIVERGENT 21, STATUS_DIFF
10, EQUIVALENT 68, IDENTICAL 5 (was 21 / 10 / 73 / 0); no row moved away.

## Rows

| test | verdict at base | statuses (surelog/slang) | RTLIL text kind | what the plugin reads differently (golden / ours) | responsible UHDM object (golden / ours) | cluster | this pass |
|---|---|---|---|---|---|---|---|
| ansi_grouped_typedef_port_dims | EQUIVALENT | OK/OK | content | `packed_elem_width 5` / none | grouped ANSI port typespec `TypesP::S5.a` ref / bare | E3 | EQUIVALENT |
| bits_pkg_typedef_alias | EQUIVALENT | OK/OK | content | wire `\pk::alias_t` / none | package typedef alias ref_typespec `pk::alias_t` / `pk::pk::alias_t` | E3 | EQUIVALENT |
| bits_type_param | EQUIVALENT | NO_GATES/NO_GATES | content | `nbits_o` 3 / 50 | localparam `$bits(entry_t)` over type parameters: Surelog reads the default `logic` members (3) / slang 50 | E4 | EQUIVALENT |
| block_local_packed_struct_array_dyn_write | STATUS_DIFF | OK/READ_FAIL | - | READ_FAIL: `Could not resolve struct member access slots[sel].key[0][cnt*32+:32]`, procmux double driver | block-local packed_array_var `slots` vpiRange; hier_path element `key`: range present; `ref_obj key` under a var_select / no range; `indexed_part_select key[j]` | K1+K5 | STATUS_DIFF |
| const_func_case_chain | EQUIVALENT | NO_GATES/NO_GATES | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `vpiTypespec:` / `\_logic_typespec: (pk::ifmt_logic_t)` | E1 | EQUIVALENT |
| dyn_elem_member_slice_compound_write | EQUIVALENT | OK/OK | content | golden `emit_dynamic_array_elem_field_write` wires / ours one `$eq` | hier_path element `key`: ref_obj / indexed_part_select (pass 526 K5) | E5 | EQUIVALENT |
| enum_funcsized_member_replication | DIVERGENT | OK/OK | - | 30-bit ports / 1 bit | package typedef `ext_dec_lc_state_t` kind + parameter value encoding: packed_array_typespec + alias; `UINT:5` constType 9 / logic_typespec; `INT:5` constType 7; extra package typedef | K4/K6 | DIVERGENT |
| ff_dead_both_branches | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_ref_typespec: (work@ff_dead_both_branches)` / `vpiLocalParam:1` | E1 | EQUIVALENT |
| ff_dead_guarded_reset | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_ref_typespec: (work@ff_dead_guarded_reset)` / `vpiLocalParam:1` | E1 | EQUIVALENT |
| ff_nested_cfg_guard | EQUIVALENT | OK/OK | content | paramod name `CFG=..\CFG=..` (golden lists CFG twice) | elab parameter `CFG` listed once / twice in golden (an extra parameter object) | E4 | EQUIVALENT |
| ff_reset_loop_named_pattern_cfg_index | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_operation:` / `\_operation:` | E1 | EQUIVALENT |
| for_decl_shadow | EQUIVALENT | NO_GATES/NO_GATES | order-only | nothing: the same RTLIL lines in another order | no netlist effect; first dump difference `vpiSigned:1` / `vpiSigned:1` | E1 | EQUIVALENT |
| foreach_comb | EQUIVALENT | OK/OK | content | golden `switch \set_i [0]` arms / none | foreach loop variable typespec: logic_typespec / array_typespec | E3 | EQUIVALENT |
| foreach_typeparam_packed_array_elems | EQUIVALENT | NO_GATES/NO_GATES | content | golden drives `cnt_o`, `data_o` per element / ours none | foreach over a type-parameter packed array: logic_typespec (p::data_t), packed_array_var / array_typespec, logic_net | E3 | EQUIVALENT |
| func_local_array_elem_fold | DIVERGENT | OK/OK | - | `64'h0300..01` / 0 | module cont_assign folded function constant: `UINT:216172782113783809` / `UINT:0` | K4 (function-run replay, pass 521) | DIVERGENT |
| func_local_dyn_indexed_partsel_write | EQUIVALENT | OK/OK | content | golden `$not/$and/$or` / ours `$f_cmp` SSA wires | function-local indexed part-select write `'1`: size -1 / size 1 | E5 | EQUIVALENT |
| func_local_localparam_inlined | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_begin: (work@dut.calc_count_next)` / `vpiParameter:` | E1 | EQUIVALENT |
| func_local_packed2d_outer_partselect | STATUS_DIFF | OK/NO_GATES | - | function-local `m` unresolved | `'0` constant; return ref actual: `'0` size -1; `logic_var m` / 24-bit BIN; `part_select m` | K6 | STATUS_DIFF |
| func_packed_enum_array_reverse | EQUIVALENT | OK/OK | content | golden `process_stmt_to_case` wires / ours one assign | function-local enum array reversal: operation / folded constant | E4 | EQUIVALENT |
| func_param_table_wrapper_override | EQUIVALENT | OK/OK | content | nothing but SSA counters (`blk_r_8` / `blk_r_9`) | function-local Lhs `r`: logic_var / part_select | E5 | EQUIVALENT |
| func_struct_array_member_cond_write | EQUIVALENT | OK/OK | content | golden `operator()` wires / ours fewer | package-function local packed range bound: ref kept / folded (pass 531 rank 8) | E4 | EQUIVALENT |
| func_unpacked_table_param | EQUIVALENT | NO_GATES/NO_GATES | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_array_typespec: (perm_lists_t)` / `vpiSize:1` | E1 | EQUIVALENT |
| func_upto | EQUIVALENT | NO_GATES/NO_GATES | content | connect constants `3'100` / `3'001` | function `upto` range typespec: logic_typespec / int_typespec (bit order) | E4 | EQUIVALENT |
| func_zero_arg_reads_signal | EQUIVALENT | OK/OK | content | wire `\h` / none | function-local member typed by an interface typedef: instance `work@child` / `work@types` | E3 | EQUIVALENT |
| genfor_local_unpacked_array_pattern_assign | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_constant:` / `\_indexed_part_select: sel_i (work@genfor_local_unpacked_array_pattern_assign.g_groups.u_mux.sel_i.sel_i)` | E1 | EQUIVALENT |
| genscope_fifo_dyn_write | DIVERGENT | OK/OK | - | packed_elem_width 16 / 1 | gen-scope `fifo_mem_q` element over a type parameter; gen-scope assignment: logic_var with range; assignment present / logic_typespec, no range; assignment missing | K1/K6 | DIVERGENT |
| genscope_func_stream_slice_param | DIVERGENT | NO_GATES/NO_GATES | - | `lrotcol.out [15:0]` / 1 bit | def-view func_call arguments in a gen named_begin: bit_select arguments / none | K7 | DIVERGENT |
| genscope_func_typedef_multirange | DIVERGENT | NO_GATES/NO_GATES | - | same | same: same / same | K7 | DIVERGENT |
| genvar_param_slice_by_struct_array_member | DIVERGENT | OK/OK | - | DataDefault value | package param_assign Rhs: operation (concat) / folded BIN constant | K4 | DIVERGENT |
| hierpath_packed_elem_field_partsel | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_ref_obj: (cam_in[i].tag)` / `\_part_select: tag (work@dut.cam_array.cam_in[i].tag[1:0].tag)` | E1 | EQUIVALENT |
| ibex_core | EQUIVALENT | OK/OK | content | `RndCnstLfsrPerm` as above; next layer: the paramod name of `ibex_cs_registers` / `ibex_core` lists `PMPRstAddr` in golden only | as above (fixed); next: the elaborated override `PMPRstAddr` (an unpacked-array parameter actual) is absent from the child listing the plugin hashes | E2 | EQUIVALENT |
| ibex_cs_registers | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_operation:` / `\_operation:` | E1 | EQUIVALENT |
| ibex_dummy_instr | EQUIVALENT | OK/OK | content | `parameter \RndCnstLfsrPerm 160'...` / `1'x` (and every paramod name carrying it) | elab param_assign Rhs of `parameter lfsr_perm_t RndCnstLfsrPerm = RndCnstLfsrPermDefault` (a >64-bit package parameter): `ref_obj RndCnstLfsrPermDefault` / folded `constant` UINT size 160 (value unreadable) | E2 | IDENTICAL |
| ibex_if_stage | EQUIVALENT | OK/OK | content | `parameter \RndCnstLfsrPerm 160'...` / `1'x` (and every paramod name carrying it) | elab param_assign Rhs of `parameter lfsr_perm_t RndCnstLfsrPerm = RndCnstLfsrPermDefault` (a >64-bit package parameter): `ref_obj RndCnstLfsrPermDefault` / folded `constant` UINT size 160 (value unreadable) | E2 | IDENTICAL |
| ibex_lockstep | EQUIVALENT | OK/OK | content | `RndCnstLfsrPerm` as above; next layer: the paramod name of `ibex_cs_registers` / `ibex_core` lists `PMPRstAddr` in golden only | as above (fixed); next: the elaborated override `PMPRstAddr` (an unpacked-array parameter actual) is absent from the child listing the plugin hashes | E2 | EQUIVALENT |
| ibex_pmp | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_operation:` / `\_operation:` | E1 | EQUIVALENT |
| ibex_top | EQUIVALENT | OK/OK | content | `RndCnstLfsrPerm` as above; next layer: the paramod name of `ibex_cs_registers` / `ibex_core` lists `PMPRstAddr` in golden only | as above (fixed); next: the elaborated override `PMPRstAddr` (an unpacked-array parameter actual) is absent from the child listing the plugin hashes | E2 | EQUIVALENT |
| ibex_top_tracing | EQUIVALENT | OK/OK | content | `RndCnstLfsrPerm` as above; next layer: the paramod name of `ibex_cs_registers` / `ibex_core` lists `PMPRstAddr` in golden only | as above (fixed); next: the elaborated override `PMPRstAddr` (an unpacked-array parameter actual) is absent from the child listing the plugin hashes | E2 | EQUIVALENT |
| iface_array_member_nested_elem_field | EQUIVALENT | NO_GATES/NO_GATES | order-only | nothing: the same RTLIL lines in another order | no netlist effect; first dump difference `\_bit_select: (work@iface_array_member_nested_elem_field.g_in.i.arr[g].arr)` / `\_hier_path: (i.arr[g])` | E1 | EQUIVALENT |
| iface_array_port_elem_member_elem_read | DIVERGENT | NO_GATES/NO_GATES | - | valid select swapped | struct_typespec instance of an interface typedef: instance `work@types` / `work@fi` | K6 | DIVERGENT |
| iface_member_packed_elem_select | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_ref_obj: (ICCM_BANK_HI)` / `\_ref_obj: (work@iccm_mem.mem_bank.rw_addr.ICCM_BANK_HI)` | E1 | EQUIVALENT |
| iface_method_call_type_param_inst | EQUIVALENT | OK/OK | content | function result widths 32 / 1 | type-parameter typespec ref in an interface method: `DATA_TYPE` / unnamed | E3 | EQUIVALENT |
| iface_method_nested_query_call | STATUS_DIFF | OK/NO_GATES | - | nested call folded | hier_path `flit_vc_if[i].valid` element: `ref_obj flit_vc_if[i].valid` / `ref_obj valid` | K5 | STATUS_DIFF |
| iface_port_typedef_func_local_member | EQUIVALENT | OK/OK | content | wire `\h` / none | function-local member typed by an interface typedef: instance `work@child` / `work@types` | E3 | EQUIVALENT |
| inside_wildcard_pattern_member | EQUIVALENT | OK/OK | content | `$eq` A_WIDTH 32 / 8 | package parameter value of a wildcard size cast (pass 526 residue: other members) | E4 | EQUIVALENT |
| inst_port_func_call_actual | EQUIVALENT | OK/OK | content | wires `\swap_bytes`, `\widen` / none | golden implicit logic_nets named after the called functions (Surelog quirk) | E6 | EQUIVALENT |
| instance_array_port_slice | EQUIVALENT | OK/OK | content | golden `CurrLRU` slices / none | golden extra logic_net `work@mux2.NUMWAYS` (Surelog quirk) | E6 | EQUIVALENT |
| jeras_tcb_gpio | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_gen_scope_array: (work@tcb_gpio_wrap.bus.gen_dly)` / `\_gen_scope_array: (work@tcb_gpio_wrap.bus.gen_rsp)` | E1 | EQUIVALENT |
| local_param_shadows_import | STATUS_DIFF | OK/NO_GATES | - | `CoproInstr` value 0 | tagged-pattern constants of the local parameter; extra elab parameter: sized, unparented / extra parameter, parented | K4 | STATUS_DIFF |
| lrm_array_reduction_with | EQUIVALENT | OK/OK | content | `$mux` chain / one assign | array reduction `with` ternary condition `item.index[0]`: hier_path / dropped | E5 | EQUIVALENT |
| lrm_assign_pattern_lhs | STATUS_DIFF | NO_GATES/OK | - | golden NO_GATES | assignment Lhs `'{x, y, z}`: `unsupported_expr` / operation 75 | K7 (Surelog cannot) | STATUS_DIFF |
| lrm_config_block | EQUIVALENT | OK/OK | content | cell `op_add` / `op_xor` | config-block cell binding: design top `work@op_xor` / `work@dut` | E6 | EQUIVALENT |
| lrm_const_cast | EQUIVALENT | OK/OK | content | an extra `$add`/`$xor` operand path (`$const` read as a call) | operation vpiCastOp over `const'(a)` / sys_func_call `$const` | E5 | IDENTICAL |
| lrm_parameter_signed | EQUIVALENT | OK/OK | content | `parameter \K 32'...` / `64'...` | elab param_assign Rhs of `parameter signed K = -2`: size 32 + int_typespec ref / size 64, no typespec | E4 | EQUIVALENT |
| lrm_type_operator | DIVERGENT | NO_GATES/NO_GATES | - | `sv` unsigned / signed | `type(s)` localparam and nets typed by type(): no typespec / logic_typespec | K6 | DIVERGENT |
| lrm_unit_scope | DIVERGENT | OK/OK | - | `z` 1 bit / 6 | port typespec `$unit::word_t`; `$unit::unit_mix` call: `unsupported_typespec`; `ref_obj` / `logic_typespec`; `func_call` | K6 | DIVERGENT |
| mem_decl_attrs | EQUIVALENT | OK/OK | content | `attribute \no_rw_check`, `\ram_style` on memory `mem_b` / none | elab array_var `mem_b` vpiAttribute: shared def-view attributes / none | E6 | IDENTICAL |
| packed_2d_row_single_index | EQUIVALENT | OK/OK | content | typaram module names `2_1` / `24_1` | packed 2-D typespec of a row select: logic_typespec / packed_array_typespec + int | E3 | EQUIVALENT |
| packed_array_struct | EQUIVALENT | NO_GATES/NO_GATES | order-only | nothing: the same RTLIL lines in another order | no netlist effect; first dump difference `\_packed_array_typespec:` / `\_struct_typespec:` | E1 | EQUIVALENT |
| packed_func_formal_elem_width | EQUIVALENT | NO_GATES/NO_GATES | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_param_assign:` / `\_func_call: (gsl)` | E1 | EQUIVALENT |
| packed_param_array_elem_if_arm | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_param_assign:` / `\_func_call: (mk_list)` | E1 | EQUIVALENT |
| packed_struct_array_fifo | EQUIVALENT | OK/OK | content | `packed_elem_width 12` / none | packed struct array typespec: packed_array_typespec / struct_typespec (d_t) | E3 | EQUIVALENT |
| packed_struct_array_member_read | EQUIVALENT | OK/OK | content | golden one wire / ours a 256-bit replication | packed struct array member read: packed_array_var listing / extra | E3 | EQUIVALENT |
| packed_typedef_elem_leaf_width | DIVERGENT | OK/OK | - | packed_leaf_width 4 / missing | port `logic_net ptr` typespec: `logic_typespec (Idx)` / anonymous logic_typespec | K6 | DIVERGENT |
| packed_typedef_elem_select | EQUIVALENT | OK/OK | content | `wiretype "\\p::sh_t"` / `"\\sh_t"` | module variable typespec of a package packed-array typedef: packed_array_typespec + `p::sh_t` alias / logic_typespec `sh_t` | E3 | EQUIVALENT |
| param_2d_unpacked_default_map | STATUS_DIFF | OK/NO_GATES | - | IdTable not folded | function return `ret`: `ref_var` / `packed_array_var` | K6 | STATUS_DIFF |
| param_array_wildcard | DIVERGENT | OK/OK | - | DAM x-bits / zeros | elab param_assign of the override `{17'bx, 15'b...}`: x-extended `64'bxxx...` / zero-extended `64'b000...x` | K4 | DIVERGENT |
| param_dyn_elem_select | EQUIVALENT | OK/OK | content | select wire widths 2 / 1 | package typedef `fmt_ut_t` re-listing (an extra logic_typespec) | E5 | EQUIVALENT |
| param_genscope_localparam_elem_override | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_operation:` / `UINT:2471377380` | E1 | EQUIVALENT |
| param_packed_2d_elem_select_int_typespec | DIVERGENT | OK/OK | - | element select width | package param_assign constants: vpiSize 20 / vpiSize 32 | K4 | DIVERGENT |
| param_packed_3d_elem_override | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_var_select: (INIT)` / `\_constant:` | E1 | EQUIVALENT |
| param_shadows_wildcard_import | EQUIVALENT | NO_GATES/NO_GATES | content | `W` 9 / 10, `s` width | parameter shadowing a wildcard import: typespec ref `q::q::ptr_t` / none | E4 | EQUIVALENT |
| param_unit_narrow_fold | EQUIVALENT | NO_GATES/NO_GATES | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `\_constant:` / `vpiTypespec:` | E1 | EQUIVALENT |
| partsel_param_bound | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_operation:` / `\_constant:` | E1 | EQUIVALENT |
| pkg_func_case_return_by_name | EQUIVALENT | OK/OK | content | case compare widths 3 / 64 | case_item constant `3'b000` BIN size 3 / UINT size 64 | E4 | EQUIVALENT |
| pkg_param_cast_width | DIVERGENT | NO_GATES/NO_GATES | - | 264-bit constant / all x | package enum typespec instance, tagged-pattern constants: enum ts in sha3_pkg / kmac_pkg | K4/K6 | DIVERGENT |
| pkg_struct_param_const_function | EQUIVALENT | NO_GATES/NO_GATES | content | `Cfg` bits | package struct parameter from a constant function (pass 526 BIN image: member values) | E4 | EQUIVALENT |
| pkg_struct_param_default_const_function | DIVERGENT | NO_GATES/NO_GATES | - | CRASH: same | same: same / same | K4 (wide call fold) | DIVERGENT |
| positional_concat_port_actual | EQUIVALENT | NO_GATES/NO_GATES | content | `a` = `{r2 r1}` / `{r2 r1 y_pos}` | ordered port actual concat: split ref_objs (Surelog quirk) / operation | E5 | EQUIVALENT |
| prim_lfsr_perm | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `vpiArgument:` / `\_operation:` | E1 | EQUIVALENT |
| real_param_condition | EQUIVALENT | OK/OK | content | golden keeps `$mux`/`$logic_not` / ours folds to 1, 0 | real localparam in a condition: unfolded operation / folded constant | E4 | EQUIVALENT |
| relayed_typeparam_dependent_default | EQUIVALENT | NO_GATES/NO_GATES | content | typaram module names `2_1` / `1_1` | relayed type-parameter default: struct/packed_array_typespec / logic_typespec | E3 | EQUIVALENT |
| reordered_pattern_param_override | EQUIVALENT | NO_GATES/NO_GATES | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `vpiDecompile:3'h0` / `vpiDecompile:0` | E1 | EQUIVALENT |
| string_param_with_space | EQUIVALENT | NO_GATES/NO_GATES | content | `parameter \msg` hash in the paramod name | elab param_assign Rhs of a string override: `STRING:a message with spaces` size 168 / the default `STRING:none` size 32 | E4 | IDENTICAL |
| struct_alias_array_pattern | DIVERGENT | NO_GATES/NO_GATES | - | packed_elem_width 96 / missing | parameter typespec of `rule_t [1:0] AddrMap`: `struct_typespec (rule_t)` / int / packed_array_typespec | K6 | DIVERGENT |
| struct_array_param_pattern | EQUIVALENT | OK/OK | names-only | nothing: RTLIL equal once the name table is resolved (only the twine numbering differs) | no netlist effect; first dump difference `vpiSize:64` / `vpiSize:3` | E1 | EQUIVALENT |
| struct_member_typeparam_array | DIVERGENT | NO_GATES/NO_GATES | - | `width_o = 40` / 1 | `type_parameter bundle_t` typespec: `struct_typespec` / `logic_typespec` | K6 | DIVERGENT |
| struct_param_indexed_member_read | STATUS_DIFF | OK/NO_GATES | - | latency read X | package typedef alias `grp_fmt_alias_t` kind and range: packed_array_typespec, folded range / logic_typespec, unfolded range | K6 | STATUS_DIFF |
| struct_param_member_bit_select | DIVERGENT | OK/OK | - | CRASH: plugin `stoull` out_of_range | package param_assign Rhs of `build(CFG)`: `func_call build` (argument the pattern) / `UINT` size 32, decompile `780314572380908642369544` | K4 (wide call fold) | DIVERGENT |
| struct_port_array_elem_member_partsel | STATUS_DIFF | OK/NO_GATES | - | `local_rep` not driven | hier_path `nd_req_i.d_req[d-2].reps[31:0]` elements: `bit_select (nd_req_i.d_req[d - 2])`, hier_path / `bit_select` with a doubled full name, `ref_obj` | K5 | STATUS_DIFF |
| struct_unpacked_array_member_genvar | STATUS_DIFF | OK/NO_GATES | - | field_combo not resolved | ref_obj `next_c` vpiActual; struct typespec range: `logic_var` actual / none | K5 | STATUS_DIFF |
| typaram_enum_port_two_statetypes | EQUIVALENT | OK/OK | autoidx+src | nothing: RTLIL equal modulo autoidx counters and src spans | no netlist effect; first dump difference `\_operation:` / `\_constant:` | E1 | EQUIVALENT |
| typaram_pav_dims | DIVERGENT | OK/OK | - | packed_elem_width 16 / missing | module typedef ref_typespec name: `work@m.data_t` / `data_t` | K6 | DIVERGENT |
| typaram_struct_array_pattern_write | DIVERGENT | OK/OK | - | element d_i[8] / d_i[0] | tagged-pattern constants: unparented, sized / parented | K4 | DIVERGENT |
| typaram_typedef_2d | DIVERGENT | NO_GATES/NO_GATES | - | `wire [63:0] e` / 1 bit | typedef over a type parameter: logic_typespec `work@m.entry_t` / unscoped, extra vpiNetType | K6 (pass 525) | DIVERGENT |
| typedef_bits_child_port_actual | EQUIVALENT | NO_GATES/NO_GATES | content | `packed_elem_width 2` / `29` | typedef `$bits` child actual: operation / folded constant | E3 | EQUIVALENT |
| typedef_chain_dims | EQUIVALENT | OK/OK | content | `wiretype` present / absent | module variable typed by a typedef chain: logic_var (data_t) / packed_array_var | E3 | EQUIVALENT |
| typedef_packed_alias_elem_dyn_row_select | EQUIVALENT | OK/OK | content | golden `seedA`/`seedB` direct / ours `$mux` | generate-scope ref `g[0].seedA`: ref_obj / operation | E5 | EQUIVALENT |
| typeparam_port_bits_localparam | EQUIVALENT | OK/OK | content | golden keeps `$add` cells / ours folds to `8'00011110` | localparam over a type parameter `$bits`: BIN 64 constant / UINT | E4 | EQUIVALENT |
| typeparam_relay_member_range | EQUIVALENT | OK/OK | content | `r` 7 / 9 bits | typedef range bound over a relayed type parameter (pass 517 5A) | E3 | EQUIVALENT |
| typeparam_struct_member_width | EQUIVALENT | NO_GATES/NO_GATES | content | golden slice `[36:1]` / ours an intermediate wire | struct member over a type parameter: logic_typespec with range / without | E3 | EQUIVALENT |
| unit_struct_member_pkg_type | EQUIVALENT | OK/OK | content | `wiretype "\\AdderResult"` absent / present | $unit struct member typed by a package type: unsupported_typespec / logic_typespec | E3 | EQUIVALENT |
| valueless_param_ref_not_a_signal | STATUS_DIFF | OK/READ_FAIL | - | READ_FAIL: `Module \repl ... not part of the design` | design top: `work@top` elaborated / no top (slang does not elaborate a top with a valueless parameter) | K7 (slang) | STATUS_DIFF |
| yosys_issue_6120_default_assignment_pattern | DIVERGENT | NO_GATES/NO_GATES | - | `ini = 16'ha5a5` / x | `logic_var ini` vpiExpr; default pattern: pattern operation / none | K4 | DIVERGENT |
