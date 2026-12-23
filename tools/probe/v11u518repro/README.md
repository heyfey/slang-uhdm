# v11u518 — adversarial verification of r11u518 (interface-member and hierarchical-path port actuals, Surelog v1.88)

Verdict: **ACCEPT-WITH-FIX**. One break (7 cells, pristine EQUAL, r11u518 STRICT fullname(5)), fixed
under its own switch. The residue the implementer left open (the modport post-passes skipped on
designs with no typedef) is taken, under its own switch.

Measured at 6a1c95e87 (the implementer's patch applied there), then rebased onto cf86e76e6 (pass 519
landed) and onto 455fb46d9 (pass 520 landed, the delivered base). Both rebases applied without conflict. Direction everywhere: golden (Surelog v1.88) first,
ours second.

## Fixes (both inside § ifaceMemberActualKeepsPath518)

### R11V518_HCKIND_OFF (§ ifaceMemberActualKeepsPath518): only the kinds Surelog's isVarOrNet lists keep the path

NetlistElaboration.cpp:1548-1563 recompiles a port actual unreduced only when the reduced result
(or a top-level operand of a reduced operation) is a logic_var, bit_var, packed_array_var,
array_var, struct_var, enum_var, logic_net, array_net or struct_net. r11u518 kept the hier_path for
every member. A member of type int, integer, byte, shortint, longint or real (int_var,
integer_var, ..., real_var) still reduces to the view's object and is handed to the child port, as
before v1.88. Grid vk: `int a; int r; modport mp(input a, output r)` + `leaf u(.i(p.a), .o(p.r))`
was EQUAL on the pristine binary and STRICT_NOTEQUAL fullname(5) on r11u518 (golden
`work@top.m.u.o.r`, r11u518 `work@top.m.p.r`). This happened for int, integer, byte, shortint,
longint and real members, and for the ordered connection. Fix: src/ModuleEmit.cpp runs the old
resolution and skips it only when the view object is a listed kind (`hcKeepKind518`).
src/UhdmExporter.cpp's widened § modportOpOrphanReparent209 trigger takes the same list. All 7
broken cells are EQUAL again, and 4 cells convert (vk int_arr, int_bitsel, mixed_int_logic, vh
bit_int).

### R11V518_POSTNOTD_OFF (§ ifaceMemberActualKeepsPath518): the modport post-passes run on designs with no typedef

UhdmExporter::exportDesign returned early (`if (byName.empty()) return final287(finish241());`) before
§ portConnOpLeafChain209 and § modportOpOrphanReparent209. Those post-passes now also run on that
path, once, under lawFixOn(518) and R11U518_HCKEEPPATH. Evidence: vh/not_actual (no typedef) was
STRICT fullname(1), while vh/not_actual_td (the same design with one typedef) was EQUAL. Both read
EQUAL now. Reach at 6a1c95e87, final binary against r11u518's binary: probe 8 more conversions
(r11u155 IC i05, r11u162verify isc c07, r11u202 IM f01 f03, v11u209 IM v12 v14, v11u313 VG vg42,
v11u317 VA va09: STRICT fullname -> EQUAL); uhdm2rtlil iface_member_child_port_actual t and
iface_member_expr_actual_two_ports t STRICT fullname -> CMP_EQUAL; iface_member_in_instance_actual_expr
t fullname(19) -> endcol(10). Nothing moved away.

## Reproduction (6a1c95e87)

- The implementer's 26 tests/probe cases: 26 of 26 EQUAL; 16 were NOT_EQUAL on the pristine binary.
- uhdm2rtlil 14 conversions, Surelog IfaceArrayPortParamSize d/t and OneNetModPort d/t, downstream 2 to
  IDENTICAL: all reproduced (see the gate below).
- Probe: the implementer claimed 54 conversions over 2319 cases. The full probe stage with r11u518's
  binary gives 69 conversions, 6 NOT_EQUAL -> STRICT_NOTEQUAL and 0 away. With this pass the count is 77 conversions plus 4
  NOT_EQUAL -> STRICT_NOTEQUAL, and 0 away.

## Switch-off identity (6a1c95e87)

The set is 26 + 74 cases of this pass and r11u518, 20 random probe cases, 20 random uhdm2rtlil tests and
the 9 claimed movers in both modes: 178 databases, same work paths, old output deleted before each run.

| run | databases differing from pristine | from r11u518 | from final |
|---|---|---|---|
| R11U518_OFF=1 | 0 | 100 | 93 |
| the four R11U518_* law switches together | 0 | 100 | 93 |
| R11V518_OFF=1 | 100 | 0 | 20 |
| R11U518_HCKEEPPATH_OFF | 43 | 57 | 50 |
| R11U518_IFPORTARRELEM_OFF | 76 | 37 | 17 |
| R11U518_HPLITIDXBITSEL_OFF | 72 | 41 | 21 |
| R11U518_HPSELOPHP_OFF | 88 | 25 | 5 |
| R11V518_POSTNOTD_OFF | 92 | 12 | 9 |
| R11V518_HCKIND_OFF | 100 | 9 | 12 |

After the rebase (cf86e76e6), with R11U518_OFF=1 against /tmp/pris_cf86e76e6.bin, 157 of 157 databases are identical.

## Attack grid (6a1c95e87; pristine, r11u518, verified)

Axes: member kinds (logic, bit, int family, real, enum, packed struct whole and field, unpacked
array element and whole, struct net, wire), named / ordered / modport-qualified (`b.mp`) /
generic-port connections, two levels of interface ports, two enclosing instances, generate
scopes, operators / concatenations / casts / ternaries over members, an inout member, interface-array
port elements indexed by literal / parameter / expression / genvar / sized literal / spaced text,
ascending and descending and 2-D port ranges, hier paths with literal indices into interface arrays,
2-D and nested interface arrays, generate arrays (nested, inside an if-generate), module-instance arrays,
struct members, method calls, and part-select bounds over interface parameters (`p.W`) and struct
parameters (`C.W`) mixed with plain parameters.

Totals over 74 cases: the law works in 42; right/right (abstain) in 11; residue (wrong/wrong) in 21;
r11u518 breaks fixed in 7 (counted in right/right).

| grid | case | pristine 6a1c95e87 | r11u518 | verified | cell |
|---|---|---|---|---|---|
| vb | as_port_actual | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | based_idx | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | gen_if_name | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | gen_member_struct | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | in_always | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | in_function | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | large_idx | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | member_end | EQUAL | EQUAL | EQUAL | abstain/right |
| vb | method_call | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | modarr_port | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | nested_gen | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | nested_iface | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | param_index_comp | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | struct_member | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | two_d_arr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vb | two_reads | NOT_EQUAL | EQUAL | EQUAL | law works |
| vb | var_trailing_idx | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | expr_idx | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | gen_if_inside | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | gen_ordered | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | hex_idx | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | local_and_port | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | no_modport | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | param_idx | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | range_asc | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | range_desc | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | spaces | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | two_d | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| ve | two_deep | NOT_EQUAL | EQUAL | EQUAL | law works |
| ve | whole_pass | EQUAL | EQUAL | EQUAL | abstain/right |
| vh | arr_elem_member | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vh | bit_int | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(3) | EQUAL | law works |
| vh | cast_actual | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(3) | STRICT_NOTEQUAL differ:fullname(2) | residue |
| vh | concat_actual | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(2) | EQUAL | law works |
| vh | conn_modport | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | enum_member | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | gen_generic | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vh | gen_member | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vh | generic_port | EQUAL | EQUAL | EQUAL | abstain/right |
| vh | inout_port | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | int_logic_concat | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(2) | EQUAL | law works |
| vh | ipsel_param | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vh | last_writer | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | mixed_named_local | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | not_actual | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(1) | EQUAL | law works |
| vh | not_actual_td | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | ordered_struct | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | param_iface | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | port_mp_wire_out | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | struct_field | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | struct_net | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| vh | struct_whole | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | ternary_actual | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(9) | EQUAL | law works |
| vh | two_inst | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | two_level | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | unpacked_elem | NOT_EQUAL | EQUAL | EQUAL | law works |
| vh | unpacked_whole | NOT_EQUAL | EQUAL | EQUAL | law works |
| vk | byte_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | int_arr | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(3) | EQUAL | law works |
| vk | int_bitsel | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(3) | EQUAL | law works |
| vk | int_not | STRICT_NOTEQUAL differ:depth(1) | STRICT_NOTEQUAL differ:fullname(3) | STRICT_NOTEQUAL differ:depth(1) | residue |
| vk | int_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | int_ordered | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | integer_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | longint_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | mixed_int_logic | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(3) | EQUAL | law works |
| vk | real_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vk | shortint_only | EQUAL | STRICT_NOTEQUAL differ:fullname(5) | EQUAL | r11u518 BREAK, fixed by R11V518_HCKIND |
| vo | iface_param_bare | NOT_EQUAL | EQUAL | EQUAL | law works |
| vo | iface_param_bound | NOT_EQUAL | EQUAL | EQUAL | law works |
| vo | iface_param_ips | EQUAL | EQUAL | EQUAL | abstain/right |
| vo | plain_bound_mixed | NOT_EQUAL | STRICT_NOTEQUAL differ:fullname(4) | STRICT_NOTEQUAL differ:fullname(4) | residue |
| vo | struct_param_bound | NOT_EQUAL | EQUAL | EQUAL | law works |
| vo | struct_param_two | NOT_EQUAL | EQUAL | EQUAL | law works |

## Residues (first differing object, golden vs ours; tools/probe/v11u518repro/cases)

- ve param_idx, expr_idx, hex_idx, spaces (`arr [0]`): § ifacePortArrElemConnSyntax518's definition-view
  arm reads a literal index only. Golden makes a bit_select `work@mid.u.arr` whose index is the
  written expression (`K`, `N-1`, `1'b1`); ours is ref_obj `work@mid.u.o.arr`. The elaborated view is
  right.
- ve two_d (2-D interface-array port), range_desc (`[2:1]` port, golden maps `arr[2]` to element 0),
  no_modport (golden `interface_array` under the definition): faces next to the law.
- vh gen_member (`p.a[g]` with a genvar index) and ipsel_param (`p.a[K+:4]`): the Reduce::Yes compile
  gives a bit_select or indexed_part_select, which is not a variable or net, so golden keeps the
  REDUCED select (`work@mid.G.u.i.p.a[g].a`, `p.a[8+:4]`). We emit the unreduced hier_path. This was
  wrong on the pristine binary too.
- vh cast_actual (STRICT fullname(2)), arr_elem_member, gen_generic, struct_net; vk int_not (STRICT
  depth(1), as on the pristine binary).
- vb based_idx (`f['d1].v[3]`: golden bit_select, the index constant `'d1` size -1),
  param_index_comp (`f[P].v[3]`), two_d_arr, nested_iface, method_call, gen_member_struct;
  vo plain_bound_mixed (STRICT fullname(4)).

## Retired § ifaceSigConnNamedByChildPort155

Every probe case and corpus row that law made equal is covered by the full stages: no row moved
away. The probe cases that name the law (r11u155 IC, r11u162verify cx/isc, v11u155 IC) are all EQUAL
or toward golden: IC i01 i02 i04 i05 i06 i07, v11u155 IC c01-c06 c08-c13 c15, isc c01 c04-c12 EQUAL;
isc c02 col(2) and c13 fullname(1) moved from NOT_EQUAL to STRICT. The retired law's
§ mpOrphanLaterWriter209v note no longer runs; no probe case or row moved because of that.

## Gate (6a1c95e87, final binary, against the master's control rows at 6a1c95e87)

| stage | rows | toward | away | same-rank changes |
|---|---|---|---|---|
| probe (full) | 34067 common + 100 new | 81 (77 to EQUAL, 4 to STRICT) | 0 | 1 (r11u217verify IM m05 fullname(4) -> fullname(2)) |
| uhdm2rtlil both modes | 3066 | 18 | 0 | 2 (iface_inst_port_from_iface_port_member d/t fullname(8) -> col(2)) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 (IfaceArrayPortParamSize d/t, OneNetModPort d/t) | 0 | 0 |
| sv-tests | 2346 | 0 | 0 | 1 (rsd: SURELOG_CRASH -> TIMEOUT; re-run alone, the pristine and the final binary both read TIMEOUT, and the master's controls read SURELOG_CRASH at cf86e76e6 and TIMEOUT at 455fb46d9: not the binary) |
| downstream | 1533 | 2 (func_formal_struct_field_select_rmw EQUIVALENT -> IDENTICAL, iface_array_port_param_size STATUS_DIFF -> IDENTICAL) | 0 | 0 |

uhdm2rtlil toward: OneNetModport, iface_array_elem_member_select, iface_array_port_param_size,
iface_field_as_port_actual, iface_member_child_port_actual, iface_member_expr_actual_two_ports,
iface_own_port_modport_clk and iface_sig_in_child_port go to CMP_EQUAL in both modes (16 rows);
iface_member_in_instance_actual_expr goes to STRICT_NOTEQUAL endcol(10) in both modes (2 rows).

The new tests/probe cases (r11u518repro 26, v11u518repro 53): EQUAL 79 of 79.

## Rebase onto cf86e76e6 (pass 519 landed)

The diff applied without conflict; tests/LAWS.md was regenerated. Final binary built at cf86e76e6,
measured against the master's control rows at cf86e76e6 (/tmp/int519):

| stage | rows | toward | away | same-rank changes |
|---|---|---|---|---|
| probe (full) | 34165 common + 79 new | 81 | 0 | 1 (r11u217verify IM m05 fullname(4) -> fullname(2)) |
| uhdm2rtlil both modes | 3066 | 18 (the same rows as at 6a1c95e87) | 0 | 2 (iface_inst_port_from_iface_port_member d/t fullname(8) -> col(2)) |
| Surelog movers (IfaceArrayPortParamSize, OneNetModPort, OneNetModPortGeneric, OneNetInterf, OneNetRange; both modes) | 10 | 4 | 0 | 0 |
| downstream (func_formal_struct_field_select_rmw, iface_array_port_param_size, OneNetModport, iface_*) | 96 | 2 | 0 | 0 |

The new tests/probe cases (r11u518repro 26, v11u518repro 53) are all EQUAL (79 of 79). With R11U518_OFF=1
against /tmp/pris_cf86e76e6.bin, 157 of 157 switch-set databases are byte-identical. sv-tests and the
whole Surelog suite were not re-run at cf86e76e6; the landing gate runs them.

## Rebase onto 455fb46d9 (pass 520 landed): the delivered base

The diff applied without conflict (src/ModuleEmit.cpp too); tests/LAWS.md was regenerated. Measured
against the master's control rows at 455fb46d9 (/tmp/int520): probe 34246 common + 79 new, 81 toward,
0 away, 1 same-rank change (r11u217verify IM m05 fullname(4) -> fullname(2)). uhdm2rtlil 3066 rows:
18 toward, 0 away, 2 same-rank changes (iface_inst_port_from_iface_port_member d/t fullname(8) ->
col(2)). Surelog movers 10 rows: 4 toward, 0 away. Downstream movers 96 tests: 2 toward, 0 away. The new
tests/probe cases are EQUAL (79 of 79). With R11U518_OFF=1 against /tmp/pris_455fb46d9.bin, 157 of 157
databases are byte-identical.
