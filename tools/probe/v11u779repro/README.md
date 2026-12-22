# Verifier of pass 779 (v11u779repro): ACCEPT-WITH-FIX

Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the pushed head 6c761c7929 (passes
769, 771 to 776); base binary = the landing build of pass 775. The implementer's patch was moved onto this base by
the master without conflict; the verifier works in place on it.

| law | verdict | what the verifier changed |
|---|---|---|
| § xorReduceRecurses779 | ACCEPT-WITH-FIX | the XOR now recurses where a concatenation or a user call before it had already stopped the reduction in golden: fixed by § concatStopsAtUnfolded779v and § userCallArgRaises779v |
| § reduceInvalidStopsLaterSelects779 | ACCEPT-WITH-FIX | the "an operation that does not fold raises" clause was wider than golden for a concatenation, a replication and an addition, and its "operand order" was wrong for a division; it was narrower than golden at a bit-select inside an index: § concatNoRaise779v, § addNoRaise779v, § divisorFirst779v, § indexBitSelUnderFlag779v |
| § foldPreScanStop779 | ACCEPT | no break found; its call-operand clause now raises the flag through § userCallArgRaises779v in the whole fold |

Six verifier fixes, all in src/ParamEmit.cpp, each under its own switch (`R11V779_<X>_OFF`, `R11V779_OFF` for
all), each with its golden pairs in `CLAUSES`:

| fix | switch | golden pair | rule |
|---|---|---|---|
| concatNoRaise779v | R11V779_CONCATNORAISE_OFF | A/a01 vs a02, A/a03 vs a37 | the concatenation arm and the replication arm do not raise the flag when an operand does not fold (ExprEval.cpp:5672-5722, :5576) |
| concatStopsAtUnfolded779v | R11V779_CONCATSTOP_OFF | A/a09 vs a10, a26 vs a27, a48 vs a49 | the concatenation arm reduces its operands in order and stops at the first that is not a constant; a nested concatenation is not reduced and stops it |
| addNoRaise779v | R11V779_ADDNORAISE_OFF | A/a22 vs a35, a46 vs a47; abstention R/a30 | the add arm raises only on its signed path; ours never raises at an add (the signed path is the base's typing, residue a30) |
| divisorFirst779v | R11V779_DIVFIRST_OFF | A/a31 vs a32, a33 vs a34, R/w01 vs w02 | vpiDivOp reduces operands[1] first (ExprEval.cpp:5437-5440) |
| indexBitSelUnderFlag779v | R11V779_IDXFLAG_OFF | A/a04 vs a05, a04 vs a25 | with the flag up, a bit-select in an index is not read, a part-select is |
| userCallArgRaises779v | R11V779_CALLRAISE_OFF | D/d18 vs d17, d13 vs d20, d06 vs d21; abstention R/d15 | a user call operand with a non-literal argument raises the flag (scan and whole fold); an identity function does not raise in golden (residue d15, the base's typing) |

Breaks found before the fixes, on the implementer's binary (rebased.bin), all base-right and patched-wrong, both views:

| cell | source | golden | base | implementer |
|---|---|---|---|---|
| A/a01 | `{(a & a), 1'b0} & {1'b0, R[0]}` | R typed | typed | located |
| A/a03 | `{2{a & a}} & {1'b0, R[0]}` | typed | typed | located |
| A/a09 | `{n[0], (a ^ a) ^ R[0]}` | located | located | typed |
| A/a22, A2/a29, a40 | `((a & a) + 1'b0) & R[0]` (`+ 1`, `+ 4'h1`) | typed | typed | located |
| A2/a31 | `((a & a) & 1'b1) / (1'b1 & R[0])` | typed | typed | located |
| D/d01, d06, D2/d10, d11, d13, d14, d18 | `(g(B) ^ A[1]) \| x[0]`, `g(B) ^ A[1]`, args a localparam, a typed parameter, two args, a net | A located | located | typed |
| master's y02 | `z = (g(B) ^ A[1]) \| ...` | A located | located | typed (dump distance 52 to 65) |
| W/w01 | `(R[1] ~^ R[0]) / Q[0]` (whole fold) | Q typed | typed | located |

On the verified binary all of them write the base's bytes or golden's.

## 1. Numbers reproduced (item 1)

Binaries: base land775.bin (md5 a87b7f39...), the implementer's patch on this base rebased.bin (6d7be1ac...), verified
verified.bin (f896ed5f...). Grid: every case of the neighbour passes (r10earl49repro, r10earl50repro, r11u276repro,
v11u276repro, r11u427repro, v11u427repro, r11u503repro, v11u503repro, r11u520repro, v11u520repro, in tests/probe
and tools/probe), this pass's 62 cells and r10earl_repro ss, tl, ud, ue: 793 cells, both views, cell runner PJOBS=2.

- The 36 conversions of the implementer's gate: 36 of 36 are CMP_FAIL on the base and STRICT_EQUAL on
  rebased.bin in BOTH views (r11u427repro XO 19 cases and OT/ot11, r11u276repro RK rk04 rk10 rk27 rk29 rk33 rk34 rk36,
  v11u276repro VR vr01 vr10 vr21 vr29 vr31, r10earl_repro ss tl ud ue).
- verified.bin against rebased.bin on the 793 cells: byte-identical on 793 of 793 in each view (the verifier's fixes
  reach none of the neighbour cells).
- 0 cells leave STRICT_EQUAL in either view (439 / 441 STRICT_EQUAL on both sides). 71 cells convert in each view.
- Switch-off identity: `R11U779_OFF=1` gives the base's bytes on 793 of 793 cells in each view, and on the verifier's
  171 attack cells and 59 case cells in each view; `R11V779_OFF=1` gives the implementer's bytes on the 171 + 59
  cells in each view. Each of the six verifier switches alone moves only its own cells (2 to 5 cells each; the call
  switch 15, all of them D and D2 cells and the master's y02).
- Objects (idlist, both views, every moved cell): no cell has a key that neither golden nor the base has, no cell has
  more reached objects beyond golden than the base. One key above both counts: r10earl_repro/ue (converted,
  STRICT_EQUAL) holds 4 parentless reached constants, golden 3, base 2; the base already had one more than golden at
  another place (idlist ids 159 and 277 against golden's 99) and the pass adds exactly golden's two (setRange's
  range bounds).
- r11u503repro / v11u503repro XA a41, XC k03 to k07 and XD m01 to m11 (the aborted gate's 16): STRICT_EQUAL on both
  binaries in both views (XD m04 is CMP_FAIL on both, the same bytes).

## 2. The cells that move without converting (item 2)

r11u427repro XO xo07, xo11, xo20, xo21, xo23 and, not named by the implementer, OT ot01 to ot10, plus the other
movers (v11u520repro O/o04, o07; r11u520repro PB/b19; v11u503repro VC/vc11, XA a58 a59 a67, XC k10, XD m12, XO/xo28;
G7/g31; P7/p15):

- Reached keys, golden / base / patched: XO/xo07 999 / 971 / 999 objects, golden's objects missing 28 -> 0, ours
  beyond golden 0 -> 0. OT/ot01 872 / 847 / 875, missing 28 -> 0, beyond 3 -> 3. Every key that moved came nearer
  (the moved keys are setRange's location-less logic_typespec, its range and two parentless constants per instance,
  golden 7 / base 0 / patched 7 in ot01); no key stands above golden's count where the base did not. The same in the
  elaborated view. No mover has an object neither golden nor the base has.
- The 59 dump lines: uhdm-dump prints each location-less logic_typespec as a free-standing 11-line block at the end
  of the dump, in object order. Golden prints its blocks at other positions than ours, so each block reads as 11
  deleted and 11 added lines, where the base had one changed reference line. Cancelling lines that occur on both
  sides of the diff: xo07 golden/patched 164 lines -> 10 left, golden/base 101 -> 101; xo11 158 -> 4; xo20 160 -> 6;
  xo21 160 -> 6; xo23 172 -> 18; ot01 183 -> 29; ot10 28 -> 6. Every line left in the patched diff is also left in
  the base diff (0 new). The converted XO cells show the same (xo01: 154 dump lines, 0 after cancelling,
  STRICT_EQUAL): the block order is not compared by uhdm-cmp nor by the strict comparator. What is left in xo07 etc.
  is the pre-existing `6'o7x` decompile residue.
- XA a67 (`p::g(A) & 8'd1`): the bytes differ in one compressed byte, the dump, the object list and the strict
  comparison of base and patched are equal: no content moved.

## 3. Attack grid (items 3 to 6)

Held-out cells under the verifier's scratch, 175 cells (171 + the four A3 cells), both views, base / implementer / verified against golden:

- A, A2, A3 (law 2, 52 cells): each raising event before and after a select, left and right operand, one level
  deeper on each side, a second statement, two parameters around one event, the same parameter before and after,
  a generate-for of three iterations; concatenation, replication, add, sub, mul, div, mod, unary minus and plus,
  logical and, comparison, shift, cast, a ternary with a non-folding taken branch, a bit-select and a part-select in
  an index.
- U (law 2's operator list, 48 cells): `((L op L) & R[0]) & n[0]` for every binary and unary operator, `inside`, the
  casts, `$signed`, `$clog2`, concatenation, replication, ternary. Golden raises at `=== !== ==? !=? -> <-> ~^ ^~`
  only; `inside`, the size cast, `$signed` and the type cast are CMP_FAIL on every binary for other causes (not
  judged); u45 (`logic [1:0]'(...)`) is rejected by slang (not a usable cell).
- B (law 1, 25 cells): XOR of three operands, reduction XOR, XOR under AND and OR and the other way round, under a
  unary, a replication, a comparison, a shift, an addition; `^~`; the holder a net declaration assignment, an
  always_comb, a port connection, an instance override, a localparam, a generate condition, a generate-for of three
  iterations, a generate-if, two instances one overridden.
- C (law 3, 22 cells): indexed part-select, part-select of a typed parameter, a later localparam (slang rejects it),
  user calls with one and two arguments, nested in an operand, after the parameter, `$clog2`, `$signed`, `$size`,
  `$bits`, a cast by type and by size, a struct member.
- D, D2 (user calls, 22 cells), W (whole-fold order, 6 cells), the master's y01 and y02.

Results on the verified binary, parse view (the elaborated view the same): 66 cells convert, 79 equal on both, 0
leave STRICT_EQUAL, 9 move toward golden without converting (C c06 c07 c20 and D d22: the cont_assign fold of a call,
pass 503's residue; W w02 w03 w04 w06: other causes; D/d05 `($bits(B) ^ A[1]) | x[0]`: A now golden's, golden also
types B through the system call's argument, a site the pass does not touch), the rest keep the base's bytes. No
cell has a key neither golden nor the base has (idlist, both views).

Coverage on this grid (175 cells, every param_assign's right-side typespec, both views alike): golden's typing
differs from the base's in 86 cells; the verified binary writes golden's typing in 77 of them. The 9 left: the
named residues a28, a30 and d15 (the base's bytes); C/c19 (a part-select in a generate-for: the generate-scope
abstention of § foldPreScanStop779, P7/p09); and five cells of other sites the pass does not touch, all with the
base's typing: B/b17 (a generate condition), D/d05 (a system call's argument), U/u40 and u41 (`inside` and a size
cast as an operand: the pre-scan classifier stops at them, UHDM steps over the operation), the master's y02 (C and
P2, below).

What every cell shares and the cell that flips it: one module per cell (y01 has two instances, B/b25 two instances
one overridden); untyped parameters `4'b0` (C, D2, y01, y02 have typed ones, W nonzero values, D 8'h3c); the holder
a continuous assignment (B b13 b14 b23 b24 b17 flip it); module scope (B b15 b16, A a44 generate blocks).

Master's held-out cells (item 6), param_assign right-side typespecs, golden / base / verified:
- y01: CMP_FAIL on the base, STRICT_EQUAL on the verified binary in both views (every param_assign golden's).
- y02: CMP_FAIL on all three; the verified binary writes the base's bytes in both views. The implementer's binary
  typed A's elaborated value (logic_typespec without location, golden int_typespec located) through the XOR of
  `g(B) ^ A[1]`; § userCallArgRaises779v removes it. Pre-existing on base and verified alike: C's elaborated value
  without location (golden located) and P2 with a located logic_typespec (golden none).

`--parent 3` (item 7) of the strict comparator against golden, on every cell uhdm-cmp reads equal on the base (1242
cell-views): the sum falls from 680 (base) to 562 (verified); it rises on D/d03 and d08 only (0 -> 3), cells the
base had STRICT_NOTEQUAL at the parameter's typespec (the walk stopped there): the three parent differences are the
range constants of the function formal's typespec, which the base writes the same (the patched/base dump diff holds
only the parameter's typing). Cells with an object neither golden nor the base has: 0.

## 4. Residues (tools/probe/v11u779repro/cases/R)

- a28 `{{1'b0}, R[0]}`: a whole fold; golden does not reduce the nested concatenation and keeps R located; the
  whole-fold harvest types R (base and verified alike).
- a30 `((a & a) + 4'd1) & R[0]`: the add's signed path raises in golden; ours does not (base and verified alike).
- d15 `(k(B) ^ A[1]) | x[0]`, k the identity: golden types A, ours does not (base and verified alike).
- w01 `(R[1] ~^ R[0]) / Q[0]`, w02 `% Q[0]`, w03 `Q[0] / (R[1] ~^ R[0])`: CMP_FAIL for other causes; the typing of
  Q is golden's on the verified binary in all three (w02 and w03 were the base's error, w01 the implementer's).
- Not this site, unchanged: a generate condition `if (R[0] ^ R[1])` types R in golden, not in ours (B/b17); a
  system call's argument (`$bits(B)`) types B in golden (D/d05); a user call's cont_assign fold (C c06 c07 c20, D
  d22: pass 503's residue).

## 5. Boundary with pass 780

Pass 780 (law genXorFolds780, delivered, not in this tree) opens `^` in the generate-scope fold of law 503, the fold of
the cont_assign's own value. This pass decides only which parameter's elaborated value is retyped. Its whole-fold
clauses (§ foldPreScanStop779, the whole-fold parts of § reduceInvalidStopsLaterSelects779, § divisorFirst779v and
§ userCallArgRaises779v) run in harvest276, the module-body branch; in a generate scope the harvest reads every select
base (selectReadNeedsReduce50's srlgHarvestSelBases50) and the pass abstains (P7/p09). The scan path (not a whole
fold) runs in generate scopes too (B b15 b16, A a44: converted).

## 6. Gate

Prediction, written before the gate: probe `regressions=0`, conversions = the implementer's 36 (r11u427repro XO 19 and
OT/ot11, r11u276repro RK 7, v11u276repro VR 5, r10earl_repro ss tl ud ue), only-fresh = 110 (the 57 r11u779repro
cases and the 53 v11u779repro cases); surelog, uhdm2rtlil, svtests: no mover (tnoc may read
TIMEOUT under load); a suite row that moves can only be a concatenation with an unfolded operand before a parameter
bit-select (§ concatStopsAtUnfolded779v) or a user call with a parameter argument before one (§ userCallArgRaises779v).

The gate on verified.bin (md5 f896ed5f79162643c6745597ae319efd), stages probe, surelog, uhdm2rtlil and svtests, exit
0 (7673 of 7675 golden runs served from the cache):
- probe `regressions=0 conversions=36 changes=0 only-fresh=110 only-committed=0`: the 36 CONVERSION lines are exactly
  the predicted 36 (the implementer's gate's list, name for name);
- surelog `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`;
- uhdm2rtlil `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`;
- svtests `regressions=0 conversions=0 changes=0` (tnoc did not time out this time).
Movers against the prediction: exactly as predicted; no suite row and no sv-tests row moved.

Content scan of the gate against the control sweep of the base (control/base775), strict comparator built against
UHDM v1.96, `--canon-fullname 2`: 61021 pairs with different bytes, 60868 STRICT_EQUAL, content moved in 151:
- 110 ONLY_SWEEP: the 57 r11u779repro and 53 v11u779repro cases;
- 36 STRICT_NOTEQUAL: the 36 conversions;
- 5 STRICT_NOTEQUAL open rows: r11u427repro XO xo07, xo11, xo20, xo21, xo23, read against golden in section 2 (every
  reached key nearer to golden, none above golden's count, both views; the dump growth is the print order of the
  location-less typespec blocks);
- 2 RAW_STRICT_EQUAL: r11u123canon arms/t07 and the sv-tests tnoc row, the two rows every scan lists.
No surelog, uhdm2rtlil or sv-tests row moved in content (BuildUVMPkg and MiniAmiq included, both modes), so no
downstream verdict can move.

No independent second verifier ran beside this one.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds passes 777
and 778 (landed after the verifier's base was made; 777 changes
src/ParamEmit.cpp at another site, law 238's drain): no conflict,
the line count of the source equals the patch's and its change
equals the verifier's tree line for line. On the landing binary,
against the landing binary of the head, both modes, every run of
our binary exits 0:

- The 110 equal cases of this pass (57 of the implementer, 53 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`. z01
  (untyped and typed parameters read as bit-selects under XOR
  chains with nets, conditionals with a net and a parameter
  condition, an XNOR, a reduction XOR, an addition, a parameter
  as index; two instances, one overridden) goes from failing
  `uhdm-cmp` to STRICT_EQUAL in both modes. z02 (localparams
  folded from part-selects, bit-selects, a user call, `$bits`, a
  cast and a conditional, and the same in continuous assignments)
  keeps the head's bytes in both modes: on the implementer's
  binary it moved away from golden through `g(B) ^ A[1]`, which
  the verifier's law for a user call's argument closes; the two
  differences left are the head's.
- One older held-out cell moves: a cell of pass 753's time (fill
  defaults relayed through instances) goes from STRICT_NOTEQUAL
  at a `type` field to STRICT_EQUAL in both modes (72 objects
  golden lacks leave; no key lost).
- 88 further held-out cells of passes 745 to 778 and seven pair
  cells of pass 750: the control's bytes in both modes. No cell
  holds an object neither golden nor the head has.

### The landing gate

The full gate on the landing binary: exit 0, no regression in any
stage. The movers, as the verifier's gate predicted: 36 probe
cases from NOT_EQUAL to EQUAL (the 20 of r11u427repro, 12 of
r11u276repro and v11u276repro, 4 of r10earl_repro) and the 110
cases of this pass fresh and EQUAL; no row of the Surelog,
uhdm2rtlil and downstream stages moves. In the sv-tests stage the
tnoc row read TIMEOUT under the machine's load (its baseline
status, DIFFERENT, is kept; the gate counts it as a change, not a
regression; its database is not this pass's to move: the content
scan reads no sv-tests row as moved). Content scan against the
head's sweep: beside the pass's cases and the 36 conversions,
content moved in five open cases of r11u427repro (XO xo07, xo11,
xo20, xo21, xo23: golden's typespecs now, by the verifier's key
counts; not equal at a decompile as before); nowhere else.
