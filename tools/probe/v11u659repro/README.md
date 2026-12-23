# v11u659repro: verification of pass 659

Laws verified (r11u659repro; pass switch `R11U659_OFF`): § untypedImpFoldTsIsDeclTs659,
§ rangedUntypedLhsTsInst659, § untypedSizeCastLitImpElab659,
§ untypedSizeCastReadIsInt659, § wildCastReadIsImage659,
§ wildCastTsImpliedRange659, § wildCastBareWidthDecompile659,
§ wildCastElabModDecompile659, § insideElabCaMemberAtOp659.
Base 5a785412f (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch applied with `git apply -3` and rebuilt. Direction
everywhere: LHS / `<` / golden = Surelog; RHS / `>` = ours.

Verdict: **ACCEPT-WITH-FIX**. The eight target rows and the probe conversion
hold. The held-out grid found five breaks of the laws (B1 to B5 below) and one
leftover the range law writes; six fixes follow, each under
`fixOn(659, "R11V659_<NAME>_OFF")`, pass switch `R11V659_OFF`.

| Law | Verdict |
|---|---|
| § untypedImpFoldTsIsDeclTs659 | ACCEPT |
| § rangedUntypedLhsTsInst659 | ACCEPT |
| § untypedSizeCastLitImpElab659 | ACCEPT-WITH-FIX (B1) |
| § untypedSizeCastReadIsInt659 | ACCEPT-WITH-FIX (B2) |
| § wildCastReadIsImage659 | ACCEPT-WITH-FIX (B3, B4) |
| § wildCastTsImpliedRange659 | ACCEPT-WITH-FIX (leftover L1) |
| § wildCastBareWidthDecompile659 | ACCEPT |
| § wildCastElabModDecompile659 | ACCEPT |
| § insideElabCaMemberAtOp659 | ACCEPT-WITH-FIX (B5) |

## 1. Reproduction

- The implementer's binary on the new base: SizeCastParamWildcard d/t,
  WildcardCastFold d/t, hex_literal_wildcard_digits d/t,
  inside_wildcard_pattern_member d/t all CONVERSION to STRICT_EQUAL;
  r11u207repro P/p01 NOT_EQUAL to EQUAL; param_packed_2d_elem_select_int_typespec
  stays CMP_NOTEQUAL.
- The implementer's grid (128 cells: tests/probe/r11u659repro and
  tools/probe/r11u659repro cases, r11u554repro ca, r11u207repro P/p01), both
  modes (default `--single-unit --nobuiltin`, elaborated `--elabuhdm`):
  default 78 converted, 29 equal before and after, 21 open both; elaborated 78
  converted, 29 kept, 19 open both, 2 CMP_FAIL to STRICT_NOTEQUAL. No cell
  lost. No new unreached object. The implementer's account of the
  `constant '' 0:0 ^-` key (the implied-range bounds, golden-matching per
  typespec line, plus the base's STRING import_typespec constant) checks per
  family on B/b02 and the G cells. The one real NEW key was G/g02 (B5).
- Final binary: the same, and gi has 0 flagged cells in both modes.

## 2. Breaks and fixes

| | Law | What broke | Fix (switch) | Pairs (CLAUSES) |
|---|---|---|---|---|
| B1 | § untypedSizeCastLitImpElab659 | the flip took a cast of an all-unknown octal or decimal literal (`(W)'('ox)`, `'dx`, `'oz`, `'dz`, `8'dx`): law 526 gives these no image, golden keeps the operation, ours lost it (dump distance 83 to 110, objects missing beyond the base) | § untypedCastFlipUnknownLead659v (`R11V659_FLIPUNKLEAD_OFF`, src/ParamEmit.cpp): the flip abstains when the first digit after the base is x, z or ? and law 526 gives no image | WB/n_ox against n_o1x; n_dx against n_d1x; n_bx against n_ox |
| B2 | § untypedSizeCastReadIsInt659 | a read as a function call argument in a continuous assignment: golden 8, base 8, ours 32 | § castReadCallArgKeepsWidth659v (`R11V659_CASTREADCALLARG_OFF`, src/ExprEmit.cpp) | F/f01_arg_c against f04_arg_always_c; against f06_task_c |
| B3 | § wildCastReadIsImage659 | the image read as a function or task call argument was parented at the call; golden at the parameter's param_assign (outside the elaborated cont-assign copy, whose clone keeps the call) | § wildCastCallArgAtPa659v (`R11V659_WILDCALLARGPA_OFF`, src/ExprEmit.cpp) | F/f01_arg_w against f08_arg_inside_op_w; f04_arg_always_w, f06_task_w |
| B4 | § wildCastReadIsImage659 | the image read inside a package parameter's initializer (`localparam V = U;`, the same or another package, also re-exported) was parented at U's param_assign; golden at V's | § wildCastParamInitHolder659v (`R11V659_WILDPARAMINIT_OFF`, src/ExprEmit.cpp): the image takes the holder of the initializer | P/p07_pkg_chain_w against M/m02_wild_bare_w; M/m12_pkg_reads_pkg_w against P/p07 |
| B5 | § insideElabCaMemberAtOp659 | the member stayed at param_assign (law 270) in a net declaration assignment (`wire t = a inside {U}`) and in a generate-scope continuous assignment with a bare Lhs (1 to 3 iterations, generate-if; implementer's G/g02 a NEW key); golden at the operation there as in the elaborated copy; an Lhs select or a generate-local Lhs keeps param_assign | § insideNdaGenCaMemberAtOp659v (`R11V659_INSIDENDAGEN_OFF`, src/ExprEmit.cpp) | N/n01_inside_w against I/i02_ca_lhs_bitsel; GS/pair_bare_w against pair_sel_w; GS/f3_bare_w against f3_local_w |
| L1 | § wildCastTsImpliedRange659 | the implied range is written into every copy of the typespec, also the elaborator's clone the base leaves unreached (F/f08_arg_inside_op_w elaborated: 2 ranges and 4 bounds unreached, golden none) | § wildRangeUnreachedDrop659v (`R11V659_WILDRANGEGC_OFF`, src/ParamEmit.cpp `wildRangeGc659v`, run first in `impLeftoverGc649v`; record in src/law/LawState.h `wildRange659v`): an unlocated range nothing reaches, on an unreached int_typespec with the span of a typespec the law wrote, leaves with its two bounds | F/f08_arg_inside_op_w against r11u659repro B/b02_paren_w |

## 3. Attack grid (final binary; cells per mode, default / elaborated)

367 held-out cells per mode under tests/probe/v11u659repro/cases (the 162
that read STRICT_EQUAL in default mode and on which a law of the pass
traces) and tools/probe/v11u659repro/cases (the rest). Each cell was read by
counting every object per key (kind, name, span, parent kind and parent span,
value and size for constants, the typespec of an unparented bound) for
golden, base and ours, with totals, keys new to ours and unreached objects.

| Axis | Grid | Cells | Converted | Equal kept | Open, moved | Open, unchanged | Lost |
|---|---|---|---|---|---|---|---|
| cast forms (literal kinds, widths, nesting, signed casts, truncation) and read positions | C | 78 | 37 / 37 | 0 | 28 / 28 | 13 / 13 | 0 |
| call arguments (function, task, always_comb, qualified, two args, inside an operation) | F | 24 | 2 / 2 | 0 | 14 / 14 | 8 / 8 | 0 |
| generate scope (for 1..3, if, instance loops, generate localparam, Lhs bare / select / local) | GS | 69 | 8 / 8 | 0 | 48 / 48 | 13 / 13 | 0 |
| inside places (net decl, Lhs forms, procedural, function, qualified, two instances) | I | 20 | 0 / 0 | 0 | 20 / 20 | 0 | 0 |
| import (none, wildcard, explicit, header, `$unit`, in generate, re-export, package reads package, two modules) | M | 78 | 52 / 53 | 7 / 7 | 14 / 13 | 5 / 5 | 0 |
| net decl and cont-assign inside / ==? | N | 10 | 3 / 4 | 1 / 2 | 5 / 3 | 1 / 1 | 0 |
| where the parameter lives (module, interface, class, function, port default, package chains, `$unit`) | P | 22 | 6 / 6 | 6 / 6 | 4 / 4 | 6 / 6 | 0 |
| wildcard literal forms (base, case, underscore, sizes, signed) | W | 52 | 44 / 44 | 0 | 2 / 2 | 6 / 6 | 0 |
| flip on all-unknown / partly unknown literals per base | WB | 14 | 10 / 10 | 0 | 0 | 4 / 4 | 0 |

(I: every cell carries the base's residue of `K = 8'd24` in its package, so
none reads equal; all 20 move toward golden.) The `open, moved` cells move
toward golden by object count; no cell gains an unreached object beyond the
base in either mode on the final binary.

Generate-scope and import cells (objects: totals golden / base / ours;
missing base / ours; unreached base / ours; golden has none unreached):

| Cell | default | elaborated |
|---|---|---|
| GS/f1_bare_w | 170/160/171; 25/6; 7/4 | 178/179/189; 25/6; 28/18 |
| GS/if_bare_w | 158/148/159; 25/6; 7/4 | 166/166/176; 25/6; 27/17 |
| GS/pair_bare_w | 183/163/174; 37/16; 7/4 | 201/193/201; 37/16; 39/15 |
| GS/pair_sel_w | 187/167/178; 37/16; 7/4 | 205/197/205; 37/16; 18/15 |
| GS/s03_genfor_pport | 229/204/216; 38/24; 4/4 | 239/225/236; 38/24; 27/16 |
| M/m05_header_w | 132/117/138; 31/1; 7/4 (STRICT_EQUAL) | 136/128/148; 31/1; 20/12 (STRICT_EQUAL) |
| M/m07_import_in_gen_w | 128/78/81; 52/48; 0/0 | 138/91/93; 56/52; 13/6 |
| M/m10_two_modules_w | 252/225/264; 59/2; 14/8 (STRICT_EQUAL) | 260/252/289; 59/2; 45/29 (STRICT_EQUAL) |

The generate cells stay open on the base's generate fold (the member and the
image parents read golden's in both pair cells).

Keys new to ours on the final binary that remain (all named residues, none
unreached-new): C/*_big, *_w4trunc (value: the base's untruncated fold,
UINT:68719476737 and INT:-8 against golden UINT:1 and UINT:8; size moved to
golden's 32); C/p_case_item_*, p_concat_* (size moved to 32, parent the
base's); F/f04_arg_always_c, f06_task_c (an unreached base constant whose
size moved to 32); F/f04_arg_always_w, f06_task_w (one more reached
`int_typespec` at the declaration, unparented: the same object the base
already has twice for the plain cast `_c`; golden 1); F/f08_arg_inside_op_*
elaborated (one more reached constant at param_assign, golden 3 = ours 3,
plus the base's unreached one); M/m08_reexport_c,u and M/m12_pkg_reads_pkg_c,u
(the base's unparented copy constant, size 8 to golden's 32);
N/n01_inside_k (DEC against INT value, the base's).

## 4. Rows read against golden

- **r11u207repro P/p01** (unpredicted at first by the implementer, then
  predicted): totals g 89, base 83, ours 89; missing 6 to 0; no surplus, no
  unreached, both modes: the implied range of the package's wildcard cast
  with no importer.
- **param_packed_2d_elem_select_int_typespec** (open): totals g = base = ours
  (572 default, 488 testflags); surplus 10, missing 10, unreached 4 the same;
  the only change is a `vpiInstance` of package p on three int_typespec
  copies (golden 25 vpiInstance fields, base 22, ours 25). First
  divergence unchanged (`parameter(base_addr_p) > int_typespec` range bound).
- **BlackBePipeInt** (measured on the implementer's binary): default totals
  g 1057549, base 173502, ours 173934; the 432 added objects are 144
  `range ^int_typespec`, 256 `constant ^range`, 32 `constant ^-` (the implied
  ranges and their bounds), every key toward golden; unreached 499 = 499;
  testflags alike (+432, unreached 652 = 652).

## 5. Unparented bounds

The `constant '' 0:0 ^-` key per typespec family equals golden's or the base's
on every cell (the bounds of the home package's listing and of a `$unit`
parameter stay unparented as golden; an import copy's are parented).

## 6. Residues, ranked by reach

1. Casts the flip does not take (negative literal, operation or parameter
   operand, `$bits` width, signed / unsigned cast, unbased literal):
   byte-identical to the base (C/n_neg, castop, castpar, wbits,
   signedcast, unsignedcast, unbased).
2. The read size 32 not reached in always_comb, generate conditions, range
   bounds, parameter port defaults (C/p_*_w8, w40).
3. Wildcard casts not in a package (module, interface, class, function local,
   port default): byte-identical to the base (P/p01 to p06).
4. Literals wider than the cast (C/*_big, *_w4trunc): the base's value.
5. Import inside a generate block (M/m07): moves toward golden, not equal.
6. All-unknown octal and decimal literals (WB/n_ox, oz, dx, dz): byte-identical
   to the base after B1.

## 7. Predicted movers (written before the gate)

- surelog: SizeCastParamWildcard d/t, WildcardCastFold d/t to EQUAL.
- uhdm2rtlil: hex_literal_wildcard_digits d/t, inside_wildcard_pattern_member
  d/t to EQUAL.
- probe: r11u207repro P/p01 to EQUAL; 66 + 162 new rows (r11u659repro,
  v11u659repro) EQUAL; no other row moves.
- svtests: no row moves.
- No regressions.

## 8. Gate (final binary, frozen)

- Switch-off identity, every case of tests/probe (48322), default mode:
  final binary with `R11U659_OFF=1` against the base binary, 0 differ;
  final binary with `R11V659_OFF=1` against the implementer's binary, 0 differ.
- `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`: exit 0.
  - probe: regressions=0 conversions=1 (r11u207repro P/p01 NOT_EQUAL to
    EQUAL) changes=0 only-fresh=228 (66 r11u659repro + 162 v11u659repro, all
    EQUAL) only-committed=0.
  - surelog: regressions=0 conversions=4 (SizeCastParamWildcard,
    WildcardCastFold, default and testflags, CMP_NOTEQUAL to CMP_EQUAL, strict
    equal) changes=0.
  - uhdm2rtlil: regressions=0 conversions=4 (hex_literal_wildcard_digits,
    inside_wildcard_pattern_member, both modes, strict equal) changes=0.
  - svtests: regressions=0 conversions=0 changes=0 (EQUAL=1788 of 2346).
  - Movers as predicted in section 7, no other.
- BlackBePipeInt in the gate's databases: the same as section 4 (default
  +432 objects, every key toward golden, unreached 499 = 499; testflags +432,
  652 = 652), CMP_NOTEQUAL both modes as the base.
- Content scan of the gate against the control sweep of 5a785412f: 52918
  pairs with different bytes; 52472 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 228
  ONLY_SWEEP (the new cases), 212 NOT_EQUAL, 2 STRICT_NOTEQUAL. The 213
  moved rows other than P/p01 rerun by the base binary on their own gate
  command lines in this checkout: 201 read the final binary's database
  (45 byte-identical, 156 STRICT_EQUAL): checkout-path noise (the UVM rows
  of svtests and surelog, the ibex and prim rows). 12 move: the 8 target
  rows (strict equal), BlackBePipeInt d/t (+432 objects toward golden, as
  above), param_packed_2d_elem_select_int_typespec d/t (three int_typespec
  copies take golden's vpiInstance of package p: 22 to golden's 25 fields;
  objects equal in count, first divergence unchanged, CMP_NOTEQUAL as the
  base).

## Landing check (master, land-change 1a)

The patch was rebased on the head after pass 658 (no conflict); the
landing binary ran against the binary of that head, both modes. Exit
status 0 in every run.

36 held-out cells under `landing/`: 15 on wildcard package parameters
(`w01` to `w15`: two parameters in two assignments, one read twice, an
`inside` set of three and of a wildcard beside plain values, a
qualified read without and with an import, a header and an explicit
import, a generate-for of three, a generate-if beside the body, a
child instantiated twice and in a loop, two modules on one package,
`==?` and `casez`, a net declaration beside an assignment, always_comb
beside an assignment), 13 on untyped size casts (`k01` to `k13`: read
in two places, beside a ranged and a plain parameter, qualified and
bare, in a loop of three, a module instantiated twice, with and
without a parameter port list, two widths, a function argument, a
package that reads a package, an import at compilation-unit scope, hex
wildcard digits, all laws in one module), and 8 that cross the import
with a qualified and a bare read of an untyped size cast (`q1` to
`q8`).

| | default | elaborated |
|---|---|---|
| cells with a golden | 36 | 36 |
| STRICT_EQUAL on the base | 0 | 0 |
| STRICT_EQUAL on the landing binary | 13 | 14 |
| from CMP_FAIL to STRICT_NOTEQUAL (w14) | 1 | 0 |
| nearer golden by dump lines, verdict unchanged | 20 | 20 |
| the base's bytes (q2, q6: a qualified read without an import) | 2 | 2 |
| further from golden than the base | 0 | 0 |

Objects, all of them, split into reached and unreached (116 cell runs
with the clause pairs): no new unreached object in any cell; golden's
objects that ours lack fall in every cell a law acts in. The totals
rise in most cells: the laws write objects golden holds and the base
lacked (implied ranges and their bounds).

Named residues of this check:
- The key `constant '' 0:0` without a parent stands above golden's
  and the base's count in every cell with an import (9 / 12 / 16 in
  w01). It holds two families: golden's unparented bounds, which the
  laws complete (8 / 4 / 8 in w05 and q2, where nothing is imported),
  and the constants of the base's import copies, unchanged. In
  `w08` (an explicit import of the one parameter) that makes the
  reached objects beyond golden rise from 6 to 9 (4 to 7 elaborated)
  while the cell goes from CMP_FAIL to STRICT_EQUAL: nothing else
  falls there to outweigh the four completed bounds counted against
  the base's surplus.
- `q1`, `q4`, `q5`, `q7`, `k04` (the module imports the package and
  reads the untyped size cast by its QUALIFIED name): golden's folded
  constant in the module's copy carries no typespec; ours carries an
  `int_typespec` under a `ref_typespec` (one pair a cell), in place of
  the `integer_typespec` pair the base wrote on the unfolded cast.
  Totals fall by one, the reached objects beyond golden fall by two;
  a bare read (q3, q8) and a qualified read without an import (q2,
  q6) do not show it.

The first clause pair of every law of both tables rerun in both modes
(22 cells): every pair reads as its line says: 13 cells from CMP_FAIL
to STRICT_EQUAL, a06 equal at the base's bytes, the abstention cells
b26 and n_ox at the base's bytes, six cells of the verifier's fixes
(f01 twice, f08, i02, n01, p07) nearer and still open by the causes
their directory names. Two pairs vary more than their property
(n01 against i02: the net declaration and the bit-select stand in
different modules; f08 against b02): they are read by the object the
clause names, not by the verdict.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog suite: SizeCastParamWildcard and WildcardCastFold from
CMP_NOTEQUAL to CMP_EQUAL in both modes. uhdm2rtlil:
hex_literal_wildcard_digits and inside_wildcard_pattern_member the
same. Downstream: inside_wildcard_pattern_member from EQUIVALENT to
IDENTICAL. Probe: r11u207repro P/p01 from NOT_EQUAL to EQUAL, the 228
new cases, no other case moved. No sv-tests row moved.

Content scan against the control sweep of the head: 241 pairs moved,
the 228 new cases, the nine conversions and four open rows, read
against golden before and after by the list of all objects:
BlackBePipeInt in both modes (173502 to 173934 objects of golden's
1057549; golden's objects that ours lack fall by 400; objects beyond
golden rise by 32, the unparented bounds of the home listings under
the key they share with the base's import-copy constants) and
param_packed_2d_elem_select_int_typespec in both modes (objects equal
by key before and after; three typespec copies gain golden's
instance). The sv-tests rows that differ in bytes read STRICT_EQUAL
(210), one row RAW_STRICT_EQUAL.
