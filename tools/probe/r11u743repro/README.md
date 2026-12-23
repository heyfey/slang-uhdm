# Pass 743 (implementer): FuncStructVal

Base: 7e30561d5.  Target: the Surelog suite row FuncStructVal, CMP_NOTEQUAL in
both gate modes on the base (default `--single-unit`; testflags `--elabuhdm
--single-unit --nobuiltin`).  FuncStructValSimple (equal on the base) is the
control.  No independent verifier has run on this pass yet.

**Result: FuncStructVal reads STRICT_EQUAL in both modes** (default 20974
objects, testflags 41424; uhdm-cmp and uhdm-strictcmp both exit 0).
FuncStructValSimple stays STRICT_EQUAL.

## Chain of divergences

Direction: golden (Surelog) first, ours second.

| Mode | What differs (first divergence first) | Cause | Law |
|---|---|---|---|
| both | 1. the package `config_pkg::cva6_cfg_t` member leftovers of `build_config` (VLEN, PLEN, ASID_WIDTH, ModeW, ASIDW, PPNW, MODE_SV, SV, NrWbPorts, FLen, IS_XLEN32/64): golden the elaborated body's own literal arm (`499:39` UINT:32 size 64, parented at the conditional), ours a fresh INT/64 without a span | UHDM v1.96 reduceExpr's vpiConditionOp arm (ExprEval.cpp:5493-5541, UHDM #1170) hands the selected arm back when it is a sized constant; our model still wrote the v1.87 INT/64 | § ternaryLeftoverTakenArm743 |
| both | 2. members written from an initialized local (`bit IS_XLEN32 = ... ? 1'b1 : 1'b0; cfg.IS_XLEN32 = IS_XLEN32;`, `int unsigned W = $clog2(...)`): golden the local's stored constant carrying a reference to the local's declared typespec, ours untyped | setValueInInstance's local arm (ExprEval.cpp:8270-8290) attaches the variable's typespec to a stored constant that has none, and a read hands that object back | § localReadLeftoverStamp743 |
| both | 3. `ICACHE_USER_LINE_WIDTH`, `DCACHE_USER_LINE_WIDTH` (a conditional taking the formal arm), `LOG2_INSTR_PER_FETCH`, `INSTR_PER_FETCH` (a `$clog2` or division arm): golden the caller's pattern element, a fresh UINT, an INT | the taken arm's leftover is what the arm leaves written alone | § ternaryLeftoverTakenArm743 |
| both | 4. (strict, 624 objects) the ref_typespec of every member leftover that is a CAST element of the caller pattern (`FPGA_EN: bit'(CVA6ConfigFPGAEn)`): golden full name `cva6_config_pkg`, ours none | § leftoverSrcMemberTs570 names the copy's reference after the pattern operation's reference; a cast element's operation is not reachable and the base wrote an empty name; golden names it as the element's own tagged_pattern reference | § castLeftoverRefNameFromTaggedPattern743 |
| testflags | 5. (strict, 2 objects) the module parameter's struct copy, member SV (`cfg.SV = (cfg.MODE_SV == ModeSv32) ? 32 : 39`): golden 603:54-56, ours 603:14-61 | UHDM's elaborator folds that conditional in the elaborated body (its condition reads the built struct) to the same arm object and moves its span to the conditional's; golden's copy is a clone made before that; ours shared the object | § moduleCopyKeepsArmSpan743 |
| | after: STRICT_EQUAL both modes | | |

## § ternaryLeftoverTakenArm743 (src/ParamEmit.cpp, `memLeftLeaf743` and the stamp and drain sites; switch R11U743_TERNARM_OFF)

The member leftover of a member-by-member builder whose right side is a
conditional is the leftover of its taken arm.  The taken arm is decided by
slang's evaluation of the condition with the call's arguments and the
builder's initialized locals bound; a condition that reads anything else (the
struct being built, `cfg.MODE_SV`) is decided by the member's folded value
when exactly one literal arm holds it, and abstains otherwise.  A literal or
enum arm leaves the elaborated body's own constant (found at the literal's
start in the emitted right side); a formal member read leaves the caller
pattern's element (§ r10fsv2 L1); any other arm leaves what it leaves written
alone (`$clog2` UINT, `/` INT).  Nested conditionals, unsigned casts and
implicit conversions are walked; a one-bit cast is a leaf; any other cast
abstains.  Grid tests/probe/r11u743repro/cases/T (true and false arm, the arm
kinds literal, sized binary, sized decimal, enum, `$clog2`, division, formal,
nested, equal arms, a local or a bit-formal condition, a condition over the
built struct) and H (two instances, a generate loop of three, two calls, no
caller).

Abstentions (tools/probe/r11u743repro/cases): `T/t13_fill_arm`, a fill arm
(`'1`): golden stamps the fill's `BIN:1` of size -1 and the parameter's value
assembles it as ONE bit (X reads 1, where the LRM's fill of an `int unsigned`
member, 11.3.3 and 5.7.1, is 32'hFFFFFFFF): not the LRM's value, the base's
bytes kept.  `M/m01_t01_modfn`, the builder a module function (no package body
listing to share): the base's bytes.

## § localReadLeftoverStamp743 (src/ParamEmit.cpp, src/StmtEmit.cpp records; switch R11U743_LOCALSTAMP_OFF)

A member written from an initialized local of the builder leaves the local's
stored constant, and a constant without a typespec carries a reference to the
local's declared typespec (the innermost local of a chain).  Grid
tests/probe/r11u743repro/cases/L: a literal, a conditional (int and bit), a
`$clog2`, an addition, a formal read (keeps the element's own typespec), a
chain of two locals, an unsigned cast of the read; l11 and l12 the same values
written directly.

Abstention: `L/l06_two_writes` (the local written again in the body): golden
is the last write's literal stamped; the law does not model writes after the
initializer and keeps the base's bytes.

## § castLeftoverRefNameFromTaggedPattern743 (src/ParamEmit.cpp, § leftoverSrcMemberTs570's fallback; switch R11U743_CASTREFNAME_OFF)

When the leftover is a copy of a caller pattern element whose pattern
operation is not reachable (a cast element, `RVC: bit'(P)`), the copy's
reference takes the full name of the element's own tagged_pattern reference
in the elaborated listing (`cva6_config_pkg`), where the base wrote none,
when the call's argument names the pattern package-scoped (`pk::P`).
Cases P/p01 (a plain read), P/p02 (through a conditional arm); also converts
tests/probe/r11u242repro/cases/F/f03 and f05 (STRICT_NOTEQUAL fullname on the
base, both modes).  Abstentions: `P/p03_cast_bit_modpat`, the caller pattern
held by a module: the base's bytes (another cause stands there); an argument
written as a bare imported name (tests/probe/r11u167repro/cases/pc/c10 and
r11u151struct/cases/D/e02_mod_import_call, `mk(B)` under `import p::*`):
golden names the reference after the reading scope (`work@top`); the first
gate of this pass wrote the package's name there (one line further from
golden on both rows, the content scan's finding) and the law now abstains,
keeping the base's empty name.

## § moduleCopyKeepsArmSpan743 (src/ParamEmit.cpp `moduleCopyArmSpan743`, called from uhdm_main.cpp after the elaborator; switch R11U743_ARMCOPY_OFF)

A module parameter's own struct copy whose member shares a body arm that
UHDM's elaborator re-spanned afterwards takes a field copy with the span the
arm had when it was stamped, parented at the member, as golden's clone is.
Fires only in the --elabuhdm view, only when the span moved: T/t19 and t20
(the condition reads the built struct), with t01 beside them (the condition
reads the formal: no move, the share stays).

## Residues

- `H/h_t01_pkg`, `H/h_l01_pkg`: the call held by a package localparam.  The X
  leftover now equals golden's; the cell stays CMP_NOTEQUAL on another cause:
  the module's `hold_pkg::CVA6Cfg.FETCH_WIDTH` read (golden's hier_path value
  against ours), as on the base.
- `L/l06_two_writes`, `M/m01_t01_modfn`, `P/p03_cast_bit_modpat`,
  `T/t13_fill_arm`: abstentions above (the base's bytes).
- § memLeftReadEnc's model of a read `P.M` of a stamped member elsewhere still
  writes the v1.87 encoding for a conditional member; no row of the grid or
  the target reaches it.

## Surelog bug

Fill arm (`T/t13_fill_arm`): `cfg.X = (CVA6Cfg.W == 32) ? '1 : '0;` with X an
`int unsigned`; golden's elaborated parameter value has X = 1 (the size -1
`BIN:1` assembled as one bit); LRM 1800-2017 5.7.1 and 11.3.3: an unbased
unsized `'1` sets every bit of its context, 32'hFFFFFFFF.

## Checks

- Grid, both modes, binary of this pass: every case under
  tests/probe/r11u743repro reads STRICT_EQUAL; every abstention case gives the
  base's bytes (pn=SAME) except h_*_pkg (X now golden's).  Every run exits 0;
  slang and Surelog logs clean.
- Switch-off identity: with the four switches off, the output equals the
  base's bytes on every grid case, FuncStructVal and FuncStructValSimple, both
  modes (94 runs).
- Neighbouring passes' probe cases (736, 737, 738, 570, 272, 714, 302, 242,
  497; 330 cases, both modes) against the base's bytes: only r11u242 F/f03 and
  F/f05 move, both STRICT_NOTEQUAL to STRICT_EQUAL.

## Predicted movers (written before the gate)

- surelog: FuncStructVal converts in both modes.  Content may move, without
  leaving their status, on open rows with a package struct builder:
  StructParamFuncBodyFieldCompare, StructParamPatternInitCast.
  FuncStructValSimple stays equal.
- uhdm2rtlil: content may move on struct_param_* and cva6_equiv rows that
  call cva6's `build_config`; no status change predicted.
- probe: r11u242 F/f03, F/f05 may read as conversions if the gate's baseline
  holds them not equal; otherwise no move.

## Gate (probe, surelog, uhdm2rtlil; the delivered binary)

Exit 0.  probe `regressions=0 conversions=10 changes=3 only-fresh=39`;
surelog `regressions=0 conversions=2`; uhdm2rtlil `regressions=0
conversions=0`.  Surelog conversions: FuncStructVal default and testflags, as
predicted.  Probe conversions beyond the prediction: r11u242 F/f03, F/f05 (the
cast-reference name), r11u169 ml/m09, r11u218dec RS/r07_member_reread and
r08_both, r11u232 OL/ol12, r11vu3 vK, v11u232 LX/lx00, lx01, lx03 (all
NOT_EQUAL to EQUAL); changes r11u210 M/m03, r11v169 ml/mb12, v11u232 LX/lx04
(NOT_EQUAL to STRICT_NOTEQUAL; order-free dump distance to golden 250 to 246,
181 to 179, 3516 to 3225, no line that neither golden nor the base has).  The
39 new cases read EQUAL.  Content scan against the base's control sweep:
besides the rows above, LX/lx02 (open, 3512 to 3217 toward golden, nothing
foreign) and r11u123canon t07_nested_struct_dag16 (RAW_STRICT_EQUAL, bytes
only); no uhdm2rtlil row moved.

The generator of the grid is gen/mk.py (it writes every cell into one tree;
the cells were then split by result between tests/probe and tools/probe).
