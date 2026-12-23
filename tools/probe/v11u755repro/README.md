# Pass 755 (verifier): logicalOpFoldUint755 and scalarFillHopDecompile755

Base: 25b4d8e6b (the implementer's pass, written on 09dafc3b9, moved onto it
by the master).  Pins: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4.  Directions: golden (Surelog) first, ours second.

## Verdict

- § logicalOpFoldUint755: **ACCEPT-WITH-FIX**.  The rule holds on golden
  across the top operator, the operand forms, 19 declared types, parameter
  kinds, overrides, scopes and both modes.  It was wider than golden in one
  place: with an x or z operand, or a real operand, golden keeps the
  operation unfolded.  There the law rewrote the base's folded constant into
  a value golden does not write (fixed: § logOpUnknownOrRealStays755v).  Its
  clause "size 1 when untyped" was wrong for an untyped parameter that writes
  only its signing; golden writes 32 there (fixed:
  § logOpSignedUntypedSize755v).
- § scalarFillHopDecompile755: **ACCEPT-WITH-FIX**.  The rule holds on
  golden across hop types, hop counts, hop kinds, leaf types and places,
  override forms and the actual's form.  It was wider than golden in one
  place: for a hop set by a defparam it wrote `1'b0`, but golden writes `0`
  on another road (fixed: § fillHopDefparamStays755v).
- generated/rggen does not convert.  On the verified binary its first
  divergence is cause 3: the `var_select` Rhs of `INITIAL_VALUE`
  (block_0.sv 1897:30, `REGISTER_10_BIT_FIELD_1_INITIAL_VALUE[i][j]`), which
  is the recorded Surelog bug `surelog-packed-array-param-element-select-is-one-bit`.

## The verifier's fixes (src/ParamEmit.cpp)

| Fix | Switch | Effect | Cells |
|---|---|---|---|
| § logOpUnknownOrRealStays755v | R11V755_XREAL_OFF | logicalOpFoldUint755 abstains when the initializer reaches a literal with x or z bits, a parameter that holds one, a real literal, or a real-typed name | X/x01, x03, x05-x11, x17, L/l16-l18 (golden keeps the operation; base bytes); pairs x09/x18, x08/x19 |
| § logOpSignedUntypedSize755v | R11V755_SIGNEDSIZE_OFF | an untyped parameter that writes only `signed` or `unsigned` gets size 32 (golden's int_typespec width) | T/t19, X/x14, x15, x16: CMP_FAIL to STRICT_EQUAL in both modes |
| § fillHopDefparamStays755v | R11V755_DEFPARAMHOP_OFF | scalarFillHopDecompile755 abstains when the hop parameter is set by a defparam | H/h11 and h18: were one dump line further from golden than the base; now the base's bytes |

The cost of the x/real abstention is two cells where golden folds anyway.
They are named gaps and keep the base's bytes:
- X/x02, `(A > 0) && 4'b1x01`.  Surelog reads the digits as far as the first
  x.
- X/x04, `A && (2.5 > 1.0)`.

## Item 1: m02 (master's cell), the 17 order-free lines left

The table is identical in both modes.  The law fires on RD_UPD, WR_UPD,
WIDE, INTL, UNTY, THREE, MIXED and FROMPK in u0, u1 and u2, and on
lp_pkg::PK_AND.  Every one of them is golden's after the pass: `UINT:<v>`,
decompile `<v>`, const type 9, size 1, or 4 for WIDE and 32 for INTL.  The
17 lines left:

| Lines | Parameter | Golden | Base | Patched | Law |
|---|---|---|---|---|---|
| 6 | u0.TERN `SW_READABLE ? (MODE != 0) : 1'b0` | BIN:1, `1'b1`, ct 3, size 1 | UINT:1, `1`, ct 9 | UINT:1, `1`, ct 9 | does not fire (the top is a conditional); this is a base residue of the conditional fold, another cause |
| 6 | u2.TERN | BIN:0, `1'b0`, ct 3 | UINT:0, `0`, ct 9 | same as base | same as above |
| 5 | the `bit_typespec` 2:14 of lp_pkg::PK_AND (parent ref_typespec) | present | absent | absent | another cause: go_p = go_n = 1 |

u1.TERN is BIN:0 on all three, and so is CMP.  NOTL and BITAND are
UINT on all three.  The law is not wrong anywhere in m02.  The other 12
raw diff lines are order only: three `logic_net` parents.

## Item 2: m01 (master's cell)

The pass makes all seven fill-hop decompiles golden's:
- `1'b0` at u_a.u0.B, u_a.u1.D and u_a.gl[0].u3.B.
- `'b0` at u_b.u0.B, u_b.u1.D, u_b.gl[0].u3.B and u_c.u0.C.

The `type` difference that remains is object #350 on the path u_a > u0 >
param_assign > constant.  It is the Rhs typespec of u_a.u0.D, the leaf's own
default `'0` of `bit [0:0]`, not a relayed one.  Golden refs the
`bit_typespec` at 5:13; ours refs a `logic_typespec` with no location.  The
base has the same difference.  It is not this law's ground: the law writes
only the decompile.

## Item 1 and item 2 pairs, held-out grid (cells/ under this pass)

The template is `child #(int A = 1, bit B = 1)` with `localparam <T> X =
<expr>` and an unread X, and `mid`/`child` relays for the fill.  Every cell
ran in both modes: 106 cells, plus m01 and m02.  No Surelog run failed or
timed out.

| Axis | Cells | Result (verified binary, both modes) |
|---|---|---|
| top operator | `&&` l01, `\|\|` l02, `!(&&)` l03, `&` l04, `(&&) ? :` l05, `((&&))` l06, three operands l07 | l01, l02, l06, l07 converted; l03, l04, l05 equal on the base and unchanged |
| operands | sized l10, unsized l11, comparisons l12, package parameter l13, `$bits` l15, hex l20, `!A` l21, `&A` l22, `-1` l23, `'1` x12 | all converted |
| operands: function call | l14 `f(A) && B` | residue: the base writes UINT:1 size 32 where golden has UINT:0 size 1 (another cause); the law does not fire; base bytes |
| operands: x, z, real | l16-l19, x01-x11, x17 | golden keeps the operation; the base folds (another cause); the verifier's abstention gives base bytes. l19 `1'b1 && 1'bx` is equal on both |
| declared type | logic, `logic [3:0]`, int, integer, `int unsigned`, byte, typedef, untyped, `[3:0]`, `logic signed [3:0]`, `bit signed`, shortint, longint, real, `logic [0:0]`, reg, `bit [7:0]`, `logic [1:0]`, `signed`, `signed [3:0]`, `unsigned` (t02-t21, x13-x16) | all converted. t08, an enum via a cast, is equal and unchanged |
| parameter kind and overrides | header parameter p01, body parameter p06, override by a literal p02 and `1'b0` p03, override by `Q && 0` p07, defparam p08, an override of an operand p04 and p05, three instances p09, a read X p10 | the defaults convert; overridden parameters are equal on the base and unchanged |
| scope | package s01, interface s02 and s09, generate for s03 and s08, generate if s04, class s05, the top itself s06, instances in a generate for s07 | s01, s02, s06, s07, s09 converted; s04 and s05 equal; s03 and s08: the values are golden's on both binaries, the remaining difference is another cause (base bytes) |
| fill hop: fill and hop type | `'x` h01, `'z` h02 (logic hop), reg h03, `logic [0:0]` h19 | h03 and h19 converted; h01 and h02 are residues of another road (base bytes) |
| fill hop: hops and kind | three hops h04, a localparam fed from the fill parameter h25, a generate-for localparam hop h22, a package parameter actual h13 | converted |
| fill hop: leaf | logic h05, untyped h06, two leaves h07, generate for of three h08, generate if h20, leaf default `'0` h24, interface leaf h23 | converted; h23 moved toward golden (residue: the interface listing) |
| fill hop: the top's override | `0` h09, positional `'0` h10, defparam `'0` h11, `'0` over default `'1` h15, a top parameter relayed h16, `1'b0` h17, defparam `0` h18, two mids h21, named `'0` h26 | converted, except: h09 and h17 equal on the base; h11 and h18 abstain (the verifier's fix) |
| fill hop: actual form | parenthesized `(Q)` h12, conditional `S ? Q : R` h14 | converted |

Coverage, cells where golden differs from the base:
- logicalOpFoldUint755: golden folds to UINT in 53 of the held-out cells.
  The verified law reproduces 51 of them in both modes.  The two gaps are
  x02 and x04.
- scalarFillHopDecompile755: golden writes the fill decompile in 20 cells.
  The verified law writes it in all 20.  19 of them are equal; h23 keeps
  another cause.

83 of the cells are equal in both modes and are under
tests/probe/v11u755repro/cases (a LAW file each).  Of those, 13 were equal
on the base and stand as pair partners.  The 23 residues are under
tools/probe/v11u755repro/cases.

## Items 3-6

- **Item 1, reproduced on the new base.**
  - All 59 implementer cases are STRICT_EQUAL in both modes.  46 of them
    converted and 13 were equal on the base.
  - The 15 residues stay CMP_FAIL.  d07-d09, g01, g04 and g08 moved toward
    golden (gn below gp); none moved away.
- **Item 3.** On the residues, the object lists show no key beyond the base
  (oo_n = oo_p, go_n = go_p, idnew 0) in both modes.  The same holds on every
  one of the 179 cells (lcobjects: no FLAG).
- **Item 4.** H/h04 reproduces the row's divergence.
  - Golden keeps the `var_select` and folds every child V to the same value.
  - Ours writes the LRM's 2'b11, 2'b10, 2'b01 and 2'b00.
  - The patched bytes are the base's.
- **Item 5, switch-off identity.**
  - `R11U755_OFF=1`, and both law switches together, give the base's bytes
    on all 179 cells in both modes (358 runs) and on generated/rggen.
  - `R11V755_OFF=1` gives the implementer's bytes on all of them.
  - Each law switch alone was checked on the implementer's 74 cells.  The
    other law's cells keep the patched bytes and the rest give the base's.
  - Every exit status is 0.
- **Item 6, `--parent 1`.**
  - 52 cell-modes are uhdm-cmp equal on the base; on none of them does
    patched add a parent difference.
  - 280 cell-modes are uhdm-cmp equal on the verified binary, and 272 of
    them are parent-strict equal.  The other eight:
    - E/e01 shows the `import_typespec` parent difference of its partner
      e02, which is not touched.
    - e02 and t08 have the same difference on the base.
    - m01 reads `type`.
- **Neighbouring passes.** On the 1040 probe cases of passes 745-751
  (r and v), in both modes, the verified binary's bytes are the base's and
  every exit status is 0.

## generated/rggen

- With trace on, the verified binary fires § logicalOpFoldUint755 262 times
  and § scalarFillHopDecompile755 37 times.  Its bytes are the implementer's
  (none of the verifier's three fixes fires there).
- The first divergence moved from cause 1 (base) to cause 3 (verified).

## Item 7: firings outside rggen

Only four rows of the surelog and uhdm2rtlil suites have a parameter
declaration holding `&&` or `||` in the sources they name on the command
line.  Rows that read file lists were not scanned, and the master's sample
of twenty does not exist at that density.  So the count comes from the gate
itself: it ran with the pass's trace on (see the gate section).

## Predicted movers (written before the gate)

- probe: only-fresh = the implementer's 59 plus the verifier's 83, which is
  142; no regression, no conversion, no change.
- surelog, uhdm2rtlil, svtests: no verdict change.
- content scan: the 142 new cases (ONLY_SWEEP) and generated/rggen, which is
  NOT_EQUAL against the control and moves toward golden at causes 1 and 2.
  The two known noise rows (probe t07 and sv-tests tnoc) may show
  RAW_STRICT_EQUAL.  No equal row moves.

## Gate

One gate on the frozen verified binary, stages probe, surelog, uhdm2rtlil
and svtests (the downstream stage not run).  The pass's trace was on.  Exit
status 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=142 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0   (TIMEOUT=1: uvm_tb_build_ss_tb, as in the control)

The movers are as predicted: the 142 fresh probe rows are the two passes'
cases, and no suite row changed verdict.

**Item 7, firings over the gate (trace).**
- In the surelog stage and the uhdm2rtlil stage, both modes, every row:
  neither law fires.
- In the sv-tests stage, every row: they fire only on generated/rggen (262
  and 37 firings).
- So the law on every `&&` and `||` in a parameter moves no equal row
  because it never fires outside rggen in these suites, not because it was
  checked against them.  Its generality rests on the 53 held-out cells and
  the implementer's grid.

**Content scan** against the control of 25b4d8e6b, with the brief's strict
comparator: 143 rows with moved content.
- The 142 ONLY_SWEEP rows are the two passes' new cases.
- generated/rggen reads NOT_EQUAL against the control.  Read against its
  golden, parameter by parameter: 299 param_assign records changed (262 +
  37), 299 toward golden, 0 away, 0 other.
  - Cause 1, USE_ADDITIONAL_MATCH: decompile golden `1'b0` / base none / now
    `1'b0`.
  - Cause 2, SW_READ_UPDATE: golden `UINT:0`, `0`, ct 9 / base `BIN:0`,
    `1'b0`, ct 3 / now golden's.
- RAW_STRICT_EQUAL: probe r11u123canon t07 and sv-tests tnoc, the known
  noise; neither law fires there.
- No other open row moved and no equal row moved.

No independent second verifier; this is the verifier's own record.

## Landing check (master, land-change 1a)

The verified patch was written on the head before passes 752 and
753 and is landed on the head after them; neither touches
src/ParamEmit.cpp, the patch applies without a merge and the
source equals the verifier's tree byte for byte. On the landing
binary, against the control binary of the head, both modes, every
run exits 0:

- The 142 equal cases of this pass (implementer's 59, verifier's
  83): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master (`landing/z01`: fill defaults
  relayed through instances; `landing/z02`: parameters initialized
  by logical operators): `z01` moves from CMP_FAIL to
  STRICT_NOTEQUAL on `type` in both modes (what is left is the
  typespec of the leaf's own `bit [0:0]` fill default, a cause of
  the base); `z02` stays CMP_FAIL and stands nearer golden (145 to
  17 by the order-free dump distance in both modes; what is left
  is a ternary initializer, where the law does not fire, and a
  package typespec the base lacks). No cell holds fewer of
  golden's objects than the control and no reached key stands
  above golden's and the control's count.
- 25 held-out cells of passes 745 to 753 and seven pair cells of
  pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; 142 new
probe cases read EQUAL. Content scan against the control sweep:
generated/rggen of sv-tests (not equal before and after, 299
parameter records nearer golden by the verifier's reading), the
new cases, and nothing else: no equal row and no other open row
moved.
