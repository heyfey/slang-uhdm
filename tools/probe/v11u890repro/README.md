# Pass 890, verifier (v11u890repro)

Base: the pushed head 6f4b875f5e (every pass up to 887), the implementer's
patch moved onto it by the master (`git apply -3`, no conflict marker).
Pins: slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5. Direction
everywhere: `<` / LHS / golden = Surelog v2.3; `>` / RHS = ours.

Verdict per law (details below):

| law | verdict | site | the rule written twice? |
|---|---|---|---|
| § udpParamListDelay890 | ACCEPT-WITH-FIX | `buildDelay` of `emitGates` (the UDP parameter-list arm) | no: it feeds the gate's one value writer (`mkDelayConst`, `realDelay857`, the list/min:typ:max builder of gateDelayValueAsWritten857) |
| § delayNameRef890 | ACCEPT-WITH-FIX | the lambda `delayNameRef890` in `emitGates` and `delayParamSym90` + `emitContAssigns` | two sites, two rules of golden, not one rule twice: the gate/UDP/net-declaration delay is REDUCED by Surelog, the continuous assignment's is not (below); the lookup of the name is written twice (`Scope::find` walk in the lambda, the member walk of `delayParamSym90`) |
| § unitVecSubPortClone890 | ACCEPT | the child-port arm of `emitInstance` | no: it calls the clone writer `portVectorTypedefClone` the top's port (emitTopPorts) and the package arm (importedPkgVecPortClone) call; the three arms are one rule (every elaborated port that names a typedef gets its own copy) with three homes |
| § vlogIfaceLogicNet890 | ACCEPT-WITH-FIX | `vlogUnresolvedLogicNet` and its two interface readers | no: it asks the one file-language predicate `UhdmExporter::verilogLexMode`; the fix adds the `begin_keywords` half that `r237vRootKwSv` (TypeEmit.cpp) already held |

My fixes (switches `R11V890_*`, all inside code the implementer's switches
already gate, so `R11U890_OFF=1` gives the base's bytes and `R11V890_OFF=1`
the implementer's):

| fix | switch | what broke / what was a hole | pair |
|---|---|---|---|
| § gateDelayVarValue890v | R11V890_DLYVARVALUE_OFF | BREAK: at a gate or UDP golden's delay for an `int`, `integer`, `shortint`, `longint` or `real` variable WITH an initializer is the variable's own initializer object (Surelog compiles the gate delay with `Reduce::Yes`; CompileExpression.cpp returns `var->Expr()` for int_var, integer_var, real_var, short_int_var, long_int_var); the implementer's law wrote a ref_obj there (an object golden lacks: 60 cell-views of DT/DI/DJ, newk=1) | cases/DJ buf_integer_i / buf_integer_n (the initializer), buf_int_i / buf_byte_i (the kind), buf_real_i / buf_shortreal_i (the kind) |
| § gateDelayGenScopeUnbound890v | R11V890_DLYGENSCOPE_OFF | hole: in the default view a gate in a generate block that names a signal of an ENCLOSING scope has an UNBOUND reference in golden; ours bound it (CMP_FAIL in both binaries, the patched one nearer) | cases/DI ggen_rg2 / buf_rg2 |
| § gateDelayDefNetOtherBody890v | R11V890_DLYDEFBODY_OFF | hole: the second instance of a definition lost the list delay in the default view (the definition-net lookup missed its body; golden binds every instance's operand to the definition's net) | cases/DI two_inst_two / one_inst_two |
| § gateArrayDelayRefName890v | R11V890_DLYARRNAME_OFF | hole: a name in the delay of a GATE array is named through the doubled path `<array>.<array>.<name>` in the elaborated view (golden `work@top.g.g.rg`; ours `work@top.g.rg`, a fullname golden does not write); a switch array keeps the gate's path | cases/DI garr_rg2 / gone_rg2 (array against one gate), garr3_rg2 / sarr3_rg2 (a gate array against a switch array) |
| § caDelayPortName890v | R11V890_DLYPORT_OFF | hole: an ANSI port's name at a continuous assignment's delay (`assign #d b = a;`, `input [3:0] d`): `delayParamSym90` stopped at the Port member and the base's UINT:0 constant stayed; golden writes the ref_obj of the port's net | cases/DT ca_portv / cases/DI ca_wire_d |
| § udpParamDelayAttrConn890v | R11V890_UDPATTR_OFF | BREAK: a UDP instance `u1 #(1) g ((* keep *) y, a, b)` (an attribute on any connection): golden writes NO delay; the implementer's law wrote one (newk=1, a cell already wrong on the base: pass 878's residue v11u878 Z z_udp_bind_d2_attr and BP p_b04_par1_attr) | cases/UA a1_first / a4_none; a3_inst (attribute on the instance: delay written) / a1_first |
| § vlogKwSvIfaceNet890v | R11V890_VLOGKW_OFF | BREAK: a `.v` root whose last `begin_keywords names a 1800 version is lexed as SystemVerilog; the implementer's interface arm made its `logic x;` a net (newk=2 on cases/EV kw1800_iface); the module arm of the same predicate had the same gap on the base (kw1800_mod CMP_FAIL -> STRICT_NOTEQUAL endcol) | cases/EV kw1800_iface / plain_iface, kw1800_mod / plain_mod |

## 1. Reproduction

- `rebased.bin` (the master's build of this tree) has md5 6eaa78e4445722ee0fb9194424a2cda7, the md5 of the
  implementer's `final.bin`: the exporter sources are the same.
- The implementer's cells on rebased.bin, both views (`run3.sh` of the implementer with this slot's binaries):
  the 66 cases under tests/probe/r11u890repro are STRICT_EQUAL in both views (132 of 132 cell-views); of the 148
  residue cells under tools/probe/r11u890repro only U a_svec_subport, u07_unit_typedef_subport and b_subvarport
  change bytes (toward golden, as the README says); every other residue gives the base's bytes. newk=0 everywhere.
- The 15 conversion lines (vg.sh on an intermediate binary, then the gate on the verified one, section 13): Keywords1364 d t;
  Unisim IDELAYE2, ODELAYE2, IDELAYE2_FINEDELAY, ODELAYE2_FINEDELAY d t; Verilator t_udp d; YosysTests
  issue_01360 d t; Zachjs relong/struct.sv d t: all CMP_EQUAL and strict equal.
- Item (e): no case directory exists twice (tests/probe/r11u890repro and tools/probe/r11u890repro/cases share no
  name in U, E or D); every case CLAUSES and the LAW files name exists; every tests/probe case has a LAW file and
  a source; the implementer's patch holds exactly the 287 files of the tree (the one source and the pass's two
  directories). The four variable-port cells of scratch/D/p890/vcells are in cases/VC here: three convert
  (v_reg_inport, v_reg_outalways, v_logic_outalways: STRICT_EQUAL in both views on the final binary, CMP_FAIL on
  the base), v_logic_outalways_top is equal on both; they are evidence of § unitVecSubPortClone890's type
  clause (a `reg` typedef and an output port are copied like a `logic` input) and stand in
  tests/probe/v11u890repro/cases/VC.

## 2. Item (a): the delay

### The table (cases/DT, one module `top`, the declarations only those the form names)

Codes per cell: `<base><verified>`, `=` STRICT_EQUAL, `s` STRICT_NOTEQUAL, `x` CMP_FAIL; one code when both
views agree (they do in every cell of this grid on the final binary). Forms: lit `#5`, plit `#(5)`, par `#P`,
ppar `#(P)`, lpar `#L` (localparam), spar `#SP` (specparam), rpar `#(RP)` (real parameter), iv `#iv` (integer
WITH initializer), piv `#(iv)`, rg `#rg` (reg), wn `#(wn)` (wire), rv `#rv` (real), tv `#(tv)` (time), hier
`#(top.iv)`, pexpr `#(P+1)`, vexpr `#(iv+1)`, two `#(1,2)`, twop `#(P,Q)`, twov `#(iv,wn)`, mtm `#(1:2:3)`, mtmv
`#(iv:2:3)`, real `#1.5`, preal `#(0.1)`, macro `` #`DL ``, portv `#d` (an input port). Positions: ca
`assign`, cagen the same in `if (1) begin : g`, cafor in a generate-for of 3, nd `wire #.. w = a`, and
`and`, buf `buf`, bufif `bufif1`, nmos (a switch), garr a gate array `not g[1:0]`, ggen a gate in a generate
block, udp `u1 #.. g (..)`, proc `initial begin #.. r = a; end`, intra `r = #.. a`.

| form | and | buf | bufif | ca | cafor | cagen | garr | ggen | intra | nd | nmos | proc | udp |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| hier | xx | xx | xx | xx | xx | xx | xx | xx | == | xx | xx | == | xx |
| iv | x= | x= | x= | x= | xx | xx | x= | x= | == | ss | x= | == | x= |
| lit | == | == | == | == | xx | xx | == | == | == | == | == | == | == |
| lpar | xx | xx | xx | == | xx | xx | xx | xx | == | xx | xx | == | xx |
| macro | == | == | == | xx | xx | xx | == | == | == | xx | == | == | == |
| mtm | == | == | == | == | xx | xx | == | == | == | == | == | == | x= |
| mtmv | x= | x= | x= | xx | xx | xx | x= | x= | == | ss | x= | == | x= |
| par | xx | xx | xx | == | xx | xx | xx | xx | == | xx | xx | == | xx |
| pexpr | xx | xx | xx | xx | xx | xx | xx | xx | == | xx | xx | == | xx |
| piv | x= | x= | x= | x= | xx | xx | x= | x= | == | ss | x= | == | x= |
| plit | == | == | == | == | xx | xx | == | == | == | == | == | == | x= |
| portv | x= | x= | x= | x= | xx | xx | x= | x= | == | xx | x= | == | x= |
| ppar | xx | xx | xx | == | xx | xx | xx | xx | == | xx | xx | == | xx |
| preal | == | == | == | == | xx | xx | == | == | == | == | == | == | x= |
| real | == | == | == | == | xx | xx | == | == | == | == | == | == | == |
| rg | x= | x= | x= | x= | xx | xx | x= | x= | == | xx | x= | == | x= |
| rpar | xx | xx | xx | == | xx | xx | xx | xx | == | xx | xx | == | xx |
| rv | x= | x= | x= | x= | xx | xx | x= | x= | == | xx | x= | == | x= |
| spar | xx | xx | xx | == | xx | xx | xx | xx | == | xx | xx | == | xx |
| tv | x= | x= | x= | x= | xx | xx | x= | x= | == | xx | x= | == | x= |
| two | == | == | == | == | xx | xx | == | == | - | == | == | - | x= |
| twop | xx | xx | xx | xx | xx | xx | xx | xx | - | xx | xx | - | xx |
| twov | x= | x= | x= | xx | xx | xx | x= | x= | - | xx | x= | - | x= |
| vexpr | xx | xx | xx | xx | xx | xx | xx | xx | == | xx | xx | == | xx |
| wn | x= | x= | x= | x= | xx | xx | x= | x= | == | xx | x= | == | x= |

Cell-views wrong on the base that read STRICT_EQUAL: DT 80 with the implementer's binary, 148 with the
verified one; DI 94 / 184; DJ 105 / 143. The implementer's binary wrote an object key neither golden nor the
base has in 56 (DT), 80 (DI) and 30 (DJ) cell-views (the valued variables: § gateDelayVarValue890v) and 2 of
cases/EV (§ vlogKwSvIfaceNet890v); the verified binary in none (newk=0 in every cell-view of every grid). No
cell-view equal on the base reads otherwise on either binary.

### Golden's rule, one statement

A delay is the expression as written; at a gate, a UDP instance and a net declaration Surelog compiles it with
reduction (NetlistElaboration.cpp `compileExpression(..., Reduce::Yes)`), at a continuous assignment and in a
procedural or intra-assignment delay without: a parameter therefore folds to a constant of size 32 at the name
(gate, UDP, net declaration) or stays its ref_obj (continuous assignment), an int / integer / shortint /
longint / real variable with an initializer folds to that initializer object (gate, UDP, net declaration;
cases/DJ, DI nd_iv of the DT grid), and every other name is a ref_obj, named `<scope>.<name>` at a continuous
assignment and a net declaration and, at a gate, unnamed in the default view and `<gate>.<name>` in the
elaborated one (`<array>.<array>.<name>` in a gate array), bound to the definition's net in the default view
except a gate's lone value (the instance's object) and a gate in a generate block naming an outer signal
(unbound).

So the two sites of § delayNameRef890 are two callers of two rules of golden (reduced / not reduced), not one
rule with two bindings; they cannot be one function today because (1) the reduction differs (a parameter is a
constant at the gate and a reference at the assignment), (2) the name's fullname prefix differs (the scope at
the assignment, the gate in the elaborated gate view, none in the default gate view), (3) the assignment's
writer (`emitAssignDelay`) is also the net declaration's and is called there with no scope. What could be one
function is the LOOKUP of the name: the lambda walks `Scope::find` up to the instance body, `delayParamSym90`
walks the holder's own members (it missed a port, § caDelayPortName890v); merging them is left to the pass
that writes the net declaration's reduced delay (a residue below), which needs both.

### The five abstentions of § delayNameRef890

| abstention | golden | verdict |
|---|---|---|
| a parameter name at a gate or UDP (gate_par, gate_ppar; DT and/buf/bufif/nmos/garr/ggen/udp x par, ppar, lpar, spar, rpar) | a constant of size 32 at the name: the reduction | golden's boundary for the REFERENCE (a parameter does not become a ref_obj) and a hole of ours for the value: ours writes no delay; named residue (the reduced value writer) |
| a name inside an expression (gate_vexpr, ca_vexpr; DT pexpr, vexpr) | at a gate: the reduced constant; at an assignment: the operation over ref_obj operands | hole of ours (the operation writer of `emitAssignDelay` writes the text as a constant); named residue |
| a net declaration's delay (nd_ivar; DT nd x rg, wn, rv, tv, par, ...) | reduced like a gate, a name that does not reduce a ref_obj named like the assignment's (DT nd_rg: `work@top.rg`, parent the net's cont_assign, bound in the elaborated view) | hole of ours: `emitAssignDelay` is called without a scope for the net declaration, so no lookup answers; named residue (DT nd_*) |
| a name operand of a continuous assignment's list (ca_twovar; DT ca_twov, ca_mtmv) | the list operation over min:typ:max operations over ref_obj operands | hole of ours (the list arm of `emitAssignDelay` asks no lookup); named residue |
| an assignment in a generate block (gen_ca_pivar; DT cagen_*, cafor_*) | the delay as at module scope, named through the block (`work@top.g.rg`) | hole of ours, and wider than the pass: ours writes NO delay for a continuous assignment in a generate block in any form, a literal included (DT cagen_lit, cafor_lit CMP_FAIL on the base); named residue |

None of the five is a position golden treats as a boundary of the reference rule except the parameter; each is
a writer of ours that the rule does not reach yet.

## 3. § udpParamListDelay890: which instances reach the arm (cases/UR, exit status 0 everywhere unless named)

`buildDelay` runs only for a `PrimitiveInstanceSymbol`, i.e. for a name slang resolved as a UDP; an instance
whose definition slang cannot find is an `UninstantiatedDefSymbol` and never reaches `emitGates`.

| cell | base | verified | bytes |
|---|---|---|---|
| undef_mod `undefmod #(5) u (b, a)`, undef_mod2 `#(5, 2)`, undef_mod_v (`.v`) | EQUAL | EQUAL | base's bytes: the override stays an override |
| mod_override `sub #(5) u`, mod_override2 `#(5, 3)` | EQUAL | EQUAL | base's bytes |
| udp_before, udp_after (the UDP declared before / after its use), udp_gen (generate-for of 3), udp_sub2 (in a child, two instances), udp_noname, udp_seq (a sequential UDP), udp_real `#(1.5)`, udp_mtm2 `#(1:2:3, 4:5:6)` | CMP_FAIL | EQUAL | |
| udp_kw (`begin_keywords "1364-2001-noconfig"`), udp_kw2 (`"1800-2017"`), udp_v (`.v`), udp_kw_v | CMP_FAIL | EQUAL | the law does not depend on the keyword region |
| udp_two_inst `u1 #(5) g1 (..), g2 (..)` | CMP_FAIL | CMP_FAIL | the delay is right on both; the second instance's terminals differ (another mechanism, on the base too) |
| udp_based `#(4'd5)`, udp_unsized `#('h5)` | CMP_FAIL | CMP_FAIL | base's bytes: golden writes the based constant (`4'd5`, size 4, DEC:5); the value writer reads decimal literals only (gateDelayValueAsWritten857's `delayNum`); residue |
| udp_arr `u1 #(5) g[1:0] (..)` | CMP_FAIL | CMP_FAIL | both binaries exit 4 ("unsupported constructs: gate primitive u1"): a UDP array is not written at all; not this pass |
| udp_empty `u1 #() g (..)` | no database | no database | slang rejects it (exit 3) on both |
| a UDP in another file of the command line, a UDP with a library module's name | not measured: the cell runner reads one file; the arm is reached by slang's resolution alone, so the file does not enter the predicate |
| UA a1_first, a2_second (an attribute on a connection) | CMP_FAIL | CMP_FAIL | golden writes no delay: § udpParamDelayAttrConn890v makes the law abstain (base's bytes) |

## 4. § unitVecSubPortClone890: the typedef table (cases/UT)

Homes: `$unit`, a package imported by wildcard, by name, `p::w_t`. Types: vec `logic [3:0]`, svec `logic signed
[3:0]`, reg `reg [3:0]`, bvec `bit [3:0]`, int, p2d `logic [1:0][3:0]`, enum, pstr (packed struct), bit1
`logic`, alias (an alias of an alias). Uses: sub_ansi, sub_out (output), sub_nonansi, sub_var (`output var`),
sub_twoinst, sub_twolevel, sub_gen (instance in a generate-for), sub_body (a net, not a port), top_only. Both
views read alike in every cell.

Rows `<type>_<use>`, columns the home; codes as in section 2 (`s` STRICT_NOTEQUAL on both, the base's own
strict residue).

| form | pkgname | pkgqual | pkgwild | unit |
|---|---|---|---|---|
| alias_sub_ansi | xx | ss | xx | xx |
| alias_sub_body | ss | ss | ss | == |
| alias_sub_gen | xx | ss | xx | xx |
| alias_sub_nonansi | xx | ss | xx | xx |
| alias_sub_out | xx | ss | xx | xx |
| alias_sub_twoinst | xx | ss | xx | xx |
| alias_sub_twolevel | xx | ss | xx | xx |
| alias_sub_var | ss | ss | ss | == |
| alias_top_only | xx | ss | xx | xx |
| bit1_sub_ansi | == | == | == | x= |
| bit1_sub_body | == | == | == | == |
| bit1_sub_gen | xx | == | xx | x= |
| bit1_sub_nonansi | == | == | == | x= |
| bit1_sub_out | xx | == | xx | x= |
| bit1_sub_twoinst | == | == | == | x= |
| bit1_sub_twolevel | == | == | == | x= |
| bit1_sub_var | == | == | == | x= |
| bit1_top_only | == | == | == | == |
| bvec_sub_ansi | xx | == | xx | xx |
| bvec_sub_body | == | == | == | == |
| bvec_sub_gen | xx | == | xx | xx |
| bvec_sub_nonansi | xx | == | xx | xx |
| bvec_sub_out | xx | == | xx | xx |
| bvec_sub_twoinst | xx | == | xx | xx |
| bvec_sub_twolevel | xx | == | xx | xx |
| bvec_sub_var | xx | == | xx | xx |
| bvec_top_only | xx | == | xx | xx |
| enum_sub_ansi | == | == | == | == |
| enum_sub_body | == | == | == | == |
| enum_sub_gen | xx | == | xx | == |
| enum_sub_nonansi | == | == | == | == |
| enum_sub_out | == | == | == | == |
| enum_sub_twoinst | == | == | == | == |
| enum_sub_twolevel | == | == | == | == |
| enum_sub_var | == | == | == | == |
| enum_top_only | == | == | == | == |
| int_sub_ansi | xx | == | xx | xx |
| int_sub_body | == | ss | == | == |
| int_sub_gen | xx | == | xx | xx |
| int_sub_nonansi | xx | == | xx | xx |
| int_sub_out | xx | == | xx | xx |
| int_sub_twoinst | xx | == | xx | xx |
| int_sub_twolevel | xx | == | xx | xx |
| int_sub_var | xx | == | xx | xx |
| int_top_only | xx | == | xx | xx |
| p2d_sub_ansi | == | == | == | x= |
| p2d_sub_body | == | == | == | == |
| p2d_sub_gen | xx | == | xx | x= |
| p2d_sub_nonansi | == | == | == | x= |
| p2d_sub_out | == | == | == | x= |
| p2d_sub_twoinst | == | == | == | x= |
| p2d_sub_twolevel | == | == | == | x= |
| p2d_sub_var | == | == | == | xx |
| p2d_top_only | == | == | == | == |
| pstr_sub_ansi | == | == | == | == |
| pstr_sub_body | == | == | == | == |
| pstr_sub_gen | xx | == | xx | == |
| pstr_sub_nonansi | == | == | == | == |
| pstr_sub_out | == | == | == | == |
| pstr_sub_twoinst | == | == | == | == |
| pstr_sub_twolevel | == | == | == | == |
| pstr_sub_var | == | == | == | == |
| pstr_top_only | == | == | == | == |
| reg_sub_ansi | == | xx | == | x= |
| reg_sub_body | == | xx | == | ss |
| reg_sub_gen | xx | xx | xx | x= |
| reg_sub_nonansi | == | xx | == | x= |
| reg_sub_out | == | xx | == | x= |
| reg_sub_twoinst | == | xx | == | x= |
| reg_sub_twolevel | == | xx | == | x= |
| reg_sub_var | == | == | == | xx |
| reg_top_only | == | xx | == | == |
| svec_sub_ansi | xx | == | xx | xx |
| svec_sub_body | == | == | == | == |
| svec_sub_gen | xx | == | xx | xx |
| svec_sub_nonansi | xx | == | xx | xx |
| svec_sub_out | xx | == | xx | xx |
| svec_sub_twoinst | xx | == | xx | xx |
| svec_sub_twolevel | xx | == | xx | xx |
| svec_sub_var | == | == | == | xx |
| svec_top_only | xx | == | xx | xx |
| vec_sub_ansi | == | == | == | x= |
| vec_sub_body | == | == | == | == |
| vec_sub_gen | xx | == | xx | x= |
| vec_sub_nonansi | == | == | == | x= |
| vec_sub_out | == | == | == | x= |
| vec_sub_twoinst | == | == | == | x= |
| vec_sub_twolevel | == | == | == | x= |
| vec_sub_var | == | == | == | xx |
| vec_top_only | == | == | == | == |

Golden's rule, one statement: every elaborated port that names a typedef (the top's or a child's, ANSI or
non-ANSI, input or output, at every level and iteration) gets its own aliased copy of the typedef with its own
range, whatever the typedef's home; an enum or a struct gets none. The law makes the child arm of `$unit` do
what the top arm and the package arm already did. Its type boundaries are the clone writer's, shared by all
three arms and all homes: `bit` and `int` typedefs and an alias of an alias are declined at every port and
every home (top_only fails the same way: a hole of `portVectorTypedefClone`, not a clause of this law), and a
signed typedef keeps the vpiSigned on the port's net (svec). So "vector" in the law's name is the clone
writer's domain, not a clause: the law fires for a scalar `logic` typedef and a `reg` typedef too (bit1, reg
convert). The `output var` port (sub_var) moves toward golden and stays open (one copy of two).

The three open rows, first difference on my binary, and whether it is the same rule at another kind:
- Verilator t_typedef_signed d: the vpiSigned on the elaborated port net of a signed typedef (the svec column),
  and the listing `rc_t`'s parent (golden the design, ours the net): the clone writer's signedness, not the
  home.
- Verilator t_typedef_port d: TestNonAnsi's MODULE-LOCAL typedef `three_t` at its non-ANSI ports (golden two
  bare copies `three_t` 83:12, ours one bound to the net `in`) and the parent module's `three_t outna` body
  net: the same rule at another HOME (a module-local typedef); the `$unit` `threeansi_t` is now right (below).
- Verilator t_package d: an `int` typedef of `$unit` read in a submodule's variable (`int_typespec
  'unit_type_t' ^int_var 'vdu'` golden only) and the import_typespec parents: the int kind the clone writer
  declines, at a variable, plus another mechanism.

## 5. § vlogIfaceLogicNet890 and the file's language

The predicate is ONE function, `UhdmExporter::verilogLexMode` (UhdmExporter.cpp: not `--sverilog`, the root
of the include chain, its extension not exactly `.sv`), asked by `vlogUnresolvedLogicNet` (the module law and
this pass's interface arm), StmtEmit.cpp 4410, ModuleEmit.cpp (a `logic` net's span), and five sites of
TypeEmit.cpp (the Verilog-mode laws of 237 and 857). Two other texts decide by the file's language:
`rootOf844` in uhdm_main.cpp (verilogKeywordSet844: the same root walk and the same extension test, for the
keyword set of the re-parse) and `r237vRootKwSv` in TypeEmit.cpp (the `begin_keywords` override: a root whose
last directive is a 1800 version lexes SystemVerilog). They agree on `.v`, `.vh`, `.V` (Verilog), `.sv`
(SystemVerilog), an included file (its root's mode, the reverse included the same way), `-sverilog` (every
harness mode passes it as `--sverilog` when the test's command line has it: scripts/verify_golden.py; the
issue_01360 row has none and converts in both modes) and `-sv <file>` (no effect, measured by pass 844);
they did NOT agree on a `begin_keywords "1800-..."` region in a `.v` file: `vlogUnresolvedLogicNet` ignored
it. Golden EV kw1800_iface / plain_iface and kw1800_mod / plain_mod: under the directive `logic` is the
keyword (an ordinary variable). § vlogKwSvIfaceNet890v makes the predicate ask `r237vRootKwSv` too (the
function is now shared, no copy), for the interface arm and the module arm.

Cells cases/EV (`.v` with its `.sv` twin): an interface with two instances, in a child, in a generate-for,
with an assignment to `x`, a port, a non-ANSI port, a modport, read hierarchically: `.v` CMP_FAIL -> EQUAL,
`.sv` EQUAL on both. `logic x [2]` (an unpacked dimension): CMP_FAIL on both, nearer on the verified binary
(golden an array_net: residue). `reg x;`: CMP_FAIL in both languages (another mechanism). `logic signed x`
in a `.v` file: Surelog rejects it.

The row the pass left, YosysTests issue_00987 (d t): `var` is a type NAME in a Verilog-lexed file: the same
predicate, another consequence. Minimal pair: tools/probe/r11u890repro/cases/E e20_var_outport_v /
e20_var_outport_sv (`module m(output var a)`): golden's `.v` writes the port's vpiTypedef as an
`unsupported_typespec 'var'` at the word `var` (1:20) and the signal without a typespec; ours a logic_typespec
at the name (keys: `< unsupported_typespec 'var' 1:20` twice, `> logic_typespec '' 1:24` three times, `>
ref_typespec ^logic_var 'a'`). The next pass writes it where `verilogLexMode` is true and the declared type
is the keyword `var` alone.

## 6. Item (b): the rows

Keys are the object keys (kind, name, line:col, parent) golden has and ours lacks / ours has and golden lacks,
on the verified binary (vg.sh, golden cache hits).

| row | first difference (golden / ours) | keys | mechanism |
|---|---|---|---|
| Unisim DCM_SP d t | `clkin_period` an array_net in golden, an array_var in ours; the constants of its case items parented differently | 29 / 31 | a `time` array with an initializer (pass 888's ground), not a delay |
| Verilator t_typedef_signed d | the elaborated port net of a signed `$unit` typedef: golden no vpiSigned, ours vpiSigned:1; the listing of `rc_t` parented at the design in golden, at the net in ours | 4 / 4 | the clone writer's signedness (UT svec) |
| Verilator t_typedef_port d | TestNonAnsi's module-local `three_t` at its non-ANSI ports: golden two bare copies at 83:12, ours one parented at the net `in`; ours an extra `three_t` 14:12 at `outna` | 8 / 15 | the copy rule at another home (module-local typedef); the `$unit` `threeansi_t` is right now (counts below) |
| Verilator t_package d | `int_typespec 'unit_type_t' ^int_var 'vdu'` golden only; import_typespec parents | 6 / 10 | the int kind the clone writer declines, at a variable |
| YosysTests issue_00987 d t | `unsupported_typespec 'var'` 1:20 golden only, a logic_typespec at the name in ours | 2 / 4 | `var` as a type name in a Verilog-lexed file (section 5) |
| Verilator t_lint_implicit_port d | the implicit net `implicit_also`'s place in the module's net list (child order) | 0 / 0 | implicit net order, not this pass |
| uhdm2rtlil issue_3618 (as the implementer left it) | a func_call's ref_typespec | - | not this pass |

t_typedef_port `threeansi_t` (the `$unit` typedef at TopAnsi's ports), golden / base / verified: logic_typespec
with no parent 4 / 2 / 4; `^logic_net 'out'` 0 / 1 / 1; `^logic_net 'outa'` 0 / 1 / 1; `^design` 1 / 0 / 0;
range 5 / 4 / 6; ref_typespec 4 / 3 / 5. The pass adds the two bare copies golden has; the objects golden
lacks are the base's.

## 7. Attack grids (held-out, built from the construct's axes)

Generators under tools/probe/v11u890repro/bin (gen_dt.py, gen_di.py, gen_dj.py, gen_ur.py, gen_ut.py,
gen_ev.py); the cells under cases/<grid> here (equal and moved: tests/probe/v11u890repro/cases/<grid>, with a
LAW file naming the law the trace shows firing). Counts are cell-views (both views) on the verified binary;
"conv" wrong on the base and STRICT_EQUAL now, "same" the base's bytes, "nearer" moved and still wrong.

| grid | cells | axes | conv | same | nearer | equal on the base and wrong now | newk |
|---|---|---|---|---|---|---|---|
| DT | 319 | the delay's form x its position (section 2) | 148 | 488 (212 equal) | 2 | 0 | 0 |
| DI | 109 | the name's kind, the gate's place (generate, array, instance list, second instance, child), a port, a local name | 184 | 34 | 0 | 0 | 0 |
| DJ | 76 | the variable's type x an initializer, at a buf and in a list | 143 | 4 | 5 | 0 | 0 |
| UR | 22 | which instances reach the UDP arm (section 3) | 24 | 16 (10 equal) | 2 | 0 | 0 |
| UA | 6 | an attribute on a connection, on the instance, none | 4 | 8 | 0 | 0 | 0 |
| EV | 32 | an interface's `logic` in `.v` and `.sv` x its use; begin_keywords | 16 | 38 (32 equal) | 4 | 0 | 0 |
| UT | 360 | the typedef's home x its type x its use (section 4) | 50 | 650 (408 equal) | 20 | 0 | 0 |
| VC | 4 | the implementer's variable-port cells | 6 | 2 | 0 | 0 | 0 |

The two DT "nearer" cell-views are udp_twop (bytes differ by the ids of unreached objects only; golden folds
the parameters). DJ's five: the `time` variable with an initializer at a gate array and in generate cells
(pass 888's ground) and garr_gen's terminals (another mechanism). UR: udp_two_inst. EV: iface_uarr (both
views) and kw1800_mod (CMP_FAIL to STRICT_NOTEQUAL endcol).

## 8. Neighbours (item d)

Every case under tests/probe and tools/probe whose source has a gate or UDP delay, a continuous assignment
delay, an interface or a `$unit` typedef (4086 cells), base against the verified binary, both views, PJOBS=2:
8142 cell-views SAME, 30 DIFF (15 cells, all under tools/probe). Against golden: converted to STRICT_EQUAL in
both views: v11u857 D d05, d06; r11u90 vy11; v11u873 P pp11_typedef_vec; v11u878 UPG pg_f16_par1, f17_par2,
f22_mintypmax and UPM pm_f16_par1, f17_par2, f22_mintypmax. Nearer: r11u90 w16_dlyvar (golden-only keys 50
to 66 -> the implementer's ref_obj for `#dv` where golden has the folded constant, now the constant),
v11u878 BP p_b05_par1 and Z z_udp_bind_d2_plain (9 against 15 keys). The two cells that broke on the
implementer's binary (v11u878 BP p_b04_par1_attr, Z z_udp_bind_d2_attr: an object golden lacks) give the
base's bytes on the verified binary (§ udpParamDelayAttrConn890v). pg_f23_range and pm_f23_range: exit 4 on
both binaries.

## 9. Switch-off identity

Over 1157 cells (the implementer's 66 + 148 and all of mine), both views:
- `R11U890_OFF=1 R11V890_OFF=1` against the base binary (6f4b875f5e): every cell-view SAME except the cells
  neither binary writes (slang rejects: UR udp_empty, EV kw1364_iface, kw1364_iface_sv). `R11U890_OFF=1`
  alone also moves EV kw1800_mod (§ vlogKwSvIfaceNet890v stands in the base's module arm too).
- `R11V890_OFF=1` against the implementer's binary (md5 6eaa78e4...): SAME everywhere but the same three.
- Each switch off alone reaches its pair's first case (DIFF against the verified bytes; the view-specific
  fixes in their view only): DLYVARVALUE, DLYPORT, UDPATTR, VLOGKW in both views, DLYGENSCOPE and DLYDEFBODY
  in the default view, DLYARRNAME in the elaborated view; the four switches of the implementer in both.

## 10. Residues, ranked by rows

| residue | rows | first difference (golden / ours) | cases |
|---|---|---|---|
| a module-local typedef at a non-ANSI port (the copy rule at another home) | t_typedef_port d | golden two bare copies `three_t` 83:12; ours one, parented at the net | (row) |
| the vpiSigned on the port net of a signed typedef | t_typedef_signed d | golden none, ours vpiSigned:1 | tools/probe/r11u890repro/cases/U a_svec_subport; UT *_svec_* |
| an `int` typedef of `$unit` in a submodule's variable; `bit`/`int` typedefs at any port (the clone writer) | t_package d | `int_typespec 'unit_type_t' ^int_var 'vdu'` golden only | UT *_int_*, *_bvec_* |
| `var` as a type name in a `.v` file | issue_00987 d t | `unsupported_typespec 'var'` 1:20 golden only | tools/probe/r11u890repro/cases/E e20_var_outport_v |
| a `time` array with an initializer (pass 888's ground) | DCM_SP d t | `clkin_period` array_net golden, array_var ours | (row) |
| the reduced value of a parameter or an expression at a gate / UDP / net declaration | none known | golden a constant of size 32 at the name (`#P`), the folded value of `#(P+1)`; ours no delay | DT *_par, *_ppar, *_lpar, *_spar, *_rpar, *_pexpr, *_vexpr, nd_* |
| a valued variable whose initializer ours keeps as an operation | none known | golden a fresh constant (value 2) at the name for `integer iv = 1 + 1`; ours no delay (the fix abstains) | DI *_ivx |
| a name in a net declaration's delay | none known | golden a ref_obj named like the assignment's (`work@top.rg`); ours a constant UINT:0 | DT nd_rg, nd_wn, nd_rv, nd_tv |
| a name operand of a continuous assignment's list | none known | golden op 37 over op 38 over ref_obj; ours constants | DT ca_twov, ca_mtmv |
| every delay of a continuous assignment in a generate block | none known | golden the delay, named through the block; ours none (a literal included) | DT cagen_*, cafor_* |
| a name declared in the gate's own generate block | none known | golden a ref_obj bound to the block's net; ours no delay | DI gen_local, gen_shadow |
| a based or unsized literal in a UDP's `#(...)` | none known | golden `4'd5` size 4 DEC:5; ours no delay | UR udp_based, udp_unsized |
| a UDP instance array | none known | slang-uhdm exits 4 "unsupported constructs" (both binaries) | DJ udp_arr_rg, UR udp_arr |
| a macro as a continuous assignment's delay | none known | base already CMP_FAIL | DT ca_macro, nd_macro |
| a hierarchical name as a delay | none known | golden a hier_path | DT *_hier |
| the terminals of the second instance of a UDP instance list | none known | another mechanism | UR udp_two_inst |
| an unpacked `logic x [2]` in a `.v` interface | none known | golden an array_net | EV iface_uarr |
| an `output var` port of a `$unit` typedef | none known | one copy of two | UT unit_*_sub_var, tools/probe/r11u890repro/cases/U b_subvarport |

## 11. Surelog bugs

None confirmed or found. Surelog rejects `#(1,2,3)` on a UDP (the implementer's note; IEEE 1800-2017 29.9 gives a
UDP instance a delay2) and `logic signed x` in a `.v` file (Verilog-mode lexer: `logic` is a type name there),
both as the LRM and its Verilog mode require.

## 12. Prediction of the gate's movers (written before the gate)

- probe: regressions=0; the implementer's 66 cases and my new cases under tests/probe/v11u890repro fresh and
  EQUAL; no earlier probe case moves (the neighbour run, section 8, moved only tools/probe cells).
- evidence census: the 4 known deaths inside pinned slang, no new one (every cell of mine exits 0 on both
  binaries, the UDP array cells exit 4 "unsupported" on both).
- surelog: regressions=0; the 15 conversion lines of the implementer (Keywords1364 d t; IDELAYE2, ODELAYE2,
  IDELAYE2_FINEDELAY, ODELAYE2_FINEDELAY d t; t_udp d; issue_01360 d t; relong/struct.sv d t), nothing else.
  Open rows whose bytes may move: DCM_SP d t, t_typedef_port d, t_typedef_signed d (the implementer's), and
  any open row with a gate delay naming an int/integer/real variable with an initializer, a gate in a generate
  block or a gate array naming a signal, or a continuous assignment whose delay names an ANSI port.
- uhdm2rtlil: regressions=0, no conversion; sv-tests: regressions=0, no conversion.

## 13. The gate and the content scan

`SLANG_UHDM=verified.bin tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through heavy.sh, the
binary frozen with the md5 of this tree's build (1920540f450c510b2785b5d8e7889ce8); exit status 0.

- probe: EQUAL=76180 NOT_EQUAL=323 SLANG_FAIL=1 STRICT_NOTEQUAL=1992 (of 78496); `regressions=0 conversions=0
  changes=0 only-fresh=353 only-committed=0`: the 353 fresh cases (the implementer's 66, my 287) all EQUAL.
- evidence census: runs=153034 deaths=4, all four KNOWN (pinned slang's std::get, r11u853 tu03_packed_fn and
  v11u511 cq04_param in both views); 0 deaths the base does not have.
- surelog: `regressions=0 conversions=15 changes=0`: exactly the 15 predicted lines (Keywords1364 d t;
  IDELAYE2, IDELAYE2_FINEDELAY, ODELAYE2, ODELAYE2_FINEDELAY d t; t_udp d; issue_01360 d t; relong/struct.sv
  d t).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`. sv-tests: `regressions=0 conversions=0 changes=0`
  (EQUAL=1961 of 2346).

The movers match the prediction (section 12) row for row.

Content scan against the control base887 (`scripts/content_scan.sh`, 2 jobs, strict comparator of the
campaign): 78159 STRICT_EQUAL, 353 ONLY_SWEEP (the fresh probe cases), 2 RAW_STRICT_EQUAL (probe
r11u123canon arms t07_nested_struct_dag16, sv-tests tnoc: bytes only, the raw walk's shared objects), 19
NOT_EQUAL: the 15 conversions and four open rows, each read against golden (object keys only golden / only
ours, base -> verified, keys neither golden nor the base has):

| row | base | verified | new keys |
|---|---|---|---|
| Unisim DCM_SP d | 67 | 60 | 0 |
| Unisim DCM_SP t | 67 | 60 | 0 |
| Verilator t_typedef_signed d | 13 | 8 | 0 |
| Verilator t_typedef_port d | 25 | 23 | 0 |

No other row's bytes moved.

## Landing check (master, land-change 1a)

Four held-out cells (`landing/z01` to `z04`, written before the pass
was read), the landing binary against the binary of the head, both
views, keys of reached objects only one side has (golden only + ours
only):

| cell | content | before | after |
|---|---|---|---|
| z01 | typedefs of the compilation unit and of a package at ports, nets and parameters of submodules | 46 + 10 | 16 + 10 |
| z02 | delays of continuous assignments and net declarations in several written forms | same bytes | same bytes |
| z03 | delays of gate and UDP instances | 12 + 0 | 11 + 0 |
| z04 | implicit nets in port actuals, calls with typed returns | same bytes | same bytes |

No cell is further from golden and none reads a key neither golden
nor the head has. z02 does not move: its delays are the forms the
README names as residues (a net declaration's delay, a parameter's
name, a list at a continuous assignment).

Deaths: the landing binary on the 1143 sources of the pass's four
directories in both views: 0 deaths (6 runs exit 4, the three UDP
instance arrays slang-uhdm does not export, 2 runs exit 3, the source
slang rejects).

The held-out cells of the earlier passes (376 in the default view,
374 in the elaborated one): same bytes as the head on every cell but
one, `v11u885repro/landing/z04` (typedefs of the compilation unit),
nearer to golden in both views (17 + 6 keys before, 12 + 6 after).
The two cells on which Surelog dies in the elaborated view
(`v11u771repro/landing/z02`, `v11u793repro/landing/z03`) give the
same bytes on both binaries.

The pass's own cells with a `dut.sv` (1088 a view): the 337 gated
cases read STRICT_EQUAL after (9 before); of the 751 evidence cells
396 read equal in the default view and 397 in the elaborated one
(394 before); 575 cell views are nearer to golden and none is
further. 23 cell views read a new key whose only difference from
golden's key is the parent (29 keys), which is not part of equal.

### The landing gate

The landing binary, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=353 only-committed=0
    evidence    runs=154240 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The rows are the ones the verifier's gate read: Keywords1364, Unisim
IDELAYE2.v, ODELAYE2.v, IDELAYE2_FINEDELAY.v and ODELAYE2_FINEDELAY.v,
YosysTests regression/issue_01360/top.v and Zachjs relong/struct.sv in
both modes and Verilator t_udp.v in the default mode (15 lines), and
the 353 fresh probe cases, all EQUAL. Content scan against the control
sweep of the head: the 372 moved databases are the ones the verifier's
scan names (the 353 cases, the 15 lines, and Unisim DCM_SP.v in both
modes, Verilator t_typedef_signed.v and t_typedef_port.v, open and
nearer to golden), and none else.
