# r11u580repro — three objects golden reaches and we did not (census heads 19, 32, 40, 42)

Pass 580, implementer.  Target: 18 uhdm2rtlil rows of 9 tests grouped by the
census under "golden writes an object we do not": a logic_net under a
module_inst (rank 19), a gen_scope under a gen_scope_array (rank 32), a
package under the design (rank 40), a parameter under the design (rank 42).
No independent verifier had run when this README was written (an implementer's
README; the verify-pass follows).

Direction everywhere: LHS, `-` = golden (Surelog v1.92); RHS, `+` = ours.

## What the heads were (first divergence read on both sides)

None of the nine tests lacks the listed object itself: in every one the
object exists on both sides and the comparison reaches it through a REFERENCE
that golden has and we leave null (`RHS: <null>` at a `vpiActual` or a
`vpiInstance`).  So the census "kind" is the referenced object, and the nine
tests split into six rules:

| test | object reached | the reference that is null on our side | cause | rule |
|---|---|---|---|---|
| fill_const_instance_port | logic_net work@leaf.be_i | def-view `port \|vpiLowConn ref_obj(work@leaf.be_i.be_i) \|vpiActual` | ours: the def port phase ran from another body | **LC** (law 1) |
| net_whole_assign_genscope_inst | logic_net work@bit_mask.data_i | the same | the same | **LC** (law 1) |
| unit_scope_param_slice | parameter WR_BITS (design) | def-view `gen_if_else \|vpiCondition ... ref_obj(WR_BITS) \|vpiActual` | we follow an older approximation of which if-generate condition late-binds | **GU** (law 2) |
| unit_param_unpacked_port_dim | parameter W (design) | def-view port `array_typespec` range `ref_obj(x.W) \|vpiActual` | a binding we never made | **UD** (law 3) |
| iface_array_member_dyn_field | logic_net work@leaf.s | def-view `hier_path(p.arr[s].a)` index `ref_obj(s) \|vpiActual` | ours, another rule (hier_path select) | residue |
| hex_literal_wildcard_digits | package p | `int_typespec \|vpiInstance` of the typespec a folded package-parameter constant points at | we write another object (whole-decl span, no range) | residue |
| paramod_struct_default_array_fill | package p | `enum_typespec(p::e_t) \|vpiInstance` inside the struct typespec copy a parameterized module's localparam points at | we write another object (a copy without vpiInstance) | residue |
| genscope_func_stream_slice_param, genscope_func_typedef_multirange | gen_scope gen_out_non_linear | the gen_scope's `vpiTypedef` (logic_typespec matrix_col_t) and every `vpiInstance` to it | we skip a typedef golden lists | residue |

## How the clauses are judged

Each clause of each predicate is judged by golden cells: (B) a boundary
golden shows, by a minimal pair of cases differing in that property alone,
golden doing it on one side and not on the other; (A) a named abstention,
golden doing it just outside the clause too (kept as a residue case), not yet
reproduced.  The Surelog source read to find where each rule starts and
stops is noted, as orientation only.

## Law 1 — § defPortLowConnRepNet580 (R11U580_DEFLCREP_OFF)

Verifier's note (v11u580repro): the fallback in `emitPorts` described below
was replaced, under the same name and switch, by keying the walked body's
direct members to the representative body's objects for the length of the
port phase (`emitModuleDefPorts`), which also covers the def-view HighConns
of child instances and the generic-interface port (gx02).  See
tools/probe/v11u580repro/README.md.

Rule (golden): in the DEFINITION view every port's LowConn ref_obj binds the
definition's own net of the port's name, however the module is instantiated.
Site: `src/ModuleEmit.cpp`, `emitPorts` (plain-port arm and explicit-port
arm), helper `defPortNetBySyntax580`.

Why ours missed: the def nets (`DefInfo::nets`) are keyed by the symbols of
the REPRESENTATIVE body `collectDefs` chose (first instance in member order,
generate blocks included); the port phase runs from the first instance the
elaboration walk reaches (`emitInstance`'s `!filled` fill), which takes the
scope's direct instances before its generate blocks.  A definition
instantiated in a generate block and then directly had its def ports written
from the other body and `netMap.find(internal)` missed.  Nearest existing
law: § dottedTopNameBareElab (the same mismatch for a bare top collected
first).  Source read: UhdmWriter.cpp:840-865 (`writeNets` binds the def net
of the port's name), :961-979 (`mapLowConns`, explicit port expressions).

| clause of ours | golden evidence | kind |
|---|---|---|
| def view (the plain-port arm is def-view only; `!topView` on the explicit arm) | the elaborated LowConns are bound from each instance's own map and already equal in every LC cell on both binaries; the law changes nothing there | (B) none needed: the law adds nothing outside the def view |
| the object bound: the representative body's net with the port's declaration syntax, name and kind | all 13 LC cells: golden's actual is that net (`work@leaf.<port>`), strict-compared | identifies golden's object |
| applied when `netMap.find(internal)` missed | lc01 vs lc03 (the same design with the two instantiations in the other order): golden binds in both; ours hit in lc03 and missed in lc01 | not a boundary of golden's rule: the hit and the fallback are one rule |
| plain and explicit-port (`.a(x)`) arms | lc01/lc09 (plain, ANSI and non-ANSI) and lc13 (explicit port expressions): golden binds in all | covered |
| generic-interface port arm not covered | tools/probe/r11u580repro/cases/GX/gx02_generic_iface_port: golden binds `work@leaf.p`, ours does not | (A) residue; missing: the same fallback on `netMap.find(portBase)` of the generic-interface arms (and the port-expression concatenation arm, not measured) |

Grid tests/probe/r11u580repro/cases/LC (axes: where the first walked instance
sits — loop, if-generate, two blocks deep, a parent instantiated twice; port
style — ANSI, non-ANSI, body re-declared, explicit expression; overrides —
none, generate side, direct side; order of the two instantiations).  Golden
binds in all 13 cells and in gx02.  Coverage: of the 14 cells where golden
binds, the law (with the pristine hit path) binds in 13; where it did not
before, it fires in 10/10 measured on the covered arms; gx02 is the gap.
Cells where the law binds and golden does not: 0.

## Law 2 — § genIfUnitParamBindTop580 (R11U580_GENIFUNIT_OFF)

Rule (golden): in the definition view an if-generate CONDITION's reference to
a $unit (design-level) parameter is bound to it exactly when the if-generate
is a module item outside any `generate` region; a condition nested anywhere
(an else-if link, an if inside a generate block, loop or case arm) and one in
a region stay unbound.  Site: `src/ModuleEmit.cpp`, the two def-view
condition emitters; helper `genIfUnitBind580`.  It replaces "bind iff there is
no else clause" (gu01 vs gu03 below refutes that clause).  Source read:
CompileModule.cpp:1355-1378 and CompileGenStmt.cpp:66-71, 127-131, 143-147
(module items compiled with the module as component, regions and branches
under a placeholder), UhdmWriter.cpp:3438-3447 (late binding to the design's
parameter by name).

| clause of ours | minimal pair (golden binds / golden does not) | kind |
|---|---|---|
| outside a `generate` region | gu01 / gu04 (the same if-else, wrapped in `generate ... endgenerate`); gu03 / gu07 (the same bare if) | (B) |
| the head of the chain, not a nested condition: inside a generate block | gu01 / gu08 (the same if-else inside `if (1) begin : g`); gu03 / gu12 (bare if) | (B) |
| ... inside a generate loop | gu01 / gu13; gu03 / gu14 | (B) |
| ... inside a case-generate arm | gu01 / gu17 | (B) |
| ... an else-if link | gu15: head bound, both links not (gu06: the `gen_if` link; gu02: the `gen_if_else` link), same case | (B) |
| the else clause is NOT a clause | gu01 (with else) and gu03 (without): golden binds both | (B) refutes the old clause |
| neighbours of the same rule, already right | gu16 (case selector binds), gu18 (loop bound binds) | — |

Coverage: 18 GU cells; golden binds in 9 conditions (gu01, gu03, gu05 x2,
gu09 x2, heads of gu02, gu06, gu15, gu16/gu18 outside the law); the law binds
in every if-generate one of them; cells where the law binds and golden does
not: 0 (18/18 STRICT_EQUAL).

## Law 3 — § unitPortDimBind580 (R11U580_UNITPORTDIM_OFF)

Rule (golden): in the definition view the dimension reference of a module
port or subroutine argument that names a design-level ($unit) parameter is
bound to the FIRST design parameter of that name, even when a module
parameter of the same name exists.  Site: `src/TypeEmit.cpp`, the def-view
size-form dimension ref and the range-form bound ref (`mkDimRef9`); helper
`unitParamByName580`.  Nearest existing law: § ifaceDefArrNetDimSym436 (the
same binding for an interface array net).  Source read: UhdmWriter.cpp:
3438-3447 (parent walk: first design parameter by name).

| clause of ours | golden evidence | kind |
|---|---|---|
| the name is a design parameter's | ud01 / ud05 (the same port, sized by a $unit vs a module parameter): binds / dangling; ud03 / ud06 (range form) | (B) |
| a same-named module parameter does not shadow | ud07 (module `W` and $unit `W`): golden binds the $unit one | (B) with ud05 |
| port `array_typespec`, size and range form | ud01, ud03, ud08 (2-D), ud09 (child output port): bind | covered |
| subroutine argument `io_decl`, size form | ud10: binds | covered |
| local unpacked net: not covered | ud02: golden FOLDS the local's size (no ref exists), ours too | (B) nothing to bind |
| interface array net deferred to § ifaceDefArrNetDimSym436 (`!ifcArr436`) | GX/gx03 (interface PORT dim: golden binds, ours already did) and the 436 grid | covered elsewhere |
| subroutine argument, RANGE form | UD/ud12: golden binds and keeps `W-1` as an op tree; ours folds it | (A) residue; missing: keep a $unit-parameter bound of a subroutine argument unfolded |
| unpacked module localparam (`parameter` parent) | UD/ud13: golden binds; more differs | (A) residue |

Coverage: of the 10 cells where golden binds a $unit dimension ref (ud01,
ud02-port, ud03, ud07-ud10, ud12, ud13, gx03), ours binds in 8 (7 by this
law, gx03 by the existing path); gaps ud12, ud13.  Cells where the law binds
and golden does not: 0.

## Target rows after the laws (harness run, both modes alike)

| test | before | after | first difference now (LHS golden / RHS ours) | Surelog source that decides it |
|---|---|---|---|---|
| unit_param_unpacked_port_dim | CMP_NOTEQUAL | **CMP_EQUAL** (strict equal) | — | — |
| net_whole_assign_genscope_inst | CMP_NOTEQUAL | STRICT_NOTEQUAL line(2) | `parameter Seed` of `i_def` and of `gen_h[0].i_m`: their ref_typespec actuals are swapped (golden i_def -> int_typespec 24:44, the function formal `int unsigned seed`; gen_h[0].i_m -> 11:13) | Surelog's TypespecCache sharing across instances whose param value is computed through the constant function call `get_mask(Seed)` — not decoded |
| fill_const_instance_port | CMP_NOTEQUAL | CMP_NOTEQUAL | elab `u_top.g[0]` cont_assign `q_o[b*ByteWidth +: ByteWidth]`: golden folds `ByteWidth` to a constant, ours keeps ref_obj | a fold law (pass 579's family: golden folds where we keep a reference) |
| unit_scope_param_slice | CMP_NOTEQUAL | CMP_NOTEQUAL | elab `base_ro_rw` cont_assign `RST_VAL[ZERO_BITS +: RO_BITS]`: golden keeps ref_obj(ZERO_BITS), ours folds to constant | the opposite fold: a $unit parameter read in an ELAB gen-scope cont_assign indexed select stays a reference (cf. § genIfMisevalUnitParamBind, ExprEmit.cpp) |
| iface_array_member_dyn_field | CMP_NOTEQUAL | CMP_NOTEQUAL | def `leaf` always_comb `p.arr[s].a`: hier_path element `bit_select(p.arr[s])` (ours `arr[s]`), its index ref_obj(s) unbound on our side | hier_path select naming/binding through a modport member (CompileExpression's hier_path compile + lateBinding of the index) |
| hex_literal_wildcard_digits | CMP_NOTEQUAL | CMP_NOTEQUAL | the constant `UCODE` folds to in `a inside {UCODE}`: golden ref_typespec -> int_typespec spanning the range `[dev_w-1:0]` (9:14-9:25), with the range, vpiInstance package p; ours an int_typespec spanning the whole declaration (9:3-9:44) without range | the substituted package-parameter constant carries a copy of the parameter's own typespec (implicit-type ranged param -> int_typespec of the range); grid g4 here: `localparam [3:0] U` reproduces, `logic [3:0]` and `int` do not |
| paramod_struct_default_array_fill | CMP_NOTEQUAL | CMP_NOTEQUAL | elab localparam DynDefault's ref_typespec -> the def's struct typespec dyn_t (32:11-56:16) in golden, a fresh copy (32:11-40:4) in ours whose member `p::sel_e` enum_typespec copy lacks vpiInstance package | the per-instance struct-typespec copy of a parameterized module keeps vpiInstance of package typespecs (UHDM clone_tree); repro: struct with a package-enum member in a module WITH a parameter (without one it is equal) |
| genscope_func_stream_slice_param, genscope_func_typedef_multirange | CMP_NOTEQUAL | CMP_NOTEQUAL | elab gen_scope `gen_out_non_linear` `vpiTypedef logic_typespec(matrix_col_t)`: golden lists it, ours does not (and the block's vars/function types point at fresh typespecs) | UhdmWriter::writeDataTypes (UhdmWriter.cpp:779-813) lists EVERY typedef of the gen block's DataTypeMap that has a typespec, deduplicated by object id (so `typedef A B` adds nothing); ours (ModuleEmit.cpp "gen-block typedefs", § genScopeEnumTypedef23) lists struct and enum typedefs only.  Simplest repro: `if (1) begin : g typedef logic [3:0] t_t; t_t v; ... end` |

## Residue cases kept here (tools/probe/r11u580repro/cases)

| case | law / clause | first differing object (LHS golden / RHS ours) |
|---|---|---|
| UD/ud12 | (A) of unitPortDimBind580: subroutine argument RANGE `[W-1:0]` | golden keeps `operation(-)` with `ref_obj(W)` bound to the design parameter; ours a folded constant |
| UD/ud13 | (A) of unitPortDimBind580: unpacked module localparam `Q [W]` | golden binds the dimension ref to the design parameter; ours leaves it, and the parameter's value shape differs too |
| GX/gx02_generic_iface_port | (A) of defPortLowConnRepNet580: generic interface port | def-view LowConn `ref_obj(p)` actual: golden `logic_net work@leaf.p`, ours null |
| GX/gx03_iface_port_unit_dim | evidence (interface port dim binds, already right) | differs elsewhere (interface port LowConn `x.x` typespec) |
| GX/gx01_else_nested_if | not a law of this pass | elab gen scope named `work@top.c`, golden `work@top.b.c` |

## Scan, gate and identity

Drivers: `grid.sh <workdir> <case dirs...>` (one case per dir, golden via
converge.sh; SLANG_UHDM picks the binary), `onoff.py` (each switch alone and
all three: every probe case and both suites in both modes, the law's binary
against itself with the switch set and against the pristine binary).

- Switch-off identity: 43542 rows, OFFDIFF=0 (every switch, and all three,
  give the pristine binary's bytes), TIMEOUT=0.
- Where the laws fire (DIFF=36 rows, outside the new cases of this pass):
  R11U580_DEFLCREP_OFF: uhdm2rtlil fill_const_instance_port and
  net_whole_assign_genscope_inst (both modes), surelog Tnoc (both modes;
  one port, `i_select` of tbcm_demux/tbcm_mux: golden's def-view LowConn
  binds `logic_net work@tbcm_demux.i_select`, ours now does too; the row
  stays CMP_NOTEQUAL on other objects);
  R11U580_UNITPORTDIM_OFF: uhdm2rtlil unit_param_unpacked_port_dim (both);
  R11U580_GENIFUNIT_OFF: uhdm2rtlil unit_scope_param_slice (both; the
  condition now binds, the row stays on the fold residue above).
- Predicted movers: unit_param_unpacked_port_dim -> CMP_EQUAL (both modes);
  net_whole_assign_genscope_inst -> STRICT_NOTEQUAL (both); no other row
  status; new probe cases.  Observed in the full gate: exactly these, plus the
  pass-577 movers already on the base.  regressions=0 in all five stages.
- The gate's exit was 1 only for `law_index.py --check` (citations in the
  law comments were corrected after the index was regenerated; the binary is
  byte-identical); regenerated, the check passes.
