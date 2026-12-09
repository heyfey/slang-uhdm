# Pass 640 (r11u640repro): the rows Surelog v1.96 opened — the parameters an interface instance sees, and attribute instances on ANSI port declarations

Implementer pass on the pins slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil
v0.71.4; base 1c94cb2ca.  An independent verifier follows (campaign).

## Table by cause

| cause | Surelog commit | rows | probe cases | law(s) |
|---|---|---|---|---|
| A1 a port view's shadowed value binds the receiver parameter's typespec, header parameters included | c278a2a095 | iface_array_slice_actual | 69 (r10rgg3repro, r10vrgg3repro, r11u115repro, v11u115repro, r11u164repro, r11u287repro) | § pvRecvParamTs640 |
| A2 an interface instance no longer takes the enclosing scope's same-named parameter | c278a2a095 | InterfaceParamEnclosingShadow, iface_param_enclosing_shadow (Rggen, Tnoc move nearer) | — | § ifaceNoEnclosingParam640 |
| B1 the definition's attribute reaches its first ANSI port | 8bdf73cd1e | blackbox_param_cell_type | 3 (r11u402repro TA/ta02, ta03; v11u402repro VA/va02) | § ansiPortAttrLeak640 |
| B2 an interface's ANSI port keeps its attribute | 8bdf73cd1e | AnsiPortAttributes | — | § ifaceAnsiPortAttr640 |

The 69 probe cases of cause A are one shape: the port view's
param_assign constant whose value the receiving module's same-named
parameter shadows (§ pvRecvShadow115) bound the interface parameter's
typespec; golden v1.96 binds the receiver parameter's (strict `line`, or
`type` where the receiver's parameter is `bit [3:0]` / `longint`).
Golden v1.95 against v1.96 on the same sources (Surelog v1.95 binary of
the old build): exactly that reference moved in all 69, and in the IE grid
the interface instance's value moved from the enclosing parameter to its
own.

## Laws

### § pvRecvParamTs640 (R11U640_PVRECVTS_OFF), src/ModuleEmit.cpp

Surelog v1.96 `ModuleInstance::getValue` (ModuleInstance.cpp:168-183) stops
at an interface instance, so the port view's value is read through
`ValuedComponentI::getValue` (ValuedComponentI.cpp:38-60, the parent scope's
value map), a Value carrying the typespec DesignElaboration.cpp:2908-2914
gave it (`cts ? cts : ts`), which NetlistElaboration.cpp:545-570 stamps on
the constant.  Rule: the shadowed value binds the receiver parameter's own
elaborated typespec when the receiver parameter is not overridden at its
instantiation and its initializer is not a bare name (parenthesized or
package-qualified included).  Takes over the cell of § pvRecvBodyParamTs287
(its `!isPortParam()` and literal-only clauses; the drain of pass 287 is
reused).  With the switch set the older law runs as before.

### § ifaceNoEnclosingParam640 (R11U640_IFENCPARAM_OFF), src/ModuleEmit.cpp

The capture "An interface instance's param_assign Rhs is the ENCLOSING
scope's SAME-NAMED parameter value" (pass r10rggen3, unswitched) does not
run: golden v1.96 writes the instance's own override or default (grid IE,
16 cells, positional, named, none, generate, localparam, array, child
overridden from above, generate localparam).

### § ansiPortAttrLeak640 (R11U640_ANSIATTRLEAK_OFF), src/ModuleEmit.cpp

Surelog v1.96 passes `m_attributes` to compileAnsiPortDeclaration
(CompileModule.cpp:1176-1180, 1737-1741; CompileHelper.cpp:2408-2413).  The
definition's own attribute is still pending when the first ANSI port is
compiled, so that port (def view), its net (def view) and the instance's
net carry the definition's LAST attribute group, unless the first port has
an attribute of its own.  Module road (net loop of emitModuleDef, emitPorts)
and interface road (below).  The net-attribute builder of the module road
was moved unchanged into `UhdmExporter::fillNetAttrs` so both roads write
the same objects.

### § ifaceAnsiPortAttr640 (R11U640_IFANSIATTR_OFF), src/ModuleEmit.cpp

The interface definition's net loop wrote no attribute at all; it now writes
an ANSI port's own attribute (and the leak of § ansiPortAttrLeak640) on the
definition net, the definition port (emitPorts reads attrMap) and the
instance's net.

## Grid (cases under tests/probe/r11u640repro/cases and tools/probe/r11u640repro/cases)

Run as the probe stage runs a case (`-sv`, `--single-unit`), base
control.bin (1c94cb2ca) against the patched binary, golden v1.96, and golden
v1.95 for the old/new comparison.

- PT (receiver parameter forms and places, 49 cells): golden differs from
  the base in 39; the law makes 29 strictly equal; abstained 7 (h05, h34
  bare name: unlocated int; h11 package name; h35 untyped bare name; h36
  imported bare name; b03, b04 body bare / package name, open since v1.95);
  controls equal on both (b02, h07, h08, h18, h25, h29, h38, h41, h42,
  h43); pre-existing CMP_FAIL untouched (h14, h21, h39).
- IE (16 cells): golden differs from the base in 11; all 11 strictly equal;
  5 controls equal on both.
- AT (24 cells): golden differs from the base in 15; 8 strictly equal
  (a01, a05, a08, a10, a13, a16, a18, a19); 9 controls equal on both
  (a02, a03, a07, a09, a11, a14, a15, a20, a21); moved nearer
  3 (a06, a22: the interface's own attribute is not written; a17: the
  modport port view's net); untouched residues a04, a12, a23, a24.
- Objects: `idnew.py golden base patched` prints nothing in any cell of
  the grid or of the 72 probe cases (no object neither golden nor the base
  has).

## Probe cases the pin opened (72)

71 return to strict EQUAL (68 of the 69 of cause A, the 3 of cause B).  The one left:
r10rgg3repro/m1_port_passthrough (`inner #(.AW(AW)) ui (.p(p))` inside the
receiver: golden binds the OUTER receiver's typespec through the override;
the law abstains on an overridden receiver parameter); its differing
objects go from 2 to 1.

## Residues

| case | first differing object | why |
|---|---|---|
| PT/h05, PT/h34, PT/b03 | port view constant's typespec: golden an unlocated int | bare-name initializer |
| PT/h11, PT/b04 | golden binds the package parameter's typespec | package-name initializer |
| PT/h35, PT/h36 | golden binds the receiver's own | bare name abstained |
| AT/a06, AT/a22 | the interface's own vpiAttribute | interface definition attributes not written |
| AT/a17 | modport port view net attribute | port-view road not written |
| AT/a23, AT/a24 | interface body / non-ANSI port attribute | not written (v1.95 too) |
| AT/a12 | first ANSI port is an interface port | abstained |
| AT/a04 | module without ports: first body declaration | v1.95 too |
| r10rgg3repro/m1_port_passthrough | strict line(1) | override through a parent receiver |

## Predicted movers (before the gate)

Surelog suite: conversions AnsiPortAttributes, InterfaceParamEnclosingShadow
(both modes).  uhdm2rtlil: conversions iface_array_slice_actual,
iface_param_enclosing_shadow, blackbox_param_cell_type (both modes).  Open
rows whose content moves: Rggen and Tnoc (both modes; the interface
instance's own parameter value, golden's).  Probe: 71 of the 72 cases above
convert; the new pass-640 cases are new rows.  sv-tests not run (no target
there); the verifier's gate reads it: rows with an interface instance under
a same-named enclosing parameter, a receiver header parameter shadowing a
port view's, or a module/interface attribute before an ANSI port list may
move.

Pre-gate measurement (control.bin against the patched binary on every
fenced-filtered Surelog/uhdm2rtlil row whose sources hold `interface` or
`(*`, 342 tests, both modes): exactly the 14 rows above write different
bytes (the rest identical or written by neither); with `R11U640_OFF=1` the
patched binary writes control.bin's bytes on those 14 rows and on all 161
probe and grid cells.

## Gate

See the report of the pass (stages probe, surelog, uhdm2rtlil).
