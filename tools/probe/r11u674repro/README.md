# Pass 674 (r11u674repro): the nearest open rows on interfaces and generate scopes

Implementer: pass 674, slot B, base 046327d5c (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier has run yet.

Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Table by cause (both modes read the same keys for every target)

Keys: object keys (kind, name, line, parent kind) golden and ours do not
share, on the base binary, default mode.

| test | what differs on the base | cause | taken |
|---|---|---|---|
| genscope_comb_local_thread (12) | (a) `k` in `tbl_pkg::TBL[s[k*4 +: 4]]` inside a generate scope bound to the for-loop `int_var` in the elaborated view, golden unbound (the CMP difference); (b) the indexed part select `s` named `work@...gen_round[0].gen_enc.TBL.s`, golden `tbl_pkg::TBL::tbl_pkg::TBL::s` (strict); (c) 3 extra `logic_typespec` 25:5 under `logic_var s` in the dump's weak tail (`logic [DW-1:0] s, f;`: golden one typespec per iteration, parented at the last declarator) | (K) a reference in an index of a package-parameter select parented at the parameter does not see procedural scopes; (KN) the select objects of that index are named by ComputeFullName; (C) multi-declarator typespec sharing | K, KN taken: EQUAL both modes. C left: neither comparator reads it (grid D: d01 to d12 all STRICT_EQUAL on the base with the same surplus) |
| genscope_parent_local_inplace_slice (8) | the same three, `gpl_pkg::SBOX4[data_state_sbox[k*4 +: 4]]` | K, KN, C | K, KN taken: EQUAL both modes |
| iface_array_elem_member_named_pattern (11) | (a) definition view: `pif p[2](t)` lists no port on the module_array and no connection-site `logic_net t` (golden lists both, the port's HighConn bound to the net) (CMP); (b) 4 unsized fills `'0`/`'1` in a named assignment pattern parented at the operation, golden unparented | (IA) an interface ARRAY's interface-port connection mints the connection-site net like a module array's (the boundary of pass 309's law); (NP) pattern fill constants' parent | IA taken: EQUAL both modes. NP left: neither comparator reads it (grid N, n01 to n10 STRICT_EQUAL on the base) |
| iface_port_void_method_member_write (8) | the port view of `packet_if.master pkt` (an interface with an interface port `t`) in child `c`: golden lists pkt's port `t`, a fourth `interface_inst t` in `c`, and parents the overridden `DW` at its param_assign | (D) pass 662's named residue D: a port-view interface instance of an interface that has an interface port | no: reproduced on grid P (p06, p07 against p01 to p05) but the rule spans the port, the interface listing and the parameter; left with its pair |
| jeras_tcb_gpio (24) | the port view `tcb_if.sub bus`: the nested generate `gen_dly.gen_rsp` lifted one level, the parameters' parent (param_assign in golden), typespec parents of `clk`, `rst` | the port view of a parameterized interface with a nested generate-if; shares D's parameter parent | no: two causes, the first not decoded |
| InterfaceTypedefAlias (22) | an enum typedef through an interface port alias, four extra parameters `W` under the port-view interface | a typedef through an interface port (the long tail pass 667 named ITA) | no |
| genfor_local_unpacked_array_pattern_assign (12) | (a) elaborated `fmux_in` (an unpacked array of a struct in a generate-for) unbound in golden as a continuous-assignment target, bound to its element struct_net as a port actual; (b) definition-view width constants of an indexed part select parented in ours; (c) an import_typespec parent; (d) an extra constant | (U) a struct-element unpacked array in a generate scope: golden leaves the references of that scope's continuous assignments unbound (grid U: u01, u04, u06 against u02 logic elements) | no: U shows golden unbinding every reference of the scope's assignments (u06, the port `x` and the genvar too), a rule this pass did not reduce to a predicate; the other causes not decoded |
| genscope_fifo_dyn_write (12) | `fifo_data_t [FIFO_DEPTH-1:0] fifo_mem_q` (a type parameter) in a generate-if: golden a logic_var with vpiRange and no typespec, ours a typespec; a `rptr_q` binding; type-parameter typespec parents | type parameters (pass 673's ground) | no: another pass's ground |

Shared causes: K and KN are shared by the two genscope rows (and reach the
ibex / OpenTitan `prim_subst_perm` rows); D is shared by
iface_port_void_method_member_write and jeras_tcb_gpio (the parameter's
parent).

## Laws

### § pkgSelIdxProcLocalUnboundGen674 (R11U674_PKGSELLOCAL_OFF)

Site: `src/UhdmExporter.cpp`, inside the reference loop of the design-final
pass of § 554 (pkgParamSelIdxComputedName554, named without its sign: it is
pass 554's), after that loop has walked the reference's chain up to the
package parameter (selects and operations only, the outer select held in a
measured role and not an operand).

Rule (golden): a reference in an index of a select of a written
package-qualified parameter, the select parented at the parameter, does not
see the procedural scopes it is written in. In an elaborated generate scope
golden leaves it unbound when it names a for-loop variable, a statement-block
local (named or unnamed block), a function or task local or a formal; a
signal of the generate scope or of the module (a net, a variable, a port)
stays bound. In a module scope golden binds an implicit `logic_net` it mints
in the module (k08, k35, k26, k42): not modelled, abstention. Surelog
compiles the select with the parameter as its parent, so the binding walk
(CompileHelper::bindVariable climbing the parent chain) reaches the
parameter and the package and never the procedural scope; the late binding
then mints a module net or, in a generate scope, finds nothing.

Our side of the predicate: the reference's actual is a variable or an
io_decl whose parent chain meets a begin, named_begin, for_stmt,
foreach_stmt, fork, function or task before a gen_scope (unbind) or a
module/interface/program/package/class (abstain).

### § pkgParamSelIdxSelComputedName674 (R11U674_PKGSELSELNAME_OFF)

Site: `src/UhdmExporter.cpp`, after the same reference loop. The select
objects of those index chains (bit_select, part_select, indexed_part_select,
below the outer select) store no name in golden and UHDM's ComputeFullName
names them from the parent chain: `tp::TBL[s[k*4 +: 4]]` gives
`tp::TBL::tp::TBL::s`. Ours stored the dotted scope name
(`work@top.g[0].TBL.s` in a generate scope, `work@top.TBL.s` for a bit
select in a module, k34). Same roles as the reference law of pass 554; an
operand select keeps the dotted name (golden writes another dotted form,
k36, abstention).

### § ifaceArrConnNetMinted674 (R11U674_IFARRCONNNET_OFF)

Sites: `src/ModuleEmit.cpp`, the connection-site net loop of pass 309
(ifaceConnNetArrayChild309, which took MODULE arrays only) and the
definition module_array's port loop (emitModuleArray). An interface
instance ARRAY whose interface port is connected to a bare interface
instance of the body is a module_instantiation to Surelog's parser like a
module array: the definition mints the connection-site `logic_net` (anchored
at the first connection, one per interface instance) and its module_array
lists the port, the HighConn ref bound to that net (golden a01, a02, a07,
a08, a13, a15). A single interface instance mints none (a03). Abstains:
a modport-typed port (a10) and a dotted modport actual (a14), where golden
also lists the port views' own ports; a whole interface array sliced over
the elements (a12) gets its port but keeps the base's port-view names.

### § ifaceArrUdpShapedNoDefListing674 (R11U674_IFARRUDP_OFF)

Site: `src/ModuleEmit.cpp`, emitModuleArray, beside pass 662's
modArrUdpShapedNoDefListing662 (module arrays only). An interface array
statement whose instances take two or more purely positional connections is
a udp_instantiation to Surelog's parser: its definition lists no
module_array (golden a16 against a17, a11 against a15); one positional
connection stays listed (a05, a01).

## Grid (tools/probe/r11u674repro/grid/run.sh; measurements final_default.txt, final_elabuhdm.txt)

96 cells (K 43, A 17, D 12, N 10, P 7, U 7), default and `--elabuhdm`, base
against the final binary:

- exit status 0 in all 192 runs; `idnew.py` prints nothing in any cell in
  either mode; no cell STRICT_EQUAL on the base is anything else on the
  final binary.
- K (law grid of the first two laws, 43 cells): golden differs from the
  base in 32 cells (default) and 20 (`--elabuhdm`); the final binary
  converts 20 and 9 of them to STRICT_EQUAL, every cell the predicates
  cover (k01, k07, k10, k12, k13, k17-k20, k23-k25, k30, k32-k34, k38,
  k40, k41, k43 in default mode; pass 668's cells L l06-l08 and K k01, k03,
  run beside, convert too). The 12 left are named below: abstentions k08,
  k26, k35, k42 (module scope), k27 (concatenation), k06, k36 (operand);
  other causes k09, k28, k29, k39; k02 (module scope) moved toward golden
  (its select names) and stays open on the implicit net.
- A (law grid of the last two laws, 17 cells): golden differs from the
  base in 12 cells; 8 convert to STRICT_EQUAL in both modes (a01, a02, a07,
  a08, a11, a13, a15, a16), a10 and a12 move toward golden (the net and the
  port), a14 abstains (unchanged), a09 keeps an unrelated line difference.
- D, N, P, U: decoding cells of causes not taken (see the table).
- Objects neither golden nor the base has: 0.

Cases that read STRICT_EQUAL in both modes on the final binary are under
tests/probe/r11u674repro/cases/K and /A (44, LAW files); the rest stay here
as residues and decoding cells.

Switch-off identity: `R11U674_OFF=1` on the final binary writes the base's
bytes for all 96 cells in both modes and for the 16 target databases.

## Targets, before and after (both modes)

| row | base | final |
|---|---|---|
| genscope_comb_local_thread | CMP_NOTEQUAL (12 keys) | EQUAL (12 keys left: C, unread) |
| genscope_parent_local_inplace_slice | CMP_NOTEQUAL (8) | EQUAL (8 left: C) |
| iface_array_elem_member_named_pattern | CMP_NOTEQUAL (11) | EQUAL (8 left: NP) |
| iface_port_void_method_member_write | CMP_NOTEQUAL (8) | unchanged |
| jeras_tcb_gpio | CMP_NOTEQUAL (24) | unchanged |
| InterfaceTypedefAlias | CMP_NOTEQUAL (22) | unchanged |
| genfor_local_unpacked_array_pattern_assign | CMP_NOTEQUAL (12) | unchanged |
| genscope_fifo_dyn_write | CMP_NOTEQUAL (12) | unchanged |

## Predicted movers (written before the gate)

- uhdm2rtlil, conversions in both modes: genscope_comb_local_thread,
  genscope_parent_local_inplace_slice, iface_array_elem_member_named_pattern.
- probe: only-fresh 44 (the new cases), no other mover.
- surelog: no conversion predicted. Content may move (not the verdict) in
  rows with a package-parameter select indexed by a select or a procedural
  local in a generate scope (the Earlgrey / OpenTitan prim_subst_perm,
  prim_prince shapes) and in rows with an interface instance array fed an
  interface instance or written with two or more positional connections.
- uhdm2rtlil open rows whose content may move: the ibex and OpenTitan /
  pavona rows holding prim_subst_perm
  (`prim_cipher_pkg::PRESENT_SBOX4[data_state_sbox[k*4 +: 4]]` in a
  generate scope), toward golden.
- sv-tests (not run by the implementer): no verdict mover predicted; the
  interface-array laws can reach chapter-25 interface array tests.

## Residues

| case | cause |
|---|---|
| K k08, k26, k35, k42 (k02 moved) | module scope: golden mints an implicit net and binds it |
| K k27 | a concatenation operand (pass 554's operand exclusion) |
| K k06, k36 | an operand select: golden's dotted `work@top.g.tp::TBL.x` name (pass 554's residue) |
| K k28, k29 | a select of a select of the parameter (`tp::TBL[k][1:0]`): golden parents it at the parameter, ours at the assignment |
| K k09 | a continuous assignment in a generate scope: ours pastes `tp::TBL[a]` into one ref_obj |
| K k39 | a task golden writes as a func_call |
| A a09 | an interface array in a generate block: line of the port-view instance |
| A a10, a14 | modport-typed port, dotted modport actual |
| A a12 | a whole interface array sliced: element port-view LowConn names |
| P p06, p07 | cause D (port view of an interface with an interface port) |
| U u01, u04, u06 | cause U (struct-element unpacked array in a generate scope) |

## Gate (probe, surelog, uhdm2rtlil; the final binary)

- probe: regressions=0 conversions=0 changes=0 only-fresh=44 (the new cases, all EQUAL).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=6 changes=0: genscope_comb_local_thread,
  genscope_parent_local_inplace_slice, iface_array_elem_member_named_pattern,
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL. Exactly the predicted movers.
- sv-tests and downstream not run (the implementer's stages).

## Content scan (our databases, the gate against the control sweep of the base)

55 open-row pairs other than the targets read NOT_EQUAL or STRICT_NOTEQUAL against the control.
The base binary was rerun on each one and the three databases (golden, base, final) were read:

- Moved by this pass, every one toward golden, with no object neither golden
  nor the base has (`idnew.py` empty):
  - Tnoc, both modes: 33 keys nearer. These are the interface-array
    connection-site nets and module_array ports (§ ifaceArrConnNetMinted674).
  - iface_array_port_elem_member_elem_read, both modes: 35 -> 31 keys. The
    connection net moves to golden's anchor, and the port is listed
    (§ ifaceArrConnNetMinted674).
  - ibex_top and ibex_top_tracing, both modes: the 2 indexed_part_select
    names in prim_subst_perm now read golden's
    `prim_cipher_pkg::PRESENT_SBOX4::prim_cipher_pkg::PRESENT_SBOX4::data_state_sbox`
    (§ pkgParamSelIdxSelComputedName674). The key distance is unchanged.
- Not moved by this pass: the remaining rows (UVM-based surelog rows, ApbSlave,
  the other ibex rows, prim_lfsr_perm) read STRICT_EQUAL between the
  base binary rerun now and the final binary. Their difference is between the
  control sweep and a fresh run of the base, not this change.
