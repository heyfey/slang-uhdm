# v11u662repro: the verifier of pass 662

Verifier of pass 662 (implementer: tools/probe/r11u662repro) on the matrix
slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4, base 6826e315c (the
implementer's patch applied with `git apply -3`; LawState.h merged, both
sides kept). Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Verdict per law

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § ansiNamedTypeHeadLast662 | ACCEPT-WITH-FIX | an UNSCOPED integral-vector typedef (`typedef logic [3:0] t_t; module top(t_t a, t_t [1:0] b, input logic c)`, the master's landing cells a01 a08 a10): golden's signals are logic_var / packed_array_var, ours the base's logic_net; the law moved the nets into golden's order with the wrong kind and the dump read FURTHER (113->125, 193->203, 133->145 / 223->235 lines, both modes; object lists unchanged). My own grid had k_vec (nearer) and missed it: my dump column was the dump's exit status, not a distance | § namedHeadLastVecAliasBare662v (`R11V662_VECALIASBARE_OFF`, EmitHelpers.h): the law abstains for an unscoped TYPEDEF name whose element, packed dimensions stripped, is a scalar bit or a predefined integer; a type parameter (`parameter type T = logic [3:0]`, lc662 a06: STRICT_EQUAL with the law) and a packed array of a struct (`typedef S [1:0] SA`: AV k_sa, AW b_sa nearer with the law) keep it; the scoped name keeps it (AV kq_vec equal) |
| § bareAnsiTdDimsKeptUnscoped662 | ACCEPT-WITH-FIX | (1) a PROGRAM's port list: golden writes no signal for the port; the law's packed_array_var tree stood four objects further from golden than the base's struct_net; (2) written dimensions over a packed-array typedef (`SA [2:0] b`): golden's var refers to P::SA with no range, the law wrote both ranges and an element, six objects further | § bareAnsiTdDimsProgram662v (`R11V662_BAREDIMSPROG_OFF`), § bareAnsiTdDimsArrayAlias662v (`R11V662_BAREDIMSARR_OFF`): the law abstains there |
| § arrayElemWrittenConnWhole662 | ACCEPT-WITH-FIX | no cell broke, but the sweep's check read five fields (HighConn, parent, two actuals, operands): a range bound, an index, a base, path elements, call arguments were unread, the crash shape of pass 657 | § arrConnWholeSweepRefProof662v (`R11V662_SWEEPREF_OFF`): the listener proof below |
| § modArrUdpShapedNoDefListing662 | ACCEPT | nothing (implementer's pairs plus the def view of 49 IV cells) | - |
| § modArrListWrittenActual662 | ACCEPT | nothing (same) | - |
| § ifaceOrderedConnKeepsRefModule662 | ACCEPT-WITH-FIX | an interface-ARRAY element actual (`ch #(.K(2)) u (ta[1], r, o[0])`): one NEW unreached `ref_obj 'ta[1]'` in both modes (the base leaves the same object in the named twin) | § ifaceElemRefLeftoverErase662v (`R11V662_IFELEMREF_OFF`): the replaced ref_obj is recorded and erased by the sweep under the same proof |
| § ifaceOrderedLowConnAtActual662 | ACCEPT | nothing; `.*`, `.name`, named and udp-shaped lists keep the base (30 cells) | - |

## The sweep and why nothing refers to what it erases

`arrConnWholeSweep662` (uhdm_main.cpp, after 648v's sweep, before 650's
drain and 657's GC) erases the unreached objects in the span of an actual the
law emitted, whose parent is reached, absent, or an unreached port holding it
as HighConn, with everything unreached below them by parent and their
unreached operands. § arrConnWholeSweepRefProof662v replaces the five-field
check: (a) a REACHED port holding a dropped HighConn makes the sweep abstain;
(b) the HighConn of the unreached ports holding one is cleared; (c) a
UhdmListener walk from every unreached object that stays, which follows every
field the model has AND the parent, must meet no dropped object, or the
HighConns are restored and the sweep abstains whole. Reached objects reach
only reached ones (a dropped object is unreached by construction), and a
child of a dropped object that stays would reach it through its parent, so
nothing that is saved points at an erased object. Erased: 1164 objects in 69
elaborated cells of the grids, never an abstention, bytes identical to the
implementer's sweep in every cell. The drain of pass 650 reads only
struct/union typedef listings recorded at their declaration, never an
expression in a port actual's span.

## Grids (both modes; exit status first, then all objects and the unreached)

Runner: scratch cell.sh (golden by Surelog -parse [-elabuhdm], pristine,
patched; idlist of all three; unreach of ours; counts per key). Columns:
tot=golden/base/patched, un=base/patched unreached, newU, rbg=reached objects
beyond golden base/patched, idnew = keys above both golden and the base.

| grid | cells | axes | result on the verified binary |
|---|---|---|---|
| implementer's 74 (rebase check) | 148 | - | 64 STRICT_EQUAL per mode as reported; base exits 4 on 20 per mode, ours 0; newU only the moved LowConn span key (count equal); identical to the implementer's binary after the fixes |
| AV (port laws, held-out) | 52 x 2 | type source ($unit, package bare after header import, qualified, typedef of typedef, type parameter, class), kind (struct, enum, union, vector, packed-array typedef), dims (none, one, two packed, unpacked, both), position (first, last, after output, continuation, after an interface port, two named), kind (var, wire, directed, inherited output), default value, body, twice, generate-for of three and generate-if (bare and qualified), sized/unsized/parameter bounds, interface and program lists, non-ANSI, interface port | 14 moved to STRICT_EQUAL; $unit cells stay CMP_FAIL on the base's $unit typespecs (rbg never rises); in_prog fixed (rbg 31->31) |
| AW (port laws, package template) | 26 x 2 | as above with every type from a package | 14 STRICT_EQUAL; b_prog/b_prog_a, b_sad fixed (back to the base); residues b_sa b_saq b_wire b_wireq b_iface b_unp |
| IV (instance arrays) | 60 x 2 | size 1 2 4, ascending, ranges from parameters, select, indexed part select up/down, concatenation, unary/binary/nested operation, sized and unsized literal operands, sized and unsized literal actuals, cast, system call, function call, conditional, bit select, whole, hierarchical name, named/ordered/`.*`, unconnected, output select, overrides named/delay/three, generate-for of three (select, op, sized, unsized), generate-if (literal, parameter), parent instantiated twice, array of arrays, interface array, broadcast | exit 0 where the base exits 4 (38 cells); 29 STRICT_EQUAL both modes; residues op_prm prmsel ips gifprm (same objects as the base's named rule or K); newU 0 everywhere |
| RV (interface connections) | 30 x 2 | ordered without and with override (named, delay1, three values), empty terminal, operation first, one and two terminals, named, `.*`, `.name`, modport, generic interface, interface-array element, two interface ports, interface last, generate-for of three, generate-if, interface instance in the generate, twice, instance array, interface with an interface port | 15 moved to STRICT_EQUAL; named/`.*`/`.name`/udp-shaped unchanged; newU only the moved LowConn key in elaborated cells; ifarr_elem fixed (newU 1 -> 0) |

What every cell shares and the cell that flips it: one top module (twice:
AW b_twice, IV twice, RV twice); the child unparameterized (AW b_param, IV
ovr_*, RV ord_named_ovr); one file (not varied); `--nobuiltin` (the gate runs
the suite rows without it).

Parent records (`uhdm-strictcmp --parent 3`, golden vs ours, moved cells):
only import_typespec, struct/logic/int typespec, parameter and a range
constant (an15) parents of the base's typedef sharing; no object a law writes.

## Open targets read by all objects

| row | mode | golden | base | patched | reached beyond golden base/patched |
|---|---|---|---|---|---|
| instance_array_port_slice | default / testflags | 401 / 317 | 358 / 274 (exit 4) | 412 / 328 | 0 / 18 |
| iface_actual_named_like_child_port | both | 662 / 578 | 643 / 559 | 654 / 570 | 16 / 14 |
| iface_array_port_elem_member_elem_read | both | 625 / 541 | 615 / 531 | 615 / 531 | 23 / 23 |
| ansi_grouped_typedef_port_dims | both | 362 / 278 | 369 / 285 | 381 / 297 (STRICT_EQUAL; the excess is unreached, base's 23) | 10 / 3 |

instance_array_port_slice: the 18 beyond golden are residue K, all reached,
none unreached: golden's six `ref_obj NUMWAYS` in the select bounds are our
six folded constants (renamed objects), each with a ref_typespec and an
int_typespec golden's ref_obj has not (12), and golden's implicit `logic_net
NUMWAYS` of the child definition is missing (J). The base exits 4 on the row.

## Switch-off identity (before each gate)

Every probe case of the worktree (49198 at the base plus the 71 cases of this
verifier), cwd = case directory, `dut.sv --single-unit --nobuiltin`:
`R11U662_OFF=1` writes the pristine binary's bytes in 49269 of 49269, and
`R11V662_OFF=1` writes the implementer's binary's bytes in 49269 of 49269.
The implementer's 74 cells, both modes: identical verdicts and counts to the
implementer's binary (the four fixes fire in none of them).

## Cases

- tests/probe/v11u662repro/cases: AV (15, with tparam_vec, lc662 a06), AW (13), IV (29), RV (15): moved by
  the pass, STRICT_EQUAL in both modes on the verified binary (RV
  ifarr_elem_noovr: equal before and after, the fix's pair).
- tools/probe/v11u662repro/cases: residues AV vab_first vab_import vab_inh vab_directed (lc662 a01 a08 a10 a02), AW b_prog_a b_prog b_sad b_sa b_saq
  b_wire b_wireq b_iface b_unp, AV in_prog, IV gifprm prmsel n_prmsel op_prm
  ips bcast_op, RV ifport_d star.

## Residues, ranked

0. The kind of an ANSI port typed by an UNSCOPED integral-vector typedef
   (AV vab_first vab_import vab_inh vab_directed, the implementer's an10
   an11): golden logic_var, packed_array_var with a logic_var element where a
   dimension is written; ours the base's logic_net. With the kind written,
   ansiNamedTypeHeadLast662 can take these back (its order is golden's).
1. K/J (IV gifprm, the implementer's ia07 ia08 ia25, instance_array_port_slice):
   a generate scope whose select bounds read a parameter; golden keeps the
   unbound ref_obj and gives the child an implicit net.
2. A `wire` header with a packed dimension (AW b_wire, b_wireq): golden keeps
   the dimension in both spellings; the base drops it for every undirected net
   header (bareAnsiPort9), the law leaves net headers alone.
3. Written dimensions over a packed-array typedef (AW b_sad) and the typedef
   alone (b_sa: the var's typespec; b_saq: scoped, the base's drop stays).
4. A program's port list (AW b_prog_a, AV in_prog): golden writes no signal.
5. An interface's own list (AW b_iface): golden packed_array_var, ours
   struct_var.
6. An operation operand that is a localparam (IV op_prm), a select bound from
   a localparam (IV prmsel, as the base's named twin n_prmsel), an indexed part
   select (IV ips): the same objects as the base's named rule writes.
7. IV bcast_op (`~a[1:0]` to a 2-bit port of each element, default mode
   STRICT_NOTEQUAL fullname): the base exits 4; elaborated equal.
8. Cause D (RV ifport_d), and the wildcard HighConn (RV star) of the base.

## Prediction of the gate's movers (written before the gate)

- probe: CONVERSION r11u283repro/.../b10_iface_port_positional (law L, as the
  implementer measured); only-fresh: the 64 cases of r11u662repro and the 71 (72 in the second gate)
  of v11u662repro, all EQUAL; no other change.
- surelog: no mover.
- uhdm2rtlil: CONVERSION ansi_grouped_typedef_port_dims default and
  testflags; bytes move (verdict stays) on instance_array_port_slice and
  iface_actual_named_like_child_port, both modes.
- svtests: no mover. No sv-tests file fires a traced law of the pass in a
  direct run (instance arrays, interface connections), and the pristine and
  verified binaries write the same bytes on every single-file row that both
  run; Tnoc, rggen and the multi-file rows are read in the content scan.

## The gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`): exit 0

    probe:      CONVERSION r11u283repro/cases/B/b10_iface_port_positional STRICT_NOTEQUAL differ:line(1) -> EQUAL
                regressions=0 conversions=1 changes=0 only-fresh=135 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: CONVERSION ansi_grouped_typedef_port_dims default CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION ansi_grouped_typedef_port_dims testflags CMP_NOTEQUAL -> CMP_EQUAL
                regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Every mover is predicted above; nothing else moved. This gate ran on the
binary before § namedHeadLastVecAliasBare662v (md5 a2efad97...); the master's
landing cells arrived after it, so the gate is run again below on the final
verified binary.

## After the gate: the master's landing cells (lc662, 22 cells, both modes)

Dump distance = lines of `diff` between uhdm-dump of golden and of ours (ids
stripped), base -> ours. On the binary of the first gate: a01 113->125, a08
193->203, a10 133->145 (223->235 elaborated) FURTHER; a02 a03 a04 a06 i02-i06
nearer; the rest the same; every run exits 0 (a07: Surelog gives no golden,
slang rejects it too, rc 3/3). After § namedHeadLastVecAliasBare662v: a01 a02
a08 a10 the base's bytes (same distance); a03 105->99, a04 93->2 (STRICT_EQUAL;
the keys above golden are the five unreached objects of the base, count
unchanged), a06 24->10 (STRICT_EQUAL) still nearer; f01-f06 unchanged;
i02-i06 nearer. The cost: the implementer's residues an10 an11 and AV k_vec,
and lc662 a02, were nearer by 12, 12, 14, 4 lines with the law (golden's order,
wrong kind) and now read as the base: the kind of a bare vector-typedef port
(golden logic_var / packed_array_var with a logic_var element, ours logic_net)
is the open rule, the residue below.

The dump distance over every cell of every grid on the final binary (632
runs): no cell further than the base except where the base exits 4
(`unsupported constructs: element select base`, its database lacks the
actual): IA ia07 515->591, ia25 535->587, IV prmsel 118->150, elaborated; the
reached objects beyond golden there (0 -> 12, 6, 16) are residue K, and
prmsel's ordered list is the base's own named twin n_prmsel object for object
(rbg 2/16 both).

## Switch-off identity on the final binary (before the second gate)

Every probe case (49198 at the base plus 72 of this verifier, default view):
`R11U662_OFF=1` = pristine bytes 49270/49270, `R11V662_OFF=1` = the
implementer's bytes 49270/49270, and the final binary = the first gate's
binary 49270/49270 (no probe case has an undirected header over a bare vector
typedef). Over the grids (both modes) the final binary differs from the first
gate's only on AV k_vec, lc662 a01 a02 a08 a10 and the implementer's an10
an11, each now the pristine binary's bytes.

## The second gate (final verified binary, same command): exit 0

    probe:      CONVERSION r11u283repro/cases/B/b10_iface_port_positional STRICT_NOTEQUAL differ:line(1) -> EQUAL
                regressions=0 conversions=1 changes=0 only-fresh=136 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: CONVERSION ansi_grouped_typedef_port_dims default CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION ansi_grouped_typedef_port_dims testflags CMP_NOTEQUAL -> CMP_EQUAL
                regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The same movers as the first gate (only-fresh 136: 64 + 72 cases).

## Content scan (first gate against the control sweep of 6826e315c)

343 rows moved in content: 135 ONLY_SWEEP (the new cases), the predicted
movers (probe b10_iface_port_positional; uhdm2rtlil ansi_grouped_typedef_port_dims,
instance_array_port_slice, iface_actual_named_like_child_port, both modes),
and 201 more rows: 157 sv-tests (89 chapter, 56 generated, 11 testbenches, 1
uvm), 36 uhdm2rtlil (the ibex family and prim_lfsr_perm, both modes), 9
Surelog rows (SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard), the
Tnoc rows (RAW_STRICT_EQUAL) and probe r11u123canon t07_nested_struct_dag16
(RAW_STRICT_EQUAL). Every one of the 201 plus Tnoc was rerun with the PRISTINE
binary on the row's own command line in this worktree: 199 STRICT_EQUAL to
the gate's database (canon walk), Surelog Tnoc and probe t07 byte-identical,
sv-tests tnoc STRICT_EQUAL by the raw walk (3216807 objects). They are
checkout-path rows: the change moves none of them. The second gate against
the first: 171 rows differ in bytes only (STRICT_EQUAL), sv-tests tnoc
RAW_STRICT_EQUAL, and the one new case; the final fix moves no suite row.

## Landing check (master, land-change 1a)

On the landing binary (this patch on the head after pass 651), 32
held-out cells in both modes (`landing/<cell>/dut.sv`): a01 to a10 the
port laws (a type name without a direction, with dimensions, scoped,
after a header import, after `input var`), i01 to i06 instance arrays,
f01 to f06 ordered interface connections, k01 to k14 crosses (an
instance array beside an anonymous enum variable of a generate block and
a `$bits` of a package alias in a range bound; an array in a
generate-for of three under a parent instantiated twice; a typedef of a
typedef; an interface array connected whole and by element; a non-ANSI
child with a modport port; an empty ordered connection; an array of a
module with an interface port; a two-dimensional instance array; an
actual written by element; an unsized parameter override). Every run
exits 0. Per mode: 6 cells from not equal to STRICT_EQUAL, 12 (default)
and 13 (elaborated) equal before and after, 3 nearer (a03, i02, i05),
the others at the base's bytes (among them a01, a08, a10 and k05: the
type name is a vector typedef, where the verifier's fix makes the head
law abstain); none further, no new unreached object. Two cells hold two
range constants above golden's and the base's count (a04, k03): golden's
reached constants beside the base's unreached copies under the same key,
reached objects beyond golden fall (2 to 0, 5 to 3).

The first clause pair of every law of both clause tables rerun (28
cells, both modes): every run exits 0, 16 convert per mode, no cell
further. In the elaborated view of the ordered interface connection
(RM rm02, RV ord_named_ovr) the base's one unreached reference of the
interface port is the same object at the actual's place (the low
connection law moves its location); the count of unreached objects is
equal (19 and 19 in rm02).

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: ansi_grouped_typedef_port_dims equal in both modes
(1469 of 1591). Downstream: ansi_grouped_typedef_port_dims from
EQUIVALENT to IDENTICAL; instance_array_port_slice stays EQUIVALENT
(our netlist now holds golden's four cells). Probe:
r11u283repro/cases/B/b10_iface_port_positional equal; 136 new cases, all
equal. Surelog suite and sv-tests: no row moved. Content scan against
the control sweep: the converted rows, the new cases and two open rows,
both nearer by object keys: iface_actual_named_like_child_port (51 to 36
keys from golden) and instance_array_port_slice (the base exits 4 with
43 of golden's objects missing; now exit 0, 7 missing and 18 beyond
golden, residue K).
