# v11u591repro — verification of pass 591

Verifier of pass 591 (tools/probe/r11u591repro). Base dfc66df37 (branch
dev/slang-v12.2-surelog-v1.94-uhdm-v1.94-uhdm2rtlil-v0.71.2). slang v12.2,
Surelog and UHDM v1.94, uhdm2rtlil v0.71.2. Direction: LHS / `-` / golden =
Surelog v1.94, RHS / `+` = ours. EQ = uhdm-cmp equal and STRICT_EQUAL; SNE =
uhdm-cmp equal, strict differs; NE = uhdm-cmp differs.

The held-out grid (tools/probe/v11u591repro/cases, 199 cells) was written
from the construct's axes before the implementer's cases were read. A cell
is judged by what the patched binary changes against pristine (the dump
diff P/N) and whether each changed object is golden's at that place.

## Verdict per law

| law | verdict | fix (switch) |
|---|---|---|
| § timeTsBits64Prop591 | ACCEPT | none |
| § timeTsBits64Lhs591 | ACCEPT | none (the select clause re-measured on a one-line pair, V/l20 / V/l21) |
| § timeTsBits64Net591 | ACCEPT | none |
| § timeTsBits64Param591 | ACCEPT | none |
| § realTsBits64Param591 | ACCEPT | none |
| § realTsBits64Prop591 | ACCEPT | none |
| § clsPropOpTimeLitDecompile591 | ACCEPT | none |
| § floatLhsBits64Copy591 | ACCEPT | none |
| § elemBits64RealTime591 | ACCEPT-WITH-FIX | the time arm abstains on a FIXED array of the `time` keyword built by emitArrayVar (module, interface, program, generate): R11V591_MODTIMEARR_OFF |

`R11V591_OFF=1` drops the fix (the implementer's bytes); `R11U591_OFF=1`
drops the nine laws and the fix (the pristine bytes).

## What broke and the fix

§ elemBits64RealTime591 sized the based literals of `time a [2] = '{4'h1,
4'h2}` at 64 in a module. Golden v1.94 writes a fixed array of the `time`
keyword at module scope as an `array_net` with a net-declaration
`cont_assign` whose operands keep their own size (4; an unsized `'h1` keeps
-1), and drops the initializer of a concatenation or in a program. Pristine
wrote 4 / -1 there (the older § elemBitsByExprEvalSize460v's time abstention);
the law wrote 64 at the same span: an object value golden does not have, in
cells that were already not equal for the array_net shape (the
implementer's residues E/e06 and T/t18 among them). Boundaries on golden
(one property each, all `module dut(output logic [63:0] o); ... assign o = 0;`):

| pair | property | golden size |
|---|---|---|
| V/et11_mod_time_fixed / V/et12_mod_time_dyn | `[2]` vs `[]` | 4 vs 64 |
| V/et11_mod_time_fixed / V/et13_mod_time_td | `time` vs a typedef of `time` | 4 vs 64 |
| V/et11_mod_time_fixed / V/et16_mod_rt_fixed | `time` vs `realtime` | 4 vs 64 |

Fix: `modTimeKwFixedArr591v()` (src/law/LawState.h) is set by
emitArrayVar (src/TypeEmit.cpp) for the initializer of a fixed unpacked
array whose element is the `time` keyword; the time arm of
basedLitElemW460v then abstains (the older law's answer, pristine bytes).
Cells after the fix: et11 et14 et15 et17 and the implementer's E/e06 T/t18
equal pristine's bytes; et12 et13 et16 keep the law.

## Reproduction

- Patched binary built from the implementer's patch at dfc66df37: md5
  identical to the implementer's frozen binary (ce4b36cc...).
- Implementer's 91 grid cells: 23 EQ -> EQ, 26 NE -> EQ (all under
  tests/probe/r11u591repro), 42 NE -> NE (all under tools/probe); as reported.
- 28 probe targets: 26 NE -> EQ, a06_mp_ordered_two and f07_forever_break
  unchanged (bytes identical to pristine), as reported.
- The boundary pairs of CLAUSES: each pair's sources differ in one property,
  except t05 / t39 (t39 adds a second `assign t[63:32] = 0`): re-measured on
  V/l21_time_whole_ctl / V/l20_time_sel_only (`t` vs `t[31:0]`, one line):
  golden clones at the whole left side, keeps the definition's constant at the
  select; both EQ on the verified binary.

## Switch identities (byte comparison of the .uhdm, verified binary)

- `R11U591_OFF=1` = pristine on all 328 cells (91 implementer grid, 28
  targets, 209 held-out), except two held-out cells (CP/co14_time_shift,
  CP/cp36_pkg_timeunit) whose PRISTINE bytes differ run to run (dumps
  identical, no law fires: an older nondeterminism, not this pass).
- Each of the nine switches alone (the check the implementer did not run):
  on the 164 cells where exactly one law fires (53 implementer / target
  cells, 111 held-out) that switch gives pristine bytes and each of the
  other eight the verified bytes. On the 11 cells where § realTsBits64Param591
  and § floatLhsBits64Copy591 both fire (fl_real_1p0e10, fl_realtime_1p0e10
  and 9 held-out FL cells) each switch alone gives a third output and the
  two together give pristine bytes.
- `R11V591_MODTIMEARR_OFF=1` (or `R11V591_OFF=1`) changes exactly the 10
  fixed-`time`-keyword array cells and gives the implementer's bytes there.
- Older laws taken over (R11V578_TIMELHS_OFF, R11V585_TIMENET_OFF,
  R11V572_ATOMTIME_OFF, R11V582_FLOATLHS_OFF's realtime share,
  R11V460_ELEMBITS_OFF's real 32 / time abstention, § classPropTimeLitInit2's
  time arm): the diff edits none of them in place (each new arm is an
  `if (lawOn(591, ...))` beside the older code, which stays), and with the
  new switch set the older law's bytes come back (tt04 tt25, l10_timenet,
  AT a02 at01 at03 at04 at05, fl_realtime, e01 e03, t01: switch = pristine).

## Held-out grid (tools/probe/v11u591repro/cases; EQ cells under tests/probe/v11u591repro/cases)

Axes: target type (time, realtime, real, shortreal, int, byte, shortint,
bit [7:0], logic [3:0], logic [63:0], longint, a typedef of time / realtime /
real, queue, dynamic, associative, 2-D, struct member); site (class property
static / rand / const / local, class in a package, in `$unit`, in a module,
parameterized class; module / interface / program / generate continuous
assign; output port; net declaration with delay, `tri`, two declarators, in
generate and interface; `parameter` / `localparam`, overridden by instance and
by `defparam`, in a package, interface, generate, class parameter; module /
package variable, function local, task and port default, procedural
assign, constructor); literal (time literal in s ms us ns ps fs, fixed point
`1.5ns`, `0ns`, negative, parenthesised, cast, ternary, `1step`; based literal
hex oct bin dec, sized below / at / above 32 and 64, unsized, signed, `'1`,
x digit; real literal `2.0` `2e0` `1.5` `1.0e19` `1.0e20` 2^31 2^32, negative,
integer, hex, expression, `$clog2` call, reference, cast); operation around
the literal (binary on each side, + - * / << >, unary, ternary, nested);
timescale (none, `timescale`, `timeunit` / `timeprecision` in module and
package, 1ps/1fs, 1ms/1us).

Cells where a law fires (dump P != N), held-out: 120 (111 one law, 9 two
laws). For every one the objects the law changes are golden's at that place
(no golden/ours mismatch line that pristine did not have), except: the
module `time` fixed arrays fixed above; EL/el07 and V/el27 (a 65- or 68-bit
literal in a real array: golden keeps 65 / 68, pristine 32, law 64; the int
twin V/el26 is golden 68 against pristine 32, the older law 460's gap for a
literal wider than 64 bits: residue); FL/fl09 (the copy's typespec
reference names ours real_typespec where golden has a time_typespec for
`realtime`: the older realtime-typespec residue); RP/rp25 (value and size now
golden's, the INT/UINT const type older).

Coverage on the held-out grid: cells where golden shows the v1.94 answer
(a decompile or a 64-bit size from a real / time / realtime typespec);
fires = the law reproduces it there (strictly EQUAL or the objects it
changes are golden's), gaps = golden shows it and no law fires:

| law | fires | EQ after | gaps (residue cases) |
|---|---|---|---|
| § timeTsBits64Prop591 | 22 | 21 | 0 at a direct literal (operations: cp19 cp20 cp22 cp23 co10, queue cp29 are no law's) |
| § realTsBits64Prop591 | 4 | 3 | cp20 (negative: an operation) |
| § clsPropOpTimeLitDecompile591 | 13 | 11 | co09 (`real` property operation), co10 (unary) |
| § timeTsBits64Lhs591 | 9 | 9 | l03 (realtime port), l06 (generate), l08 (program), l11 (hex), l14 (`real` left side), l18 (typedef realtime) |
| § timeTsBits64Net591 | 8 | 7 | n05 (interface), n06 (hex) |
| § timeTsBits64Param591 | 6 | 5 | tp08 (negative), tp13 / tp14 (realtime / real hex: `64'h5`), tp17 (defparam), tp18 (package) |
| § realTsBits64Param591 | 31 | 23 | rp06 (1e20 -> UINT:0), rp09 (integer), rp10 (hex), rp20 (`$clog2`), rp22 (package), rp24 (class parameter), rp26 (generate), fl15, fl16, fl20 |
| § floatLhsBits64Copy591 | 9 | 4 | fl21 (interface: shares), fl13 (typedef realtime: shares) |
| § elemBits64RealTime591 | 23 (after the fix) | 16 | el22 (package), el24 (localparam), el25 (function local), et03 (package time) |

Coverage overall (summed per law): 125 law cells where the law reproduces golden's answer, against 32 named gap cells plus 6 class-property operation / queue cells no law addresses: 125 / 163 = 77%.

## The common rule, and the sites still open

Golden v1.94 has ONE rule behind the nine laws: `ExprEval::size` answers 64
for a `real_typespec` and a `time_typespec` (`time`, `realtime`), so every
`adjustSize` on such a typespec now acts as on a 64-bit integral one (UINT:
mask 64 + decimal decompile; HEX: `64'h`; size 64), and a `shortreal`
stays 32. The nine laws are nine sites where ours models that answer
separately (wholeRealBits582, basedLitElemW460v, the class-property
time-literal arm, caTimeLitRhsLiteral578's time abstention,
ndaTimeLitDecompile585's time abstention, § atomTypedLitElabAdjust572's
time arm, caWholeRealParamCopy582). Each predicate is a boundary golden
shows (CLAUSES) or a named abstention, not a test's shape, and each adds
nothing golden lacks after the fix; but the rule is not stated once: the
gaps above (interface / program / generate assigns, package parameters,
integer and hex values into a real parameter, a real left side, a
localparam real array) are the same rule at sites no law covers. A single
law would sit where ours answers `Bits(ts)`: ExprEmit's
surelogTsBits / noInstTsBits64 (real 32, time 64 today), wholeRealBits582,
basedLitElemW460v and srlgAdjustSize's width input, all reading one helper
`surelogBits594(type)` = 64 for real / time / realtime, 32 for shortreal.

## Residues (tools/probe/v11u591repro/cases)

92 cells (117 EQ cells are under tests/probe/v11u591repro with LAW files).
Ranked by count, first differing object after the pass:

1. The gap cells of the coverage table (38): the same 64-bit answer at a
   site no law covers (operations in a class initializer, interface /
   program / generate assigns, package parameters and arrays, integer and
   hex values into real parameters, a `real` left side).
2. realtime / shortreal typespec kind (golden time_typespec /
   short_real_typespec, ours real_typespec or real_var), with the law's
   objects golden's: cp34 el01 fl09 fl10 fl18 fl19 rp14 rp15 s08 tp13 l15
   et08 (12).
3. A typedef'd type's alias listing in the tail (golden lists the typedef
   typespec): cp35 el17 rp13 tp19 fl13 et07 et13 (7).
4. A fixed array of the `time` keyword at module / interface / program /
   generate scope: golden's array_net with a net-declaration cont_assign
   (literals at their own size after the fix): et02 et04 et09 et10 et11
   et14 et15 et17 et18 (9).
5. A literal wider than 64 bits in an element (golden keeps its own width;
   the older law 460's gap): el07 el27 el26 (3).
6. Older, untouched by the pass: class bare-decimal operand masks (co11
   co16), net type (n08), ref chains (rp12 fl17 fl20 rp22), INT const type
   (rp25), struct / associative / indexed patterns (el09 el12 el23),
   module time variable without vpiExpr (s01), function local (s02), port
   default (s04), struct member (s05), cast / ternary forms (l09 l17 rp18
   rp19 tp03 tp12), and CP/cp24 (`1step`: Surelog writes no database).


## Gate (verified binary, four stages per the master: probe surelog uhdm2rtlil svtests)

One run of tests/sweep.sh over the four stages (the downstream stage runs
in the master's landing gate), exit 0:

    probe       regressions=0 conversions=119 changes=0 only-fresh=166 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers equal the implementer's: the same 119 probe conversions;
RealLiteralSeparators default and testflags (CMP_NOTEQUAL -> CMP_EQUAL);
only-fresh 166 = 49 cases of r11u591repro + 117 of v11u591repro.
uhdm2rtlil rows whose database moved while the verdict stayed not equal
(pristine against verified, uhdm-dump compared, 622 not-equal rows):
realexpr and real_param_condition, both modes (a whole real parameter's
size 32 -> 64; no mismatch line against golden that pristine did not have);
every other row's dump is pristine's.

## Landing check (master, land-change 1a)

The patch was rebased on passes 588, 589 and 590 (every pass appends a
section at the end of src/law/LawState.h; all are kept).

Pairs rerun on golden v1.94, reading the constant the clause is about
(value / size / decompile) in golden, in the base binary and in the landing
binary:

| pair | golden | base | landing |
|---|---|---|---|
| T/t01_cls_time_lit / T/t04_cls_longint_lit | UINT:5 size 64 decompile `5` in both | the time property's constant has no decompile | golden's, both |
| T/t10_par_time_hex / T/t13_par_longint_hex | HEX:5 size 64 decompile `64'h5` in both | the time parameter's decompile is `4'h5` | golden's, both |
| E/e01_arr_real_hex / E/e04_arr_shortreal_hex (residue) | the element HEX:2 size 64 / size 32 | size 32 in both | golden's, both (e04 keeps the base's bytes) |
| V/et16_mod_rt_fixed / V/et11_mod_time_fixed (residue) | the element size 64 for realtime / the literal's own 4 for the `time` keyword | 4 in both | golden's, both (et11 keeps the base's bytes) |

Held-out cells (cases/landing, 24): the spelling of the literal and the
declaration around it, which the two grids vary least: an underscore in the
literal, parentheses, a unary minus, two declarators in one declaration
(property, net, parameter), a fraction into realtime, seconds and
milliseconds, protected / local / static const properties, a derived
class, a parameterized class, a package with timeunit, a sum of two
literals, a ternary, a module with timeunit, based literals into a time
parameter and localparam, a real exponent, a real parameter in an
interface and in a package, a real copy under an override, a realtime
left side, real and time arrays in a class.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 19 |
| not equal on both, closer (t15, two net declarators) | 1 |
| the landing binary writes the base's bytes (t03 unary minus, t13 ternary, t20 package parameter read: sites no law covers) | 3 |
| slang rejects the source (t11) | 1 |

In all 23 compiled cells every line the landing binary adds is one golden
has, and no line golden has is removed.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 119 conversions and 166 new cases, all EQUAL; Surelog suite
RealLiteralSeparators EQUAL in both modes; no uhdm2rtlil and no sv-tests
verdict moves. Downstream: realexpr goes from EQUIVALENT to IDENTICAL; no
verdict moved away.

Databases that moved bytes against the control with the verdict unchanged:
realexpr and real_param_condition of uhdm2rtlil (four dump lines change
count in each, three toward golden and the fourth the file's own name;
distance to golden 297 -> 293 and 248 -> 246), and the UVM tests of the
Surelog suite (BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM) and
the 153 UVM rows of sv-tests, whose first difference was the time literal's
decompile and is now a later object (the implementer's scan: 125 rows at an
`io_decl` of uvm_policy::push_active_object, 17 at another io_decl, 10 at a
ref_var of uvm_default_factory::set_inst_alias, 1 at a constant). The UVM
databases are too large to read line by line and were not.
