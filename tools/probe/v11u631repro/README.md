# Pass 631, verifier (v11u631repro): ACCEPT-WITH-FIX

Verifier of r11u631repro (the law caRealCondKeeps631, switch
`R11U631_REALCOND_OFF`), on base 333d9ce38 (pass 630 landed): the
implementer's patch applied with `git apply -3`, the one conflict in
`emitContAssigns` resolved by the master (pass 630's concatenation block,
then this pass's keep block).

Direction everywhere: LHS, `<`, golden = Surelog v1.95; RHS, `>` = ours.

## Verdict per law

| law | verdict |
|---|---|
| caRealCondKeeps631 | ACCEPT-WITH-FIX: right on every held-out cell whose real parameter is a literal; WRONG on a parameter whose value is computed (fix below) |
| § caRealCondRounded631v (verifier fix, `R11V631_ROUND_OFF`, `R11V631_OFF`) | new: Surelog's value of a computed real is six decimals per operation |

## The merge with pass 630

Pass 630's block runs only when the whole right side is a concatenation;
this pass's keep runs only when the whole right side is `?:`, `!`, `&&` or
`||`.  The two predicates are disjoint on the top operator, so the order
does not decide any cell.  A concatenation with a real-conditioned operand
(`{Q ? 1'b1 : 1'b0, 1'b0}`, `{!Q, 1'b1}`, `{Q ? 1'b1 : 1'b0}`): pass 630's
reader returns "unknown" for a real-typed name or a real literal (no
integral width), so its decision stands at the base's (the operation kept),
and this pass does not fire: cells G x_concat, x_concat2, x_concat3 are
STRICT_EQUAL on the base and on the verified binary, byte-identical, both
modes.

## Reproduced

- uhdm2rtlil real_param_condition: CMP_NOTEQUAL -> CMP_EQUAL, default and
  testflags, with the implementer's binary on this base (and the final one,
  gate below).
- The implementer's 74 case directories (43 under tests/probe, 31 under
  tools/probe): the rebased binary differs from the pristine one on 62 of
  148 (case, mode) runs; `R11U631_OFF=1` and `R11U631_REALCOND_OFF=1` give
  the pristine bytes on all 296 runs.  The verified binary writes the
  implementer's bytes on all 148 runs (the fix moves none of its cases);
  the 43 probe cases are STRICT_EQUAL in both modes.

## What broke: a computed real parameter

The implementer read a real parameter's value as slang's double.  Golden
does not: Surelog holds a parameter whose initializer is a real LITERAL as
the literal (`1.0000001`, `1e-7` stay fractional: the condition keeps the
operation), but any other initializer as the reduce's constant
`"REAL:" + std::to_string(val)` over `long double` operands (UHDM
templates/ExprEval.cpp, `get_double` and the vpiMinusOp / vpiAddOp ...
arms): six decimals per operation, and a whole value there is read as an
integer.  Pristine-right, patched-wrong cells (default and elab):

| cell | initializer, Rhs | golden | base | implementer |
|---|---|---|---|---|
| G2 e_near_not, G3 n_f14 | `1.0000001 + 0.0`, `!Q` | folded `!1` = 0 | folded, EQUAL | kept, CMP_FAIL |
| G3 n_f16 | `0.4999999 + 0.5`, `!Q` | folded | EQUAL | kept |
| G3 n_f3 | `-1.0000001` (a unary minus is an operation), `!Q` | folded | EQUAL | kept |
| G3 n_f8 | `1.0000001 * 1`, `!Q` | folded | EQUAL | kept |
| G3 n_pd_sum | port default `1.0000001 + 0.0`, `!Q` | folded | EQUAL | kept |

and the ternaries over the same values moved away from golden (kept where
golden installs the arm: G3 t_f1, t_f2, t_f3, t_f8, t_f11, t_f12, t_f14,
t_f15, t_f16, t_ov_sum, t_pd_sum, G2 e_near_sum, e_tiny_sum, e_neg_tiny, G
t_vfz `0.1 + 0.2 - 0.3`), and the walk chose the arm by slang's truth where
golden's value is 0 (`0.0000001 + 0.0`, `-0.0000001`, `0.1 + 0.2 - 0.3`:
golden the false arm).

## The fix: § caRealCondRounded631v

`realCondRead631` reads Surelog's value: a literal initializer (the
override's, when overridden) is the literal; anything else is evaluated by
`realExprSl631`, a transcription of the reduce over the forms it covers (a
real literal read from its text as long double, an integer literal, a
reference to a parameter read at six decimals, unary minus / plus, `+ - * /
**`, each result rounded through `std::to_string`).  A form it does not
cover reads REAL only when the value is fractional at six decimals as well
(`$itor(1) / 2` kept, golden keeps), else abstains; a model value that is
not slang's (a defparam over a literal default, an integer division
`1 / 4`) abstains.  The ternary walk and caTernLitArmKept545's re-walk of
the emitted ternary choose the arm by the truth of that value (the re-walk
read slang's: G6 k_false_sum).  Switch `R11V631_ROUND_OFF` (or
`R11V631_OFF`) gives the implementer's bytes.

## Clauses (tools/probe/r11u631repro/CLAUSES with the verdicts applied, and tools/probe/v11u631repro/CLAUSES)

| law | clause | verdict | evidence |
|---|---|---|---|
| caRealCondKeeps631 | a real literal operand reads REAL | B kept | r17 / r39; held out: G4 l_not00, l_t00, x_lit_or_both (kept, EQUAL) |
| caRealCondKeeps631 | an own real parameter with a fractional value reads REAL | B kept, refined by the fix: fractional AS SURELOG HOLDS IT | r01 / r04; held out G t_v025 / t_v0p0 |
| caRealCondKeeps631 | a whole value reads as its integer, the literal arm installed | B kept | r15 / r38 |
| caRealCondKeeps631 | the instance's own value (overrides) | B kept | r58 / r59; held out G c_ovreal, c_ovint, c_ovint0, c_twice, c_twice2 |
| caRealCondKeeps631 | `!` operand; either operand of `\|\|`; `&&` | B kept | implementer's pairs; held out G n_*, o_*, x_both |
| caRealCondKeeps631 | the operator reduces through get_value (comparisons fold) | B kept | r26 / r40; held out G x_eq, x_ne, x_lt (equal, unchanged) |
| caRealCondKeeps631 | a whole value inside the int64 range | was B; is A: golden folds beyond int64 too (1e19 to the true arm), the r44 / r51 pair is not a golden boundary | r51, G t_v1e19 (abstained, the base's bytes) |
| caRealCondKeeps631 | the A lines (non-literal arm, package-qualified / imported / generate / interface / below the top / parameter value / variable initializer / integral `&&` `\|\|` encoding) | A kept | held out: G h_pkq, h_pkq_not (golden keeps the ternary with the package constant as operand), h_byname (golden keeps), h_unit, h_unit_or (golden keeps with ref_obj Q), h_wild (golden folds; ours the base's), p_gen, p_iface, p_portconn, x_neg (`(-Q) ?`: golden keeps), x_rtoi (`$rtoi(Q) ?`: golden keeps), x_intcast, x_add, G o_v1p0 and every whole `\|\|` (BIN:1 against UINT:1) |
| caRealCondRounded631v | literal reads the literal, any other initializer six decimals | B | G6 k_lit / k_true_sum; k_not_lit / k_not_sum |
| caRealCondRounded631v | every operation rounds | B | G6 k_one_step / k_nested |
| caRealCondRounded631v | a reference reads six decimals | B | G6 k_ref_lit / k_ref |
| caRealCondRounded631v | an override's initializer the same | B | G3 t_ov_lit / t_ov_sum |
| caRealCondRounded631v | the arm by the truth of Surelog's value | B | G6 k_false_sum / k_true_sum |
| caRealCondRounded631v | long double from the text, half up | B | G6 k_half_up / k_half_dn |
| caRealCondRounded631v | a system call with a whole value; a defparam; an integer division; the base's value fold of `!Q` when the truths differ | A | G3 t_f10; G4 w_defparam, G5 m_intdiv; G3 n_f15 |

## Held-out grid (tools/probe/v11u631repro/cases/V and tests/probe/v11u631repro/cases/V; cells named <grid>_<cell>)

261 cells, both modes (default and `-elabuhdm` / `--elabuhdm`), written
before the implementer's cases were read.  Axes:

- the value's form (G t_ / n_ / o_ / a_ x 21): `0.25`, `1.0`, `0.0`,
  `-0.0`, `2.5`, `1e0`, `1.5e1`, `0.5`, `1_0.0`, `-1.0`, `2147483647.0`,
  `2147483648.0`, `4294967296.0`, `1e18`, `1e19`, `0.5 + 0.5`,
  `0.1 + 0.2 - 0.3`, `1.0000001`, `-0.5`, `3.0/2`, `2`; the operator
  `?:`, `!`, `Q || i`, `i && Q` for each;
- computed values (G2, G3, G5, G6): sums, products, unary minus, a
  reference, a chain of references, a port default, an override in the
  parent, nested operations, the six-decimal half boundary, `**`,
  `$itor`, `$sqrt`, integer division, package-qualified and imported
  references;
- the type (G ty_): `real`, `realtime`, `shortreal`, untyped `= 1.5`,
  `int` with `1.5`, a derived localparam, `int` / `bit` parameters (must
  still fold: unchanged, equal);
- the parameter's home (G h_, G5 m_pkgref / m_wildref): local, body
  `parameter`, parameter port, overridden (integer over real, real over
  integer, twice with different values), `pk::Q`, wildcard import, import by
  name, `$unit`, defparam;
- the operator and position (G x_): unary minus, `==`, `!=`, `<`, `+`,
  `$rtoi`, `int'()`, signal arms, a real arm, an integer condition with a
  real arm, both operands real, a parenthesized condition, a vector Lhs, a
  `'1` arm, a concatenation around the operation, literal real operands
  (G4 l_), wider Lhs for `!` / `||`, mixed-width arms, a signed Lhs,
  nested ternaries, a hex arm, an `x` arm (G4 w_, G5 m_);
- the place (G p_): generate block, always_comb, net declaration
  assignment, port connection, interface, two continuous assignments, a
  bit-select Lhs, a struct-member Lhs (G4 w_struct_lhs), a function.

What every cell shares (and the cell that flips it): one module `dut` with
inputs `i`, `j` (flipped by the child cells c_, the interface p_iface, the
package cells); the parameter named `Q` (G4 w_named, w_named2 `HALF_RATE`);
a one-bit Lhs (G x_vec, x_vecw, G4 w_not8, w_or8, w_tern_mix, G5 m_hexarm);
one instance (G c_twice, c_twice2, G4 w_twice_round); one file.

| | default | elab |
|---|---|---|
| cells | 261 | 261 |
| golden differs from the base | 192 | 192 |
| converted to STRICT_EQUAL | 110 | 110 |
| moved, not equal (the reached Rhs is golden's; the rest is another cause: the parameter's own value / typespec) | 20 | 20 |
| unchanged, not equal (abstentions, other causes) | 62 | 62 |
| equal on both | 69 | 69 |
| left equal (right to wrong) | 0 | 0 |

The implementer's binary on the same grid: 6 right-to-wrong cells (G2
e_near_not; G3 n_f3, n_f8, n_f14, n_f16, n_pd_sum) and 17 cells moved away
from golden; all fixed.

Coverage: golden differs from the base on 192 cells; the verified binary
writes golden's reached Rhs on 130 of them (110 equal, 20 equal at the
cont_assign with another cause behind); the 62 others are the A lines and
other causes, at the base's bytes.

Objects (`idnew.py golden base verified`, every cell, both modes): nothing
in default mode.  In elab mode 34 cells print keys, of three kinds:
`operation ^cont_assign` and `ref_obj ^operation` (one each): the base
writes a THIRD elaborated cont_assign for every module-scope continuous
assignment (golden two for `!` / `||` / `&&`, three for `?:`), and the kept
operation is under it as the base's is for an operation it already keeps
(G7 s_sig `Q ? i : j`, the base: three operations, golden two); and
`constant '' 0:0 ^-` (G3 n_f9, t_f9, G4 w_round_half, G6 k_half_up): two
parentless constants in the unreached third copy of a kept `Q ? 1'b1 :
1'b0` whose parameter's value is computed; the base writes the same two for
a ternary it already keeps in the same module (G7 s_lit
`(Q > 0.0 && i) ? 1'b1 : 1'b0` over `0.0000005 + 0.0`: golden 0, base 2).
A residue of the base's surplus copy, no worse than the base, reached by no
walk (all four cells are not equal for the parameter value).

Switch identity (339 case directories: the implementer's 74 and the
verifier's grid, both modes): `R11U631_OFF=1` and `R11U631_REALCOND_OFF=1`
give the pristine bytes, `R11V631_ROUND_OFF=1` and `R11V631_OFF=1` the
implementer's binary's bytes: 2712 runs, 0 differences.

Committed cases of passes 22, 23, 27, 545, 626, 630 (r and v, 1022 files):
pristine against verified byte-identical (default mode).

## Cases

- tests/probe/v11u631repro/cases/V: 118 cells, STRICT_EQUAL in both modes on
  the verified binary (the 110 conversions, less one duplicate, plus the
  9 pristine-right cells the implementer's binary broke); LAW
  `caRealCondKeeps631` when every real initializer is a literal,
  `caRealCondRounded631v` otherwise.
- tools/probe/v11u631repro/cases/V: the residues and the A cells named
  above (31).

## Residues, ranked

1. A computed real parameter's own value (golden's param_assign constant
   UINT / REAL at six decimals, ours the operation): G6 k_nested, k_ref,
   k_half_up, G t_vfz, G3 t_ov_sum, t_f12, t_f15 (the cont_assign is
   golden's).
2. Package-qualified, `$unit`, imported-by-name real parameters, `(-Q) ?`,
   `$rtoi(Q) ?`: golden keeps the operation; the law abstains (the base's
   fold).
3. A whole value beyond int64 (G t_v1e19): golden folds; abstained.
4. Whole-valued `Q || i`: BIN:1 against golden's UINT:1 (the implementer's
   r26b).
5. `realtime` / `shortreal` typespecs (G ty_realtime, ty_short): the kept
   operation is right, the time_typespec / short_real_typespec is another
   cause.
6. The base's value fold of `!Q` where the six-decimal value and slang's
   differ in truth (G3 n_f15).

## Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`)

Predicted movers: uhdm2rtlil real_param_condition CONVERSION, default and
testflags; probe: only-fresh = the 43 implementer cases and the 118
verifier cases, no conversion, no regression; surelog: none; svtests: none.

Observed (exit 0): probe `regressions=0 conversions=0 changes=0
only-fresh=161 only-committed=0` (the 161 new cases EQUAL, strict equal);
surelog `regressions=0 conversions=0 changes=0`; uhdm2rtlil `CONVERSION
real_param_condition default` and `testflags` (CMP_NOTEQUAL -> CMP_EQUAL),
`regressions=0 conversions=2 changes=0`; svtests `regressions=0
conversions=0 changes=0` (EQUAL 1786 of 2346).  As predicted.  Downstream
not run (the master's landing gate).

## Content scan (the gate against the control sweep of 333d9ce38)

49567 pairs with different bytes: 49199 STRICT_EQUAL, 4 RAW_STRICT_EQUAL,
161 ONLY_SWEEP (the new probe cases), 201 NOT_EQUAL, 2 STRICT_NOTEQUAL
(ApbSlave, the column noise).  Of the 203: uhdm2rtlil real_param_condition,
both modes, is the gate's conversion; the other 201 (surelog 9 rows:
SimpleUVM, SeqDriver, MiniAmiq, Scoreboard, ApbSlave; uhdm2rtlil 36 rows:
the ibex and prim rows; sv-tests 156 rows: the UVM, testbench and
generated rows) were rerun with the pristine binary in this worktree, each
with its own command line from the gate's cmds.txt: 201 of 201 read
STRICT_EQUAL against the gate's database under `uhdm-strictcmp
--canon-fullname 2`, so the pass did not touch them (the embedded checkout
path).  Open rows whose content the pass moved: none; uhdm2rtlil rows whose
bytes moved while the verdict stayed not equal: none.

## Landing check (master, land-change 1a)

The verified patch rebased over passes 624 and 629 (no conflict),
on the landing binary. The verifier's grid varied the real value's
form, the operator, the parameter's type and home and the place;
it varied least what stands in the arms and around the operation.
24 held-out cells under `landing/` (m*, n*) on that axis, both
modes: arms that are signals, operations, concatenations of
signals and of constants; a ternary nested in an arm and in the
condition; `!(!Q)`; two real operands of `&&`; a real and an
integer operand of `||`; a comparison as the condition; a real
literal as the condition and under `!`; the ternary as an operand
of `+`; a wider left side; a real parameter port with and without
an override; two assignments; a negative value; a generate scope;
a procedural assignment; and three cells where this pass meets
pass 629's cast leaf (a cast subtraction as an arm, beside the
ternary, and as a sibling operand). Read by verdict, by
`idnew.py golden base patched` and by the list of all objects.

- 11 cells convert to STRICT_EQUAL in each mode; 7 are STRICT_EQUAL
  before and after; 6 stay open at the base's bytes (a ternary as
  the condition of a ternary, `!(!Q)`, a whole-valued `Q || K`,
  the ternary under `+`, the generate scope, the cast sibling).
  No cell is right before and wrong after.
- Default mode: idnew prints nothing; no count of objects beyond
  golden rises.
- Elaborated mode: four converted cells (m05, m08, m19, n01) hold
  objects beyond golden and the base's count: the copies of the
  kept operation's operands that our elaborated output writes for
  every operation it keeps. The base writes the same objects, key
  for key, for the same right side under a condition it already
  keeps: control cells z01 (`i ? 8'(P) - 8'd1 : 8'd2`, i an input:
  STRICT_EQUAL on the base, the same seven keys beyond golden as
  n01) and z02 (`i ? (R ? 8'd1 : 8'd2) : 8'd3`: the same two as
  m05); m01, m02 and m15 (equal on the base) hold the whole third
  copy of the assignment. The cells this pass converts join that
  standing surplus of the elaborated mode; it is the base's, named
  as a residue, not an object of this pass's laws.

Clause pairs rerun on the landing binary, sources diffed (one line
each): r17_tern_lit_one / r39_tern_intlit (`1.0 ?` against `1 ?`),
r01_tern_q / r04_tern_zero (0.25 against 0.0), G6_k_lit /
G6_k_true_sum and G6_k_not_lit / G6_k_not_sum (`1.0000001` against
`1.0000001 + 0.0`): golden keeps the operation on the first of
each pair and folds on the second, and all eight read STRICT_EQUAL.

### The landing gate

The full gate (five stages) on the landing binary: exit 0,
regressions=0 on every stage.

- probe: no mover; 161 new cases, all EQUAL.
- surelog: no mover; every database byte-identical to the control
  sweep.
- uhdm2rtlil: CONVERSION real_param_condition, default and
  testflags (CMP_NOTEQUAL to CMP_EQUAL); no other database moved a
  byte.
- downstream: real_param_condition EQUIVALENT to IDENTICAL; no
  verdict moved away.
- svtests: no mover.
- Content scan against the control sweep: 163 pairs: the 161 new
  cases and the two databases of real_param_condition.
