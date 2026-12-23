# Pass 786, verifier (v11u786repro)

Verifier of pass 786 on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Base: the pushed head plus passes 769, 771 to 782, 784
and 785 (785 as verified); the implementer wrote the pass on an older base
(pass 784 as verified) and its patch was moved onto this base by a
three-way merge (one conflict in `src/law/LawState.h`, both blocks kept).
Direction in every note: LHS / golden = Surelog v1.96, RHS = ours. A cell is
read in both views (parse, `-elabuhdm`), by verdict and by object keys
(kind, name, line:col, parent kind, parent name) against golden and the
base.

## Verdict per law

| law | verdict | what changed |
|---|---|---|
| § evalFuncValuedActualFolds786 | ACCEPT-WITH-FIX | § evalFuncUnknownBitsKeep786v: a literal actual with an x or z bit is not valued (golden keeps; the law folded and moved the cell away from golden) |
| § compoundCopiesRhsLoc786 | ACCEPT-WITH-FIX | § compoundLogicRetUint786v (a logic or reg return keeps UINT: 21 judge-equal cells of the grid fell to NOT_EQUAL), § compoundIntExact786v (the INT copy holds evalFunc's 64-bit result: negative and overflowed values), § compoundIntBindsDeclTs786v (an INT copy binds the declared typespec, no clone: intFoldSharesRetTs660's rule), § compoundLocalCopyTs786v (a local's copy keeps the local's typespec) |
| § cloneRetPassArgShare786 | ACCEPT | none |

## 1. The merge and the conversions

Binaries: base = the master's landing build of the base; rebased = the tree's
build of the moved patch; verified = the tree's build with this verifier's
fixes (md5 in the report).

- The 19 conversions the implementer named (r11u287repro EV f02_loop_lit,
  k01_lit, k07_flat_lit, k14_k07_nolp, k18_k07_one, k22, k23, k24,
  l07_cmp_sel_runs, k09_pluseq_tern; v11u455repro VG vg01, vg05; v11u460repro
  VO vo17; r11u539repro FL s04_straight_compound; r11u573repro PO
  po06_no_select; v11u497repro k19f_comp_sub, k19g_comp_mul, k19h_comp_div;
  v11u539repro A a22_compound_local) read STRICT_EQUAL in both views on the
  rebased and on the verified binary, with no object key above golden's or
  the base's count and none missing. The base reads the twelve targets
  NOT_EQUAL and the seven others STRICT_NOTEQUAL file, as the committed
  baseline does: passes 782 and 785 changed none of the 19.
- The implementer's 41 cases under `tests/probe/r11u786repro`: STRICT_EQUAL
  in both views on both binaries.
- `R11U786_OFF=1`: the verified binary writes the base's bytes on all 400
  cells of this record (the 19, the 41, the implementer's 74 open and
  residue cells, the master's three, and every grid below), both views, 800
  runs. `R11V786_OFF=1`: the rebased binary's bytes on the same 800 runs.
  Each of the three law switches alone changes only its law's cells.

## 2. Law A: § evalFuncValuedActualFolds786

Grid `cases/A` (59 cells, held out from the implementer's grid; the callee
`nn += ((a[1] != 0) ? 1 : 0)`, value 6 so the fold is 1).

Parameter side (the actual is `Q`):

| initializer of Q | declared types tried | golden | law |
|---|---|---|---|
| `6` (unsized decimal) | none, int, integer, bit [63:0], logic [7:0], logic signed [7:0], typedef, logic [1:0] (truncated), real, `1_0`, 2147483647, 258 in 8 bits | fold | fold, EQUAL (a01-a06, a22, a27, a31, a32; a07 typedef and a23 real fold too, with other residues) |
| `6` in a body `parameter`, a port `parameter` no instance overrides (typed, untyped), a port `localparam` | int | fold | fold, EQUAL (a18, a19, a24, a25) |
| the same, the module instantiated in a generate-for of three, twice, two assigns (one sized) | int | fold | fold, EQUAL (a28, a33, a34, a35) |
| `'d6`, `32'd6`, `4'b0110`, `'h6`, `64'd6` untyped | int | keep | keep (a08-a11, a26) |
| `-6`, `3 + 3`, `$clog2(64)`, another module localparam | int | keep | keep (a12, a14, a15, a16) |
| `(6)` | int | fold | keep: gap (a13) |
| `pk::PP` (a package parameter) | int | fold | keep: gap (a17) |
| a port parameter overridden with the same value, or with the parent's localparam | int | fold | keep: the implementer's abstention (a20, a21) |
| the call in a generate-if, a localparam of a generate block | int | fold | keep: the generate site (a29, a30) |

So the clause "a module parameter is valued when its initializer is an
unsized decimal literal" is golden's boundary: `6` against `'d6`, `32'd6`,
`4'b0110`, `'h6` (minimal pairs a02 / a08, a02 / a09, a02 / a11) whatever the
declared type; a parameter against a localparam does not matter (a18 / a02).
Two initializers golden also folds are outside it (a13 parenthesized, a17 a
package parameter): named gaps, base bytes.

Actual side: literals of every base and size fold (b14 `8'sd6`, b17 `(6)`,
b20 `'h6`, b23 `64'h6`; operations of literals b09-b11, b18, b19 fold with the
argument stamp of constOpArgBare750's ground, as the implementer's s06).
BREAK, fixed: a literal with an x or z bit (b01 `64'hx6`, b02 `64'hz`, b24
`'hx`): golden keeps the call, the law folded it (b01 and b02 went from 6 to
35 dump lines from golden, five object keys neither golden nor the base has).
§ evalFuncUnknownBitsKeep786v (`R11V786_XZKEEP_OFF`) makes such a literal
unvalued; the cells give the base's bytes again. Pair: b01 / b23 (`64'hx6`
against `64'h6`). Gaps (golden folds, the law keeps, base bytes): a real
(b03), a string (b04), a concatenation (b05), a cast (b06), a conditional
(b07), `'1` (b15), `$bits` (b16), and an interface's continuous assignment
(b21: not the module site). A second actual that is a net keeps (b08, b13).

Coverage: golden folds in 45 of the 59 cells, the law in 31 of them; golden
keeps in 14, the law in all 14.

The overridden parameter (master's item): golden folds `sub #(.P(6))` with
the definition's value 4 (s39: `UINT:0` at the `0` arm, where bit 1 of 6 is
set and IEEE 1800-2017 23.10 gives the instance the value 6). Confirmed; a
same-value override (a20) folds in golden as well.

## 3. Law B: § compoundCopiesRhsLoc786

Grids `cases/B` (133 cells), `B2` (27), `B3` (15): per operator, the right
side (a literal, a formal bound to a literal, a local, a conditional, a
localparam, an operation, a sized literal), the return and variable type (int,
integer, bit [31:0], bit [7:0], bit signed [7:0], logic [7:0], logic [31:0],
logic signed [31:0], reg [7:0], longint, typedefs of logic and bit, an enum
nearby), two compounds, loops run 0, 1, 3 times, a while, an if taken / not
taken / else, a plain write before and after, the function's own name, an
element, a member, a nested call, two calls under an add, a package
function, a localparam initializer, a net declaration, a generate-for, a
generate-if, a module instantiated in a generate-for, a port parameter
actual, the taken arm of a constant conditional.

Breaks found and fixed:

1. INT whatever the return type is wrong: a function whose return type is
   `logic` (or `reg`, a typedef of logic, `logic signed`) hands the `-= *= /=`
   copy back UINT. 21 cells judge-equal on the base (STRICT_NOTEQUAL file)
   fell to NOT_EQUAL (`t_{sub,mul,div}_{lit,formal}_{l8,l32,ls32}`,
   `v_{sub,mul,div}_intvar_l8ret`), and the master's y02 `f2` (`logic [7:0]`,
   `/=`) showed it. The return type decides, not the variable's
   (n_logic_ret_bit_var_sub UINT against n_bit_ret_logic_var_sub INT);
   `integer` is INT. § compoundLogicRetUint786v (`R11V786_LOGICUINT_OFF`);
   pairs t_sub_lit_l32 / t_sub_lit_b32, n_typedef_logic_ret_sub (EQUAL) with
   n_typedef_bit_ret_sub (INT in golden; open on another field).
2. The value: setValueInInstance computes `-= *= /=` on int64 operands and
   never wraps at the variable's width. A negative result read `INT:4294967294`
   (ours) for golden's `INT:-2` (s_sub_neg_result, n_sub_neg_*), an overflow
   `INT:44` for golden's `INT:300` (o_mul_ovf_b8). § compoundIntExact786v
   (`R11V786_INTEXACT_OFF`) records evalFunc's int64 result at the compound
   and writes it (decompile alike). Pairs o_sub_pos_b8 / o_sub_neg_b8,
   o_mul_noovf_b8 / o_mul_ovf_b8b.
3. The INT copy carried the clone of the declared typespec the base minted
   for its UINT fold: one `int_typespec` parented at the fold's ref_typespec
   that golden does not have (b_sub_formal_int, b_sub_lit_int, s_div_zero,
   ...; invisible to both comparators). intFoldSharesRetTs660 states the
   rule (an INT fold binds the declared typespec itself);
   § compoundIntBindsDeclTs786v (`R11V786_INTNOCLONE_OFF`) applies it to the
   copy made INT here. Pair b_sub_formal_int / b_add_formal_int (by keys).
4. A local's copy kept the variable's typespec where golden keeps the
   local's (b_{add,sub,mul,div}_local_int: `int k;` declared apart; the
   implementer's l22 declares `int nn, k;`, one typespec).
   § compoundLocalCopyTs786v (`R11V786_LOCALTS_OFF`); pair o_sub_local_sep /
   o_sub_local_shared.

After the fixes 145 of the 175 cells read STRICT_EQUAL in both views; no cell
is further from golden than the base and none has an object key above
golden's and the base's count except the named residues below.

Not claimed (base bytes or toward golden, named): an operation or unary
right side, golden INT unlocated (b_{sub,mul,div}_oper_int, s_mul_neg,
n_mul_neg_*); a port parameter or localparam right side (s_port_param_act,
B2 b_*_lparam_int); a nested call (s_nested_call: golden locates at the
outer call's actual); an element or a member (s_element: golden stores the
right side only, `UINT:2` for `arr[0] = 6; arr[0] += 2`, a Surelog bug;
s_member: golden folds, the base keeps); the call under a conditional
(s_tern_arm_785*: not a direct call, pass 785's encoding stays, golden's
copy is located and UINT for `+=`); two calls under an add; the generate
sites (s_gen_for, s_gen_if: located and INT as golden, golden's size 64 and
parent stay the base's residue); `+=` overflow (o_add_ovf_b8: golden
`UINT:300` in a `bit [7:0]`, a Surelog bug; the implementer's UINT path).

The open probe row r11u573repro PO po05_formal_logand (item 3): golden does
not write the elaborated `assign o = f(SUB)` at all (its instance listing
has the line-11 assignment only); the base writes it with a folded
constant (law 573's ground), and the law locates that constant at the
`1` of `acc += 1`. The object is the base's surplus subtree, not one of
golden's; the law cannot tell that subtree from a golden fold without the
rule that drops the assignment, which is not decoded. Distance unchanged
(39 lines), uhdm-cmp still reads equal. Named residue.

## 4. Law C: § cloneRetPassArgShare786

Grid `cases/C` (28 cells): one importer, two importers, a chain (t imports
s imports q), an importer that imports p too, an explicit import, a module
importer; a plain, static, const, local, protected, byte, logic [7:0],
inherited property, two properties; the callee qualified, from another
package, with two formals, without `$display`; under a unary minus of the
call. 21 cells STRICT_EQUAL in both views (16 were NOT_EQUAL on the base);
the controls (an inline method, no importer, `this.v`, an explicit import, a
module importer) are the base's and EQUAL. The actual under an operation
(`f(-v)`, `f(v + 1)`, `f(v > 0 ? v : 0)`), two calls in one return, a call
plus a literal, two formals, a formal and a property under an add: base
bytes, as oobClsPropActualShares784 abstains there in the home. No key
above golden's and the base's count in any cell. Pass 782's typespec copies:
vg01, vg05, vo17 STRICT_EQUAL with every key at golden's count; y03 no key
above golden's or the base's.

## 5. Pass 785's conditional arm

`assign o = 1 ? f(3) : 0;` with a compound's copy as the call's value
(B s_tern_arm_785, _add, _else, _param): law B does not reach a call that is
not the whole right side, so pass 785's encoding stays and the cells are the
base's bytes. Golden writes the compound's copy there (located at the call's
actual, the formal's typespec, UINT for `+=`, INT for `-=` and `*=`): pass
785's INT agrees with golden for `-=`, `*=`, not for `+=`. Residue, not a
regression; pass 785's probe directories are byte-identical on the verified
binary (below).

## 6. The master's y01, y02, y03

| cell | view | base: lines from golden | verified | keys above golden and base |
|---|---|---|---|---|
| y01 | parse / elab | 128 / 208 | 39 / 177 | `ref_typespec ^constant` 20 against golden 19, base 17 |
| y02 | parse / elab | 81 / 235 | 25 / 181 (rebased: 37 / 191) | none |
| y03 | parse / elab | 582 / 1489 | 398 / 1291 | none |

y01's flagged key is the base's: the `8'h04` argument of `f(8'h04)` under the
add carries the formal's typespec in the base and in ours, bare in golden
(constOpArgBare750's ground); the law adds golden's three typespecs on the
folds and keeps that one. y02's INT / UINT on `f2` was break 1 above; what
is left in y02 is the base's: the arguments of `f0(1) + f1(2, 3)` carry the
formals' typespecs (bare in golden) and that add's fold is UINT:7 where
golden writes INT:7 (an operation fold, not a compound). y03: the call
under the add in `C::k` (`f(x) + f(v)`) and what the importers' copies
hold of it, oobClsPropActualShares784's abstention in the home.

## 7. Parent counts

On every cell uhdm-cmp reads equal on the base, the strict comparator's
`--parent 3` count against golden does not rise on the verified binary.

## Surelog bugs (for the master's record)

1. An instance override does not reach evalFunc (s39 above): golden
   `UINT:0`, IEEE 1800-2017 23.10 gives 1.
2. `|=` stores its right side without the operation (implementer's l07:
   `nn = 3; nn |= 4` folds to `UINT:4`; 11.4.1 gives 7).
3. A compound assignment to an element stores the right side only
   (`int arr [2]; arr[0] = 6; arr[0] += 2; return arr[0];`: golden `UINT:2`
   located at the `2`; 11.4.1 gives 8).
4. Compound arithmetic is not truncated to the variable's width
   (`bit [7:0] nn; nn = 200; nn += 100;`: golden `UINT:300`; 11.4.1 and
   10.7 give 44).
5. A comparison stored into an int is -1 (`int n; n = (l[2] != 0);`: golden
   `INT:4294967295` with decompile 4294967295; 11.4.4 gives 1'b1, extended
   to 1). The implementer's law A folds these calls (r11u287 EV c05, k26,
   v11u287 VE ve21) with our value 1: toward golden by 21 to 23 lines, the
   value is this bug.

## Neighbouring passes' probe cases

The probe cases (tests and tools trees) of passes 287, 455, 457, 460, 497,
539, 573, 646, 660, 750, 782, 784 and 785, implementer's and verifier's,
1407 cells, both views, base against the verified binary: 1367 byte for
byte the base's; 23 toward golden (the 19 conversions, r11u287 EV c05 and
k26, v11u287 VE ve21, v11u455 VG vg04 still open); 17 at the same
distance: r11u573 PO po05_formal_logand (above) and 16 STRICT_EQUAL cells
of passes 646 (CI ci06, ci14, ci15, SQ sq_*, S mul_div, sub_*) whose dump and
object keys are the base's and whose files differ in serialization only
(the clone compoundIntBindsDeclTs786v no longer makes). No cell leaves
STRICT_EQUAL, none moves away from golden.

## Gate prediction (written before the gate)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, against the committed baselines (the pushed head's,
without pass 785's promotions):

- probe: `regressions=0`. Conversions: the base's own 13 (r10rgg9 a_clog2,
  a_concat; r10v92 v9_nest; r10vrgg9 v_takn_negsz, x_bitsparam, x_size,
  y_clogparam; r11u22 b17, d05, d09, e01, e06; r11v22 v20) and this pass's
  19 named in section 1: `conversions=32`. Fresh rows: the base's 57
  (r11u785repro, v11u785repro), the implementer's 41 and this verifier's
  199 (A 33, B 116, B2 15, B3 14, C 21), all EQUAL.
- surelog, uhdm2rtlil, svtests: `regressions=0`, no conversion, no row
  moving in status; in the content scan no EQUAL row moves and the tnoc
  row reads RAW_STRICT_EQUAL as in every scan.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (law index regenerated and `--check` clean first): exit 0.

    probe       regressions=0 conversions=32 changes=0 only-fresh=297 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

As predicted: the 32 conversions are the base's 13 and this pass's 19 by
name; the 297 fresh rows are the base's 57, the implementer's 41 and this
verifier's 199, all EQUAL. No suite row moves.

Content scan against the sweep of the base (strict comparator,
`--canon-fullname 2`): 61661 pairs differ in bytes, 61395 of them
STRICT_EQUAL; those differ in the source path only (the control ran in the
main checkout, this gate in a worktree: the implementer's scan shows the
same 61333). Content moved in 264: 240 are this pass's own cases (ONLY_SWEEP:
41 + 199); t07 and the sv-tests tnoc row read RAW_STRICT_EQUAL as in every
scan (no 786 law fires in tnoc: a run with `R11U786_TRACE` writes no trace
line); the other 24 are probe rows, every one read above:

- the 19 conversions (STRICT_NOTEQUAL type or file, NOT_EQUAL stage1
  against the control: the content that made them EQUAL);
- r11u287 EV c05_cmp_localsel, k26, v11u287 VE ve21_sel_s_pkg_cmp: folded
  as golden, toward golden by 21 to 23 lines; the value is Surelog bug 5;
- v11u455 VG vg04: toward golden, still open (the literal actual of `f(1)`
  under an add, another shape);
- r11u573 PO po05_formal_logand: same distance, the named residue of
  section 3.

No EQUAL row moves; every open row moves toward golden or stays at its
distance.

The generators of the grids are under `gen/` (`python3 gen/gena.py <dir>`
writes grid A, and so on; B3 was written by hand). genb.py also writes four
`b_*_lparam_int` cells that use the localparam before its declaration
(illegal, slang rejects them); they are not kept, genb2.py writes the legal
ones of grid B2.

## Landing check (master, land-change 1a)

This pass lands in one gate with pass 783, applied on top of it.
The verifier's base was the pushed head; pass 783 changes other
functions of src/ExprEmit.cpp and src/ModuleEmit.cpp and appends
its own block to src/law/LawState.h: the verified patch applies
on top without conflict and the diffs of the three emitter files
are the verifier's line for line. On the landing binary, against
the landing binary of pass 783, both modes, every run of our
binary exits 0:

- The 240 equal cases of this pass (implementer's and
  verifier's): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Three held-out cells of the master, `landing/z01` to `z03` (the
  verifier's y01 to y03): all three move toward golden and still
  fail `uhdm-cmp`, with none of golden's objects lost: z01 (the
  first law: literal, sized literal, localparam and port
  parameter actuals, a package callee, two calls under an add):
  key distance 106 to 21 parse, 126 to 21 elaborated; z02 (the
  compound laws: seven functions mixing the four operators): 79
  to 25 and 89 to 25; z03 (the third law: three out-of-body
  methods copied through two importers): 190 to 150 and 477 to
  419.
- One key of z01 stands above golden's count: `ref_typespec`
  under a constant, golden 19, before 17, now 20. The object
  above is not this pass's: before the pass ours lacked three
  typed constants golden has (the folded calls, which the first
  law writes now, at golden's count on each location) and held
  one typed constant golden does not write (the stamp on the
  sized literal `8'h04` that is a call's actual under an add, the
  verifier's reading: the ground of pass 750's bare-argument
  law); that one is in both binaries.
- One held-out cell of pass 784 (display-family statements in
  constant functions) moves toward golden, 101 to 91 parse and
  232 to 212 elaborated, with nothing above and nothing lost.
- 102 further held-out cells of passes 745 to 785 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 783 and 786 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: 19 probe cases to EQUAL
(r11u287repro EV/f02, k01, k07, k09_pluseq_tern, k14, k18, k22,
k23, k24, l07; r11u539repro FL/s04; r11u573repro PO/po06;
v11u455repro VG/vg01, vg05; v11u460repro VO/vo17; v11u497repro
k19f, k19g, k19h; v11u539repro A/a22) and its 240 cases fresh and
EQUAL; no row of the Surelog, uhdm2rtlil, downstream and sv-tests
stages changes status by this pass (the gate's five sv-tests
conversions are pass 783's).

Content scan against the head's sweep: beside both passes' cases
and conversions, this pass moved content in five open probe
cases, all named by the verifier: r11u287repro EV/c05_cmp_localsel
and k26, v11u287repro VE/ve21 and v11u455repro VG/vg04 nearer
golden; r11u573repro PO/po05_formal_logand at the same distance
(the base's surplus constant now carries the compound's span).
18 rows change bytes with a dump that is the control's line for
line and a file of the same size: 16 equal cases of pass 646
(r11u646repro CI/ci06, ci14, ci15 and SQ, v11u646repro S: the
compound-assignment grids) and the Surelog-suite row
CompoundAssignRhsAlias in both modes: the same objects written
in another order (the binary of pass 783 alone gives the
control's bytes there). Nowhere else.
