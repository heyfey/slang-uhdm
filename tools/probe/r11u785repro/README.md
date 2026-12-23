# Pass 785 (r11u785repro): a folded ternary arm keeps its own reduce encoding

Implementer pass on the census heads of r11u776 (tools/probe/r11u776repro/census.tsv) where golden mints a constant:
head 5 (a constant's parent), head 2 (its decompile), head 9 (its size) and head 14 (its UINT). Direction everywhere:
LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the pushed head dff4473fb5 (passes 769, 771 to 781), base
binary = the landing build of that head. No independent verifier has run yet; the campaign's verifier follows.

## Step 0: the cases still open, by shape (base binary, both views)

The census was redone on the control sweep of the base: 101 of its cases are still NOT_EQUAL. Each is CMP_FAIL in
both views (`-parse` and `-elabuhdm`).

| head | open | shapes |
|---|---|---|
| 14 UINT | 11 | U1 (9): a constant-conditioned ternary whose taken arm folds to an UNSIGNED reduce (`$clog2`, `$bits`, `$size`, `^`, `inside`, `N + 3`). Golden writes UINT; ours wrote the v1.87 INT re-mint. Singles: v11u471 vi05 (`LB ^ LC`, no ternary), v11u232 lx02 |
| 5 parent | 14 | 5b (3: c07, c09, w15): a parameter or enum reference arm. 5c (4: c26, x04, x05, h06): a replication arm. 5d (3: r11u151struct h01, h03, h05): an unpacked parameter's element read. 5e (2: r11u114 b13, v11u114 e03): the parent is at the top module. vp01 and vp10 are pass 779's; vr22 has an ours-only parent |
| 2 decompile | 55 | the shapes pass 780 named. C (5): `$unsigned` of a negative is 64 bits. D (about 10): a folded concatenation or replication as a bit string. E (about 4): sized or based parameter defaults. B (14): pass 779's ground. About 15 singles |
| 9 size | 17 | an arm in a select-Lhs ternary (rgg9: w_unpk_param, w_arm_cast, v_takn_negsz, a_concat, x_strconcat). A `$unit` parameter (a21_unit_var, vd04, ud06). The 427 XO header (pass 779's). Singles (vf13 and b09 are pass 776's ground) |

The rule taken is U1. It also gives the BIN concatenation arms (d09, a_concat) and v_takn_negsz, v20, by the same reading.

## Law: § ternArmOwnEnc785 (R11U785_TERNARMENC_OFF)

Surelog v1.96 reduces a constant-conditioned ternary in `reduceExpr` (UHDM templates/ExprEval.cpp:5493-5545,
`vpiConditionOp`). When the reduced taken arm is a constant with `VpiSize() > 0` (`the_val_is_sized_const`), it is
handed back UNCHANGED. Every reduce of an operator, a concatenation, an `inside` or an implemented system call is such
a constant. v1.87 re-minted every arm as `INT:<get_value>`, size 64; laws 22 and 9 transcribed that re-mint. So the
installed constant now carries the arm's own reduce encoding, which is § caFoldEnc27's (pass 27, measured for the same
reducer):

- UINT for `$clog2`, `$bits`, `^`, `~`, and an add of two unsigned leaves;
- INT for an add with a `DEC:` leaf, and for a subtraction;
- BIN for a comparison (one bit, decompile `0`/`1`) or a concatenation (the bit string, no decompile);
- `UINT:1` at one bit for an `inside` that holds.

`UhdmWriter::writeCont_assign` then sizes the constant:

- A whole-signal (bound) Lhs goes through `adjustSize(tps, …)` (CompileHelper.cpp:4518). It masks a UINT constant and
  re-sizes it at `Bits(tps)`. It re-sizes an INT constant. A BIN constant no wider than the target keeps its own size.
- A select Lhs has `tps == nullptr`. It keeps the reduce's own size, and the constant is parented at the cont_assign.

An INT value is the int64 reduce machine's (`genTernInt64Eval22`). For example `32'd2 - 32'd3` is `INT:-1`, where the
base module sites wrote slang's 4294967295 (m09, s09).

There are three sites, all in src/ModuleEmit.cpp: the generate-scope bound mint of § genCaTernaryFoldGenScope22, the
module-scope bound mint of § elabCaTernaryFoldIntConst22, and the select-Lhs mint of § srlgCondOpInstValueTernFold9.
The unbound generate-scope half already does this (§ genTernArmReduced626). The helpers are `ternArmAdmit785` and
`ternArmOwnEnc785`, beside § caFoldEnc27. The law never touches rqFoldPlan216 (pass 784's ground). With the law's
switch set, every cell gives the base's bytes. Where the law re-mints an unchanged INT arm, it writes the base's bytes
(the same field order).

### The arms it reads (abstentions)

It reads an operator, a concatenation, a system call, and an `inside` that holds. It does not read:

- a replication (golden adds a bit-string decompile and a typespec: shape 5c);
- a parameter or enum reference (golden installs the parameter's own value constant with a typespec clone and a
  site-dependent parent: shape 5b);
- a cast;
- a literal (laws 545, 626 and 778 own it).

It also abstains when:

- the encoder gives no answer;
- an INT arm has no int64 value;
- a UINT target is wider than 64;
- a BIN arm is wider than its bound target (adjustSize truncates it in place).

### Grid tests/probe/r11u785repro/cases/U (39 cells, both views strictly equal) and residues

The grid covers three sites: g = generate-scope bound, m = module bound, s = module select Lhs. The arms are
`$clog2(33)`, `(2 + 3)`, `(32'd2 + 32'd3)`, `^`, `~32'd5`, `inside`, a concatenation, `<`, a subtraction, and a nested
ternary. It also varies the Lhs width (8 and 32), and has two instances, a module instantiated three times in a
generate-for, and a generate-if around an instance.

Golden:

- UINT on every unsigned arm at all three sites: g14 and m14 `200 + 100` masked to `UINT:44` at 8 bits; m12 `~32'd5`
  is 250 at 8 bits.
- INT on g03, m03, s03 (s03 at 32, the encoder's size) and on the subtractions.
- BIN on the concatenations and comparisons.

The clause table with its pairs is in CLAUSES.

Coverage: of the 43 grid cells where golden writes the arm's own encoding, the law reproduces it in 39. The base
reproduced it in 5 (the INT controls g03, g09, m03 and the unbound g13).

Residues (tools/probe/r11u785repro/cases/U), golden first:

- g05, g12: `~32'd5` in a generate scope. Golden `UINT:4294967290` (or 250); ours keeps the operation, because the
  base's generate-scope fence declines `~` before the law.
- g15: a 32-bit concatenation into 8 bits. Golden `BIN:00000010` with a decompile; ours INT:65538 (abstention).
- g16: an `inside` that does not hold. Golden keeps the ternary with unparented operands; ours as the base.
- m16: a select Lhs of a top module with no instance. Golden size 64, parent cont_assign; ours reached the bound site
  and wrote size 32, no parent, with golden's encoding (a mix golden never writes). The verifier's
  ternArmSelLhsTop785v makes it equal; the case moved to tests/probe/v11u785repro/cases/V/vs07_m16_sel_clog2
  (tools/probe/v11u785repro/README.md).
- s06: an `inside` arm at a select Lhs. Our elaborated instance lacks the cont_assign; that is unrelated and unchanged.

## Measured on the law's binary (stages probe, surelog, uhdm2rtlil before the gate)

- probe: regressions=0, conversions=13 (r10rgg9 a_clog2, a_concat; r10v92 v9_nest; r10vrgg9 v_takn_negsz, x_bitsparam,
  x_size, y_clogparam; r11u22 b17, d05, d09, e01, e06; r11v22 v20).
- surelog and uhdm2rtlil: regressions=0 conversions=0.
- Content scan against the base's control sweep:
  - 23 probe rows moved: the 13 conversions, and 10 open rows that all moved toward golden. In r10vrgg9 x_bitsstruct,
    x_high, x_left, y_low, y_right, v_takn_syscall, x_strconcat and r11u301 t05, t07 the INT constant became golden's
    UINT (or BIN). In r10v92 v4_arm, 165 dump lines differ from golden against 174.
  - No suite row moved in content. One uhdm2rtlil row (typeparam_default_twin_inst) differs from the control in bytes
    only (STRICT_EQUAL). The base and the law's binary give identical bytes on it in this worktree.
- Neighbours (2085 cells of passes 22, 23, 27, 193, 301, 545, 626, 629, 778, 780 and the rgg9/v92 passes, with their
  verifiers, both views): 33 cells move. Each moved cell converts or moves toward golden. With R11U785_OFF set, all
  2122 cells give the base's bytes.
- No moved cell holds an object (kind, name, parent kind) that neither golden nor the base has (idlist195, every moved
  cell, both views): 0.

## The gate

Prediction, written before the gate:

- probe: regressions=0, conversions = the 13 rows above, only-fresh = the 39 new cases.
- surelog, uhdm2rtlil, svtests: regressions=0 conversions=0. No sv-tests row is predicted to move in content; a
  constant-conditioned ternary in a continuous assignment of an sv-tests row would move toward golden only.

## Left for the next pass (not taken: each needs more than one rule)

- 5b, a parameter or enum reference arm (c07, c09, w15; head 1's b16, d14, g07). Golden installs the parameter's value
  constant at the reference's span, with a ref_typespec over a fresh clone of the declared type's typespec. Its parent
  is the cont_assign in the unbound half and the orphaned clone ternary in the bound half (d14, g07). Its size is the
  type's width.
- 5c / D, a replication arm (c26, x04, x05, h06, r11u22 d10, a_repl). Golden writes the bit string with a decompile
  and a typespec.
- The BIN truncation into a narrower bound Lhs (g15).
- 5d, 5e and head 2's C and E: as named in Step 0, cells unchanged.
