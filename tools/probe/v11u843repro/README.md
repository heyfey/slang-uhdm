# Pass 843, verifier (v11u843repro)

Adversarial verification of pass 843 (tools/probe/r11u843repro). The base
is the pushed head with pass 845 as verified; the implementer's patch was
applied on it and rebuilt. Equality is judged with collection on.

## Verdicts

| law | verdict | fix |
|---|---|---|
| § litAdjustAtTarget843 | ACCEPT WITH FIX | F1 § signExtValueKept843v |
| § macroSizeBlankKept843 | ACCEPT WITH FIX | F2 § macroTickTextKept843v |
| § unaryFoldOperandSize843 | ACCEPT WITH FIX | F3 § unaryOpndTree843v, F4 § unaryFoldScope843v |

Every fix has a switch: `R11V843_SIGNEXT_OFF`, `R11V843_MACROTICKWS_OFF`,
`R11V843_UNARYOPND_OFF`, `R11V843_UNARYSCOPE_OFF` (`R11V843_OFF` all four).
With the four set the bytes are the implementer's on every cell of both
pass directories, both views (396 of 396 runs); with the implementer's
three switches set as well, or `R11U843_OFF`, the base's (390 of 390).

## The laws, by mechanism

- litAdjustAtTarget843: Surelog's `CompileHelper::adjustSize` at a
  continuous assignment, a net declaration assignment and a variable
  initializer whose target has a declared typespec. Arms: HEX, OCT and
  STRING take the target's size and keep their digits; BIN wider than a
  logic target keeps its low digits and a bare decompile; DEC is unchanged.
  The rule is decided at six sites of the exporter (module ca, net
  declaration, two generate-scope sites, the instance share, the variable
  initializer), beside about ten older sites that decide another arm of the
  same function (caLhsAdjustBind106, genCaCastFoldAdjustSize106,
  xzLitWidens503/793, caUnsizedBasedLitLhsWidth529,
  ndaUnsizedBasedLitNetWidth529, unszBinXzPrefixMask533, varInitUintMask414,
  elabCaConstLhsSized191, the bare-decimal initializer rule, the signed-binary
  re-encode). The function is written in pieces; this is a finding, not
  refactored here. emitContAssigns alone has about 80 law tags and 37
  untagged writes of a constant's size, type or decompile.
- macroSizeBlankKept843: the decompile of a literal whose size comes from a
  macro keeps the blanks Surelog's preprocessor leaves between the expanded
  size and the tick.
- unaryFoldOperandSize843: UHDM ExprEval's fold of a unary at an untyped
  module parameter: `~` at the operand's size, the reductions and `!` at 1.

## F1 § signExtValueKept843v (litAdjustAtTarget843)

At a signed HEX or OCT literal whose sign bit is set and that is narrower
than its target, golden writes the digits at the target's size: `wire
signed [9:0] w = 4'shA` gives `HEX:A` size 10, value 10, where IEEE
1800-2017 11.8.2 gives -6. The implementer's law copied that value (cases
N/n11, N/n17, A/a11, A/a24; a24 is a byte copy of a11). Pass 843 should not
write a value the standard contradicts without the user's word, so F1 keeps
the base's bytes there (`INT:-6` at a net declaration, the literal's own
size at an assign) and the four cases move to tools/probe as residues.
Pairs: SX x01 (sign bit clear, equal) against x02 (set, residue); x03 (no
wider target, equal); x04 against x05 at an assign; x07 a signed BIN
literal with the sign bit clear (the base's re-encode, equal).
Record: bugs/surelog-signed-literal-or-bitwise-not-at-a-wider-target-not-extended
(campaign directory, not committed).

## F2 § macroTickTextKept843v (macroSizeBlankKept843)

The implementer's law counted only the blanks before a line comment that
ends the define body. Golden (grid MZ, 24 cells) keeps the blanks that
trail the size along the whole expansion chain plus the blanks written
before the tick: z01 `` `W 'h20`` gives `8 'h20`; z03 two written plus a
commented body gives three; z21/z22 a chain of bodies adds up; z04/z23 a base
written inside a body; z17/z24 a size passed as an argument adds nothing;
z18 an argument's blanks are trimmed. Abstention z09: the size and the tick
on one define line (golden keeps the blank in the parameter's constant and
drops it in the param_assign's shared copy; the base's bytes stand). z08 and
z16 (tab, block comment): Surelog rejects, no golden.

## F3 § unaryOpndTree843v, F4 § unaryFoldScope843v (unaryFoldOperandSize843)

F3: golden folds `~` at the operand's width over a nested unary or a
concatenation of sized literals as well (q03, q04), and a reduction or `!`
at 1 over any operand that folds (q26 over a binary operator, q27 over a
replication, q29/q30 with x/z digits, q31 over a parameter, q32). `~` over a
binary operator reads 64 (q09) and over a replication golden's values are
garbage (q17): not reached.

F4: the implementer's law also reached `parameter signed` (q19: golden 32,
the base's constant right; the cell differs elsewhere) and a package parameter (q24: golden 32, the base 64, the
law wrote 4). It now reaches only a module body's parameter without
implicit signing.

Golden's unary-fold table (untyped module parameter): `~` the operand's
size (a literal, a nested unary, a concatenation, a parameter: `~A` gives
4); `&`, `|`, `^`, `~&`, `!` size 1 (golden's `~&4'b1111` value 1 is wrong,
record surelog-constant-comparison-and-reduction-fold-wrong-bit); unary
minus INT at the operand's size when no assign reads the parameter, at the
reader's width when one does (q28, q01: not modelled); unary plus no fold
(q12); a typed or ranged parameter folds `~` at the operand's 4 bits, the
value the record names (p05, q21, VQ q02: abstained); `parameter signed`,
package, generate block 32; an instance override `.X(~2'b01)` golden UINT:2
size 2, ours INT:2 (q14, residue).

## Golden's literal-at-target table (grid T, 21 cells; VQ)

| literal | wire [7:0] / bit [7:0] / struct | int |
|---|---|---|
| `4'hA`, `12'hABC`, `8'hA5` | HEX, size 8, digits kept | HEX, size 32 |
| `4'o7`, `12'o7654` | OCT, size 8 | OCT, size 32 |
| `4'b1010` (narrower BIN) | unchanged | unchanged |
| `12'b101011110000` (wider BIN) | logic: `BIN:11110000` size 8, bare decompile; bit, struct: unchanged | unchanged |
| `4'd9`, `12'd3000` | unchanged | unchanged |
| `4'shA`, `4'shF` | HEX size 8 (value wrong: no extension) | HEX size 32 |
| `4'sb1010`, `2'sb10` | INT:175, INT:191 (extension bits at the low end) | INT:-6, INT:-2 |
| `'hA` | HEX size 8 | HEX size 32 |
| `5` | UINT 64 and UINT 8 | UINT 32 and 64 |
| `"ab"` | STRING size 8 | STRING size 32 |
| `4'b1x0z` | padded `8'b00001x0z` (not modelled) | padded to 32 |
| `4'hx` | unchanged, size 4 | unchanged |

## The value question (master's item c)

Golden's value differs from the standard's at four shapes, written up in
the record above: a negative signed HEX/OCT at a wider target (no
extension), a signed BIN at a wider target (extension bits appended at the
low end, reproduced by an older law, not by pass 843), `~` at a typed or
ranged parameter folded at the operand's width (`parameter logic [7:0] T =
~4'b0101`: golden 10, standard 250), and the master's y04 `localparam
[7:0] PP = ~4'b1010` (golden 5, standard 245). As verified, pass 843
writes golden's value at none of them.

## Cells (both views)

All cells of both pass directories plus the master's y01-y04, 198 cells:
right on the base 46 (definition) / 47 (elaborated), right on the verified
binary 131 / 132, none right before and wrong after, no object the pass
writes that golden lacks by place (type, name, line:col, parent). Exit
status 0 on every cell Surelog accepts.

| cell | view | base | implementer | verified |
|---|---|---|---|---|
| y01 | definition | CMP_FAIL, 85 lines | STRICT_EQUAL | STRICT_EQUAL |
| y01 | elaborated | CMP_FAIL, 373 | STRICT_EQUAL | STRICT_EQUAL |
| y02 | definition | CMP_FAIL, 305 | CMP_FAIL, 275 | CMP_FAIL, 275 |
| y02 | elaborated | CMP_FAIL, 615 | CMP_FAIL, 585 | CMP_FAIL, 585 |
| y03 | definition | CMP_FAIL, 28 | CMP_FAIL, 10 | STRICT_EQUAL |
| y03 | elaborated | CMP_FAIL, 164 | CMP_FAIL, 146 | STRICT_EQUAL |
| y04 | definition | CMP_FAIL, 119 | CMP_FAIL, 103 | CMP_FAIL, 97 |
| y04 | elaborated | CMP_FAIL, 241 | CMP_FAIL, 225 | CMP_FAIL, 219 |

(lines: dump lines that differ from golden.) y02's rest: a ranged string
localparam typed int in golden (s05's ground), a procedural string
assignment (STRING against BIN), a conditional's typespec parent and the
typespec order of `sub`. y04's rest: the typed `~` (the value question) and
unary minus (q28).

## Neighbours (master's items d to g)

- The four unpredicted probe conversions (r11u220 SL/s44, r11u224 SP/sp04,
  r11u268 M/m34_assign_net, v11u224 SX/sa11) are STRICT_EQUAL in both views.
  In the elaborated view golden holds a root-level leftover cont_assign
  parented at the top; neither base nor pass writes it (the HEX cells A/a01,
  I/i04, S/s01, S/s17 lack it in the base too): a gap of the constant-sharing
  mechanism before this pass, not a break of it.
- Rows left: pr860 (cut F/f03: `parameter AFTER_DC_WIDTH = M`, golden 64,
  ours 32), the hierarchy rows (F/h03: `defparam u.l = 0` at a range bound,
  golden 64, ours 32), scope2b (F/s03: an implicit net inside an instance
  whose parent declares the name; golden has an instance cont_assign ours
  lacks). escape1: the elaborated param_assign of the defparam'd `init`,
  golden const type 9 (UINT), ours 5, the same value: a defparam override
  encoding, not a site of these laws.
- Census over every dut.sv and dut.v under tools/probe (32552 sources, both
  views, base and verified binary): see "Census" below.

## Census

Every dut.sv and dut.v under tools/probe (32552 sources, 65104 runs, both
views), base binary against the verified binary (the same md5 as the
tree's build). Exit statuses equal on every run. Deaths, the same on both
binaries and the head's known ones only: exit 5 on r11u592repro
CA/c13_real_unbased, v11u113repro f4/r06_nested_rep, v11u404repro VS/vs04
(both views each); signal 11 on v11u840repro K/l2_let_litcast and
K/y07_let_bits (elaborated view). No other death. The laws of this pass do
not reach c13_real_unbased (`real a; assign a = '1;`): the literal is an
unbased unsized one, not a sized integer literal, and no trace of pass 843
is written before the death.

Cells whose bytes moved outside the two pass directories: 25, each read
against its own golden in both views: 24 now STRICT_EQUAL (all were
CMP_FAIL or STRICT_NOTEQUAL before), v11u484repro VM/vm01 nearer golden
(CMP_FAIL to STRICT_NOTEQUAL fullname). No object written that golden lacks by place (0 of 25, both views).

## Gate

Prediction (written before the gate): exit 0, regressions=0 in every
stage, no SLANG_CRASH. Conversions against the committed baselines: the
implementer's 57 Surelog row-modes (30 default, 27 testflags: param_band,
param_binv, param_bor, string4, 19 Unisim rows, t_flag_werror, t_flag_wfatal,
t_vlt_warn, lfsr_updown, v2k_reg, macros, issue_01243 and the YosysTestSuite
copies), the batch rows the implementer named, and pass 845's movers apart
(issue_1759, parameter_range both modes, issue_38, Earlgrey_f49474bc,
port_default_pattern_unpacked_array, its probe cases). The probe stage adds
the verifier's 45 cases of tests/probe/v11u843repro. No sv-tests mover
expected beyond pass 845's.

Result: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary, exit 0, no SLANG_CRASH.

| stage | regressions | conversions | changes |
|---|---|---|---|
| probe | 0 | 5 (only-fresh 294: the new cases) | 0 |
| surelog | 0 | 57 | 0 |
| uhdm2rtlil | 0 | 8 | 0 |
| svtests | 0 | 0 | 0 |

Probe conversions: r11u220 SL/s44, r11u224 SP/sp04, r11u268
M/m34_assign_net, v11u224 SX/sa11 (pass 843's, read above) and v11u489repro
VU/vu15 (`localparam B = !(4'd15 + 4'd1)`: the verifier's reduction and not
arm, not predicted). Surelog: the implementer's 57 row-modes, as predicted.
uhdm2rtlil: sv_tests/debug-directives both modes (a `__FILE__` string at a
2048-bit target: the string arm of the literal law; not predicted), and pass
845's movers, told apart by the base binary: port_default_pattern_unpacked_array,
slang_issues/issue_1759 and sv_tests/parameter_range, both modes. No law or
case of pass 843 reads a default pattern at a port actual (pass 845's laws
cut at its landing).

Moved rows that do not convert (by place against golden, default mode):
Unisim FIFO18E1 golden-only/ours-only 174/63 before and after, URAM288 74/5,
URAM288_BASE 50/5: nothing added past golden.

Content scan of the gate against the control of the head before pass 845
(run by the master with the same script and arguments): 74255 pairs,
73879 STRICT_EQUAL, 294 ONLY_SWEEP (the new probe cases), 80 NOT_EQUAL,
2 RAW_STRICT_EQUAL; content moved 374. Outside the pass's own cases 82 rows:

| rows | reading |
|---|---|
| 57 Surelog row-modes, 5 probe cases, debug-directives (2) | the conversions above |
| port_default_pattern_unpacked_array, issue_1759, parameter_range, issue_38 (2 each), Earlgrey_f49474bc (2) | pass 845's movers: issue_38 reads STRICT_EQUAL between the base binary and the verified one (canonical full names); Earlgrey_f49474bc is not run on our binary by rule, named pass 845's by the brief |
| FIFO18E1, URAM288, URAM288_BASE (2 each) | by place against golden: no key added, no key lost (table above) |
| r11u123canon arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL) | base and verified binary give the same bytes in both views: not this pass |
| sv-tests tnoc (RAW_STRICT_EQUAL) | the raw walk reads equal; not read further (3.2 million objects) |

## Residues

tools/probe/v11u843repro/cases: SX x02, x05 (value question); MZ z09
(abstention), z08, z16 (no golden); PU q02, q06, q08, q09, q12, q13, q14,
q17, q19, q21, q24, q28 (golden's other mechanisms named above); T, F, VQ
grids. tools/probe/r11u843repro/cases: A a11, a24, N n11, n17 (F1).

An independent verifier ran: this pass.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which holds passes 847 and 845
as landed (pass 845 without the three laws its verifier cut after this
pass's base was made) and, above them in the same landing, pass 846: the
merge was clean, and the pass's four directories are the verifier's. The
tree's build is the landing binary. Base binary: the build of the head
with pass 846.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): 232 keep the base's bytes in both views and one
  moves to golden: the landing cell z01 of pass 837 (string literals at
  targets) goes from a strict difference to STRICT_EQUAL in both views.
  The landing cells of the four landings before this one keep their
  bytes.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). z01 (literals at targets typed by
  package typedefs) and z03 (literals whose size is a macro) go from a
  structural difference to STRICT_EQUAL in both views. z02 (string
  literals at targets of several kinds) loses its three objects past
  golden by place and keeps 275 differing dump lines of 305 (585 of
  615 elaborated). z04 (unary folds at parameters of several kinds)
  reads 97 dump lines of 119 (219 of 241), and by place the same
  golden-only and ours-only objects as on the base: the typed
  parameter and the `int` parameter of that cell are the shapes where
  golden's value contradicts the standard and the pass abstains.
- The pass's own 195 cells, in both views and again as one compilation
  unit. Of the 125 gate cases 81 go from a structural difference to
  STRICT_EQUAL, 2 from a strict one, and 42 were equal and keep their
  bytes. Of the 70 residue cells (67 with a golden) 25 move and none stands
  further from golden than on the base. One cell lists a lost key
  (r11u843repro S/s21, elaborated view): it is an object of the
  unreached list, the cell goes from a strict difference to
  STRICT_EQUAL, and by place nothing golden holds is lost.
- Every `dut.sv` under `tools/probe` on the landing binary, in both
  views: no run ends by a signal, and the runs that end by an exception
  are the base's own.

### The landing gate

One gate for this pass, pass 846 below it and pass 851 above it, on the
landing binary of the three, all five stages, exit 0:

    probe       regressions=0 conversions=9 changes=2 only-fresh=392 only-committed=0
    surelog     regressions=0 conversions=61 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 5 probe conversions (r11u220repro SL/s44,
r11u224repro SP/sp04, r11u268repro M/m34_assign_net, v11u224repro
SX/sa11, v11u489repro VU/vu15), 125 of the fresh probe cases, 57 of the
surelog conversions (30 commands of the batch tests: 27 in both modes
and Verilator t_flag_werror.v, t_flag_wfatal.v and t_vlt_warn.v in the
default mode, where the test's flags write no database) and 2 of the
uhdm2rtlil conversions (sv_tests debug-directives, both modes). The
downstream verdict of debug-directives moves from DIVERGENT to
IDENTICAL with its database. The other movers are the two other
passes'. Content scan against the control sweep of the head: beside the
fresh cases, 70 rows of this pass moved content, the ones the
verifier's scan named (the five probe movers, the 57 converted
row-modes, debug-directives in both modes and the open rows Unisim
FIFO18E1.v, URAM288.v and URAM288_BASE.v in both modes), each read
against its golden in "Gate". One probe case differs in bytes and reads
equal field by field, and eight sv-tests rows differ by path only, as
in every scan. No row reads SLANG_CRASH.
