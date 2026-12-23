# Pass 756 (verifier): the BlackBePipeInt chain, seven laws

Base: a64f940fb, the pushed head. The implementer wrote the pass on
09dafc3b9; the master moved it onto the head. Pins: slang v12.2, Surelog and
UHDM v1.96, uhdm2rtlil v0.71.4. In every diff and table golden (Surelog)
comes first and ours second. "Base" is the head's binary, "rebased" is the
implementer's pass as moved, and "verified" is the rebased pass with this
verifier's one fix.

## Verdict per law

| law | verdict |
|---|---|
| § ternPickedMemberRead756 | ACCEPT-WITH-FIX. One break: a base chain whose hop reads a different member (`B.b = D.a`, read as `X.b = B.b`) typed the shared value with the first hop's member b. Golden uses the member the chain ends at, a (probe v11u236repro E e06, held-out k1). Fixed by § ternPickLeafMember756v. |
| § castHexLeadZeroKept756 | ACCEPT. The boundary is pinned on pairs (item 3 below). |
| § elemSelStructReadTs756 | ACCEPT. The law's objects match golden on every P cell. What remains on those cells is the unnamed-reference divergence that the same cell has without the read (pa / pa0, p1 / p2). |
| § ternValMemberReadTs756 | ACCEPT. Named gap: a parameter declared with a keyword integer type (sd, sh). |
| § ternUnpickedArmUnread756 | ACCEPT. It does not move the row's bytes. Its pair q2 / q1 holds. |
| § ndaParamCloneMemberTs756 | ACCEPT. It does not move the row's bytes. Its pairs hold, and a held-out cell converts by this switch alone (ri, ri2). |
| § hpSelParamCloneTs756 | ACCEPT. Named gaps: a `parameter` and a generate-scope localparam. Ours does not fold the read there at all, and that divergence comes ahead of the law. |

BlackBePipeInt reads STRICT_EQUAL in both modes on the verified binary (372440
and 371460 objects), with bytes identical to the rebased binary's. Each switch
of the five the row needs, set alone, gives CMP_NOTEQUAL. R11U756_TERNUNPICKED_OFF
and R11U756_NDACLONETS_OFF give the row's bytes unchanged.

## The verifier's fix (src/ModuleEmit.cpp, stampPatElemMemberRead583)

| fix | switch | effect | cells |
|---|---|---|---|
| § ternPickLeafMember756v | R11V756_LEAFMEMBER_OFF | When the base's-side chain of § ternPickedMemberRead756 follows a member read to another parameter's member, the element's typespec is the member the chain ends at. Before the fix it was the member the element reads. | k1 (`B = '{a: D.b, b: D.a}`, `X = '{a: B.a, b: B.b}`) and probe v11u236repro E e06: STRICT_NOTEQUAL line to STRICT_EQUAL in both modes. k2 (same members) and k3 / k4 (picks) are unchanged. |

Before the fix, golden had integer_typespec line 4 (member a) on e06's three
constants and ours had line 5 (member b). `uhdm-cmp` reads the two alike, so
only the strict comparator showed it. With the fix both cells are STRICT_EQUAL.

## Switch-off identity

All runs are on 171 cells (the implementer's 73, mine 77 at the time of the
run, and the 21 probe movers) in both modes, plus the row in both modes.

- Verified with `R11U756_OFF=1` gives the base's bytes on 342 of 342 cell
  runs and on the row in both modes.
- Verified with `R11V756_LEAFMEMBER_OFF=1` gives the rebased binary's bytes on
  342 of 342 runs and on the row.
- Rebased with `R11U756_OFF=1` gives the base's bytes on 146 of 146 runs of
  the implementer's grid and on the row.
- Every run of our binary exited 0. `uhdm-dump` succeeded on every database.
  The comparators returned only their verdict codes (255 for not equal, 2 for
  STRICT_NOTEQUAL).

## Item 1: the merge

All 47 cases of tests/probe/r11u756repro are STRICT_EQUAL in both modes on the
rebased binary and on the verified binary. The implementer's 73-cell grid
reproduces the implementer's table cell for cell in both modes.

I wrote cells where 756 meets the laws landed since the implementer's base:

| cell | 756 meets | base | verified |
|---|---|---|---|
| V/v01 | 755's logical fold: condition `(enable_lp && (O.w == "inv"))` | CMP_FAIL | STRICT_EQUAL both modes |
| V/v02 | 755: condition a localparam `= (a == "inv") \|\| (b == "inv")` | CMP_FAIL | STRICT_EQUAL both |
| V/v03 | 748: the same `?:` inside a package concatenation | STRICT_EQUAL | the same bytes |
| V/v04 | 748 + 756: a concatenation and a pattern element in one package | CMP_FAIL | STRICT_EQUAL both |
| V/v05 | 752: a module localparam `= cfg_pkg::fin_cfg.width` | CMP_FAIL | CMP_FAIL, nearer (526 to 552 dump lines / 553 to 579). The patched binary writes no line that golden lacks. |

## Item 2: s01, the master's held-out cell

The first divergence left on the rebased binary is the same in both modes and
for both comparators. In module pipe's definition listing, golden lists the
imported parameter `b_pkg::dflt_banks_lp` (`localparam int unsigned
dflt_banks_lp = base_cfg_p.banks` in b_pkg) as `ref_typespec
(work@pipe.dflt_banks_lp) -> int_typespec 29:14`. Our `ref_typespec` has no
actual. The strict comparator's path is `design > module_inst >
parameter(dflt_banks_lp) > ref_typespec > int_typespec`, NOT_EQUAL stage1.
The construct is a module that imports a package whose localparam reads
another package's struct member. There is no `?:` in it, so it is a cause
that the row does not have, and no law of this pass covers it.

On the base, the first divergence was cause 1 (the pattern constant 15:19
lacking `ref_typespec (a_pkg)`), and the pass moves past it. The reductions
are under the verifier's scratch and not in the patch:

- s01a: without the b_pkg import.
- s01d: without the b_pkg import and with one instance only.

In both, the next divergence is the instance's `int unsigned banks_p =
proc_param_lp.feat[0] ? proc_param_lp.banks : 1`. Golden types the value 2
with the member's integer_typespec under `ref_typespec (work@top.u1)`; ours
uses banks_p's declared int_typespec. The rule is § ternValMemberReadTs756's,
but the parameter carries a declared keyword integer type. Ours does not take
the member type there, and neither does the base (cells S/sd, S/sh: base and
verified bytes are equal there). This is the gap named below. Two instances
make no difference: s01b and s01c, with one instance each, have the same first
divergences.

In the definition listing, golden also keeps big_cfg_p's elements as
`tagged_pattern` where ours flattens them. That is the d1 / m1 abstention: the
reader is outside the package.

## Item 3: the boundary of § castHexLeadZeroKept756

The base dropped the zeros only on law 526's road: a size cast `W'(...)` over
a hex literal with x, z or ? digits whose leading digits are zero, as a
package parameter's initializer or a module's read of one. The X cells show
the value golden / base / verified:

| cell | form | golden | base | verified |
|---|---|---|---|---|
| x1 (impl.) | `20'('h0_0???)` | 00000000???????????? | ????????????????????  | golden's |
| xa | cast 16, narrower than the digits | 0000???????????? | ???????????????? | golden's |
| xb | `24'('h000??)`, no underscore | 16 zeros, then ???????? | all ? | golden's |
| xc | `'sh0_0???`, signed | 00000000???????????? | all ? | golden's |
| xf | 80-bit cast, `'h0_0000_0000_0000_0000_0???` | 68 zeros, then 12 ? | all ? | golden's |
| xi | `12'('h0??)`, cast as wide as the digits | 0000???????? | all ? | golden's |
| xl | `'h0x?` | 000000000000xxxx???? | xxxxxxxxxxxxxxxx???? | golden's |
| xn | a module reads the package's M | the image above | all ? | golden's |
| xd2 | `'h00??` | 00000000???????? padded | all ? | golden's |
| xd | `'o00??`, octal | OCT:00?? kept unfolded | the same | the same |
| xe | `'b0000_????`, binary | 0000000000000000???? | the same | the same |
| xg / xh | no cast (typed / untyped) | HEX:00??? kept | the same | the same |
| xj | `20'(8'h0??)`, sized narrower than its digits | 20 ? (cut to 8 bits, then padded with ?) | the same | the same |
| xk / xk2 / xp | a nonzero digit before the unknown ones | zeros kept by the 0 pad | the same | the same |
| xm / xo / xq | module localparam, typed parameter, generate-scope localparam | 00000000???????????? | cast kept unfolded (HEX:00???) | the same as the base: gap |

The master's s02 forms are a casez item in a statement, a sized literal
outside a cast, and `==?` against a typed localparam. None of them goes
through law 526's image, which is why the base is already right there. Golden
writes the cast's size with vpiBinaryConst and no decompile in a package
param_assign; the parameter's own decompile is `20'b...`, as x1.

## Item 4: § ternPickedMemberRead756 clauses and movers

The held-out grid T has 25 cells and K has 4. Every cell runs in both modes.

| axis | cells | result |
|---|---|---|
| condition: member comparison (read of the same member) | t13, t14 (3 deep), t21 (all members), t24, t25 | STRICT_EQUAL |
| condition: a literal or a bit parameter (reads nothing) | t02, t01 | Nearer. What remains is the e2 abstention: the other base is read only in the arm not taken, and golden keeps its pattern unflattened. The base has the same lines. |
| condition: a function call | t03 | Nearer. Golden keeps the whole pattern unfolded; the base folds it (older). |
| condition: unknown (`1'bx`) | t04 | The law abstains with the base's bytes. |
| picked arm: plain parameter, `{read}`, `32'(read)`, `read + 0` | t05 to t08 | The law abstains with the base's bytes. Golden types the fold (gap). |
| element: positional, `default:`, array pattern | t09, t10, t12 | The law abstains with the base's bytes. For t09 and t10 golden types the picked read's fold (gap). |
| element in a nested pattern | t11 | Nearer. The elaborated listing keeps the `?:` where golden folds (gap). |
| reader: two importing packages | t15 | STRICT_EQUAL |
| reader: generate block, module instances, an importer that reads | t16, t23, t22 | Nearer. The patched output equals the direct read's base output at every moved object. Pairs t16c, t23c, t22c: the direct form has the same first divergence. |
| reader: class localparam, module parameter port | t17, t19 | Older divergence ahead (t19: the law abstains). |
| unpacked struct | t18 | uhdm-cmp equal. Strict: one fullname, the base's work@top naming. |
| bases written with the package scope | t20 | Older divergence ahead. |
| cross-member chain | k1 (fixed), k2, k3, k4 | STRICT_EQUAL |

Imported copy names: t15 (two importing packages that read nothing) and the
implementer's i2 (one importer) both read STRICT_EQUAL, so the row's
175-reference rename to the importer holds with two importers as well. In
t22 / i1 (an importer reads the pattern), golden keeps the importer's copy
unflattened. This is the named abstention i1, and the patched output there
equals the direct read's (i3, t22c).

The 21 probe movers, both modes, base against verified:

- Conversions to STRICT_EQUAL (12): t01, t08, b01, s11, tp02, tp05, tp09,
  tp10, tp12, tp15 and bp02, plus v11u236 E e06, which converts with the fix.
- NOT_EQUAL to STRICT_NOTEQUAL (7): t07 (line), s01, s02, s03, s05 and d02
  (fullname), and bp03 (line).
- Nearer without a verdict change (2): d04 and s16 (1928 to 1846 dump lines).

On every mover the patched binary writes no line that is not already in the
golden-vs-base diff, and lcobjects flags nothing.

## Item 5: § elemSelStructReadTs756

Cells pa (enum label index), pd (genvar through a parameter port, three
instances) and pe (two instances with different overrides) read uhdm-cmp
equal. The strict comparator shows only fullname differences: 3 on pa, pd and
pe, against 3 on pa0, which is pa without the read. The implementer's
p1 / p2 pair shows the same with 2 and 2. The law's own objects are therefore
golden's, field by field. The remaining unnamed reference (golden `''`, ours
`work@top` or `work@leaf`) is the older divergence p2 / pa0 have without the
law.

Named residues with older divergences ahead of the law:

- pb: localparams in the module body.
- pc: an unpacked array; the law does not fire there.
- pf: a sum of two member reads. It is nearer; the remaining divergence is the
  fold of the sum.

## Item 6: § ternUnpickedArmUnread756, § ndaParamCloneMemberTs756, § hpSelParamCloneTs756

- R11U756_TERNUNPICKED_OFF and R11U756_NDACLONETS_OFF give the row's bytes,
  in both modes.
- Unpicked arm: the pair q2 / q1 holds. Neighbour m1 shows the same rule on a
  module's own pattern, which law 498 stamps in place. That is outside this
  law: golden types O.a (picked and read in the condition) and leaves D.a
  (unpicked) bare, while the base and ours type D.a.
- nda: r4 / r1, r10 / r3 and r8 / r5 hold. ri2 (r8 with a sized literal base)
  converts by NDACLONETS alone. rf (`x[W-1-:W]`): the width clone is typed as
  golden's; the base operand keeps r6's abstention (default view; the
  elaborated view converts). re (two instances, one overriding the struct):
  the overridden instance's W is an older divergence (ours 8589934593, golden
  2). lcobjects flags re by key, but the law's one added typespec (u0's
  width) is golden's object; the surplus key is the base's (u1 15:21 typed).
- Clones per reader: the clone sits on the select's width; parent is the
  param_assign; reference named after the instance. Counts:
  - r12 / r11: one per read per instance in both modes.
  - rd: `rv.pc[W-1-:W]` reads W twice; golden holds a clone for each read. The
    width's clone matches; the base's operand is an older ref_obj divergence.
  - rc: a package parameter; equal on the base, and the law abstains.
  - rh: a generate-for over the select; equal on the base.
  - ra / rg: a `parameter` port, overridden or not. Golden folds; ours keeps
    the ref_obj (older, ahead of the law).
  - rb: a generate-scope localparam. Same as ra / rg.

## Item 7: m1

Golden does not fold X.a to "inv". In both modes the instance's X is
`'{5, 2, 3}`. Its first operand is O's own constant 8:27 (UINT 5), which is
right under LRM 11.4.11: `O.a == "inv"` is false, so `X.a = O.a = 5`. The
"inv" constants near it are O's b and c (default "inv"). m1's divergence is
typing only: golden types O.a's constant, which is the picked read and is read
in the condition, and leaves D.a bare; ours types D.a. No Surelog bug.

## Item 8: --parent 1

No cell that `uhdm-cmp` reads equal on the base has different bytes on the
verified binary: every cell the pass changes was CMP_FAIL on the base. No law
can add a parent difference to a base-equal cell on these grids. The strict
parent comparator reads STRICT_NOTEQUAL parent on cells that are equal before
and after (b3, g2, r1, x2), which is noise of the comparator's parent mode.

## Residues, ranked by distance to golden

1. ternValMemberReadTs756 typed parameter (sd, sh; s01's banks_p): golden
   types with the member, ours with the declared type.
2. hpSelParamCloneTs756 `parameter` and generate-scope localparam (ra, rb, rg):
   no fold on our side.
3. ternPickedMemberRead756 non-read arms, positional and default elements, and
   nested patterns (t05 to t11).
4. s01's imported b_pkg parameter copy in a non-top module definition: a
   cause outside this pass.

## Surelog bugs

None confirmed. The m1 "inv" fold was not reproduced (item 7). One quirk:
`20'(8'h0??)` pads with ?, because Surelog cuts the sized literal to `????????`
first. LRM 6.24.1 would zero-extend an unsigned 8-bit value. Base and ours
already match golden there.

## Gate prediction (written before the gate)

- surelog: BlackBePipeInt default and testflags convert to EQUAL. Earlgrey_0_1
  stays EQUAL. No other row moves.
- uhdm2rtlil: no row moves. genvar_param_slice_by_struct_array_member stays
  EQUAL.
- svtests: no row moves.
- probe:
  - Conversions (12): r11u250 t01, t08, b01; r11u252 s11; r11u224 tp02, tp05,
    tp09, tp10, tp12, tp15; r11u236 bp02; v11u236 E e06.
  - Changes (7): t07, s01, s02, s03, s05, d02, bp03.
  - Only-fresh: 47 + 35 new cases, all EQUAL.

## Neighbours before the gate

I ran the 1974 probe cases of passes 224, 236, 250, 252, 498, 526, 530, 570,
583, 659, 677, 720, 736, 740, 745, 748, 752 and 755 in default mode, base
against verified, comparing bytes. 1953 are byte-identical. The 21 that
differ are exactly the 21 movers of item 4. Every run exited 0.

## Gate

The gate ran `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary (md5 e133d3ffec91) after `scripts/law_index.py`
(`--check` current). It exited 0.

| stage | regressions | conversions | changes | only-fresh |
|---|---|---|---|---|
| probe | 0 | 12 | 7 | 82 (47 + 35 new cases, all EQUAL) |
| surelog | 0 | 2 (BlackBePipeInt default, testflags) | 0 | 0 |
| uhdm2rtlil | 0 | 0 | 0 | 0 |
| svtests | 0 | 0 | 0 | - |

The movers are exactly the prediction above. Earlgrey_0_1 and
genvar_param_slice_by_struct_array_member read CMP_EQUAL / equal in both
modes.

## Content scan

The scan compared the gate against the control sweep of a64f940fb, using the
campaign's strict comparator. Of the pairs whose bytes differ, 58956 read
STRICT_EQUAL. Content moved in 105:

- 82 ONLY_SWEEP: the new cases, 47 from the implementer and 35 from the
  verifier.
- 21 NOT_EQUAL: the probe movers of item 4. Twelve converted and seven
  changed to STRICT_NOTEQUAL. The other two, r11u252 S s16 and decode S d04,
  are nearer (1928 to 1846 dump lines) and write nothing golden lacks (item 4).
- 2 NOT_EQUAL: BlackBePipeInt in default and testflags, both converted.
- 2 RAW_STRICT_EQUAL: probe r11u123canon t07 and sv-tests tnoc. They show in
  every scan and are not movers.

No uhdm2rtlil row and no sv-tests row moved content, so no downstream verdict
can move.

## Landing check (master, land-change 1a)

The verifier's base is the head the pass lands on; the patch
applies as it is and the four sources equal the verifier's tree
byte for byte. On the landing binary, against the control binary
of the head, both modes, every run exits 0:

- The 82 equal cases of this pass (implementer's 47, verifier's
  35): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master (`landing/z01`: the row's shape
  reduced, a struct configuration table with constant
  conditionals, an element select through a parameter port and two
  instances with different overrides; `landing/z02`: hex literals
  with unknown digits and leading zeros in four forms): `z01`
  stays not equal and stands nearer golden (5806 to 5445 by the
  order-free dump distance in the default view, 5819 to 5458
  elaborated; the first divergence left is the copy of an imported
  package localparam in the module's definition, a cause of the
  base); `z02` is equal on the control and keeps its bytes (its
  forms do not go through the folded size cast). No cell holds
  fewer of golden's objects than the control and no reached key
  stands above golden's and the control's count.
- 27 held-out cells of passes 745 to 755 and seven pair cells of
  pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. Surelog suite: BlackBePipeInt converts in both modes
(CMP_NOTEQUAL to equal, strict-equal). Probe: 12 conversions
(r11u224 TP tp02, tp05, tp09, tp10, tp12, tp15; r11u236 BP bp02;
r11u250 T t01, t08 and decode B b01; r11u252 S s11; v11u236 E e06)
and 7 changes from NOT_EQUAL to STRICT_NOTEQUAL (r11u236 BP bp03
and r11u250 T t07 on `line`; r11u252 S s01, s02, s03, s05 and
decode S d02 on `fullname`); 82 new cases read EQUAL. uhdm2rtlil,
downstream and sv-tests: no row changes. Content scan against the
control sweep: those rows, two further open probe rows that move
toward golden without a change of verdict (r11u252 S s16 and
decode S d04), the new cases, and nothing else: no equal row moved.
