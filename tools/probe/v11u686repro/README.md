# Pass 686, verifier (v11u686repro)

Base eaced6b41 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch as left in the slot's worktree (its binary's md5 checked
against the frozen copy). Direction everywhere: LHS / golden = Surelog, RHS = ours.
Cells are judged by object identity (kind, name, line, parent kind; golden /
base / patched) in both modes, the default and `-elabuhdm` / `--elabuhdm`.

## Verdict per law

| law | verdict |
|---|---|
| § tpStructTwinIsOneObject686 | ACCEPT-WITH-FIX: three fixes below; one clause reclassified (B to A) |
| § tpStructNetInitResets686 | ACCEPT: the struct's parent is golden's in every cell, both modes; the signal kind is a named residue |
| § memberNamedPkdBoundKept686 | ACCEPT, clause table corrected: "a package typedef folds" is not golden's boundary (B to A) |

## Reproduced

- 70 implementer cells per mode (T, R, K): every verdict reproduced. The 40
  cases under tests/probe/r11u686repro read STRICT_EQUAL in both modes, and
  no cell is flagged by object identity.
- Battery on the verified binary: 1148 cells. These are the trees of passes
  686, 681, 273, 637 and 577 (r and v), r11u112repro and r11u206repro, the
  master's six cells, and the converted uhdm2rtlil row.
  - Strictly equal: 717 on the base, 849 verified. No cell that was equal on
    the base left equal.
  - The only object-identity flag is A/a16, a residue of law 273 (below).

## Breaks found and fixed (switched, `fixOn(686, ...)`)

1. **§ twinSelectLhsNoReset686v** (`R11V686_SELLHS_OFF`). The pass mapped a
   twin to the parameter's struct for any left side that is not a `ref_obj`.
   So `assign arr[0] = f;` (a bit_select) unparented the one struct, where
   golden keeps it at `struct_net 'arr'`.
   - Before the fix, golden's objects missing went from 0 (base) to 1
     (patched) in A/a15, A/a17 (no type-parameter member at all) and A/a23,
     and A/a31 lost golden's `struct_net 'c'` parent.
   - A select on the left side no longer takes the mapping. Pair: a19
     (`assign b[3:0] = f[3:0];`, golden `struct_net 'b'`) against a36
     (`assign b = f;`, golden unparented).
   - After the fix a15, a17, a19, a21, a23 and a31 read STRICT_EQUAL in both
     modes.
   - **r11u112repro k14_unpacked** (`assign u[0] = '0;`) now converts to
     STRICT_EQUAL in both modes. Its one key left (golden `struct_net u`,
     ours unparented) was this reset.
2. **§ twinMembersAgree686v** (`R11V686_TWINMEM_OFF`). In
   tools/probe/v11u273repro VT vt19_td_logic_member (`localparam type T =
   struct packed { nib_t a; logic b; }`), golden's objects missing went from
   1 to 5 in both modes.
   - Ours writes the parameter's struct's member `a` an anonymous
     `logic_typespec 4:39`. The twin binds golden's `logic_typespec 'nib_t'`.
   - The law kept the wrong struct. It now abstains when the twin's members
     bind other typespecs (kind or name) than the parameter's struct's
     members, so vt19 and A/a34 get the base's bytes back.
3. **§ abstainKeepsBaseReset686v** (`R11V686_ABSTAINRESET_OFF`). The
   initializer mapping of the reset loop ignored the law's abstentions. Now a
   struct the law abstains for keeps the base's bytes there too (A/a32: a
   function formal of the type plus `bundle_t c = f;`, now byte-identical to
   the base).

## The master's seven items (golden / base / verified)

1. **Where the twin law stops (w01).** w01 is held back by its function: any
   subroutine whose formal or return typespec has an empty name stops the
   law. Per feature (t26 template; struct objects golden / base / verified):

   | cell | feature | golden | base | verified |
   |---|---|---|---|---|
   | a05 | input port of the type | 1 | 2 | 1, STRICT_EQUAL |
   | a07 | two instances | 1 | 3 | 1, STRICT_EQUAL |
   | a13 | three instances in a generate-for | 1 | 4 | 1, STRICT_EQUAL |
   | a11 | flip-flop | 1 | 2 | 1, STRICT_EQUAL |
   | a12 | three signals: the last takes it | 1 at `struct_net 'd'` | 2 | 1 at `d`, STRICT_EQUAL |
   | a29 | generate-if signal after the last module-level one | `struct_net 'c'` | 2 | `c` |
   | a27 | override `entry_t` | 1 | 3 | 1, STRICT_EQUAL |
   | a28 | override `bundle_t` | 1 | 2 | 1 |
   | a08 / a09 | generate-if / -for signal | 1 | 2 | 1; residue below |
   | a10 | wire with assignment | byte-identical (another cause) | | |
   | a15 | unpacked array, element write | 1 | 2 | 1, STRICT_EQUAL (after fix 1) |
   | a01 | function with `input logic x` | 1 at `5:29` `struct_net b` | 2 | 2 (law abstains) |
   | a03 | function `int g()`, no formal | 1 at `5:29` | 2 | 2 (law abstains) |
   | a04 | task with a formal of the type | 1 at `7:26` (the formal's span) | 2 | 2 |
   | a14 | w01's function alone | 1 at `7:39` (the formal's span) | 2 | 2 |

   - The implementer's B clause t26 / t34 is not a golden boundary: golden
     has ONE struct on both sides, and only its span moves to the formal's.
     It is now an A line.
   - a01 and a03 are a gap: golden writes exactly what the law would write.
     The law abstains because a `logic` or `int` typespec also has an empty
     name.
   - Ours writes a formal of the type as a `logic_typespec` spanning the type
     name, so nothing in the database separates `input bundle_t x` from
     `input logic x`. The gap is named, not closed.
   - t01 (the master's cell): the struct is variable-kind (member
     `entry_t [3:0] arr`), and § tpStructNetInitResets686's net-kind clause
     excludes it by design. Golden writes `struct_var 'b4'`, ours
     `struct_net 'b4'` plus a cont_assign: the signal-kind cause the other
     way round. The struct keys (`5:29 ^-`, `^ref_typespec`) are golden's in
     base and verified alike.
   - t03, w02, t02: byte-identical to the base in both modes; no twin.
     - Union (a24) and enum (a25) defaults: golden keeps one object at the
       `type_parameter`, ours one at the variable. There is no twin and the
       output is byte-identical; this is not the law's ground.
     - w02's `struct_net` / `struct_var 'ns'` is the base's.
   - Order rule: three signals (a12), a generate signal after the last
     module-level one (a29: golden keeps `c`), and a non-ANSI port declared
     after a local (a16: golden `struct_net 'p'`, ours `'b'`). a16 is law
     273's order, the same without a twin (a18, byte-identical to the base);
     it is a named residue.
2. **§ tpStructNetInitResets686.** The struct key is golden's in every cell,
   both modes.
   - t10, t16, t18, t19, t29: `^-` against the base's two structs.
   - t11, t15: `^-` against the base's `^struct_var`.
   - t30: `^struct_var 'c'` kept.
   - Objects: go_n ≤ go_p (4/4, 5→4), oo 12→3, idnew 0.
   - Golden's struct is unparented by its own net-declaration-assignment reset
     whatever our signal's kind is, so the parent the law writes is golden's
     value. It is not an artefact of the wrong kind beside it.
   - Writing the net plus cont_assign is an emitter change (the declaration's
     kind), not taken here. It is named (t10, t19, a33).
3. **§ memberNamedPkdBoundKept686 (w03).** Golden's objects missing go 42 → 29,
   ours beyond golden 13 → 8.
   - Every module-body member reads golden's objects: a0 `N-1`, a1 `N:1`,
     a2 `2*N-1`, a3 `$clog2(N)`, a4 `ap::K-1`, a5 `0:N-1`.
   - a6 (two packed dimensions) misses golden's `logic_typespec 0:0`, base
     and verified alike.
   - Still missing: the generate typedef `gb_t` (golden keeps `N-1`, three
     operations at 29:42) and the interface typedef `ib_t` (golden operation
     9:40). Both are gaps; residues r23 and i01.
   - **The package is not a boundary.** r15's golden keeps `N+1` (operation
     7:57, `ref_obj N`) beside a folded copy, and m02 (package typedef,
     `ap::K-1`) keeps it too. m03 (package, unqualified `K-1`) already reads
     equal on the base.
   - The implementer's B line r16 / r15 also varied two properties: the
     typedef's home and `N`'s home. It is now an A line.
   - Module typedefs over a qualified package parameter (m01), an imported one
     (m04 and m05: default mode equal, elaborated mode a package member's
     ref_typespec fullname from `import ap::*`, another cause) and a module
     localparam (m06) are all written as golden.
4. **k14_unpacked.**
   - On the implementer's binary: fullname 10 → 12 with key distance 1/1.
     The new fullname lines were golden's member ref_typespecs reached on more
     paths (`work@top.u.u.a` against `a`).
   - On the verified binary: **STRICT_EQUAL in both modes**, go 0 / oo 0. The
     key left (`struct_net u`) was fix 1's reset, which the law could have
     written and now does.
5. **Converted.**
   - uhdm2rtlil struct_member_typeparam_array: STRICT_EQUAL in both modes,
     go 3 → 0.
   - e17: STRICT_EQUAL both modes, go 1 → 0.
   - t10_unpacked: STRICT_EQUAL both modes, go 0 → 0.
6. **Switch-off identity** (122 cells × 2 modes):
   - `R11U686_OFF=1` gives the pristine bytes in 244 of 244.
   - All six switches set give the pristine bytes in 244 of 244.
   - The three `R11V686_*` switches (or `R11V686_OFF=1`) give the
     implementer's bytes in 244 of 244.
   - Pass 681's c07, c08, c09, c17 and l03 read STRICT_EQUAL in both modes,
     with no fewer of golden's objects than the base. They are copied to
     tests/probe/v11u686repro/cases/P681. The originals stay in 681's trees
     (another pass's files); its CLAUSES line `twinSigBindsTpStruct681v | A`
     names c07 and c08 as residues that now read equal.
7. **Gate**: below.

## Residues (tools/probe/v11u686repro/cases)

- A/a01, a03: a function with a `logic` / `int` formal or return. Golden has
  one struct and the law abstains (a gap).
- A/a04, a14, a32: a formal of the type. Golden's one struct carries the
  formal's span, and ours writes the formal a `logic_typespec`.
- A/a08, a09, a29: a generate-scope signal of the type is bound to a
  `logic_typespec` (base and verified alike).
- A/a16 with a18: non-ANSI port order, law 273's.
- A/a20: law 273 resets on a part-select left side without a twin (base
  alike).
- A/a24, a25: union and enum defaults; the parent is the variable, golden's is
  the type parameter.
- A/a28: an overridden `bundle_t` typedef (nearer: go 13 → 12).
- A/a33: the initialized signal's kind.
- A/a34: a module typedef member (fix 2's abstention).
- A/a02: Surelog rejects the source (a function returning the type).
- A/a06, a30, a35, R/m03: equal on the base already (controls).
- R/i01: interface typedef. R/m02: package typedef (golden keeps the bound).
  R/m04, m05: elaborated-mode `import ap::*` fullname.

## Prediction of the gate's movers (written before the gate)

- probe: conversions r11u206repro TE/e17, r11u273repro TP/t10_unpacked and
  r11u112repro grid/k/k14_unpacked (all three to EQUAL). only-fresh 62 (40
  under r11u686repro, 22 under v11u686repro). No change, no regression.
- surelog: no mover.
- uhdm2rtlil: struct_member_typeparam_array, default and testflags,
  conversions.
- svtests: no mover.

## Gate (verified binary; probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe      regressions=0 conversions=3 changes=0 only-fresh=62 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

Movers, exactly as predicted:
- probe: CONVERSION r11u112repro/grid/k/k14_unpacked, r11u206repro/cases/TE/e17
  and r11u273repro/cases/TP/t10_unpacked (STRICT_NOTEQUAL to EQUAL).
- uhdm2rtlil: CONVERSION struct_member_typeparam_array, default and testflags
  (CMP_NOTEQUAL to CMP_EQUAL).

## Content scan against the base's control sweep

268 pairs moved in content:
- 62 ONLY_SWEEP: the new cases.
- 3 probe conversions × 2 lines.
- struct_member_typeparam_array in two modes.
- 45 suite pairs: SimpleUVM, MiniAmiq and SeqDriver in both modes, Scoreboard
  in default, ApbSlave by a column in both modes, the 17 ibex rows and
  prim_lfsr_perm in both modes.
- 156 sv-tests rows.

The pristine binary was rerun on each row's own command line in this
worktree for all 45 suite pairs and a sample of 20 sv-tests rows, one in
eight in sorted order. The result is below.

Result: 45 of 45 suite pairs are BYTES_EQUAL to the gate's databases, and 20
of 20 sv-tests rows are STRICT_EQUAL under `--canon-fullname 2`. They differ
from the control only by the checkout path. No open row's content moved; the
only content movers are the gate's conversions and the new cases. The
uhdm2rtlil rows whose bytes moved while their verdict stayed not equal are
none (the ibex rows and prim_lfsr_perm move by the path alone).

No independent verifier of this verifier ran; the master's landing gate
follows.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 685, landing binary
against the binary of that head: 6 held-out cells (`landing/`) and
the first pair of every clause table, 14 cells, both modes. Every
run exits 0. In each mode 5 convert to STRICT_EQUAL, 2 stay equal
and 7 stay open; no cell reads further from golden than the base,
none holds fewer of golden's objects (over all cells golden's
objects missing 168 to 130), none a key above golden's and the
base's count, none a new object without a parent that golden does
not have; reached objects beyond golden over all cells 267 to 149.

Five of the six held-out cells are byte-identical to the base in
both modes: the laws do not fire in them, and golden's one struct
is still written as copies there. They are the residues named
above, on sources written without knowledge of the pass:
`landing/w01` (two instances; a port, a flip-flop, a net, an
unpacked array, a generate signal AND a function with a formal of
the type: the function is what holds the law back; golden holds
the struct's members once, ours three times, as the base),
`landing/t01` (a variable-kind struct: the kind of the initialized
signal), `landing/t02`, `landing/t03`, `landing/w02` (a union, an
enum, a nested struct and a type passed on to a child: no copy of
the kind the law joins). `landing/w03` (member bounds over named
elements in every typedef home) moves nearer: golden's objects
missing 42 to 29, ours beyond golden 13 to 8; what is left is the
bound in the package, generate-block and interface typedefs.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil 2 conversions (struct_member_typeparam_array in
both modes). Surelog, sv-tests and downstream: no row changed.
Probe: 62 new cases, all equal; three older cases convert
(r11u112repro grid k14_unpacked, r11u206repro TE e17, r11u273repro
TP t10_unpacked). Content scan against the control sweep: the
converted row and the three converted cases, no open row moved.
