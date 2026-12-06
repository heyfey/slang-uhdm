# r11u592repro: census head "constant / constant, `vpiSize`, golden-only" of the Surelog v1.94 pin move (implementer pass 592)

Rebased on the head that holds pass 591 (b581f3587, branch
dev/slang-v12.2-surelog-v1.94-uhdm-v1.94-uhdm2rtlil-v0.71.2; the first
version of this pass was measured on dfc66df37). Matrix slang v12.2,
Surelog / UHDM v1.94. Direction in every diff: LHS / `-` / golden =
Surelog v1.94; RHS / `+` = ours. No independent verifier has run on this
version of the pass yet.

## What v1.94 changed

UHDM commit 4a0a175 "ExprEval::size: real and time are 64 bits" (#1216):
`ExprEval::size` of a `real_typespec` answers 64 (was 32) and a new
`time_typespec` arm (`time`, `realtime`) answers 64 (none before: invalid);
`short_real_typespec` stays 32 (templates/ExprEval.cpp:1486-1499 at
v1.94). Every `CompileHelper::adjustSize` and every pattern / `$bits` walk
that reads `Bits()` of such a typespec moved. Pass 591 (landed) states the
rule at nine sites; this pass states it at the other sites ours models the
answer, with the same two helpers (`realTsBits592`, `realtimeTs64_592` in
src/law/LawState.h), and leaves the sites 591 already holds to 591.

## Laws

| law | switch | rule |
|---|---|---|
| § realTsBits64_592 | R11U592_REAL64_OFF | every site of ours (not held by 591) that modeled `ExprEval::size(real_typespec)` as 32 reads `realTsBits592()`: 64. Plus the one clause where 591's 64 is wrong: the override of an UNTYPED parameter whose default is an integer keeps 32 |
| § realtimeTsBits64_592 | R11U592_TIME64_OFF | a `realtime` (Surelog's time_typespec) is sized 64 where adjustSize or the pattern walk read its Bits and ours wrote the operand's own size |
| § ndaParamReadMask592 | R11U592_NDAMASK_OFF | the parameter-read half of § varInitUintMask414: a whole parameter name at a net-declaration init whose constant reaches the net resize (size 64) has its UINT masked to the net width (`real P = 300.0; wire [7:0] n = P;` golden UINT:44; a longint `10000000000` UINT:0) |

`R11U592_OFF=1` drops the pass: the head's bytes on every cell (below).

### Sites: which law owns the cell

| site (function) | file | owner on this head | older law taken over (its switch) |
|---|---|---|---|
| `wholeRealBits582` (a real parameter's integer Value) | src/ParamEmit.cpp | **591** (§ realTsBits64Param591, R11U591_REALTSBITS_OFF writes 64 first); this pass's arm there is dropped | - |
| the override arm of emitParameters: untyped parameter with an integer default | src/ParamEmit.cpp | **592** (§ realTsBits64_592: back to 32 over 591's 64) | § realTsBits64Param591 at this cell; § ovRealParamValue582 (R11U582_OVREAL_OFF) |
| the IntegerLiteral arm of the elaborated param_assign (`localparam real R = 5`, `= 4'h5`, `= 36'h123456789`) | src/ParamEmit.cpp | **592** (real and realtime; BIN keeps, unsigned HEX decompile `64'h`) | the unnamed arm "a real param keeps the literal's width" |
| the copy of § caWholeRealParamCopy582 (width, realtime share gate) | src/ModuleEmit.cpp | **591** (§ floatLhsBits64Copy591); this pass's arm dropped | - |
| the typedParamRhs integer clone at a real / realtime Lhs | src/ModuleEmit.cpp | **592** | § elabCaConstLhsSized191 (its grow arm reads integral Lhs only) |
| the shared parameter constant (caReuseParamConst9) at a real / realtime target | src/ModuleEmit.cpp | **592** | § elabCaReusesParamValueConst ("a real target never resizes") |
| `caLhsAdjustSize68` | src/ModuleEmit.cpp | **592** | § genvarWholeCaRhsFold68 |
| `caLhsAdjustBind106` | src/ModuleEmit.cpp | **592** | § genCaCastFoldAdjustSize106 |
| `basedLitElemW460v` (pattern element) | src/UhdmExporter.cpp | **591** (§ elemBits64RealTime591 with R11V591_MODTIMEARR_OFF); this pass's arm dropped | - |
| `surelogTsBits` (pattern flatten member) | src/ExprEmit.cpp | **592** | § patFlatUnsizedMemberNoInstWidth64's flatten stamp |
| `srlgBitsRootWidth95` (`$bits`) | src/ExprEmit.cpp | **592** | § bitsSelectIgnoredRootBits95 |
| the net-declaration resize (`ndaParamReadMask592`, new helper) | src/ModuleEmit.cpp | **592** | § varInitUintMask414 (R11U414_VARINITMASK_OFF): its IntegerLiteral predicate gains the parameter-read half |

No older law or 591 law is edited in place; each 592 arm is an `if` on a
592 switch beside the older code.

## Clauses and their evidence

The table is `CLAUSES` (the gate reads it). Each pair differs in the one
property named; golden's value on each side:

| law | clause | pair (golden on each side) |
|---|---|---|
| real | param integer literal sized 64 | PV p09_real_intlit / p25_shortreal_intlit (64 / 32) |
| real | param integer literal: BIN keeps its size | PL l06_real_bin4 / l03_real_oct4 (4'b101: BIN 4 / 4'o5: UINT 64) |
| real | param integer literal: unsigned sized HEX decompile `64'h` | PL l02_real_hex4 / l07_real_shex4 (`64'h5` / `4'sh5`) |
| real | untyped parameter, integer default, real override keeps 32 | PV p37_ov_untyped_intdefault / p38_ov_untyped_realdefault (32 / 64) |
| real | typedParamRhs clone grows | CA c24_real_intparam / c28_shortreal_intparam (64 / 32) |
| real | shared constant grows at a real target | CA c30_real_negintparam / c33_shortreal_negintparam (INT:-3 64 / 32) |
| real | shared constant kind: INT, UINT, HEX, OCT grow, BIN keeps | CA c35_real_hexparam / c37_real_binparam (HEX 64 / BIN 8) |
| real | caLhsAdjustSize68 | CA c40_real_genvar_whole / c43_logic8_genvar_whole (64 / 8) |
| real | caLhsAdjustBind106 | CA c26_real_genvar_cast / c45_logic16_genvar_cast (64 / 16) |
| real | surelogTsBits | ST s15_real_int_ca_named / s16_shortreal_int_ca_named (64 / 32) |
| real | srlgBitsRootWidth95 | BT b05_real_var / b08_shortreal_var ($bits 64 / 32) |
| realtime | param integer literal | PV p26_realtime_intlit / p25_shortreal_intlit (64 / 32) |
| realtime | typedParamRhs clone | CA c31_realtime_intparam / c28_shortreal_intparam (64 / 32) |
| realtime | shared constant | CA c36_realtime_negintparam / c33_shortreal_negintparam (64 / 32) |
| realtime | surelogTsBits | ST s17_realtime_int_ca_named / s16_shortreal_int_ca_named (64 / 32) |
| mask | a parameter read at a net init is masked | NM n41_real_300 / n43_real_3 (UINT:44 / UINT:3, size 8) |
| mask | a parameter whose initializer is a based literal keeps its value | NM n42_longint_big / n47_based_300 |

Abstentions (A, residue cases under tools/probe/r11u592repro/cases):
- a positional struct-variable initializer: golden sizes every element at
  Bits(struct) with or without a real (ST s01 real+int 96, s09 three ints
  96); § unpackedStructVarPosInit420 writes 64: another rule;
- a based literal at a real Lhs or initializer: CA c04_real_based, VI
  v04_real_init_based (golden HEX 64, ours -1: no adjust is modeled there);
- caLhsAdjustBindSymW71 keeps 32 for a real: no cell reaches it (CA c27);
- a `shortreal` parameter with a sized literal: golden sizes it at 32
  (Bits of short_real_typespec), ours keeps the literal's width (PL
  l11_shortreal_hex4, l12_shortreal_dec4): a v1.92 rule as well, not this
  head's;
- the mask: an int, shortreal or based-untyped parameter whose constant
  keeps 32 never reaches the net resize (golden sizes it 8: NM n45, n48,
  n49).

Clauses of the first version that are now 591's and were taken out of this
pass (with their cases): the real parameter Value at 64 and unmasked
(p01/p02, p11/p12), the copy at a real / realtime Lhs (c22/c44,
fl_realtime_3p0), the pattern element of a real / realtime / time (e01 e03
/ e02, the time abstention e11 / e04).

## Grid and coverage

Generators: `mk_grid.py <dir>` (axes: the TYPE real / shortreal / realtime /
time / int / logic; the VALUE whole, negative, zero, fraction, exponent,
separators, integer, sized and based literals, 2^40, 1e10; the PRODUCER
localparam, parameter, untyped, override, defparam, typedef, parameter
from parameter, folded expression, `$itor`, cast, continuous-assignment
Lhs of every const kind, genvar, generate cast, variable initializer,
procedural, port connection, function argument and default, pattern
element, struct pattern member, `$bits`; the LISTING module, generate,
interface, class, package) and, added on this head, the literal form of a
float parameter's initializer (PL: real / realtime / shortreal x `4'h5`,
`'h5`, `4'b101`, `4'o5`, `4'd5`, `36'h123456789`, `4'sh5`, `5`; mk_grid.py names them `<type>_<form>`, the moved cells were renamed l01-l13). Scanner
`scan.py --bin tag=path[,VAR=1] ...` (golden against each binary: the
uhdm-cmp + strict verdict with the md5 of the database, and every constant
(listing, parent, span) whose value / size differs; `sizes.py` reads the
dumps).

Measured on the final binary, pristine = the head b581f3587, over 484
cells: this pass's grid (tests/ and tools/probe/r11u592repro/cases), 591's
grids (tests/ and tools/probe/r11u591repro/cases, tests/ and
tools/probe/v11u591repro/cases including cases/landing) and the PL cells:

| head -> pass 592 | cells |
|---|---|
| EQUAL -> EQUAL | 255 |
| not equal -> EQUAL | 25 |
| not equal -> not equal | 200 (14 of them move toward golden) |
| slang rejects | 4 |
| no golden (Surelog writes no database: v11u591 CP cp24) | 1 |

No cell leaves EQUAL. The databases differ from the head's in 39 cells;
every constant that moved (37 rows) moved to golden's value and size, and
two cells moved a decompile only (TP tp13, tp14: `4'h5` -> golden's
`64'h5`). With `R11U592_OFF=1` the database is the head's, byte for byte
(md5), in all 479 compiled cells and the 99 targets.

Coverage, cells where golden shows the 64-bit answer at a site this pass
owns, and the law reproduces it: param integer literal, real 12/12 (PL
l01-l05 l07, PV p09 p27 p28, RP rp09 rp10, TP tp14), realtime 7/7 (PV p26
and six PL cells; each still differs at the realtime typespec kind,
another cluster); clone 3/3 (CA c24 c31, FL fl16); shared constant 6/6 (CA
c29 c30 c34 c35 c36 c38); site 68 1/1 (c40); site 106 1/1 (c26); flatten
member 2/2 (ST s15 s17); `$bits` 1/1 (b05); mask 4/4 (NM n41 n42 n44 n46);
untyped-default 32 1/1 (p37). Cells golden shows the rule at and no law
reproduces: the abstentions above and the open cells of 591's list below.

### Cells whose database moved (golden / head / pass 592)

| cell | pristine (head) | pass 592 | constants that moved: golden / head / pass 592 |
|---|---|---|---|
| tests:PL/l04_real_hex36 | CMP_NE | EQUAL | param_assign line:2:23: HEX:123456789/64 / HEX:123456789/36 / HEX:123456789/64 |
| tests:PL/l01_real_dec4 | CMP_NE | EQUAL | param_assign line:2:23: INT:5/64 / INT:5/4 / INT:5/64 |
| tests:PL/l02_real_hex4 | CMP_NE | EQUAL | param_assign line:2:23: HEX:5/64 / HEX:5/4 / HEX:5/64 |
| tests:PL/l03_real_oct4 | CMP_NE | EQUAL | param_assign line:2:23: UINT:5/64 / UINT:5/4 / UINT:5/64 |
| tools:PL/l07_real_shex4 | CMP_NE | CMP_NE | param_assign line:2:23: HEX:5/64 / HEX:5/4 / HEX:5/64 |
| tools:PL/l08_realtime_hex4 | CMP_NE | CMP_NE | param_assign line:2:27: HEX:5/64 / HEX:5/4 / HEX:5/64 |
| tools:PL/l10_realtime_unsized_dec | CMP_NE | CMP_NE | param_assign line:2:27: INT:5/64 / INT:5/32 / INT:5/64 |
| tests:PL/l05_real_unsized_dec | CMP_NE | EQUAL | param_assign line:2:23: INT:5/64 / INT:5/32 / INT:5/64 |
| tests:BT/b05_real_var | CMP_NE | EQUAL | param_assign line:3:22: UINT:64/64 / UINT:32/64 / UINT:64/64 |
| tests:CA/c24_real_intparam | CMP_NE | EQUAL | cont_assign line:2:22: UINT:3/64 / UINT:3/32 / UINT:3/64 |
| tests:CA/c26_real_genvar_cast | CMP_NE | EQUAL | ? nospan: UINT:3/64 / UINT:3/32 / UINT:3/64 |
| tests:CA/c29_real_byteparam | CMP_NE | EQUAL | cont_assign line:2:23: UINT:3/64 / UINT:3/8 / UINT:3/64 |
| tests:CA/c30_real_negintparam | CMP_NE | EQUAL | cont_assign line:2:22: INT:-3/64 / INT:-3/32 / INT:-3/64 |
| tests:CA/c31_realtime_intparam | CMP_NE | EQUAL | cont_assign line:2:22: UINT:3/64 / UINT:3/32 / UINT:3/64 |
| tests:CA/c34_real_negbyteparam | CMP_NE | EQUAL | cont_assign line:2:23: INT:-3/64 / INT:-3/8 / INT:-3/64 |
| tests:CA/c35_real_hexparam | CMP_NE | EQUAL | cont_assign line:2:30: HEX:3/64 / HEX:3/8 / HEX:3/64 |
| tests:CA/c36_realtime_negintparam | CMP_NE | EQUAL | cont_assign line:2:22: INT:-3/64 / INT:-3/32 / INT:-3/64 |
| tests:CA/c38_real_octparam | CMP_NE | EQUAL | cont_assign line:2:30: UINT:3/64 / UINT:3/8 / UINT:3/64 |
| tests:NM/n41_real_300 | CMP_NE | EQUAL | cont_assign line:3:18: UINT:44/8 / UINT:300/8 / UINT:44/8 |
| tests:NM/n42_longint_big | CMP_NE | EQUAL | cont_assign line:3:18: UINT:0/8 / UINT:10000000000/8 / UINT:0/8 |
| tests:NM/n44_untyped_300 | CMP_NE | EQUAL | cont_assign line:3:18: UINT:44/8 / UINT:300/8 / UINT:44/8 |
| tests:PV/p09_real_intlit | CMP_NE | EQUAL | param_assign line:2:23: UINT:2/64 / UINT:2/32 / UINT:2/64 |
| tests:PV/p27_real_sized8 | CMP_NE | EQUAL | param_assign line:2:23: INT:2/64 / INT:2/8 / INT:2/64 |
| tests:PV/p28_real_sized40 | CMP_NE | EQUAL | param_assign line:2:23: INT:2/64 / INT:2/40 / INT:2/64 |
| tools:CA/c40_real_genvar_whole | CMP_NE | CMP_NE | cont_assign nospan: UINT:0/64 / UINT:0/32 / UINT:0/64 |
| tools:NM/n46_realtime_300 | CMP_NE | CMP_NE | cont_assign line:3:18: UINT:44/8 / UINT:300/8 / UINT:44/8 |
| tools:PV/p26_realtime_intlit | CMP_NE | CMP_NE | param_assign line:2:27: UINT:2/64 / UINT:2/32 / UINT:2/64 |
| tools:PV/p37_ov_untyped_intdefault | CMP_NE | CMP_NE | param_assign line:1:27: UINT:4/32 / UINT:4/64 / UINT:4/32 |
| tools:ST/s15_real_int_ca_named | CMP_NE | CMP_NE | operation line:4:19: UINT:2/64 / UINT:2/32 / UINT:2/64 |
| tools:ST/s17_realtime_int_ca_named | CMP_NE | CMP_NE | operation line:4:19: UINT:2/64 / UINT:2/32 / UINT:2/64 |
| v11u591repro/cases/FL/fl16_int_p | CMP_NE | EQUAL | cont_assign line:2:22: UINT:5/64 / UINT:5/32 / UINT:5/64 |
| v11u591repro/cases/RP/rp09_int | CMP_NE | EQUAL | param_assign line:2:23: UINT:5/64 / UINT:5/32 / UINT:5/64 |
| v11u591repro/cases/RP/rp10_hex | CMP_NE | EQUAL | param_assign line:2:23: HEX:123456789/64 / HEX:123456789/36 / HEX:123456789/64 |
| v11u591repro/cases/TP/tp13_rt_hex | CMP_NE | CMP_NE | - |
| v11u591repro/cases/TP/tp14_real_hex | CMP_NE | EQUAL | - |

(the realtime PL cells `4'o5`, `4'd5`, `4'sh5`, `36'h123456789` move the
same way and stay not equal at the realtime typespec kind.)

## Pass 591's uncovered cells (v11u591repro README: 36 named; landing t03 t13 t20)

Closed by this pass (head not equal -> STRICT_EQUAL): RP/rp09_int (an
integer into a real parameter), RP/rp10_hex (hex into a real parameter),
TP/tp14_real_hex (`parameter real P = 4'h5`: decompile `64'h5`),
FL/fl16_int_p (an int parameter into a realtime Lhs: the clone at 64).
Moved toward golden, still open: TP/tp13_rt_hex (decompile now golden's;
the realtime typespec kind remains).

Open, by first difference on the pass binary (none is a size this pass's
sites see):
- objects ours does not write at all or writes elsewhere (the listing of
  interface / program / generate / package scopes): L/l06_gen,
  L/l08_program, N/n05_iface, TP/tp17_defparam, TP/tp18_pkg, RP/rp22_pkg,
  RP/rp24_cls_param, RP/rp26_gen, FL/fl20_pkgp, FL/fl21_iface,
  EL/el22_pkg_real, ET/et03_pkg_time, EL/el25_func, landing/t20_real_param_pkg;
- class-property initializers that are an operation (unary, cast,
  ternary, negative, a `real` operation, a queue): CP/cp19_time_neg,
  CP/cp20_real_neg, CP/cp22_time_cast, CP/cp23_time_tern,
  CP/co10_time_unary, CP/co09_real_op, CP/cp29_queue_time,
  landing/t03_unary, landing/t13_ternary (golden's operand constants are
  missing on our side: the operation is not emitted the way golden writes
  it);
- a `time` keyword Lhs or net with a hex literal (L/l11_time_hex,
  N/n06_hex: golden 64, ours 4): `time` is a 64-bit integral type in
  slang, the older laws 578 / 585 keep the literal there, and 591's two
  laws take only a time literal; not a real or realtime site;
- a time literal at a `real` Lhs (L/l14_real_lhs: decompile missing), a
  realtime port net kind (L/l03_rt_port), a typedef of realtime
  (L/l18_typedef_rt, FL/fl13_rtd), `1.0e20` (RP/rp06_1e20, FL/fl15_1e20:
  golden UINT:0), `$clog2` (RP/rp20_clog: golden folds), a negative time
  parameter (TP/tp08_neg), a localparam real array (EL/el24_lparam_arr:
  golden 64 under a `real_typespec` where ours writes `bit_typespec`).

## Targets on this head

Of the 99 probe targets of the first version, 93 are EQUAL on the head
(591 converted them); this pass converts 3 more:
r11u582repro/cases/WR/w08_real_intlit, r11u582repro/cases/WR/w43_real_intlit_lhs8
and v11u582repro/cases/FL/f52_real_lhs_intlit_param (an integer literal into
a real parameter); 3 stay (other rules, first difference unchanged):
r11u564repro A/a34_ovr_dt (`'0` at a type-parameter port, size 1 / 6),
v11u155repro IA/b09 (a function default argument), v11u420repro VT/vt05
(positional struct element at Bits(struct)).

Suites: uhdm2rtlil realexpr default and testflags convert;
real_param_condition's database is the head's (its first difference is a
`Q ? 1'b1 : 1'b0` ternary golden keeps as an operation);
RealLiteralSeparators is already EQUAL on the head. The other census rows
(CastStructMemberSize, CompoundAssignRhsAlias, ibex_cs_registers,
param_string_default_inv, paramod_wide_array_param) are not reals.

## Stages (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=27 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Conversions: the three probe targets above; realexpr default and
testflags. The 27 fresh rows are this pass's cases, all EQUAL. Not run:
sv-tests and downstream (the verifier and the landing gate run them).
Predicted there: no sv-tests status moves (no real parameter initialised
with an integer literal, real clone or `$bits(real)` in a UVM-free row is
known); downstream realexpr is already IDENTICAL on the head.

Pre-existing crash seen on the way (head and pass): `real a; assign a =
'1;` (CA c13_real_unbased) stops slang-uhdm with "std::get: wrong index
for variant".
