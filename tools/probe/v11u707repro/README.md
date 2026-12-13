# Pass 707, verifier (v11u707repro)

Base 3a027a8e6 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch was verified in place on the same base.

## Verdict

- **§ patConcatOneBitOpFold707** (`R11U707_ONEBITCAT_OFF`): **ACCEPT-WITH-FIX**.
  As delivered, the law broke 46 of the verifier's 159 cells (default and
  elaborated mode alike), by the implementer's binary against golden and
  base at the member:
  - In 26 cells Surelog's evaluator contradicts IEEE 1800-2017, and the law
    wrote the LRM's bit where golden writes the other bit (WRONGBIT).
  - In 9 cells golden keeps the operation and the law folded it
    (FOLDKEEP): an X leaf under `&&` or `||`, or an operand over 64 bits.
  - In 11 cells the concat holds an X or Z, and the member was dropped from
    the pattern: an operand that golden has, missing (DROPPED). The law
    cleared RULE 4's operation, and the fold below it does not take an
    unknown value.

  The cells, with the classification of each, are in `rb_class` below.

  The fix is § oneBitFoldValueSafe707v (`R11V707_VALUESAFE_OFF`), described below.
- **§ patConcatOwnWidthBits707** (`R11U707_CATOWNBITS_OFF`): **ACCEPT**.
  Both directions and the edges hold. Measured: 9 bits into 2, 1 into 8,
  66 and 68 into 72, 72 into 72, a signed member, an int member, a nested
  concat and a replication element inside a concat. Two residues are named.
- The converting row, ParamSubstituteComplex (Surelog suite), is
  STRICT_EQUAL in both modes on the verified binary: 741 objects in the
  default mode, 651 in the elaborated mode.

## Fix: § oneBitFoldValueSafe707v (`R11V707_VALUESAFE_OFF`, also `R11V707_OFF`)

The fold now writes golden's value only where Surelog's 64-bit
evaluator (UHDM `ExprEval::reduceExpr` and `reduceCompOp`) agrees with
the LRM. Everywhere else the law abstains, and RULE 4's operation stays,
byte for byte as in the base. The law abstains when any of these holds:

1. Any leaf has an X or Z bit, or the concat's value does. Golden keeps
   `1'bx && A` but folds `^4'b1x01`, `4'b1010 != 4'b1x10` and a bare
   `1'bx` element to known bits, where the LRM reads x.
2. Any node or leaf is wider than 64 bits. Golden keeps the operation for
   `|W65`, `!W65` and `W65 && B`, and `Q65 > 65'h1` reads 0.
3. A comparison operand is signed and negative, or is 64 bits wide with
   bit 63 set. reduceCompOp compares int64 values.
4. The operand of `^` or `~^` is signed and negative. The 64-bit loop
   reads the sign extension.
5. The operand of `|` is wider than 32 bits, or the operand of `~&` is
   not exactly 32 bits. vpiUnaryOrOp and vpiUnaryNandOp loop over bits
   0..31 only.

Effect of the fix:

- With the fix off, the binary writes the implementer's bytes on all 207 cells
  in both modes.
- The implementer's 44 cases are byte-identical with and without the fix.

### Cells where golden's bit contradicts the LRM

These are Surelog value bugs. The law abstains on each; it neither
reproduces golden's bit nor writes the LRM's. The decision on such rows is
the user's.

| cell | expression | golden | LRM |
|---|---|---|---|
| v/v05_redxor_x, w/x04_redxor_x | `^4'b1x01` | 1 | x |
| v/v06_x_eq | `1'bx == 1'b1` | 0 | x |
| v/v33_neq_x, w/x06_eq_x | `4'b1010 != 4'b1x10` | 1 | x |
| q/q09_x_leaf_outside | `{A && B, 1'bx, ...}` | BIN 0X011 | (x in the value) |
| v/v14_neg_lt_bit | `-1 < 1'b1` | 1 | 0 (also the implementer's unary-minus abstention) |
| v/v16_seq_sext, w/s06_slit_neg_eq | `3'sb111 == 4'sb1111` | 0 | 1 |
| v/v23_wide_gt | `W2 > 72'h1` (bit 68) | 0 | 1 |
| w/y06_gt_65 | `Q65 > 65'h1` | 0 | 1 |
| v/v28_int_gt_uns32 | `I > 32'hFFFF_FFFE`, I = -1 | 0 | 1 |
| v/v30_sn_ge_bit0, w/s04 | `SN >= 1'b0`, SN = -8 | 0 | 1 |
| v/v39_sb_lt_ubit | `SB < 1'b1`, SB = 1'sb1 | 1 | 0 |
| v/v40_int_eq_ffff, w/s09 | `I == 32'hFFFFFFFF` | 0 | 1 |
| v/v41_sn_eq_uns, w/s02 | `SN == 4'b1000` | 0 | 1 |
| v/v48_neg_int_lt_uns | `SI < 1'b1`, SI = -5 | 1 | 0 |
| r/c_gt_w64_msb | `R > 64'h1`, R = 64'h8000... | 0 | 1 |
| r/r_or_w33_b32 and w40_b36, w63_b62, w64_b32, w64_b60, w64_b63, lit33_b32, lit64_b60; w/y01_redor_64; v/v21 (72 bits, golden keeps) | `\|R` with only bits at 32 or above set | 0 | 1 |
| q/q01_nand_w4_ones | `~&4'b1111` | 1 | 0 |
| q/q05_xor_s3_neg | `^R`, R = 3'sb111 | 0 | 1 |
| q/q07_xnor_s3_neg | `~^R`, R = 3'sb111 | 1 | 0 |

### Abstentions where golden is right (residues)

| shape | cells |
|---|---|
| both comparison operands signed, one negative | v13, v15, v29, v39b, v43, w/s11 |
| a signed negative literal | v17 |
| 64-bit with bit 63 set on both sides, or under `==` | q12, c_eq_w64_msb |
| an equality over 65 or 72 bits | v19, v20, v45, y07 |
| `\|` over 64 bits with a low bit set | r_or_w64_b0, r_or_w64_b31 |
| `~&` not at 32 bits on an operand that is not all ones | q02, q04, q13, v31 |

### Abstentions of the implementer's law that stay

| shape | cells | golden |
|---|---|---|
| a unary-minus leaf | v14, v27, v38, v42, v44 | folds |
| `$bits(T) > 4` | p/p06 | folds |
| a part-select, `~A`, `A + B`, `?:`, `===` | the implementer's a11 a12 a15 a16 a20 | |

## Grid

All cells are in `tools/probe/v11u707repro/cases` (residues) or
`tests/probe/v11u707repro/cases` (equal). Every cell is legal for both tools
in both modes: slang's log has no `error`, and Surelog's log has no `SNT:` or
`ERR:`. The generators are in `bin/`.

| group | axis | cells | STRICT_EQUAL on the verified binary (d / e) |
|---|---|---|---|
| v | the value: X/Z operands, wide operands under `!` `&&`, signed against unsigned, mixed widths, over 64 bits, nested three deep | 48 | 13 / 13 |
| w | pairs for the fix (x, y, s), the width law's edges (w01-w17) | 43 | 22 / 22 |
| q | `~&` widths, signed reductions, an X leaf beside the operator, bit 63 on both sides | 13 | 4 / 4 |
| r | `\|` `^` `~\|` `&` by width (8..64) and set bit; relational and logical at 32, 33, 64 bits | 31 | 19 / 19 |
| p | placement: override through two levels, a generate-for genvar actual, a generate-if instance, a generate localparam, a function-call localparam, `$bits(T)`, a header parameter, a package parameter, an interface localparam, an unpacked array, a nested struct, a parameter computed from an expression | 13 | 3 / 3 |
| b | the member before the concat: `'0`, sized, 64 and 72 bits | 11 | 8 / 8 |
| k | the master's four cells | 4 | 1 / 1 (k01) |

What every cell has in common, and the cell that flips it:

| common to all cells | flipped by |
|---|---|
| Struct parameter in a module | p07 (header parameter), p08 (package), p09 (interface), p03/p04 (generate) |
| One instance | p01, p02, p15 |
| Member type a logic vector | w10/w11 (signed), w17 (int) |
| Concat first in the member list | b-group, k04 |
| Leaves are local parameters | p08 (imported package parameter), implementer t05 (qualified) |

Coverage, counted where golden folds a one-bit-operator concat (groups v, q,
r and w x/y/s, default mode):

- Golden folds in 104 cells, and the law reproduces golden's constant in 48.
- Of the 56 it leaves, 33 are LRM contradictions (abstained on purpose) and
  23 are abstentions where golden is right (above; 5 of them are the
  implementer's unary-minus abstention).
- Of the cells where golden is right, the law therefore covers 48 of 71.

The implementer's binary on the same cells (`rb_class`, default mode,
159 verifier cells):

| class | cells |
|---|---|
| equal to golden at the member | 105 |
| base kept | 8 |
| WRONGBIT | 26: q01 q05 q07, r/c_gt_w64_msb, r/r_or w33_b32 w40_b36 w63_b62 w64_b32 w64_b60 w64_b63 lit33_b32 lit64_b60, v16 v23 v28 v30 v39 v40 v41 v48, w/s02 s04 s06 s09, w/y01 y06 |
| FOLDKEEP | 9: v02 v03 v21 v22 v46, w/x02 y02 y04 y08 |
| DROPPED | 11: v01 v04 v05 v06 v32 v33 v47, w/x03 x04 x06, q09 |

The verified binary has none of the last three classes.
- In the 14 cells where golden keeps the operation, ours keeps it too.

Per-instance values are right through two override levels (p01: u1 10011,
u2 00011, m1.c 11011) and through a genvar actual (p02: g[0] 00011,
g[1] 11011, g[2] 01011). In both cells golden, ours and the LRM read the
same.

### Object identity

`lcobjects` was run on all 207 cells in both modes: the implementer's 44, the
master's 4 and the verifier's 159. It reports no FLAG, no idnew key, no new
unreached object, and no cell further from golden than the base. Every cell
that changed and is not equal is nearer to golden by the diff count. The
master's cells match the master's numbers:

| cell | golden's objects missing (base → patched) | objects beyond golden (base → patched) | verdict |
|---|---|---|---|
| k01 | 90 → 78 | 63 → 3 | STRICT_EQUAL, both modes |
| k02 | 210 → 206 | 75 → 61 | |
| k03 | 246 → 242 | 98 → 80 | |
| k04 | 78 → 74 | 40 → 20 | |

ParamSubstituteComplex (default mode): golden / base / verified have
570 / 521 / 513 objects. Missing objects go from 72 to 70 and objects beyond
golden from 23 to 13, with no idnew key.

- The 70 objects golden has and ours lacks: 34 range constants, 18
  logic_typespec under a ref_typespec, 17 ranges under a logic_typespec, and
  1 bit_typespec.
- The 13 ours has beyond golden: 12 `fmt_logic_t` logic_typespec under the
  typespec_members IntFmtMask and FpFmtMask, and 1 ref_typespec.

Every one of the 83 is also missing, or also beyond golden, in the base. None
is a reference, a value or a name the pass writes. The elaborated mode is
the same: 72 → 70 missing, 23 → 13 beyond.

## Width law: edges (golden / base / verified)

| cell | member | golden | base | verified |
|---|---|---|---|---|
| w/w01 9 into 2 | 2 | BIN 010100101 size 2 | operation | same as golden |
| w/w13 refs and literals 9 into 2 | 2 | BIN 110100101 size 2 | BIN 01 | same as golden |
| w/w02, w14 1 into 8 | 8 | BIN 1 size 8 | operation / BIN 00000001 | same as golden |
| w/w03 72 into 72, w04 66 into 72 | 72 | 72 and 66 bits, size 72 | operation | same as golden |
| w/w05 literals 68 into 72 | 72 | 68 bits | 72 bits | same as golden |
| k04 `wide` | 72 | 72 bits | operation | same as golden |
| w/w10, w11 signed member | 5 | 0111 / 01110 | operation | same as golden |
| w/w17 int member | 32 | BIN 0101 size 32 | operation | same as golden |

Residues of the width law:

- b/b12, b13, b14 (and k04's C2): a member after a member wider than 64 bits
  keeps the concat's own width as vpiSize in golden (size 2). Both base and
  verified write the member width. Golden's walk stops at a member it cannot
  reduce, and the flatten's bail model (`nestBailK`) counts only
  pattern-valued members. With a 64-bit member before it, golden writes the
  member width (b11). A `'0` member does not change this (b02 against b01).
- w/w12: a replication `{2{2'b10}}` keeps its own bits in golden (BIN 1010,
  decompile 1010). The replication path re-encodes at the member width, as
  in the base; this pass does not touch it.

Pre-existing, outside the laws: w/w09 is a nested concat holding a bitwise
`&`. Golden keeps the operation; base and verified both fold it.

## Where the flatten is not reached (item 3)

| cell | golden | base | verified |
|---|---|---|---|
| p/p03 (generate-for localparam), p04 (generate-if localparam) | folds | operation | operation, unchanged |
| p/p09 (interface localparam) | folds | operation | folds: STRICT_EQUAL |
| p/p07 (header parameter, package type) | folds | operation | folds at P; the cell is still CMP_FAIL elsewhere |
| p/p08 (package parameter: the package's own listing) | folds at the concat width | operation | the module's P folds; the package listing is unchanged (the implementer's t04) |
| p/p12 (unpacked array of structs), p13 (nested struct member) | folds | operation | unchanged (bytes identical to the base) |

k02, k03 and k04 stay CMP_FAIL in both modes, on the structural shapes
the implementer already named as residues:

- k02: a nested struct member, a positional pattern, and a package header
  parameter.
- k03: an interface localparam with overrides, an unpacked array, and a
  generate loop.
- k04: part-select and `?:` elements (golden folds them), and the C2 size
  after the 72-bit member.

## Switch-off identity

| switch | cells, both modes | against the base binary |
|---|---|---|
| `R11U707_OFF` | 207/207 | byte-identical |
| `R11U707_ONEBITCAT_OFF` | 193/207 | identical; the 14 that differ are concats of references and literals only, where only the width law acts |
| `R11U707_CATOWNBITS_OFF` | 110/207 | identical; every cell that differs holds a folded one-bit operator, so the fold law acts there |

`R11V707_VALUESAFE_OFF` and `R11V707_OFF` reproduce the implementer's binary
on 207/207 cells.

Rows are checked by base against `R11U707_OFF` on the rows the content scan
lists (below).

RULE 4 (r9psc) has no probe case of its own. Its evidence rows,
ParamSubstituteComplex and the Ariane rows that hold `fpu_wrap.sv`, are
read in the content scan.

Suite rows whose sources hold a concat with a one-bit operator inside a
parameter's assignment pattern (grep through the fence): 4 Surelog rows and
1 uhdm2rtlil row.

- Surelog: ParamSubstituteComplex, ArianeElab, ArianeElab2 and Ariane2024
  (`fpu_wrap.sv`).
- uhdm2rtlil: cva6_equiv's sources, which are not a sweep row.
- sv-tests: none.

Only ParamSubstituteComplex has a database. The Ariane rows are
SLANG_REJECT, SURELOG_FAIL or NO_DATABASE in the baseline. On
ParamSubstituteComplex, in both modes:

- `R11U707_OFF` and `R11U707_ONEBITCAT_OFF` are byte-identical to the base.
- `R11U707_CATOWNBITS_OFF` differs from the base, because the fold law acts
  there alone.
- `R11V707_OFF` is byte-identical to the implementer's binary.
- The verified binary is byte-identical to the implementer's on this row.

## Prediction of the movers (written before the gate)

- probe: only-fresh 93 (the implementer's 31, the verifier's 62), no
  regression, no change.
- surelog: CONVERSION ParamSubstituteComplex in default and testflags, and
  nothing else.
- uhdm2rtlil: no mover.
- svtests: no mover.

## Gate and content scan

The gate ran on the frozen verified binary over the stages probe, surelog,
uhdm2rtlil and svtests. Exit status 0.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=93 only-committed=0` (all 93 EQUAL and strictly equal) |
| surelog | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`: CONVERSION ParamSubstituteComplex default and testflags (CMP_NOTEQUAL -> CMP_EQUAL; STRICT_EQUAL both) |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The movers are exactly the prediction. The downstream stage was not run;
it runs in the master's landing gate.

Content scan against control/3a027a8e6 found 296 pairs that moved:

- 93 ONLY_SWEEP: the fresh cases.
- 2 for ParamSubstituteComplex: the conversion.
- 201 others:
  - 7 UVM Surelog rows: SimpleUVM, MiniAmiq and SeqDriver in both modes,
    Scoreboard in the default mode.
  - ApbSlave, both modes (STRICT_NOTEQUAL, a column).
  - 18 ibex and prim_lfsr_perm uhdm2rtlil rows, both modes.
  - 156 sv-tests rows (UVM and testbench).

Each of those 201 is a row whose database embeds the checkout path. All 45
suite rows, and every fifth sv-tests row (32), were rerun with the base
binary in this worktree from the row's own command line. Each was compared
with the gate's database under `uhdm-strictcmp --canon-fullname 2`.

**All 77 read STRICT_EQUAL. The pass moved no open row.**

The uhdm2rtlil rows whose bytes moved while their verdict stayed not equal:
none beyond the path rows above.

## Slips

- **Two directory listings were printed without the fence.** One was the
  base of the control sweep, which held only its stage names and baseline
  csvs. The other was the control sweep's surelog/default directory, and it
  printed every row name, the 4 fenced names among them. Nothing was opened,
  copied or run from either listing; every later listing went through
  `scripts/fence.py`.
- The campaign's `lcobjects.sh` reads `idnew.py` from the main checkout.
  The object counts were taken with a copy that reads this worktree's
  `tools/probe/v11u608repro/bin/idnew.py`.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 705 (it
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the six
cases of the three clause pairs, default and `-elabuhdm`: every run
exits 0, no cell is further from golden than the base by
order-free distance, none holds fewer of golden's objects or more
objects beyond golden, no key stands above golden's and the base's
count and the object lists flag nothing. Distance of the dumps to
golden (base to patched; golden's objects missing; objects beyond
golden), default mode (the elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| k01 a localparam pattern whose members are concatenations of one-bit operators, narrower, equal and wider than the member; three instances with overridden operands | 771 to 603 (90 to 78; 63 to 3) | CMP_FAIL to STRICT_EQUAL |
| k02 header parameters: a nested struct, a positional pattern, package operands, nested concatenations and replications | 1653 to 1641 (210 to 206; 75 to 61) | CMP_FAIL |
| k03 an interface localparam, override actuals that are patterns, an unpacked array of structs, a generate-for localparam | 1657 to 1641 (246 to 242; 98 to 80) | CMP_FAIL |
| k04 a 72-bit member, bitwise and conditional elements beside one-bit operators, part-select operands | 590 to 556 (78 to 74; 40 to 20) | CMP_FAIL |

k02 to k04 stay not equal on the structural residues the pass
names (the generate localparam, the package's own listing, the
nested member, the unpacked array). The clause pairs read as the
laws state; the second case of the value-safety pair is a cell
where golden's bit contradicts the LRM and the law abstains.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog ParamSubstituteComplex converts (default
and testflags); 93 new probe cases, all EQUAL; uhdm2rtlil, the
downstream stage and sv-tests: no mover. Content scan against the
sweep of the previous head: that row only; every other database
is identical.
