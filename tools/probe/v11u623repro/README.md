# v11u623repro: verifier of pass 623 (§ patCaGenIpsBaseReduce623, § patCaGenBitSelIdxReduce623, § connIpsBaseReduceEnc623)

Verdict: **ACCEPT-WITH-FIX** (all three laws accepted; one shared break in
the helper `red623` fixed under § paramLeafInitEnc623v, R11V623_PARAMLEAF_OFF).
Base 56cfb2266 (the implementer's patch, written on 07cdd0197, applied with
`git apply -3`; pass 621 between the bases touched src/ParamEmit.cpp only).
Direction in every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.

## 1. Reproduction (implementer's 88 cells x 2 modes, rebased binary)

| | default | --elabuhdm |
|---|---|---|
| ours STRICT_EQUAL | 64 | 65 |
| moved to STRICT_EQUAL | 49 | 51 |
| base STRICT_EQUAL, ours not | 0 | 0 |

The implementer reported 63 / 65 STRICT_EQUAL on 87 cells; the grid holds 88
cells, the moved and left counts reproduce. `R11U623_OFF=1` and the three
switches set together: 88 / 88 cells x 2 modes byte-identical to the base
binary. Each switch alone changes only the cells of the other two laws.

## 2. The break: a parameter operand's kind

`red623` read every non-genvar parameter leaf as UINT. Golden writes a
parameter operand of `reduceExpr` as its VALUE constant, whose kind is the
kind its initializer reduced to. Under `+` (the one operator whose encoding
reads its operands) the law wrote UINT where golden has INT:

| cell | base | golden | rebased |
|---|---|---|---|
| C/e43_L `.x(a_i[L+1 +: 4])`, `L = q*2+1` (conn law) | STRICT_EQUAL (INT) | INT | **UINT** (right to wrong) |
| P/p38_conn_param_L `.x(a_i[L+q +: 4])`, `L = q*2` (conn law) | STRICT_EQUAL | INT | **UINT** (right to wrong) |
| E/e43_L, G/e43_L (pattern / bit-select) `L+1` | INT, wrong span | INT | UINT |
| F/f02 `KM = 2*1`, f04 `KS = 3-1`, f12 `LM = K*2`, f13 `L = q*2+1`, f27 `KS+K` | operation | INT | UINT |
| F/f06, H/h05 `= 4'd1`; L/l_d1 `= 'd1`, l_d32 `= 32'd1`, l_sd `= 4'sd1` | operation | INT | UINT |
| H/h09 `KR = K*2+1`; O/o2 and K/k01-k02, P/p10, P/p39 override `.K(2*2)` | operation / INT | INT | UINT |

Golden's kind of a parameter operand, measured on grid L (one parameter,
`q+P`, only the initializer varies) and grids F, H, O: plain decimal `1`
UINT; any decimal-based literal (`'d1`, `32'd1`, `4'sd1`) INT; hex, binary,
octal (sized, unsized, signed) UINT; `$clog2`, `$bits` UINT; an operation
or another parameter the kind `red623` gives it (`2*1` INT, `1+1` UINT,
`LK = K+1` UINT, `KP = K` UINT); an instance override replaces the
initializer (`.K(4)` UINT, `.K(2*2)` INT, `.K(32'd4)` INT). slang's
`ParameterSymbol::getInitializer()` returns the override expression.

Fix (§ paramLeafInitEnc623v, src/ExprEmit.cpp in `red623`, switch
R11V623_PARAMLEAF_OFF): the leaf's kind is read from its initializer by
those rules; any other initializer (a cast `int'(1)`, `(1)`, `-(-1)`)
leaves the leaf without a known kind and `+` / unary minus abstain (base
bytes). The fix is in the shared helper, so it covers all three laws.

After the fix: every cell above STRICT_EQUAL in both modes (C/e43_L and
P/p38 back to the base's bytes, which were golden's).
`R11V623_PARAMLEAF_OFF=1`: 392 cells x 2 modes byte-identical to the
implementer's binary (2 cells slang rejects); `R11U623_OFF=1`: the same
cells byte-identical to the base binary.

## 3. Attack grid (held out; drivers in drivers/, cases in cases/ here and in tests/probe/v11u623repro/cases/)

Axes varied: the base's FORM (E: 68 forms, every binary and unary operator
incl. `**`, comparisons, `&&`, `||`, `!`, `~`, reductions, `<<<`, `>>>`,
nested mixed operations, negative intermediates, beyond 32 and 63 bits,
sized / unsized / signed / hex / binary literals, typed parameters int, int
unsigned, logic [7:0], integer, bit [3:0], untyped, package parameters,
gen-scope localparams, `$clog2`, `$bits`, casts, a ternary); the same forms
as a bit-select index (G) and as a port-connection base (C); parameter
initializer forms (F, L, H) and overrides (O, K); the PLACE (P: module
body of the top and of a child once and twice, generate-if, -case, nested
for, unnamed block, a generate-for in a child instantiated twice, an
instance array, a net declaration assignment, a variable initializer, an
initial block, always_comb, a parameter's value, a pattern port connection,
a function, replication, default, `-:`, nested patterns, a concatenation
and a ternary inside the pattern, a gen-local vector, an unpacked array
element, a genvar declared outside, a struct pattern, an interface;
connections: output, inout, positional, instance array, the top's body, a
child in a generate twice). The genvar is `q` (the implementer's `g`), the
vector is 128 bits wide, the cases name `L`, `K` and friends differently.

Final binary, by cell (both modes; cls = the reachable dump in context,
base to patched, toward / away from golden, and the object list):

| grid | cells | STRICT_EQUAL both modes | moved by the laws | away from golden |
|---|---|---|---|---|
| E pattern ips base | 67 | 45 | 50 | 0 |
| G bit-select index | 67 | 45 | 50 | 0 |
| C conn base | 67 | 56 (41 already at base) | 18 | 0 |
| F param leaves | 27 | 26 | 26 | 0 |
| L param initializers | 18 | 14 | 15 | 0 |
| H edge encodings | 19 | 19 | 19 | 0 |
| O, K overrides | 9 | 9 (1 already at base) | 8 | 0 |
| P placements | 36 | 19 (5 already at base) | 22 | 0 |

"away" counts only real moves: the context reader flags B/b32, P/p11,
P/p32, P/p35, P/p36 because the moved constant now sits under a parent
golden spells otherwise (pre-existing); read line by line, the constant's
own fields (value, kind, size, decompile, span, parent) are golden's in
each. idlist: no (kind, name, parent kind) key in any patched database
that neither golden nor the base has.

Coverage: of the 67 legal E forms (one more, `q-1` at q=0, slang
rejects), golden folds the base in all; the law reproduces 45. The rest abstain (base bytes): `**`, comparisons, `&&`,
`||`, `!`, `~`, reductions, unary `+`, casts, a ternary, a sized signed
literal operand, a negative parameter, a package parameter (moved toward,
another cause left), a shift beyond 63 bits (folds q=0, abstains q=1).

Placement (master's note 1): the module body of the top (p01) and of a
child instantiated once or twice with overrides (p02, p03) KEEP the
operation in golden; a generate-if with no genvar (p04, p07), a
generate-case (p05), nested generate-for (p06), a generate-for in a child
instantiated twice (p08), an instance array (p09) and an interface (p32)
fold. The boundary is the generate scope, not a genvar operand, nor a
non-top instance (pair p01 / p04 in CLAUSES).

Where the pattern stands (note 5): golden folds the base with the
first-operand span also in a variable initializer (p13), always_comb (p15),
a pattern port connection (p17), a function (p18), a replication (p20), an
unpacked array element's select (p28), and with the WHOLE span in an
initial block (p14, ours equal at base); the law fires in none of them
(base bytes, pn=SAME): named residues, as the implementer's b22 / m09 /
p12. A net declaration assignment (p12) is missing from ours at base.

## 4. The landed law the conn law changes (note 3)

§ connIpsBaseReduceEnc623 rewrites the encoding the arm of
§ genvarConnFold / § connIpsBareBaseUint64 (r10earl64) wrote (INT for every
computed base). With the fix, the conn law writes UINT only for a bare
genvar, `+` of UINT operands, a shift, a bitwise operator; C grid: 15 cells
move to STRICT_EQUAL, 0 leave it (C/e43_L and P/p38 restored). Committed
probe cases and suite rows where it fires: see §6 (the gate's movers and
the content scan).

## 5. Census ranks 6, 7, 26, 36 of the landed head (65 cells, default mode)

0 of 65 move (rebased and final binary byte-identical to the base on all).

## 6. Gate and content scan (final binary)

Prediction (written before the gate): probe only-fresh = 62 + 192 new
cases, all EQUAL; regressions 0; no conversion, no change of verdict in the
surelog, uhdm2rtlil and svtests stages. Bytes may move in uhdm2rtlil
genfor_local_unpacked_array_pattern_assign and genvar_shadows_child_port
(both modes, toward golden) and in sv-tests rows with a generate-scope
connection `x[g... +: W]`.

Observed (frozen final binary, `tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`): exit 0.

- probe: regressions=0 conversions=0 changes=0 only-fresh=254 (62 + 192 new
  cases, all EQUAL; EQUAL=40754 NOT_EQUAL=895 STRICT_NOTEQUAL=2389).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

Content scan against the control sweep of the base 56cfb2266 (the
implementer's control 07cdd0197 is one landing older): 48577 pairs differ
in bytes; 48114 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 254 ONLY_SWEEP (the new
cases), 205 NOT_EQUAL / STRICT_NOTEQUAL. The base binary rerun on each of
the 208 non-equal suite rows' own command line reads STRICT_EQUAL
(`--canon-fullname 2`) against the gate's database in 201 (checkout path
noise: UVM, ibex, prim rows, sv-tests UVM rows); the three Tnoc rows
overflow the comparator and no law of the pass fires in them (trace empty).
The probe pair r11u123canon/arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL)
is byte-identical base to final when rerun here. No committed probe case
moved: the conn-encoding change touches no committed probe case's bytes.

Real movers, open rows, both modes, read against golden on the reachable
dump (file paths masked):

| row | reachable lines differing from golden, base -> final | away |
|---|---|---|
| uhdm2rtlil genfor_local_unpacked_array_pattern_assign (default, testflags) | 196 -> 12 | 0 |
| uhdm2rtlil genvar_shadows_child_port (default, testflags) | 32 -> 24 | 0 |

These are the two uhdm2rtlil rows whose database bytes moved while their
verdict stayed not equal (where a downstream verdict could move).

## 7. Residues (ranked by cells)

1. Operators and leaves outside `red623` (comparisons, logical, reductions,
   `**`, `~`, `!`, unary `+`, casts, ternary, sized signed operand,
   negative parameter): E/G 20 cells each, base bytes.
2. Placements where golden folds and the law does not fire: p13, p15, p17,
   p18, p20, p28 (and the implementer's b22, m09, p12).
3. Parameter initializers without a known kind: L/l_cast, l_paren, l_neg.
4. Other causes in moved cells: package parameter reference (E/e41, e42,
   e62), beyond-63-bit shift (e31), P/p05 gen-case full name, P/p11,
   P/p32 interface listing, P/p35 positional connection span, P/p36
   instance-array full name (default mode).

## Landing check (master, land-change 1a)

The verified patch on the head it lands on. 48 held-out cells (sources
under `landing/`), default mode and `--elabuhdm`, on axes the grids
above vary least: the loop (start at 1, step 2, descending, one and
four iterations, the bound from a parameter, two sibling loops), the
width (a localparam, a module parameter, an operation), the selected
object (an ascending vector, a two-dimensional packed vector, an
element of an unpacked array, a struct member, a local vector, a
parameter vector), the pattern (two selects, the same base twice, an
index key, `default:`), and the same for a bit-select index (s01-s11)
and a port-connection base (c01-c15: also two ports with two bases,
the same base on two ports, two instances in one body, an override by
the genvar).

Read, both modes: 34 cells go from not equal to STRICT_EQUAL (in the
elaborated mode 19 of them from a strict difference), one was equal
and stays, no cell is further from golden. The list of all objects:
`idnew.py` prints nothing in any cell-mode, and the count of objects
beyond golden's and of golden's objects we lack rises in none. The
landing binary writes the bytes of the verifier's binary in all 96.

Cells that stay not equal (residues, none added by the pass):
- at the base's bytes: the select after an element select, of a
  two-dimensional packed vector and of a struct member, in all three
  positions (p10, p11, p12, s05, s07, c06, c07);
- the base folds as golden's and another difference stays: a width
  that is a parameter (p06, p08: a full name) or an operation (p07:
  golden folds the width too, ours keeps `2+2`); an index-keyed
  pattern (p15, s09: the folded constant is golden's object, the
  keys' own differences stay);
- p25, a select of a parameter vector: golden folds the whole select
  to its bits; ours keeps the select and now folds its base (89 dump
  lines to 63; the folded base is an object golden does not have at
  that place, where the base wrote an operation and two operands
  golden does not have either).

Pairs rerun: m02 / m01 differ in the generate block alone, m03 / m04
in the apostrophe alone, m08 / m07 and b46 / b48 as stated; the
verifier's P/p01 / P/p04 differ in more than the scope and are read
together with m02 / m01.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage and no row that changes its database verdict; 254 new
probe cases, all equal. Bytes against the control sweep of the head:
genfor_local_unpacked_array_pattern_assign and
genvar_shadows_child_port of uhdm2rtlil, both modes, and no other
database (Surelog suite 0 of 1242, uhdm2rtlil 4 of 3132). Both rows
were read against golden before and after: the first goes from 805
objects to 789 where golden has 787 (default mode; 721 to 705 against
703 with the test's flags), the second keeps its count, and neither
holds an object key that golden and the control both lack. The
downstream verdict of genfor_local_unpacked_array_pattern_assign goes
from EQUIVALENT to IDENTICAL (promoted). Content scan over the four
stages that keep databases: these four databases and the new cases;
no other open row moved.
