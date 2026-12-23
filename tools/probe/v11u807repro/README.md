# v11u807repro: verification of pass 807

Verdict: **ACCEPT-WITH-FIX** for § sizedFoldOverflowKeeps807
(`R11U807_OVFKEEP_OFF`), with one verifier fix, § ovfParamOperand807v
(`R11V807_PARAMOP_OFF`), in the same site (src/ModuleEmit.cpp,
emitContAssigns). Base: the pushed head a4a50cf79c (passes 806 and 803 in
it). Pins slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.

## 1. Reproduction (the implementer's patch moved onto the base)

Both views (default `-parse` / ours default; `-elabuhdm` / `--elabuhdm`),
the strict comparator built against UHDM v2.3; exit status checked for our
binary, uhdm-dump, uhdm-cmp and the strict comparator on every cell.

- The 56 cases of tests/probe/r11u807repro: STRICT_EQUAL in both views; 23
  convert (NOT_EQUAL on the base), 33 were equal and stay byte-identical.
- The residues of tools/probe/r11u807repro (O o20 o21 o22 o32 o54 o57,
  D d01 d02 d03): byte-identical to the base in both views.
- uhdm2rtlil yosys_issue_6406_sv_casts: base NOT_EQUAL (stage 1) in default
  and testflags; patched CMP equal and STRICT_EQUAL (1086 / 996 objects).
- The 7 probe conversions (r11u27repro/grid/Pp06_bin_Mp, r11u629repro/cases/CF
  add_wp_o7 add_wp_o15 child_sub sub_nn_o7 sub_nw_o7 sub_ww_o7): base
  NOT_EQUAL, patched STRICT_EQUAL, both views.
- `R11U807_OFF=1` and `R11U807_OVFKEEP_OFF=1`: the base's bytes on all 130
  cells (65 cases x 2 views) and on the target in both modes.
- Object keys (idlist23, `idnew golden base patched`): only O o29_signed_bin
  holds a key above golden's and the base's count (two parentless
  int_typespec, unreached, 4 against 2 and 2), as the implementer says.
- Nothing differs from the implementer's numbers; passes 806 and 803 move
  none of them.

## 2. Attack grid (held out, 202 cells, both views)

Grids under tests/probe/v11u807repro/cases (equal cells) and
tools/probe/v11u807repro/cases (residues), written from the construct's
axes before reading the implementer's cases:

| grid | axis |
|---|---|
| S | signed based literals `8'sb`, `8'so`, as operands of `+ - *`, fit and overflow |
| L | literal forms: `'1`, `'0`, underscores, x / z digits, unsized based `'b1`, upper-case base, oct beside hex, mixed widths, exact 2^w - 1, a sub to 0, DEC beside DEC, a cast of a decimal |
| W | widths 1, 31, 32, 33, 40 x 24, 60, 63 (sum past 2^63, product past 2^64, a negative 63-bit difference), 64, 65 |
| P | the other operators alone (`/ % ** - ~ & == && >> <<<`) |
| T | three operands in both groupings, sub / mul / shift / comparison / logical / `!` / `|` / replication / `~` / concatenation / `$unsigned` / `$signed` subtrees as an operand of `+` or `-` |
| C | `int'`, `signed'`, `unsigned'`, `8'(8'b..)`, narrowing and widening size casts, a cast of a fitting sum |
| K | parameter operands: typed with an unsized initializer, untyped, ranged, localparam, localparam from an expression, `int`, package, enum member, a declared type wider and narrower than the literal, signed, typedef cast, cast of a parameter and of a localparam, negative, 63-bit, `byte`, an override with a narrower literal |
| N | signed parameters and enums (signed / unsigned literal x signed / unsigned type, sign bit set / clear, octal, override, package, nested in an operation) |
| Q | the overflowing sum under each operator and call: comparison, `&& \|\| ! & \| ^ ~ -` unary and binary, shifts (both sides), `$bits`, `$clog2`, `$signed`, replication, concatenation at the first / last / middle place, `?:` condition and arm, `inside`, `/ % **`, `* 0`, `& 0`, `===`, unary plus, both sides of an `|` |
| Z | sites: a child instanced twice (one instance overflows, one fits; two widths), program, interface, net declaration assignment, delay, strength, concatenation Lhs, struct member Lhs, function return and argument, range bound, always_ff, an instance in a generate-if, an uninstantiated definition, two assigns in one module, a generate-for of three children with a cast genvar override, a variable declaration assignment, an unsized operand in a child under a generate-for, always_comb |
| I | pass 808's site meeting this one: a parameter whose initializer overflows (or fits) read by a continuous assignment alone, under `+` and `*`; a signed binary localparam read at both sites |

Result on the implementer's binary: 54 cells read further from golden than
the base in default view, all of one cause (below); no exit status other
than 0 anywhere; no reached key above golden's and the base's count
elsewhere.

### The break: a signed parameter or enum operand

The law reads a parameter or enum operand's value from the int64 machine,
which sign-extends a signed declaration, and reads its encoding from
caFoldEnc27 (the initializer literal's constant type). Golden reads the
constant the parameter reduced to:

- `parameter logic signed [7:0] P = 8'so377; assign o = P + 8'o000;` was
  EQUAL on the base; the implementer's binary read -1 as 2^64 - 1, kept the
  operation and turned it CMP_FAIL (N n12, both views). Golden: P is
  UINT:255, 255 + 0 fits, folds.
- A signed enum `A = 8'sb11111111, B = 8'sb00000001`: `A * B` kept (-1 x 1
  is negative); golden folds 255 x 1 (N n17). `byte P = 8'b11111111`,
  `P * 8'b00000001` the same (N n26).
- A parameter whose own initializer is a SIGNED BINARY literal with its
  sign bit set is an INT constant in golden (INT:-1 for a signed type,
  INT:255 for an unsigned or untyped one) and the add folds signed: N n01,
  n05, n06, n08, n10, n11, n19, n22, n23, K k12. The implementer's binary
  kept them (three keys above golden's and the base's count each: operation,
  ref_obj P, constant under the operation). The same bits written in octal
  stay UINT:255 (N n15 keeps); an override with the signed literal keeps
  (N n18, n36 against n35).

### The fix: § ovfParamOperand807v (`R11V807_PARAMOP_OFF`)

In the law's `+ - *` node, for an operand that is a parameter or an enum
value (after implicit conversions):

1. its value is its bits at its size (masked), not slang's sign-extended
   value;
2. a parameter that is not overridden and whose initializer is a signed
   binary literal with its sign bit set is an INT operand: the node does not
   keep;
3. a MODULE parameter's size is its initializer literal's where the literal
   is narrower than the declared type (golden keeps `P + 8'b00000001` with
   `logic [15:0] P = 8'b11111111`, K k10; folds it with
   `16'b0000000011111111`, K k19; `logic [63:0] P = 8'b11111111`, K k20,
   `bit [15:0]`, K k28, `int P = 8'b11111111`, K k29, `int P = 1'b1` plus
   `1'b1`, K k23, keep; an override with a narrower literal, K k22, keeps).
   A `$unit` or package parameter keeps its declared size (golden folds
   `U + 8'b00000001` with `$unit` `logic [15:0] U = 8'b11111111`, K k32,
   and `U + 1'b1` with `$unit` `int U = 1'b1`, K k30; package k33 k34 k36
   fold, residues with an older difference). This is pass 808's clause 11
   ("the parameter operand has its literal's width") at this site, and K k11
   (a declared type narrower than the literal keeps at the declared size)
   bounds it from the other side. The `$unit` boundary was found by the
   first gate: surelog `ParamUnsignedLiteralSignext` (`unit_foo + p_untyped`,
   `$unit` `int unit_foo = 1'b1`) regressed in both modes with rule (3)
   applied to every parameter; with the scope clause the row's bytes are the
   base's in both modes.

An operand that is a binary operation holding a signed parameter or enum
reference makes the node abstain (the base's bytes): its reduce type is not
modelled (N n31 is the residue: golden keeps `(P + 8'o000) + 8'o001` with a
signed octal P). A cast (caCastLeafFold629 reads its operand's sign) and a
concatenation are not touched.

After the fix every N/K break cell gives the base's bytes (n01 n05 n06 n08
n10 n11 n17 n19 n22 n23 n26 k12 n12, and the `$unit` / package cells k27
k30 k32 k33 k34 k35 k36), and k10 k20 k22 k23 k28 n14 n15 n18 n36 convert.

The first gate on the first fix (rule (3) for every parameter, binary md5
61e3766e...) read probe `regressions=0 conversions=7 only-fresh=189`,
surelog `regressions=2` (ParamUnsignedLiteralSignext default and
testflags), uhdm2rtlil `regressions=0 conversions=2`, svtests
`regressions=0`; exit 1. The scope clause of rule (3) is the fix; the gate
below is the second, on the verified binary.

### Clause table (both laws)

§ sizedFoldOverflowKeeps807: the implementer's 20 boundary clauses and 3
abstentions (tools/probe/r11u807repro/CLAUSES) stand; every pair was rerun
on the verified binary (both members STRICT_EQUAL where the implementer put
them under tests/probe). The held-out grid confirms the "any subtree" walk
on every operator the walk enters (Q: comparison, logical, reduction,
unary, shifts both sides, `/ % **`, `* 0`, `& 0`, `^`, `|` with a fitting
other side, concatenation at three places, `<`): golden keeps the whole
right side in each (21 conversions). Where the walk does not enter, golden
keeps too and ours folds (gaps, the base's bytes): a replication (Q q11), a
`?:` condition (Q q15), `$unsigned(...)` (T t19), `unsigned'(...)` (C c03,
also a `$unsigned` call in golden), a typedef cast (K k13). `$bits`,
`$clog2`, `$signed`, `inside`, `===`, unary plus: golden does not keep for
the overflow (or the cell has another, older difference); the law does not
fire; base bytes.

§ ovfParamOperand807v: tools/probe/v11u807repro/CLAUSES (8 boundaries, 1
abstention). The pair k10 / k32 varies the declaration's place (module
port parameter against `$unit`) and the name with it.

Coverage on the held-out grid: golden keeps the operation at the module's
continuous assignment in 97 cells; the verified law keeps it in 83 (79
convert to STRICT_EQUAL, 4 keep with an older typespec difference left:
N n02 n07 n37 n34). The 14 it misses, all the base's bytes: K k05 (a
localparam whose initializer is an expression), K k13, C c03, T t19, Q q11,
Q q15, N n28 and n30 (a top-level subtraction with a parameter operand: an
older fold path installs INT before the law runs), N n31 (the abstention),
Z z17 (a parameter overridden with a cast of a genvar), I i02 i03 i07 i09
(a parameter whose initializer is an operation, read under `+` or `*`).

## 3. Sites

Golden / base / verified: a child instanced twice with one overflowing
instance (Z z01) and with two widths (Z z02) converts per instance; the
uninstantiated definition (Z z15), an instance under a generate-if (Z z14),
two assigns (Z z16), a delay (Z z06), a strength (Z z07), always_comb beside
the assign (Z z20) convert. A program (Z z03), an interface (Z z04, O o39),
a net declaration assignment (Z z05), a concatenation Lhs (Z z08), a struct
member Lhs (Z z09), a function return / argument (Z z10, z11), a range
bound (Z z12), always_ff (Z z13), a variable declaration assignment (Z z18):
the law does not run there; byte-identical to the base. The abstentions of
the implementer (generate scope, parameter initializer, `?:`) give the
base's bytes (O o20 o21 o22 o32).

## 4. Neighbours

Byte comparison of the verified binary against the base, both views, on
2388 probe cells: every case of tests/probe and tools/probe of passes 27,
629, 631, 22, 612, 804, 630, 578, 733, 25, 785 and their verifiers (2083
cells), plus the 466 probe cases whose dut.sv holds a sized binary or
octal literal or a size cast beside `+`, `-` or `*` in an `assign`, `wire`
or `logic` line (grep over tests/probe and tools/probe). 4776 runs: 14
differ, the 7 conversions above in both views. Two cells
(tools/probe/r11u22repro/grid/c11_implicitnet_lhs and
tools/probe/r11u298repro/cases/QT/qt22_implicit, default view) differed on
the first run and are nondeterministic in the base binary itself (two runs
of the base binary differ); not the pass.

Rows: the 15 uhdm2rtlil tests with a top-level dut.sv whose sources match the
same grep, both modes (30 runs): only yosys_issue_6406_sv_casts moves. The
larger rows are read from the gate and the content scan.

## 5. Pass 808 beside this pass

Pass 808's 47 cases (OV, PO) on the verified binary: byte-identical to the
base in both views (its cells read the parameter alone, `assign o = p`,
where this law does not run). This grid on pass 808's rebased binary moves
only the I cells and O o22: the two laws do not meet on one cell of either
grid. Where they read one operand form:

- A signed binary literal's sum directly (`8'sb11111111 + 8'sb00000001`):
  both read its bits, both keep; golden keeps (O o29 here, OV o19 there).
- A parameter whose initializer is a signed binary literal with the sign
  bit set, as an operand (I i04: `localparam a = 2'sb11; localparam p = a +
  2'b01;`): golden folds (INT:4 at the parameter: a is an INT constant).
  Pass 808's binary keeps the operation at p (further from golden than the
  base, default view 39 against 18 dump lines). This pass's rule (2) above
  is the same reading at the continuous assignment.
- A parameter's size: both take the literal's where it is narrower than the
  declared type (808 clause 11, this pass's rule (3)).

The cells the master's check of the pair should hold, at the second
landing: I i01 i02 i03 i04 i05 i06 i07 i08 i09 and N n15 n31.

## 6. The master's y01 and y02

Both STRICT_EQUAL in both views on the verified binary (base CMP_FAIL):
y01 671 / 624 objects, y02 212 / 198. y01 default view holds two keys above
golden's and the base's count, both unreached (`constant ^range` 73
against 65 and 69, `range ^logic_typespec` 40 against 36 and 36), the same
on the implementer's binary; no reached key above.

## 7. Predicted movers (written before the gate)

- probe: conversions 7 (r11u27repro/grid/Pp06_bin_Mp and the six
  r11u629repro/cases/CF cases); only-fresh 200 (the implementer's 56 and
  this directory's 144, all EQUAL); regressions 0.
- surelog: none. uhdm2rtlil: yosys_issue_6406_sv_casts default and
  testflags convert; nothing else. svtests: none.
- Content scan: the same rows and nothing else.

## Surelog bug (LRM-decidable, not filed)

The implementer's o54 record (`8'b1111111x + 8'b00000001` folds to
UINT:128) holds for z digits and for `-` too: golden writes the elaborated
Rhs of `assign o = 8'b0000000z + 8'b00000001;` as `constant UINT:1`
(vpiSize 8, vpiConstType 9; L l04) and of `assign o = 8'b0000000x -
8'b00000001;` as a constant with decompile -1 (L l15). IEEE 1800-2017
11.4.3: an x or z bit in an operand of an arithmetic operator makes the
whole result x.

## 8. Gate (second, on the verified binary; stages probe surelog uhdm2rtlil svtests)

Exit 0.
- probe `regressions=0 conversions=7 changes=0 only-fresh=200
  only-committed=0`: r11u27repro/grid/Pp06_bin_Mp and r11u629repro/cases/CF
  add_wp_o15 add_wp_o7 child_sub sub_nn_o7 sub_nw_o7 sub_ww_o7 NOT_EQUAL ->
  EQUAL; the 200 fresh cases (56 + 144) all EQUAL.
- surelog `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil `regressions=0 conversions=2 changes=0`:
  yosys_issue_6406_sv_casts default and testflags CMP_NOTEQUAL -> CMP_EQUAL.
- svtests `regressions=0 conversions=0 changes=0`.
- As predicted. The downstream stage was not run.

Content scan against the base's control sweep (strict comparator built
against UHDM v2.3): 70848 pairs differ in bytes, 70637 STRICT_EQUAL, content
moved 209 = 200 ONLY_SWEEP (the fresh cases) + 9 NOT_EQUAL (the 7 probe
conversions and the two yosys_issue_6406_sv_casts rows). No open row moved.
Two RAW_STRICT_EQUAL (r11u123canon arms/t07_nested_struct_dag16, sv-tests
generated/tnoc), the known pair. No uhdm2rtlil row's bytes moved while its
verdict stayed not equal.

## Switch-off identity

On 296 cells (this grid, the implementer's cases and residues, y01, y02,
the 7 conversions, the CF directory) x 2 views, verified binary: `R11U807_OFF=1` and
`R11U807_OVFKEEP_OFF=1` give the base's bytes (592 of 592);
`R11V807_PARAMOP_OFF=1` and `R11V807_OFF=1` give the implementer's binary's
bytes (592 of 592).

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 808, 809 and 810
landed (the merged source holds exactly the verifier's change; every
other file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: that head's build, which holds pass 808's law for a
parameter initializer.

- The pass's own 251 single-file cells (the 200 gate cases of both
  directories and 51 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 200 gate cases
  STRICT_EQUAL in every view (103 own cells from not equal). Two gate
  cases show more differing dump lines than the base in one view (Z z02,
  K k31): as line multisets each dump equals golden's. No cell is further
  from golden than the base.
- The two overflow laws together (item 6 above): the I cells, N n15 and
  N n31 on the landing binary. I i08 and N n15 reach STRICT_EQUAL, the
  others keep the base's bytes. I i04 (`localparam a = 2'sb11; localparam
  p = a + 2'b01;`) reads 18 differing dump lines on the base and on the
  landing binary: the keep the verifier measured on pass 808's delivered
  binary is not in the landed pass (its verifier's signed-parameter fix).
- 158 held-out cells of earlier landings and of this one, parse and
  elaborated view: 156 keep the base's bytes. `landing/z01` (casts,
  concatenated sums, a product of a sum, a sum beside a net, in a child
  with two instances) and `landing/z02` (a typed localparam operand, a
  net declaration, octal and hex operands, a procedural assignment) read
  STRICT_EQUAL in both views. Two older held-out cells have no golden in
  the elaborated view (Surelog v2.3 dies of a segmentation fault on
  them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost. Four cells with signed binary operands (O o29, S s02,
  s03, s08, all STRICT_EQUAL) hold two `int_typespec` without a parent
  where golden parents the same two at a ref_typespec (golden 2 and 2,
  ours 4 without parent), as the verifier names above.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=7 changes=0 only-fresh=200 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: yosys_issue_6406_sv_casts in both modes, r11u27repro
Pp06_bin_Mp and the six r11u629repro CF cases the verifier names. The
200 fresh probe cases read EQUAL.

Content scan against the head's control sweep: content moved in 209
pairs: the 200 fresh cases, the 7 converted probe cases and
yosys_issue_6406_sv_casts in both modes. No other row moved.
