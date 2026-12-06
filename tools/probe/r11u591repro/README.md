# Pass 591 (r11u591repro): a time or real typespec is 64 bits for Surelog v1.94

Head of the pin move (Surelog / UHDM v1.92 -> v1.94): both sides write the
constant and golden's has a `vpiDecompile` ours lacks (census5: constant /
constant, `vpiDecompile`, golden-only). Direction everywhere: LHS, `-`,
golden = Surelog v1.94; RHS, `+` = ours.

No independent verifier had run when this README was written (the
campaign's verifier of pass 591 follows).

## What changed in Surelog

UHDM 4a0a175 ("ExprEval::size: real and time are 64 bits", #1216,
`templates/ExprEval.cpp:1490-1499`): `ExprEval::size` answered 32 for a
`real_typespec` and had no arm for a `time_typespec` (default arm:
`invalidValue = true`). v1.94 answers 64 for both. A `time_typespec` is what
Surelog builds for both `time` and `realtime` (`compileTypespec`'s
paNonIntType_RealTime arm); `shortreal` is a `short_real_typespec`, still 32.

`CompileHelper::adjustSize` (`CompileHelper.cpp:4506-4600`) sizes a constant
by `Bits(ts)`, i.e. `ExprEval::size`. With an invalid size it returned the
constant untouched; now it takes its UINT arm (mask to the size, decimal
decompile, size) or its HEX arm (`<size>'h<digits>`). A time literal's
constant is minted bare (`CompileExpression.cpp:782-833`: UINT, size 64, no
decompile), so wherever adjustSize meets a time literal at a `time` /
`realtime` target, v1.94 writes the decompile v1.92 did not: the census
head. At a `real` target the width becomes 64 where v1.92 masked to 32.

Every older law of ours that transcribed the v1.92 answer (time invalid,
real 32) is taken over at its cell by a switched law of this pass; the older
law's code is untouched and its switch still works (with `R11U591_OFF=1`,
or the law's own switch, the output is the pristine binary's, byte for
byte: checked on the 119 grid and target cases).

## Laws

| Law | Switch | Site | Takes over | Rule |
|---|---|---|---|---|
| § timeTsBits64Prop591 | R11U591_TIMETSPROP_OFF | src/UhdmExporter.cpp (class property time-literal initializer, § classPropTimeLitInit2's time arm) | the "adjustSize is a NO-OP on a time_typespec" arm of § classPropTimeLitInit2 | a `time` / `realtime` property's time-literal initializer carries its scaled value as decompile (UVM's `phase_timeout = 9200s` -> `9200000000000`) |
| § timeTsBits64Lhs591 | R11U591_TIMETSLHS_OFF | src/ModuleEmit.cpp (caTimeLitRhsLiteral578's elaborated fold) | R11V578_TIMELHS_OFF (v11u578) | a whole `time` / `realtime` left side of `assign x = <time literal>` gets adjustSize's clone: fresh constant at the cell, size 64, decompile; a select left side keeps the older arm |
| § timeTsBits64Net591 | R11U591_TIMETSNET_OFF | src/ModuleEmit.cpp ndaTimeLitDecompile585 | R11V585_TIMENET_OFF (v11u585) | `wire time w = 9ns;` is decompiled (`9`) as `wire [63:0]` is |
| § timeTsBits64Param591 | R11U591_TIMETSPARAM_OFF | src/ParamEmit.cpp § atomTypedLitElabAdjust572 | R11V572_ATOMTIME_OFF (v11u572) | `parameter time P = 4'h5` elaborates to `64'h5` size 64 as `longint` does; a binary literal keeps its size |
| § realTsBits64Param591 | R11U591_REALTSBITS_OFF | src/ParamEmit.cpp wholeRealBits582 | the `real -> 32` answer of § elabWholeRealParamInt582, § ovRealParamValue582, § elabRealExprParamValue584 | a whole `real` parameter's integer Value is sized 64 and no longer masked to 32 (`1.0e10` -> UINT:10000000000 size 64); shortreal stays 32 |
| § realTsBits64Prop591 | R11U591_REALTSPROP_OFF | src/UhdmExporter.cpp (class property time-literal initializer) | the "REAL / SHORTREAL property is left off" residue R2 of pass 2 | a `real` property's time-literal initializer: UINT at 64, decompiled, parented at the real_var |
| § clsPropOpTimeLitDecompile591 | R11U591_CLSOPTIMELIT_OFF | src/UhdmExporter.cpp § classPropBinOpInit414 | (extends 414) | a DIRECT time-literal operand of a class property's binary initializer is decompiled at the property's width (masked); `time` since v1.94 sizes 64 |
| § floatLhsBits64Copy591 | R11U591_FLOATLHS_OFF | src/ModuleEmit.cpp § caWholeRealParamCopy582 | R11V582_FLOATLHS_OFF's realtime share and the copy's `real -> 32` | `assign a = P` (whole real P) onto `real` or `realtime`: adjustSize's copy at 64; `shortreal` still shares |
| § elemBits64RealTime591 | R11U591_ELEMBITS_OFF | src/UhdmExporter.cpp basedLitElemW460v | R11V460_ELEMBITS_OFF's real 32 / time invalid | a based literal in a pattern of real / time / realtime elements is sized 64; shortreal 32 |

The clause table with its pairs is `CLAUSES` (the gate reads it). Each
"takes over" pair shows the old behaviour gone: golden now treats the time
or real cell like its 64-bit integral twin (t01/t04, t05/t22, l10/l25,
t10/t13), and the boundaries that remain are measured where golden still
separates them (select left side t39, binary literal t30, shortreal r02 e04
fl_shortreal, nested operand t50, integral mask t48/t49 and t42/t44).

## Grid (tools/probe/r11u591repro/cases -> moved to tests/probe/r11u591repro/cases when EQUAL)

Axes: declared type (time, realtime, a typedef of time, real, shortreal,
int, longint, logic [3:0], logic [63:0]); place (class property, module
cont_assign left side, net declaration, module / package parameter,
override, package variable, module variable, function local, array
element); literal form (time literal in s/ns/ps/fs, under 1ns/1ps, 1ps/1fs
and 1fs/1fs; integer, hex, binary literal; inside `2 * 1ns`, nested
`2 * (3 * 1ns)`; real literal, real expression, negative, 2^40).

91 grid cells. On the pristine binary 23 EQUAL (controls); on the pass
binary 49 EQUAL (moved under tests/probe with a LAW file), 42 residues.

Coverage, cells where golden shows the v1.94 behaviour (a decompile or a
64-bit size from a time / real typespec) and the law reproduces it:
class property 5/6 (t01 t02 t19 t38-decompile t32 t42; t38 still differs
later), cont_assign left side 4/5 (t05 t17 t26 + tt04 tt25; not t25, a
realtime variable), net 1/1 (t08, l10), parameter based literal 1/1 (t10 +
5 AT cases), real parameter 8/8 module cells (r01 r04 r05 r07 r08 r10 r12 +
7 targets), class operation 5/5 (t21 t45 t46 t48 t49), real-param copy 2/2
(fl_real, fl_realtime), array element 5/5 (e01 e02 e03 e05-size e08).

## Targets (28 probe cases of briefs/cases591.txt)

26 EQUAL on the pass binary (pristine: 0). Not closed:
- r11u164repro/cases/PV/a06_mp_ordered_two: the elaborated constant of
  `bus.W` (interface-port parameter) is the connected instance's (golden
  line 6:42 under an operation, ours the default's 2:36 param_assign):
  Surelog #4356 "Evaluate an interface-port parameter in the connected
  interface instance". Another change; not a decompile rule.
- v11u539repro/cases/A/f07_forever_break: a constant function with
  `forever ... break` now folds (golden UINT:3 with typespec, ours 0): UHDM
  2166986 "disable, forever and display tasks in constant functions".

## Residues (tools/probe/r11u591repro/cases), by first difference after the pass

- Elaborated param_assign of a time-literal parameter (decompile, size,
  mask by the parameter's type): P/p01 p02 p03 p04 p05 p07 p08, T/t12 t31
  t35 (7+3). Already r11u505's residue "P" on v1.92 (its README): not a
  v1.94 change, not taken.
- Package and module variable time-literal initializers (decompile; module
  variables lack the vpiExpr): T/t15 t28 t34, V/v01 v02 v06, V/v04 v05,
  T/t14 (9). Package ones are not time-typespec specific (longint and int
  alike); module ones are r11u505's C/c01 residue.
- realtime / shortreal typespec kind (golden time_typespec /
  short_real_typespec, ours real_typespec) before any value: R/r02 r03 r09
  r11, T/t27 (5); class shortreal property shape T/t41 t43 (2); realtime
  port / class array var kind T/t07, E/e05 (2).
- typedef of time: T/t36 (net is a time_var), t37 (param typespec), t38
  (class property typedef alias in the tail) (3).
- T/t25: realtime module variable left side, another road (decompile
  missing): § timeTsBits64Lhs591's abstention.
- T/t16 (function local typespec ref), T/t18 and E/e06 (module time array
  listing), T/t20 (`2 * 1ns` folds to INT in golden), T/t47 (realtime
  property operation not emitted) (5).
- `$bits(real)`, `$bits(realtime)`, `$bits(shortreal)` (E/b_bits_*): golden
  keeps the sys_func_call unfolded; ours folds (3). E/s01 (unpacked struct
  pattern real member decompile `1.0`) (1). The `real -> 32` answers in
  ExprEmit's surelogTsBits / noInstTsBits64 are not taken: no grid cell
  reached them before another difference.

## Movers (full gate on the pass binary: exit 0, regressions=0 on all five stages)

- probe: 119 CONVERSION, 0 CHANGE, 49 new cases of this pass EQUAL.
  26 of the 28 targets, and the other cells of the same laws in older grids:
  r11u582repro OR 5 / WR 17, r11u584repro RX 23, v11u582repro FL 12 / FLOV 5
  / OV 11 / WR 16, v11u584repro VA 13 (whole real parameters at 64),
  v11u572repro AT 5, v11u578repro TT 2, v11u585repro TL 1, v11u460repro VZ 2,
  r11u505repro S 3, v11u505repro 1, r10uvm29repro 2, r10buvm2repro 1.
- surelog: RealLiteralSeparators default and testflags (CONVERSION;
  `localparam real` whole values, § realTsBits64Param591). BuildUVMPkg moves
  to a later first difference (a ref_var of
  uvm_default_factory::set_inst_alias, line 12754) and stays CMP_NOTEQUAL.
- uhdm2rtlil, downstream, sv-tests: no status change. The 153 UVM sv-tests
  rows of the head stay DIFFERENT with a later first difference: 125 the
  io_decl `obj` of uvm_policy::push_active_object (golden-only, line 144),
  17 the io_decl `printer`, 10 the BuildUVMPkg ref_var above, 1
  (hdlconvertor_std2017_p733) a constant decompile at 16:10.
- Suite targets not moved (other clusters of the census head, first
  difference unchanged): bits_type_param, TypeParamPortBits,
  typeparam_port_bits_localparam (`$bits` over a type parameter, a
  param_assign constant), iface_param_port_width,
  iface_member_packed_elem_select (an interface-port parameter in a range,
  Surelog #4356), MacroPasteName (a string constant of `$display`),
  BlackParrotComplex (a param_assign `1'b0`), yosys_issue_6406_sv_casts (an
  INT:-2 cast constant).
