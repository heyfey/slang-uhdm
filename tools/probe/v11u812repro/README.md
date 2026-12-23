# Pass 812 (verifier): genLpOvfKeeps812, genLpConcatBitLeaf812, genLpBitSelLeaf812

Base: d7ae38a30c (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes to 809 landed).  The implementer's patch was moved onto this base
by `git apply -3`.  Direction in every diff: LHS, `<`, golden = Surelog;
RHS, `>` = ours.  Cells are judged by uhdm-cmp, the strict comparator and
the object keys (type, name, parent type, parent name) of golden, base
and patched, in the default and the elaborated view, gc on.

## Verdict

| Law | Verdict | What changed |
|---|---|---|
| § genLpOvfKeeps812 | ACCEPT-WITH-FIX | § genLpKeptReaders812v: abstain unless every reader is one golden and the law agree on; § genLpKeptLitText812v: a literal operand's decompile and value from its tokens |
| § genLpConcatBitLeaf812 | ACCEPT-WITH-FIX | § genLpCatInnerDescDims812v: an inner walked dimension must be `[n-1:0]`; the CATBIT switch no longer turns the bit-select law off |
| § genLpBitSelLeaf812 | ACCEPT | ascending and offset ranges measured (abstentions kept, texts corrected) |

Switches of the fixes (each a `fixOn(812, ...)`, off with `R11V812_OFF`):
`R11V812_READERS_OFF`, `R11V812_LITTEXT_OFF`, `R11V812_CATDESC_OFF`.

## 1. Reproduction (rebased.bin = the implementer's patch on this base)

- The 54 case directories of the pass, both views: 31 STRICT_EQUAL under
  tests/probe/r11u812repro (23 converted: G g01 g03 g04 g05 g07 g08 g12
  g13 g16 g17 g23 g26 g27 g28 g31 g32 g33, C c02 c07 c10 c14 c15 c16; 8
  equal on the base too: G g02 g03f g04f g06 g16f g17f g26f, C c13 — the
  implementer's report says 24 and 7), residues as named.  Exit status 0
  everywhere.
- Target OverriddenTableSelect, the gate's command lines against the
  cached goldens: base CMP_FAIL both modes; rebased STRICT_EQUAL 2107
  (default) and 2017 (testflags) objects.
- `R11U812_OFF=1`: the base's bytes on 110 cells (54 cases and the target,
  two views).  `R11U812_GENKEEP_OFF=1`: the base's bytes on the same 110
  cells (the leaf laws act only through the kept operation).  Alone,
  `R11U812_CATBIT_OFF` gives the target the base's bytes, `R11U812_BITSEL_OFF`
  leaves the target equal (it uses no one-index select).  Found: in the
  delivered code `R11U812_CATBIT_OFF` also turned § genLpBitSelLeaf812 off
  (G g05 read the base's bytes): fixed, the CATBIT switch is read for the
  multi-index walk only.
- Passes 808 and v808 (369 case directories, 738 cells): with
  `R11U812_OFF=1` and with `R11U812_GENKEEP_OFF=1` the base's bytes on
  all; switches on, 3 move (r11u808 OV o23_gen, v11u808 OVS st_gen_for_lp,
  st_gen_lp: all to STRICT_EQUAL).

## 2. Attack grid (held-out, 106 cells, cases/K, B, C here and under tests/probe/v11u812repro)

Axes varied: scope (module body k01, interface k02, program k03, unnamed
block k04, generate-if inside a for k05, case-generate k06, nested named
block k39, nested for k40, instance in a generate block g27); declared form
(`[1:0]` k07, `logic` k08, `signed` k09, `parameter` keyword k10, `int`
g21); literal text (underscores k11 k57, upper-case base k12, blanks k46,
fewer digits than the size k45, x digit k17, unsized k21, hex k26, signed
k25, octal product k18); operators and shapes (parentheses k13 k14, right
nesting k15, four operands k16, `+` then `-` k19, a fitting `-` inner k20,
conditional root k22, cast k23, concatenation operand k24, mixed sizes
k56); iterations and instances (k37b overflow at i=1 only, k38 two
overrides, B b20 three instances); readers (whole k35, two kept k34, none
k33, parentheses k43, hierarchical in the module k29 and from the parent
k51, always_comb k30, select k32, select under `+` k59, concatenation k54
k60, conditional k55, `p + r` k42, port actual k31, net initializer k36,
variable initializer k36b, generate-if k27 k27b, loop bound k28, nested
block k49); bit-select leaf (`[2:0]` b01, `[0:2]` b02, `[3:1]` b03, `[1:3]`
b22, unranged b04, `int` b05, hex value b06, value on another line b07,
override b08, two levels with the actual on another line b09, index a
parameter b10, `2-i` b11, module scope b13, value a concatenation of
parameters b15, a replication b16, a package constant b17, decimal b18,
unsized b19, `logic [7:0]` with computed indices b21); concatenation leaf
(bits differing per index cc01, ascending outer cc02, ascending middle
cc03 and its descending twin cc03d, ascending bit dimension cc04, offset
outer cc18, offset middle cc17, both cc05, 2-D cc06 cc07 cc08 cc09 cc10
cc11 cc12 cc13 cc14 cc15 cc16).

What every cell shares: one source file, `--nobuiltin`, outputs connected,
the module named `top`.  Names, instance counts, defaults against
overrides, line layout and index forms are varied above.

### Breaks found on rebased.bin (and fixed)

| Cell | rebased | Cause | Fix |
|---|---|---|---|
| K k55 `q[i] = (i == 1) ? p : 0` | 2 golden constants lost (base had them): the CA keeps a conditional golden folds | the localparam lost its value and the CA builder no longer folds its reader | § genLpKeptReaders812v |
| G g15 `p + 1`, K k42 `p + r`, k59 `p[0] + 1` | localparam without value, reader a folded constant (golden: ref_obj in the operation) | same | § genLpKeptReaders812v |
| G g19 range, K k31 port actual, k36b var init, k28 loop bound | localparam without value, reader the base's constant (golden: the kept operation, a ref_obj, no iteration) | same | § genLpKeptReaders812v |
| K k11 `2'b1_1`, k46 `2 'b 11`, k57 `8'b1111_0000`, k12 `1'B1` | decompile the source text (and `BIN: 11` with a blank) where golden writes `2'b11`, `8'b11110000`, `1'b1` | the literal's raw text | § genLpKeptLitText812v |
| C cc03 `[1:0][0:2][2:0]`, cc17 `[1:0][3:1][2:0]`, cc05 | the kept and folded iterations swapped (gn 333 against gp 295): golden takes operand n-1-index in an inner dimension whatever its range | the walk used the declared range in every dimension | § genLpCatInnerDescDims812v |

On verified.bin: 0 keys above both golden and the base that the pass
writes (3 cells count one: K k54, k60, B b16; it is the base's parent on a
definition-view constant golden writes without one, present in the base
too), 0 keys moved away from golden, exit status 0 on every cell of our
binary, uhdm-dump and both comparators.

### Coverage

The laws fire (default view, bytes differ from the base) on 82 cells of
the implementer's and my grids on verified.bin; 70 of them are STRICT_EQUAL
in both views, the other 12 equal golden at the law's objects and differ
in older objects (K k02 k05 k10 k12 k27 k27b k36 k39, B b04 b15 b17, C
c06).  11 cells where rebased.bin fired now abstain with the base's bytes:
G g15 g19, K k28 k31 k36b k42 k55 k59 (readers), C cc03 cc05 cc17 (inner
dimensions).

### What golden shows that the laws leave (residues, base bytes)

- A generate-if or a loop bound that reads a kept localparam: golden
  elaborates the ELSE branch whatever the value (K k27 value 0, k27b value
  1: ours the then branch; y02 `sum_lp == 0`: golden nz everywhere) and
  unrolls no iteration of a loop bounded by it (k28).  slang's selection,
  not the law's; the law writes the localparam toward golden there (k27,
  k27b) and abstains for the loop bound.
- A 2-D select of a parameter whose value is a folded constant: golden
  keeps the var_selects and the operation (C cc06 to cc16, y01 s_lp t_lp,
  y02 sum_lp): the implementer's separate cause, not taken.
- Bit selects: `[0:N]` golden reduces with the LRM's bit (B b02); `[1:3]`
  and `[3:1]` golden reads another bit (b22 folds every iteration, b03
  keeps `m[2]` of `3'b100`); `int` golden reduces (b05).  The law abstains
  in all four.
- Typed and ranged localparams k07 k08 k09 g21, a signed or x literal k25
  k17, a cast k23, a concatenation operand k24, a conditional root k22:
  base bytes.
- K k05, k10, k27, k39, k02: the law's objects equal golden's; what is left
  is older (a size 64 constant of another branch, `vpiLocalParam` of a
  `parameter`, the definition view's named block).

## 3. Neighbours (item 5)

Searched by tokens: every `.sv` under tests/probe and tools/probe whose
`localparam` or `parameter` inside a `begin ... end` outside procedural
code has `+`, `-` or `*` in its initializer (801 directories), plus the
directories of passes 808, 726, 411 and their verifiers whole (572); 1297
after removing duplicates, this pass's own and the two Surelog runaways of
v11u727 K.  Base against verified.bin, both views: 9 move, the
implementer's 9.

| Cell | base | verified | per object |
|---|---|---|---|
| tests/probe r11u726 C c01 | CMP_FAIL | STRICT_EQUAL | dist 27 to 0 |
| r11u726 E e04 | CMP_FAIL | STRICT_EQUAL | 24 to 0 |
| r11u411 GS gs04 | CMP_FAIL | STRICT_EQUAL | 9 to 0 |
| r11u808 OV o23_gen | CMP_FAIL | STRICT_EQUAL | 27 to 0 |
| v11u808 OVS st_gen_for_lp, st_gen_lp | CMP_FAIL | STRICT_EQUAL | 27, 11 to 0 |
| v11u726 S s01 | CMP_FAIL | CMP_FAIL | 178 to 160, 0 keys away |
| v11u726 M d02 and landing d02 (one source) | CMP_FAIL | CMP_FAIL | `u0.g[0]`, `u0.g[1]` `sum_lp` param_assigns equal golden's; `u1` the base's; 4 aggregate keys read lower (the 2 int and ref typespecs and constants golden has on OTHER parameters) |

One more cell differs in no byte: v11u623 E e50_sub_neg ends with status 3
in both binaries (slang rejects it).

## 4. Master's held-out cells

y01 and y02: base, rebased and verified write the same bytes in both
views (0 keys above golden and base).  Golden keeps every block
localparam's operation there with 2-D var_selects (the folded-constant
cause above) and elaborates the else branch of `if (sum_lp == 0)`: no
clause of this pass applies; residue of the 2-D cause.

## 5. Rows

Corpus sources searched by the same tokens (a sized binary or octal
literal or a `[` select in the initializer): Surelog OverriddenTableSelect,
ParamArraySelect, StructPatternCompare; uhdm2rtlil cva6_equiv,
pavona_tlul_equiv, pavona_kmac_equiv, struct_param_compare_genif,
param_default_pattern_packed_words, genscope_packed3d_indexed_partsel,
StructParameterInGenScope.  Read from the gate and the content scan.

## Prediction (written before the gate)

- surelog: OverriddenTableSelect default and testflags CONVERSION; no other
  row moves.
- probe: tests/probe/r11u726repro/cases/C/c01 CONVERSION; only-fresh = 31
  (r11u812repro) + 51 (v11u812repro) = 82, all EQUAL; no regression.
- uhdm2rtlil, svtests: no mover.
- Content scan: the 82 fresh cases, c01 and the target's two rows; no
  other row.

## Gate (verified.bin; stages probe surelog uhdm2rtlil svtests; exit 0)

- probe: `regressions=0 conversions=1 changes=0 only-fresh=82
  only-committed=0` (CONVERSION r11u726repro/cases/C/c01 NOT_EQUAL ->
  EQUAL; the 82 fresh cases EQUAL).
- surelog: `regressions=0 conversions=2 changes=0` (OverriddenTableSelect
  default and testflags CMP_NOTEQUAL -> CMP_EQUAL).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0` (TIMEOUT 1:
  uvm_tb_build_ss_tb, TIMEOUT in the baseline and the control too).

As predicted.

## Content scan (against the control sweep of the base, strict comparator of UHDM v2.3)

Pairs with different bytes 71064; STRICT_EQUAL 70977; RAW_STRICT_EQUAL 2
(the probe canon arm t07 and sv-tests tnoc, as in every scan); content
moved 85 = 82 ONLY_SWEEP (the fresh cases of r11u812repro and
v11u812repro) + 3 NOT_EQUAL: probe r11u726repro C c01 and
OverriddenTableSelect default and testflags, the gate's conversions.  No
other row moved: ParamArraySelect, StructPatternCompare and the uhdm2rtlil
rows the source search named (section 5) hold the base's content, and no
uhdm2rtlil row moved its bytes while staying not equal.

## Slips

- One edit of src/ModuleEmit.cpp (three exact replacements of the reader
  scan, after the first build failed on `SyntaxKind::SeparatedList`) was
  made by a short Python replacement instead of the Edit tool.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 807 landed (the merged
sources hold exactly the verifier's change; every other file equal to the
verifier's tree); the tree's build is the landing binary. Base binary:
that head's build.

- The pass's own 151 single-file cells (the 82 gate cases of both
  directories and 69 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 82 gate cases
  STRICT_EQUAL in every view (69 own cells from not equal). 81 cells move,
  every one nearer to golden by differing dump lines and as line
  multisets. No cell is further from golden than the base.
- 160 held-out cells of earlier landings and of this one, parse and
  elaborated view: every one keeps the base's bytes. `landing/z01`
  (generate-for and generate-if localparams over bit and part selects of
  two parameters, in three instances) and `landing/z02` (a nested
  generate-for with a sum of two bits, read by a generate-if, through a
  wrapper and directly) are not equal before and after: golden keeps the
  2-D selects of a parameter whose value is a folded constant, and takes
  the else branch of a generate-if on a kept localparam (the residues
  named above); the law's reader abstention leaves both at the base's
  bytes. Two older held-out cells have no golden in the elaborated view
  (Surelog v2.3 dies of a segmentation fault on them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost and no key above golden's and the base's count, in the
  own cells and in the held-out cells.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=82 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: OverriddenTableSelect in both modes and r11u726repro
C c01. The 82 fresh probe cases read EQUAL.

Content scan against the head's control sweep: content moved in 85
pairs: the 82 fresh cases, the converted probe case and
OverriddenTableSelect in both modes. No other row moved.
