# Pass 596 (r11u596repro): a generic interface port bound to the interface its instance connects

Implementer of pass 596 (Surelog/UHDM v1.94 matrix). Verdict: one law,
`§ genericPortBoundByConn596`, switch `R11U596_GENBOUND_OFF` (`R11U596_OFF`
drops the pass). The independent verifier of the campaign follows this pass.

## The head and the cause

Census head: golden's `interface_inst` (42 probe cases) / `module_inst` (10)
carries a `vpiDefFile` ours lacks. That field is a census artifact: the census
compares the text of the first differing block, and the `vpiDefFile` line
holds the path of the source, which differs between the cached golden and our
run. The real first difference of every one of the 52 cases is the elaborated
view of a GENERIC interface port (`module m (interface bus)`): the connected
interface instance listing its variables twice, the port's own `logic_net`,
the LowConn and the port view (named or positional), all the v1.92 forms.

Surelog v1.94 commit 1ad92b5d21 ("Bind a generic interface port to the
interface each instance connects", NetlistElaboration.cpp
`genericInterfacePortDef` and `getInterfaceInstance_(…, positional=true)`):
in the ELABORATED instance a generic port whose actual names an interface
instance of the instantiating scope (`parent->getAllSubInstances()`) is
elaborated through the typed-interface-port branch. The compile-time objects
do not move: the definition view keeps the net-backed port and the elaborated
port's `vpiTypedef` keeps the `unsupported_typespec` named by the port.
Golden proof: `module m (interface bus)` against its typed twin
`module m (intf bus)` (GB gb01 vs gb16): the two goldens' elaborated views are
the same object for object except the port's typedef actual
(unsupported_typespec(bus) vs interface_typespec(intf)); the definition views
differ (net `bus`, LowConn -> net), as on v1.92.

One change stands behind the interface and the module heads: the module cases
(r11u155 i08, v11u176 v02/v06/v08/v09, ...) are the same generic port, the
module_inst being the first differing block when the port view's owner comes
first.

## The law

`genericPortBoundByConn596(ip)` (src/ModuleEmit.cpp, beside
genericRunHead454): true when the law is on and the port's elaborated
connection is an interface `Instance` whose parent scope is the parent scope
of the instance owning the port. It is consulted only where ours asks
`isUnboundGenericIfacePort(ip)` in the ELABORATED emission, as
`isUnboundGenericIfacePort(ip) && !genericPortBoundByConn596(ip)`, so a bound
port takes the typed-port road there. Sites (all in the elaborated road):
the elaborated port net (§ genericIfacePortNameMatch's elab net), the LowConn
location faces of § genericPlainNamedView176 / GENMPLOC, § genericIfacePort
PositionalNoView (LowConn and the view skip), § modportNeedsSimplePortNo
GenericFallback215v's connection modport, § genericPortNoMp574, the
genericPort9 arm (§ genericPlainNamedView176 VARIABLES face, single listing,
LowConn re-point), the hier-path root at a generic base, the port-view anchor
(genPort9) and the doubled listing of the connected instance (dblVars9,
§ genericIfacePosConnNoDouble412). NOT the elaborated port's typedef
(golden keeps the unsupported_typespec) and nothing of the definition view.

Older laws taken over under R11U596_GENBOUND_OFF (none edited in place;
with the switch set the bytes are the base's): § genericIfacePortPositional
NoView, § genericPlainNamedView176 (LOCATION and VARIABLES faces), the GENMPLOC
face of pass 176, § genericIfacePosConnNoDouble412, the 574 generic flag and
the 215v connection-modport arm, for a BOUND port. The pairs that show the old
behaviour gone are the older cases themselves (v11u176 GV v01 named plain,
GV v06 positional, r11u412 GI gi01/gi02: golden v1.94 lists the connected
instance's variables once, writes no port net and a fresh view) against
their typed twins (GB gb16 for the plain shape).

## Clauses (also tools/probe/r11u596repro/CLAUSES)

| clause | kind | evidence |
|---|---|---|
| the actual is an interface instance declared in the instantiating scope | B | gb10_both_in_gen (bound) / gb09_inst_in_gen (iface in the enclosing scope: unbound) |
| an element of an interface array is not | B | gb01_named_plain / gb12_array_elem |
| a port of the instantiating module (pass-through) is not | B | gb17_two_levels_bound / gb11_passthrough (level 1 `v.pb` bound and reproduced; level 2 `u.bus` unbound) |
| `interface.mp p` header form | A | gb05_mpport_named, gb06_mpport_pos (golden binds; ours treats the form as a typed port everywhere, the definition view already differs) |
| hierarchical actual into a generate block `.p(g.i)` | A | gb19_hier_actual (golden binds to the generate scope itself, defName `work@top.g`) |

Connection forms that are not clauses (all bind in golden, all reproduced):
named `.bus(i)` gb01, named modport `.bus(i.mp)` gb02, positional gb03,
positional modport gb04, implicit `.bus` gb07, two instances gb13, a run of
two generic ports gb15, both in a generate-for gb18, nested own interface
gb17, program port gb14 (elaborated view reproduced; the definition view's
net order is a residue). `.*` to a generic port is an error in slang (out of
scope).

Coverage on the grid: golden binds in 15 generic cells (gb01-07 less the
wildcard, gb10, gb11 level 1, gb13, gb14, gb15, gb17, gb18, gb19); the law
reproduces 12 (abstains on gb05, gb06, gb19). In the 3 cells golden leaves
unbound (gb09, gb11 level 2, gb12) the law does not fire (bytes unchanged
against the base).

## Prediction (written before the stages ran)

Probe: 74 CONVERSION, every one an open row (no EQUAL probe row's bytes move;
the 125 probe/grid cases holding a generic port were compiled with both
binaries: 90 move, all NOT_EQUAL rows or this pass's grid). 48 of the 52
targets plus 26 other open generic-port cases:
- r10imex_repro/t2
- r10imex_repro/t4
- r11u164repro/cases/PV/a13_generic_named_mp
- r11u176repro/cases/PG/g05_generic_pos
- r11u176repro/cases/PG/g06_generic_named
- r11u176repro/cases/PG/g07_generic_mpconn
- r11u176repro/cases/PG/g10_mod_generic_pos
- r11u176repro/cases/PG/g12_mp_generic_conn_dut
- r11u176repro/cases/PG/g13_mod_generic_mpconn_named
- r11u176repro/cases/PG/g14_mod_generic_mpconn_pos
- r11u185verify/cases/GV/v03_pos_array_elem
- r11u185verify/cases/PG/p02_generic_mp_and_plain
- r11u257repro/cases/R/r04_generic_port
- r11u305repro/cases/PV/v08_generic
- r11u412repro/cases/GI/gi01
- r11u412repro/cases/GI/gi02
- r11u412repro/cases/GI/gi06
- r11u415repro/cases/FJ/fj01
- r11u415repro/cases/FJ/fj02
- r11u428repro/cases/IM/im01
- r11u428repro/cases/IM/im04
- v11u164repro/cases/PV/p10_generic_two
- v11u176repro/cases/GV/v12_generic_mp_shorthand_prog
- v11u415repro/cases/VX/vx04
- v11u452repro/cases/VW/vw02
- v11u518repro/cases/vh/generic_port

The 4 targets that stay open (see Residues): r11u173verify cx/x07,
v11u251 IN/v08, v11u466 VG/vg02, VG/vg06. New cases: 11 under
tests/probe/r11u596repro (STRICT_EQUAL).

uhdm2rtlil: lrm_generic_iface_port default + testflags CONVERSION;
generic_interface_port (`interface.mp` form) bytes move, stays not equal.
Surelog suite: OneNetModPortGeneric, GenericInterfacePort and Verilator
t_interface_param2 bytes move (CHANGE), stay not equal (OneNetModPortGeneric
and GenericInterfacePort carry the `interface.mp` / program forms); InterfaceModExp unchanged.
sv-tests: hdlconvertor std2017 p758, p761, p762, p765, p766 bytes move
(possible conversions), and the uvm-examples rows with a generic port
(uvm_use_models_bidir_get_put / _item_done, uvm_interrupts_*,
uvm_generation_seq_*, uvm_wait_for_signal, ...) may move; no EQUAL row
leaves.

## Residues

Targets that stay open (4), all the TYPED-port road's own gaps, which the
bound generic port now takes: their typed twins (`module s(bif bus)` etc.)
read the same first divergence on the base binary.
- parameterized interface through a port view: the view's parameter value /
  param_assign (golden keeps the definition's default `W = 4` in the view,
  ours the connected instance's 6 and 8; v1.94 commit e2126aefdb's ground):
  v11u466 VG/vg02, r11u173verify cx/x07 (first object: `constant` under the
  view's param_assign). 2 cases.
- type-parameter member in the view (`T [W-1:0] d` with `T = bit`): golden
  `packed_array_var` over the definition's logic, ours `bit_var`: v11u466
  VG/vg06. 1 case.
- dynamic-array typedef member in the view: golden lists the view's
  `array_var d`, ours none (`interface_inst` work@top.c.p, RHS null):
  v11u251 IN/v08. 1 case.

Grid residues (tools/probe/r11u596repro/cases/GB):
- gb05, gb06 `interface.mp bus` (abstention): first difference is the
  definition view's `logic_net (work@m.bus)` order (golden lists it first);
  ours types the form as a modport port everywhere. Also the Surelog-suite
  GenericInterfacePort / OneNetModPortGeneric and uhdm2rtlil
  generic_interface_port rows. Next cluster: `interface.mp p` under v1.94.
- gb14 program generic port: elaborated view reproduced; the definition
  view's net order (golden: `bus` first) differs as in gb05.
- gb09, gb12 (unbound, law silent): golden writes NO port view for an
  unbound generic port connected by name to an interface outside the
  instantiating scope (enclosing generate scope, array element): LowConn
  named by the port, bound to the port's net; ours writes the view
  (first object `ref_obj (work@top.u.bus)`). Pre-existing form, not moved.
- gb11 level 2 (`u.bus` connected to the parent's generic port `pb`): golden
  writes u.bus's variables into `v.pb` (twice) as § genericPlainNamedView176's
  VARIABLES face does for a same-scope instance; ours lists v.pb's own.
- gb19 `.bus(g.i)` (abstention): golden binds the port to the generate
  scope (`interface_inst work@top.g`).

## Observed (stages probe, uhdm2rtlil, surelog, svtests on the pass binary)

    probe       regressions=0 conversions=74 changes=0 only-fresh=11 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=4 changes=0

- probe: the 74 conversions are exactly the predicted list; the 11 fresh
  rows are this pass's cases (STRICT_EQUAL).
- uhdm2rtlil: lrm_generic_iface_port default + testflags, as predicted.
- surelog: OneNetModPortGeneric default + testflags CMP_NOTEQUAL -> CMP_EQUAL
  (predicted to move but stay open: its generic ports are the plain form
  plus a program port, which the law covers; a better outcome than
  predicted, not a wider predicate).
- svtests: hdlconvertor std2017 p758, p761 DIFFERENT -> EQUAL, p762, p765
  DIFFERENT -> STRICT_NOTEQUAL (predicted movers; p766 moved bytes, stays).
- Downstream stage not run (the master's landing gate).

Switch identity: with R11U596_OFF=1 and with R11U596_GENBOUND_OFF=1 the
binary writes the base's bytes on all 125 probe/grid cases holding a
generic interface port (125/125 byte-identical against the base binary).
