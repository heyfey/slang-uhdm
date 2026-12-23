# v11u602repro — verifier of pass 602

Direction everywhere: golden (Surelog v1.94) = LHS / `-`; ours = RHS / `+`.
Base f72fad7f4; the implementer's patch r11u602 (tree checked with
`git apply -R --check`, binary = the implementer's v2.bin by md5).

## Verdict

| law | verdict |
|---|---|
| § procLocalUnpackedBoundKept602 (R11U602_PROCDIMBOUND_OFF) | **ACCEPT-WITH-FIX** (an enum constant in the bound abstains) |
| § paramTsBoundKeptWritten602 (R11U602_PARAMTSBOUND_OFF) | **ACCEPT-WITH-FIX** (`$bits` of a type, a user call, an enum constant abstain) |

Both fixes stand under one verifier switch, `R11V602_BOUNDBIND_OFF`
(`fixOn(602, ...)`, src/TypeEmit.cpp); with it set the output is the
implementer's v2 bytes.

## What broke (held-out grid, judged bound by bound against golden)

| cell | law | golden | pristine | implementer | verified |
|---|---|---|---|---|---|
| vt41_bits_typedef `[$bits(t_t):0]` | PT | constant 2 (folded) | constant 2, **strict EQUAL** | sys_func_call (NOT EQUAL: a REGRESSION of an equal cell) | constant 2, strict EQUAL |
| vt07_bits `[$bits(logic [1:0]):0]`, vt47 `[($bits(..)):0]` | PT | constant 2 | constant, judge-equal | sys_func_call (not equal) | pristine bytes |
| vt08_userfn `[fw(1):0]`, vt52 `[(fw(1)):0]` | PT | func_call with vpiFunction, arg typespecs | constant | func_call WITHOUT vpiFunction / arg typespecs | pristine bytes (abstention) |
| vt49_userfn_neg `[1:-fw(1)]` | PT | operation over func_call (bound) | constant | operation over an unbound func_call | pristine bytes (abstention) |
| vt50_enum_neg `[1:-EB]` | PT | operation over ref_obj EB, actual enum_const | constant | ref_obj WITHOUT vpiActual | pristine bytes (abstention) |
| vd13_enum `[EC:0]`, vd42_enum_neg `[1:-EB]` (function local) | PD | ref_obj EC / EB with actual enum_const | constant | ref_obj WITHOUT vpiActual | pristine bytes (abstention) |

`$bits` of a type is golden's FOLD (B pair vt53_bits_expr / vt54_bits_type:
one line, `$bits(N)` kept as sys_func_call, `$bits(t_t)` folded); the user
call and the enum constant are objects golden writes WITH a binding that
`emitSyntaxExpr` does not produce: an added object pointing nowhere, so the
law abstains there (named abstentions, residue cases kept). The procedural
law already abstained on every call (`$bits` of a type folds there too:
vd40_bits_type golden = pristine).

## Held-out grid (tools/probe/v11u602repro/cases, tests/probe/v11u602repro/cases)

Driver: `PRISTINE=<base binary> PATCHED=<binary> tri.sh <dut.sv> <work>`
(bnd.py lists every range bound of the three dumps). 81 cells written,
5 dropped as illegal for one tool (slang rejects vd24, vt03, vt38; Surelog
writes no database for vt26c, vt43): 76 cells + 2 pair cells (vt53, vt54).

### PD axes (procLocalUnpackedBoundKept602): 44 cells

Where: interface function (vd01), program initial (vd02), generate-for
function reading the genvar (vd03), `$unit` function (vd04), extern class
method (vd05), constructor (vd06), always_comb (vd07), always_ff (vd08), fork
arm (vd09), for body (vd10), static local with initializer (vd11), two
instances with overridden N (vd12, vd35), nested named blocks in a task
(vd31), generate-if block (vd37), package class method (vd33).
What the bound reads: enum constant (vd13, vd42), `$clog2(N)` (vd14),
`$clog2(4)` (vd44), `$size(A)` (vd41), `$bits(type)` (vd40, vd34 `-1`), user
call (vd43), conditional (vd15), cast (vd16), parenthesized literal (vd17),
literal (vd17b), sized and based literal (vd18, vd18b), `'1` (vd38), size form
`[N+1]` (vd19), function localparam (vd27), struct member of a parameter
(vd28), `[N:-N]` (vd30), `[1:-N]` (vd45). Mechanism (global flag): module
array of the same shape before / after the local (vd20, vd20b), typedef'd
array local (vd21), array of a struct with an unpacked member (vd22), two
unpacked dims (vd23), packed bound of a local and a formal (vd25), formal's
unpacked dim (vd26), dynamic inner dim (vd36).

| | cells |
|---|---|
| cells | 44 |
| golden writes the local's bound unfolded | 35 |
| ... the verified law reproduces it (bound = golden's) | 27 (vd01-05, 07-12, 15-17, 20, 20b, 22, 23, 27, 28, 30, 31, 35-38, 45) |
| bounds the patch moved away from golden, implementer | 2 cells (vd13, vd42: ref_obj without actual) |
| bounds the patch moved away from golden, verified | 0 |
| golden keeps, ours folds (gaps, named) | vd14, vd41, vd43, vd44 (calls: abstention), vd34 (`$bits(type)-1`: golden op over the folded `$bits`), vd13, vd42 (enum: abstention), vd33 (package class method: abstention) |
| golden folds / writes the literal, law leaves it | vd17b, vd18, vd18b, vd19, vd25, vd40 (6/6) ; vd06 golden writes no array (bytes move: two weakly referenced class_typespecs change order, strict EQUAL both) |
| other sites (not this law), named | vd21 (the module typedef's unpacked range golden keeps), vd26 (formal's unpacked dim golden keeps), vd22 (struct member's unpacked range golden keeps), vd36 (dynamic dim: golden has two more bounds) |

The global flag did not leak: module-scope arrays (vd20, vd20b), the typedef
and struct-member ranges built inside the local's call (vd21, vd22) are the
pristine bytes there.

### PT axes (paramTsBoundKeptWritten602): 53 cells (incl. the pair)

Operand forms: `-N` (vt01), `~N` (vt02), `(N)` (vt04), `(-1)` (vt05),
conditional (vt06), `$bits(type)` (vt07, vt41, vt47, vt54), `$bits(N)` (vt40,
vt53), `$size(A)` (vt07b), `$size(type)` (vt48), `$high(A)` (vt44),
`$clog2(N)` / `$clog2(4)` (vt29, vt45), user call (vt08, vt49, vt52), cast
(vt09), concatenation (vt10), sized / unsized / based / `'1` literal (vt11,
vt11b, vt12, vt13), macro to literal / to operation (vt15, vt15b), `!N`
(vt36), `-(1+0)` (vt37), enum constant bare / in `-` (vt51, vt50), binary
with `$bits` (vt42, vt46: older arm), binary of literals (vt32).
Which parameter: header `#(parameter ...)` (vt16), program (vt17), two packed
dims (vt18, vt18b), `logic signed` (vt19), `reg` (vt19b), typedef'd vector
(vt20), enum base (vt21), packed struct member (vt22), overridden by name and
defparam over three instances (vt24), two instances (vt24b), unused (vt25),
generate-for / generate-if (vt26, vt26b), class (vt27), function localparam
(vt28), `parameter` in the body (vt34), parameter read by another (vt35).

| | cells |
|---|---|
| cells | 53 |
| golden writes the parameter's bound unfolded at this site | 35 |
| ... the verified law reproduces the bound | 29 (vt01, 02, 05, 06, 07b, 09, 10, 13, 15b, 16, 17, 18, 18b, 19, 19b, 24, 24b, 25, 29, 33, 34, 35, 36, 37, 40, 44, 45, 48, 53) |
| golden keeps, ours folds (gaps, named) | vt04 (`(N)`), vt08, vt49, vt52 (user call), vt50, vt51 (enum constant) |
| bounds moved away from golden, implementer | 6 cells: vt07, vt41, vt47 (`$bits` of a type), vt08, vt49, vt52 (user call), vt50 (enum) |
| bounds moved away from golden, verified | 0 |
| golden folds, verified leaves it | vt07, vt11, vt11b, vt12, vt15, vt26, vt26b, vt28, vt32, vt41, vt47, vt54 (12/12) |
| other sites (not this law), named | vt20 (typedef's range), vt21 (enum base range), vt22 (struct member range), vt27 (class localparam: golden keeps; clause `InstanceBody`), vt42 / vt46 (older arm: golden folds `$bits(type)` inside the binary op, ours keeps the call) |

The cells that stay judge-equal with a strict difference after the law
(vt01, 05, 16, 19, 19b, 24b, 33, 34, 37, implementer p01-p14) differ in the
UNLOCATED typespec of the parameter's value: golden `UINT:65535`, ours the
value the pristine binary already wrote there (strictcmp `UINT:-1`; the
object and its value are the same in the pristine and patched databases). It
is the base's, not the law's.

## Implementer's numbers, reproduced (verified binary)

- 62 grid cells: every verdict of section 3 of its README; the 21 committed
  cases strict EQUAL; no bound NOT in golden on any cell.
- Pairs rerun on golden: pd11/pd28, pd01/pd02, pd26/pd27, p01/p19, p16/p17,
  p18/p31 show the stated boundary. pd01/pd02 changes both bounds
  (`[1:-1]` / `[2:0]`); the literal side is also v11u602 vd17b / vd17 (`[2:0]`
  / `[(2):0]`: golden writes the parenthesized literal as the inner constant,
  the law does too).
- Residue text: README §3 says ours writes `UINT:-1` for the unlocated
  typespec value; the dump prints `UINT:0`, strictcmp `UINT:-1`; same object
  in pristine.

## Switch identity (160 cells with a database: held-out + implementer's)

| configuration (verified binary) | equal to | cells |
|---|---|---|
| `R11U602_OFF=1` | pristine | 160/160 |
| `R11U602_PROCDIMBOUND_OFF=1 R11U602_PARAMTSBOUND_OFF=1` | pristine | 160/160 |
| `R11V602_BOUNDBIND_OFF=1` | implementer v2 | 160/160 |
| `R11V602_OFF=1` | implementer v2 | 160/160 |
| verified != v2 | | 10 cells, all the fix's (vd13, vd42, vt07, vt08, vt41, vt43, vt47, vt49, vt50, vt52) |
| cells where both law switches matter | | 0 |

## Gate prediction (written before the run)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, verified binary:

- probe: regressions=0 conversions=0 changes=0, only-fresh=48 (the
  implementer's 21 + these 27 cases), all EQUAL.
- surelog: regressions=0 conversions=0 changes=0. Bytes move in
  ConstFuncNegRangeArray (both modes) only.
- uhdm2rtlil: regressions=0 conversions=0 changes=0. Bytes move in
  packed_param_ascending_inner_select (both modes) only.
- svtests: regressions=0 conversions=0 changes=0.

## Gate (observed; verified binary frozen, md5 53f7f24c)

Every stage but downstream, default jobs, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=48 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Prediction = observation. The 48 fresh probe rows are the pass's cases
(21 + 27), all EQUAL.

Bytes: the four predicted rows move against the pristine binary
(ConstFuncNegRangeArray default / testflags, packed_param_ascending_inner_select
default / testflags; verdicts unchanged) and equal the implementer's v2 bytes.
No other Surelog-suite or uhdm2rtlil database differs from the implementer's
gate except lrm_nested_module, and there the verified, v2 and pristine
binaries all write the bytes of this gate when run directly (the implementer's
run differed: not a pass difference). Twelve committed probe databases differ
between the two gates in the same way (pristine, v2 and verified agree on
each, run directly).

Where the laws fire (`R11U602_TRACE` over the whole gate): procLocal in the
pass's PD cases and ConstFuncNegRangeArray (both modes); paramTs in the
pass's PT cases and packed_param_ascending_inner_select (both modes); the
verifier abstention in vt41 and vt54. Nowhere else in the 41 242 committed
probe cases, the suites or sv-tests.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 598, 599, 600 and 603 (in the
state header every pass's section is kept; passes 598 and 599 stand in
the same two source files on other constructs). Judge: every range
object of the dump, keyed by its span and its owner, with its two
bounds as text, counted in golden v1.94, the base binary (the head)
and the landing binary; a range the landing binary changes must move
its count to golden's.

Pairs rerun (17 cells): every verdict of the two READMEs reproduces;
the landing binary changes 32 ranges in the eight law cells, all to
golden's bounds, and no range in the nine twins (pd28, pd02, pd27,
p19, p17, p31, vt54, vd17b, and vt41, the cell the implementer's
build had broken: STRICT_EQUAL before and after, the base's bytes).

Held-out cells (cases/landing, 24): the two laws together and in
fuller designs: both in one module (z01); two instances with another
override each (z02, z18); a local with two unpacked dimensions, with
one literal dimension, with a packed bound beside the unpacked one
(z03 to z05); a task called from `always_ff` (z06); a block local of
`always_comb`, alone and beside two module arrays of the same shape
(z07, z08: the module arrays stay folded); a function of a generate
block (z09), of an interface (z10), a class method in a module (z11);
bounds that read a localparam, a conditional (z12, z13); a local three
blocks deep (z14); parameters with unary operators on both bounds, in
the header and the body, in an interface with two instances, with
`$clog2` per instance, with two packed dimensions, used again as a
signal's width, in a program, in a generate block beside the module's
(z15 to z22); a constant function with a negative range whose result
is a bound (z23); a package function called from a module function
(z24).

| result | cells |
|---|---|
| base CMP_FAIL, landing binary STRICT_EQUAL | 11 (z03 to z08, z10 to z14) |
| base CMP_FAIL, landing binary STRICT_NOTEQUAL at an object of the base (z02: the value of the parameter's unlocated typespec; z16: the column of a parenthesized literal bound) | 2 |
| not equal before and after, every changed range golden's | 10 |
| not equal before and after, the operation golden's and one operand not (z09) | 1 |
| a range moved away from golden | 0 |

158 ranges change in the 24 cells; 157 take golden's bounds exactly.
The one that does not is z09, a residue of this pass: for a local of
a function declared in a generate block golden keeps the operation
and writes the parameter operand as its VALUE (a constant 2 with the
parameter's int typespec), where the law writes the name (`N`); the
base wrote the folded constant 3, so the cell moves from 32 to 16
differing dump lines and stays not equal. Two readings that look like
a break and are not: in z21 (a program) the base's folded constant
matched in count a variable golden hoists to the program instance and
ours does not write at all (older gap); the array typespec's bound
is golden's operation. In z08 the extra lines against golden are the
elaborated continuous assignments of the base.
One first draft was replaced (a function in a generate loop: Surelog
gives no database).

### The landing gate

Exit 0, `regressions=0` in the five stages; no conversion and no
change in any stage, as the verifier read; 48 new probe cases, all
EQUAL.

Bytes against the control sweep: ConstFuncNegRangeArray in the Surelog
suite and packed_param_ascending_inner_select in uhdm2rtlil (both
modes each: the two targets that move to their next difference, with
the verdict unchanged); in the downstream stage that row (verdict
DIVERGENT as before) and ibex_top_tracing (the known alternation
between two serializations of one dump).
