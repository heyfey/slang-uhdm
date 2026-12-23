# Pass 731, verifier (v11u731repro)

Base 47c7f0905 (scratch: head fb7c48180 plus pass 725's verified patch).  The
implementer's patch was verified in place in its worktree, the patch applied
and built (implementer's binary: md5 66212fda...).

## Verdict

| Law | Verdict |
|---|---|
| § tpOvrArgNotAUse731 (R11U731_OVRARGNOTUSE_OFF) | ACCEPT-WITH-FIX: the law parents the right object (golden's one struct, at the last value parameter), but every value parameter kept a surplus copy of its own beside it; the fix § tpStructOneObjectAllParams731v rebinds the readers to the one object, and § tpStructSkipsUnpackedArrayParam731v keeps the struct off an unpacked-array value parameter (master's k03 n4) |
| § tpOvrAnonCopyAtKeyword731 (R11U731_OVRCOPYKW_OFF) | ACCEPT (no break found; every copy it moves spans golden's keyword) |

StructParamPatternChildOverride converts in both suite modes on the verified
binary (STRICT_EQUAL default and testflags; also STRICT_EQUAL under
`-elabuhdm`, where the implementer's binary read STRICT_NOTEQUAL actual).
The master's cell k04 (the row's shape twice) now converts in both modes.

## The first question: which object does law 1 move?

Golden, read by reference binding (tool: an object lister that prints every
`ref_typespec` and the struct object it binds, with the object's parent
chain), on the target row's definition listing of `top`:

| object | golden | base | implementer | verified |
|---|---|---|---|---|
| struct parented at value parameter `INT` | 1 (read by `type_parameter it_t` AND `parameter INT`) | 1 (INT's own copy, read by INT) | 2 (INT's copy, and the type parameter's object law 1 parented there) | 1 (read by it_t and INT) |
| struct without a parent | 0 | 1 (the type parameter's, read by it_t) | 0 | 0 |

So law 1 parents golden's object (the type parameter's, which golden has at
the last value parameter), and the surplus is NOT the law's: it is the copy
every value parameter gets in pass 167's ground too (cells without any
override, base STRICT_EQUAL: golden binds `T`, `P` and `J` to ONE object,
ours gives P and J a copy each).  Neither comparator reads identity, so the
row read equal with the surplus.  Where it shows: the master's k04 `pa`
(`INT` then `OTHER`): golden's INT reads the object at OTHER, its members
named `work@pa.OTHER.S_SW`; ours had INT's own copy, `work@pa.INT.S_SW`
(STRICT_NOTEQUAL fullname, 2 objects).

The rule is therefore "do not keep the copy: bind every value parameter of
the type to the type parameter's object", and it is general (pass 167's
cells without an override hold the same surplus).  Written as
§ tpStructOneObjectAllParams731v (below); the copies lose their last
reader and leave with the collection.  Struct typespec counts per cell
(golden / base / implementer / verified), default mode:

| cell | golden | base | impl. | verified |
|---|---|---|---|---|
| target row (11:26 struct) | 5 | 6 | 6 | 5 |
| k04 pa (9:26) | 7 | 9 | 9 | 7 (by parent: OTHER, 2 ops, a.dut.it_t, op of dut, elab INT, elab OTHER = golden's) |
| k04 pb (15:26) | 5 | 6 | 6 | 5 |
| q03 (two value parameters + override) | 6 | 8 | 8 | 6 |

## Fixes (verifier)

### § tpStructOneObjectAllParams731v (R11V731_ONEOBJ_OFF; src/ParamEmit.cpp, drainShareDefParamTs, inside pass 167's registry loop)

Rule: in the definition listing, every value parameter declared with a type
parameter whose type is its written anonymous packed struct or union reads
the type parameter's one object, and so does every other reader of the
value parameter's copy (a constant initializer's reference, golden reads
the one object in both listings: W/w06 union).  Implementation: for each
value parameter whose reference reads a copy of the same aggregate (same
kind and start), the copy is mapped to the type parameter's object; after
the registry loop every `ref_typespec` reading a mapped copy is rebound.

Clauses (tools/probe/v11u731repro/CLAUSES):
- B: W/w01 (one value parameter, golden's object at P) against W/w02 (a
  second, J: golden's P reads the object at J).  One line apart.
- A (abstention): an object pass 167 leaves without a parent abstains.
  Golden still binds P to the one object there: W/w13 (a cast `T'(..)`:
  golden parents it at P, the rebinding alone would trade the base's copy
  at P for the unparented object, losing golden's key `struct ^parameter
  P`), W/w05 (a net `T v;`: golden at the net; pass 273's law parents ours
  after this drain).  Measured first without the clause: master's k01
  module `mi` (cast) lost the key, `md` and w05 converted.  Both kept as
  base bytes.
- A: a subroutine naming the type (W/w08): pass 167 does not register it.

### § tpStructSkipsUnpackedArrayParam731v (R11V731_ARRVP_OFF; same function, at pass 167's owner choice)

Rule: a value parameter declared as an unpacked array of the type
(`localparam T Q [2]`) does not take the struct; golden parents it at the
last value parameter declared with the bare type, at the type parameter
when there is none.  Pass 167 counted the array parameter as a user (its
type syntax names T), and law 1 made that reachable in the override form:
master's k03 module `n4` (`localparam T P [2]`, `arr #(.it_t(T), .A(P))`)
wrote the struct at P where golden and the base write it at T / nowhere
(the key the master found at 27:23).
- B: W/w16 (`T P`: at P) against W/w17 (`T P [2]`: at T), one line apart.
- B: W/w02 (`T P; T J`: at J) against W/w04 (`T P; T J [2]`: at P).
- A: a packed array `T [1:0] P` (U/u05): golden at T, ours unparented as in
  the base (pass 167 does not register the parameter).
It also corrects pass 167's own ground without an override (U/u01 `T P [2]`,
U/u06 `T P; T Q [2]`: base parented at the array parameter).

## The master's items

1. **k04** (default / elaborated): base STRICT_NOTEQUAL fullname (12
   objects differing), implementer STRICT_NOTEQUAL fullname (2: INT's
   members `work@pa.INT.S_SW` against golden `work@pa.OTHER.S_SW`),
   verified **STRICT_EQUAL** (809 / 886 objects).  Order-free distance
   367 > 369 (implementer) > 85 (verified); struct objects above.  The row
   converted and k04 did not because the row has ONE value parameter: the
   surplus copy sat at the same parameter as golden's object, so its member
   names matched; with a second value parameter the first one's copy named
   itself.
2. **k01** (one child, ten parents): order-free 1001 > 973 (impl.) > 437
   (default), 1033 > 1005 > 465 (elab); objects beyond golden 148 > 147 >
   61; golden's objects missing by key 52 > 51 > 67 (the rise is the
   surplus copies' member subtrees, which matched golden's per-instance and
   array copies by key; by parent chain the verified database holds every
   struct golden has that the base held: modules ma, mb, mc, me, mf, mg,
   mj now hold exactly golden's struct objects by parent; md (net) and mi
   (cast) keep the base's bytes by the abstention).  Per module first
   differing fields are the open causes listed under residues.
3. **k02** (instances and relays): golden's copies of the struct per child
   type parameter, module `par`: u0 1 per parent instance (2), u1 2, the
   generate ug 4 (2 iterations x 2 parents), relay r 2, inner (second relay
   level) 2; plus 1 at P (definition), 2 at the elaborated P, pattern
   copies.  Base: 3 unparented, none at u0/u1/ug/r, inner 2.  Verified: 2
   unparented (the per-child objects golden copies per instance: pass 709's
   relay law abstains on several instances, base bytes there), 1 at P,
   inner 2, pattern copies at golden's keyword span (law 2).  Module `one`
   (3 instances): verified holds exactly golden's objects (1 at P, 3 child
   type parameter copies, 3 elaborated P copies, pattern copies).  Distance
   1255 > 1253 / 1341 > 1331.  With R11U731_OFF and R11V731_OFF the bytes
   are the base's (switch table below).
4. **k03** (copy spans): every pattern copy the law moves spans golden's
   `struct` keyword (n1 four-line struct 8:26-8:32 at INT and SECOND, n2
   signed, n3 nested outer struct, n5 literal overrides); n4's key at 27:23
   (struct at P, golden at T) is gone (fix ARRVP).  Distance 617 > 595
   (impl.) > 615 / 616 > 594 > 590.  The rise against the implementer's in
   default mode is the dropped surplus (by parent, every struct object of
   golden's the base held is still there).
5. **Definition-only clause** of law 1: the pair C/c06 against C/c14 is one
   line (override against none).  The clause itself is shown inside c06:
   golden's definition listing has the struct at the type parameter
   (`work@top.T.a`), the elaborated child type parameter its own copy
   (`work@top.dut.it_t.a`); the implementer's first build (law on both
   listings) renamed the latter `T.a` (scratch p731 x_g2_c06n.txt line 78).
   Accepted as a clause measured within one cell (a listing is not a
   source property).
6. **TypeParamMemberAccess**: E/e01 golden writes the `'0` constant
   `vpiSize:8` at 4:14 (cont_assign `f = '0`); with `T` overridden by
   `logic [1:0]`, `f_t` is 4 + 4*2 = 12 bits and an unbased unsized `'0`
   takes the size of its context (IEEE 1800-2017 5.7.1, 11.6.1; the
   override replaces the type, 6.20.3): ours 12.  Surelog sizes by the
   default `logic` (4 + 4*1 = 8).  e10 (default `logic [2:0]`) 16, e11
   7: the default again.  The row's databases are byte-identical to the
   base's on the verified binary (gate below).
7. **Neighbours** (passes 146, 167, 273, 572, 691, 698, 708, 709, 714, 719,
   720, 725, tests and tools: 1767 case directories, both modes): 52 cells
   move, all by the verifier's rebinding (none by the implementer's laws);
   4 more are slang errors (no database on either binary).  No verdict
   moves: 26 STRICT_EQUAL stay STRICT_EQUAL, the rest stay as they were.
   By object: on every mover each key that moved went to golden's count or
   the surplus left; the order-free distance falls on 47 and rises on 5
   (r11u167 r13, r18, r25, v11u714 H1, H2, by 8 to 68 lines): on each the
   per-key table shows the changed keys at golden's count or a surplus
   removed (H1: every moved key now equals golden's), and the rise is the
   dump's generic lines that the surplus subtree matched against copies
   golden writes and we lack (param_assign left-hand copies, per-instance
   copies).
8. **The B pairs** (implementer's): C/c01-c02, C/c06-C/c14 and D/d01-R/d02
   are each one line apart; golden differs across each (c01 struct at P,
   c02 at the net v; c06 child copy only with the override; d01 copies at
   the keyword 5:23-5:29, d02 at the typedef 5:11-5:58).
9. **Switch-off identity** (both modes, 1876 case directories: the pass's
   cases, the master's cells, my cells, the neighbours): with R11U731_OFF
   and R11V731_OFF the verified binary writes the pristine binary's bytes on
   all 1872 that have a database (4 slang errors on both); with only
   R11V731_OFF it writes the implementer's binary's bytes on all 1872; with
   R11V731_ONEOBJ_OFF and R11V731_ARRVP_OFF together the implementer's
   bytes, and with all four law switches the pristine bytes (109 own cells
   each).  Suite rows with a body or header anonymous struct type
   parameter: Surelog StructParamPatternChildOverride, StructParamFieldRange,
   StructParamFuncBodyFieldCompare, StructParamPatternInitCast; uhdm2rtlil
   struct_member_typeparam_array, cva6_struct_param_field,
   struct_arrayfield_nested_read, relayed_typeparam_dependent_default,
   port_chained_type_param, packed_array_struct, cva6_equiv; sv-tests:
   none.  Judged by the gate and the content scan.
10. The gate and the scan: below.  No independent second verifier; this
    pass is the verify-pass of r11u731.

## Grid (verifier, held out; scratch cases T, K, Q, U, V, W: 55 cells, both modes)

Axes varied: number of value parameters of the type (0 to 3), their order
against an unpacked-array one, unpacked and packed arrays of the type,
initializer form (pattern, constant, another parameter, a cast), struct
against union, body `localparam type` against header `parameter type`,
module against interface, the override form (type only, type and value,
value from the second parameter), instances (1, 2, generate-for of 3,
generate-if), a net, a cast and a subroutine naming the type, a parameter
dependent member range (W) against constant ranges.  Every cell legal for
both tools in both modes (no slang `error`, no Surelog `SNT:`/`ERR:`),
exit status 0 everywhere.  Results (verified binary): every cell's
order-free distance falls or stays except where golden writes copies we
lack (array element copies u03, u04, u06, v05, v15, v16, w04; per-instance
copies v35, v37): there the dropped surplus had matched those lines; by
parent chain each of those cells holds every golden object the base held.
No idnew key (above golden's and the base's count) in any cell; no new
object without a parent; no new unreached object.

Converted (STRICT_EQUAL in both modes, base not equal in one at least):
target row, k04, q02, q03, q05, q06, v31 (elab), v33 (elab), v34 (elab),
w01 (elab), w02 (elab), w09 (interface), w11 (elab), w13b (elab), w16
(elab).

## The implementer's grid on the verified binary

g1 18 cells + g2 31 cells = 49, of which 2 are slang errors (b02, c15): 47
legal (the README's 16/31/60 counts were off; g3 11 and g4 3 more cells
for the E cases).  Default and elaborated: 13 STRICT_EQUAL stay, 18
STRICT_NOTEQUAL convert, 10 (elab 8) stay STRICT_NOTEQUAL, 6 (elab 8)
CMP_FAIL stay.  As on the implementer's binary.

## Residues

- Per-instance and per-iteration copies of a child's type parameter
  (k02 par, R/c04, c05, c13, d03, d07, d10, V/v35, v37): golden one copy
  per child instance, generate iteration and relay level; ours one
  unparented object (pass 709's relay law abstains).
- Array element copies (W/w03, w04, w17, U/u02, u03): golden writes a copy
  under every unpacked array typespec of the type; ours none.
- The param_assign left-hand parameter's copy (R/d08, r11u167 r25).
- Cast and net forms (W/w13, w05, k01 mi, md): abstained, base bytes.
- TypeParamMemberAccess: Surelog's size against the LRM (item 6).

## Predicted movers of the gate (written before it ran)

- probe: only-fresh the implementer's 19 cases and my 10 (EQUAL); the
  base's own only-fresh and conversions (pass 725's, as in the
  implementer's gate); no REGRESSION.  Rows of passes 167, 273, 714, 725
  whose bytes move stay EQUAL.
- surelog: StructParamPatternChildOverride default and testflags
  (conversions), LocalParamShadowsImport (the base's, pass 725).
  StructParamFieldRange, StructParamFuncBodyFieldCompare and
  StructParamPatternInitCast may move content (pass 167's ground) and stay
  STRICT_EQUAL.
- uhdm2rtlil: local_param_shadows_import (the base's); content may move on
  the rows listed in item 9 without a verdict change.
- svtests: none (no sv-tests source declares a type parameter with an
  anonymous struct or union default).

## Gate and content scan

Gate on the verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`,
exit 0 (golden cache: 7673 of 7675 runs served):

| stage | line |
|---|---|
| probe | regressions=0 conversions=3 changes=0 only-fresh=189 only-committed=0 |
| surelog | regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 |

Movers against the prediction: surelog StructParamPatternChildOverride and
LocalParamShadowsImport (both modes), uhdm2rtlil local_param_shadows_import
(both modes), as predicted.  Probe conversions not predicted:
v11u195repro F/f04 and F/f07 (STRICT_NOTEQUAL fullname to EQUAL) and
v11u572repro AT/at06_typeparam_byte (line to EQUAL, the base's: its bytes
are in the control's sweep too).  f04/f07 are the one-object rule on pass
195's ground (`localparam type it_t = struct packed {..}` with P1 and P2:
golden's P1 reads the object at P2; the copy at P1 named itself).  No
content moved on the other predicted suite rows: their value parameters do
not hold a second copy.

Content scan against the base's control sweep (exit 1, content moved: 40):
29 ONLY_SWEEP (the pass's new cases), 2 RAW_STRICT_EQUAL (the known noise:
r11u123canon t07_nested_struct_dag16, sv-tests tnoc), 11 STRICT_NOTEQUAL:

| row | gate | read against golden |
|---|---|---|
| surelog default and testflags StructParamPatternChildOverride | conversion | the row's law (above) |
| probe v11u195repro F/f04, F/f07 | conversion | struct at P1 1 > 0 (golden 0), at P2 2 > 1 (1), members 11 > 9 (9) |
| probe v11u195repro F/f12 | EQUAL stays | distance 259 > 111, keys beyond golden 36 > 2 |
| probe r11u167repro rs/r03, r11v167repro ts/t02, t04, t06 | EQUAL stays | surplus copy at the first value parameter gone; distance 168 > 0 (84 > 0) |
| probe r11u173verify tp/t06_packed_union | EQUAL stays | 168 > 8, beyond 30 > 4 |
| probe v11u435repro VM/vm15 | EQUAL stays | struct at S 1 > 0 (golden 0), at I 2 > 1 (1); 147 > 23 |

Every listed row moved toward golden; no idnew key, no new unreached object.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds pass 728 (no
conflict; one source, src/ParamEmit.cpp). The landing binary against
the head's binary, default mode and elaborated mode, on the four
held-out cells (`landing/`), the first B pair of every law (eight
cells) and five older cells the verifier names: every run exits 0,
both tools accept every cell in both modes, no key stands above
golden's and the base's count, no new object.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/k01_one_child_forms | 1001 to 437 | 1033 to 465 |
| landing/k02_instances_and_relays | 1255 to 1253 | 1341 to 1331 |
| landing/k03_copy_span_forms | 617 to 615 | 616 to 590 |
| landing/k04_member_reads_two_parents | 367 to 85, STRICT_EQUAL (was STRICT_NOTEQUAL fullname) | 367 to 85, STRICT_EQUAL |
| r11u167repro rs/r13 | 68 to 36 | 68 to 36 |
| r11u167repro rs/r18 | 190 to 176 | 194 to 180 |
| r11u167repro rs/r25 | 53 to 121 | 53 to 121 |
| v11u714repro H/H1 | 609 to 617 | 226 to 178 |
| v11u714repro H/H2 | 419 to 427 | 155 to 75 |

Of the eight pair cells three convert in the default mode and six in
the elaborated mode; the others are equal before and after or the
base's bytes.

The named residue, read on rs/r25 (a header type parameter with an
anonymous struct default, two instances, one overriding the value
parameter by a pattern). Struct objects by parent, golden / base /
landing: at the value parameter 1 / 2 / 1; under a reference 4 / 3 /
3. Golden's fourth copy under a reference belongs to the left-hand
parameter copy of the overriding instance's param_assign, an object
neither binary writes (`parameter 'P' ^param_assign` 1 / 0 / 0). The
base's second struct at the value parameter stood at a place golden
has none; its members, ranges and bounds carry the same keys as those
of golden's missing copy, so the counts of those keys read golden's on
the base (5 / 5 / 4, 4 / 4 / 3) and the order-free distance rises
when the surplus copy goes. The same on H1 and H2 in the default mode
and, by keys only, on k01, k02 and k03 (golden's objects missing by
key: 52 to 67, 207 to 231, 78 to 101; objects beyond golden: 148 to
61, 57 to 47, 83 to 52). No verdict changes on these cells.

The pass's own 60 cells (tests/ and tools/, both pass directories) on
the landing binary against the verified binary, both modes: all give
the verified binary's bytes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Conversions: Surelog
StructParamPatternChildOverride in the default mode and with the test's
flags (STRICT_NOTEQUAL fullname to CMP_EQUAL); probe v11u195repro F/f04
and F/f07 (STRICT_NOTEQUAL fullname to EQUAL: the one-object rule on
that pass's ground). The 29 new probe cases read EQUAL. Content scan
against the control sweep of the head: content moved in the converted
row (both modes), in the two converted probe cases and in seven probe
cases that stay EQUAL with the surplus copy gone (r11u167repro rs/r03,
r11u173verify tp/t06_packed_union, r11v167repro ts/t02, t04 and t06,
v11u195repro F/f12, v11u435repro VM/vm15); nowhere else.
