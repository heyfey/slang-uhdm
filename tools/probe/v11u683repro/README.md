# v11u683repro: verification of pass 683

Base 54e847917 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4). The
implementer's binary was rebuilt and re-run as given (md5 of its frozen copy
equals `build/slang-uhdm` as the implementer left it). The pass was verified in
place in the implementer's worktree, so there was a single agent tree.
Direction everywhere: golden = Surelog = LHS / `-`; ours = RHS / `+`.

## Verdict

| law | verdict |
|---|---|
| § genCondBinaryReadUnnamed683 | ACCEPT-WITH-FIX (§ genCondPathParentless683v, § genCondOuterOp683v) |
| § defGenBaseSelIdxAtPath683 | ACCEPT-WITH-FIX (§ defGenBaseSelIdxTargetAbst683v) |

## What broke and the fixes

1. **The reduced operation had the wrong parent (law 1).** The implementer's
   law writes the reduced operation of every binary operation that holds the
   read with no parent. Golden leaves it without a parent only when every
   expression between it and the condition is one of these: parentheses, the
   LEFT operand of a binary operation, or a `?:` (its predicate or an arm).
   In two positions golden hangs it under the enclosing reduced operation
   instead:
   - under a binary operation's RIGHT operand (`1 == (P.m + 0)`,
     `x || P.m == 1`);
   - under a unary operator (`!(P.m == 1)`).

   This showed up as an object without a parent that golden parents. The
   flagged cells were the implementer's gc22 and gc24, and v01, v02, v04 and
   v07 of the held-out grid. The comparators read some of these cells as
   STRICT_EQUAL because neither of them follows vpiParent.

   - § genCondPathParentless683v (switch `R11V683_GENCONDPATH_OFF`): in those
     two positions the law abstains and the base's bytes stay.
   - § genCondOuterOp683v (switch `R11V683_GENCONDOUTER_OFF`): the target's
     form needs more than an abstention, so this is written as golden writes
     it. The target's form (`k == P.a || k == P.b`) is the right comparison of
     the condition's own logical and / or, where the left operand is a
     comparison of the law's forms. Golden writes that operator as a reduced
     operation:
     - it has no parent;
     - its operands are two 1-bit BIN constants (`vpiBinaryConst`), each
       side's value in the last iteration;
     - each constant spans that side's LEFT operand;
     - the right comparison's operation hangs under it.

     Measured on gc22, gc24, v07, w01 to w04, w07 to w09, w11 and w12. Every
     operation written in these cells is byte-identical to golden's top-level
     block (`topops.py`).

   With the path rule alone, `cond_pattern_packed_struct_array_elem` lost its
   conversion. It has exactly this form. With the outer operation written it
   converts again (STRICT_EQUAL in default and testflags), and it now holds 7
   more of golden's objects than the base. The implementer's version held 2
   more.

2. **Assignment targets (law 2).** Probe cases r11u173verify/sb/s01 and
   v11u164repro/SB/s04 (`assign s[i+1].f[0] = ..` in a generate-for) read
   nearer by strict count, but further by key: oo 14 to 16, go 14 to 16,
   idnew 2, in both modes.

   Per copy:
   - golden hangs the definition-view index at the path, and the three
     elaborated copies at the bit_select;
   - the base has the definition copy at the bit_select and the elaborated
     copies at the path, swapped by § hierPathSelIdxAtPath178's elaborated
     arm;
   - the law moves the definition copy to golden's parent. That leaves 4 at
     the path, where golden has 1 and the base 3.

   Grid L shows the same thing for a packed or an unpacked array, with or
   without a leaf select (l1, l2, l4, l5). Golden's elaborated copies of
   bi_r3 are at the path, so there the law was a pure gain. I could not tell
   which property separates bi_r3 from l4.

   - § defGenBaseSelIdxTargetAbst683v (switch `R11V683_TARGETABST_OFF`): the
     law abstains on a continuous-assignment target, the definition view's
     SEL route. As a result s01, s04, r11u144repro/grid/hg/d and
     v11u257repro/G/vg04 no longer move, and bi_r3 goes back to the base.
     The 12 conversions and r10vrgg17repro/v8 keep their moves.

## The master's points

1. **k01, k02, k03 "further by dump lines".** This comes from how `diff`
   aligns the dumps. The new top-level weakly referenced operation is written
   at another position than golden's, so `diff` counts its block twice.

   | cell | multiset dump distance (golden to base / to patched), default and elab | go (golden objects missing, base / patched), default |
   |---|---|---|
   | k01 | 191/174 and 191/174 | 31/29 |
   | k02 | 2816/2750 and 2946/2880 | 396/388 |
   | k03 | 329/312 and 1211/1194 | 35/33 |

   Every operation the law writes in these cells equals a golden top-level
   block byte for byte, in both modes. golden/base/patched counts of golden's
   blocks that the law writes:
   - k01: the generate-if under two for levels (20:11), 1/0/1.
   - k02: the int member, 16:9 ×2, 2/0/2; the module-local struct, 21:9 ×2,
     2/0/2.
   - k03: `pt.X == 0` left of `&&` (13:9), 1/0/1.

   Golden's operations that the law does not write, golden/base/patched
   1/0/0 in each case:
   - k01:
     - the generate-case inside a generate-for (28:11). The law covers only
       generate-if, and the base writes no typespec there either.
     - the module-level if, the module-level case and the loop condition.
       Golden writes nothing there.
   - k02:
     - the nested member `pt.S.A` (11:9). The law abstains (nested read).
     - the parameter tree of the overridden instance. This is gc_r4's other
       cause: golden copies the whole `ALT` pattern operation tree under the
       instance's param_assign, and the base writes none. The law fires only
       for the default instance and adds nothing to it.
   - k03:
     - `pt.Y == pu.Y` (10:9), which has both operands the same constant;
     - the shift `>>` (12:10) and `**` (18:9). Neither is in the law's
       operator table, so the law abstains.

     For Y, the last read in scan order is `**` (an abstention), so Y keeps
     the base's bytes. Golden's Y hangs at the `**` operation.

   Literal forms: golden writes the operation for every literal form. Its
   other operand is the literal's own constant:
   - `5'd1`: DEC, size 5;
   - `'d1`: DEC, size -1;
   - `'1`: UINT 31, size -1, which is the member's all-ones;
   - an unsized decimal: UINT, size 64, which is what the law writes.

   So the rule is not that the other operand must be unsized. The law
   reproduces only the unsized-decimal constant form and abstains on the
   rest, which keeps the base's bytes (gc_r1 to gc_r3, SAME).

   Pass 678's hunks (`emitInstance`, `emitGenScopes`: pass 678's generate-if level law)
   do not touch `stampInPlace498`, where this law sits. There is no textual
   overlap.

2. **Law 2's flagged names are the base's debt.** For each flagged key the
   base already writes the hier_path with that name: `pick[s<<1].h`,
   `pick[s^t].h`, `pick[{s[0], t[1:0]}].h`, `pick[3's + t].h`,
   `pick[L + bp::P].h`, `pick[fs + 1].h`, `pick[$bitss + 1].h` (base 3
   occurrences each, golden 0), and `pick[N + 1].h` / `pick[s + N].h` (base
   7, golden 4).

   Golden's names for the same paths are `pick[s << 1].h`, `pick[s ^ t].h`,
   `pick[{,1:0}].h`, `pick[].h` (cast and call), `pick[L + 2].h`,
   `pick[ + 1].h`, `pick[$bits(s) + 1].h`, and in the elaborated scope
   `pick[1 + 1].h` / `pick[s + 1].h`.

   Golden hangs each of these index operations at the hier_path. The law
   moves exactly the base's `^bit_select` copy there (ids: golden 2 at the
   path, base 1 + 1, patched 2 at the path). b02 per assignment: idnew 0,
   oo 80 to 78, go 88 to 86, both modes.

3. **Probe movers on the verified binary** (prun, both modes, lcobjects):
   - The 12 conversions are STRICT_EQUAL in both modes, and nearer or equal
     in oo and go.
   - r10vrgg17repro/v8: oo 2 to 0, go 2 to 0.
   - hg/d, s01, s04 and vg04: back to the base (target abstention).
   - struct_array_elem_pattern_assign: by keys oo 37 to 36 and go 17 to 16
     in both modes; multiset 360 to 354 and 310 to 304.
4. **Weakly referenced copies.** lcobjects over every grid in both modes: 278
   cells on fix3 plus 6 on the last three pair cells. No cell has go_n > go_p
   or oo_n > oo_p. The only FLAG lines are law 2's base-debt names (b01, b03,
   bi_r1, bi_r2), item 2. The converted row's go is 32 to 25 in both modes.
5. **Abstentions and residues.** Each one keeps the base's bytes (pn SAME) or
   is nearer by keys:
   - gc_r1, gc_r2, gc_r3, gc_r6, gc_r7, PF: SAME;
   - gc_r4, gc_r5: go 2 nearer;
   - bi_r1, bi_r2: the base's names;
   - bi_r3: SAME;
   - bi_r4: nearer.
6. **Implementer's slips.** The worktree holds only the patch files and
   tests/LAWS.md. Every case under tests/probe/r11u683repro reads
   STRICT_EQUAL in both modes on the verified binary. gc22 and gc24 now carry
   § genCondOuterOp683v in their LAW files.

## Attack grid (held out; gridsrc G and L)

Axes:
- the operation's position: root, left, right, under a unary, under `?:`
  (predicate, true arm, false arm);
- the operators: `==`, `!=`, `<`, `>=`, `<=`, `+`, `-`, `%`, `*`, `&&`,
  `||`;
- the operand forms: genvar left/right, unsized literal, a literal above
  2^32, a second struct parameter's member, an unpacked int struct, a packed
  int struct;
- where the condition sits: an else-if chain, a for inside an if, two loops
  reading the same member, a generate-case in a for, an always_ff in the arm;
- instances: one, two default instances, a child in a generate-for (3
  iterations);
- names: varied (`cfgpkg::DEFAULTS`, `CONF.beta`, `lane`, `idx`);
- a three-way `||`, a bare read right of `||`, parenthesized sides;
- law 2: assignment target against right side, packed against unpacked, leaf
  select or not.

Coverage (cells where golden writes the parentless operation):

| law | cells where golden shows it | the law reproduces it (STRICT_EQUAL, ops byte-equal) | residue |
|---|---|---|---|
| law 1 + fixes | G: 38 (all of them) | 28 STRICT_EQUAL both modes | 10: v05, v14, w07 (another cause; the law's operations byte-equal golden's); w06 (a bare read right of `||`: golden re-parents it under the outer operation, a gap); w05 (three-way, abstained); v16 (generate-case, not reached); v01, v02, v04, v27 (abstained, pn SAME) |
| law 2 | L: 5 | l3 STRICT_EQUAL | l1, l2, l4, l5 (targets, abstained, pn SAME) |

What every cell has in common, and the cell that flips it:
- one file: not flipped. Every case of the campaign is one file.
- the struct parameter: package localparam default (flipped by the
  module-local localparam in master's k02); a packed struct (w07 unpacked);
  members of logic or int (w07, w09).
- the condition sits in an if-generate nested in a generate-for (v10 for in
  if, v09 else-if, v18 always).
- module ports are always `a`/`o` (v13 flips the names).

## Switch-off identity

Script offchk.sh, run on 143 cases × 2 modes = 286 cells:
- with `R11U683_OFF=1`, or with both U switches, the verified binary writes
  the pristine binary's bytes;
- with `R11V683_OFF=1`, or with `R11V683_GENCONDPATH_OFF=1
  R11V683_TARGETABST_OFF=1`, it writes the implementer's binary's bytes.

Result: bad=0.

## Prediction of the gate movers (written before the gate)

- probe:
  - conversions: the implementer's 12 (§ defGenBaseSelIdxAtPath683);
  - changes: r10vrgg17repro/v8 (nearer). hg/d, s01, s04 and vg04 no longer
    move;
  - only-fresh: 57 + 29 = 86;
  - regressions 0.
- surelog: no mover.
- uhdm2rtlil: conversions cond_pattern_packed_struct_array_elem default and
  testflags. struct_array_elem_pattern_assign moves content but stays not
  equal.
- svtests: no conversion. Content may move in rows with a member path under
  an operation-indexed base select in a generate block's continuous
  assignment. Candidates by grep, fenced: veer-el2 el2_dec_pmp_ctl,
  black-parrot bp_be_calculator_top, ibex prim_arbiter_tree_dup. No sv-tests
  source has a struct parameter member in a generate condition.

## Gate and content scan

Gate on the frozen verified binary:
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0.

- probe: `regressions=0 conversions=12 changes=1 only-fresh=86 only-committed=0`
  - conversions: the implementer's 12 (r11u149verify cmp/c2 and el/n05;
    r11u308repro EC/ec40, ec41, ec42; r11u574repro hb/hb19; r11v145repro
    bso/x06; v11u137repro k06; v11u144repro el/x3; v11u308repro VA/va07,
    VM/vm09, VX/vx12);
  - change: r10vrgg17repro/v8 (fullname 4 to 2).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`
  (cond_pattern_packed_struct_array_elem, default and testflags)
- svtests: `regressions=0 conversions=0 changes=0`

The movers are as predicted. None of the sv-tests candidates moved content.

Content scan against control 54e847917: 304 pairs moved.

| pairs | reading |
|---|---|
| probe: 12 conversions + r10vrgg17repro/v8 | the gate's movers |
| probe: r11u123canon arms/t07 (RAW_STRICT_EQUAL) | the pristine binary run in this worktree is byte-identical to the verified one: the control's checkout path |
| probe: the 86 new cases (ONLY_SWEEP) | this pass's cases |
| uhdm2rtlil: struct_array_elem_pattern_assign, both modes (open, the only uhdm2rtlil row whose bytes moved while it stays not equal) | nearer: keys oo 37 to 36, go 17 to 16; multiset 360 to 354 and 310 to 304; no new key |
| uhdm2rtlil: 17 ibex/prim_lfsr_perm rows × 2 modes; surelog: SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave × 2 modes | the pristine binary in this worktree (verify_golden.py, jobs 2) against the gate's database, uhdm-strictcmp --canon-fullname 2: 45 of 45 STRICT_EQUAL. The `__FILE__` / column path noise |
| surelog Tnoc × 2, sv-tests generated/tnoc (RAW_STRICT_EQUAL) | Tnoc: pristine and verified byte-identical (canon overflows) |
| sv-tests: 156 NOT_EQUAL, all UVM (chapter-16 *-uvm, testbenches, uvm, generated uvm_*) or chapter-18 constraint rows | a spread sample of 10 (every 16th): pristine against verified STRICT_EQUAL under --canon-fullname 2, 10 of 10 |

No open row moved away from golden.

## Landing check (master, land-change 1a)

The verified patch on the head after passes 680 and 681, landing
binary against the binary of that head: 6 held-out cells
(`landing/`) and the first pair of every clause table, 14 cells,
both modes. Every run exits 0. In each mode 5 convert to
STRICT_EQUAL, 2 stay equal and 7 stay open. No cell holds fewer of
golden's objects than the base (`landing/k01` 31 to 29, the outer
operation's pair 33 to 26), none a new object without a parent
that golden does not have; reached objects beyond golden over all
cells 553 to 531.

Seven cells read MORE lines in a plain diff of the dumps than the
base (`landing/k01`, `k02`, `k03` and four pair cells that convert
to STRICT_EQUAL). The master measured them again without regard to
line order (the multiset of dump lines, object numbers
normalised): every one is nearer in both modes (k01 187 to 172,
k02 2742 to 2678, k03 263 to 246; the pair cells 204 to 152 and
167 to 152). The plain diff rises because golden's parentless
operations are printed in another place of the dump; the order-free
distance and the object lists are what the check reads here.

Two cells hold keys above golden's and the base's count, named:
`landing/b01` (four keys) and `landing/b03` (five), an `operation`
under a hier_path whose NAME is the base's (`pick[s<<1].h` where
golden writes `pick[s << 1].h`; `pick[N + 1].h` for the elaborated
copy golden names `pick[1 + 1].h`): the law moves the base's index
operation from the bit_select to the path, where golden has it, and
the path's name is the older difference ("Law 2's flagged names"
above). Golden's objects missing fall in both (39 to 33, 62 to 60).

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil 2 conversions
(cond_pattern_packed_struct_array_elem in both modes). Surelog,
sv-tests and downstream: no row changed. Probe: 86 new cases, all
equal; 12 older cases convert (r11u149verify c2, n05, r11u308 ec40
to ec42, r11u574 hb19, r11v145 x06, v11u137 k06, v11u144 x3,
v11u308 va07, vm09, vx12) and r10vrgg17 v8 moves nearer. Content
scan against the control sweep: the converted row and one open row,
struct_array_elem_pattern_assign, nearer in both modes (54 to 52
keys).
