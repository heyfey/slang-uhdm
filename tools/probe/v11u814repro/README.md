# Pass 814, verifier (v11u814repro)

Verdict: **ACCEPT-WITH-FIX** for both laws, § caCatShiftSelfDet814 and
§ hcConcatReducesWhole814. Three verifier fixes, each switched:
§ catShiftKnownLeft814v (`R11V814_XZLEFT_OFF`, both laws),
§ catShiftFoldOnly814v (`R11V814_FOLDONLY_OFF`, the first law) and
§ ovfUnderReplication814v (`R11V814_OVFREPL_OFF`, inside pass 807's
sizedFoldOverflowKeeps807 walk). All three are read with `lawFixOn(814, ...)`, so `R11U814_OFF=1`
drops the whole pass. No independent check of this README ran besides the
gate.

Base: the pushed head 75a55811e2 (passes 807, 811 and 812 included; the
implementer wrote the pass on 9f7b505a28). Pins: slang v12.3, Surelog and
UHDM v2.3, uhdm2rtlil v0.71.5. Direction everywhere: golden (Surelog) first,
ours second. "Both modes" means the default database (its definition view and
its elaborated view) and `-elabuhdm` / `--elabuhdm`.

## 1. The merge, reproduced

- The implementer's 80 cells, the two converted probe cases (r11u630repro
  C/c30_lit_shl, P/p09_shl), both modes, base against the moved patch: 52
  cells go from not equal to STRICT_EQUAL in both modes (the 50 cases and the
  two conversions), 3 S cells were equal and stay byte-identical, every
  abstention and residue cell is byte-identical to the base. Exit status 0 of
  our binary, of `uhdm-dump` and of both comparators on every cell.
- The target `shift_selfdet_concat` (its own command lines, the cached
  goldens): CMP_NOTEQUAL on the base, STRICT_EQUAL (473 objects default, 383
  testflags) on the moved patch and on the verified binary (the verified
  binary's databases are byte-identical to the moved patch's there).
- Switches on the moved patch: `R11U814_OFF=1` gives the base's bytes on all
  82 cells in both modes; `R11U814_CATSHIFT_OFF` alone moves back only the P
  cells (21), `R11U814_HCCATFOLD_OFF` alone only the C cells and the two
  conversions (18).
- Every probe case of passes 630, 807 and 809 and their verifiers (738
  cells) with `R11U814_OFF=1` on the verified binary: the base's bytes in
  both modes.

## 2. The attack grid (held out: written without the implementer's cases)

Cases under tests/probe/v11u814repro/cases (105, STRICT_EQUAL in both modes
and EQUAL in the probe stage's own check) and residues under
tools/probe/v11u814repro/cases (32). Templates: A `blk #(parameter int SH = 5)
(input logic en, output logic [11:0] y)` with `assign y = <rhs>;` under
`top` with `.SH(9)` (named connections, a typed int parameter, a 12-bit left
side; flipped: the untyped parameter a53, two instances a31, the left side
width a15/a16 (80 bits), a58 (5), a59 (3), a net declaration a27, an
always_comb a28, a generate-for a29, an interface a30, a concatenation left
side a52, a typed parameter left operand overridden a44, a package parameter
a45). B `snk (input logic [7:0] d, ...)` instanced as `snk s0(.d(<actual>),
.q(q))` in `mid #(parameter int SH = 2)` under `top` with `.SH(5)` (flipped:
positional b13, two parents with SH 1 and 3 b10, a genvar amount in a
generate-for b22, a generate-if b23, the top module b24, a non-ANSI child
b26, a program child b27, port types signed b30, wire b32, packed struct b14,
real b15, int b16, unpacked array b17, an instance array b18, a 72-bit port
b20/b21, two concatenated actuals in one instance b41). O the sum,
difference and product beside a shift, overflowing and fitting, at a
module-scope assignment (o01-o20, o27-o30), a port actual (o21, o22) and a
generate block's localparam (o23-o26).

Before the fixes (the moved patch) four cells were right on the base and
wrong on the patch:

| cell | source | golden | base | moved patch |
|---|---|---|---|---|
| B/b03 | `.d({2'b1x, 1'bz << 1, 5'b0})` | keeps the concatenation | equal | BIN constant (CMP_FAIL) |
| B/b48 | `.d({1'bx << 1, 7'b0})` | keeps | equal | BIN constant |
| A/a54, a55 | `{1'bz << 1, 1'b0}`, `{4'bxxxx << 1, 1'b0}` | keeps | equal | folds |
| O/o07, o30 | `{{2{2'b10 + 2'b10}}, 1'b1 << 1}` (and `<< SH`) | keeps (the sum overflows) | equal (the shift aborted the fold) | folds UINT bits |

and seven more wrote a value golden holds otherwise where both were wrong:
A/a10, a10b, B/b04 (an x / z digit in the shift's left operand: golden folds
the digits before the first x / z, ours the LRM's x bits), A/a36 (a function
call operand: our general fold adds a ref_typespec golden lacks), a37 (an
unbased literal: a vpiSize golden lacks), a38 (a string: BIN for golden's
STRING), a56 (`{4'b1x01, 1'b1 << 1}` under a 12-bit left side: golden 12 bits
with a decompile, ours 5).

The fixes:

1. § catShiftKnownLeft814v: a shift whose left operand evaluates with an x
   or z digit is not modelled, in both laws: the base's bytes. Pairs A/a60
   (`1'b1 << 1`, folds) against A/a54 (`1'bz << 1`, golden keeps), B/b51
   against B/b03 (the same at a port). The cells where golden folds the
   prefix value (a10, a10b, b04) stay residues: an LRM-decidable UHDM bug,
   recorded below.
2. § catShiftFoldOnly814v: the first law decides only where the whole
   concatenation reduces in pass 630's table; where another operand is not
   modelled (enum member, cast, `?:`, `$signed`, a user function, `'1`, a
   string: a32-a38) the table is read again with the shift as before, the
   base's bytes, and so it is for a value with an x / z digit under a wider
   left side (a56 against a58 / a59, which fold at the concatenation's width
   and are equal). Golden folds a32-a38: residues of the general fold (four
   of them, a32-a35, were equal on the moved patch: the price of the
   abstention).
3. § ovfUnderReplication814v: pass 807's overflow walk goes through
   binary and unary operators, casts and concatenations but not into a
   replication; the shift's abort had hidden that. The walk now enters the
   replicated operand. Pairs O/o27 against O/o28 (no shift: golden keeps the
   overflowing `2'b10 + 2'b10`, folds `2'b01 + 2'b01`), O/o07 against O/o08
   (beside a shift). It also converts O/o09 (a whole replication), and pass
   807's verifier residue tools/probe/v11u807repro/cases/Q/q11_repl
   (`{2{8'b11111111 + 8'b00000001}}`: NOT_EQUAL to STRICT_EQUAL in both
   modes). A HEX sum folds as at 807's other sites (o29).

After the fixes no cell is right on the base and wrong on the verified
binary, in either mode; exit status 0 everywhere.

Object keys (idlist23, kind, name and parent kind, both modes, all 135 grid
cells, the implementer's 82, y01, y02, the 7 moved neighbours): no key above
both golden's and the base's count. Unreached parentless constants: B/b23 and
the implementer's P/p30 hold one fewer than golden and the base (a generate-if
actual), both STRICT_EQUAL.

### Law 1, § caCatShiftSelfDet814 (module-scope continuous assignment)

Golden folds the concatenation in 50 module-scope cells of this grid that
hold a direct shift (A and O); the verified law reproduces 36: the left
operand's forms sized binary, hex (a02), octal (a03), signed decimal (a04),
signed binary with `<<` and `<<<` (a05, a05b), unary minus (a06), `~`
(a07), a fitting sum (a08), a typed localparam bit-select (a19), a typed
overridden parameter (a44), a package parameter (a45), a 63-bit literal
(a15); the amount a typed parameter at or above the width (a01), a
localparam (a20), an expression (a21, a49), `$clog2` (a22), a 64-bit literal
(a46), 63 (a13), 40 (a43), the width (a42); two instances (a31), an untyped
parameter (a53); x digits beside the shift with the left side not wider
(a58, a59); the sums of item 4 (o02, o03, o04, o06, o08, o18, o19, o29).
Constant written: BIN at the concatenation's width (sized at the left side
where narrower, the 630 form), no span, no decompile, parent the
cont_assign, as golden. Not reproduced (named): a10, a10b (Surelog bug), a12
(negative amount, golden zeros), a14 (amount 64, Surelog bug), a32-a38
(unmodelled operand), a56 (x / z under a wider left side), a57 (an x digit
in a parameter left operand: 630v's own abstention), a52 (a concatenation
left side). Other sites, base's bytes: a29 (generate-for: golden folds), a30
(interface body), a27 (net declaration: equal), a28 (always_comb: equal).
Keeps where golden keeps: a16 (64-bit left), a11 (x amount), a23-a25 (the
concatenation under `|`, a cast, a `?:` arm: not the whole right side),
a39, a50, a51 (an operand that aborts), a47, a48 (enum or cast left
operand: the table does not model it, equal on both).

### Law 2, § hcConcatReducesWhole814 (an elaborated child's port actual)

Golden folds the whole concatenation in 43 port cells of the grid; the law
reproduces 34: hex, binary, octal, signed literals (b01, b02), x digits
(b47, b49, b50, b51), amounts at or above the width (b05), 63 (b44), `<<<`
(b06), a parameter amount (b07, two parents b10, a genvar b22), a localparam
amount (b31), a replication (b08, b38, a parameter count b39), a nested
concatenation (b09), a single operand (b46), a wider and a narrower port
(b11, b12), positional (b13), a packed struct, real, int, signed and wire
port (b14, b15, b16, b30, b32), a 72-bit actual (b20, b21b), a generate-if
(b23), the top (b24), a non-ANSI child (b26), a program instance (b27), two
actuals in one instance (b41). The constant: BIN of the joined bits (x and z
kept), vpiSize the concatenation's width (not the port's), no decompile, the
concatenation's span, parent the port, both modes. Not reproduced (named):
b04 (Surelog bug), b17 (unpacked-array port), b18 (instance array), b19 (a
string operand: golden STRING), b28 (`'1`), b29 (a function call), b37
(unary minus), b43, o22 (a fitting sum). Golden keeps the concatenation in
b03, b48 (z / x shift), b21 (64-bit left: the shift alone folds, 809's
ground), o21 (an overflowing sum), b40, b42: base's bytes, equal where the
base was. Interface ports, output and inout ports cannot take a constant
concatenation in legal SystemVerilog (an output or inout actual must be an
lvalue); a `.*` connection cannot name one.

### Item 4: the overflow rules against this pass

At a module-scope assignment the 630 table decides first and pass 807's walk
second, and 807 wins: an overflowing sized sum anywhere keeps the right side
(o01 `{2'b11 + 2'b01, 1'b1 << 3}`, o05 `{1'b1 << 2, 4'b1111 + 4'b0001}`,
o11 product, o13 negative difference, o15, o17, o20: golden keeps, equal on
base and verified); the fitting twins fold (o02, o04, o06, o12, o14, o16,
o18: golden folds BIN, the verified law matches). A DEC or HEX sum that
overflows folds in golden (o03 `4'd15 + 4'd1`, o19 `4'hf + 4'h1`, o29): the
verified binary folds with golden's digits. Inside a replication 807 did not
look (the fix above). At a port actual the law does not model a sum (o21:
golden keeps the concatenation, folds the shift alone; o22: golden folds the
whole: residue). A generate block's localparam (o23-o26) is not reached by
this pass: the base's bytes (golden keeps o23 / o25, ours folds UINT: pass
812's ground, not this pass's).

## 3. Neighbours (item 5)

Selection by tokens, comments and strings stripped: every dut.sv under
tests/probe and tools/probe with a `<<` inside a brace group, or a `{`
inside a parenthesis group (over-inclusive: connections, call arguments,
casts), plus every case of passes 630, 131, 626, 638, 658, 807, 809 and 812
and their verifiers: 6689 cells, both modes, gate flags (`--single-unit
--nobuiltin`), base against verified, bytes. 6656 byte-identical, 17
identical with status 4 on both (an unsupported port kind), 9 rejected by
slang on both, 7 moved. Each moved cell against golden (cell runner, both
modes): r11u630repro C/c30_lit_shl, P/p09_shl, r11u131repro hcc/h07_concat,
r11u809repro R/t02_concat_const_actual, v11u809repro R/n01_concat_all_const,
v11u809repro landing/z01 (the implementer's six) and v11u807repro
Q/q11_repl (fix 3): CMP_FAIL to STRICT_EQUAL in both modes, no key lost
against golden, no key above golden's and the base's count.

## 4. Rows (item 6)

uhdm2rtlil: the same token selection over the tests' dut.sv: 140 rows, both
modes with the rows' flags, base against verified, bytes: 127 byte-identical,
12 rejected by slang on both, 1 moved: shift_selfdet_concat (the target).
The Surelog-suite and sv-tests rows are read from the gate and the content
scan (section 6).

## 5. The master's held-out cells

| cell | mode | base gp | verified gn | keys above golden's and the base's |
|---|---|---|---|---|
| y01 | default | 628 | 292 | 0 |
| y01 | elabuhdm | 1396 | 1144 | 0 |
| y02 | default | 534 | 217 | 0 |
| y02 | elabuhdm | 1427 | 1041 | 0 |

Every port actual and module-scope assignment the laws reach writes golden's
constant (y01: `{2'b10 << 1, 2'b01}` 0001, `{3'b001 << Q, 3'b110}` 010110
and 100110 for Q = 1, 2, `{{2{1'b1 << P}}, 2'b1x}` 001x and 111x for P = 8, 0,
`{{2'b01, 1'b1 << 3}, 3'o5}` 010101, `t = {1'b1 << P, 3'b010}` 0010 and 1010;
y02: the generate-for instance's `{3'b001 << 1, 3'b100 << 2}` 010000 and
`{1'b1 << 1, 2'b11}` 011, `{{2{1'b1 << 1}}, {2'b10, 2'b01 << 1}}` 001010,
`c0` 100101, `c1` 010101). Left (not this pass's, named): y01 `w = {2{2'b01
<< 1, {1'b1, 1'b0 << 2}}}` (a whole replication: golden keeps, base and
verified fold it with a decompile, unchanged), the net declaration
assignment with a net operand and the system task argument (unchanged); y02
the generate scope's `z = {2'b01 << 1, 2'b10}` (golden folds; the implementer's
generate-scope residue), the cast actual `{pk::t3'(3'b001 << 1)}` (golden
BIN:010; the cast abstention) and `c2` with a net and a z digit (kept, as
golden).

## 6. Gate (one run, every stage but downstream, on the verified binary)

Prediction, written before the gate:
- probe: `regressions=0`, conversions 2 (r11u630repro C/c30_lit_shl and
  P/p09_shl), only-fresh 155 (the implementer's 50 and this README's 105).
- surelog: `regressions=0 conversions=0`.
- uhdm2rtlil: `regressions=0`, conversions 2 (shift_selfdet_concat default
  and testflags).
- svtests: `regressions=0 conversions=0`; a row with an overflowing sized
  sum inside a replication at a module-scope assignment could move content
  (fix 3).

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, the
frozen verified binary, through the sweep lock): exit 0.
- probe: `regressions=0 conversions=2 changes=0 only-fresh=155
  only-committed=0`: CONVERSION r11u630repro/cases/C/c30_lit_shl and
  cases/P/p09_shl, NOT_EQUAL to EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`: CONVERSION
  shift_selfdet_concat default and testflags, CMP_NOTEQUAL to CMP_EQUAL.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL 1952 of 2346,
  one UVM row TIMEOUT as in the baseline).

The movers are the predicted ones. No uhdm2rtlil row moved bytes while
staying not equal (section 4).

Content scan (`scripts/content_scan.sh`, the gate against the control sweep
of the base, the strict comparator of the brief, byte-identical to the tree's
build): 71587 pairs differ in bytes (the checkout path), 71426 STRICT_EQUAL,
content moved 159:
- 155 ONLY_SWEEP: the implementer's 50 cases and this README's 105.
- 4 NOT_EQUAL: the gate's conversions (probe r11u630repro C/c30_lit_shl,
  P/p09_shl; uhdm2rtlil shift_selfdet_concat default and testflags).
- 2 RAW_STRICT_EQUAL: probe r11u123canon arms/t07_nested_struct_dag16 and
  sv-tests tnoc, the noise of every scan.

No open row and no suite row outside the target moved; the three
v11u730repro cases did not appear.

## 7. Residues, ranked

1. A generate scope's continuous assignment (implementer's c13, c20, c26;
   A/a29; y02's `z`): golden folds as at module scope.
2. Unmodelled operands beside a shift at a module-scope assignment (A/a32-a38)
   and at a port (B/b19, b28, b29, b37, b43, O/o22): golden folds.
3. A port of an unpacked array (B/b17) and an instance array (B/b18).
4. The implementer's: a typed parameter initialized by a concatenation
   (S/s08), a function argument (S/s10), a parameter operand at a port
   (P/p03, p22, p24), a cast (P/p06), the interface instance (P/p32).
5. Surelog bugs (below): A/a10, a10b, B/b04, A/a14.

## 8. Surelog / UHDM bugs (LRM-decidable; internal records, not filed)

- A left shift of a literal with an x or z digit folds the digits before the
  first x / z: `{4'b1x01 << 1, 1'b0}` golden BIN:00100 (IEEE 1800-2017
  11.4.10: x0100), `{4'b10z1 << 1, 1'b0}` BIN:01000 (0z100); a literal that
  starts with x / z is not folded at all.
- A constant shift by 64 or more is the C++ shift: `{4'b0001 << 64, 1'b0}`
  golden BIN:00010 (11.4.10: 00000); 70 reads as 6.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 813 landed (every file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 217 single-file cells (the 155 gate cases of both
  directories and 62 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 155 gate cases
  STRICT_EQUAL in every view (109 from not equal). The 62 residue cells
  keep the base's bytes.
- 166 held-out cells of earlier landings and of this one, parse and
  elaborated view: 163 keep the base's bytes. The held-out cell of pass
  809 (`v11u809repro/landing/z01`, folded shifts and concatenations in
  port actuals) goes from not equal to STRICT_EQUAL in both views.
  `landing/z01` (port actuals with shifts by literals and parameters, a
  replication, an x digit, assignments in two instances) and
  `landing/z02` (a generate loop with an instance and an assignment, a
  shift by a package parameter, a signed literal and a cast) stay not
  equal and move toward golden: differing dump lines 628 to 292 and 534
  to 217 in the parse view, 1396 to 1144 and 1427 to 1041 in the
  elaborated one. What is left in them is the residues named above (a
  whole replication golden keeps and the base folds, the generate-scope
  assignment, the cast actual). Two older held-out cells have no golden
  in the elaborated view (Surelog v2.3 dies of a segmentation fault on
  them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost that the base holds, and no own cell with a key above
  golden's and the base's count. `landing/z01` counts one key above
  both, the constant without span and parent, twice: golden holds two
  (the folded `{1'b1 << P, 3'b010}` of the two instances, which ours now
  writes too) and the base holds two others under the same key (its fold
  of the whole replication, unchanged by this pass), so the sum is the
  base's residue beside golden's objects, not a new object.
- The gate cases that convert read equal as line multisets. Their
  listings differ from golden's in the place of the port in the flat
  listing of the dump only, which no comparator reads.
- Cells right before and wrong after: 0.

### The landing gate

One full sweep (five stages) on the build that holds this pass and pass
815, which was verified at the same time, exit 0:

    probe       regressions=0 conversions=13 changes=0 only-fresh=266 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: shift_selfdet_concat converts in both modes, the probe
cases r11u630repro C c30_lit_shl and P p09_shl convert, and the 155 new
probe cases of r11u814repro and v11u814repro read EQUAL. The other 11
conversions and 111 new cases are pass 815's.

Content scan against the head's control sweep: content moved in 281
pairs: the 266 new cases and the 15 conversions of the two passes. No
other row moved.
