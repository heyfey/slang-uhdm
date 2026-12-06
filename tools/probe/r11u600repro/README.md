# Pass 600 (r11u600repro): interface port views after pass 596

Implementer of pass 600 (Surelog/UHDM v1.94 matrix). Three shapes, three
laws, each its own switch (`R11U600_OFF` drops the pass). The independent
verifier of the campaign follows this pass.

Direction in every diff: LHS / `-` golden (Surelog), RHS / `+` ours.

## Shape 1: a header port named by several modports of one port view

`§ pvHdrPortNetOncePerView600`, switch `R11U600_PVHDRONCE_OFF`
(src/ModuleEmit.cpp, emitInterfaceInstance, the port-view modport loop).

What golden writes: in a port view (typed `bus p`, generic `interface p`,
generic connected through a modport `.p(i.m)`: every view that lists more
than one modport), a HEADER port of the interface (`interface bus(input
logic clk)`) that several modports name has ONE net in that view. The first
modport of the listing (the view's modport order, sorted by name, not the
source order: ms05) mints it, parented at its io_decl (full name
`<view>.<modport>.clk.clk`); every later modport's io_decl names the same
object, and the view's port `clk` Low_conn binds it. Ours minted a fresh net
per modport (`work@top.u.p.s.clk.clk` with children under the second
modport; sv-tests hdlconvertor p762 / p765 `work@top.mem.a.slave.clk.clk`,
the extra object of their STRICT_NOTEQUAL). Surelog v1.94
NetlistElaboration.cpp:2040-2060 (elab_interface_): `bind_net_(interf_instance,
sigName)` returns the one net of the signal and `setParentNoOverride(net, io)`
parents it at the first io_decl only. Not a v1.94 change of Surelog: the
typed-port road had the gap; pass 596 sent the bound generic port onto it.

Grid tests/probe/r11u600repro/cases/MS (pristine -> pass binary):
ms01 typed two modports both naming clk, ms03 (clk, rst header; both
modports name clk), ms04 three modports, the first not naming clk (minted
at `s`), ms05 source order reversed, ms06 two receiving instances, ms07
generic plain, ms08 generic `.p(i.m)`, ms10 `input wire clk`, ms11 `input
clk` (implicit), ms12 `[3:0]`, ms14 non-ANSI header, ms15 used in the body,
ms16 two header ports both shared, ms18 receiving instance in a generate
block, ms19 passed through a second module: all STRICT_NOTEQUAL -> STRICT_EQUAL.
Controls (law silent, EQUAL on both): ms02 (second modport names `rst`),
ms09 (`bus.m p`: one modport in the view), ms20 (clk a body variable).
Coverage: golden shares in 16 cells of the grid (the 15 above and the
program cell ms17); the law reproduces the sharing in all 16.

| clause | kind | cases |
|---|---|---|
| the member is a header port (portBacked9), not a body signal | B | ms01 / ms20 |
| an earlier modport of the listing named the same header port | B | ms02 / ms03 |
| one net per port VIEW (two receiving instances mint one each) | B | ms01 / ms06 |

Residues (tools/probe/r11u600repro/cases/MS):
- ms17_program_owner: sharing reproduced; first difference is the program
  view's io_decl net full name (golden `p.m.clk.clk`, unstored chain of the
  unparented program view, ours `work@top.u.p.m.clk.clk`):
  § progPlainPortViewUnparented176's drain clears the view's variables and
  nets, not the modport io_decl nets. Next cluster.
- ms13_struct_hdr: a package-struct header port: golden types the
  interface's header net `struct_net` with vpiNetType 1, ours `logic_net`
  (definition view first). Not this law.

## Shape 2: a port view of a multi-parameterized interface

`§ pvMultiParamFoldsDefault600`, switch `R11U600_PVMULTIDEF_OFF`
(src/ModuleEmit.cpp, emitInterfaceInstance, the default-scope fold guard).

What golden writes: a port view folds at the interface DEFINITION's default
values (param_assign Rhs, Lhs the definition's parameter, member ranges,
derived localparams) also when the definition is instantiated with several
values or several override texts. The older guard exempted such a
definition (`multiParamIface`, `textMultiIface9`: the view took the
connected instance's values). Golden v1.94 shows the exemptions gone:
pv02 (`bif #(.W(6)) M(); bif #(.W(8)) N();`, two receivers) W = 4 and `d`
[3:0] in both views, ours 6 / 8; pv07 (N not connected), pv13 (same value,
other text: textMulti only), pv14 (same text, different values through a
wrapper: multiParam only), pv09 positional, pv16 positional modport port,
pv05 / pv10 generic ports (sv-tests p766, probe v11u466 VG/vg02), pv03,
pv06 (derived localparam), pv11, pv12 (untyped parameter). Surelog v1.94
NetlistElaboration.cpp:3215-3231: the typed port's view is elab_interface_
on a FRESH `new ModuleInstance(orig_interf, ...)` that receives no value;
the modport arm (3183-3205) copies values only from the instance
getInterfaceInstance_ finds for a NAMED connection, so pv04 (`bif.m bus`,
`.bus(M)`) keeps 6 / 8 (namedModportPortView9, untouched).
The law takes the cell over from the older guard (the comments above
`textMultiIface9` and `multiParamIface` in emitInterfaceInstance: r10ie,
OneNetRange): that guard is not edited; with the switch set it decides
again. OneNetRange is byte-identical with the law (its view is
§ pvRecvShadow115's shadowed fold).

Grid tests/probe/r11u600repro/cases/PV: pv02, pv03, pv05-07, pv09-14, pv16
NOT_EQUAL -> STRICT_EQUAL; controls EQUAL on both: pv01 (one value), pv04
(named modport), pv08 (two equal overrides), pv15 (receiver shadows).

| clause | kind | cases |
|---|---|---|
| not a named connection of a modport-qualified port (namedModportPortView9) | B | pv02 / pv04 |
| the interface has no generate block (ifaceHasGen9) | A | pv18 (golden default too) |
| no aggregate parameter override (aggOvPortView) | A | pv20 (golden default too) |
| no typedef through an interface port (tdThrough402) | A | pv21 (golden default too) |

Coverage: golden folds at the default in 17 multi-def cells (pv02, 03, 05,
06, 07, 09-14, 16, 18, 20, 21 and the probe vg02, sv-tests p766); the law
reproduces 14 (abstains on pv18, pv20, pv21).

Residues (tools/probe/r11u600repro/cases/PV): pv18, pv19 (an interface with
a generate block: golden folds at the default even for ONE overridden
instance, pv19, so the older `ifaceHasGen9` exemption is itself wrong here;
first difference the view's param_assign constant 4 vs ours 6), pv20
(struct parameter override), pv21 (typedef through an interface port).
Probe r11u173verify cx/x07 stays open: a `localparam type` struct member of
the view (golden struct_typespec 3:26-3:32 size 3, ours logic_typespec),
the type-parameter cluster of v11u466 VG/vg06.

## Shape 3: the header form `interface.mp p`

`§ genericMpHeaderIsGeneric600`, switch `R11U600_GENMPHDR_OFF`
(src/ModuleEmit.cpp, `genericMpHeader600`, consulted beside
isGenericIfacePort / isUnboundGenericIfacePort at the definition-view net
pre-pass, the program net loop, the definition port (LowConn and typedef),
the program definition port and the elaborated port's typedef).

What golden writes: `interface.mp p` is a GENERIC port wherever the port's
compile-time objects are written: the module definition lists the port's
logic_net in the port-first position, the definition port's LowConn binds
it, the port's vpiTypedef (definition and elaborated instance) is the
unsupported_typespec named and spanned by the port. Only the elaborated
view binds the modport. Golden gm01 against the plain generic `interface
bus` differs only in the elaborated LowConn (the modport) and the module's
vpiInterface listing, which the typed-modport road we take already writes.
Surelog v1.94 NetlistElaboration.cpp:878-903 genericInterfacePortDef.

Grid tests/probe/r11u600repro/cases/GM (+ GB copies of pass 596's gb05,
gb06): gm01-04 (named, positional, modport actuals), gm08 (beside a plain
generic port), gm09 (alone), gm10 (two instances): NOT_EQUAL -> STRICT_EQUAL;
gm07 (typed twin `intf.mp bus`) EQUAL on both. Coverage: golden writes the
generic form in 8 cells (gm01-04, 06, 08-10); the law reproduces it in all 8
(gm06 stays open on another difference).

| clause | kind | cases |
|---|---|---|
| the header names the `interface` keyword, not a type | B | gm01 / gm07 |
| the port's name is not an interface definition's | A | gm05 (golden takes the name-bound road) |

Residues (tools/probe/r11u600repro/cases/GM): gm05_name_matches_def
(abstention), gm06_program: generic form reproduced; the program
definition's net order is left (golden `bus` first), as pass 596's gb14
(plain generic program port).

## Older laws taken over (none edited)

- the `multiParamIface` / `textMultiIface9` exemptions of the port-view
  default fold (emitInterfaceInstance) under R11U600_PVMULTIDEF_OFF;
- the typed-modport road (interface_typespec, modport LowConn in the
  definition, no port-first net) for `interface.mp p` under
  R11U600_GENMPHDR_OFF; § genericPortBoundByConn596's abstention on that
  form is closed by it;
- the per-modport mint of a header port's net (the port-view arm under
  § modportHdrPortNetKeyword) under R11U600_PVHDRONCE_OFF.

Switch identity: with R11U600_OFF=1, and with the three law switches set,
the pass binary writes the pristine binary's bytes on 80/80 cases (this
pass's grid, the 24 residues of pass 596, vg02, x07, GenericInterfacePort,
p762, p765, p766).

## Prediction (written before the stages ran)

Probe (a byte scan of the 4419 committed cases naming `interface`, pristine
against the pass binary, moved three):
- v11u466repro/cases/VG/vg02 NOT_EQUAL -> EQUAL (CONVERSION, shape 2)
- v11u419repro/cases/VC/vc02 STRICT_NOTEQUAL -> EQUAL (CONVERSION, shape 1)
- r11u185verify/cases/PG/p05_param_iface_twice: bytes move (shape 2 fires
  on its program views), dump identical to golden on both: stays EQUAL
- plus the 44 new cases of this pass (only-fresh), all STRICT_EQUAL.
Surelog suite: GenericInterfacePort default + testflags CONVERSION.
uhdm2rtlil: generic_interface_port default + testflags CONVERSION (its
downstream verdict is the master's landing gate to read).
sv-tests: hdlconvertor std2017 p762, p765 STRICT_NOTEQUAL -> EQUAL, p766
DIFFERENT -> EQUAL.

## Observed (stages probe, surelog, uhdm2rtlil, svtests on the pass binary)

    probe       regressions=0 conversions=2 changes=0 only-fresh=44 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=3 changes=0

- probe: v11u419 VC/vc02 STRICT_NOTEQUAL -> EQUAL, v11u466 VG/vg02
  NOT_EQUAL -> EQUAL, as predicted; the 44 fresh rows are this pass's cases.
- surelog: GenericInterfacePort default + testflags CMP_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil: generic_interface_port default + testflags CMP_NOTEQUAL ->
  CMP_EQUAL. A byte scan of the stage's databases against the pristine
  binary also listed fill_const_instance_port (open) and lrm_nested_module
  (EQUAL) in default mode: rerun by hand, the pass binary writes the
  pristine bytes there and no pass-600 law fires (trace empty), so these
  are not movers of the law (the stage's file differs from both reruns).
- svtests: hdlconvertor std2017 p762, p765 STRICT_NOTEQUAL -> EQUAL, p766
  DIFFERENT -> EQUAL.
- Predicted against observed: identical. The downstream stage was not run
  (the master's landing gate reads generic_interface_port's verdict).
- No independent verifier has run yet (the campaign's verifier follows).
