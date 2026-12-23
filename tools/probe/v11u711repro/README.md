# Pass 711, verifier (v11u711repro)

Verdict: **ACCEPT** for § pvMemberReadPatTsNamed711 (`R11U711_PVMEMBERREADTS_OFF`),
no fix. Every reference the law writes, in every cell of the implementer's
grid, the master's four held-out cells, my held-out grid and the two moved
probe cases, in both modes, has a twin in golden: the same name (the port
view's full name), the same parent object (kind and location), the same
actual typespec. The law writes no reference golden lacks.

Base d0e4167b2; the implementer's tree was verified in place, not rebuilt
from the patch. The first build after the implementer's comment edit
produced a binary byte-identical to the implementer's final binary
(md5 52c91c37...). That binary is the verified binary.

## The master's break (items 1 and 2) is the base's surplus, not the law's

The master read the keys `ref_typespec ^constant` and `ref_typespec ^operation`.
The idlist key does not name a reference, so I keyed every reference by
(name, parent object line, actual line) and compared golden, base and patched.

**y01** (three-level struct, three localparams and a header parameter, two
instances, a port handed on through two levels), default and elaborated
modes alike:

- The law adds 20 references: one per view on the C pattern operation (8:41,
  `q::cfg_t`) and three on the end constants (W 5:41 int, tag 5:57 logic,
  N 5:67 int). The views are `work@top.m0.ch`, `m0.l.ch`, `m1.ch`, `m1.l.ch`
  and `l2.ch`.
- All 20 are golden's, by name, parent and actual. Golden has 0 of them that
  the patched output lacks.
- The constant count is golden 29, base 20, patched 35. The surplus is 10 of
  the base's references: each view's `DW` (9:32) and `TG` (11:31) param_assign
  has its own folded Rhs constant with a reference named by the view. In
  golden that Rhs IS the pattern's leaf constant (5:41, 5:57): the object is
  shared, and its only reference is the one the law now writes.
- The operation count is golden 7, base 4, patched 9. The surplus is 2 of the
  base's references: the home views `work@top.a` and `work@top.b` name the
  inner `lvl_t` operation's reference (5:31, 6:31), where golden leaves it
  unnamed.

**y03** (an interface array, generate-for and generate-if instances):

- The law adds 6 references in the default mode: the C operation (7:41) of
  each of `ga[0..1].l.ch`, `gi[0..2].l.ch` and `gn.l.ch`. In the elaborated
  mode it adds 12 operation references (golden writes 3 per view; we write 3
  per view) and 12 constant references. All are golden's.
- The base's 12 equalled golden's 12 by count only. 6 of them are base
  surplus: the home views `arr[0]`, `arr[1]`, `gi[0..2].c` and `gn.c` name the
  inner `in_t` operation (4:31 / 5:31). The base lacked golden's 6 port-view
  references.
- Elaborated mode: golden 44, base 32, patched 50. The surplus is the same
  base kind, 2 per generate instance.

So the "key above golden's and the base's count" has a name: it is the
base's surplus, carried by objects the law does not touch. Its two named
residues are R1 and R2 below.

## Items 3 to 8

**3. The implementer's idnew=1 cells** are the same in both modes.

| cell | the law's object (golden's twin) | the base's surplus that carries the count |
|---|---|---|
| g14, q01 | `work@top.c.sub` ref on the C operation 6:45, `cfg_t` | `work@top.sub` (home view) ref on inner operation 4:37, `bus_t` (R2) |
| p06 | `work@top.c.sub` refs on constants 4:44 and 4:53 | `work@top.c.sub` and `work@top.sub` refs on the localparam's own Rhs constant 8:32, with the localparam's int type, where golden's Rhs is the leaf (R1) |
| p08 | `work@top.c.sub` ref on constant 4:44 | `work@top.c.sub` ref on 7:33 `$clog2` folded Rhs (R1) |

**4. y02 and y04.**

- y02: golden types the four end constants of the view `l.ch` (X 4:31, Y 4:37,
  S enum 4:43, arr 4:52). The law types all four, reading them through a sum,
  `$clog2`, a conditional, an element select, an enum member and a plain
  member.
- y02, the gap: golden names the outer operation (6:41) and the law does not.
  The struct is flat, and the base's operation already holds an unnamed
  reference, which the law keeps (A line 1).
- y04, plain view `p0.ch`: the law writes C.W, U.W and U.k, all golden's.
  Golden also names the two outer operations; the structs are flat (A line 1).
- y04, modport view `p1.ch`: golden types 5 constants and both operations
  there. The law abstains on modport views. Cells m01 (flat, modport) against
  the implementer's q02 (nested, modport) show that golden types a modport
  view's leaf for a flat struct and not for a nested one (A line 2).
- y04, `p2.ch` (an instance overridden by a pattern): the base's view holds
  the override folded to a constant with the home Lhs, where golden holds the
  default pattern. The law abstains (A line 5).
- y04, the module `holder` (a module, not an interface): nothing is written,
  in golden or in ours.
- The implementer's p07 (a modport view of an overridden instance): golden
  types the end constant 4:44 there. The law abstains on every modport view
  (its `connMp9.empty()` guard).
- Cell a04 (a plain port with the modport only on the connection `.lk(k.rd)`):
  the law fires there, and golden agrees (2 references, both twins).

**5. The B pairs**, rerun on both binaries in both modes. Each pair's two
dut.sv files differ in the named property only, and golden differs across
each pair:

- p01 / p14: p01 types the view's operation 6:45 and constant 4:44; p14 types
  neither.
- g14 / g13: g14 types both; g13 types none.
- g12 / g15: g12 types constant 3:37; g15 types constant 3:44.
- q01 / q02: q01 types constant 4:44; q02 leaves it bare.

All four are kept. The stamp writes only into objects of the recorded view:

- On every cell, `pn.diff` holds no removed line.
- Every added hunk lies inside a port-view `interface_inst`, never inside a
  home view, a module or a package (`hunkowner.py` on p02, p03, y01, y03 and
  y04).
- Every added reference carries a port view's name.

**6. Switch-off identity.** `R11U711_OFF=1` and `R11U711_PVMEMBERREADTS_OFF=1`
each give the pristine binary's bytes on 88 of 88 cell runs and 32 of 32
suite-row runs. Exit status is 0 on all of them.

- Cells (44, both modes): the implementer's 23, the master's 4, my 13 + 2,
  grid2 and x02.
- Suite rows: 18 rows hold an interface with a struct-typed parameter
  (surelog 4, uhdm2rtlil 14; listed through fence.py), run in both modes. 4
  runs are slang rejects that write no output (iface_port_localparam,
  iface_array_port_struct_param_count), which leaves 32 runs.
- The verified binary itself differs from pristine on 68 cell runs and on 2
  row runs (GenForIfaceLocalparamNestedGen, both modes).

**7. GenForIfaceLocalparamNestedGen.**

- It still converts on the verified binary: uhdm-cmp equal and STRICT_EQUAL
  in both modes (551 / 459 objects).
- Object counts: total golden/base/patched 447/401/403 (default) and
  367/319/321 (elaborated). Golden's objects missing: 59 to 57. Beyond golden:
  13 to 13 (default) and 11 to 11 (elaborated). idnew = 0.
- `unreach` reports no unreached object in any of the three files. The
  implementer's "golden's unreached objects" is imprecise: the remaining
  distance is in objects the comparators do not read.
  - Golden's per-reference typespec copies: 8 `bus_t` and 3 `cfg_t`
    struct_typespecs, 9 int_typespecs and 9 typespec_members with their
    references.
  - Parent-kind differences on the same objects: for example the leaf
    constant 15:33, whose parent in golden is another operation or none,
    and in ours a param_assign.
- r11u162verify cx/x02 converts. It is the law's own shape: a plain port and
  a localparam reading `CFG.BUS.DAT` of a nested struct.
- r11u1repro/grid2 moves toward golden. Its plain views gain golden's
  operation and leaf references (4 added, all twins). It is the law's shape
  on an UNPACKED struct, an axis the implementer did not vary. My v04 confirms
  it: an unpacked struct, 2 twins.

## Held-out grid (my cells, both modes; every cell legal: no `SNT:`/`ERR:` in Surelog's log, no `error` in slang's)

Axes and the cell that flips each:

- where the read stands: a function body (a03); `$bits` of a struct member
  (a01); a struct-valued localparam (a02); a header parameter, default (a07)
  or overridden at the instance (a06)
- value forms: a positional pattern (a08); unsized `'d64`, `'1` (a09); a
  `default:` key (a10); a cast `int'()` and `32'()` (a13)
- two struct parameters (a11)
- the port form: modport on the connection (a04, v02); a generic
  `interface` port (a05, v03)
- the user module in a generate-for of three (a12, v01)
- an unpacked struct (v04)
- a header parameter read with two views (v05)
- modport views: flat struct (m01); a plain view before a modport view
  (m02)
- names: every name differs from the implementer's (`link`, `lk`, `T`, `LN`,
  `LEN`, `cf`)

| cells | references added / golden twins | idnew (both modes) | verdict P→N (default; elaborated) |
|---|---|---|---|
| a01 a02 a13 | 1, 1, 3 / all | 0 | CMP_FAIL→CMP_FAIL |
| a03 a06 a10 | 0 | 0 | same bytes |
| a04 a05 a07 a11 | 2 each / all | 1 each, base surplus R2 | CMP_FAIL→CMP_FAIL |
| a08 a09 | 2 / all | 0 | CMP_FAIL→CMP_FAIL |
| a12 | 6 (elaborated 12) / all | 2, base surplus R1 and R2 | CMP_FAIL→CMP_FAIL |
| v02 v03 v05 | 2, 2, 4 / all | 0 | CMP_FAIL→STRICT_EQUAL (both modes) → tests/probe/v11u711repro |
| v01 | 6 (12) / all | 0 | CMP_FAIL→STRICT_EQUAL; elaborated STRICT_NOTEQUAL fullname (law 130's generate boundary, as p03) |
| v04 | 2 / all | 1, base surplus | CMP_FAIL→CMP_FAIL |
| m01 | 0 | 0 | same bytes (A line 2) |
| m02 | 2 / all (only the plain view `a.sub`; golden leaves the modport view `c.sub`'s leaf bare too) | 0 | CMP_FAIL→CMP_FAIL |

Coverage (default mode, every cell of the four grids and the two moved
probe cases): golden writes port-view references on operations or constants
the base lacks in 43 cells; the law writes some of them in 39 and all of
them in 30. What it leaves: the A lines (flat outer operation g12 g15 p13
y02 y04; modport views p07 m01 y04 and grid2's `a1.q`, `g.a6.q`, where
golden types two of its three modport views of an unpacked struct; the
overridden header parameter a06; the `default:` pattern a10; the positional
pattern's inner operation a08) and two shapes outside the law (a13: golden
types the cast operations `int'()` and `32'()` of the localparam's Rhs in the
view; a01: a variable's range operation).

## Residues

The law's own, in `CLAUSES`, ranked by the cells they hold:

1. A flat struct's outer operation already holds the base's unnamed
   reference; golden names it (g12, g15, p13, y02, y04).
2. A modport view of a flat struct's default value: golden types the leaf
   (m01, y04 `p1.ch`).
3. A header parameter overridden at the instance (a06).
4. A `default:` pattern (a10).
5. An instance overridden by a pattern; another producer's view (y04
   `p2.ch`).
6. A positional struct default: golden names the inner operation's
   reference too (a08).

The base's, which carry the key counts above golden's:

- R1: a member-read localparam's Rhs in a port view is a folded constant of
  ours with its own view-named reference. In golden it is the pattern's leaf
  constant itself, shared.
- R2: a home view names the inner pattern operation's reference, which golden
  leaves unnamed.

## Gate: written prediction before the run

Stages probe, surelog, uhdm2rtlil and svtests, on the frozen verified binary:

- probe: conversions=1 (r11u162verify cx/x02 in the default mode, as in the
  implementer's gate); only-fresh=10 (the implementer's 7 cases and my 3, v02,
  v03 and v05); regressions=0.
- surelog: conversions=2 (GenForIfaceLocalparamNestedGen, default and
  testflags); regressions=0.
- uhdm2rtlil: no mover.
- svtests: no mover.
- Content scan against control/d0e4167b2: the converting row (2 pairs), the
  probe conversion, the 10 new cases and r11u1repro/grid2 (both modes, toward
  golden). With heavy.sh on the main checkout's corpus (since 2026-12-13
  08:45), no checkout-path noise.

## Result (filled after the run)

See the final report; the numbers there are copied from the gate's log and
the scan's output.

No independent second verifier ran; the master's held-out cells are the
second reading.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 710 (the
state header merged by taking both sides whole; the sources
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the two
cases of the first clause pair, default and `-elabuhdm`: every run
exits 0, every cell is nearer to golden by order-free distance and
holds more of golden's objects, no new object is unreached or
without a parent. Distance of the dumps to golden (base to
patched; golden's objects missing), default mode, then the
elaborated mode:

| cell | default | `-elabuhdm` | verdict |
|---|---|---|---|
| y01 two levels of interface ports, two instances, a nested struct | 1876 to 1776 (269 to 257) | 1885 to 1785 | CMP_FAIL |
| y02 the read through a sum, `$clog2`, a conditional, an element select; an enum and an array member | 420 to 410 (64 to 60) | 424 to 414 | CMP_FAIL |
| y03 an interface array, a generate-for of three, a generate-if | 1291 to 1207 (195 to 189) | 1532 to 1364 (207 to 189) | CMP_FAIL |
| y04 a plain port, a modport port, an instance overridden by a pattern, a module-local struct | 457 to 422 (75 to 70) | 433 to 398 | CMP_FAIL |

Named counts, as the verifier's items 1 and 2 read them object by
object: in y01 the key `ref_typespec` under a constant stands at
35 where golden has 29 and the base 20, and under an operation at
9 where golden has 7 and the base 4; in y03 under an operation at
18 where golden has 12 and the base 12 (elaborated 50, 44, 32).
Every reference the law writes there is golden's by name, parent
and typespec; the counts above golden's are the base's two
surpluses (R1, a folded constant of its own per view for a
localparam whose value golden shares with the pattern's leaf; R2,
a named reference on the inner operation of the home view), which
stood where golden's references were missing and now stand beside
them. The clause pair reads as the law states (CMP_FAIL to
STRICT_EQUAL on the read, STRICT_EQUAL unchanged without it).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog GenForIfaceLocalparamNestedGen converts
(default and testflags); the open probe case x02 of pass 162's
verifier converts; 10 new probe cases, all EQUAL; uhdm2rtlil, the
downstream stage and sv-tests: no mover. Content scan against the
sweep of the previous head: those rows and the open probe case
grid2 of pass 1, which the law moves nearer; every other database
is identical.
