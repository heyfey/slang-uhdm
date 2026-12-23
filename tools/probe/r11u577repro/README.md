# r11u577repro — six full-name rules from pass 567's residue clusters

Implementer pass 577. Base a02acbfd2 (d681f6e1c plus the verified passes 569 and 575; slang
v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / `-` / A / golden = Surelog v1.92, RHS / `+` / B = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs.

## Where this comes from

33 rows of 17 tests read STRICT_NOTEQUAL with `fullname` the first differing field. Pass 567
sorted them into six clusters (tools/probe/r11u567repro/README.md, "Clusters not closed").
For each one the first question was whether golden's parent chain differs from ours (then
the name follows from the object, and a full-name law cannot be the fix) or the chain is the
same and the name is computed differently. Tools (scratch, not committed): a UHDM reader
that prints an object's raw `vpiFullName` (`=name` when the getter returns the name: UHDM's
`vpi_get_str(vpiFullName)` returns null when the full name equals the name) and its whole
parent chain; gdb breakpoints on `UHDM::ref_obj::VpiFullName(std::string_view)` (part_select,
var_select and bit_select inherit it) to find the emitter site that stores a name.

How UHDM names an object without a stored full name: the getter (UHDM scripts/classes.py:72-79)
runs `BaseClass::ComputeFullName` (BaseClass.cpp:100-161) and caches it: the names up the
parent chain, skipping an object whose parent is a ref_obj, call kinds, and for a ref_obj child
a bit_select, indexed_part_select or hier_path parent. A chain that ends at an unparented
object gives a short name; `MakeSymbol("")` is the bad id, so a stored "" means unset.

`grid.sh <binary> <workdir> <case>...` runs scripts/converge.sh and build/uhdm-strictcmp per
case. `onoff.py` is the byte scan (below). Cases: tests/probe/r11u577repro/cases/<grid> (every
case that is EQUAL with the pass), tools/probe/r11u577repro/cases/<grid> (the residues).

## Clusters (pass 567's numbering) and what this pass did

| 567 cluster | tests | chain same? | this pass |
|---|---|---|---|
| 1 type parameter relayed through an instance | ParamPortBareType, param_port_bare_type | ours shares the source parameter's object; golden's copy has the leaf's type_parameter as parent, or none | closed: § tpRelayCopyRefChainName577 |
| 1 (same family) | TypeParamRelayNameCapture, typeparam_relay_name_capture | NO: parent differs (below) | open |
| 2 ref_typespec stored vs synthesised | AssignmentPatternInAssignmentPattern, concat_folded_replication_port_actual, cond_pattern_packed_struct_array_elem | NO: parent differs (below) | open |
| 3 selects in generate scopes and port actuals | inst_arr_dyn_read | same chain, name stored differently | closed: § modConnVarSelTrailSelName577 |
| 3 | ff_whole_array_reset_varselect_elem_write | same chain up to the cast; golden's cast operands sit under an orphan | closed: § genCaCastOrphanOperandNames577 |
| 3 | genscope_struct_array_elem_member_write | ours took another arm (name and span) | closed: § lvMidSelTrailSelDoubled577 |
| 3 | genscope_memory_dyn_index | NO: golden's index operation stays at the bit_select | open |
| 4 bind names | BitsSelectedMember | NO: golden's index hangs at the path (the definition's object, no clone) | closed: § elabCaSysCallRhsKeepsDef577 (parent of the index, then the name follows) |
| 4 | func_formal_struct_field_select_rmw | same chain, stored name differs | closed: § ipsWidthPathTrailBare577 |
| 4 | enum_array_unpacked_elem_write | NO: golden's cast hangs a parented copy of the enum typespec | open |
| 5 typespec owner from another unit | func_zero_arg_reads_signal, struct_arrayfield_nested_read | NO (struct_arrayfield: golden's default struct typespec is unparented) | open |
| 6 not a name rule | typaram_typedef_2d | NO: typespec identity | open |

So: cluster 1 partly closed, 2 open, 3 partly closed (3 of 4 tests), 4 partly closed (2 of 3),
5 open, 6 open. 7 tests (13 rows) closed.

## Laws (each its own switch; R11U577_OFF drops the pass)

| law | switch | site | Surelog / UHDM source | relation to existing laws |
|---|---|---|---|---|
| § tpRelayCopyRefChainName577 | R11U577_TPRELAYREFS_OFF | src/ParamEmit.cpp `noteTpRelayRefs577`, `tpCaWritesWhole577` (the share branch of the elaborated type_parameter); applied in uhdm_main.cpp before Save; state `TpRelayRef577` in LawState.h | ElaborationStep.cpp:1732-1764 (`elabTypeParameter_` compiles the override in the parent instance and re-parents the copy at this type_parameter, `spec->VpiParent(uparam)`); UhdmWriter.cpp:2299 (`writeCont_assign` unparents the typespec of a plain-name LHS) | new; it extends the share branch that § elabTpDefaultDefNamed163 names (`work@mid.addr_t.W`) and uses § tpDefaultCaLhsUnparented146's mechanism (the CA unparenting) for the leaf |
| § modConnVarSelTrailSelName577 | R11U577_VSTRAILSEL_OFF | src/ModuleEmit.cpp `modConnIdxNestedNames317`, var_select arm | CompileExpression.cpp:5336-5340 (a part_select stores a full name only for a `::` name); BaseClass.cpp:136-139 (the ips name is skipped for a ref_obj child) | extends § modConnVarSelWholeNames319 / § modConnIdxNestedNames317 to the trailing range of the select |
| § genCaCastOrphanOperandNames577 | R11U577_CASTORPHANOPS_OFF | src/ExprEmit.cpp `castRhsClearable198` (an indexed_part_select arm) and the wrapper's renaming switch | UhdmWriter.cpp:2236-2244 (`writeCont_assign`, the `op->Typespec()` arm) hands the clone the flattened operands without re-parenting them, where the arm at :2200-2203 re-parents them (`((operation*)rhs)->Operands(((operation*)tmp)->Operands())`, the source § 198 decoded); the operand subtree hangs off an operation with no parent | extends § genCaCastRhsRefUnnamed198 (references, bit, var and part selects below the cast) to an indexed part select and its base and width; 198 declined the whole cast before |
| § ipsWidthPathTrailBare577 | R11U577_IPSWIDTHBARE_OFF | src/ExprEmit.cpp, the § hpSelIdxPathTrailByChain244 drain | CompileExpression.cpp:1700-1710, 1796-1799 (a member path built by compileSelectExpression stores each element's bare name); which compile takes that arm for the width is read, not traced: the rule is the grid's | narrows § hpSelIdxPathTrailByChain244 (the base keeps the chain; the width does not) |
| § elabCaSysCallRhsKeepsDef577 | R11U577_SYSCALLCA_OFF | src/ExprEmit.cpp `emitMixedHierPath` (`keep178v`, § elabCaBaseSelRefIdxAtElem290's test) | UhdmWriter.cpp:2094-2300 (`writeCont_assign` clones only an operation RHS; a system call RHS keeps the definition's object, whose index hangs at the path) | narrows § hierPathSelIdxCloneKeepsElem178v and § elabCaBaseSelRefIdxAtElem290 to the cloned assignments |
| § lvMidSelTrailSelDoubled577 | R11U577_LVMIDSELTRAIL_OFF | src/ExprEmit.cpp `emitMixedHierPath`, before the cont-assign lvalue arm | CompileHelper.cpp:2723-2741 stores the dotted name only when it pops a trailing ref_obj; golden's chain name is ComputeFullName on a bit_select with none stored; why the mid select moves the path off that arm is not traced: the rule is the grid's | new arm; the module body's process already took it (the `inLhs && ipe181` arm, s02) |

### § tpRelayCopyRefChainName577 (grid TR)

`mid #(W, type addr_t = logic [W-1:0])` relays its defaulted `addr_t` to `leaf #(.addr_t(addr_t))`.
Golden's leaf type_parameter carries a copy whose bound reference `W` stores no name, so it reads
the chain: `work@dut.u.u.addr_t.W`; when a continuous assignment of the leaf's definition writes
a signal of the type whole (UhdmWriter.cpp:2299), the copy has no parent and `W` reads `W`.
Ours shares mid's elaborated object. The law records each reference of the shared object with
both names and the leaf's verdict (a continuous assignment `assign x = ...` with `x` a plain
name of the type parameter's type, in the definition or one of its instantiated generate
blocks) and sets them before the
database is written; a reference several instances name differently keeps its own name.

| case | shape | pristine | pass |
|---|---|---|---|
| t01_relay_ca | leaf `assign b = ~a` | STRICT_NE | EQUAL |
| t02_relay_comb | leaf `always_comb b = a` | STRICT_NE | EQUAL |
| t03_relay_selwrite | leaf writes a select of the signal | STRICT_NE | EQUAL |
| t04_noassign | leaf reads only | STRICT_NE | EQUAL |
| t05_mid_assign | the CA is mid's, not the leaf's | STRICT_NE | EQUAL |
| t07_overridden_mid | mid's parameter is overridden (control) | EQUAL | EQUAL |
| t08_direct_default | no relay (control) | EQUAL | EQUAL |
| t09_relay_op_bound | `[W+D-1:$clog2(D)]`, leaf `assign b = a` | STRICT_NE | EQUAL |
| t10_two_leaves | two leaves, both write | STRICT_NE | EQUAL |
| t11_leaf_ca_other_type | the leaf's CA writes another type | STRICT_NE | EQUAL |
| t12_leaf_ca_in_gen | the leaf's CA in a generate block | STRICT_NE | EQUAL |
| t13_leaf_local_var | the leaf's CA writes a local variable of the type | STRICT_NE | EQUAL |
| t06_two_hops (tools/probe) | relayed over two hops | STRICT_NE | STRICT_NE (residue: one shared object, two names; the law abstains) |

### § modConnVarSelTrailSelName577 (grid PS)

`.q_o(arr[i][7:0])` (a var_select with a trailing range as a port actual): golden
`work@...g[0].u.q_o.arr.arr` (port, select, part select), ours the instantiating scope's
`work@...g[0].arr.arr`. An indexed part select's base and width references read
`<port>.<select>.<name>` (p05). p01-p03, p05-p09 STRICT_NE -> EQUAL; p10_iface_ctl EQUAL
both; p04_param_bound (tools/probe) NOT_EQUAL before and after (uhdm-cmp differs elsewhere).

### § genCaCastOrphanOperandNames577 (grid CO)

`assign q[...] = T'(x[j*8 +: 8])` in a generate scope (a select or generate-local LHS, the
conditions of § genCaCastRhsRefUnnamed198, among them no namesake of the target in the module
body or an ancestor): golden's indexed part select reads its name only (`x`), the references in
its base `x.s`, a reference beside it in an operation its bare name (c12). § 198 already named
references and bit, var and part selects below such a cast from the chain below it
(`chainNameBelow198`), but declined the whole cast when an indexed part select was in it; the
law adds that arm. c06, c08, c09, c12 STRICT_NE -> EQUAL; c02, c04, c05, c07, c10, c11 EQUAL
both (controls: a bare reference operand, a plain LHS, a part select operand, module scope, no
cast). c01 (a package enum cast; first difference `type`, golden enum_typespec, ours
logic_typespec) and c03 (NOT_EQUAL) stay in tools/probe.

A first version of this law sat beside § genCaCastFoldOrphanName282 with 282's conditions
(generate scope, select or local LHS) and renamed every operand of the cast. The byte scan
found it moved two EQUAL probe cases of § 198's grid, r11u198repro/cases/K/k23_ancestor_namesake
and cases/O/o53_ancestor_namesake, to STRICT_NE: a target with a namesake in an ancestor is
cloned by the ref_obj arm, which re-parents (golden names by the scope). § 198 holds that
condition (`caBoundLhsOpRhs17`), so the law moved into § 198's walker; k23 and o53 keep their
bytes, every § 198 case reads as the baseline records it (K and O, 67 cases).

### § ipsWidthPathTrailBare577 (grid WP)

`r.id[0 +: C.u.w-1]` (a parameter path in an indexed part select's width): golden `w`, ours
the chain `work@dut.f.r.id[0+: - 1].id.w`. w01 (function), w02 (always), w03 (the path alone)
STRICT_NE -> EQUAL; w04 (the path as the base: golden keeps the chain) and w05 (a plain
variable) EQUAL both.

### § elabCaSysCallRhsKeepsDef577 (grid BS)

`assign w = $bits(a[k].strb)`: golden `k` reads `work@dut.k`: the index hangs at the path
(the definition's uncloned object). Ours kept it at the bit_select of the elaborated copy
(§ 178v / § 290, which are right for a cloned operation RHS: b03). b01 STRICT_NE -> EQUAL;
b02, b03, b04, b07, b09 EQUAL both. Residues (tools/probe): b08_sub_inst (the same in an
instance: golden shares the definition's object, named `work@sub.k`, `work@sub.strb`, and a
ref_typespec `work@sub`: names of the definition, a sharing rule, not this law's), b05, b06,
b10 NOT_EQUAL before and after.

### § lvMidSelTrailSelDoubled577 (grid GS)

`l.ops[1].e[1] = a` (the trailing member selected after a selected member): golden's
bit_select spans `e[1]` and reads the chain (`work@dut.g1.l.ops[1].e[1].e`), in a continuous
assignment (module s10, generate s07) and in a generate scope's process (s01 always_comb, s05
always_ff, s08 generate-for with variable indices, s09 initial). Ours stored the dotted path at
the index span. No name is frozen at emission (a generate scope's process is emitted before
its block is parented; a frozen name read `work@dut.l...`). s02 (module process), s03, s04,
s06, s11, s12 (no selected member before the trailing one) EQUAL both. This law changes the
bit_select's span (col, endcol) with its name: golden differs in both on the same object.

## Switch-off identity and on/off dumps

uhdm-dump of every case above, law on versus R11U577_OFF: every changed line is a full name
(including `vpiFullName` lines that disappear where the name now equals the name), plus
§ elabCaSysCallRhsKeepsDef577's parent of the index (`bit_select a[k]` -> `hier_path
a[k].strb`, b01 b08 b10) and § lvMidSelTrailSelDoubled577's span (GS). Nothing else.

## Byte scan (onoff.py)

`SLANG_UHDM=<pass binary> onoff.py --workdir <dir> --jobs 6 --pristine <base binary>`: every
row of the surelog and uhdm2rtlil corpora in default and testflags mode and every probe case
(fence-filtered), run with the pass binary, with R11U577_OFF, and with the base's binary; a
row whose law-on bytes differ from law-off is run once more per law switch.

Final binary: `rows=43111 same=43045 DIFF=66 TIMEOUT=0 OFFDIFF=0`. OFFDIFF=0 is the switch-off
identity: with R11U577_OFF every database of the three suites is byte-identical to the base
binary's. The 66 rows, by law (each moved by its own switch alone):

- R11U577_TPRELAYREFS_OFF (19): surelog ParamPortBareType d/t; uhdm2rtlil param_port_bare_type
  d/t, relayed_typeparam_dependent_default d/t (CMP_NOTEQUAL `decompile` before and after: a
  relay of the same shape whose first uhdm-cmp difference is elsewhere); probe TR t01-t05,
  t09-t13, r11u205dec/cases/TP/t15 (EQUAL, stays EQUAL: identical uhdm-dump, the stored name is
  the one the reader computed, so only the order of the symbol table moves),
  v11u278repro/cases/VT/vt04 and v11u548repro/cases/PP/p16 (STRICT_NE fullname(10) before and
  after; identical uhdm-dump, the same symbol-table order effect).
- R11U577_VSTRAILSEL_OFF (18): uhdm2rtlil inst_arr_dyn_read d/t; probe PS p01-p03, p05-p09,
  r11u185verify/cases/UD/u02_sel_of_sel_first, r11u424repro/cases/VR/vr02,
  r11u440repro/cases/VI/vi04, v11u424repro/cases/VM/vm01 vm02 vm04 vm05,
  v11u453repro/cases/VR/vr11 (all STRICT_NE fullname -> EQUAL).
- R11U577_CASTORPHANOPS_OFF (6): uhdm2rtlil ff_whole_array_reset_varselect_elem_write d/t; probe
  CO c06 c08 c09 c12.
- R11U577_IPSWIDTHBARE_OFF (5): uhdm2rtlil func_formal_struct_field_select_rmw d/t; probe WP
  w01-w03.
- R11U577_SYSCALLCA_OFF (3): surelog BitsSelectedMember d/t (testflags was EQUAL and stays EQUAL;
  default converts); probe BS b01.
- R11U577_LVMIDSELTRAIL_OFF (15): uhdm2rtlil genscope_struct_array_elem_member_write d/t; probe GS
  s01 s05 s07-s10, r11u217verify/cases/IP/i04 (STRICT_NE fullname(3) -> fullname(2)),
  r11u255repro/cases/E/e08, v11u246repro/cases/LN/v05_deep, v11u255repro/cases/E/ve03_expr_then_lit,
  v11u286repro/cases/VG/vg05_struct_inner_sel, v11u286repro/cases/VQ/vq02_plainroot_mid_and_trail,
  vq07_plainroot_mid_const_trail_call (STRICT_NE fullname -> EQUAL).

Predicted before the scan (written down before it finished): every target row named above,
the pass's own cases, and possibly further rows of the same shapes. Not predicted by name: the
existing probe cases of the same shapes (all of them conversions or unchanged statuses, listed
above) and relayed_typeparam_dependent_default (status unchanged). The first scan, on the
first version of § genCaCastOrphanOperandNames577, also moved Earlgrey_0_1 testflags,
StructParamMemberCast testflags (statuses unchanged), r10earl98repro/g3_rhs98
(STRICT_NE line(4) -> fullname(5)), r11u198repro/cases/K/k19_for_castcast (fullname(4) ->
fullname(2)) and the two regressions k23 / o53 (above); the law's move into § 198's walker
took all six out of the scan.


## Residues

Each: the test (both modes unless said), its remaining strict differences under the pass, the
Surelog source that decides them.

- **TypeParamRelayNameCapture, typeparam_relay_name_capture** (fullname 15 / 14 testflags, 15 /
  15): golden `<in>r_t.data.W`, ours `<in>data_t.W`. Golden's type_parameter default typespec is
  the one CompileType.cpp:1914-1922 re-parents at the typespec_member `data` of struct `r_t`
  (`member_ts->VpiParent(m)`), and `r_t` itself is unparented by the continuous assignment on
  `in_s` (UhdmWriter.cpp:2299). A parent difference: the name follows from the object.
- **AssignmentPatternInAssignmentPattern** (1): golden's elaborated top param_assign operation's
  ref_typespec has the operation as parent (`work@top`); ours has none.
  **concat_folded_replication_port_actual** (1): golden's folded `{Pad{1'b0}}` constant in the
  elaborated port actual has no parent; ours `work@dut.u_c.data_i`.
  **cond_pattern_packed_struct_array_elem** (2): golden's elaborated param_assign RHS operation
  has no parent; ours `work@dut`. All three parent differences of pass 567's cluster 2 (the
  producer: ExprEval reduction / clone sites of the elaborated parameter, not decoded here).
- **genscope_memory_dyn_index** (1): `g[N-1].dout_reg`'s index operation: golden keeps it at
  the bit_select `g` (`...dout_reg.g.N`), ours hangs it at the path (`...dout_reg.N`):
  § hierPathSelIdxAtPath178's parent rule against golden's clone (a parent difference).
- **enum_array_unpacked_elem_write** (16): the `q_e'(...)` cast's typespec in each generate
  scope: golden a parented copy of the enum typespec (its `W` reads `<in>q_e.W`), ours the
  shared module typedef (`W` reads its name). A typespec-copy rule (a parent difference).
- **func_zero_arg_reads_signal** (5): the member typespecs of an interface's struct `hdr_t`
  (golden last named under the importing module `child`, ours under `types`); the strict walk
  diverges after the first record. Not decoded.
- **struct_arrayfield_nested_read** (4): golden's default struct typespec of `bundle_t` has no
  parent (the CA `assign b = flat_i` writes a whole signal of the type, UhdmWriter.cpp:2299),
  so its member's references read `<in>arr`; ours keeps it at the type_parameter. A parent
  difference (§ tpDefaultCaLhsUnparented146's family, for a struct default).
- **typaram_typedef_2d** (5): typespec identity (golden's `entry_t` aliases a
  `logic_typespec pair_t`), not a name rule.

Grid residues (tools/probe/r11u577repro/cases): TR/t06_two_hops (one object, two names: the law
abstains), BS/b08_sub_inst (golden shares the definition's object in the instance: `work@sub.k`,
a sharing rule), CO/c01 (`type`: golden enum_typespec, ours logic_typespec), and the uhdm-cmp
failures BS/b05 b06 b10, CO/c03, PS/p04 (NOT_EQUAL before and after the pass).

## Gate

One full gate (`tests/sweep.sh --workdir <dir>`, all five stages) on the pass binary, after the
law index was regenerated: exit 0, law index current.

    probe        regressions=0 conversions=42 changes=2 only-fresh=279 only-committed=0
    surelog      regressions=0 conversions=5 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil   regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0
    downstream   regressions=0 (not identical and not excused=0)
    sv-tests     regressions=0 conversions=0 changes=0

This pass's movers (the rest belong to passes 569 and 575, which the base carries unpromoted):

    surelog      CONVERSION BitsSelectedMember default STRICT_NOTEQUAL differ:fullname(1) -> CMP_EQUAL
                 CONVERSION ParamPortBareType default / testflags STRICT_NOTEQUAL differ:fullname(3) -> CMP_EQUAL
    uhdm2rtlil   CONVERSION ff_whole_array_reset_varselect_elem_write default / testflags fullname(32) -> CMP_EQUAL
                 CONVERSION func_formal_struct_field_select_rmw default / testflags fullname(4) -> CMP_EQUAL
                 CONVERSION genscope_struct_array_elem_member_write default / testflags fullname(2) -> CMP_EQUAL
                 CONVERSION inst_arr_dyn_read default / testflags fullname(4) -> CMP_EQUAL
                 CONVERSION param_port_bare_type default / testflags fullname(3) -> CMP_EQUAL
    probe        CONVERSION (STRICT_NOTEQUAL differ:fullname -> EQUAL) r11u185verify/cases/UD/u02_sel_of_sel_first,
                 r11u255repro/cases/E/e08, r11u424repro/cases/VR/vr02, r11u440repro/cases/VI/vi04,
                 v11u246repro/cases/LN/v05_deep, v11u255repro/cases/E/ve03_expr_then_lit,
                 v11u286repro/cases/VG/vg05_struct_inner_sel, v11u286repro/cases/VQ/vq02_plainroot_mid_and_trail,
                 v11u286repro/cases/VQ/vq07_plainroot_mid_const_trail_call, v11u424repro/cases/VM/vm01 vm02
                 vm04 vm05, v11u453repro/cases/VR/vr11 (14)
                 CHANGE r11u217verify/cases/IP/i04 STRICT_NOTEQUAL differ:fullname(3) -> differ:fullname(2)
                 ONLY-FRESH the 54 cases of tests/probe/r11u577repro (all EQUAL)

Passes 569 and 575 (as expected): surelog FuncInModule default / testflags and uhdm2rtlil
func_upto default / testflags -> CMP_EQUAL; 28 probe cells of r10rgg6repro, r10rgg7repro and
r10vrgg6repro STRICT_NOTEQUAL differ:line -> EQUAL; CHANGE r10vrgg6repro/cells/v_iface_chain
line(2) -> line(1); 225 new cases of r11u569repro, v11u569repro, r11u575repro, v11u575repro.
The only surelog TIMEOUT is Google testflags, a Surelog timeout the baseline records;
Earlgrey_0_1 reads CMP_NOTEQUAL `decompile` in both modes, as recorded.

Promotion for the master: the 13 suite rows and 14 probe conversions above, i04's change, and
the 54 new cases.
