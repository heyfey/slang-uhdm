# Pass 878, verifier: the instance objects golden writes

The adversarial verification of r11u878 (tools/probe/r11u878repro). Base:
4c64e98305 (the pushed head holding pass 871 and 875); the implementer's
patch moved onto it by the master. Direction in every diff: `<` golden =
Surelog v2.3, `>` ours. A cell is judged both views (D = definition view,
E = `-elabuhdm`), uhdm-cmp then the strict comparator, and by object keys
(idlist23: kind, name, line:col, parent kind and name) against golden and
the base.

## Verdicts

| law | verdict | site | written twice? |
|---|---|---|---|
| udpStmtGrammar878 | ACCEPT WITH FIX (§ udpDefAttrAbstain878v, § delay2TermAttr878v) | src/EmitHelpers.h `udpShapedOneInstance878` / `udpShapedInstanceSyntax`; ModuleEmit.cpp `udpGrammarStmt307`, `udpFormInstantiation`, `udpFormDelay2_873` | the attribute clause is ONE helper (`udpTermAttr878`, through `stmtTermAttr878v`) asked at four readers; the sibling loop of `udpShapedInstanceSyntax` is written a second time in `stubConnPorts307` (its own sibling walk) and a third in emitUnknownInsts858 (`udp866`, the UDPFIRSTCONN `all_of`, `allUdp858v`): those two are now redundant with the sibling clause, for a merge pass |
| hashValueStmt878 | ACCEPT | src/EmitHelpers.h `hashValueStmt878` / `stmtInstances878`; ModuleEmit.cpp unkUdpStmt858, emitUnknownInsts858, emitGates' udp walk, emitDefGenStmts | once: every site reads the statement through `stmtInstances878` |
| connAttrPort878 | ACCEPT | src/EmitHelpers.h `orderedConnAttrSpan878`; ModuleEmit.cpp emitModuleArray, the known child's ref_module port, emitModuleDefPorts' unknown port (connU9), emitDefGenStmts' po307 port, stubConnPorts307 | the span is written FOUR times: twice through the helper (module_array listing, known child's port), twice inline (connU9, po307); one writer (a `connPortSpan` of the connection node) would serve all four |
| switchArrayElab878 | ACCEPT WITH FIX (§ gateArrayWrittenTerm878v, § gateArrayDefTermName878v, § gateArrayParamTermAbstain878v) | ModuleEmit.cpp emitGates' InstanceArray arm (`sw878`), buildGate's terminal (`written878`) | the switch_array is the gate_array writer with a kind switch (one site); the written-terminal rule, which the pass read for switches alone, is golden's rule for every primitive array and is now one branch for all of them |

## Item (a): is each law a rule

### The readers of "is this statement a udp_instantiation" (grid U: forms f01..f30 x a defined module cm / an unknown module xq / a defined UDP pu, x the module body / a generate-if / cm defined later in the file; 30 x 7 = 210 cells, 420 views)

| reader (file) | what it reads | attribute clause | siblings |
|---|---|---|---|
| `udpShapedOneInstance878` / `udpShapedInstanceSyntax` (EmitHelpers.h) | no empty terminal, first terminal a net_lvalue, `#()` as delay2 (873), the 809v concatenation exception | yes (implementer) | yes (implementer) |
| `udpGrammarStmt307` (ModuleEmit.cpp) | `#()` of one or two ordered values, no null expression, netLvalueSyntax176 | yes (implementer), not asked of a defined UDP (mine) | its own loop |
| `udpFormInstantiation` (ModuleEmit.cpp) | no `#`, empty terminals allowed, no lvalue test | yes (implementer), not asked of a defined UDP (mine) | its own loop |
| `udpFormDelay2_873` (ModuleEmit.cpp) | `#()` of one or two values | MISSING in the pass: added (§ delay2TermAttr878v) | its own loop |
| `udpFormSwallow176` | the binder of an implicit net | through udpFormInstantiation | - |

| grid (views) | right before and after | wrong to right | wrong both | Surelog syntax error |
|---|---|---|---|---|
| UEM (defined, body) 60 | 36 | 18 | 6 | 0 |
| UEG (defined, generate) 60 | 36 | 18 | 6 | 0 |
| UEL (defined later) 12 | 8 | 4 | 0 | 0 |
| UXM (unknown, body) 60 | 38 | 16 | 6 | 0 |
| UXG (unknown, generate) 60 | 44 | 16 | 0 | 0 |
| UPM (defined UDP, body) 60 | 12 | 0 | 48 (base residue; 14 NODB: slang rejects) | 0 |
| UPG (defined UDP, generate) 60 | 26 | 0 | 34 (base residue; 14 NODB) | 0 |
| BE / BX / BP (binder of an implicit net) 60 | 20 | 18 | 22 | 0 |
| Z (UDP vs module, gen / body / bind) | see below | | | |

The break the pass had: a defined UDP whose terminal carries an attribute
inside a generate block (UPG f13 f14 f15 f24 f28 f29, both views: 12 views
right on the base, wrong on the pass) got a ref_module in the generate
listing, and a binder cell (BP b02 b03) an implicit logic_net `nz` that
neither golden nor the base has. Golden writes NOTHING for a defined UDP in
a statement that is not a udp_instantiation (Z z_udp_gen_attr, z_udp_body_attr,
z_udp_bind_attr against z_mod_gen_attr, z_mod_bind_attr), so the attribute
clause is not asked when the statement's type is a defined UDP: fixed under
§ udpDefAttrAbstain878v (R11V878_UDPDEF_OFF). The fifth reader
(`udpFormDelay2_873`, `cm #(1) u (...)`) had no attribute clause: golden
BE e_b04_par1_attr / e_b05_par1 and BX x_b04 / x_b05 show it, fixed under
§ delay2TermAttr878v (R11V878_D2ATTR_OFF).

Residues of the grid, all the base's bytes: a UDP in a module-shaped
statement (UP f02 f03 f05 f07 f13..f29: golden writes nothing, ours the
udp), UE f21 `#1.5` and f22 mintypmax, UX f07 (an expression first), UX f12
and f25 / UP f25 (a column), the binder cells of a UDP (BP).

### § hashValueStmt878 (grids HM HG HF HK: 39 cells, 78 views)

Every value form converts in both views (int, real, `#1ns` ordered, a
parameter, a macro, zero, two instances, an array, empty, none, one
terminal, mixed, in a generate-if and a generate-for). Exit status 0 on
every cell. Equal before and after: k01 UDP `pu #4`, k03 gate `and #4`, k05
defined `cm #4`, k10 `#(-1)`. Base residues, the base's bytes: k02 (a UDP
with two instances), k04 (a gate with two instances), the nameless
`hz #4 (q,a,c)` (pass 858's abstention), k07 / h21 drive strength (the
pass's named abstention), k09 in an interface (slang rejects it). Six views
are Surelog syntax errors, not evidence: `#4'd3` (h_v_based, both forms) and
`#1ns` with named connections.

### § connAttrPort878 (grids AEM AEG AER AEF AXM AXG AXR: 79 cells, 158 views)

Golden's attribute objects field by field: the definition view's port of
an ordered connection with an attribute spans the connection node, the
attribute included; the elaborated stub's port carries one attribute per
spec, at the spec, with the value. Every ordered form converts for a
defined, an unknown and a generate instance; the defined array converts
for names; named connections are equal already. Residues: AEM / AEG
named_wild (the base's bytes), AER ord_const / ord_expr (the module_array
listing, 18/6 to 2/0 keys, toward golden: the pass's abstention), AXR (an
unknown module array with an attribute: golden a module_array, ours a
ref_module with its ports, pass G5, the base's shape: 4 keys per cell
neither golden nor the base has: the ref_module `a1` and its three ports,
which now carry the attribute span; key distance go/oo 15/8 on the base,
15/4 after). Fourteen views are Surelog syntax errors: `.i((* keep *) k0)`.

### § switchArrayElab878 (grids WK WN WR WD WT WS, GA, Z z_gate_*, z_pmos_*)

All twelve switch kinds convert (pmos nmos rpmos rnmos cmos rcmos tran
rtran tranif0 tranif1 rtranif0 rtranif1), and the ranges (ascending, a
parameter, `[0:0]`, two in a statement, array with a scalar, two
statements), the delays, the terminals (part select, bit select,
concatenation, constant, expression) and the scopes (generate-if,
generate-for, twice, local nets). Arrays that must not move (WN: bufif0,
notif1, and, not, pullup, pulldown; GA ga_whole, ga_const, ga_pair_name)
are equal before and after.

What the pass missed: golden writes the WRITTEN terminal for every
primitive array, not the switches alone (GA ga_partsel `and sw [1:0]
(ad[1:0], d[3:2], bd[1:0])`: three part_selects where the base stripped
them to nets; ga_bitsel_all, ga_concat_in, ga_buf_partsel,
ga_bufif_partsel, ga_pull_partsel, ga_genif_partsel, ga_pair_partsel
against ga_pair_name), fixed under § gateArrayWrittenTerm878v
(R11V878_GATEWRITTEN_OFF). Its name: a written terminal that is not a bare
name names itself and every reference in it, in the netlist's instance,
through `<array>.<array>` (ga_bitsel_all bit_select
`work@dut_top.sw.sw.bd`; ga_and_concat_ref / ga_bufif0_concat_ref
`{w, d[1:0]}` ref_obj `work@dut_top.sw.sw.w`, both views, also in a child
instance: the _sub cells; Icarus bufif.v), § gateArrayDefTermName878v
(R11V878_GATEARRNAME_OFF). A written terminal that reads a parameter or
an enum constant is written by golden's netlist with the value substituted
(a constant with a ref_typespec named after the enclosing select:
ga_top_param_bound `ad[N-1:N-2]`, ga_top_localparam_bound,
ga_array_param_bound; v11u875 Q/q_array `P[1:0]` a constant), which no
writer here reproduces: that terminal keeps the base's reading, in the
instance, both views (§ gateArrayParamTermAbstain878v,
R11V878_GATEPARAM_OFF); a generate loop's genvar is no parameter there
(ga_genfor_genvar converts).

Residues: ga_expr (an end column of an operation, the base's too),
z_gate_array_concat (golden's definition-view concatenation spans its first
child: pass 876's "first child" quirk for the concatenation, not this
pass), ga_scalar_param_bound (no array: the base's bytes), the param-bound
cells (toward golden, no new key), WR r_size_only and z_pmos_array_size
(the `[4]` range of the shared gate_array writer: 2:11 where golden has
2:12 under an operation; z_gate_array_size is the same on the base: 1 key
neither golden nor the base has, the range of the new switch_array, the
writer golden's gate_array shares), ga_pmos_param_bound (1 key per view:
the base's stripped terminal `ad` under the pass's switch_tran, where golden
writes a part select with a substituted constant).

## Item (c): a stub's actual at a module no file defines (grids CN named, CO ordered: 30 actual forms `xq u1 (o, ACT)`, 120 views)

Named and ordered give the same answer in both views.

| cell | actual | golden's high connection | base and after |
|---|---|---|---|
| c01 | `v` | ref_obj | equal |
| c02 | `v[3]` | bit_select, index constant 3 | equal |
| c03 | `v[P]` | bit_select, index constant 2 | equal |
| c04 | `v[4-1]` | bit_select, index folded to the constant 3 | ABSTAIN (UNKELAB_ABSTAIN_REDUCED): sctag_snpdp |
| c05 | `v[P+1]` | the same | ABSTAIN |
| c06 | `v[3:0]` | part_select | equal |
| c07 | `v[P:0]` | part_select, left bound the param_assign's clone (6:15, UINT 2) | ABSTAIN: t_param_first_a |
| c08 | `v[P+:2]` | indexed_part_select, base folded to constant 2 | ABSTAIN |
| c09 | `{a, b}` | operation | equal |
| c10 | `{2{1'b0}}` | constant BIN 00, size 2, int_typespec | ABSTAIN |
| c11 | `{2{b}}` | operation | equal |
| c12 | `{v[3:0], {4{1'b0}}}` | operation with the inner replication folded to a constant | ABSTAIN: sparc_exu_shft |
| c13 | `8'h5` | constant | equal |
| c14 | `5` | constant | equal |
| c15 | `P` | constant 2 | equal |
| c16 | `P+Q` | constant 5 | equal |
| c17 | `v & v2` | operation | equal |
| c18 | `c ? a : b` | operation | equal |
| c19 | `"ab"` | constant | equal |
| c20 | `2.5` | constant | equal |
| c21 | real variable with an initializer | the initializer constant (2:13), re-parented at the port | ABSTAIN: RFADC, U2 |
| c22 | real variable, no initializer | ref_obj | equal |
| c23 | `fz(v)` | func_call fz (and golden's own logic_net `fz`) | ABSTAIN |
| c24 | hierarchical name | named: ref_obj `work@dut_top.u1.d.v` (ours STRICT_NOTEQUAL fullname); ordered: golden names the port `dut_top`, the ref `work@dut_top.u1.dut_top.v` (ours CMP_FAIL) | not equal |
| c25 | empty | operation | equal |
| c26 | `$clog2(Q)` | constant 2 | ABSTAIN |
| c27 | `~v` | operation | equal |
| c28 | `(P-1)` | constant 1 at 6:14 | equal |
| c29 | `-1` | constant | equal |
| c30 | `v[4-1:0]` | part_select | equal |

Golden's rule in one sentence: the actual is written in its reduced form
(Reduce::Yes): every constant subexpression (literals, parameters,
operations over them, a replication of literals, a constant system call)
is folded to a constant, a select keeps its shape with folded index and
bounds, a net or variable stays a reference, except that a real variable
with an initializer gives its initializer constant. ONE rule with one
abstention site (stubActualFolds858 / stubActualWrites866) and several
folding forms of the shared connection writer, not four laws.

First key left on each row (the implementer's table, the rows unchanged by
this pass): sctag_snpdp module_inst `ff_instr0_poison` 102:1 (c04),
sparc_exu_shft module_inst `mux_left16` 128:4 (c12), t_param_first_a
module_inst `b` 21:4 (c07), RFADC module_inst `SIP_RFADC_INST` 419:3 and
the eleven U2 rows (c21), efc_lib module_array `u_lat` 48:17 (G5),
t_mod_interface_array1 interface_array `tl_intf` 47:22 (G6),
instance_array_port_slice logic_net `NUMWAYS` 28:24 (G7).

## Item (e): the hunks that meet pass 876

Pass 876's ModuleEmit hunk (gateDefUnaryTermOpSpan876) stands in
buildGate after the `gateInBitSelIndexSpan402` trace, about 250 lines past
this pass's `written878` block and my § gateArrayDefTermName878v; no line
is shared, its ModuleEmit part applies on this tree (`git apply --check`).
They meet in meaning: § gateArrayWrittenTerm878v makes a gate array's
definition-view terminal the written expression, so 876's unary span now
reaches a gate array's `~d` too (GA ga_unary_term, measured below), and
z_gate_array_concat's column is 876's first-child quirk for a
concatenation.

## What I changed (all in src/ModuleEmit.cpp, under fixOn(878, ...) or lawOn + fixOn)

* § udpDefAttrAbstain878v (R11V878_UDPDEF_OFF): `stmtTermAttr878v` asks
  `udpTermAttr878` only when the statement's type is no defined UDP;
  udpFormInstantiation and udpGrammarStmt307 call it.
* § delay2TermAttr878v (R11V878_D2ATTR_OFF): the attribute clause in
  udpFormDelay2_873.
* § gateArrayWrittenTerm878v (R11V878_GATEWRITTEN_OFF): the written
  terminal for every primitive array (the pass's `if (isSwitch &&
  stripToBase)` widened).
* § gateArrayDefTermName878v (R11V878_GATEARRNAME_OFF): the doubled array
  path of a written, non-name terminal in the instance.
* § gateArrayParamTermAbstain878v (R11V878_GATEPARAM_OFF,
  `termReadsParam878v`): a written terminal reading a parameter or an enum
  constant keeps the base's reading in the instance.

No function, name or switch of the implementer was renamed.

## Checks

* Merge: the implementer's grid on the rebased binary gives verdicts
  identical to its own files (H R S L).
* Switch-off identity (final binary, 1110 cell-views: the implementer's,
  mine, the neighbours that moved): R11U878_OFF + R11V878_OFF against the
  base, every database byte-identical; R11V878_OFF against the rebased
  implementer's binary, byte-identical.
* Right before, wrong after: 0 of 1148 cell-views (final grid: 430 right before and after, 430 wrong to right).
* Neighbours (86 directories of passes 93 .. 875, r and v, 7870
  cell-views): byte-identical but for 19 cells, all toward golden:
  r11u176 UD/u7, r11u402 GP/gp11 (exit 4 to 0), v11u514 VI/i08, v11u864
  B/b03, v11u873 U/u13_two, u13_two_rd, u14_p1_two (the sibling clause:
  old residues that convert), v11u841 C/c01 c03 c14 c28 (convert), c07 c10
  c18 c20 c21, v11u679 V/v31 and landing/h02, v11u875 Q/q_array (gate
  arrays: nearer golden in both views, no key neither golden nor the base
  has).
* Exit status: 0 or the cell's own status on every cell, both views; no
  crash of our binary, uhdm-dump or either comparator.
* Surelog syntax errors (not evidence): 20 views (AE*/AX* named_first,
  HM h_v_based x2, h_v_time_one_named).

## Cases

tests/probe/v11u878repro/cases: 186 cases, strictly equal in both views on
the verified binary, each with its LAW file (the conversions of every grid
and the partners the CLAUSES file names, the must-not-move arrays WN and
the break cells UPG pg_f13..f15). tools/probe/v11u878repro/cases: the
measurement grids (CN, CO), the residues and the Surelog syntax errors.

## Prediction of the gate's movers (written before the gate)

Conversions: the implementer's 12 lines (npmos2, rnpmos2, fpu_in_ctl,
attrib05_port_conn in two suites, issue_00111/top, both modes), and on top
of them, from the gate-array rules, Verilator t_gate_array.v and
t_tri_eqcase.v (default mode; measured CMP_EQUAL strict equal with vg.sh
on this binary's predecessor), Icarus bufif.v (both modes; its one fullname
is § gateArrayDefTermName878v's; measured CMP_EQUAL strict equal with vg.sh
on the verified binary); Verilator t_tri_array_bufif.v moves from 12
fullnames to 4 columns (a bit select inside a concatenated terminal: golden
spans the select, ours its index, gateInBitSelIndexSpan402's span) and
stays open, the new probe cases of both passes.
Regressions: none. Content may move toward golden, without a verdict
change, in rows with a gate array whose terminal is a select or a
concatenation (the Unisim DSP48E1, PLLE2_ADV content, uhdm2rtlil rows with
gate arrays) and the rows the implementer named.

## The gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

* probe: regressions=0 conversions=0 changes=0 only-fresh=251 (the new
  cases of both passes, all EQUAL).
* evidence cells: runs=148071 deaths=4, all four KNOWN (slang's std::get in
  r11u853 TU/tu03 and v11u511 CQ/cq04, both views); none the base does
  not have.
* surelog: regressions=0 conversions=16 changes=1: the implementer's 12
  lines, Icarus bufif.v (both modes), Verilator t_gate_array.v and
  t_tri_eqcase.v (default), as predicted; the change: Verilator
  t_tri_array_bufif.v CMP_NOTEQUAL to STRICT_NOTEQUAL col(4), as predicted.
* uhdm2rtlil: regressions=0 conversions=0 changes=0; svtests:
  regressions=0 conversions=0 changes=0.

## The content scan (against control/base871, 2 jobs)

268 databases moved in content: 251 the new probe cases, 17 rows of the
surelog stage: the 16 conversions and Verilator t_tri_array_bufif.v
(default). No uhdm2rtlil or sv-tests database moved (two RAW_STRICT_EQUAL
pairs, r11u123 canon t07 and sv-tests tnoc, are equal objects).

| row | key distance go / oo, base | after | objects neither golden nor the base has |
|---|---|---|---|
| Verilator t_tri_array_bufif.v | 39 / 13 | 11 / 11 | 4: the bit_selects `drv_all[3..0]` of the written output concatenation `{drv_all[3], ...}` (111:27 ..), golden's objects, spanned at their index (111:35 ..) where golden spans the whole select |

The same residue on a minimal cell: tools/probe/v11u878repro/cases/GA/
ga_concat_out_bitsel `bufif1 sw [1:0] ({ad[1], ad[0]}, ...)`, both views
STRICT_NOTEQUAL col (base CMP_FAIL): a bit select inside a written
concatenated terminal takes the index span of the shared select writer;
no law of this pass sets it (no trace), left for the pass that owns the
select spans of a gate terminal (gateInBitSelIndexSpan402).

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds pass 876 and, under
it in the same landing, pass 877 as verified (the verifier's base was
one landing older and held neither) without a conflict; the base
binary of this check is the landing build of pass 877, both views, the
collection on. src/EmitHelpers.h and src/ModuleEmit.cpp hold exactly
the verifier's delta on top of pass 877's.

Held-out cells of the master (`landing/z01` to `z04`): instances of
modules no file defines, named, ordered, with parameters and in a
generate block (z01); instance arrays of a defined module (z02); switch
and gate primitives, single and as arrays (z03); an interface array and
attributes on port connections (z04). z01 and z02 are STRICT_EQUAL on
both binaries in both views. z03 and z04 are not equal for uhdm-cmp on
the base and STRICT_EQUAL on the patched binary in both views.

Deaths: the patched binary was run on every source of the pass's four
directories (561 sources) in both views: no run ends by a signal or
with exit status 5.

Held cells (the landing cells of the earlier passes, 332 a view): every
one writes the same bytes before and after in each view.
`v11u844repro/landing/z04` has no database on either binary, and
Surelog dies on two cells in the elaborated view (`v11u771repro/
landing/z02`, `v11u793repro/landing/z03`), as on the base.

Own cells (557 a view): the 251 gated cases are STRICT_EQUAL after in
both views (46 before). Of the 306 evidence cells, 10 have no golden
(Surelog reports a syntax error) and 22 have no database of ours on
either binary (slang rejects the source: a defined UDP with the wrong
number of connections, a primitive inside an interface); the others
keep or better their verdict (170 STRICT_EQUAL after, 168 before, in
the definition view; 172 and 170 in the elaborated view). By object
keys 418 cell views are nearer golden, 602 the same. Fifteen cells a
view hold a key neither golden nor the base has; each is one the
verifier names above: the eight AXR cells (a ref_module and its ports
where golden writes a module_array: four keys only ours has where the
base had eight), `R/r22_genif_one_attr` and `AEG/aeg_ord_const` (a
constant whose parent is the port; both are STRICT_EQUAL),
`WR/r_size_only` and `Z/z_pmos_array_size` (the range `[4]` under the
switch_array), `GA/ga_pmos_param_bound` (the reference `ad` under the
new switch_tran), `GA/ga_concat_out_bitsel` and `Z/z_gate_array_concat`
(a select inside a written terminal concatenation, spanned at its
index: nearer golden, 4 and 12 keys before, 2 and 2 after). No other
cell view holds a reached object above golden's and the base's count.

### The landing gate

One gate for pass 877, which landed in the commit before, and this
pass: the landing binary holds both, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=331 only-committed=0
    evidence    runs=148364 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=35 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part, by the rows its verifier's gate read the same way:
16 lines of the Surelog stage (the implementer's twelve, Icarus bufif.v
in both modes, Verilator t_gate_array.v and t_tri_eqcase.v), the
changed row Verilator t_tri_array_bufif.v (not equal for uhdm-cmp
before, STRICT_NOTEQUAL after) and the 251 fresh probe cases (65 of the
implementer, 186 of the verifier), all EQUAL. The other 19 lines and 80
cases are pass 877's. Content scan against the control sweep of the
head: the 377 moved databases are the 268 this pass's verifier names
and the 109 pass 877's verifier names, and none else.
