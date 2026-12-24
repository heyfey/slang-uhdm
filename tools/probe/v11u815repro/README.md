# Pass 815 (verifier): a defparam'd parameter's dependents read the defparam as an instance override

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours. No independent second verifier ran beside this one.

## Verdict

| Law | Verdict |
|---|---|
| § dpLeafSizeReadsDefparam815 (R11U815_SIZELEAF_OFF) | ACCEPT |
| § dpBitNegReadsDefparam815 (R11U815_BITNEG_OFF) | ACCEPT-WITH-FIX: § dpBitNegValueForm815v (R11V815_BITNEGFORM_OFF) |
| § dpAddUintForm815 (R11U815_ADDFORM_OFF) | ACCEPT-WITH-FIX: § dpAddWideAbstains815v (R11V815_ADDWIDE_OFF); two gaps named (abstentions) |

The three laws are ONE decision (the predicate `dpAct815`: the
defparam's value when the instantiation gives the parameter no actual,
the instance is instantiated, the defparam is written in an ancestor's
definition, one defparam of the name, not an unsized based literal) read
at three sites. Golden shows four more sites that follow the defparam
where the binary does not (table "Sites left" below); each is a reader of
another object with rules of its own, so they are a table for the next
pass, not one more predicate read.

## What broke and the fixes

1. § dpBitNegReadsDefparam815 took ANY value form as the operand of `~A`.
   On `defparam u.A = 2 + 4`, `= P + 1` (P = 5) and `= 4'sd6`, the base's
   § dpDepBitNegUint489 read the actual as no constant and the operand fell
   to `INT:-7` (`INT:9` under a sized default) of size 8 SHARED with the
   reading cont_assign: a value and a sharing neither golden (UINT:2^64-7
   at 64 with a clone UINT:249 at 8) nor the base (UINT:2^32-5 at 32 with
   its clone) writes. 9 cells (us/sz/lg x e2/ex, H gvss_s/gvss_u).
   Fix § dpBitNegValueForm815v: the law reads only the forms golden was
   measured on (an unsized decimal, an unsigned sized literal of any base,
   a negated unsized decimal, a name); any other form abstains at the base's
   bytes. The same forms under `#(.A(...))` are CMP_FAIL on the base too
   (the override path's own residue).
2. § dpAddUintForm815 took a sized value of 64 bits as a UINT operand
   while the walk's digits for `A + 1` were slang's 16 (A typed by its
   default 4'd15): `64'hFFFFFFFFFFFFFFFF` gave UINT:16 at 64 plus a UINT:16
   clone (golden UINT:0), `64'h7FFFFFFFFFFFFFFF` UINT:16 (golden
   UINT:9223372036854775808). Fix § dpAddWideAbstains815v: a sized value
   wider than 32 bits is no UINT operand (abstains at the base's bytes).
   Cost: G gvbig_s (`40'd6`) keeps its B at the base's INT (the cell stays
   toward golden through the other two laws).

## Reproduction (item 1)

Base pristine.bin (b92bdfb39f5b...), rebased.bin (0e6102b5e4ed...),
verified v1.bin (ca416c87b034f09bc5d56ea6a3f926f5), both views, the cell
runner (Surelog -parse / -parse -elabuhdm).

- 87 cells (48 own cases, 27 residues, 12 targets): rebased 35 CMP_FAIL to
  STRICT_EQUAL (the 11 targets, 12 G, 12 N), 24 equal on both, 28
  CMP_FAIL on both (27 residues and vm05); no equal cell leaves equal; the
  same with v1.bin.
- `R11U815_OFF=1`: 87/87 cells byte-identical to the base in both views
  (and 561/561 cells of the whole grid below with v1.bin).
- Each switch alone turns back exactly its cells, the others keep the
  full binary's bytes: SIZELEAF ds02 wm09 wm10 G g35 g36 g44 g45 g47;
  BITNEG dd31 nb05 vn13 vn25 vt53 N n02 to n05 n07 n10 n12 to n15 n17 n19;
  ADDFORM wm02 wm08 vd13 G g08 g09 g13 to g18 g22 g27 to g29 g39 g42. No
  cell is moved by two laws.
- `R11V815_OFF=1` on v1.bin: the rebased (implementer's) bytes on 561/561
  cells, both views.
- The 7 residues that move (g14 g28 g29 g39 g44 g45 g47) move toward
  golden: no object key, no field of an object above both golden's and the
  base's (g44: the size moves to golden's 64, the const type stays the
  base's 7).

## The grid (items 2, 3; held out)

561 cells, both views, judged by object keys (idlist23: type, name,
line:col, parent) and by fields per object (a field of an object in ours
above both golden's and the base's count is a break), with exit status of
our binary, uhdm-dump and both comparators. E (scratch g2): 171 sources x
defparam and the `#(...)` control: `~A -A !A A+1 A+4'd1 A-1 A*2 A<<1 A==6
A?1:2 {A,1'b0} A[0] A f(A) chain A+1+2 (A+1) (A+1)*2 A+A A|1 1+A`, A as
a range, a generate condition, a child's port actual, a child's override
`#(.P(A))`, `#(.P(B))`, a procedural read, two readers; A untyped
`4` / `4'd15` / `4'sd5` / `-4`, typed `logic [3:0]`, `int`, `bit [7:0]`;
values `6`, `4'd6`, `8'd200`, `-2`, `P`, `P + 1`, `2 + 4`. H (g3): two
levels, a generate-if instance, an instance array (both elements and
one), a defparam inside a generate block, two instances, a generate-for
of three (one and all), a defparam in the module itself, a writer in the
middle module, a top module's parameter, value forms `'d6 'h6 'b110
4'b0110 4'o6 4'h6 4'sd6 8'd6 40'd6`, the vm05 axis. F (g4): the add's
operand classes, the reader forms. Plus the master's y01, y02.

| | v1.bin |
|---|---|
| cells | 561 x 2 views |
| exit status other than 0 | 0 (ours, uhdm-dump, uhdm-cmp, strictcmp) |
| break (object or field above golden and base) | 0 (rebased: 11 cells, fixed) |
| STRICT_EQUAL to not | 0 |
| CMP_FAIL to STRICT_EQUAL | 97 per view (35 own grid, 62 held-out) |
| held-out gap cells (control equal on the base, defparam not) | 101; the laws make 50 equal |

### Golden against base and binary, by dependent form (defparam 6, untyped A; `#(.A(6))` control equal on the base unless named)

| form | A = 4 | A = 4'd15 |
|---|---|---|
| `~A` | base CF, v1 EQ | base CF, v1 EQ |
| `-A` `!A` `A*2` `A<<1` `A==6` `A?1:2` `A[0]` `f(A)` `A\|1` `(A+1)*2` | base EQ = v1 (`!A`, `{A,1'b0}` CF in the control too) | the same |
| `A + 1`, `1 + A`, `A + 1 + 2`, `(A + 1)`, `A + A`, chain | base EQ | base CF, v1 EQ |
| `A + 4'd1` | base EQ | base EQ |
| `A - 1` | base EQ | base EQ |
| bare `A` | base EQ | base CF = v1 (bare copy, 806's site) |
| A as a range, a port actual | base EQ | base EQ |
| A in a generate condition | CF in the control too | CF in the control too |
| A as a child's `#(.P(A))` | base CF = v1 (gap 4) | base CF = v1 (gap 4) |
| typed `logic [3:0]`, `int`, `bit [7:0]`, default `-4`: `~A` | base CF, v1 EQ | |
| the same: `A + 1` | `logic [3:0]`, `int`: EQ on both; `bit [7:0] = 8'd4`, `-4`: base CF, v1 EQ | |
| signed default `4'sd5` | base CF, v1 toward (A's constant, gap 1) | |

Value forms with A = 4'd15 (`~A`, `A + 1`, `A + 4'd1`, `A - 1`): `6`
and `4'd6` v1 EQ; `8'd200`, `P`, `P + 1`, `2 + 4`, `-2`: toward or the
base's bytes, left at A's own constant (gap 1); A = 4: every form EQ
except `~A` under `2 + 4` / `P + 1` (the fix: base bytes). Hierarchy:
every H cell CF on the base and EQ on v1 in both views (two levels,
generate-if, arrays, generate-for, two instances, a writer in a
generate block, a writer in the middle module, two mids); a defparam in
the module itself and a top module's parameter: the base's bytes.

## Sites left (golden follows the defparam, the binary does not)

| # | site | cells | golden / ours |
|---|---|---|---|
| 1 | A's own constant | E sz_*_w, *_nm, *_e2, sz_neg_w, sg_* (signed default), lg_neg_n; H gvsh_s gvwide_s | size and form of the value (8 / 4, UINT 32 / INT 4, INT:-2 / UINT:14), with its typespec |
| 2 | the bare copy `B = A` (§ defparamIsOverride806's site) | E us/sz/ng/bt/sg _bare_*; lg_bare_n | UINT 64 plus a clone / INT shared |
| 3 | the add's leaves (§ dpAddUintForm815 narrower) | F aa_s6 aa_h6 aaa_s6 aa_s3 (no operand of 64), aP_u6 (a localparam), ahex_u6 (`'h1`) | UINT plus a clone / INT shared |
| 4 | a child's override actual reading A | E us_useovr_u6, sz_useovr_u6, sz_useovrdep_u6 | the child's P UINT:6 / 4 |
| 5 | unsized based values (`'d6 'h6 'b110`) | H gvbb, gvbd, gvbh | another road (dpAct815 abstains) |

In vt53 golden's A differs between the defparam and the override (UINT:6
against INT:6), so site 1 is not the override's reading; sites 1 to 4
are four further laws, not one predicate.

## The master's held-out cells

- y01: base CMP_FAIL (26 dump lines), v1 CMP_FAIL (2 lines): u1 and u2
  (a defparam beside an override of K) are golden's in every object; the
  one line left is u0's `E = B + K` (no defparam): golden size 32, ours 64,
  the base's own residue. No key or field above golden's and the base's.
- y02: base 145 lines, v1 103 (def view; elab 249 / 207): left m0.c0's
  `S = W + W` under `defparam m0.c0.W = 3'd2` (golden UINT:4, ours INT:4:
  gap 3, no operand of 64), m1.c0's folded `q = N ^ S` (8 / 0, the base's)
  and the logic typespec order (the base's). No key or field above both.

## vm05 (item 5)

    module m #(parameter logic [3:0] A = 4) (output logic [7:0] o);
      localparam B = A + 1; assign o = B; endmodule
    module top; logic [7:0] o; m u(o); defparam u.A = 20; endmodule

Golden v2.3: A UINT:4 at 4 (converted), B UINT:21 at 64 (and the clone
21). `m #(.A(20)) u(o)` gives the same. Not overridden
(`parameter logic [3:0] A = 20`): golden B = 5, ours 5, EQUAL (H vm_noov):
only an override that passes the type's width is affected; within the
width (`defparam u.A = 6`) both read EQUAL (H vm_in). IEEE 1800-2017
6.20.2: a value parameter with a type specification is of that type, and
the value it is set to, the override's included, is converted to it
("The sign and range shall not be affected by value overrides" for a
ranged parameter); 23.10 / 23.10.1: a defparam or an instance override
replaces the value of the parameter, and a dependent is evaluated from
the parameter's value. So B = 4 + 1 = 5: a Surelog bug (it folds the
dependent from the unconverted override value), not a target. The same
bug in a bare copy: `parameter logic [3:0] A = 4; localparam B = A;
defparam u.A = 8'd200` is golden B UINT:200 (E lg_bare_w).

## Neighbours (item 6) and rows (item 7)

- 1524 probe cases (every case of tests/probe and tools/probe of passes
  485, 487, 489, 491, 499, 806 and their verifiers, plus every probe case
  whose source holds the token `defparam`; this pass's own excluded), both
  views, pristine.bin against v1.bin: 11 move, exactly the 11 targets;
  1511 byte-identical; 2 rejected by slang in both binaries (v11u212 D
  d04, v11u562 REJ a13_defparam, exit 3). The six cells an earlier build of
  the implementer broke (r11u806 d10_sized_bare, v11u499 va12_defparam,
  v11u806 e11 e28 e29 f04) are byte-identical.
- Suite rows whose sources hold `defparam` (grep of the Surelog tests,
  uhdm2rtlil tests): Surelog DefParamFromParam, DefParamIndex,
  DefParamLocalparam (both modes, base and v1 byte-identical, EQUAL),
  DefParamLocalOverride and UnitDefParam (slang rejects); uhdm2rtlil
  hierdefparam (identical, EQUAL), nine error and mixed-language rows
  (slang rejects). The large rows with a defparam (Yosys*, Verilator,
  Icarus, oh, lpddr, Unisim, OpenSparc) and the sv-tests row are read from
  the gate and the content scan.

## Predicted movers (written before the gate)

- probe: the 11 targets convert (r11u487 DD dd31; r11u489 DS ds02, NB
  nb05, WM wm02 wm08 wm09 wm10; v11u489 VD vd13, VN vn13 vn25; v11u491 VT
  vt53); only-fresh 111 (the implementer's 48 and this verifier's 63); no
  regression, no change.
- surelog, uhdm2rtlil, svtests: no mover.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (md5 ca416c87b034f09bc5d56ea6a3f926f5), exit 0:

    probe:      regressions=0 conversions=11 changes=0 only-fresh=111 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The 11 conversions are the predicted targets; the 111 fresh cases all
read EQUAL; the one sv-tests TIMEOUT (uvm_tb_build_ss_tb) is TIMEOUT in
the baseline and the control.

Content scan (`scripts/content_scan.sh`, the gate against
control/base811): content moved 122 = the 11 conversions (NOT_EQUAL in
the control, equal now) and the 111 fresh cases (ONLY_SWEEP); no other
row moved, no suite row, no uhdm2rtlil row whose bytes moved. The two
RAW_STRICT_EQUAL rows are the known ones (r11u123canon t07, sv-tests
tnoc); the v11u730 cases did not appear.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 813 landed, on top of
pass 814 (the merged sources hold exactly the verifier's change; every
other file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: the build of that head with pass 814.

- The pass's own 180 single-file cells (the 111 gate cases of both
  directories and 69 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 111 gate cases
  STRICT_EQUAL in every view (87 from not equal). Of the residue cells 58
  keep the base's bytes and 11 move, each with fewer differing dump lines
  against golden than on the base.
- 168 held-out cells of earlier landings and of this one, parse and
  elaborated view: 166 keep the base's bytes. `landing/z01` (defparams on
  two of three instances beside an override, with sums and negations of
  the parameter) and `landing/z02` (defparams through two levels and a
  generate loop, with typed and sized parameters) stay not equal and move
  toward golden: differing dump lines 26 to 2 and 145 to 103 in the parse
  view, 26 to 2 and 249 to 207 in the elaborated one. What is left in
  them is named above (a sum without a defparam whose size the base had
  wrong, a sum with no operand of size 64, a folded value and a typespec
  order of the base). Two older held-out cells have no golden in the
  elaborated view (Surelog v2.3 dies of a segmentation fault on them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost that the base holds, and no cell with a key above
  golden's and the base's count.
- Cells right before and wrong after: 0.

### The landing gate

One full sweep (five stages) on the build that holds pass 814 and this
pass, which were verified at the same time, exit 0:

    probe       regressions=0 conversions=13 changes=0 only-fresh=266 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 11 probe conversions (r11u487repro DD dd31;
r11u489repro DS ds02, NB nb05, WM wm02, wm08, wm09, wm10; v11u489repro VD
vd13, VN vn13, vn25; v11u491repro VT vt53) and the 111 new probe cases of
r11u815repro and v11u815repro, which read EQUAL. The suite conversion,
the other 2 probe conversions and 155 new cases are pass 814's.

Content scan against the head's control sweep: content moved in 281
pairs: the 266 new cases and the 15 conversions of the two passes. No
other row moved.
