# Pass 878 (implementer): the instance objects golden writes

Base: e57870ebb8 (the pushed head, every pass up to 874). Direction in every
diff: LHS, `<`, golden = Surelog v2.3; RHS, `>` = ours.

## Step 0: the rows on the base binary (pristine.bin), both modes

Every row run through the harness (`vg.sh --filter`, golden cache hit on
every row); key distance = object keys (kind, name, line:col, parent kind and
name; `idlist23`) only golden has (go) / only ours has (oo). Exit status 0
on every row (npmos2 / rnpmos2: our binary's exit 4 is the row's own
warning status, the same in the control sweep). Both modes give the same
distance (testflags is NO_DATABASE for the two Verilator rows: `-noelab`).

| row | verdict d / t | go | oo | first difference (golden's object ours lacks) |
|---|---|---|---|---|
| UtdSV/fpu_in_ctl.v | CMP_NOTEQUAL / CMP_NOTEQUAL | 17 | 0 | module_inst `i_inq_rdaddr_del_dec` 514:1 (elab) |
| UtdSV/sctag_snpdp.v | CMP_NOTEQUAL / same | 44 | 0 | module_inst `ff_instr0_poison` 102:1 (elab) |
| UtdSV/sparc_exu_shft.v | CMP_NOTEQUAL / same | 135 | 0 | module_inst `mux_left16` 128:4 (elab) |
| Verilator/t_param_first_a.v | CMP_NOTEQUAL / NO_DATABASE | 11 | 0 | module_inst `b` 21:4 (elab) |
| Unisim/.../RFADC.v | CMP_NOTEQUAL / same | 174 | 12 | module_inst `SIP_RFADC_INST` 419:3 (elab) |
| UtdSV/efc_lib.v | CMP_NOTEQUAL / same | 22 | 5 | module_array `u_lat` 48:17 (both views; ours a ref_module) |
| Icarus/ivltests/npmos2.v | CMP_NOTEQUAL / same | 24 | 0 | switch_array, switch_tran `ad_drv` 32:9 (elab) |
| Icarus/ivltests/rnpmos2.v | CMP_NOTEQUAL / same | 24 | 0 | switch_array, switch_tran `ad_drv` 32:10 (elab) |
| Verilator/t_mod_interface_array1.v | CMP_NOTEQUAL / NO_DATABASE | 25 | 24 | interface_array `tl_intf` 47:22, interface_inst `tl_intf[1..3]` (elab) |
| uhdm2rtlil instance_array_port_slice | CMP_NOTEQUAL / same | 7 | 18 | logic_net `NUMWAYS` 28:24, ref_obj `NUMWAYS` under the port slices' operations (ours: folded constants with int typespecs) |
| YosysTests/regression/issue_00111/top.v | CMP_NOTEQUAL / same | 149 | 520 | ref_module `a1`..`a9` 33:9.. with 4 ports each (def view); elab: a2..a9's `rcon` high conn is a1's constant in ours |
| Yosys/various/attrib05_port_conn.v | CMP_NOTEQUAL / same | 13 | 4 | ref_module `bar_instance` 19:7 with 4 ports (def view) |
| YosysTestSuite/various/attrib05_port_conn.v | CMP_NOTEQUAL / same | 13 | 4 | the same source |

### The regrouping, by mechanism (traces of passes 858 / 866 on each row)

The master's reading put five rows under "an ordered `#(...)`"; the traces
show the override is the cause in none of them but fpu_in_ctl, and there
only by its written FORM:

* **G1, the parse of the instantiation STATEMENT (udp_instantiation or
  module_instantiation)** — 3 rows: issue_00111, attrib05 x2. Surelog's
  parser takes a statement for a udp_instantiation only when EVERY instance
  of it matches `udp_instance` (ordered, two or more terminals, none empty,
  the first a net_lvalue) and no terminal carries an attribute (the
  udp_instance grammar has no attribute_instance on a terminal); then
  compileUdpInstantiation writes no ref_module and the netlist elaboration
  reads the first instance's connections for every instance. Ours asks the
  shape PER INSTANCE (EmitHelpers.h `udpShapedInstanceSyntax`): issue_00111's
  `a10 (k9, , k9b, 8'h36)` makes the statement a module_instantiation
  (golden lists a1..a9, with their own connections in the elab view), ours
  reads a1..a9 as udp-shaped (no ref_module; elabConnDonor gives a1's
  actuals to a2..a9); attrib05's `( (* clock_connected *) clk, ...)` is no
  udp_instance for golden, ours ignores the attribute. Cells
  cases/R r01..r05: r02 (a third instance with an empty terminal) and r03
  (an attribute on a terminal) reproduce both views; r01, r04, r05 equal.
  Nearest row: attrib05 (go 13).
* **G2, an instance of a module no file defines written `foo #16 u(...)`
  (a delay with no parentheses)** — 1 row: fpu_in_ctl. slang parses the
  statement as a PrimitiveInstantiation (Parser_members.cpp: an identifier
  followed by `#` that is not `#(` goes to parsePrimitiveInstantiation), so
  the UninstantiatedDefSymbol's syntax parent is no HierarchyInstantiation
  and emitUnknownInsts858 abstains (`UNKELAB_ABSTAIN_STMT`); golden writes
  the same stub as for `#(16)` (cells cases/H h01 against h02: h02 equal).
* **G3, an actual Surelog's high_conn_ reduces (Reduce::Yes) in a form the
  connection writer does not give golden's object**, so the stub of a module
  no file defines abstains (`UNKELAB_ABSTAIN_REDUCED`, pass 866's residues
  "known writer alike") — 4 rows + the eleven U2 rows: sctag_snpdp (a select
  index that is an operation `instr0[22-1]`: golden folds the index;
  866's residue a05), sparc_exu_shft (a replication of literals inside a
  concatenation `{x[15:0], {48{1'b0}}}`; 866's a08), t_param_first_a (a
  part-select bound that is a parameter `varwidth[X:0]`: golden's bound is
  the param_assign's clone; 866's a06), RFADC and U2 (a real variable with
  an initializer `VIN0_N_real`: golden's high conn is the declaration's own
  initializer constant, re-parented at the port; 866's a02). Each is a form
  of the shared connection writer (a known instance's port is not golden's
  either), not a decision whether the instance is written.
* **G4, an array of switches** — npmos2, rnpmos2: `pmos ad_drv [31:0]
  (...)`: golden writes a switch_array (no name, place 0:0) holding ONE
  switch_tran `ad_drv` with the three prim_terms; ours nothing (emitGates).
* **G5, an array of instances of a module no file defines with a
  parameter range** — efc_lib `bw_u1_scanlg_2x u_lat[SIZE-1:0] (...)`:
  golden a module_array (both views) with its range and module_typespec;
  ours a ref_module.
* **G6, an interface array sized by a parameter under a named override** —
  t_mod_interface_array1 `a_if #(.PARAM(1)) tl_intf [N] ();`.
* **G7, no instance object**: instance_array_port_slice: golden binds the
  parameter `NUMWAYS` of the port slices as a name (an implicit logic_net
  and ref_objs) where ours folds it; the instance objects are equal. Not
  this pass's ground (the read of a name in a port slice of an array).

### Who decides what an instantiation statement is written as (the base)

| question | function (file) | reads |
|---|---|---|
| is the statement Surelog's udp_instantiation? (per instance) | `udpShapedInstanceSyntax` / `udpShapedInstantiation` (src/EmitHelpers.h) | the instance's own connections, the enclosing `#(...)` as delay2 (§ delay2OverrideOneRule873v), the first terminal a net_lvalue (§ udpConcatLvalueInside809); NOT the other instances, NOT attributes |
| the same, statement-wide, for a module no file defines and in a generate block's definition listing | `udpGrammarStmt307` (src/ModuleEmit.cpp) | every instance (netLvalueSyntax176), `#(...)` of one or two ordered values; NOT attributes |
| the same, statement-wide, no override at all | `udpFormInstantiation` / `udpFormSwallow176` (src/ModuleEmit.cpp) | the binder (§ defImplicitNetBinders873), the arrays (emitModuleArray), the swallow of § udpFormNetLvalueFirst176 |
| (a) definition view: ref_module of a known child | emitModuleDefPorts' ref_module loop (src/ModuleEmit.cpp `udpShapedInstantiation(child)` -> none) | the per-instance reading |
| (a) definition view: ref_module or udp of a module no file defines | same loop, `unkUdpStmt858` (§ unknownModUdpDefView858) -> emitGates' udp / udp_array | udpGrammarStmt307; the statement must be a HierarchyInstantiation |
| (a) definition view in a generate block | emitDefGenStmts' syntax listing ("Gen-block module instances (def view)") | HierarchyInstantiation items only; udpGrammarStmt307 (§ defGenUdpFormNoStmt307) |
| (b) elaborated view: module_inst of a known child | emitInstance / elabConnDonor (§ instListOwnConns514: a udp-shaped instance reads the FIRST instance's connections) | udpShapedInstantiation |
| (b) elaborated view: stub of a module no file defines | `emitUnknownInsts858` (§ unknownModElabInst858, module body and generate block) | HierarchyInstantiation statements only (else UNKELAB_ABSTAIN_STMT); stubActualFolds858 / stubActualWrites866 on the actuals (else UNKELAB_ABSTAIN_REDUCED) |
| (b) gate / switch / udp arrays | emitGates (gate_array; switch arrays "stay unsupported", § elabMosPullPrims402) | the PrimitiveInstance kind |
| (b) module_array | `emitModuleArray` (both views) | InstanceArraySymbol; a module no file defines is an UninstantiatedDef: no array |
| (c) the ports under a stub | `stubConnPorts307` (§ nestedDeepInstStub307, § unknownModOrderedPortName858, § udpShapeIsTheStatement858v) | the statement-wide udp reading written a second time at the site |

The rows' instantiations: issue_00111 and attrib05 go through the per-instance
reading (a, b known child); fpu_in_ctl is no HierarchyInstantiation (b stub);
sctag, sparc, t_param_first_a, RFADC through the actual readers of the stub
(b stub, c); npmos2 through emitGates' switch arrays; efc_lib through the
ref_module of an UninstantiatedDef (a) with no array writer.

Order by rows it would convert: G1 (3), G3 (4, more than one law), G4 (2),
G2 (1), G5 (1), G6 (1). The laws are taken G1, G2, then G3/G4 as far as the
pass reaches.

None of the targets was moved by the pin of this branch (slang v12.3,
Surelog v2.3): none stands in results/moved_by_slang-v12.3-surelog-v2.3.txt;
the rows were opened by the gate's coverage and the slang options
(results/opened_by_gate_coverage.txt, results/opened_by_slang_options.txt).

## The laws (four)

One decision, asked by both views: what Surelog's parser makes of the
STATEMENT (udp_instantiation or module_instantiation) is answered by
`udpShapedInstanceSyntax` (per instance, now statement-wide) and
`udpGrammarStmt307` (statement-wide), and both read the same two new
clauses; the elaborated stub writer and the two definition listings of a
module no file defines take the same statement through `stmtInstances878`.

1. **§ udpStmtGrammar878** (src/EmitHelpers.h; switch
   `R11U878_UDPSTMT_OFF`). Surelog's grammar (SV3_1aParser.g4 udp_instantiation
   / udp_instance) reads a statement as a udp_instantiation only when EVERY
   instance is a udp_instance, and a udp_instance's terminals carry no
   attribute_instance (ordered_port_connection does). So: the per-instance
   reading `udpShapedOneInstance878` gains "no terminal carries an
   attribute", and `udpShapedInstanceSyntax` asks it of every sibling of the
   statement; `udpGrammarStmt307` and `udpFormInstantiation` gain the same
   attribute clause (`udpTermAttr878`). Pairs: R r18 / r01 (a sibling with an
   empty terminal), r03 / r04 (an attribute on a terminal), r07 / r03 (an
   attribute on the statement is no terminal's), r12 / r19 (the statement
   reader of a module no file defines).
2. **§ hashValueStmt878** (src/EmitHelpers.h, src/ModuleEmit.cpp
   emitUnknownInsts858, unkUdpStmt858, the emitGates udp walk, the generate
   definition listing; switch `R11U878_HASHVALUE_OFF`). `foo #16 u (...)`
   (parameter_value_assignment `# delay_value` in Surelog's grammar) is a
   PrimitiveInstantiation for slang (Parser_members.cpp: `#` not followed
   by `(`); golden writes exactly the objects of `foo #(16) u (...)`. The
   statement is read through `stmtInstances878` as the HierarchyInstantiation
   it stands for, with no parameter list. Pairs: H h01 / h02 (the two forms),
   h01 / h16 (a defined module: slang already gives an InstanceSymbol),
   h03 / h10 (udp-shaped or not, both views). Abstention: a drive strength
   before the delay (`foo (strong0, strong1) #4 u (...)`, H h21, residue;
   the base's bytes).
3. **§ connAttrPort878** (src/EmitHelpers.h `orderedConnAttrSpan878`;
   ModuleEmit.cpp: the known child's ref_module port, the generate listing's
   ordered port (§ defGenOrderedConnPorts307's site), the module_array
   listing's ordered port, the unknown module's ref_module port and
   stubConnPorts307; switch `R11U878_CONNATTR_OFF`). The definition view's
   port of a connection with an attribute spans the whole connection (the
   attribute included); the elaborated stub's port carries the connection's
   attributes (one attribute per spec, at the spec). Pairs: R r29 / r32,
   r28 / r33, r22 (generate). Abstention: the module_array listing of an
   ordered list (R r24 / r31: the listing drops a constant terminal on the
   base as well; the span is written).
4. **§ switchArrayElab878** (ModuleEmit.cpp emitGates' InstanceArray arm and
   buildGate's terminal; switch `R11U878_SWARRAY_OFF`). An array of MOS or
   bidirectional switches is, in the elaborated view, a switch_array with no
   name, no location and the module's full name, the folded range, and ONE
   switch_tran named by the array whose terminals are the WRITTEN
   connections bound in the instantiating scope (a select stays: s11 part
   selects; a concatenation stays whole: s02). Pairs: S s01 / s10 (enable
   gates stay a gate_array), s01 / s07 (scalar), s11 / s01, s13 / s14 (the
   scalar switch with a concatenation and a select, equal on the base and
   after). The definition view writes none, as before.

## Grids (final binary, both views; uhdm-cmp then the strict comparator)

* H (21 cells): every `#x` cell converts (h01 h03 h05 h06 h08 h09 h10 h18
  h20); every `#(x)` partner and the defined-module cells equal before and
  after; h21 (strength) the base's bytes.
* R (33 cells): 18 convert (r02 r03 r06 r08 r09 r10 r12 r13 r14 r15 r17 r18
  r20 r22 r27 r28 r29, r20 from STRICT_NOTEQUAL line, r29 from
  STRICT_NOTEQUAL col); the other equal cells stay equal; r24 and r31
  (module_array) stay CMP_FAIL (residue).
* S (14 cells): the ten arrays convert, s07 s10 s13 s14 stay equal.
* Object keys (idlist23, every cell, both views): one key neither golden
  nor the base has, in R r22 (both views): the constant `8'h1` of the
  generate listing's ordered port has the port as its parent in ours and no
  parent in golden; the base writes the same parent for the same constant
  without the attribute (R r30, equal on base and after): the listing's
  constant actual of § defGenOrderedConnPorts307, not this pass's object.
* Neighbours (passes 93 130 171 176 185 307 402 404 422 476 514 574 662 809
  841 842 858 862 864 866 873, r and v directories): 2560 cases x 2 views,
  every database byte-identical to the base's.

## The rows (final binary, vg.sh, both modes)

| row | result | left / mechanism |
|---|---|---|
| Icarus npmos2, rnpmos2 | CMP_EQUAL, strict equal (both modes) | |
| UtdSV fpu_in_ctl | CMP_EQUAL, strict equal | |
| Yosys / YosysTestSuite attrib05_port_conn | CMP_EQUAL, strict equal | |
| YosysTests issue_00111/top | CMP_EQUAL, strict equal | |
| UtdSV sctag_snpdp | go 44 oo 0, unchanged | G3: index operation of a stub actual; cases/L l01 |
| UtdSV sparc_exu_shft | go 135 oo 0, unchanged | G3: replication of literals; cases/L l02 |
| Verilator t_param_first_a | go 11 oo 0, unchanged | G3: part-select bound a parameter; cases/L l03 |
| Unisim RFADC (and U2) | go 174 oo 12, unchanged | G3: real variable with initializer; cases/L l04 |
| UtdSV efc_lib | go 22 oo 5, unchanged | G5: array of a module no file defines; cases/L l05, l07 |
| Verilator t_mod_interface_array1 | go 25 oo 24, unchanged | G6: l06 (the shape alone) is equal on the base; the row needs more of its source |
| uhdm2rtlil instance_array_port_slice | unchanged | G7: a name in an array's port slice |

## Prediction of the gate's movers

Conversions: npmos2, rnpmos2, fpu_in_ctl, attrib05_port_conn (two suites),
issue_00111/top, each in both modes (12 rows), and the new probe cases.
Regressions: none. Content may move (toward golden) in other suite rows with
an array of switches, an attribute on a connection, an instantiation of a
module no file defines written with `#value`, or a statement whose
instances differ in shape.

## Functions touched, merged, dead text

Touched: udpShapedInstanceSyntax (split into udpShapedOneInstance878 and
the sibling check), udpGrammarStmt307, udpFormInstantiation, unkUdpStmt858,
emitUnknownInsts858, the emitGates udp walk and InstanceArray arm,
buildGate's terminal, the generate definition listing, the module_array
listing, the known child's and the unknown module's ref_module port
writers, stubConnPorts307. Merged: the statement's instance list of the
stub writer and the generate listing (`stmtInstances878` replaces the
HierarchyInstantiation casts). Dead text: none (the noteUnsupported of a
switch array still stands for the definition view and an unknown
primitive).

No independent verifier ran in this pass (the master sends it to one).
