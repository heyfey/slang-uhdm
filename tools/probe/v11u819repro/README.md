# v11u819repro: the verifier of pass 819 (a folded left shift sized w0 + s)

Verifier of pass 819 (r11u819repro) on the matrix slang v12.3, Surelog and
UHDM v2.3, uhdm2rtlil v0.71.5. Base: the pushed head 5066fd0323 (the
implementer wrote the pass on d97968c080; the master moved it over pass 816
with `git apply -3`). Direction in every diff: LHS, `-`, `<`, golden =
Surelog; RHS, `+`, `>` = ours.

## Verdict

| law | verdict |
|---|---|
| § shlFoldSumWidth819 (`R11U819_SHLWIDTH_OFF`) | ACCEPT-WITH-FIX |
| § shlOperandSurelogVal819v (`R11V819_LEFTVAL_OFF`), mine | the fix of two breaks of the operand value |
| § ifaceDefSizeFormKeeps64819v (`R11V819_IFACEDEF_OFF`), mine | the fix of one wrong-to-other-wrong size on a surplus constant |

`R11U819_OFF=1` gives the base's bytes on every cell; `R11V819_OFF=1` (or
both of my switches) gives the implementer's (rebased) bytes on every cell.

## 1. The merge (the brief's item 1)

The 57 cases, the 10 targets and the 12 residue cells, base
(`pristine.bin`) against the rebased binary, four views: the default
database and `-elabuhdm` / `--elabuhdm`, each with `--single-unit` (the
gate's setting) and without. In every view: the 57 cases and the 10 targets
read STRICT_EQUAL (28 + 10 were CMP_FAIL on the base, 29 were equal and are
byte-identical), the 12 residues read as the implementer says (10
byte-identical, g10 and p09 move toward golden), so 67 STRICT_EQUAL + 12
residue cells per view. With `R11U819_OFF=1` and with
`R11U819_SHLWIDTH_OFF=1` all 79 cells give the base's bytes (both
`--single-unit` views; 79 / 79 each). Exit status 0 of our binary on every
cell, both binaries.

## 2. The attack grid (held out, built from the construct's axes)

Generators (not delivered): one template per site, the operand form as
the axis. Sites: A, a generate-scope `assign w = E` with a generate-local
64-bit Lhs (`caFoldEnc27`); B, the same with a select Lhs `w[62:0]`
(`gcApply433`); C, a module variable's range bound `[(E):(E)]`
(`dimRedSzP33` through the packed-dim arm); D, a size-form unpacked
dimension `[(E)]`; E1/E2/E3, an enum member `KA = E` in a package used by a
module, in a module, and through a class of another package (the base is
`logic [w0+s-1:0]` so Surelog's UH0721 lint stays silent); P, a port range;
F, generate-for of three with a genvar amount, a genvar left operand, a
literal, a parameter, and a module instantiated in a generate block and in
a generate-for with overrides; L, the Lhs width (below, at and above
w0 + s) of a generate-local, a port-bound generate Lhs, a module-scope Lhs
and a select Lhs; S, the brief's site list, each with `4'd1 << 3` (a) and
`PN << 1` with `parameter int PN = 2` (b); K, an interface's size-form
dimension.

Operand forms (each at A, B, C, D): w0 1, 31, 32, 33, 62 (+1 = 63, +2 =
64), 63 (+0, +1), 64, 65; s 0, 59, 60, 64, 65, -1, `2'bx1`; v0 zero, the
largest value of w0 bits (`4'd15`), digits past the size (`2'd7`, `2'hF`,
`2'b111`, `4'd16`), `-4'sd1`, `4'sd3`, `4'b1z01`, the largest results
(`4'd15 << 59`, `32'hFFFFFFFF << 31`: 63 bits, golden's digits = ours);
octal, binary, hex, unsized based `'d1`, unbased `'1`, a typed
`parameter logic [5:0]`, an untyped `parameter PS = 4'd1`, an `int`
parameter, a negative `int signed` parameter, an `int` localparam, a
`logic [5:0]` localparam, an enum member, a cast `4'(1)`, a concatenation,
a shift of a shift, a unary minus, a bitwise not, a product, a ternary,
`$clog2`, `$bits`, a constant function call, `$signed`, a parenthesised
literal; amounts as a sized literal, an unsized based literal, an `int`
localparam, an untyped parameter, an expression, a written-past-size
literal `2'd7`, a negated literal; the operators `<<`, `<<<` (also on a
signed literal), `>>`, `>>>`.

Cells: 382 (first grid) + 76 (second grid) + 6 (K) + y01, y02, both
`--single-unit` views. Cells that are not evidence: 15 sources slang
rejects (a self-determined size-form `[(E)]` whose value truncates to 0,
an x digit in a range bound), the two enum-range cells (`A[E]`: Surelog's
parser rejects them, SNT:PA0207, SURELOG_FAIL), the two first-grid
`fnport` cells (my syntax slip, rewritten in the second grid), the three
`eashl` enum cells (UH0721: Surelog's enum `<<<` member is sized 4, a lint
error, not evidence) and C/fbits (UH0700).

Classes (default `--single-unit` view; the elaborated view gives the same
classes), first grid + second grid, on the verified binary:

| class | cells |
|---|---|
| base wrong, verified right (STRICT_EQUAL) | 142 + 31 |
| base right, byte-identical | 111 + 8 |
| base right, verified wrong | 0 |
| both wrong, the verified binary moves sizes toward golden (no line away) | 19 + 11 (2 of them reach STRICT_NOTEQUAL at a column, S/unprange) |
| both wrong, byte-identical | 91 + 24 |
| on the REBASED binary: both wrong, a size moved AWAY from golden (the base had golden's 64) | 4: A/vover, C/vover, C/fumin, D/fumin (fixed: § shlOperandSurelogVal819v) |
| on the REBASED binary: a size golden does not write re-sized (golden keeps the operation; base 64) | K/ifn, K/ifp, y02's `mem` (fixed: § ifaceDefSizeFormKeeps64819v); S/pkgvar_a (kept: residue, below) |

Objects (idlist23, keys type, name, parent type, parent name; both views):
0 cells with a key above both golden's and the base's count, and the total
object count of every cell is the base's.

## 3. The breaks and the fixes

### § shlOperandSurelogVal819v (`R11V819_LEFTVAL_OFF`)

The law reads the operands' values from slang. Surelog's reduced constant
differs in two forms, and golden shows both on minimal pairs:

- A sized literal keeps its written digits. `2'd7 << 3`: golden `UINT:56`
  at 64 (v0 = 7 does not fit w0 = 2); slang truncates the literal to 3, so
  the law wrote 5 where the base had golden's 64 (A/vover, C/vover).
  Pairs: A/dig7 64 against A/dig3 5 (`2'd3 << 3`); C/dig7 against C/dig3;
  P/dig7 against P/dig3; A/hexF against A/hex3; A/bin7 against A/bin3;
  E/dig7 against E/dig3. The amount alike: `4'd1 << 2'd7` is golden size 11
  (s = 7): A/amt7 11 against A/amt3 7 (C, P alike); on the rebased binary
  the law wrote 7.
- A unary minus of a constant x is the INT -x. `(-4'd1) << 1`: golden
  `UINT:18446744073709551614` at 64; slang's `-4'd1` is the unsigned 15, so
  the law wrote 5 where the base had 64 (C/fumin, D/fumin). Pairs: C/min1
  64 against C/min0 `(-4'd0) << 1` 5; C/minmin `(-(-4'd1)) << 1` 5; P alike.
  (At site A the minus never reached the law: A/min1 was equal on both.)

The fix replaces slang's value by Surelog's at the three sites that read
operands (`caFoldEnc27`, `dimRedSzP33`, the enum member); `gcApply433`
reads its own leaf values and was right on these cells (B/dig7, B/min1
equal on both binaries). After it: the four cells give the base's bytes and
the 31 cells of the second grid that convert do.

### § ifaceDefSizeFormKeeps64819v (`R11V819_IFACEDEF_OFF`)

An interface definition's size-form dimension (`logic [7:0] mem
[(3'd1 << 2)]` in an interface): golden keeps the OPERATION in the
definition (Surelog never reduces an interface definition, as law 436
says), ours folds on both binaries (older), and the pass re-sized that
surplus fold from 64 to 5: a size neither golden nor the base writes there
(y02's `mem`, K/ifn, K/ifp). The law now abstains on an interface
definition's array_net (the flag of makeIfaceDefArrayNet225, which law 436
reads): base bytes there; the instance's copy (array_var) is still sized
(golden 5) and a module's definition is too (K/modsub, K/modwire,
K/topwire equal). K/ifwire (`+`) shows golden keeps any operation there.

## 4. Sites (the brief's items 2 and 3)

Every cell of both grids by form and site, default `--single-unit` view
(the elaborated view reads the same). CONV: golden writes w0 + s, the base
64, the verified binary golden's size, STRICT_EQUAL. eq: golden's size on
both binaries, byte-identical (for `>>`, w0 + s >= 64, an amount past 63,
a negative left value and the like that is golden's 64). tow: not equal on
both, the verified binary moves the size to golden's, the cell stays not
equal at an older difference (a value slang truncates in a self-determined
range bound, `2'd3 << 3` = 0 there, golden 24). res: not equal on both,
byte-identical (residues; golden's size is w0 + s and ours 64 or the
operation where named below). FIX: a cell the REBASED binary moved away
from golden (base bytes now). x: not evidence (slang rejects the source,
or Surelog fails or lints). The forms: `wN` w0 = N, `sN` the amount
(`4'd1 << N`; s0 is `4'd5 << 0`), `v0` / `vmax` `4'd0` / `4'd15`, `vover`
`2'd7`, `vnegsl` `-4'sd1`, `vsl` `4'sd3`, `vxz` `4'b1z01`, `vbig`
`4'd15 << 59`, `vbig32` `32'hFFFFFFFF << 31`, `foct` / `fbin` / `fhex`,
`fubd` `'d1`, `funb` `'1`, `ftyp` `parameter logic [5:0]`, `funt`
`parameter PS = 4'd1`, `fint` `int` parameter, `fneg` `int signed` -2,
`flp` `int` localparam, `fll` `logic [5:0]` localparam, `fenum`, `fcast`
`4'(1)`, `fcat` `{2'd1, 2'd0}`, `fshsh` `(4'd1 << 1) << 2`, `fumin`
`(-4'd1)`, `fnot` `(~4'd1)`, `fmul`, `ftern`, `fclog`, `fbits`, `ffunc`,
`fsig` `$signed(4'd3)`, `fparen`; amounts `asz` `3'd3`, `apar` `LN`,
`aexp` `(1+2)`, `aun` `'d3`, `aparu` untyped `PU`; operators `oashl`,
`oshr`, `oashr`, `osashl` (`4'sd1 <<< 3`); `rb63` / `rb64` `33'd1 << 30` /
`34'd1 << 30` and `rb63b` / `rb64b` `40'd1 << 23` / `<< 24` (range bound);
enum `eN` cells as named in the generator; second grid: `dig3` / `dig7`
`2'd3` / `2'd7 << 3`, `hex3` / `hexF`, `bin3` / `bin7`, `dig15` / `dig16`
`4'd15` / `4'd16 << 3`, `amt3` / `amt7` `4'd1 << 2'd3` / `2'd7`, `min0` /
`min1` / `minmin` `(-4'd0)` / `(-4'd1)` / `(-(-4'd1))`, `minsg`
`(-4'sd1)`, `amtmin` `4'd1 << (-2'd1)`.

| form | A | B | C | D | P | E1 | E2 | E3 | E |
|---|---|---|---|---|---|---|---|---|---|
| aexp | CONV | CONV | CONV | CONV |  |  |  |  |  |
| apar | CONV | CONV | CONV | CONV |  |  |  |  |  |
| aparu | CONV | CONV | CONV | CONV |  |  |  |  |  |
| asz | CONV | CONV | CONV | CONV |  |  |  |  |  |
| aun | CONV | res | CONV | CONV |  |  |  |  |  |
| fbin | CONV | CONV | tow | tow |  |  |  |  |  |
| fbits | res | res | eq | eq |  |  |  |  |  |
| fcast | res | res | res | x |  |  |  |  |  |
| fcat | CONV | res | res | x |  |  |  |  |  |
| fclog | eq | eq | eq | eq |  |  |  |  |  |
| fenum | res | res | res | x |  |  |  |  |  |
| ffunc | res | res | eq | res |  |  |  |  |  |
| fhex | CONV | CONV | tow | x |  |  |  |  |  |
| fint | CONV | CONV | CONV | CONV |  |  |  |  |  |
| fll | CONV | CONV | res | res |  |  |  |  |  |
| flp | CONV | CONV | CONV | CONV |  |  |  |  |  |
| fmul | eq | eq | res | res |  |  |  |  |  |
| fneg | eq | eq | res | x |  |  |  |  |  |
| fnot | res | CONV | res | res |  |  |  |  |  |
| foct | CONV | CONV | tow | tow |  |  |  |  |  |
| fparen | CONV | CONV | CONV | CONV |  |  |  |  |  |
| fshsh | CONV | CONV | CONV | CONV |  |  |  |  |  |
| fsig | res | res | res | x |  |  |  |  |  |
| ftern | res | res | res | res |  |  |  |  |  |
| ftyp | CONV | CONV | res | res |  |  |  |  |  |
| fubd | res | eq | res | res |  |  |  |  |  |
| fumin | eq | eq | FIX | FIX |  |  |  |  |  |
| funb | eq | eq | res | x |  |  |  |  |  |
| funt | CONV | res | res | res |  |  |  |  |  |
| oashl | CONV | CONV | CONV | tow |  |  |  |  |  |
| oashr | eq | eq | eq | res |  |  |  |  |  |
| osashl | tow | tow | res | x |  |  |  |  |  |
| oshr | eq | eq | eq | eq |  |  |  |  |  |
| s0 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| s59 | CONV | CONV |  |  |  |  |  |  |  |
| s60 | eq | eq |  |  |  |  |  |  |  |
| s64 | res | res |  |  |  |  |  |  |  |
| s65 | res | res |  |  |  |  |  |  |  |
| sneg | res | res |  |  |  |  |  |  |  |
| sx | eq | eq | x | x |  |  |  |  |  |
| v0 | CONV | CONV | CONV | x |  |  |  |  |  |
| vbig32 | CONV | CONV |  |  |  |  |  |  |  |
| vbig | CONV | CONV |  |  |  |  |  |  |  |
| vmax | CONV | CONV | tow | tow |  |  |  |  |  |
| vnegsl | res | res | res | x |  |  |  |  |  |
| vover | FIX | eq | FIX | x |  |  |  |  |  |
| vsl | tow | tow | res | x |  |  |  |  |  |
| vxz | res | res | res | res |  |  |  |  |  |
| w01 | CONV | CONV | tow | x |  |  |  |  |  |
| w31 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| w32 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| w33 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| w62s1 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| w62s2 | eq | eq | eq | eq |  |  |  |  |  |
| w63s0 | CONV | CONV | CONV | CONV |  |  |  |  |  |
| w63s1 | eq | eq | eq | eq |  |  |  |  |  |
| w64s0 | eq | eq |  |  |  |  |  |  |  |
| w65s1 | res | eq |  |  |  |  |  |  |  |
| rb63b |  |  | CONV |  |  |  |  |  |  |
| rb63 |  |  | CONV |  |  |  |  |  |  |
| rb64b |  |  | eq |  |  |  |  |  |  |
| rb64 |  |  | eq |  |  |  |  |  |  |
| e0 |  |  |  |  |  | CONV | eq | CONV |  |
| e1s3 |  |  |  |  |  | CONV | eq | CONV |  |
| e31s1 |  |  |  |  |  | CONV | eq | CONV |  |
| e32s1 |  |  |  |  |  | CONV | eq | CONV |  |
| e4s0 |  |  |  |  |  | CONV | eq | CONV |  |
| e4s3 |  |  |  |  |  | CONV | eq | CONV |  |
| e60 |  |  |  |  |  | CONV | eq | CONV |  |
| e61 |  |  |  |  |  | eq | eq | eq |  |
| e8s3 |  |  |  |  |  | CONV | eq | CONV |  |
| eashl |  |  |  |  |  | x | x | x |  |
| easz |  |  |  |  |  | CONV | eq | CONV |  |
| ebin |  |  |  |  |  | CONV | eq | CONV |  |
| ecast |  |  |  |  |  | res | res | res |  |
| emax |  |  |  |  |  | CONV | eq | CONV |  |
| eoct |  |  |  |  |  | CONV | eq | CONV |  |
| eover |  |  |  |  |  | res | eq | res |  |
| eparen |  |  |  |  |  | CONV | eq | CONV |  |
| eshsh |  |  |  |  |  | res | eq | res |  |
| esl |  |  |  |  |  | res | eq | res |  |
| eunb |  |  |  |  |  | eq | eq | res |  |
| eunsz |  |  |  |  |  | eq | eq | eq |  |
| amt3 | CONV | CONV | CONV |  | CONV |  |  |  | CONV |
| amt7 | tow | CONV | tow |  | tow |  |  |  | res |
| amtmin | res | res | res |  | res |  |  |  |  |
| bin3 | CONV | CONV | tow |  | tow |  |  |  |  |
| bin7 | res | eq | res |  | res |  |  |  |  |
| dig15 | CONV | CONV | tow |  | tow |  |  |  |  |
| dig16 | res | eq | res |  | res |  |  |  |  |
| dig3 | CONV | CONV | tow |  | tow |  |  |  | CONV |
| dig7 | res | eq | res |  | res |  |  |  | res |
| hex3 | CONV | CONV | tow |  | tow |  |  |  |  |
| hexF | res | eq | res |  | res |  |  |  |  |
| min0 | CONV | CONV | CONV |  | CONV |  |  |  |  |
| min1 | eq | eq | res |  | res |  |  |  |  |
| minmin | CONV | CONV | CONV |  | CONV |  |  |  |  |
| minsg | res | res | res |  | res |  |  |  |  |

(E2, a module-scope enum, is golden's size on both binaries: that listing
does not go through the folded arm. The `res` cells of the second grid's
digit forms, dig7, hexF, bin7, dig16 at A, C, P, are golden's 64 on both
binaries with an older VALUE difference: slang's truncated literal.)
w0 + s = 63 at the largest values: golden's digits are ours (A/vbig
`UINT:8646911284551352320` at 63, A/vbig32 at 63, both STRICT_EQUAL).

Sites of the brief's list (S, two cells each, a and b): equal on both
binaries and byte-identical: the port actual (pass 809), the generate-if
condition, the generate-for bound, an index, a part-select bound, the case
item, the procedural assignment, the function return expression, the net
initializer, the generate-scope variable initializer, the function return
range. Converted by the law: a struct member's range, a union member's
range, a task's port range, an interface's variable range, a program's
variable range, a class member's range, a `$unit` typedef, a package
typedef used in a module (the package listing; the per-use clone stays 64,
the implementer's p09 abstention), the size-form unpacked dimension, the
unpacked range `[0:E]` (STRICT_NOTEQUAL at a column, older), a function's
port and return range (second grid), a generate-for body, a module in a
generate block, an interface's generate block. Not equal on both binaries,
byte-identical (older differences, none at a size the law writes): the
parameter port default (typed and untyped), the typed localparam, the
instance override, the defparam, the associative array's index type
(golden 7 / 33, ours writes no such constant), the shift inside a
concatenation in a generate-scope assignment (golden 12, pass 814's ground)
and in a range bound, a generate-scope untyped localparam. A package
variable's range: golden keeps the operation, ours folds on both
binaries; the pass re-sizes our surplus fold 64 -> 7 (S/pkgvar_a,
residue; no object, value or reference changes).

Where golden writes w0 + s and ours keeps 64 (or keeps the operation) on
both binaries (residues, `tools/probe/v11u819repro/cases`): B/funt (the
select-Lhs reducer with an untyped parameter of a sized literal),
C/fll, C/ftyp, C/funt, D/fll, D/ftyp, D/funt (a range bound or size form
whose left operand is a parameter of a declared or sized width other than
`int`), C/vsl, C/osashl (a signed literal), A/fnot, A/fcast, A/fenum,
A/fsig, A/ftern, A/vxz (ours keeps the operation, older), E1/eshsh (a
shift of a shift in an enum, the implementer's e04 abstention), E3/eunb,
F/gv_amt, F/gv_sum (a genvar amount, the implementer's f01 abstention).
None of them is a cell the base had right.

## 5. The other column (item 4)

Lhs widths 4, 6, 7, 8, 32, 64: a module-scope `assign o = 4'd1 << 3`
(L/mod*) and a generate-scope one whose whole Lhs is a port (L/port*) are
equal on both binaries and byte-identical (resized to the Lhs). A
generate-local whole-variable Lhs (L/local*) and a select Lhs (L/sel*) at
every width are converted: golden writes 7 whatever the Lhs width.

## 6. Neighbours (item 5)

The probe directories of passes 25, 27, 33, 79, 188, 426, 433, 626, 638,
658, 785, 804, 809 and 814 and their verifiers, tests/probe and
tools/probe, 2559 cells, both `--single-unit` views, base against the
verified binary: byte-identical except 14 cells: the 10 targets and four
tools/probe residues (r11u27repro grid/u10_shift, which becomes
STRICT_EQUAL; r11u33repro grid/g1_shape33, v11u426repro VE/ve07 and
VE/ve11), each toward golden, no line away (order-free line count). Three
cells exit 3 on both binaries (v11u188repro H/h09, Q/q06, v11u426repro
VB/vb19: slang rejects them). Where pass 804, 809 or 814 meets this law
(S/parunt: an untyped parameter's initializer; S/portact: a port actual;
S/gencat, S/genrngcat: a shift in a concatenation in a generate-scope
assignment and in a range bound; S/defparam): byte-identical to the base.

Abstentions and older differences of the implementer (E e04, F f01, f04,
G g14, g16, g17, g19, g21, g22, g28, P p09): the base's bytes (g10 and p09
toward golden). Surelog defect `4'd1 << 64` = `UINT:1` (pass 814's record):
the base's bytes. ec02 (the target) carries Surelog's UH0721 lint for two
members; Surelog writes its database all the same, the gate compares that
golden, and ours is STRICT_EQUAL to it.

## 7. The master's y01 and y02

| cell | view | base gn / pass gn (dump lines against golden) | size lines changed | toward | away |
|---|---|---|---|---|---|
| y01 | default | 484 / 456 | 18 | 18 | 0 |
| y01 | elaborated | 1259 / 1231 | 18 | 18 | 0 |
| y02 | default | 96 / 86 (rebased) | 6 (rebased) | 5 | 1: `mem`'s interface-definition fold (fixed) |
| y02 | elaborated | 234 / 224 | 6 | 5 | 1 (fixed) |

The verified binary on y02 changes five size lines, all to golden's. Both
cells stay not equal (older differences: the instance names of the
definition listing, typespec listing order, golden's operation in the
interface definition and others).

## 8. Gate

PREDICTION (written before the gate): probe: CONVERSION on the ten targets
(as the implementer's gate), only-fresh = 57 + 211 (this pass's and my
EQUAL cases), no REGRESSION, no CHANGE; surelog, uhdm2rtlil, svtests:
regressions=0, conversions=0, changes=0. The content scan against
control/base816: the 10 targets and the fresh cases, nothing else beyond
the scan's known noise (r11u123canon t07, sv-tests tnoc, possibly the
v11u730repro a03 / pc7 / m01 order cases).

RESULT (stages probe, surelog, uhdm2rtlil, svtests, one lock hold, on the
verified binary; exit status 0):

- probe: `regressions=0 conversions=10 changes=0 only-fresh=268 only-committed=0`;
  the ten CONVERSION lines are the ten targets.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
  (TIMEOUT 4, as the baseline).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- svtests: `regressions=0 conversions=0 changes=0` (TIMEOUT 1, as the baseline).

Observed = predicted.

Content scan (scripts/content_scan.sh, the strict comparator built against
UHDM v2.3) of the gate against control/base816: 72031 pairs with different
bytes, 71751 STRICT_EQUAL, content moved 278 = the 10 targets (NOT_EQUAL
against the control: the conversions) and 268 ONLY_SWEEP (the 57 cases of
the pass and my 211). RAW_STRICT_EQUAL: r11u123canon t07 and sv-tests tnoc
(the known noise of every scan). No suite row of any stage moved, so no
uhdm2rtlil row's bytes moved (no downstream verdict can move). The
v11u730repro order cases did not appear.

## 9. Residues (tools/probe/v11u819repro/cases; not equal on both binaries)

| cell | source at the place | first difference (golden / ours) | reading |
|---|---|---|---|
| A/dig7, A/hexF, A/bin7, A/dig16, C/dig7, P/dig7, E/dig7 | `2'd7 << 3` and kin | value `UINT:56` / `UINT:24` (both 64) | older: slang truncates the literal (Surelog defect below); the fix's pair partners |
| A/amt7, C/amt7, P/amt7 | `4'd1 << 2'd7` | value `UINT:128` / `UINT:8` (size 11 both now) | toward; older value |
| E/amt7 | the same in an enum | base bytes | older |
| C/dig3, P/dig3 | `2'd3 << 3` in a range | value 24 / 0 (size 5 both now) | toward; slang's self-determined bound |
| C/min1, P/min1, C/fumin, D/fumin | `(-4'd1) << 1` | value 18446744073709551614 / 14 (both 64) | the fix's partner; older value |
| A/vover, C/vover | `2'd7 << 3` | as A/dig7 | the first-grid break, base bytes |
| K/ifn, K/ifp, K/ifwire | an interface definition's `[(3'd1 << 2)]`, `[(3'd1 + 3'd2)]` | golden's operation / our fold (64) | older; abstention of § ifaceDefSizeFormKeeps64819v; the instance copy is converted |
| B/funt | select-Lhs reducer, `PS << 3`, `parameter PS = 4'd1` | size 7 / 64 | gap of gcApply433's leaf width, base bytes |
| C/fll, C/ftyp, C/funt, D/fll, D/ftyp, D/funt | a range bound or size form whose left operand is a `logic [5:0]` localparam, a `logic [5:0]` parameter, an untyped parameter of `4'd1` | 9, 9, 7 / 64 | gap of dimRedSzP33's parameter width, base bytes |
| C/vsl, C/osashl | `4'sd3 << 2`, `4'sd1 <<< 3` in a range | 6, 7 / 64 | gap (a signed literal at the bound), base bytes |
| A/fnot, A/fcast, A/fenum, A/fsig, A/ftern, A/vxz | `(~4'd1) << 1`, `4'(1) << 3`, `EB << 3`, `$signed(4'd3) << 2`, a ternary, `4'b1z01 << 2` | 5, 7, 6, 6, 7, 6 / the operation | older: ours keeps the operation |
| E1/eshsh, E3/eunb | `(4'd1 << 1) << 2`, `'d1 << 3` in an enum | 7, 3 / 64 | the implementer's e04 abstention; older |
| F/gv_amt, F/gv_sum | `4'd1 << i`, `4'd1 << (i+1)` in a generate-for | 4, 5, 6 / 64 | the implementer's f01 abstention |
| S/pkgvar_a | a package variable `logic [(4'd1 << 3):0] pv` | golden keeps the operation in the package's own listing and folds at 7 in the other; ours folds both | the pass moves one fold to golden and re-sizes the surplus fold 64 -> 7 (no object, value or reference changes) |
| S/pkgtd_b | a package typedef `[(PN << 1):0]` used in a module | the per-use clone 33 / 64 | the implementer's p09 abstention; the package listing is converted |
| S/genparam_a, S/gencat_a, S/genrngcat_a, S/assoc_a | a generate-scope localparam, a shift in a concatenation (generate-scope assignment, range bound), an associative index type | older | base bytes |

## 10. Surelog defects (LRM-decidable; not targets)

- IEEE 1800-2017 5.7.1: a sized literal whose value exceeds its size is
  truncated from the left. `module top; if (1) begin : g logic [63:0] v;
  assign v = 2'd7 << 3; end endmodule`: golden's operand is `DEC:7` at
  vpiSize 2 and the fold `UINT:56` at 64 (the LRM: `2'd7` is 3).
- IEEE 1800-2017 11.4.10 / 11.6.1: `logic [((-4'd1) << 1):((-4'd1) << 1)] r;`
  golden folds the bound to `UINT:18446744073709551614` at 64: `-4'd1` is
  reduced to a 64-bit INT -1; the LRM gives the 4-bit unsigned 4'b1110 (14).
- Pass 814's `4'd1 << 64` = `UINT:1` (the host's shift modulo 64): the
  base's bytes, as the implementer says.

## Landing check (master, land-change 1a)

The verified patch applied on the tree that holds pass 818 as verified
(the merged sources hold exactly the two verifiers' changes; every other
file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: the build of the tree with pass 818 only.

- The pass's own 327 single-file cells (268 gate cases and 59 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, every view: 204 go from not equal to
  STRICT_EQUAL, 64 keep the base's bytes. Residue cells: 11 move in each
  view, none further from golden; the others keep the base's bytes. No
  run dies.
- 176 held-out cells of earlier landings and of this one, parse and
  elaborated view: 174 keep the base's bytes. `landing/z01` (shifted
  bounds of ports, typedefs, enum members and dimensions, and
  generate-scope assignments in two instances) and `landing/z02`
  (shifted bounds of struct members, an interface and a function, and
  selects at the size boundary) move toward golden and stay not equal
  (differing dump lines against golden: 484 to 456 and 96 to 86 in the
  parse view, 1259 to 1231 and 234 to 224 elaborated). Two older
  held-out cells have no golden in the elaborated view (Surelog v2.3
  dies of a segmentation fault on them).
- By object keys, reached objects: no cell-view holds a key above
  golden's count and the base's, and none loses a key of golden's the
  base held.
- Cells right before and wrong after: 0.

### The landing gate

Passes 818 and 819 landed under one gate: the full sweep (five stages)
on the build of the tree that holds both.

    probe       regressions=0 conversions=31 changes=2 only-fresh=394 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=3 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The sweep exited 1 on the three lines of the uhdm2rtlil stage, which are
not the passes': `rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top` and
`rp32_soc_vfriendly` read `SLANG_REJECT -> SLANG_CRASH` in the testflags
mode. This was the first full gate of a harness that reads a signal as a
crash. The build of the head before the two passes dies of the same
segmentation fault on each of the three rows (run by hand, exit 139).
The commit before these passes records the three rows as open rows; with
it the uhdm2rtlil stage, run again on the same binary, exits 0
(`regressions=0 conversions=0 changes=0`) with the csv of the full sweep
byte for byte.

Of the probe stage, pass 818 has 21 conversions, the 2 changes (vn13 and
vs12 of v11u445repro, from not equal to one strict field) and 126 fresh
cases; pass 819 has 10 conversions and 268 fresh cases. Every fresh case
reads EQUAL. The movers are the two verifiers' movers, case for case.

The content scan against the sweep of the head before the two passes:
36 probe cases whose content moved (the 33 status movers and three open
cases of pass 818 that move toward golden: oc07 of r11u455repro, ob01 of
r11u460repro, vo19 of v11u460repro), the 394 fresh cases, and no row of
a suite. The open row Earlgrey_f49474bc reads CMP_NOTEQUAL in both
modes, as before.
