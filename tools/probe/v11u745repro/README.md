# Pass 745, verifier (v11u745repro)

Base 085f7eaff (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer: tools/probe/r11u745repro (round three). Verdict:
**ACCEPT-WITH-FIX** (three fixes; every law is kept).

| Law | Verdict |
|---|---|
| § defGenLpBoundRefUnbound745 | ACCEPT |
| § defGenLpBareTdUnsupported745 | ACCEPT |
| § genCondPkgPatternParamRef745 | ACCEPT |
| § genLpStructPatternKept745 | ACCEPT. It abstains on `'{default: 0}` (K/k03, a residue nearer golden by path) |
| § genLpTypeParamUnsupported745 | ACCEPT |
| § genLpLiteralValueForm745 | ACCEPT-WITH-FIX: § genLpLitCaExprAbstain745v |
| § genCondElemEvaluated745 | ACCEPT-WITH-FIX: § genCondOperands745v |
| § genLpTaggedValueUnparented745 | ACCEPT |
| § genLpStructTsInstance745 | ACCEPT |
| § patCatMemberTsOnRead745 | ACCEPT-WITH-FIX: § patCatMemberCallRead745v |

On the verified binary, struct_param_compare_genif (uhdm2rtlil corpus) and
StructPatternCompare (surelog corpus) read STRICT_EQUAL in both modes:
2668/2641 and 2892/2877 objects.

No independent second verifier ran; the gate below is this verifier's.

## Fixes

### § genCondOperands745v (R11V745_CONDOPERANDS_OFF)

Golden writes one parentless operation per evaluated generate condition.
That operation holds BOTH reduced operands in source order:

- A shared value (an array element, or a whole struct parameter of the
  module or of a package) is reparented to the last operation that read it.
- A literal is a fresh constant at its own span.
- A generate-local struct localparam is a fresh copy of that scope's value,
  rooted at the reference span.

The implementer's binary gave each read its own one-operand operation; N/n04
had two separate operations. With the fix, the orphan-operation text equals
golden's on all 146 implementer cells and on both rows, in both modes.

The law abstains, giving the implementer's shape, when a condition is not a
binary operation or has an operand it does not model:

- a cast pattern (V/v04);
- an override pattern copied per evaluation (V/v08);
- a member select (V/v10);
- a packed array element (cases6 h01).

The abstention spreads to every condition that shares a value with an
abstaining one.

Cases (equal in both modes): tests/probe/v11u745repro/cases/V, 12 cases.

### § patCatMemberCallRead745v (R11V745_CATMEMBERCALL_OFF)

§ patCatMemberTsOnRead745 counted only a select in a parameter's own
initializer. Golden also keeps the member typespec when the parameter calls a
function whose body selects the member:

- M/m06 `G = gm(F)`, where gm returns `s.M`: golden keeps the typespec. The
  implementer's binary dropped it (a BREAK), and the fix gives the base's
  bytes.
- M/m11, where gm returns `s.E`: golden drops it, and the law still does.

### § genLpLitCaExprAbstain745v (R11V745_LITCAREAD_OFF)

§ genLpLiteralValueForm745 parents the localparam's value at the param_assign
of the first scope copy. That makes the copy reachable. Its continuous
assignment holds our unfolded read (`8'(D)`: operation 4:16, ref_obj D,
integer_typespec), while golden's copy holds the folded constant. That is 2
objects golden never writes per instance, in the elaborated mode (L/l01, l02,
l03, l05, l06, l10, l12, l13).

The law now abstains, giving the base's bytes, when a continuous assignment
of the block reads the localparam inside an expression. Pair:

- L/l14 `assign q = D` keeps the law and is equal.
- L/l01 `assign q = 8'(D)` abstains.

## Switch-off identity (203 cells x 2 modes)

- `R11U745_OFF=1` gives the base's bytes on all 406 runs.
- `R11V745_OFF=1` gives the implementer's bytes on all 406 runs.
- Each R11V745 switch alone moves only its own cells.
- Over tests/probe/v11u740repro and r11u736repro (66 cases x 2 modes), both
  `R11U745_OFF=1` and the pass on give the base's bytes.

## Residues

| Cell | Mode | Residue | Status |
|---|---|---|---|
| V/v04 | both | operand is a cast pattern | abstains |
| V/v08 | both | operand is an override pattern copied per evaluation | abstains |
| V/v10 | both | member select | STRICT_NOTEQUAL endcol, as on the base |
| V/v06 | both | Surelog `===` bug | see below |
| K/k03 | both | `'{default: 0}` | struct law abstains; nearer golden: path distance 92 to 76 |
| K/k07 | both | a member read through a parameter cast | none |
| L cells with an expression read | both | see § genLpLitCaExprAbstain745v | base bytes; l09 and the default mode of every L cell already wrote the unfolded copy on the base |
| M/m07-m10, m12-m14, m16 | both | not equal for causes older than the pass | each nearer golden |
| cases6 h02 | both | Cat = {4'(i),8'hA5}: golden BIN 12'b, ours UINT | older than the pass |
| cases6 h03 | both | `ref_typespec work@top.u0.g.F` under the untyped F | older than the pass |

## Surelog bug (not filed)

The minimal source is
`localparam logic [3:0] A = 4'd5; if (A === 4'd5) begin : hit ... end else begin : miss ... end`.
Surelog elaborates `miss`; the same happens for `4'd5 === 4'd5`. With `==` it
elaborates `hit`. Under IEEE 1800-2017 11.4.5 the result is 1, so `hit` is
the right block.

## Predicted movers of the gate (written before it ran)

- **surelog:** StructPatternCompare, default and testflags: CONVERSION. Tnoc:
  its content moves but its verdict stays CMP_NOTEQUAL.
- **uhdm2rtlil:** struct_param_compare_genif, default and testflags:
  CONVERSION.
- **probe:** only-fresh: the implementer's 115 cases plus this verifier's 26
  (tests/probe/v11u745repro), all EQUAL. No other probe case moves its
  verdict.
- **svtests:** no mover.

## Landing check (master, land-change 1a)

The verified patch was written on the head before pass 749 and is
landed on the head after it. The three-way merge left one file to
resolve, `src/law/LawState.h` (both passes append their state;
every section kept); the line counts of all six sources equal the
patch's. On the landing binary, against the control binary of the
head, both modes, every run exits 0:

- The 199 cases of this pass (implementer's and verifier's, equal
  and residue): the landing binary gives the verified binary's
  bytes on every one, in both modes.
- Both rows read STRICT_EQUAL in both modes (struct_param_compare_genif
  2668 and 2641 objects, StructPatternCompare 2892 and 2877).
- One pair cell of each of the thirteen laws: twelve read
  STRICT_EQUAL in both modes (one of them equal on the control
  too), `m06` (a member read through a function) gives the
  control's bytes as the verifier's fix intends.
- Three held-out cells of the master (`landing/z01` to `z03`:
  generate conditions over elements of a struct array parameter;
  struct localparams of generate blocks; literal forms of generate
  localparams): not equal before and after. By the count of object
  keys every one is nearer golden (517 to 516, 367 to 157, 102 to
  94 keys in the default mode); no reached key stands above
  golden's and the control's count. Each holds fewer objects of
  golden in one key than the control (`ref_typespec ^constant` 16
  to 15 of golden's 19; `operation 6:25 ^param_assign` 5 to 3 of
  7; the range constants `2:18` and `2:20` 14 to 10 of 18): the
  verifier read each of them (item 4 of its report): a control-only
  object, or golden's object moved under golden's parent, and no
  comparator reads any of them. `z03` stands further by the
  multiset of dump lines (408 to 460) while its dump difference
  falls (832 to 684 lines): its first divergence, a `ref_typespec`
  of ours under the untyped localparam `F`, is the control's.
- Eight held-out cells of passes 748, 750 and 751 (member reads in
  ranges, constant function calls, assignment targets in ancestor
  blocks, class typedefs): the control's bytes in both modes.
- On both rows one key stands above golden's count: `ref_typespec
  ^operation` (29 in golden, 31 in ours, default mode). The two
  extra references (`work@dut.u0`, `work@dut.u1`, parent the
  operation 15:43 to 15:100) are the control's: it writes the same
  two, no object holds them and no comparator reads them. A named
  leftover of the base, not of this pass.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. Conversions: StructPatternCompare (Surelog suite) and
struct_param_compare_genif (uhdm2rtlil suite), each in both gate
modes. Probe: 141 new cases, all EQUAL; no older case moved. No
sv-tests and no downstream verdict moved. One change that is the
machine's: Earlgrey_0_1 with the test's flags read TIMEOUT (our
binary's run passed the harness limit beside four agents' work);
run again alone it ends in 165 s and gives the control sweep's
bytes (the same md5), so its verdict is the control's, CMP_NOTEQUAL,
and the baseline row stays. Content scan against the control
sweep: the two converted rows in both modes, Tnoc of the Surelog
suite in both modes and `generated/tnoc` of sv-tests (their bytes
move, their verdicts do not: no reached key above the control's
and golden's count, verifier's item 8), the 141 new cases, and
nothing else.
