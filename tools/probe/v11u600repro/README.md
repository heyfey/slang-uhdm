# Verifier of pass 600 (v11u600repro)

Verifier of `r11u600repro` (three laws on interface port views). Direction
in every diff: LHS / `-` golden (Surelog v1.94), RHS / `+` ours. Cells are
judged by the objects the law adds or removes against golden's objects at
the same place, not only by the verdict.

## Verdict

| law | switch | verdict |
|---|---|---|
| § pvHdrPortNetOncePerView600 | R11U600_PVHDRONCE_OFF | ACCEPT-WITH-FIX (narrower than golden: body nets; extended) |
| § pvMultiParamFoldsDefault600 | R11U600_PVMULTIDEF_OFF | ACCEPT |
| § genericMpHeaderIsGeneric600 | R11U600_GENMPHDR_OFF | ACCEPT-WITH-FIX (two cells wider than golden; cut) |

## 1. Reproduced

- The implementer's binary rebuilt from its patch on cfbd7d669 has the
  implementer's md5 (558f3584...). Its 52 case directories read as its
  README says: 44 cases STRICT_EQUAL (pristine: 27 not equal or strict),
  8 residues not equal on both.
- Switch identity on 130 cells (the implementer's 52, this pass's grid of
  77 cells, r11u185verify PG/p05), on the verified binary:
  `R11U600_OFF=1` 130/130 pristine bytes; the three law switches together
  130/130 pristine bytes; `R11V600_OFF=1` and the three verifier switches
  together 130/130 the implementer's binary's bytes.

## 2. Findings and fixes

### Law 1: a body NET is shared too (gap closed, R11V600_PVBODYNETONCE_OFF)

The B clause `portBacked9` (header port against body variable) rested on
ms01 / ms20, a pair that varies two things: header against body AND net
against variable. Golden separates them: a BODY net (`wire w;`) named by
two modports of one port view has one net too (`work@top.u.p.m.w.w` under
both io_decls; ours minted `work@top.u.p.s.w.w`), while a body variable
(`logic w;`) is the view's one variable in both (unchanged). Pair
L1/h26_body_net / L1/h37_body_var_w (one keyword apart). The same lookup
covers it: `bodyNet600v` (the modport member's internal symbol is a Net)
or-ed beside `portBacked9` at the lookup and at the mint. Converts h26,
h31 (net declaration assignment, golden's unlisted cell net), h32 (three
of four modports), h33 (assigned body net), h34 (header and body net
together), h36 (generic port) from STRICT_NOTEQUAL to STRICT_EQUAL.

### Law 3: two cells where the generic road adds an object golden lacks

- `R11V600_GENMPMODNAME_OFF`: a MODULE named like the port (`module bus;`
  beside `module m (interface.mp bus)`). Golden writes the generic net and
  unsupported typedef, but its definition port LowConn binds the module
  definition `work@bus`; the law bound the port's net (an actual pointing
  elsewhere). A PROGRAM of that name does not do this (golden LowConn the
  net, k11 converts). Pair L3/k10_name_module / L3/k11_name_program. The
  fix leaves that LowConn unbound (as before the law); the net and the
  typedef stay (golden's). The plain generic port has the same gap
  (k19_name_module_plain, older law § genericIfacePortNameMatch, residue).
- `R11V600_GENMPIFOWNER_OFF`: an INTERFACE owning the port (`interface
  wrap (interface.mp bus)`): golden's definition port carries no vpiTypedef;
  the law wrote the unsupported_typespec. Pair L3/k08_iface_owner /
  L3/k20_module_owner_twin (the keyword `interface` / `module`). The fix
  skips the typedef there; the LowConn binding to the net (golden's) stays.
  The plain generic port has the same extra typedef
  (k18_iface_owner_plain, residue of the older road).

Both cuts apply only on the law's own road (`!isUnboundGenericIfacePort`),
so the older plain-generic cells keep their bytes.

## 3. Held-out grid (cases/L1, L2, L3; not built from the targets)

Verdicts: pristine -> verified binary. EQ = STRICT_EQUAL, SNE = uhdm-cmp
equal with a strict difference, NE = not equal.

### Law 1 (axes: header port kind, net kind, variable kind, modport
expression, directions, clocking, import, modport names and order, port
form and connection, one or two views, array, owner, body signals)

| cell | what varies | pri -> ver | law 1 at the shared net |
|---|---|---|---|
| h02 inout wire, h04 tri, h05 wand | net kind | SNE -> EQ | golden's |
| h13 input/output of one inout | directions | SNE -> EQ | golden's |
| h14 clocking block, h15 import task | modport items | SNE -> EQ | golden's |
| h16 four modports, names sort against source, h17 upper/lower case, h18 a modport without the port in between | listing order | SNE -> EQ | golden's (minted at the first NAMING modport of the listing) |
| h19 `interface.m p` (law 3 meets law 1) | port form | NE -> EQ | golden's |
| h20 `.p(i.s)` typed, h21 implicit `.p` | connection | SNE -> EQ | golden's |
| h23 two ports on one instance | views | SNE -> EQ | one net per view |
| h24 interface array element | actual | SNE -> EQ | golden's |
| h27 sub reads the port, h29 parameterized header range | use | SNE -> EQ | golden's |
| h26, h31-h34, h36 body nets | body net | SNE -> EQ | golden's (verifier fix) |
| h11 `.c(ck)` in both, h12 one expression one plain | modport expression | EQ -> EQ | law silent; golden's |
| h25, h35, h37 body variables | body variable | EQ -> EQ | silent |
| h06 bit, h07 int, h08 enum, h03 ref, h01 output logic | variable-typed header | SNE/NE both | golden names the view's VARIABLE in both modports; ours now ONE logic_net (was two): count golden's, kind not (residue) |
| h10 struct beside header, h30 interface owner, h28 header default, h22 `.*`, h09 unpacked | other first differences | not equal both | sharing golden's; first difference elsewhere (residues) |

Coverage: golden shares one object per signal per view in every one of
the 37 cells. The verified law fires (one shared object) in 31; it is
silent in h11 / h12 (modport expression ports) and h25 / h35 / h37 (body
variables), where ours already writes golden's one object, and in h09
(unpacked header port), where golden shares an array_net
`work@top.u.p.m.ck.ck` and ours writes no io_decl expression at all (a gap,
residue). In h01, h03, h06-h08 (variable-typed header) the shared object
is our logic_net where golden shares the view's variable: count right,
kind wrong. Objects added that golden lacks: 0 before the fix, 0 after.
Objects golden has that ours lacks at the law's place: h09's array_net
and the variables of h01, h03, h06-h08.
The interface instance's own listing is not touched in any cell.

ms17 / ms13 (the implementer's residues): the law fires in both; in ms17
the shared net is golden's object with our full name
(`work@top.u.p.m.clk.clk`, golden `p.m.clk.clk`), in ms13 the shared net
is our logic_net where golden has a struct_net: the count moves toward
golden in both, nothing is added.

### Law 2 (axes: which term holds, how the values are given, which object
reads the parameter, where the view hangs)

| cell | what varies | pri -> ver |
|---|---|---|
| q01 one value, two texts (`#(6)` / `#(.W(6))`) | textMulti alone | NE -> EQ |
| q02 two values by `defparam` | multiParam alone | NE -> EQ |
| q03 one override | neither flag | EQ -> EQ (base folds at default already) |
| q20 two texts of the default value | textMulti, value = default | EQ -> EQ |
| q04 array element and a plain instance | arrElemPortView9 | NE -> EQ (the element view folds at the default with and without the law) |
| q06 struct typedef member width, q09 package constant, q10 `?:` in a continuous assignment | readers and value forms | NE -> EQ |
| q13 plain port `.bus(M.m)`, q16 generic positional, q19 hierarchical actual, q14 pass-through, q15 generate receiver | where the view hangs | NE -> EQ |
| q12 `bif.m bus` with `.bus(M.m)` | named modport | EQ -> EQ (keeps the values: namedModportPortView9) |
| q11 `.bus` implicit and `.*` | modport port connection | NE both: `.*` view takes the default (golden's), `.bus` keeps the values (golden's); first difference the `.*` ref_obj (other cluster) |
| q05 derived localparam / `$bits`, q17 unpacked `[D]`, q18 header port range | readers | NE both: the parameters move to golden's default; the first difference is the same as in the single-override twins q23, q21, q22 (base residues) |
| q07 type parameter, q08 no default | parameter kind | NE both, no byte moves |

Coverage: golden folds at the default in every multi cell of the grid
except the named modport connection (q12, pv04) and the implicit `.bus`;
the law moves 15 cells of the grid and in all 15 the moved parameter
objects take golden's default;
objects added that golden lacks: 0. The interface instances' own
listings keep their overridden values in every cell (no change there).
The general rule is wider than the law: golden folds at the default in
the generate (pv18, pv19), aggregate (pv20) and typedef-through (pv21)
cells too; those exemptions are older laws' and stay (abstentions).

Predicate terms: `(multiParamIface || textMultiIface9)` is the scope of the
takeover, not a boundary of golden (q03 single, q01 text only, q02 values
only, pv02 both all fold at the default; the base already folds outside
the term). `!arrElemPortView9` and `!tdThrough402` restate the enclosing
guard (`arrElemPortView9` already folds; `tdThrough402` already excludes):
no byte depends on them (q04, pv21). `!namedModportPortView9`: B pv02 /
pv04. `!ifaceHasGen9`, `!aggOvPortView`: abstentions with residues.
Older cases of the exemptions on golden v1.94: iface_param_2level and
iface_cfg_mem (aggregate) are EQUAL on the base, so the aggregate
exemption still holds somewhere; jeras_tcb_gpio (generate) is open on the
base.

### Law 3 (axes: modport in header / connection / both, positional, two
ports, two interface types, pass-through, generate, array element, owner,
the port's name against every definition kind)

| cell | pri -> ver |
|---|---|
| k01 `.bus(i.mp)`, k13 positional `interface.sl`, k15 header clk two modports, k16 two parameterizations | NE -> EQ |
| k02 two generic modport ports of two interface types, k03 one port bound twice to two types | NE -> EQ |
| k04 pass-through `interface.mp` -> `interface.mp`, k20 module owner | NE -> EQ |
| k11 a PROGRAM named like the port | NE -> EQ |
| k05 pass-through to `interface q`, k06 generate receiver, k07 array element | NE both: generic form golden's at the law's objects; first difference the elaborated child (older road) |
| k08 interface owner | NE both: law wrote a typedef golden lacks -> fixed |
| k10 a MODULE named like the port | NE both: law bound the LowConn to the net, golden to the module -> fixed |
| k09 an uninstantiated INTERFACE named like the port | NE both, law silent: golden name-binds (interface_typespec `bus`), abstention right |
| k18, k19, k12 plain generic twins | NE both, bytes unchanged (older law's residues) |
| k14 uninstantiated owner, k17 `.bus(i.sl)` into `interface.mp` | slang rejects (out of scope; not kept) |

Coverage: golden writes the generic form at the definition in 14 cells
(k01-k08, k10, k11, k13, k15, k16, k20); the verified law reproduces it in 14 (k08 and k10 now without the added
objects). Objects added that golden lacks: 2 before the fixes (k08
typedef, k10 LowConn actual), 0 after. Objects golden has that ours lacks:
k10's elaborated `work@top.u.bus` net and its name-bound view (golden's
module road), k14 (slang).

The seven sites the law is or-ed into: def-view net pre-pass (the port's
logic_net first in the definition: gm01), program net loop and program
definition LowConn (gm06 residue), module def-view net skip (gm01), the
elaborated port typedef (gm01 `work@top.u.bus` typedef), program definition
typedef (gm06), definition port LowConn + typedef (gm01, k08, k10).

## 4. Target rows, each law switched off alone (verified binary)

| row | all | no law 1 | no law 2 | no law 3 | needs |
|---|---|---|---|---|---|
| GenericInterfacePort default, testflags | EQ | EQ | EQ | NE | law 3 |
| generic_interface_port default, testflags | EQ | EQ | EQ | NE | law 3 |
| sv-tests hdlconvertor p762, p765 | EQ | SNE | EQ | EQ | law 1 |
| sv-tests hdlconvertor p766 | EQ | SNE | NE | EQ | laws 1 and 2 |
| probe v11u419 VC/vc02 | EQ | SNE | EQ | EQ | law 1 |
| probe v11u466 VG/vg02 | EQ | EQ | NE | EQ | law 2 |

The verifier switches move none of them.

## 5. Moved bytes that are not movers

- r11u185verify PG/p05_param_iface_twice: law 2 fires on the program's
  port views (`work@TOP.t4.intf`, `t8.intf`); the dumps of pristine and
  verified binaries are identical and both read STRICT_EQUAL with 164
  objects: the moved bytes are objects not reachable from the design (the
  program's unparented port views).
- uhdm2rtlil fill_const_instance_port and lrm_nested_module (default): the
  implementer's saved databases differ in bytes from two reruns of each
  binary (all four reruns identical), and the dump of the saved file is
  identical to the reruns' dumps: serialization noise, not a mover.

## 5a. Scan of the committed probe set

4418 committed probe cases naming `interface` (this pass's own excluded,
fence filtered), pristine against the verified binary, probe arguments:
three databases move, the implementer's three. Per law (switch traces and
the target table above): v11u419 VC/vc02 law 1 (to golden: converts),
v11u466 VG/vg02 law 2 (converts), r11u185verify PG/p05 law 2 (unreachable
objects only, see 5). Law 3 and the verifier fixes move no committed case.
The suites' rows are read from the gate below.

## 6. Prediction for the gate (written before it ran)

- probe: conversions v11u419 VC/vc02 and v11u466 VG/vg02; only-fresh 94
  (the implementer's 44 and this pass's 50), all STRICT_EQUAL; no other
  mover.
- surelog: GenericInterfacePort default and testflags.
- uhdm2rtlil: generic_interface_port default and testflags.
- svtests: hdlconvertor std2017 p762, p765, p766.

## 7. Residues (tools/probe/v11u600repro/cases)

Ranked by how many grid cells share the first difference:
1. variable-typed interface header port in a port view (L1 h01, h03, h06,
   h07, h08): golden's io_decl names the view's variable, ours a logic_net.
2. port-view readers that do not follow the default scope (L2 q05, q17,
   q18; single-override twins q21-q23 alike).
3. generic road beside other definitions / owners (L3 k10, k08, k18, k19,
   k09, k12) and the elaborated child of a generic modport port (k05-k07).
4. L1 h09 unpacked header port, h10, h22 `.*`, h28 header default, h30
   interface owner; L2 q07 type parameter, q08 no default, q11 `.*`.

## 8. Gate (verified binary, stages probe surelog uhdm2rtlil svtests; exit 0)

    probe       regressions=0 conversions=2 changes=0 only-fresh=94 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=3 changes=1

- probe: v11u419 VC/vc02 STRICT_NOTEQUAL -> EQUAL, v11u466 VG/vg02
  NOT_EQUAL -> EQUAL; the 94 fresh rows are the two passes' cases.
- surelog: GenericInterfacePort default, testflags CMP_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil: generic_interface_port default, testflags CMP_NOTEQUAL ->
  CMP_EQUAL (its downstream verdict is the landing gate's to read).
- svtests: hdlconvertor std2017 p762, p765 STRICT_NOTEQUAL -> EQUAL, p766
  DIFFERENT -> EQUAL. CHANGE tnoc DIFFERENT -> TIMEOUT: machine load; rerun
  alone on the verified binary it reads DIFFERENT (the baseline), no
  pass-600 trace line fires on it, and its database is byte-identical to
  the pristine binary's.
- Predicted against observed: identical (tnoc's timeout aside).

## 9. Suite rows whose bytes moved (gate databases against pristine reruns)

5191 surelog and uhdm2rtlil row directories of the gate (fence filtered),
each rerun with the pristine binary from its cmds.txt (83 surelog rows
whose source directory the scan could not resolve were not read; their
verdicts did not move in the gate):
- GenericInterfacePort default, testflags; generic_interface_port default,
  testflags: the conversions (law 3).
- InterfaceTypedefAlias default, testflags (surelog suite, CMP_NOTEQUAL on
  both binaries): law 2 fires on the port views `work@top.m0.types`,
  `m0.u.types`, `m1.types`, `m1.u.types`; the moved objects are the view's
  param_assign constant W, 6 -> 4, golden's 4 (dump distance to golden 687
  -> 679 lines). Toward golden; not a uhdm2rtlil row. Not in the
  implementer's prediction (it did not scan the Surelog suite's bytes).
- fill_const_instance_port default: byte noise (the gate's file dumps
  identically to both binaries' reruns, md5 b45dc69a...).
No uhdm2rtlil row moved bytes while staying not equal.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 583, 599 and 598 (no conflict;
pass 583 stands in the same source file on another construct). Judge:
the dump lines and the object headers the landing binary adds or
removes against the base binary (the head), each counted in golden
v1.94 (ids and source directories removed); a count that moves away
from golden's is a break.

Pairs rerun:

| pair | the law's cell | its twin |
|---|---|---|
| MS/ms03_typed_two_mp_clk_clk / MS/ms02_typed_two_mp_clk_rst (§ pvHdrPortNetOncePerView600: a second modport names the same header port) | STRICT_NOTEQUAL (depth) to STRICT_EQUAL; the `s` net and its typespec go, the io_decl names the `m` net: golden's counts | the base's bytes, STRICT_EQUAL |
| v L1/h26_body_net / L1/h37_body_var_w (the verifier's clause: a body net against a body variable) | STRICT_NOTEQUAL (depth) to STRICT_EQUAL, golden's counts | the base's bytes, STRICT_EQUAL |
| PV/pv02_typed_two_ov / PV/pv04_typed_mp_two_ov (§ pvMultiParamFoldsDefault600: a typed port against a named modport connection) | CMP_FAIL to STRICT_EQUAL: the param_assign values 4 / 6 / 8 stand 3 / 1 / 1 times as in golden (base 1 / 2 / 2) | the base's bytes, STRICT_EQUAL |
| GM/gm01_named / GM/gm07_typed_twin (§ genericMpHeaderIsGeneric600: `interface.mp` against a named interface type) | CMP_FAIL to STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| v L3/k11_name_program / L3/k10_name_module (a program named like the port against a module) | CMP_FAIL to STRICT_EQUAL | not equal before and after (the residue), every changed header toward golden |
| v L3/k20_module_owner_twin / L3/k08_iface_owner (the owner a module against an interface) | CMP_FAIL to STRICT_EQUAL | not equal before and after (the residue) |

Held-out cells (cases/landing, 24): the three laws together and in
fuller designs, which no grid of the pass built: a generic modport
port and a typed modport port on two differently overridden instances
of an interface whose header port two modports name (x01); the same
with typed, plain generic and generic modport ports alone (x02, x11,
x12); positional connections (x14); a generate-for whose instances
override the parameter with the genvar (x07); a defparam beside a
direct override (x21); the two modports declared in one statement
(x03); two header ports, a body net and a body variable in both
modports (x04); two ports of one module on two instances (x05); an
instance array of the owner (x06); a module that reads the header port
in an `always` (x08) and the parameter through the port (x09); a
vector header port in three modports (x10); the named modport
connection on two overrides (x13); two interface types (x15); a header
port one modport names (x16); an inout header port (x17); a body
variable in two modports (x18); a pass-through with one and with two
overrides (x19, x20); a derived localparam (x22); a clocking block
(x23); an imported function (x24).

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL, every changed object header golden's count | 7 (x01, x02, x07, x11, x12, x14, x21) |
| the base's bytes, STRICT_EQUAL before and after | 16 |
| not equal before and after, the base's bytes (x09: a parameter read through the port; not this pass's object) | 1 |
| an object count that moves away from golden | 0 |

Two readings that look like a break and are not. In x02, x07, x12, x14
and x21 the line `UINT:4` stands 8 times where golden has 6: the
param_assign constants are golden's (3 at 4, 1 at 6, 1 at 8); the two
more stand in a typespec copy and a range the base already wrote
(typespec identity is not part of the comparison). In x01 and x11 two
`vpiParent` lines fewer than golden: the patch replaces the
interface_typespecs of the `interface.m` header by golden's
unsupported_typespec named by the port (golden 0 / 6 of each, base
6 / 0, landing 0 / 6) and lists the port's net twice as golden does.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the
verifier's nine: probe v11u419repro VC/vc02 (STRICT_NOTEQUAL) and
v11u466repro VG/vg02 (NOT_EQUAL) to EQUAL; GenericInterfacePort and
generic_interface_port to CMP_EQUAL in both modes; sv-tests
hdlconvertor_std2017 p762 and p765 (STRICT_NOTEQUAL) and p766
(DIFFERENT) to EQUAL; 94 new probe cases, all EQUAL. The downstream
verdict of generic_interface_port stays IDENTICAL.

Bytes against the control sweep: in the Surelog suite
GenericInterfacePort and InterfaceTypedefAlias (the port views take
golden's default width; the row stays CMP_NOTEQUAL at another object);
in uhdm2rtlil generic_interface_port alone; in the downstream stage
that row and ibex_top_tracing (the known alternation between two
serializations of one dump).
