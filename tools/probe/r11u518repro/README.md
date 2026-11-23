# r11u518: interface-member and hierarchical-path port actuals, path names (Surelog v1.88)

Base 0543368e9 (the v1.88 matrix, passes 494 to 515). Clusters from pass 515's census (ranks 14, 16,
17, 18, 19 and the hier_path heads further down): 24 uhdm2rtlil tests and 3 Surelog-suite tests, 48
rows, every one still CMP_NOTEQUAL at the base (re-run with the pristine binary). Four switched
laws. No independent verifier has run on this pass; no full tests/sweep.sh run (the master gates at
landing). `R11U518_OFF=1` reproduces the pristine bytes (60 of 60 probe databases md5-identical).

Direction everywhere: LHS / `-` / A = golden (Surelog v1.88), RHS / `+` / B = ours.

## Laws

### § ifaceMemberActualKeepsPath518 (switch R11U518_HCKEEPPATH_OFF)

Surelog 7aaa918d99 (#4218). NetlistElaboration::high_conn_ compiles a port actual with
Reduce::Yes and, when the result is a variable or net (logic_var, bit_var, packed_array_var,
array_var, struct_var, enum_var, logic_net, array_net, struct_net) or an operation with such a
top-level operand, compiles it again with Reduce::No and keeps the unreduced hier_path / select /
operation (third_party/Surelog/src/DesignCompile/NetlistElaboration.cpp:1548-1585, named
connections; :1269-1293, ordered connections). Before v1.88 a modport port's member reduced to the
port view's object and the object was handed to the child port. Three sites:

- src/ModuleEmit.cpp, § ifacePortVarHighConn: the resolution to the view's variable / net is
  skipped; the hier_path we emit is the unreduced form (selects kept).
- src/ModuleEmit.cpp, § ifaceSigConnNamedByChildPort155: retired (the view object keeps its
  port-view name `work@top.m.p.a`, no child-port name).
- src/UhdmExporter.cpp, § modportOpOrphanReparent209: the orphan operation fires for any
  operand that names a view variable or net, not only a struct_net member.

Abstains: a locally instantiated interface and a modport-less interface port (golden kept the
hier_path before v1.88 as well; cases hca/localinst, hca/nomodport).

### § ifacePortArrElemConnSyntax518 (switch R11U518_IFPORTARRELEM_OFF)

An element of the enclosing module's own interface-array PORT as a port actual (`.o(arr[i])`,
`.o(arr[1])`, `bif.mp arr[N]`): slang binds an expression whose range covers `arr` only, so the
existing interface-array element arms never fired. Golden is the bit_select of every other
interface-array element actual (the named connection's Reduce::Yes compile of `arr[i]` is a select
and is kept, NetlistElaboration.cpp:1548-1585): named by the array, full name through the child
(`work@top.m.u0.arr`), spanning the index, index the element constant (elab) or the written index
(definition view). The text and range are read off the connection syntax (named, else the ordered
connection at the port's position). Definition view: literal index only (a genvar index was already
a bit_select). Sites: src/ModuleEmit.cpp, the elaborated interface-port connection (before the
`connRaw` arms) and the definition-view InterfacePort arm.

### § hpLitIdxElemBitSel518 (switch R11U518_HPLITIDXBITSEL_OFF)

CompileExpression.cpp:7247-7260 (the bit_select at :7254), the hier_path element loop: a component
`name[index]` that is followed by further components is a bit_select named by the base, full name
the running `the_name` (`f[1]`), spanning the base token, index the compiled constant (UINT, size 64,
no parent printed). Our element-select builder (src/ExprEmit.cpp, the dotted interface-member arm)
kept a ref_obj named `f[1]` for a literal index when the path ends in a bit select; the range-select
twin already minted the bit_select. Applies to interface-instance arrays, interface-port arrays,
generate-block arrays and module-instance arrays alike (grid iab).

### § hpSelOpHierPathRender518 (switch R11U518_HPSELOPHP_OFF)

The hier_path name appends decompileHelper(select) (CompileExpression.cpp:7214, :7223, :7240;
CompileHelper.cpp:2741-2795), whose operation row is UHDM's ExprEval::prettyPrint
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:1064-1384), which has no hier_path
row: `P.BIAS[P.NE-1:0]` is named `P.BIAS[ - 1:0]`, `P.BIAS[P.NE:0]` `P.BIAS[:0]`,
`req.mem_req_id[0 +: Cfg.u.memIdWidth-1]` `req.mem_req_id[0+: - 1]`. Fires only when a bound of the
trailing part select / indexed part select is a hier_path or an operation holding one; renders the
select through dhRender314 (the transcribed decompileHelper calling the real prettyPrint); abstains
when the render writes an identifier the old bracket text lacks. Called after every
hpIdxBaseHierPathEmpty94 site (6) in src/ExprEmit.cpp.

## Grid (pristine 0543368e9 -> this pass; cmp / strict)

| grid | case | pristine | r11u518 | where |
|---|---|---|---|---|
| hca | var_named, bitsel, partsel, ownport_net, net_member, ordered, gen_scope | CMP_FAIL | strict-equal | tests/probe/r11u518repro/cases/hca |
| hca | localinst, nomodport (abstain) | strict-equal | strict-equal | tests/probe/r11u518repro/cases/hca |
| hca | exprop | CMP_FAIL | cmp-equal, strict fullname | residue, tools/probe |
| iae | port_elem_const, port_elem_gen, port_elem_ordered | CMP_FAIL | strict-equal | tests/probe/r11u518repro/cases/iae |
| iae | local_elem, local_elem_gen (abstain) | strict-equal | strict-equal | tests/probe/r11u518repro/cases/iae |
| iab | loc_rv_bit, loc_proc_rv_bit, port_rv_bit, port_rv_bit_var, gen_rv_bit, modarr_rv_bit | CMP_FAIL | strict-equal | tests/probe/r11u518repro/cases/iab |
| iab | loc_rv_part, loc_rv_whole, port_rv_part, port_rv_whole, scalar_rv_bit (abstain) | equal | strict-equal | tests/probe/r11u518repro/cases/iab |
| iab | loc_lv_bit_ca, loc_lv_bit_comb, loc_rv_bit2d | CMP_FAIL | cmp-equal, strict endcol / fullname | residue, tools/probe |
| hpo | ps_plain_param (abstain) | strict-equal | strict-equal | tests/probe/r11u518repro/cases/hpo |
| hpo | ps_param_struct, ps_struct_left_bare, ips_param_struct_width | CMP_FAIL | name equal; CMP_FAIL on the elaborated struct-parameter select fold | residue, tools/probe |
| hpo | ips_struct_var_width | CMP_FAIL | cmp-equal, strict fullname | residue, tools/probe |

## Residues (first differing object, golden vs ours)

- hca/exprop, iface_member_in_instance_actual_expr, iface_member_child_port_actual testflags,
  iface_member_expr_actual_two_ports testflags (STRICT fullname): golden's orphaned view variable
  reads no full name and the operation's leaf references read the port chain
  (`...i_dp_skd.i_data.wdata`). § portConnOpLeafChain209 and § modportOpOrphanReparent209 never
  run on these designs: UhdmExporter::exportDesign returns early (`if (byName.empty()) return
  final287(finish241());`, the § tfArgQualOutsideWriter176 typedef-writer block) when the design has
  no typedef candidate, and both post-passes sit after that return. Moving them is a mover over
  every design without a typedef; left for a pass that measures it.
- iab/loc_lv_bit_ca, loc_lv_bit_comb, loc_rv_bit2d: an LVALUE path ending in a bit select keeps the
  written span on the hier_path (golden spans the base token, 2:69-70) and the trailing bit_select's
  full name (golden `f[1].v[2]`, ours `work@top.f[1].v[2].v`).
- hpo/ips_struct_var_width: the reference inside the re-rendered width keeps a full name frozen
  through the old text (golden none, ours `work@top.r.id[0+: - 1].id.W`).
- hpo/ps_param_struct, ps_struct_left_bare, ips_param_struct_width: the elaborated continuous
  assignment folds a select of a struct parameter (golden a constant) — a different face.
- Cluster rows advanced to a later head (still CMP_NOTEQUAL): param_struct_field_partsel (operation
  under param_assign), func_formal_struct_field_select_rmw (constant `'1` size), 
  iface_array_elem_member_elem_write (packed_array_var under interface_inst),
  hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel (macro `$clog2` render),
  fill_const_instance_port, func_zero_arg_reads_signal, iface_array_member_dyn_field,
  iface_port_typedef_func_local_member, dyn_elem_member_slice_compound_write,
  struct_port_array_elem_member_partsel, iface_method_nested_query_call, GenIfStructParamPartSelect.

## Predicted and observed movers

Predicted by name: the modport member actual rows (OneNetModport / OneNetModPort,
iface_field_as_port_actual, iface_member_child_port_actual, iface_member_expr_actual_two_ports,
iface_member_in_instance_actual_expr, iface_own_port_modport_clk, iface_sig_in_child_port), the
interface-array rows (iface_array_elem_member_select, iface_array_port_param_size,
IfaceArrayPortParamSize), and the probe cases of the laws this pass supersedes or widens (r11u155
IC, r11u162verify, r11u209 IM / v11u209 IM, r11u257 R / v11u257 R, r10rggen9repro).

Observed (binary with the four laws):

- uhdm2rtlil, every row whose name holds iface / modport / hierpath + the cluster rows + 60 random
  CMP_EQUAL rows: regressions 0, conversions 14 (OneNetModport d/t, iface_array_elem_member_select
  d/t, iface_array_port_param_size d/t, iface_field_as_port_actual d/t, iface_member_child_port_actual
  d, iface_member_expr_actual_two_ports d, iface_own_port_modport_clk d/t, iface_sig_in_child_port
  d/t), changes 6 (iface_member_child_port_actual t, iface_member_expr_actual_two_ports t,
  iface_member_in_instance_actual_expr d/t: CMP_NOTEQUAL -> STRICT_NOTEQUAL;
  iface_inst_port_from_iface_port_member d/t: STRICT fullname(8) -> col(2)).
- Surelog suite, names holding iface / modport / hierpath + the cluster rows + Rggen, Tnoc (102
  rows): regressions 0, conversions 4 (IfaceArrayPortParamSize d/t, OneNetModPort d/t), changes 0.
- probe, the related pass directories + 300 random cases (2319 cases): regressions 0, conversions 54
  (r10rggen9repro t8 t9; r11u155 IC i01 i02 i04 i06 i07; r11u162verify cx x05 x06 x12, isc c01 c04
  c05 c06 c08 c09 c10 c11 c12; r11u209 IM g05 m05; r11u257 R r01 r02 r05 r06 r07 r09 r10 r11 r12 r13
  r14; v11u209 IM v02 v19 v20 v22 v23 v25; v11u257 R vr01 vr02 vr03 vr04 vr05 vr06 vr08 vr09 vr10
  vr11 vr12 vr14 vr15 vr16 vr17 vr18), changes 5 toward golden (r11u155 IC i05, r11u162verify isc
  c02 c07 c13, v11u209 IM v29: NOT_EQUAL -> STRICT_NOTEQUAL).
- sv-tests, 40 random rows: regressions 0, conversions 0, changes 0.
- this pass's own cases (tests/probe/r11u518repro, 26): EQUAL 26 of 26, strict equal 26.
- downstream uhdm2rtlil stage over the same uhdm2rtlil tests: 171 tests: IDENTICAL 146, EQUIVALENT 10, DIVERGENT 3,
  SLANG_REJECT 7, STATUS_DIFF 5, not identical and not excused 0; against the HEAD control 2 verdicts
  moved, both to IDENTICAL (func_formal_struct_field_select_rmw from EQUIVALENT,
  iface_array_port_param_size from STATUS_DIFF), none away.
