# Pass 640, verifier (v11u640repro): ACCEPT-WITH-FIX

Verifier of r11u640repro on base 1c94cb2ca (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4).  Judge in every cell: golden (Surelog v1.96) against the
pristine binary of the base and the patched binary, both modes (`-parse` and
`-elabuhdm`), verdict plus the list of ALL objects (`idnew.py golden base
patched`, kind/name/line/parent kind).

## Verdict per law

| law | verdict | why |
|---|---|---|
| § pvRecvParamTs640 | ACCEPT-WITH-FIX | two holes: a `defparam` on the receiver parameter was not seen as an override (PT w14, c12, c14: pristine STRICT_EQUAL, patched STRICT_NOTEQUAL; a break), and "not a bare name" was read on the syntax where golden reads the reduced constant (w06, c2, c3, c8, c9, c11, c7, c5, c6, c21: the law bound the receiver's typespec where golden binds an unlocated int, an unlocated logic or the interface's) |
| § ifaceNoEnclosingParam640 | ACCEPT-WITH-FIX | one hole: where the instance's override REDUCES TO A NAMED CONSTANT equal to the enclosing same-named parameter (`itf #(P)`, `itf #(P == L0 ? L0 : L1)` with an enum P), golden writes that constant's form (`1'b0`, BIN:0, size 1, const type 3), which the old capture copied and the instance's own evaluation does not (UINT:0): IE t1, t5, t9 went STRICT_EQUAL to CMP_FAIL, and Tnoc's `tnoc_flit_if_slicer` `flit_if[]` PORT_TYPE moved AWAY from golden in 286 elements.  Held-out IE grid otherwise: 17 cells, 11 converted, 4 controls, v01/v06 nearer, v07 same bytes |
| § ansiPortAttrLeak640 | ACCEPT | 22 held-out cells: 17 strictly equal (15 converted), no break; program and explicit-port boundaries named |
| § ifaceAnsiPortAttr640 | ACCEPT | 12 held-out cells: 9 converted, 3 not equal before and after, all nearer (y09 generic port view: the a17 residue's road) |

## The fixes (src/ModuleEmit.cpp, emitInterfaceInstance)

- § ifaceEncBareSame640v (R11V640_BARESAME_OFF): the r10rggen3 capture
  keeps running for a parameter whose override reduces (through implicit
  conversions and the selected arm of a conditional) to a NAMED constant
  and evaluates to the enclosing same-named parameter's value, so only the
  form moves: IE t1 (positional, array), t5 (named), t9 (conditional) back
  to STRICT_EQUAL; t3 `.W(W)` against t12 `.W(W + 4'h0)` is golden's
  boundary (HEX:3 `4'h3` against UINT:3: an operation is the instance's own,
  t12 STRICT_EQUAL by the law).  t11 (`P == L0 ? L1 : L0`, value differs)
  stays the law's: golden BIN:1 `1'b1`, the base L0's `1'b0` (wrong value),
  ours UINT:1 (golden's value, the own-evaluation form every non-literal
  enum override has at the base, t2 `itf #(Q)`); a residue.

- § pvRecvDefparamOvr640v (R11V640_DEFPARAM_OFF): a `defparam` on the
  receiver parameter overrides it as `#()` does; golden binds the interface's
  typespec (PT w14 / c12 / c14 header, c15 body).  slang leaves the declared
  initializer bound under a defparam, so `isOverriddenParam` answers false;
  the instance body's `hierarchyOverrideNode` is read as
  § defparamHidesTheOverride90v does.  4 cells to STRICT_EQUAL (3 were the
  law's breaks, c15 was wrong at the base already).
- § pvRecvCarrierTs640v (R11V640_CARRIER_OFF): Surelog's Value takes the
  REDUCED constant's own typespec when it has one (DesignElaboration.cpp
  :2908-2914, `cts ? cts : ts`), and a constant read out of a parameter has
  one.  So the predicate is read on the bound initializer: a name (through
  an implicit conversion), a conditional whose SELECTED arm carries (the
  condition is evaluated), `$unsigned` of a carrier: abstained like the bare
  name (the older code runs, base bytes).  Also abstained: a unary plus
  (golden keeps the interface's typespec and the interface's value: Surelog
  does not shadow there) and `$signed` (golden an unlocated logic typespec).
  13 cells go from a wrong binding of the law back to the base's bytes; none
  of the law's converted cells moves.

With `R11V640_OFF=1` the verified binary writes the implementer's binary's
bytes in all 434 runs (217 cells, both modes; Tnoc and Rggen both modes too);
with `R11U640_OFF=1` the pristine binary's in all of them (x14 is rejected by
slang, x07 and x16 were illegal sources, replaced by x07b and x16b).  Each
R11V switch alone restores exactly its own cells (DEFPARAM 13 runs, CARRIER
26, BARESAME 4 on the cell grid; BARESAME also the Tnoc slicer elements).

## Numbers reproduced (implementer's grid, 89 cells, both modes)

72 STRICT_EQUAL on the patched binary in both modes (the 72 cases under
tests/probe/r11u640repro); residues exactly as the implementer lists them
(a04 a06 a12 a17 a22 a23 a24 b03 b04 h05 h11 h14 h21 h34 h35 h36 h39);
`idnew` prints nothing in any cell.  Switch-off: `R11U640_OFF=1` gives the
pristine bytes in 178/178; each per-law switch restores exactly its cells.

## Implementer's clauses: pairs checked by `diff`

Not minimal as delivered (the master's note): h30/h05 (N = 4 against 5),
h23/h34 (N declared on one side), h31/h11 (X = 4 against 5), a10/a01 (names
k1 k2 against keep), a16/a05 (one port against two).  Each replaced by a
minimal partner with the same golden reading: p01_h30_bare (STRICT file:
unlocated int), p02_h34_n5 / p03_h23_withN (unlocated int / own),
p04_h31_bare (package typespec), p05_a10_one_group, p06_a16_first.  The
other pairs differ in the named property only.  § pvRecvBodyParamTs287 is
taken over in its cell by the 640 path; its body-only clause is gone on
v1.96 golden (a header parameter binds as a body one: h01 against h10), its
literal-only clause is gone (`$clog2(32)` h04 and `$unsigned(5)` c17 bind
the receiver's own), and a body parameter overridden by `#()` binds the
interface's (c16, c16b) where pass 287 bound the receiver's.

## Attack grid (held out: written before reading the implementer's cases)

Axes: where the instance or the receiver stands (module, interface,
generate, package import, compilation unit, nested interface, child
instantiated twice), how the parameter is overridden (none, positional,
named, expression of the enclosing parameter, defparam), the FORM of the
receiver's initializer (literal, sized, cast, concatenation, negation,
unary plus, conditional with each arm selected, an enum value, `$signed`, `$unsigned`,
`$clog2`, bit-select, name, package name, real, string), the parameter's
type (int, int unsigned, logic [7:0], untyped, real, string), port form
(modport, generic, second port, array element, single instance), attribute
forms (one group of two names, value, string value, two groups), first
port direction and kind (output, var, ref, vector, unpacked, struct, type
parameter, header import, explicit port), definition kind (module,
macromodule, program, interface), instance count (twice, three deep).

| group | cells | converted | equal both | not equal both (nearer / same) | break before fix | break after fix |
|---|---|---|---|---|---|---|
| IE ifaceNoEnclosingParam640 | 17 + 12 (t1-t12) | 14 | 8 | 2 nearer, 2 same (v07, t2), t11 value nearer | 3 (t1 t5 t9) | 0 |
| AT ansiPortAttrLeak640 | 22 (+3) | 16 | 2 | 1 nearer (x17), 3 same (x08, x07b, x23) | 0 | 0 |
| IA ifaceAnsiPortAttr640 | 12 (+2) | 11 | 1 | 3 nearer (y07, y09, y10) | 0 | 0 |
| PT pvRecvParamTs640 | 26 + 25 | 25 | 6 | see below | 3 (defparam) + 13 (carrier) | 0 |

PT after the fixes: converted w01 w04 w08 w10 w11 w12 w16 w17 w18 w23 w24
w26 c1 c4 c17 c23 c24 c16 c16b p03 and (by the defparam fix) w14 c12 c14
c15; abstained at base bytes (residues) w06 c2 c3 c5 c6 c7 c7b c8 c9 c11
c18 c20 c21 c22 p01 p02 p04; pre-existing not equal, nearer: w02 w05 w07
w15 w25 c10 c13; same bytes: w03 w19 w21 w22 c19.

What every PT cell shares (unvaried, named): the interface parameter is
named A and the receiver is a module (not an interface or a program);
one port view per receiver.  IE: the interface is never a port of the
enclosing scope.  AT: one file, one definition attribute site.

## Residues (ranked)

1. PT c22 `1 ? pk::X : 2`: golden binds the receiver's own; abstained.
2. PT bare names h35 (untyped N), h36 (imported X): golden the receiver's own; abstained (implementer).
3. PT c5/c21 unary plus, c6/c18 `$signed`: golden writes other objects there (value and typespec); base bytes.
4. AT x07b explicit ANSI port first: golden leaks onto net `a`; structure differs before the law.
5. AT x08b program: golden no leak; ours misses the program's own attribute (pre-existing).
6. IA y09 generic port view net attribute (the modport road a17 of the implementer).
7. IE v01/v06 interface enclosing or nested interface: value now golden's; other objects differ before the law.
8. IE t11 `P == L0 ? L1 : L0` (enum, value differs from the enclosing): golden BIN:1 `1'b1`; ours UINT:1 (base: BIN:0, wrong value); the own-evaluation form of a non-literal enum override, open before the pass (t2).
9. PT m01/m02 (an interface with a value and a TYPE parameter, port view): nearer by the law; the rest is pass 641's road (type parameter of a port view).  `git apply --check` of r11u641.patch on this tree: no conflict.

## Open rows read against golden

- Rggen (both modes): 25 param_assigns `register_if[k].ADDRESS_WIDTH` 16 to
  8, golden 8 in all 25; two port-view param_assign constants
  (`u_bridge.apb_if`, `u_block_1.apb_if`) rebind to the receiver's int
  typespec (4:13, 25:13), golden the same.  Object keys: no key added or
  removed (idlist counts g/p/n equal on the patched side).
- Tnoc (both modes): object keys unchanged (`idnew` empty; keys beyond golden
  and golden's keys missing unchanged, 427844 / 762412 default).  The
  strict comparator stops at the first moved object (base against patched):
  `u_input_block.flit_if[0]` param_assign CHANNELS, UINT:2 size 16 to UINT:1
  size 32, int typespec 7:13; golden the same.  The full dump does not finish
  in an hour, so the first ~1 GB of the default dump of golden, base and the
  verified binary was read (every instance param_assign present in all
  three, by full name): 1428 values move, all to golden's (CHANNELS 2 to 1
  in flit_if, flit_vc_if, routed_if, vc_if, port_if, switch_if; PORT_TYPE
  UINT:0 to BIN:0; the onehot WIDTHs).  On the implementer's binary 286 of
  them (slicer flit_if PORT_TYPE) moved AWAY (BIN:0 `1'b0` to UINT:0): the
  break § ifaceEncBareSame640v fixes.

## Predicted movers (written before the gate)

surelog: AnsiPortAttributes, InterfaceParamEnclosingShadow (d/t) convert.
uhdm2rtlil: blackbox_param_cell_type, iface_array_slice_actual,
iface_param_enclosing_shadow (d/t) convert.  probe: the 72 cases the pin
opened that the implementer converted (71 + v11u287repro VR/vr01), CHANGE
m1_port_passthrough and f1_noovr_arr_recvp, plus the new rows (72 of
r11u640repro, 80 of v11u640repro).  svtests: no conversion and no
regression expected; content may move on rows with an interface instance
under a same-named enclosing parameter or an attribute before an ANSI port
list.  No independent second verifier.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests): exit 0

- probe: regressions=0 conversions=72 changes=2 only-fresh=152 (72 of
  r11u640repro, 80 of v11u640repro); the 72 conversions are the
  implementer's (68 of cause A, r11u402repro TA/ta02 ta03, v11u402repro
  VA/va02, v11u287repro VR/vr01); CHANGE f1_noovr_arr_recvp file(6) to
  file(3), m1_port_passthrough line(2) to line(1).
- surelog: regressions=0 conversions=4 (AnsiPortAttributes,
  InterfaceParamEnclosingShadow, default and testflags).
- uhdm2rtlil: regressions=0 conversions=6 (blackbox_param_cell_type,
  iface_array_slice_actual, iface_param_enclosing_shadow, both modes).
- svtests: regressions=0 conversions=0 changes=0 (EQUAL 1786 of 2346).
- Movers = prediction exactly.

## Content scan (verified gate against the control of the base)

444 rows moved in content (50484 STRICT_EQUAL and 1 RAW_STRICT_EQUAL
pairs differ in bytes only).
- probe 226: 152 new cases (ONLY_SWEEP), the 72 conversions and the
  2 CHANGE rows of the gate.
- surelog 17, uhdm2rtlil 42: the 10 converted rows, then Tnoc and Rggen
  (both modes) and 45 rows (ApbSlave, SimpleUVM, SeqDriver, Scoreboard,
  MiniAmiq, ibex_*, prim_lfsr_perm) that the pristine binary, run again in
  this worktree, reads STRICT_EQUAL under `--canon-fullname 2` (path noise).
- svtests 159: 156 STRICT_EQUAL against the pristine binary rerun, rsd
  byte-identical (control kept no database for it), and two moved by the
  laws:
  - generated/tnoc: object keys unchanged, idnew empty; 1252 instance
    param_assign values move in the first ~1 GB of the dump, all 1252 to
    golden's.
  - generated/rggen: 29 ADDRESS_WIDTH 16 to 8, all to golden's;
    references to the interface's ADDRESS_WIDTH parameter 9 to 3 (golden 1);
    idnew empty.
- Tnoc and Rggen (surelog): read against golden above, every moved value is
  golden's.

## Landing check (master, land-change 1a)

The patch was verified on 1c94cb2ca and lands on the head after passes
642, 637 and 641 (641 writes the same function, emitInterfaceInstance;
the patch applied without a conflict; the landing binary is built on
that head).

Held-out grid on what the verifier's grid left unvaried: for the
receiver law, the interface's parameter and the port views (p01 to p12:
two shadowed parameters, two port views of one receiver, the receiver in
a generate block, a receiver parameter of another name, a body localparam
over a header parameter, the receiver reading the member, the receiver
twice with one overridden, a relay through a middle module, an untyped
sized parameter, the interface not overridden, and two cells where pass
641 meets this one: an interface with a value and a type parameter);
for the enclosing-parameter law, the interface as a port (e01 to e08:
the enclosing module passes the instance to a child, has an interface
port itself, an override equal to the enclosing value, the enclosing
parameter itself, another parameter of the same value, an enclosing
localparam, no override, a generate loop); for the attribute laws, more
than one definition and port (a01 to a06: two modules with an attribute
each, an attribute beside a parameter port list, a vector first port with
two names, a child instantiated twice, an interface with an attribute on
each of two ports, on the second only). 26 cells, both modes, on the
landing binary against the base's, read by the list of all objects and
`idnew.py`; the cells are under `landing/`.

- No cell is further from golden than the base: the count of objects
  beyond golden and of golden's objects missing does not rise in any of
  the 52 readings, and `idnew.py` prints nothing in all of them.
- 14 cells move in both modes and every one reaches STRICT_EQUAL: a01 to
  a06, e01, e02, e06, e07, e08, p01, p03, p10.
- 12 cells keep the base's bytes and are equal before and after: e03,
  e04, e05 (the capture the verifier's fix keeps: an override that is the
  enclosing parameter or equal to it), p02, p04 to p09, p11, p12. The
  meeting cell p09 is equal on the head (pass 641 made it so) and stays
  equal; p10 becomes equal with both passes together.

Clause pairs rerun on the landing binary: the first pair of every law of
both clause tables (13 cells; sources diffed, each pair differs in its
property alone). On each pair the side the clause names converts and the
other side is equal before and after (h01 / h07, h01 / w14, e01 / e11,
a01 / a02, t12 / t3) or keeps the base's bytes as the named abstention
(a05 / a23, c1 / c9).

### The landing gate

Full gate on the landing binary at the head after pass 641: exit 0,
`regressions=0` on all five stages. Surelog 4 conversions
(AnsiPortAttributes, InterfaceParamEnclosingShadow, default and
testflags); uhdm2rtlil 6 (blackbox_param_cell_type,
iface_array_slice_actual, iface_param_enclosing_shadow, both modes); probe
72 conversions (the cases the pin move had opened: r10rgg3repro 12,
r10vrgg3repro 20, r11u115repro 28, v11u115repro 5, r11u164repro 1,
r11u287repro 2, v11u287repro 1, r11u402repro 2, v11u402repro 1), 2 changes
toward equal (f1_noovr_arr_recvp, m1_port_passthrough) and 152 new cases,
all EQUAL; sv-tests no mover; downstream blackbox_param_cell_type and
iface_param_enclosing_shadow EQUIVALENT to IDENTICAL. Every mover is one
the verifier predicted.

Content scan against the control sweep: the gate's movers, the new cases
and two open rows in both suites that hold them (Rggen, Tnoc, and the
sv-tests generated rows of both). Read by the list of all objects against
golden: no object added or lost in either (Rggen 10764 beyond golden and
5017 of golden's missing before and after; Tnoc 427403 and 761965),
`idnew.py` nothing. The values moved: Rggen's dump distance to golden
falls from 353381 to 353061 lines (the verifier read the 25
ADDRESS_WIDTH values, 16 to golden's 8); Tnoc's dump does not finish in
an hour, the verifier read the first gigabyte: 1428 parameter values
moved, all to golden's.
