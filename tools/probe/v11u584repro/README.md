# v11u584repro: verification of pass 584 (§ elabRealExprParamValue584)

Base 66e14838e (pushed branch head; same source as the implementer's base
58a65ac1a). Matrix slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71.
Direction everywhere: LHS / `-` / golden = Surelog; RHS / `+` = ours.

## Verdict

§ elabRealExprParamValue584: **ACCEPT-WITH-FIX**.

The law as delivered wrote another constant than golden's in 71 cells of
the held-out grid (and 170 more in the follow-up grid), never in a cell
that was right before (0 right-to-wrong), but always in its own domain:

1. **The whole test reads the `%f` text, not the double.** A real arm of
   UHDM ExprEval writes its result as `REAL:<std::to_string(long double)>`
   (six decimals), and the Value is read back from that text. Golden:
   `1.0e-7 * 1.0` UINT:0 size 32, `1.0000001 * 1.0` UINT:1,
   `2.9999999 * 1.0` UINT:3, `-1.0e-7` UINT:0; the law wrote
   REAL:0.000000 / REAL:1.000000 / REAL:-0.000000 size 64.
2. **The integer arm.** A module's real parameter whose Value is whole is
   an integer constant for Surelog, so a node whose operands are all
   integers takes ExprEval's integer arm: `Q * 2`, `Q - 1`, `Q * Q`,
   `Q ** 2`, `Q - Q`, `-Q` (Q = -2.0) are INT (INT:4, INT:1, INT:2...),
   where the law wrote UINT; an integer `/` or `**` truncates (`Q / 2`
   with Q = 3.0 golden INT:1, the law REAL:1.500000; `(Q / 2) + 0.5`
   golden REAL:1.500000, the law UINT:2; `Q ** -1` golden INT:0).
   Found while fixing (vf1 binary): a qualified `pk::Q` stays REAL
   (`pk::Q * 2` golden UINT:4) while a wildcard import's `Q` is the
   integer (INT:4); a `$unit` parameter stays REAL; `-8'd2 * 1.0` golden
   INT:-2 (int64 arm) where slang reads 254; an untyped parameter on an
   integer arm takes the operands' size (`-Q` size 32 when `real Q = 2`,
   64 when `real Q = 2.0`).

Fix: `surelogArm584` (src/ParamEmit.cpp, beside `realReducible584`) and the
site block under `lawFixOn(584, "R11V584_ARMS_OFF")` (dropped by
R11U584_OFF, R11V584_OFF and R11V584_ARMS_OFF; with the switch the output
is the implementer's binary's, byte for byte). It computes the arm of every
node; the law then writes: a real-arm root: the `%f` text of the value,
parsed back, whole -> UINT/INT, else REAL:<text> (a value at a sixth-decimal
rounding tie abstains: Surelog rounds the long double); an integer-arm
root: INT (UINT only for an add of two unsigned operands), typed
parameters only; it abstains on an integer `/` or `**`, a based literal or
an integral parameter under an integer arm, an intermediate real value or
real parameter operand that does not survive the `%f` text, a `$unit`
operand whose initializer is not a real literal.

## Clause table (as in the verified code)

Pairs: `tests/probe/v11u584repro/cases/VA/<x>` (EQUAL on the verified
binary) or `tools/probe/v11u584repro/cases/VA/<x>` (residue). Every pair
of mine differs in one line (checked with `diff`).

| clause | class | evidence |
|---|---|---|
| `topView` | B (by listing) | every cell: the definition listing keeps the operation on both sides |
| `!inPackage` | A | implementer's residue x19 (package listing, another producer) |
| `!isImported` | A | implementer's residue x38 |
| `!overridden` | A (another law) | golden writes the same on the override road; § ovRealParamValue582 owns it (held-out ovlit/ovmul cells: R->R for real, int, uint, l8, bit, longint, byte; its gaps (untyped, logic [64:0], a fractional value on an integral type) are 582's). Implementer's x31/x32 differ in two lines (default and override): not a boundary pair |
| `bits584`: typed -> Bits, plain untyped -> 64, no typespec | B | x01/x29, x04/x64, x05/x36 (minimal, rerun: golden INT:-2 32+ref / 64 no ref). Held-out: untyped expression road 64 no ref on all 13 values |
| signed / ranged untyped abstain | A | implementer x69, x70 |
| `se584.type->isFloating()` | A | implementer x30, x24 |
| root is a UnaryOp / BinaryOp | A | literal = § elabWholeRealParamInt582; ternary x14 residue |
| `realReducible584` unary minus only | B | x01/x22, x81/x80 (minimal) |
| ... binary `+ - * / **` only | B | x77/x78 (minimal) |
| ... implicit conversions only | B | x73/x74 (minimal) |
| value finite | B | implementer's x07/x43 is NOT minimal (`7.0 / 2.0` vs `1.0 / 0.0`: both operands differ); minimal: f01_div_half (`1.0 / 2.0`, REAL:0.500000) vs residue f02_div_zero (`1.0 / 0.0`, golden keeps the operation) |
| value in (-9.2e18, 1.8e19) | A | 2^64, 1e30, `1.0e20 + 0.5`, `1.0e300 * 1.0e10`: golden UINT:0 on every road (held-out G1 rows P6 P7, G2 rows 16 17) |
| [fix] whole test on the `%f` text | B | r01_f6_nonzero / r02_f6_zero (`1.0e-6 * 1.0` REAL:0.000001 / `1.0e-7 * 1.0` UINT:0); r03_f6_frac / r04_f6_whole (`1.000001` REAL / `1.0000001` UINT:1); r05/r06 (`-1.0e-6` REAL:-0.000001 / `-1.0e-7` UINT:0); r07_f6_up (UINT:3) |
| [fix] sixth-decimal tie abstains | A | residue r09_tie (`0.5e-6 * 1.0` golden REAL:0.000001, double gives 0.000000) |
| [fix] intermediate real survives `%f` | B | r11_mid_exact (`1.0 / 4.0 * 3.0` REAL:0.750000) vs residue r10_mid_round (`1.0 / 3.0 * 3.0` golden REAL:0.999999); residue r08_neg_f6_up (`-2.9999999 * 1.0` golden INT:-3: the intermediate rounds, the law abstains) |
| [fix] integer arm -> INT | B | a01_real_arm / a02_int_arm (`Q * 2.0` UINT:4 / `Q * 2` INT:4); a05_neg_int / a06_neg_real (Q = -2.0: `-Q` INT:2 / `-Q * 1.0` UINT:2) |
| [fix] integer add of two unsigned -> UINT | B | a03_int_add / a04_int_sub (`Q + 1` UINT:3 / `Q - 1` INT:1); a10_add_signed (Q = -2.0, `Q + 3` INT:1) |
| [fix] integer `/` `**` abstain | B (boundary of the abstention) | a07_div_real (`Q / 2.0` REAL:1.500000) vs residue a08_div_int (`Q / 2` golden INT:1); residue a09_div_int_in |
| [fix] qualified package operand REAL, import integer | B | residues p01_import_int / p02_qualified_real (`Q * 2` INT:4 / `pk::Q * 2` UINT:4; both R blocks equal golden with the fix; the cases stay CMP_NOTEQUAL on the package listing, pre-existing). Held-out: pk::Q = 2.0, 1.0 + 1.0, -2.0 (M1_pkg_*), imports (M1_imp_*) |
| [fix] `$unit` operand REAL, real-literal initializer only | A-ish (one family measured) | M2_unit (UQ = 2.0: `UQ * 2` UINT:4) |
| [fix] based literal / integral parameter under an integer arm abstains | A | held-out K1 `-8'd2 * 1.0` (golden INT:-2, slang 254), `Q + 8'd1` (golden INT:4) |
| [fix] untyped on an integer arm abstains | A | residues a13_untyped_int_arm / a14_untyped_int_arm_real (`-Q`: golden INT:-2 size 32 / size 64), a11_add_untyped |
| whole -> UINT masked / INT unmasked; fraction -> REAL %f size 64 | B | implementer's pairs x04/x05, x79/x08, x15/x55, x53/x37, x54/x76 (all minimal, rerun) |
| initializer's value, not the converted one | B | x53/x37 (minimal) |

Not a clause, a gap: a parameter in a generate block (residue g01_gen_if:
golden REAL:1.750000 with the ref; ours the operation, the law does not
reach that listing).

## Held-out grid (built from the construct's axes before reading the implementer's cases)

Drivers: `gen_grid.py <dir>` (families G1-G4), `grid.py <case>...`
(env WT, PRISTINE, PATCHED; golden + base + pass + R11U584_OFF, per
parameter block), `classify.py <dir>`. Follow-up families (H rounding and
integer arms, K operand kinds, M packages / imports / `$unit` / names /
overridden operand) are listed in `grid_results_*.txt` (cell, transition,
golden and pass constant: value/size/decompile/typespec-ref).

Axes: 16 types (real shortreal realtime untyped int byte `byte unsigned`
bit `logic [7:0]` `logic signed [7:0]` `logic [32:0]` `logic [63:0]`
`logic [64:0]` `int unsigned` longint integer) x roads (literal, `v * 1.0`,
`0.0 + v`, `-v` / `0.0 - v`, `-(-v)` / `(2.0 * v) / 2.0`, override with a
literal / an expression / a negation, top-level `parameter`) x values (0,
2, 2^31, 2^32, 2^53, 2^63, 2^64, 1e30, 3e9, 1.75, 0.5, 1e-7, 1e-30,
negatives, -0.0); 49 operand kinds; parameter operands (12 kinds x 3
types); where the parameter lives (generate if/for, interface, program,
`$unit`, two instances, a child's default, a child override reading the
parent, package, function, class); the read at a continuous assignment, a
net declaration assignment, an operation, an always_comb.

Coverage (verified binary; cells of the law's construct: elaborated module
parameter with an expression initializer; shortreal / realtime typespec
kind ignored, = 582's residue 7): golden writes a constant in 2056 cells;
the law reproduces it in 1605; abstains in 451 (residues above, the 582
road's gaps, generate scopes, values out of range, unary plus, casts,
system calls, time literals, ternaries, comparisons); acts where golden
keeps the operation: 0; acts and writes another constant than golden's: 0
(implementer binary: 71 in G1-G4 + 170 in H).

Transitions per cell (all grids, verified binary): wrong->right 1467,
right->right 452, wrong->wrong 930, right->wrong 0. Per case: NE->EQ 110,
EQ->EQ 14, NE->NE 256 (+2 other), EQ->NE 0.

## Three roads (literal, expression, override)

Golden reads the same constant on the three roads for every typed
parameter and every value, except:
- untyped: literal and override give size 32 with the real_typespec ref
  (`parameter P = 2.0` UINT:2 32); the expression road gives size 64 and
  no ref (UINT:2 64). The law follows the expression road.
- a fraction below the sixth decimal: literal (and override literal)
  REAL:0.000000; expression UINT:0 (the `%f` rounding of an ExprEval
  result).
- >= 2^64: UINT:0 everywhere (no law writes it).

## Reads of an expression-valued real parameter

- Continuous assignment, whole (`1.5 + 0.5`): § caWholeRealParamCopy582
  fires (traced) and the case is EQUAL for real, int, untyped; fractional
  (`1.5 + 0.25`, `-0.75`): § realParamReuseKeepsSize572 (size 64 kept),
  EQUAL. Shortreal / realtime differ only in the typespec kind.
- Net declaration assignment (`wire [31:0] w = P;`): whole and negative
  whole EQUAL; fractional (expression or literal alike) golden shares the
  REAL constant at size 64, ours size 32: § ndaRealConstKeepsSize585's
  domain (pass 585), independent of this pass's road.
- `assign o = P + 1`: golden folds to UINT:3 / INT:-1 size 32, ours REAL
  size 64, the same for a literal-valued P: pre-existing, not this law.

## real_param_condition (uhdm2rtlil, both modes)

The law writes N (`-0.0`): UINT:0, size 32, decompile `0`, ref_typespec
`work@dut` -> real_typespec, span 10:33-10:37, parent the param_assign:
equal to golden's object in both modes (the elaborated parameter region of
the dumps is identical). Q (0.25, a literal) is untouched. The verified
binary writes the same bytes as the implementer's there. The row stays
CMP_NOTEQUAL (cluster R2, continuous assignments).

## Switch-off identity

477 databases (held-out grids, my cases, the implementer's cases and
residues): R11U584_OFF and R11U584_REALEXPR_OFF equal the base binary;
R11V584_OFF and R11V584_ARMS_OFF equal the implementer's binary: 0 differ.
The implementer's 50 cases on the verified binary: 49 EQUAL, x12
STRICT_NOTEQUAL (as reported).

## Not proven

- `$unit` operands with a non-literal initializer (abstain), package
  operands with a fractional expression initializer that does not survive
  `%f` (abstain).
- Long double versus double for values above 2^53 that a double cannot
  hold (2^53 + 1 was only measured on a 32-bit real, where it masks to 0).
- Integer arms whose 32-bit slang value would overflow (abstain beyond
  2^31).

## Gate

See the report of this pass (full gate on the verified binary).

## Pairs rerun at landing, and a held-out sample

The master reran seven pairs on golden with the base binary and the
landing build (`diff` of the two sources: one line each; then `grid.py`
on both cells): r01/r02, r03/r04 (the whole test on the six-decimal
text), a01/a02 (real against integer arm), a05/a06 (`-Q` against
`-Q * 1.0`), a07/a08 (real against integer division), r11/r10 (an
intermediate that survives the text against one that does not), f01/f02
(finite against infinite). Golden reads as the clause table says in all
fourteen cells, and the landing build writes golden's constant in the
ten cells where the law acts and the base binary's bytes in the four
where it abstains (a08, f02, r10, and none added in r01/r03 beyond the
typespec reference golden has).

Held-out sample on axes the grid varied least: the shape of the
expression (three and four operands, nesting, parentheses, `**`),
integer literal operands at depth, operands that are parameters of
another type (int, untyped, `logic [7:0]`, a real parameter itself an
expression), and where the parameter is declared (the module's parameter
port list as `parameter` and `localparam`, the body as `parameter`, two
declarators in one statement, a child's default, a parameter read by a
later one). 35 parameters in 32 cells, each judged by its param_assign
block against golden's: 31 wrong before and golden's after (28 of the 32
cells are EQUAL as whole databases); 4 unchanged, the law abstaining
(kept under `cases/landing/`: `h1_int_div_then_real` `3 / 2 * 1.0`,
golden UINT:1; `h2_int_add` `1 + 1` and `h3_int_div` `7 / 2`, integer
initializers of a real parameter, golden size 32 where ours is 64;
`h4_neg_int_param_times_real` `-N * 1.0` with `int N`, golden INT:-3);
0 where the law writes a constant golden does not.
