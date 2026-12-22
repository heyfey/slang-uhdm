# v11u792repro: verifier of pass 792 (§ blockImportSplicePos792)

Verifier pass. Base: the pushed head 7a4f90fa9f (passes 769, 771 to 788
and 790 landed). The implementer's patch was moved onto this base by a
three-way merge with no conflict; this README measures that tree and the
verified one.

## Verdict

- § blockImportSplicePos792: ACCEPT-WITH-FIX. The law places the forwarded
  wires where golden does on every cell of the implementer's grid and of
  mine where the construct and the wire are written in the module's own
  file. One break: a wire anchored in an INCLUDED file (X/x31, base
  STRICT_EQUAL, moved patch CMP_FAIL). The law compared the include file's
  line with the main file's line. Fixed by § blockImportSpliceCuOrder792v
  below, which also takes over the implementer's abstention w31 and two
  gaps (a macro-written construct, an instance in an included file).
- § blockImportSpliceCuOrder792v (mine, `R11V792_SPLICECU_OFF`): every
  construct and every wire anchor is ranked by slang's compilation-unit
  order (includes and macro expansions flattened) instead of line and
  column in the module's own file.
- § lateWireSourceOrder792v (mine, `R11V792_LATEWIRE_OFF`; the master asked
  for it after the verification): the implementer's residue w20. Golden
  lists a definition's implicit wires and interface connection-site wires
  in the source order of their anchoring items, with the two kinds
  interleaved and the declared nets first. Ours listed every implicit wire
  before every connection-site wire. The law permutes those wires among
  the slots they already hold.

Both of my fixes are under `R11V792_OFF` too. `R11U792_OFF` (or
`R11U792_SPLICEPOS_OFF`) turns off all three laws.

## 1. The merge

| check | result |
|---|---|
| rebased.bin (master's build of the moved tree) | md5 6af3934305dab1d037390fffa9b89f58 |
| base land790.bin | md5 4216e6f006cc0d53539cd53f8101f517 |
| implementer's 24 cases, rebased.bin, both views | 24 STRICT_EQUAL; 13 moved from CMP_FAIL, 11 SAME |
| implementer's 7 residues, rebased.bin, both views | base bytes (pn=SAME) |
| uvm_wait_for_signal, hdl_top vpiNet | golden `BUS GPIO p ... m_check_on_read`; base `p ... m_check_on_read BUS GPIO`; rebased and verified `BUS GPIO p ...` |
| the row, verified binary with `R11U792_OFF=1` | base bytes (md5 equal) |
| the row, verified against rebased | byte-identical (my laws do not touch it) |

The row's verdict on the main checkout's paths is the gate's (section 8);
a run from this worktree's sources differs from golden only in the
`__FILE__` strings.

## 2 to 5. Attack grid (held-out, cases/X; both views)

Template: packages p (and q) as in the implementer's grid, an interface
`bif`, a `slave` with an interface port, a `sub(input a, output b)`.
`v` is the forwarded wire of p, `u` of q.

| cell | axis | golden | base | moved patch | verified |
|---|---|---|---|---|---|
| x01 | import in a nested named block | BUS v | v BUS | BUS v | BUS v |
| x02 | import in a begin inside fork-join | BUS v | v BUS | BUS v | BUS v |
| x03 | import in an if body | BUS v | v BUS | BUS v | BUS v |
| x04 | import in a for-loop body | BUS v | v BUS | BUS v | BUS v |
| x05 | import in a nested block after `#1` | BUS v | v BUS | BUS v | BUS v |
| x06 | instance, construct, instance on ONE line (ifc) | v BUS | v BUS | v BUS | v BUS |
| x07 | sub, construct, sub on one line | n0 m0 v n1 m1 | v ... | n0 m0 v n1 m1 | same |
| x08 | construct in a generate-if | BUS (no v) | BUS | BUS | BUS (fails elsewhere) |
| x09 | construct in a generate-for of 3 | no v | same | same | same (fails elsewhere) |
| x10 | instance in a generate block, construct at module level | n1 m1 v n2 m2 + gen scope gn0 gm0 | v n1 m1 n2 m2, no gen-scope nets | n1 m1 v n2 m2 | same (gen-scope nets: another cause) |
| x11 to x13 | always_comb, always_ff, always_latch | BUS v | v BUS | BUS v | BUS v |
| x14 | sequence and clocking block between | BUS v n1 m1 order | moved | golden | golden |
| x15 | instance array actuals | na mb v (+ dup) | v na mb | na mb v | na mb v (dup nets: another cause) |
| x16 | gate terminals before and after | golden | not | golden | golden |
| x17 | name used before and after the construct | first use decides | not | golden | golden |
| x18 | `default_nettype tri` | n0 m0 v n1 m1 | v n0 ... | golden | golden (fails elsewhere) |
| x19 | assign lhs before, assign lhs after | k0 v k1 | v k0 k1 | golden | golden |
| x20 | wildcard first construct, item later | v BUS | v BUS | v BUS | v BUS |
| x21 | item import, then wildcard of p later | BUS v n1 m1 | not | golden | golden |
| x22 | block import and function-body import of p | v BUS | v BUS | v BUS | v BUS (fails elsewhere: pass 670's) |
| x23 | block import and header import of p | v BUS | v BUS | v BUS | v BUS |
| x24 | package r exports p::cfg, block import of r | BUS v | v BUS | BUS v | BUS v (fails elsewhere) |
| x26 | chain p, q, r; q at module scope; block import r | equal | equal | equal | equal |
| x27 | leaf with own block import, instantiated twice; parent with its own | equal on verified | not | golden | golden |
| x28, x29 | an interface holds the construct | `k0 v k1` on the interface | no v on the interface | same | same (forwarded wires not hoisted on interfaces: another cause) |
| x30 | an include before the instance | BUS v | v BUS | BUS v | BUS v |
| x31 | instance in an included file AFTER the construct | v n0 m0 | v n0 m0 (STRICT_EQUAL) | n0 m0 v (CMP_FAIL): BREAK | v n0 m0 |
| x32, x36 | instance in an included file before the construct | n0 m0 v | v n0 m0 | v n0 m0 (gap) | n0 m0 v |
| x33 | the construct written by a macro after the instance | BUS v | v BUS | v BUS (gap) | BUS v |
| x34 | the instance written by a macro after the construct | v n0 m0 | same | same | same (fails elsewhere) |
| x35 | macro defined above the module, expanded between instances | n0 m0 v n1 m1 | v n0 ... | base (gap) | golden |
| x37 | x33 with the macro expanded first | v BUS | same | same | same |
| x38 | w31 with the include first | v BUS | same | same | same |

Coverage: golden puts a wire before block-spliced wires in 15 of the
implementer's cells and in 24 of mine (x01 to x05, x07, x10 to x19, x21,
x24, x27, x30, x32, x33, x35, x36). The moved patch reproduces 13 + 21
(x36 only by accident: the include file's line 1 is below the construct's
line; x31 is the same accident the other way round). The verified binary
reproduces 14 + 24 (x15 by the placement of `v`; its list lacks golden's
second copies of na and mb, another cause). w31 is taken over; w21
(the `$dumpvars` scope wire) stays an abstention. That wire is the
module's own unbindable name `top` of `$dumpvars(0, top)`. Surelog mints it
in the same late-binding stream at the place of its call, so one rule
covers it. Ours mints it during process emission, after the net listing
is fixed, so neither law reaches it.

Cells with an object that neither golden nor the base has: 0 (idnew over
every cell of every grid, both views). Exit status 0 for every binary,
uhdm-dump and comparator on every cell except x25 (`export p::cfg` with no
import of it: slang rejects it, so the cell was dropped).

## lateWireSourceOrder792v grid (cases/Z; both views)

| cell | golden | base | verified |
|---|---|---|---|
| z01 ifc conn, then port actual | BUS y | y BUS | BUS y |
| z02 port actual, then ifc conn | y BUS | y BUS | y BUS |
| z03 ifc instance, port actual, conn | y BUS | y BUS | y BUS |
| z04 ifc conn, `wire d`, actual | d BUS y | d y BUS | d BUS y |
| z05 actual, `wire d`, ifc conn | d y BUS | same | same |
| z06 / z07 assign lhs after / before | BUS z / z BUS | z BUS | golden |
| z08 B1, actual, B2 | B1 y B2 | y B1 B2 | golden |
| z09 actual, conn, second actual | y BUS w | y w BUS | golden |
| z10 / z11 with a module-scope import | v BUS y / v y BUS | v y BUS | golden |
| z12 conn, actual, block import after | BUS y v | v y BUS (moved: y BUS v) | BUS y v |
| z13 / z20 gate output after / before | BUS o / o BUS | o BUS | golden |
| z14 / z15 in an interface | BUS z / z BUS | z BUS | golden (fails elsewhere) |
| z16 / z17 in a generate scope | on the gen_scope | no net | no net (another cause) |
| z18 a child with both kinds, twice; parent with both | golden on verified | not | golden |
| z19 module with ports | golden | not | golden |
| w20 the implementer's residue | BUS y | y BUS | BUS y, STRICT_EQUAL |
| y01 the master's held-out cell | BUS n0 m0 v n1 ... | v u n0 ... BUS | STRICT_EQUAL both views |

## 7. The master's y01 and y02

| cell | scope | golden | base | moved patch | verified |
|---|---|---|---|---|---|
| y01 | top | BUS n0 m0 v n1 m1 k1 u n2 m2 k2 | v u n0 m0 n1 m1 k1 n2 m2 k2 BUS | n0 m0 BUS v n1 ... | golden: STRICT_EQUAL both views |
| y02 | leaf | x lw0 u lw1 | x u lw0 lw1 | golden | golden |
| y02 | top | n0 m0 BUS n3 m3 | n0 m0 n3 m3 BUS | base | golden |
| y02 | gen scope g | gn1 gm1 gn2 gm2 | none | none | none (another cause: the generate scope's implicit nets are not written) |

No order leaves golden's where the base had it.

## Switch-off identity

| switch set | cells (both views) | result |
|---|---|---|
| `R11U792_OFF=1` | 86 x 2 | base bytes on all |
| `R11U792_SPLICEPOS_OFF=1` | 86 x 2 | base bytes on all |
| `R11V792_OFF=1` | 86 x 2 | moved patch's bytes on all |
| `R11V792_SPLICECU_OFF=1` and `R11V792_LATEWIRE_OFF=1` | 86 x 2 | moved patch's bytes on all |
| `R11V792_SPLICECU_OFF=1` alone | 86 | moves exactly x31, x32, x33, x35, w31 |
| `R11V792_LATEWIRE_OFF=1` alone | 86 | moves exactly y01, y02, z01, z04, z06, z08, z09, z10, z12, z13, z14, z18, z19, w20 |
| the row, `R11U792_OFF=1` | 1 | base bytes |

## 6. Neighbours

Every case of passes 452, 460, 418, 783, 670, 787, 219, 240, 243, 38,
696, 309, 119 and 11 and their verifiers (696 and 309 for the
connection-site wires, 119 for the late-binding mints, 11 for the
connection lists), and every case under tests/probe and tools/probe whose
source holds an import inside a begin block: 1556 cells, both views
(3112 cell-modes), base against the verified binary, golden from Surelog
per cell (93 cells whose names collide across directories were rerun in
their own output directories).

| result | cells |
|---|---|
| base bytes, both views | 1534 |
| moved, to STRICT_EQUAL both views | 13 implementer's W cells (copies found by the import grep), tools/probe/v11u787repro/cases/R/w08 (the implementer's w32), tools/probe/v11u696repro/cases/M/m09_implicit_net_between |
| no database with either binary (slang rejects the source) | 7 |
| a cell with an object neither golden nor the base has | 0 |

m09 is the 696 verifier's named abstention "implicit net of a plain
actual not in source order" (golden `k y sc kw arr`, base `k y kw sc
arr`): § lateWireSourceOrder792v takes it over (copied as
tests/probe/v11u792repro/cases/Z/m09_v696_implicit_net_between); with
`R11V792_LATEWIRE_OFF=1` the cell gives the base's bytes.

## 8. Gate

A run of the surelog and uhdm2rtlil stages on the verified binary before
the gate (the master asked for it: the order of nets is read on every
row): both `regressions=0 conversions=0 changes=0`.

Prediction, written before the gate (stages probe, surelog, uhdm2rtlil,
svtests; verified binary md5 714f262eee59706f1ef2b0deca393cd5):
- probe: regressions=0, conversions=0, only-fresh=71 (the implementer's
  24 cases and my 47: X 27, Z 18, W 2);
- surelog: regressions=0, conversions=0, changes=0;
- uhdm2rtlil: regressions=0, conversions=0, changes=0;
- svtests: regressions=0, conversions=1 (uvm_wait_for_signal DIFFERENT to
  EQUAL).

The gate on the verified binary (frozen copy, stages probe, surelog,
uhdm2rtlil, svtests) exits 0 and matches the prediction:
- probe: `regressions=0 conversions=0 changes=0 only-fresh=71 only-committed=0`
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- svtests: `regressions=0 conversions=1 changes=0`, the one line
  `CONVERSION generated/uvm-examples/uvm_wait_for_signal.sv: DIFFERENT -> EQUAL`

Content scan of the gate against the control sweep of the base
(`scripts/content_scan.sh`, strict comparator built against UHDM v1.96):
61980 pairs with other bytes; 61907 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the
probe case t07 and the sv-tests tnoc row, as in every scan), 71
ONLY_SWEEP: the 71 fresh cases (24 of the implementer, 47 mine). No row
outside the pass's own cases moved its content: every UVM row, the
Surelog-suite UVM rows (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave,
Scoreboard, BlockPackageImport) in both modes and every open row keep the
base's content. The converted row is equal and keeps no database. No
uhdm2rtlil row's database moved, so no downstream verdict can move.

## Residues

| cell | first difference | ground |
|---|---|---|
| W/w21 (implementer's) | `$dumpvars` scope wire `top` after `v` | abstention: minted during process emission |
| W/w11, w12, w25 (implementer's), X/x22 | import_typespec and begin wrapper of a subroutine-body import | pass 670 |
| W/w13, X/x08, X/x09 | a generate scope's import | pass 783 |
| X/x10, y02, Z/z16, Z/z17 | the generate scope's implicit and connection-site nets are not written | another cause (named only) |
| X/x15 | golden's second copies of an instance array's actual wires | another cause |
| X/x28, X/x29, Z/z14, Z/z15 | an interface holding the construct or the wires: golden writes the interface's nets on the instance (`work@top.h.v`), ours on the definition | another cause (the order is golden's in z14 and z15) |
| X/x18 | `default_nettype tri`: vpiNetType 4 in golden, 1 in ours | another cause (the order is golden's) |
| X/x24 | a package that exports another's class: parents of the class's assignments | another cause (the order is golden's) |
| X/x34 | a macro-written instance: golden's vpiHighConn of the port | another cause (the order is golden's) |

No Surelog bug was found.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head; the verified patch applies
on it without conflict and src/ModuleEmit.cpp and
src/law/LawState.h are the verifier's byte for byte. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0:

- The 71 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  y01 and y02 of the verifier's item 7). z01 (three instances
  with implicit actuals, continuous assignments with implicit
  left sides, an initial whose nested named block imports one
  package, an always importing a second, a final importing the
  first again, an interface instance's connection wire first):
  from failing `uhdm-cmp` to STRICT_EQUAL in both modes; the
  delivered law alone left the connection wire behind the first
  implicit wires, the verifier's third law puts it first as
  golden does. z02 (a leaf module with its own block import
  between two instances; a top with a module-scope import, a
  generate block holding instances around an importing initial,
  an interface instance after it): the net order of the leaf and
  of the top is golden's; the cell still fails `uhdm-cmp` on the
  generate scope's implicit nets, which ours does not write
  (named in the residues). No reached key above golden's and the
  head's count, none of golden's objects lost.
- 112 further held-out cells of passes 745 to 790 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view: Surelog dies
  there, as before).

### The landing gate

One full gate for passes 792 and 791 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: uvm_wait_for_signal of
sv-tests from DIFFERENT to EQUAL, and its 71 cases fresh and
EQUAL; no row of the probe, Surelog, uhdm2rtlil and downstream
stages changes status (the gate's other sv-tests conversion is
pass 791's).

Content scan against the head's sweep: beside both passes' cases
and conversions, 425 databases change bytes and read equal; all
are pass 791's (the instance of typespec copies, which the scan
does not read: its verifier measured the same 371 probe cases and
54 suite databases per object); on the binary of this pass alone
the verifier's scan showed no row outside the pass's cases.
