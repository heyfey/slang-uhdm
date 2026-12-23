# Pass 620, verifier (v11u620repro)

Verdict: **ACCEPT-WITH-FIX** (per law below). Base: 07cdd0197 (passes 618
and 619 in it); the implementer's patch as the master rebased it onto that
base (applied without conflict). Direction everywhere: LHS / `-` / golden =
Surelog v1.95; RHS / `+` = ours.

| Law | Verdict |
|---|---|
| § tpPkgBound620 (predicate) | ACCEPT-WITH-FIX: § tpRelayNamedOnly620v (a break), § tpLocalAliasOfPkg620v (a gap the same code covers) |
| § tpPortBindsPkgOvr620 | ACCEPT-WITH-FIX: § tpPortModuleOnly620v (a break), § tpChainSkipsBareCopy620v (an object golden lacks) |
| § tpSigPkgOvrIsNet620 | ACCEPT (every boundary measured on verifier pairs; two abstentions named) |
| § tpNetBindsPkgClone620 | ACCEPT |
| § tpArrPkgOvrIsNet620 | ACCEPT |
| § ifaceTpBindsPkgOvr620 | ACCEPT |
| § tpListBareBound620 | ACCEPT |
| § tpRelayNamedOnly620v (verifier) | new, `R11V620_RELAYPOS_OFF` |
| § tpLocalAliasOfPkg620v (verifier) | new, `R11V620_LOCALALIAS_OFF` |
| § tpPortModuleOnly620v (verifier) | new, `R11V620_PROGPORT_OFF` |
| § tpChainSkipsBareCopy620v (verifier) | new, `R11V620_CHAINBARE_OFF` |
| § tpBoundBindsBaseCopy620v (verifier, landing check) | new, `R11V620_BASECOPY_OFF`: the copy count (no object golden's file lacks) |
| § tpChainCopyLeafLine620v (verifier, landing check) | new, `R11V620_LEAFLINE_OFF`: a chain copy's position |

Sent back once by the master's landing check (briefs lc620: 56 held-out
cells): the verified binary wrote a third bare copy of a package typedef
of a type without a range. Fixed; see "Landing check" below.

Also moved: the law's memo (a function-local `static std::map` in
`UhdmExporter::tpPkgBoundTs620`) into `src/law/LawState.h` as
`tpBoundCopy620()` (state lives there; bytes unchanged).

## Reproduced

- `build/slang-uhdm` of the rebased tree = the frozen rebased.bin (md5
  b31a6ac0...). The pristine binary is the base: with `R11U620_OFF=1` the
  patched binary writes the pristine bytes on every cell of both grids in
  both modes (0 differences; the one cell that differs, r11u291 TB/b27,
  writes no database on either binary in the runner, which copies `*.sv`
  only: it needs its header); p01 reads NOT_EQUAL pristine and STRICT_EQUAL
  patched.
- The implementer's grid (its 59 cells + the 56 cause-D cases = 115), both
  modes, on the rebased binary: default 95 STRICT_EQUAL (19 equal on the
  base too, 76 converted), 7 STRICT_NOTEQUAL, 12 NOT_EQUAL, 1 no database
  (b27, above); elaborated 92 / 10 / 12 / 1 (s11, s13, v11u291 VT/vt36 go
  NOT_EQUAL -> STRICT_NOTEQUAL on one member-link full name). As reported.
- p10: idnew prints `logic_typespec 'w_t' 1:21 ^-` once. The added object
  IS golden's: golden holds exactly one `w_t` (no alias, line 1:21, no
  parent); ours after the patch holds two: the new unaliased copy (golden's)
  and the base's aliased `w_t` copy (with a `ref_typespec` to `pk::w_t`),
  which golden lacks and the base already wrote. The implementer called the
  base's copy unreachable: it is REACHED (objwalk `R`), it is the array
  element's typespec of the unpacked port (golden binds the element to
  `pk::w_t`): a 547-family surplus of the base, not this pass's. Unreached
  objects base 7 -> patched 7 (default), 20 -> 20 (elab). The same in the
  verifier's W/w04 (`T r [2]` of a vector): one key, golden's `d_t`, the
  base's aliased `d_t` beside it. Strict difference left in both: golden's
  copy owns its range (parent = the copy), ours shares the listing's range
  (parent = `pk::w_t`).

## Attack grid (held out: tests/probe/v11u620repro/cases, tools/probe/v11u620repro/cases)

114 cells, both modes, written from the construct's axes without the
implementer's cases. Groups:

- N: binding form. One parameter named / positional (n01s/n02s struct,
  n01d/n02d vector); two parameters, the type second (n03/n04) and first
  (n05/n06); three with a value parameter between two type parameters
  (n07/n08); only the value parameter named (n10); relay of a named (n12),
  of a positional (n11, n17 vector), of an enclosing DEFAULT (n13), through
  two relays (n15/n16), renamed relay `.T(U)` (n18), a positional relay of
  a named override (n14).
- H: home of the actual. Package qualified (h01), `$unit` (h02), the
  parent module (h03), a class (h05), an interface typedef through
  `typedef p.s_t` (h06), import into the module, wildcard and named (h07,
  h08), import into `$unit` (h12), another package's alias of the package
  typedef (h10), a module / `$unit` / class alias of the package typedef
  (h09, h11, h13), an alias of an alias (h14), an alias through an import
  (h15), a module alias with packed dims (h16), a module struct typedef
  with the package present (h17). Struct (s) and vector (d) each.
- M: the struct's members one at a time beside `logic z`: logic, logic
  vector, bit, int, byte, enum, nested struct of logic, nested struct with
  a bit, packed union, logic signed, a package typedef of logic, 2-D packed
  logic, reg, integer, time, bit vector, a package typedef of bit, a nested
  package struct (all logic / with a bit), an unpacked struct with a real,
  an unpacked struct of logic, a nested struct of only 2-state fields
  (m22), a packed array of a struct (m23), one scalar logic only (m24).
- G: where the signal stands: module body (g00), named / unnamed
  generate-if (g01, g02), generate-for (g03), nested twice (g04),
  generate-case (g07), the child instantiated inside a generate-if /
  generate-for of the PARENT (g05, g06), a procedural local (g08), a
  function argument (g09).
- C: copies. Child twice with the same type (c01), with two struct types
  (c02), three times (c03), two signals of `T` in one instance (c04 struct,
  c05 vector), under a parent instantiated twice (c06), in a generate-for
  of three (c07), two vector types (c08), a package typedef on one instance
  and a module-local vector typedef on the other in both orders (c09, c10:
  617's ground), a package override beside a default instance (c11), named
  beside positional (c12), a relay beside a direct instance (c13).
- W: other places and forms: output port (w01), `input var T` (w02),
  unpacked body array of a struct / vector (w03 / w04), packed array of a
  struct typedef (w05), 2-state vector typedef (w06), scalar logic typedef
  (w07), `T r = '0` (w08), `wire T r = i` (w09), a struct default
  overridden by another struct (w10), packed union (w11), typedef chain of
  three vectors (w12), an alias struct with two signals (w13), a class
  member of type T (w14), a struct member of type T (w15), a localparam of
  type T (w16), interface body signal with a module using it through an
  interface port (w17), interface vector (w18), interface positional (w19),
  a PROGRAM (w20 struct, w21 vector) and the same text as a module (w22),
  an interface with its own port of type T (w23).

What every cell shares, and the cell that flips it: one file (not flipped:
the probe stage runs one file); the package declared before its use (not
flipped); the override in the instantiation, never a defparam (defparam
on a type parameter is illegal); every child port connected by name (not
flipped; the implementer's cells use the same); `logic` as the default
(w10 flips it to a struct); the child's parameter named `T` (n18 flips to
`U`, w17 / h06 use other names in the parent); one instance (C flips it).

### Per-cell reading (final binary, both modes)

- 74 cells read STRICT_EQUAL in the default mode (they are the cases under
  tests/probe/v11u620repro/cases); 72 of them in both modes (m21: elab
  STRICT_NOTEQUAL on the member link full name `work@dut.u.r.pk::s_t.z`,
  the vt21 elab abstention). Of the 74, 67 were not equal on the base.
- idnew (an object key the patched db has more of than golden AND the
  base), every cell of both grids, both modes: p10 and w04 (golden's copy
  beside the base's aliased copy, above) and w12 (two keys after the fix:
  golden's `c_t` clone at the base's listing line 1:46 where golden's is at
  1:21, and the `ref_typespec` of the base's own surplus `b_t` copy, which
  golden lacks). No other cell.
- Unreached objects (objwalk `U`) never rise from base to patched, in any
  cell, either mode.
- Dump-diff lines against golden never grow in a cell that moved, except
  the two breaks below (fixed).

### Breaks found and fixed

1. **§ tpRelayNamedOnly620v** (src/EmitHelpers.h tpPkgBound620,
   `R11V620_RELAYPOS_OFF`). The predicate followed a relay `.T(T)` to the
   enclosing instance's type and bound when that was a package typedef,
   whatever the enclosing override's form. N/n11 (`mid #(pk::s_t)`, mid
   relays `kid #(.T(T))`): golden keeps kid's `T r` and port `i` at the
   DEFAULT (`logic_var` with `logic_typespec`); the base wrote
   `struct_var`s (wrong), the patch wrote `struct_net`s bound to `pk::s_t`
   (4 objects neither golden nor the base has; dump diff 27 -> 71 lines).
   Fix: an enclosing parameter that its own instantiation overrides binds
   only through tpPkgBound620 of that parameter (named, package); an
   enclosing DEFAULT is still followed (n13 binds in golden, equal). After
   the fix n11, n15, n17 are byte-identical to the base (residues of the
   positional cause); n12, n13, n16, n18 STRICT_EQUAL.
2. **§ tpPortModuleOnly620v** (src/ModuleEmit.cpp at
   § tpPortBindsPkgOvr620, `R11V620_PROGPORT_OFF`). W/w20: a PROGRAM's
   port `input T i`: golden keeps the default `logic_typespec`; the
   pristine binary wrote that, the patch wrote `pk::s_t` (right -> wrong at
   that object; dump diff 92 -> 94). The port law fires for a module only
   now; the same text as a module (w22) binds in golden and is
   STRICT_EQUAL. The program's BODY signal binds in golden (struct_net) and
   the module-only § tpSigPkgOvrIsNet620 abstains there: residue w20.
3. **§ tpChainSkipsBareCopy620v** (src/ModuleEmit.cpp
   tpPkgBoundTs620, `R11V620_CHAINBARE_OFF`). W/w12, `typedef logic [3:0]
   a_t; typedef a_t b_t; typedef b_t c_t;` `.T(pk::c_t)`: golden's clone
   is c_t -> b_t -> a_t -> a_t (one link per typedef, then the leaf); the
   base's listing of `pk::c_t` aliases a bare `b_t` copy, and the clone
   walk copied that copy AND the listing object behind it: c_t -> b_t ->
   b_t -> a_t -> a_t (3 keys neither golden nor the base has). A link that
   is a bare copy of an ALIASED listing object of its name stands for that
   object; a link onto the leaf is kept (golden's own `a_t` -> `a_t`; the
   two-level chain r11u284 A/a06_logic_typeovr stays STRICT_EQUAL). After
   the fix the chain is golden's (dump diff 174 -> 133); the cell stays
   NOT_EQUAL on the base's own `pk::c_t` listing (line 1:46, golden 1:21).

### Gap closed (narrower than golden, same code)

4. **§ tpLocalAliasOfPkg620v** (src/EmitHelpers.h tpPkgBound620,
   `R11V620_LOCALALIAS_OFF`). The law stated "only a PACKAGE typedef".
   Golden binds also when the override names a typedef of the parent
   module, of `$unit` or of a class that ALIASES a package typedef
   (h09s/h09d, h11s/h11d, h13s, h14s, h15s): the port and `T r` take
   `pk::s_t` (struct_net) / the bare `d_t` copy exactly as for
   `.T(pk::s_t)`. A module typedef written with its own struct type does
   not bind (h17s, the minimal pair of h09s: one line differs). The walk
   now follows such an alias to the package typedef. Those cells move
   toward golden (dump diff 342 -> 288, 60 -> 56, 373 -> 319, 526 -> 474)
   and stay NOT_EQUAL on objects the base writes for the module typedef
   (its listing; a vector variable's typespec names `m_t`, golden the
   bound `d_t`): residues.

## The master's four boundaries, on verifier pairs

| boundary | pair (golden differs in that property alone) | golden | law |
|---|---|---|---|
| named vs positional, one parameter | N/n01s vs N/n02s; n01d vs n02d | binds / default (`logic_var`, `logic_typespec`) | kept |
| two parameters, type second | n03 vs n04 | binds / default | kept |
| two parameters, type first | n05 vs n06 | binds / default | kept |
| a value parameter between two type parameters | n07 vs n08 | binds / default | kept |
| package vs `$unit` / parent / class / interface | h01s vs h02s, h03s, h05s, h06s | binds / default in each | kept |
| a package typedef reached through an import | h07, h08, h12 | binds (and the listing bare) | kept |
| a local / `$unit` / class ALIAS of a package typedef | h09s vs h17s | binds / default | WAS narrower: fixed (4) |
| struct members | M group | net for logic, logic vector, nested struct (even with a bit), signed, 2-D, reg, typedef of logic, nested package struct; var for bit, int, byte, enum, union, integer, time, bit vector, typedef of bit | kept: 20 of 21 cells reproduce golden's kind; m22 (nested struct of only 2-state fields) golden net, ours var (A) |
| not in a generate block | g00 vs g01 (one wrapping `if (1) begin : g`); g02, g03, g04, g07 | net / var | kept |
| a child instantiated INSIDE a generate block of the parent | g05, g06 | binds | kept (the declaring body is not a generate block) |

## Copies and the bound object

Golden makes one copy per INSTANCE for a vector typedef (c03: three
unaliased `d_t`, each with its own range; c05: two signals of one instance
share one) and one copy per SIGNAL for a struct (c01: 4 parentless +
2 under `struct_net i` for two instances). Ours makes ONE copy per listing
object (memo `tpBoundCopy620`) and binds a struct to the package's listing
object itself. The strict comparator reads these cells STRICT_EQUAL
(the walk compares by value); idnew is empty (ours has fewer objects, never
more). Read with `strictcmp.parent.bin --parent 3`: every converted cell
differs from golden in parent records only at those copies (c03: 3, the
copy's range under `pk::d_t` instead of the copy; c01: 18, struct copies
and their members' typespecs under the package object). No cell that was
STRICT_EQUAL on the base moved bytes, so the parent count of no
base-equal cell rose. Residue (identity, not value): golden's per-instance
/ per-signal copies with their own ranges; this pass shares one.

617's ground: c09 / c10 (a package typedef on one instance of the child,
a module-local vector typedef on the other, both orders) read
STRICT_EQUAL both modes; the two laws write different objects (617 the
module typedef's clone in the listing, 620 the bare package copy at the
port and signal).

## Switch-off identity

- `R11U620_OFF=1`: every cell of both grids, both modes (456 runs): the
  pristine bytes.
- The 117 cases of passes 547 (tests/probe/r11u547repro, v11u547repro),
  both modes: with every law switch of the pass set (`R11U620_TPPORT_OFF`,
  `_TPNET_OFF`, `_TPNETTS_OFF`, `_TPARRNET_OFF`, `_IFTP_OFF`,
  `_TPLIST_OFF`) the pristine bytes on all 117 x 2. With
  `R11U620_TPARRNET_OFF=1` alone 5 differ (r11u547 TA/ta02, v11u547 TA/d07,
  TR/r1, r5, r6): the OTHER laws (the struct port binds) move them; whether
  any of them was EQUAL is the gate's reading below.

## Predicted movers (written before the gate)

- probe: the implementer's 54 conversions (the 53 D cases and r11u184
  T/t04_pkg_enum); the 43 r11u620 cases and the 74 v11u620 cases are new
  rows (only-fresh). No regression.
- surelog: TypeParamSignalOverride and TypeParamOverride default
  CONVERSION; their testflags rows CHANGE to STRICT_NOTEQUAL (fullname).
- uhdm2rtlil: both modes of TypeParameterAsPortTypeWithStruct,
  typaram_struct_array_elem_read, typaram_struct_array_pattern_write,
  typeparam_nested_member_port_actual: CONVERSION (8).
- svtests: no sv-tests source in tests/ overrides a type parameter by name
  with a package type (scan of the fenced file list); no conversion
  predicted. Content may move on rows of the bundled cores (ibex and
  similar) and the UVM rows: read in the content scan.

## Residues (verifier cells, first differing object)

| cell | reading |
|---|---|
| N/n02s, n02d, n04, n06, n08, n11, n14, n15, n17, C/c12 | positional override (the implementer's p03 cause) |
| H/h02s, h05s, h05d, h06s | the home's own objects differ at the base; the law does not fire (golden does not bind) |
| H/h09s, h09d, h11s, h11d, h13s, h14s, h15s, h16d | bound now; the module / `$unit` / class typedef's own listing and a vector variable's typespec (`m_t`) differ (h16d: an alias with packed dims, not followed) |
| H/h10d | STRICT_NOTEQUAL: an alias across packages, member-link names |
| M/m11, m17 | member typed by a package typedef: the member link named bare in golden's copy (the implementer's vt21 abstention) |
| M/m22 | nested struct of only 2-state fields: golden struct_net, ours struct_var (the shared member scan) |
| G/g08, g09 | procedural local, function argument (the implementer's x01) |
| W/w04 | the 547-family element typespec (as p10); port and element now share one bare copy, golden's count |
| W/w05 | a packed array of a struct typedef: not bound (golden binds) |
| W/w09 | `wire T r = i` (the implementer's s20 cause) |
| W/w12 | the base's `pk::c_t` listing line and its bare `b_t` at 1:46 (the clone binds that copy, § tpBoundBindsBaseCopy620v) |
| K/a07, a08, a09 | the PARENT's `pk::x_t` port / signal binds a base bare copy where golden binds the listing object (STRICT_NOTEQUAL name); copy count golden's |
| K/a10 | the same with no type parameter at all: golden 0 bare copies, base 2 (a base cause, no law of this pass) |
| W/w14, w15, w16 | T in a class member, a struct member, a localparam's type (golden binds; the law does not reach those sites) |
| W/w17, w19, w23 | an interface's port view / positional / the interface's own port (p11 cause) |
| W/w20, w21 | a program's body signal (golden binds; module-only) |

## Landing check (lc620): the copy count

The master's 56 cells (briefs lc620 `cases`, `cases2`, both modes) found
one object golden's file does not hold: for `typedef int|integer|byte|
shortint|longint|bit|logic|int unsigned|string x_t;` (k01-k05, k07, k08,
k12, k15, u31) `idnew.py` printed `NEW 1 int_typespec 'x_t' 2:11 ^- ''`:
golden 2 bare copies, base 2, the verified binary 3.

**Which reference binds which copy** (k01, `top(input pk::x_t a, output
pk::x_t o)`, `child #(.T(pk::x_t)) u`, ports `a`, `o`, signal `r`): golden's
two bare `x_t` are bound by the child's port references `work@top.u.a`,
`work@top.u.o`; the parent's `top.a`, `top.o` bind `pk::x_t`. The base binds
the parent's two ports to two bare copies of its own (made in
`emitInstance`, before the law runs) and the child's ports to the default;
the law minted one more for the child's ports.

**The clause, measured** (v11u620 K, bare parentless copies of the bound
typedef; golden / base / verified binary / this binary; both modes give the
same numbers):

| cell | shape | golden | base | verified | now | verdict now |
|---|---|---|---|---|---|---|
| a01 | one port | 1 | 0 | 1 | 1 | STRICT_EQUAL |
| a02 | two ports | 2 | 0 | 1 | 1 | STRICT_EQUAL |
| a03 | a port and a signal `T r` | 1 | 0 | 1 | 1 | STRICT_EQUAL |
| a04 | two instances, same type | 2 | 0 | 1 | 1 | STRICT_EQUAL |
| a05 | two instances, `int` and `shortint` typedefs | 2 | 0 | 2 | 2 | STRICT_EQUAL |
| a06 | a relay `mid #(.T(pk::x_t))` -> `child #(.T(T))` | 2 | 0 | 1 | 1 | STRICT_EQUAL |
| a07 | k01's shape: the parent's two ports `pk::x_t` | 2 | 2 | 3 | 2 | STRICT_NOTEQUAL name |
| a08 | one parent port `pk::x_t` | 1 | 1 | 2 | 1 | STRICT_NOTEQUAL name |
| a09 | a parent signal `pk::x_t s` | 2 | 2 | 3 | 2 | STRICT_NOTEQUAL depth |
| a10 | the parent's ports, no type parameter | 0 | 2 | 2 | 2 | STRICT_NOTEQUAL (base) |
| a11 | a07 with `typedef logic [3:0] x_t` | 4 | 2 | 3 | 3 | STRICT_EQUAL |

So golden holds one bare copy per bound PORT of the child for a rangeless
typedef (a signal adds none: a03), and more for a typedef with a range
(a11, k10 `bit [3:0]`: golden 4 for the same shape). The base already
writes a bare copy where the parent references `pk::x_t` directly (a10:
golden none). A copy minted beside those is one too many for a rangeless
typedef (a07-a09) and not for a ranged one (a11: golden 4).

**Fix: § tpBoundBindsBaseCopy620v** (`R11V620_BASECOPY_OFF`,
src/ModuleEmit.cpp `tpPkgBoundTs620`):
- for a rangeless listing (int, integer, byte, shortint, longint, int
  unsigned, time, scalar bit / logic, real, shortreal, string) the law binds
  the base's parentless, unaliased bare copy of the same listing (bare
  name, the listing's package and position) when one exists, and mints one
  only when none does. Pair: K a07 (binds, 2 = golden) / K a11 (ranged,
  mints, 3 <= golden 4). An aliased base copy is not bound: lc620 u01
  (`typedef logic [7:0] w_t`, parent ports) read NOT_EQUAL with it (golden's
  copy carries no alias).
- a fresh copy is also registered as the LAW S copy of its listing, so the
  base's design-final rebind (`bareScalarTypedefVarTs`, after the law) binds
  it instead of minting its own: the element of `T r [2]` (W w04, P p10:
  golden 1 `d_t`, base 1, verified 2, now 1). Only the top copy (depth 0):
  a chain's link is golden's own object under its reference (lc620 u18 with
  it at every depth: a parent cycle, no database).
- a chain link that is the base's own parentless bare copy (W w12's `b_t`
  at 1:46) is bound as it is, not copied again (§ tpChainSkipsBareCopy620v
  had written golden's `b_t` link beside it: one `ref_typespec ^b_t` more
  than golden's file).

**§ tpChainCopyLeafLine620v** (`R11V620_LEAFLINE_OFF`): the bare copy of a
typedef of a typedef stands at the leaf type's position, as golden's
listing does (u18 `typedef w_t a_t`: golden's `a_t` copies at `w_t`'s 3:11,
where the law already wrote 3:11; W w12 `typedef b_t c_t`: golden's `c_t`
at 1:21, the base's two-level listing at 1:46, the verified binary's copy
at 1:46 = `NEW c_t 1:46`). Pair: W w12 (two levels, moves) /
tests/probe/r11u284repro/cases/A/a06_logic_typeovr (one level, unchanged).

**Reading after the fix** (this binary, both modes):
- `idnew.py` prints nothing on all 56 lc620 cells and on all 354 cells of
  the grids (every case of tests/probe and tools/probe r11u620repro /
  v11u620repro, the K grid, the lc620 cells), both modes. The verified
  binary's three printing cells (W w04, W w12, P p10) print nothing now.
- k01-k05, k07, k08, k12, k15: STRICT_NOTEQUAL name, dump lines golden vs
  ours 9 -> 4 (base 8). The name left is the parent's port (`pk::x_t` in
  golden, the base's bare copy in ours: K a07's residue).
- No verdict of any grid cell changed against the verified binary.
- Dump lines further from golden than the verified binary: K a09 (14 -> 19)
  and W w12 (133 -> 167): both the object golden lacks, removed (a09's
  third copy; w12's second `b_t` link). Not equal before and after.
- `R11V620_BASECOPY_OFF=1 R11V620_LEAFLINE_OFF=1`: the verified binary's
  bytes on all 354 cells, both modes. `R11U620_OFF=1`: the pristine bytes
  on all 354 cells, both modes.

**u18** (`typedef w_t a_t`, `.T(pk::a_t)`, parent ports `pk::a_t`): the two
`logic_typespec 'a_t' 4:11` are the BASE's (the parent's two ports, at
`a_t`'s own line; golden binds the parent's ports to the listing). The
law's copy is the one `a_t` at 3:11, golden's line, with its `w_t` link
under a ref_typespec (golden's shape). Golden holds two `a_t` 3:11 (one per child port);
ours one (memoized). STRICT_NOTEQUAL fullname, 150 lines (base 188).

**u26** elaborated (child inside `if (1) begin : g`, struct type): the
three objects with an instance link that left the file are
`struct_var work@top.g.u.a`, `.o`, `.r`: § tpSigPkgOvrIsNet620 /
§ tpNetBindsPkgClone620 make them `struct_net`s, as golden does (golden:
0 struct_var, 18 struct_net of those names; ours 0 and 17), and a net
carries no vpiInstance in the elaborated dump in golden either. Golden's
remaining 15 more instance links are its per-signal struct copies (5
`struct_typespec pk::s_t`, 10 member `logic_typespec`s): the per-signal
copy residue ("Copies and the bound object"), fewer objects, not more.

**The other movers, by switch** (dump lines golden vs ours; the law that
moves it is the switch that restores the base's count; every cell's
`idnew.py` is empty, so every object added is golden's):

| cell | base -> now | law |
|---|---|---|
| k06 `time` | 96 -> 96 (E 100) | § tpPortBindsPkgOvr620: the child's port links move from the default `logic` to the `time_typespec pk::x_t` listing at golden's position (golden: a bare `x_t` copy); the base's bare copies are parented to the parent's `logic_net`s, so § tpBoundBindsBaseCopy620v finds none to bind, and the law binds the listing object. No object added |
| k09 `reg [3:0]` | 139 -> 129 (E 147 -> 137) | § tpPortBindsPkgOvr620 |
| k13 `real` | 24 -> 16, STRICT_NOTEQUAL name | § tpPortBindsPkgOvr620 with § tpBoundBindsBaseCopy620v (24 with either off) |
| k14 `shortreal` | 49 -> 41 | the same |
| u03 `var T r = 0` | 76 -> 66 | § tpPortBindsPkgOvr620 |
| u06 no default | 86 -> 74 | § tpPortBindsPkgOvr620 |
| u12 instance array | 163 -> 149 (E 183 -> 169) | § tpPortBindsPkgOvr620 |
| u21 `T r [2]` | 55 -> 48 | § tpPortBindsPkgOvr620 (and § tpBoundBindsBaseCopy620v: 49 off) |
| u22 function-local | 68 -> 58 (E 74 -> 64) | § tpPortBindsPkgOvr620 (the ports `T a`, `T o`) |
| u25 override with dims | 244 -> 234 | § tpPortBindsPkgOvr620 |
| u28 `typedef T t2` | 82 -> 72 | § tpPortBindsPkgOvr620 (the ports) |
| u32 unpacked struct | 377 -> 346 (E 381 -> 346) | § tpPortBindsPkgOvr620 (350 off) and § tpSigPkgOvrIsNet620 (373 off) |

Every one of these moves with `R11U620_TPPORT_OFF` alone (the cell's
ports `T a`, `T o` bind); the brief's "a function argument or local, a
`typedef T` and dimensions do not bind" is about those declarations, which
this pass does not bind.

## Gate

After the landing check's fix (the binary of this patch), the same four
stages, after `scripts/law_index.py`: exit 0.

    probe       regressions=0 conversions=54 changes=0 only-fresh=124 only-committed=0
    surelog     regressions=0 conversions=2 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

The same movers as the first verification below; the 7 more fresh rows
are the K cases (tests/probe/v11u620repro/cases/K). `content_scan.sh` of
this gate against the first verification's gate: 181 pairs with different
bytes, 173 STRICT_EQUAL + 1 RAW_STRICT_EQUAL (path only), content moved
in 7 = the 7 new K rows: no gate row's content moved between the two
binaries (no rangeless package typedef is bound by a named type parameter
override in any gate row).

First verification (the verified binary before the landing check),
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`: exit 0.

    probe       regressions=0 conversions=54 changes=0 only-fresh=117 only-committed=0
    surelog     regressions=0 conversions=2 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers, every one predicted above: probe the 53 cause-D cases (all but
vt21, VM/vm06, CT/a09) and r11u184 T/t04_pkg_enum; 117 fresh rows (43
r11u620 + 74 v11u620); surelog TypeParamOverride / TypeParamSignalOverride
default CONVERSION, testflags CHANGE to STRICT_NOTEQUAL fullname(1);
uhdm2rtlil TypeParameterAsPortTypeWithStruct, typaram_struct_array_elem_read,
typaram_struct_array_pattern_write, typeparam_nested_member_port_actual,
both modes, CONVERSION; sv-tests none.

The movers the implementer did not predict, by switch (the verified
binary with one switch set; the row reads NOT_EQUAL with that switch):

| row | law (switch) | clause |
|---|---|---|
| probe r11u184 T/t04_pkg_enum | tpPortBindsPkgOvr620 (`_TPPORT_OFF`) | named, a package enum written with its body: the listing object |
| surelog TypeParamOverride (both) | tpSigPkgOvrIsNet620 (`_TPNET_OFF`) | a package struct of logic: struct_net |
| uhdm2rtlil TypeParameterAsPortTypeWithStruct, typeparam_nested_member_port_actual | tpPortBindsPkgOvr620 and tpSigPkgOvrIsNet620 (each alone reverts it) | named package struct at a port |
| uhdm2rtlil typaram_struct_array_elem_read, typaram_struct_array_pattern_write | tpPortBindsPkgOvr620 and tpArrPkgOvrIsNet620 | unpacked array of a package struct: array_net |
| surelog TypeParamSignalOverride (both) | tpSigPkgOvrIsNet620 and ifaceTpBindsPkgOvr620 | an interface body signal |

The testflags full name (TypeParamOverride, TypeParamSignalOverride, and
v11u620 M/m21 elaborated): golden names the member link of ITS per-signal
struct copy through the signal (`work@ariane_testharness.i_gpio_err_slv.err_resp.ariane_axi_soc::resp_slv_t.w_ready`,
`work@dut.dif.req_payload.p::data_req_t.we`); ours binds the package's
listing object (§ tpNetBindsPkgClone620 / § tpPortBindsPkgOvr620 /
§ ifaceTpBindsPkgOvr620 hand out the shared object for a struct written
with its body), whose member link the --elabuhdm adjuster names
`ariane_axi_soc::ariane_axi_soc::resp_slv_t::w_ready` / `work@m.p::data_req_t.we`.
Not one site: closing it means a per-signal struct copy (the copy-identity
residue above). A strict-only rest; residue.

`R11U620_TRACE` during the gate: the laws fire in no sv-tests row and in
these suite rows only: surelog TypeParamOverride, TypeParamSignalOverride,
LocalParamShadowsImport (tpListBareBound620; bytes = the pristine's);
uhdm2rtlil TypeParameterAsPortTypeWithStruct, typaram_struct_array_elem_read,
typaram_struct_array_pattern_write, typeparam_nested_member_port_actual,
iface_typeparam_struct_member_bind, struct_port_array_elem_member_partsel,
typeparam_cast_in_genblock, type_param_unpacked_port,
hierpath_elem_nested_field_partsel, local_param_shadows_import (the last
three: tpListBareBound620 and the port law write objects equal in content
to the pristine's).

## Content scan (gate against the control sweep of 07cdd0197)

After the landing check's fix: exit 1 (content moved), 398 pairs:
47754 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 124 ONLY_SWEEP (the new cases),
239 NOT_EQUAL and 35 STRICT_NOTEQUAL: the first verification's reading
below plus the 7 K rows (and the scan against the first verification's
gate above moved nothing else).

First verification: `scripts/content_scan.sh`: exit 1 (content moved).
47754 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 117 ONLY_SWEEP (the new cases),
239 NOT_EQUAL and 35 STRICT_NOTEQUAL pairs. The 72 gate movers set aside, 208 pairs remain:

| rows | reading |
|---|---|
| surelog SimpleUVM, MiniAmiq, SeqDriver, ApbSlave (both modes), Scoreboard (default); uhdm2rtlil every ibex_* row and prim_lfsr_perm (both modes): 45 pairs | the pristine binary rerun on the row's own command line in this worktree: STRICT_EQUAL (`--canon-fullname 2`) to the gate's database: the checkout path only |
| sv-tests: 156 pairs (chapter-16 26, chapter-18 63, generated 55, testbenches 11, uvm 1) | a spread sample of 20 (every eighth) rerun on the pristine binary: 20 STRICT_EQUAL, path only; no 620 law fires in any sv-tests row (trace) |
| uhdm2rtlil iface_typeparam_struct_member_bind (both) | moved toward golden: dump diff 270 -> 267 lines; idnew empty; unreached 2 -> 2 |
| uhdm2rtlil struct_port_array_elem_member_partsel (both) | toward golden: 455 -> 453; idnew empty; 2 -> 2 |
| uhdm2rtlil typeparam_cast_in_genblock (both) | toward golden: 1144 -> 1111; idnew empty; 10 -> 10 |
| probe v11u305 VT/vt21_tp_ovr_pkgstruct | toward golden: 175 -> 144 (default), 190 -> 157 (elab); idnew empty |

uhdm2rtlil rows whose bytes moved while the verdict stayed not equal
(where a downstream verdict can move): iface_typeparam_struct_member_bind,
struct_port_array_elem_member_partsel, typeparam_cast_in_genblock, both
modes. No open row moved away from golden.

## Landing check (master, land-change 1a)

Two rounds. The first verified patch went back: on the 56 held-out
cells under `landing/` (u01-u40: one base case with one thing changed,
the declarators, `var`, the defaults, two instances and two types, a
relay of three levels, an instance array, the bound type's kind, the
signal's use; k01-k18: cells that differ only in the type the package
typedef names) the all-objects reading printed one object golden's
file does not hold in ten cells, both modes: a third bare copy of a
typedef that names a type without a range (int, integer, byte,
shortint, longint, bit, a scalar logic, int unsigned, string), where
golden and the base hold two. The verifier's section above has the
clause it measured and the two laws that fix it.

The verified patch that lands, on the head it lands on (after pass
623; the two passes appended to src/law/LawState.h, both sections
kept), the same 56 cells in both modes:
- default mode 31 cells go from not equal to STRICT_EQUAL, 14 from
  not equal to a strict difference (12 a name, one a full name, one a
  line), 9 stay not equal, 2 were equal and stay; elaborated mode 30,
  15, 9 and 2.
- `idnew.py` prints nothing in any of the 112 cell-modes; the count
  of objects beyond golden's and of golden's objects we lack rises in
  none; no cell is further from golden by verdict. (In u23 and u38,
  which become STRICT_EQUAL, the dump differs from golden's in two
  lines more than the base's did: the position of one unreached
  typespec in the dump's list, not an object.)
- The landing binary writes the bytes of the verifier's binary in all
  112.

Pairs rerun: p01 / p03 differ in `.T(pk::w_t)` against `pk::w_t`
alone; s01 / s17 and a01 / a02 in the bound type alone; s22 / s21 in
the member's type alone; w22 / w20 in `module` against `program`
alone; h09s / h17s in the parent's typedef alone; p01 / p02 in the
port's dimensions and the width they need in the parent.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage. Movers, all predicted: TypeParamOverride and
TypeParamSignalOverride of the Surelog suite convert in default mode
and go from not equal to a strict difference of one full name with
the tests' flags; TypeParameterAsPortTypeWithStruct,
typaram_struct_array_elem_read, typaram_struct_array_pattern_write and
typeparam_nested_member_port_actual of uhdm2rtlil convert in both
modes; 54 open probe cases convert and 124 new ones are equal; no
mover in sv-tests. The downstream verdict of
iface_typeparam_struct_member_bind goes from DIVERGENT to IDENTICAL
(promoted). Bytes against the control sweep of the head: the
converted rows and three open uhdm2rtlil rows, both modes, each read
against golden by the list of all objects before and after:
iface_typeparam_struct_member_bind (one object golden lacks is gone:
11 keys beyond golden to 10, golden's keys we lack 35 and 35),
struct_port_array_elem_member_partsel and typeparam_cast_in_genblock
(the same count, no key that golden and the control both lack).
Content scan over the four stages that keep databases: these rows,
the 54 conversions, the new cases and one open probe case,
v11u305repro/cases/VT/vt21_tp_ovr_pkgstruct (175 differing dump lines
to 144; keys beyond golden 2 to 0, golden's keys we lack 22 to 20).
