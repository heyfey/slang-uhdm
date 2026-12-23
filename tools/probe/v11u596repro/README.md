# v11u596repro: verifier of pass 596 (§ genericPortBoundByConn596)

Base 9871d80e5; matrix slang v12.2, Surelog / UHDM v1.94. Direction in every
diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` = ours.

## Verdict: ACCEPT-WITH-FIX

| law | verdict |
|---|---|
| § genericPortBoundByConn596 (R11U596_GENBOUND_OFF) | ACCEPT-WITH-FIX: two clauses missing (each a pristine-right or golden-object-removing cell), added below |
| § genericBoundActualHead596v (R11V596_HEAD_OFF, verifier) | new: the actual as written names the instance by its first identifier |
| § genericBoundModuleOwner596v (R11V596_IFACEOWNER_OFF, verifier) | new: an interface instance owning a generic port is not bound |

`R11V596_OFF=1` drops both fixes (the implementer's bytes); `R11U596_OFF=1`
drops the whole pass (the base's bytes). Both fixes are extra conditions inside
`genericPortBoundByConn596` (src/ModuleEmit.cpp), so every site of the law
inherits them.

## Reproduction

- The binary built from r11u596.patch on 9871d80e5 has the md5 of the
  implementer's frozen binary.
- The implementer's grid (GB, 18 cells): the same verdicts per cell as its
  README (gb01-04, 07, 10, 13, 15, 16, 17, 18 STRICT_EQUAL; gb05, 06, 09, 12,
  19 not equal, bytes unmoved; gb11, gb14 moved, not equal). The same on the
  verified binary.

## What broke

1. **Hierarchical actual whose head is not the instance.** `.port_a(top.c0)`,
   `$root.top.c0`, and positional `sink s (top.c0, clk, q)` resolve in slang
   to `c0`, an instance of the instantiating scope, so the law bound the port.
   Golden leaves it unbound: the elaborated `logic_net work@top.s.port_a`, the
   LowConn to it, no port view, `c0` listing its variables twice (the base's
   objects). The patched binary removed golden's net and doubled list and
   added a view golden lacks; the positional form was EQUAL on the base and
   NOT_EQUAL patched. Golden's rule (NetlistElaboration getInterfaceInstance
   matches the FIRST identifier of the actual against the parent's
   sub-instances) is what the pairs show: `.p(c0)` binds, `.p(top.c0)` does
   not. Fix § genericBoundActualHead596v: the actual's syntax (named,
   positional by port index, implicit `.p`) must have the connected
   instance's name as its leftmost identifier.
   Pairs: VB/v01_head_is_inst / tools VB/v02_head_is_scope (named);
   VB/v07_pos_head_is_inst / VB/v04_pos_head_is_scope (positional);
   VB/v01_head_is_inst / tools VB/v03_root_head (`$root`).
2. **Interface instance owning the generic port.** `interface wrapif
   (interface inner)` instantiated with `.inner(c0)`: golden keeps the
   elaborated `logic_net work@top.w.inner` and `c0`'s doubled variable list;
   the patched binary removed the doubled list (dblVars9 site). Fix
   § genericBoundModuleOwner596v: the owner's definition is not an interface.
   Pair VB/v06_owner_module (bound, EQUAL) / tools VB/v05_owner_iface
   (unbound; the sources differ in the `module` / `interface` keywords only).

## Clauses (tools/probe/r11u596repro/CLAUSES, extended)

| law | kind | clause | evidence |
|---|---|---|---|
| genericPortBoundByConn596 | B | instance declared in the instantiating scope | gb10 / gb09 (implementer; minimal, rerun) |
| genericPortBoundByConn596 | B | an element of an interface array is not | gb01 / gb12 (rerun) |
| genericPortBoundByConn596 | B | a port of the instantiating module is not | gb17 / gb11 (rerun) |
| genericPortBoundByConn596 | A | `interface.mp p` header | gb05, gb06 |
| genericPortBoundByConn596 | A | hierarchical actual whose head names ANOTHER instance (generate scope, module instance, interface instance): golden binds to the instance the head names | gb19; VB/a02_hier_down, VB/a13_iface_in_iface |
| genericPortBoundByConn596 | A | owner is an element of an instance array: golden binds each element | VB/a11_inst_array_owner |
| genericBoundActualHead596v | B | head of the actual is the instance (named) | v01 / v02 |
| genericBoundActualHead596v | B | the same, positional | v07 / v04 |
| genericBoundActualHead596v | B | the same, `$root` | v01 / v03 |
| genericBoundModuleOwner596v | B | owner is not an interface | v06 / v05 |

## Held-out grid (tests/probe/v11u596repro/cases/VB, tools/probe/v11u596repro/cases/VB)

Axes: what the actual is (plain, parameterized default / override, one
instance into two ports of one module, into ports of two modules, into a
generic and a typed port of one module and of two modules, array element,
array whole, hierarchical up / down / `$root` / into an interface / into a
generate iteration, positional modport `c0.snk`); where both stand (module,
named / unnamed generate-if, case-generate, generate-for, interface one level
up, both two levels down, sibling blocks, wrapper instantiated twice with
different parameters, two tops, bind); the owner (module, interface, instance
array); the port (mixed with typed and ordinary ports, generic port array,
never used, modport task call, always_ff read, function call through a
clocking/rich interface, three levels of pass-through). Names differ from the
implementer's (`chan`, `sink`, `port_a`, `c0`).

| cell | golden | pristine | verified | what the law adds / removes |
|---|---|---|---|---|
| a03, a04 param default / override | binds | NE | EQ | golden's |
| a05 generic + typed of two modules | binds | NE | EQ | golden's |
| a06 one instance into two generic ports | binds | NE | EQ | golden's |
| a07 one instance into two modules | binds | NE | EQ | golden's |
| a08 rich interface (net, int, clocking, function, modport) + typed twin | binds | NE | EQ | golden's |
| a15 both two levels down in generate | binds | NE | EQ | golden's |
| a16 unnamed generate | binds | NE | EQ | golden's |
| a18 case-generate | binds | NE | EQ | golden's |
| a21 modport task call `.w(b.m)` | binds | NE | EQ | golden's |
| a22 port never used | binds | NE | EQ | golden's |
| a23 positional, one bound one element | binds / unbound | NE | EQ | golden's |
| a27 wrapper under two tops | binds | NE | EQ | golden's |
| a28 generate-for | binds | NE | EQ | golden's |
| a29 positional modport `c0.snk` | binds | NE | EQ | golden's |
| a33 param override, generic + typed | binds | NE | EQ | golden's |
| a19 wrapper twice, parameters differ | binds | NE | STRICT_NOTEQUAL | golden's at the port; residue: a cont_assign / param_assign order (base) |
| a20 bind | binds | NE | NE | golden's at the port; residue: an implicit net `work@top.c0` of the bind (base) |
| a09 typed + two generic, mixed order | binds | NE | NE | golden's elaborated; residue: definition-view net order (base) |
| a31 typed and generic port, same instance | binds | NE | NE | golden's elaborated; residue: the definition view types `g` after `chan t` as `chan` (base) |
| a10 one bound, one element | binds / unbound | NE | NE | golden's at s1; s2 is gb12's residue (base) |
| a25 three levels of generic ports | binds level 1 | NE | NE | removes the net golden lacks; residue: golden fills `work@top.u.up` with the inner port's variables (`work@top.u.m.mp_.*`), as gb11 |
| v01, v07 head is the instance | binds | NE | EQ | golden's |
| v06 module owner | binds | NE | EQ | golden's |
| v02, v03, v04 head is the scope / `$root` | unbound | NE, NE, EQ | same bytes as base | BROKE before the fix (removed golden's net, added a view) |
| v05 interface owner | unbound | NE | same bytes as base | BROKE before the fix (removed golden's doubled list) |
| a02 `.p(h.c0)`, a13 `.p(o.c0)` | binds to `h` / `o` | NE | base bytes | abstention (A) |
| a11 instance-array owner | binds | NE | base bytes | abstention (A) |
| a12 array whole into instance array, a14 interface one generate up, a17 sibling generate, a30 generic port array, a32 `gl[1].c0` | unbound | NE | base bytes | law silent, as golden |

Coverage (held-out, verified binary): golden binds in 28 cells; the law
reproduces the binding in 25 (EQUAL in 19, the port's objects golden's in the
other 6, each stopping at a residue of the base) and abstains in 3 (a02, a13,
a11). Golden leaves the port unbound in 11 cells (a10 s2, a12, a14, a17, a23
pb, a30, a32, v02, v03, v04, v05): the law adds nothing in any of them on the
verified binary (in 5 of them, v02 v03 v04 v05 and their a01 a24 a26 copies,
it did before the fix). Wrong cells: 0 after the fix.

The six older laws the pass takes over are untouched in the diff (each site
is wrapped, none edited); with R11U596_GENBOUND_OFF set they write the base's
bytes, and in the unbound cells (gb09, gb12, gb11 level 2, a12, a14, a17,
v02-v05) they still fire alone.

## Switch identity

164 cases (the 107 probe cases holding a generic interface port, the 52
targets, the implementer's grid, this grid; fenced list filtered): with
`R11U596_OFF=1` and with `R11U596_GENBOUND_OFF=1` the verified binary writes
the pristine binary's bytes in 164/164; with `R11V596_HEAD_OFF=1
R11V596_IFACEOWNER_OFF=1` it writes the implementer's binary's bytes in
164/164. Against the implementer's binary the verified binary moves exactly
7 cases, all of this grid (v02-v05, a01, a24, a26), each back to the base's
bytes.

## Residues (ranked by what they hold)

1. `interface.mp p` header (gb05, gb06, the suite rows GenericInterfacePort,
   generic_interface_port): the implementer's next cluster.
2. Hierarchical actual whose head names another instance (gb19, a02, a13):
   golden binds the port to that instance (an interface_inst view whose
   defName is the module / interface / generate scope).
3. Instance-array owner (a11): golden binds each element.
4. A bound view passed down to a generic port (gb11, a25): golden fills the
   outer view with the inner port's variables.
5. Base residues outside the law: definition-view net order with mixed
   typed / generic ports (a09, a31), bind's implicit net (a20), a19's
   cont_assign / param_assign.

## Gate (every stage but downstream, the frozen verified binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe       regressions=0 conversions=74 changes=0 only-fresh=31 only-committed=0
    surelog     regressions=0 conversions=2 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=4 changes=0

The 82 CONVERSION lines are the implementer's, name for name. only-fresh 31
= the implementer's 11 cases and this pass's 20, all STRICT_EQUAL. The one
CHANGE, Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT, is the machine:
alone the verified binary takes 152 s against the harness's 180 s limit
(the implementer's binary 171 s, same load), and writes the implementer's
gate database byte for byte.

Rows whose database moved while the verdict stayed not equal (each compared
with golden object by object; all toward golden):
- sv-tests hdlconvertor std2017 p762, p765 (DIFFERENT -> STRICT_NOTEQUAL):
  the first strict difference is inside the bound port's modport view, an
  extra `logic_net clk` (an interface PORT signal named in the modport)
  where golden's next io_decl is `gnt`: the typed-port road's modport
  residue. p766 (stays): the parameterized view's range constant (DWIDTH
  16 against golden's default), the implementer's param-view residue.
- GenericInterfacePort (Surelog suite) and generic_interface_port
  (uhdm2rtlil): object-count difference against golden 17 -> 2; what is
  left is the definition view's `logic_net work@sub.i` (golden lists it
  twice), the `interface.mp` residue.
- Verilator t_interface_param2 is not a gate row (the Verilator row is
  SLANG_REJECT); run alone: dump difference 1242 -> 254 lines; left: the
  modport `clk` nets and the view's parameters, as p762 / p766.
- sv-tests databases compared with the work-directory path removed: p758,
  p761, p762, p765, p766 are identical to the implementer's gate.

## Landing check (master, land-change 1a)

The patch was rebased on passes 593, 594, 595 and 592; it applies without
a conflict.

Pairs rerun on golden v1.94 (the dump of the base binary, the head, and of
the landing binary against golden's, ids and source directories removed):

| pair | bound side | unbound side |
|---|---|---|
| VB/v01_head_is_inst / VB/v02_head_is_scope | the landing dump is golden's (base: 71 lines off) | the base's bytes |
| VB/v07_pos_head_is_inst / VB/v04_pos_head_is_scope | golden's (base: 113 lines off) | the base's bytes, STRICT_EQUAL as on the base |
| VB/v01_head_is_inst / VB/v03_root_head | golden's | the base's bytes |
| VB/v06_owner_module / VB/v05_owner_iface | golden's (base: 71 lines off) | the base's bytes |

Held-out cells (cases/landing, 24 and five twins) on the axis the grids
varied least, what is connected and how often: two modules on one
interface; one module on two interface types and on two instances of one
type; two generic ports; a generic port beside plain ports; a port passed
down a level; a parameterized interface with an override; an interface
with a port; a task of the interface; the instance and the interface in an
`if` generate and in a `for` generate; the owner in a generate block with
the interface outside; elements of an interface array; positional; `.*`;
a modport actual; an unused port; member, bit and part reads; a non-ANSI
header; the owner in a submodule instantiated twice; an interface inside
an interface as the actual; a program owner; a struct member of the
interface; an owner nobody instantiates.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 16 |
| not equal on both, closer, no line golden lacks (g05, a plain output port beside) | 1 |
| not equal on both, the landing binary writes what the base writes for the same source with a TYPED port (g06, passed down) | 1 |
| the base's bytes: the law abstains (g11 interface in an enclosing scope, g13 array elements, g21 an interface inside an interface) | 3 |
| slang rejects the source (g15 `.*`, g24 no instance), Surelog rejects it (g19 non-ANSI) | 3 |

Read line by line, 13 of the 16 dumps are golden's; g04, g07 and g08
differ from golden in lines both comparators do not reach. In g08 it is
the order of the loose objects behind the design. In g07 (a parameterized
interface) the `param_assign` of the port's view holds its own parameter
object where golden's points at one already listed: the twin with a typed
port (`bus p`, t07) shows the base writing the same object, so it is the
typed-port path's, which this law reuses, and not what the law adds. In
g06 the port of `mid` is bound as golden binds it and the generic port of
the leaf below, fed by a port, is not this law's (clause: a port of the
instantiating module is not an instance of the scope): the landing dump
differs from golden in the same 19 and 23 lines as the base's dump of the
twin whose `mid` has a typed port (t06).

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 74 conversions and 31 new cases, all EQUAL; Surelog suite
OneNetModPortGeneric and uhdm2rtlil lrm_generic_iface_port to CMP_EQUAL in
both modes; sv-tests hdlconvertor_std2017_p758 and p761 to EQUAL, p762
and p765 from DIFFERENT to STRICT_NOTEQUAL. No downstream verdict moves.
Earlgrey_0_1 did not time out in this gate.

Bytes against the control sweep: in the Surelog suite only
OneNetModPortGeneric and GenericInterfacePort, in uhdm2rtlil only
lrm_generic_iface_port and generic_interface_port (both modes each), and
the downstream copies of the two uhdm2rtlil tests. GenericInterfacePort
and generic_interface_port stay not equal, closer (the `interface.mp p`
header form, a residue).
