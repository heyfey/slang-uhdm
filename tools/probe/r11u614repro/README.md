# r11u614repro — what golden v1.95 writes that the UVM 2020 rows lack, head by head

Implementer pass (no independent verifier has run yet). Base ffd2cebfa
(Surelog / UHDM v1.95, uhdm2rtlil v0.71.3). Working row: BuildUVMPkg
(`uvm_pkg.sv` of UVM 1800.2-2020.3.1, which Surelog v1.95 bundles), walked
by `uhdm-cmp` golden-first; small test of the first head: the Surelog suite's
new TfClassTypedDefault.

Three heads removed, three laws. The fourth head stands first in BuildUVMPkg
now and is a residue (§ Head 4).

Grids: `cases/<G>/<case>/dut.sv`; cases that read strictly EQUAL on the final
binary moved to `tests/probe/r11u614repro/cases/<G>/<case>` (a `LAW` file
each), residues stay here. `cell.sh <workdir> <dut.sv>` builds one cell
(golden, `$BIN` as `$TAG.uhdm`, both dumps, `uhdm-cmp`, `uhdm-strictcmp`;
EQ / SN / NE). Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>`,
ours.

## Head 1 — the default value of a formal typed by a bare type name

First difference (BuildUVMPkg, base binary):

    LHS: constant: line:11486:51 |vpiDecompile:0 |vpiSize:64 |UINT:0 |vpiConstType:11
    RHS: <null>

`extern function void print (uvm_printer printer=null);` — the io_decl's
vpiExpr. Surelog v1.95 commit b2f531a3f (CompileStmt.cpp:2245-2253,
`compileTfPortList`) removed the guard `fC->Type(type) != slStringConst`
that skipped the default of a formal whose data type is a type NAME written
without a direction keyword: the default is now compiled for every formal.

**Law § typedFormalKeepsDefault614** (switch R11U614_TYPEDDEFAULT_OFF;
TaskFuncEmit.cpp, two sites: the subroutine formal and the pure virtual
prototype's formal). It overrides § noDirNamedTypeDefaultDropped30 (v1.94's
drop) on that law's cell only: where 30 dropped the default, the default is
emitted by the path a direction-keyword formal takes (binding window
§ formalDefaultBindsLikeBody13, naming § formalDefaultNamedThroughFormal191,
typing § omittedDefaultTs607 unchanged).

Grid D (axes: the formal's type — class, parameterised class, typedef of a
class / int / string / packed struct, enum, interface class, scoped enum,
virtual interface, unpacked and queue formals; the subroutine — class method,
extern prototype + out-of-body body, static, constructor, pure virtual,
package / module / $unit function, module task, DPI import; direction
written, inherited, none; position first / middle / last; calls taking,
overriding, naming the argument): base 5 EQ / 28 NE, final 26 EQ / 7 NE.
Cells where golden differs from the base by the dropped default: 24 (d01 d03
d04 d05 d06 d07 d08 d09 d10 d11 d12 d13 d14 d15 d16 d17 d20 d21 d22 d23 d25
d28 d30 d31); the law writes the default in all 24, 21 read EQUAL. The three
left: d05 and d28 stop at the head their direction-keyword twins d05b / d28b
stop at on the base binary (a parameterised class_typespec's parameters; a
typedef'd int typespec's vpiInstance) — not this law; d14 is the abstention
below. Moved away: 0.

Clauses (CLAUSES): (B) no direction keyword + bare type name: d01 against
d02 (golden keeps on both sides now: the old boundary is gone); site 2 d11.
(A) d14: a default reading a package parameter — golden writes a ref_obj
bound to the parameter's constant, the law writes the folded constant the
direction-keyword twin d14b already writes on the base binary (residue R3 of
§ formalDefaultBindsLikeBody13). Note for the verifier: on d14 the law ADDS
an expression at the slot golden fills, but of the wrong form (constant
against ref_obj) — the same object the base binary writes on d14b.

## Head 2 — a constant actual sized at a non-logic formal's width

First difference after law 1:

    LHS: constant: line:10848:54 |vpiSize:64 |UINT:1 |vpiTypespec -> bit_typespec 8393:50
    RHS: constant: line:10848:54 |vpiSize:1  |UINT:1 |vpiTypespec -> bit_typespec 8393:50

`uvm_re_match(.re(expr), .str(str), .deglob(1))` in `uvm_is_match`'s return,
`deglob` a `bit` formal. Not a v1.95 change: UHDM `ExprEval::evalFunc`'s
"set args" loop (templates/ExprEval.cpp:8775-8818) re-sizes a stamped
constant actual only when the formal's typespec is a logic_typespec, the
constant is not vpiBinaryConst and is wider than the formal; the value is
then masked to the formal's width (sign-extended for a signed formal),
written UINT / INT in decimal. Ours sized every non-int vector formal's
constant to the formal's width (a rule measured on logic formals only).

**Law § logicFormalTruncOnly614** (switch R11U614_LOGICTRUNC_OFF;
ExprEmit.cpp, `logicFormalTrunc614` and the stamp site of the call arm).
"logic_typespec" is read as: the canonical type, through packed dimensions,
is the `logic` or `reg` scalar (implicit `[3:0]`, `logic [1:0][1:0]`, a
typedef of a logic vector). An unbased unsized `'1` keeps the base sizing.

Grid W (formal: bit, bit[3:0], bit[7:0], bit signed[3:0], logic, reg,
logic[3:0], logic[79:0], logic signed[3:0], byte, typedef of logic[3:0],
packed struct, logic[1:0][1:0], implicit `input [3:0]`; actual: `1`, `4'd1`,
`8'd1`, `2'd1`, `8'b1`, `8'h1`, `1'b1`, `'1`; position first / second; call
in a package return and in a module continuous assignment) and grid N
(named / positional / mixed calls, with and without a default): base 12 EQ /
24 NE, final 32 EQ / 4 NE. Cells where golden differs from the base by the
size or value of the actual: 22 (w01 w02 w05 w08 w09 w10 w11 w12 w13 w14
w18 w20 w23 w25 w26 w27 w28 n01 n02 n03 n05 n06); the law reproduces all 22;
w27 / w28 stay NE on another head (the module function's folded return
constant, INT against UINT). Moved away: 0 (w16 / w17 byte-identical to the
base).

Clauses: see CLAUSES (logic vs bit w04/w02; typedef logic vs struct
w19/w20; wider w13/w08; binary w09/w11; > 64 bits w05/w04; signed
w18/w04; unbased w17/w02). (A) `'1`: golden writes the filled value
BIN:1111; ours (base and law) BIN:1 (w16, w17 residues).

## Head 3 — an unbound local passed to a call in an evaluated body

First difference after law 2:

    LHS: ref_obj (uvm_pkg::uvm_re_match::retval) line:8396:50 |vpiTypespec -> int_typespec 8357:91
    RHS: <null> (no typespec)

`success = uvm_re_compexecfree(re, str, deglob, retval);` in `uvm_re_match`,
which `uvm_is_match` calls in its return expression. evalFunc executes
`uvm_re_match`'s body, meets the DPI call, reduces each actual: a formal
reduces to its bound value (the source ref stays bare), the unassigned local
`retval` comes back as the source ref_obj and takes the DPI formal's
typespec (ExprEval.cpp:8731-8770); the DPI call gives no value and the run
ends.

**Law § evalBodyUnboundLocalArgTs614** (switch R11U614_EVALLOCALARG_OFF;
ExprEmit.cpp: `evalRun191` is § evalFuncExecCallArgTs191's walk with a
package-caller mode added, `evalLocalArgStamp614`, and the stamp gate).
Predicate: the actual is a reference to a local variable of the subroutine
being emitted; the subroutine is evaluated — a package function called in a
top-level return expression of a sibling function of the same package (the
§ pkgRetTopCallArgFormalTs8 window; listed in the elaborated package only),
or a module function called by a continuous assignment (§ 191's callers);
the call is the FIRST call the run meets, in a plain assignment statement;
the local is not assigned before it on the run.

Grid L (caller: package return, package assignment, none, another package,
module continuous assignment; callee DPI or SV function; actual position;
local type int / logic[7:0]; assigned before / initializer / none; an `if`
before; a `void'()` call statement; a second call; constant and non-constant
caller arguments): base 2 EQ / 17 NE, final 14 EQ / 5 NE. Cells where golden
stamps the local: 13 (l01 l02 l03 l04 l06 l07 l11 l14 l15 l16 l17 l21 l22);
the law stamps 12, abstains on l15 (A). l03 l06 l11 l22 stay NE on other
heads: l03 § omittedDefaultTs607's residue d10; l06 the constants of the
evaluated SV callee's body; l11 and l22 the string constant actual stamped
in the caller. Moved away: 0.

## Head 4 (residue, the head that stands first now)

    LHS: enum_var (uvm_pkg::uvm_recorder::m_recur_states) line:28027:34
         |vpiTypespec -> enum_typespec (recursion_state_e) 21115:1
    RHS: logic_var (uvm_pkg::uvm_recorder::m_recur_states), no typespec

`uvm_policy::recursion_state_e m_recur_states[uvm_object][...]` in a class
that does not derive from uvm_policy. Surelog v1.95 commit 3192da6144
(CompileType.cpp, `compileTypespec`: a `CLS::T` scope is looked up as a
class and T followed through the definition chain) now types it; v1.94 left
an unsupported type, and the § classScopedTdDeclTsUnsupported11 family (five
sites, formals § classScopedTdFormalUnsupported34, import copies 36 / 198 /
446) reproduces v1.94 everywhere. Grid E (cases/E, `typedef <T> rs_t;` in
class `pol`, `pol::rs_t m` in class `rec`): golden types the property in
every cell (e01-e06), and the OBJECT depends on the typedef's kind: a packed
struct is the shared named typedef (`struct_typespec (rs_t)`, parent class
`pol`, e06), `int` and `logic [3:0]` a fresh unnamed copy of the
definition's type at its own span, parented by the variable (e01 e05) — the
"typedef not bound yet" arm of the new code, whose order is Surelog's
binding order. Not decoded to a rule with boundary pairs in this pass; the
walk stops here. Also: with `-nobuiltin` golden v1.95 lists a class-scoped
`typedef enum` in the class's typedefs, which `buildClassTypedefTs` keys on
`builtins` and omits (seen while building grid E; not this head).

## Other residues (first differing object, golden first)

| case | first difference | owner |
|---|---|---|
| D/d05, D/d05b | `class_typespec (pc)` of `pc#(int)`: ours adds its vpiParameter / vpiParamAssign | parameterised class typespec, not this pass |
| D/d14, D/d14b | io_decl vpiExpr: golden `ref_obj P` -> constant, ours the folded constant | § formalDefaultBindsLikeBody13 R3 |
| D/d24 | default `q::F1`: golden folded `constant INT:1`, ours `ref_obj F1` | scoped enum constant in a default |
| D/d28, D/d28b | typedef'd int typespec: ours adds `vpiInstance` | unpacked formal of a typedef |
| W/w16, W/w17 | `'1` actual: golden BIN:1111, ours BIN:1 | unbased fill |
| W/w27, W/w28 | module CA folded return: golden UINT:2, ours INT:2 | evaluated return value |
| L/l03 | io_decl default not typed (call from an evaluated body) | § omittedDefaultTs607 residue d10 |
| L/l06 | constants of the evaluated SV callee's body typed in golden | evaluated callee body |
| L/l11, L/l22 | string constant actual in the caller typed in golden | caller's string actual |
| L/l15 | local stamped by a caller in another package | law 3 abstention |
| TfClassTypedDefault (suite) | after law 1: uhdm-cmp equal, strict `fullname`: the $unit out-of-body static method `R::include_coverage` called from `top` is written as `work@top.R::include_coverage` parented by the func_call in golden | not this pass |

## Grid invariants (what every cell of a template shares, and the flip)

- D: one class/subroutine pair per cell (flip: d10 two formals, d31 default
  first); `null` or literal defaults (flip: d14 parameter, d23 earlier
  formal, d24 scoped constant); no call (flip: d20 d21).
- W/N: the callee is a package function whose body calls a DPI import and
  the call stands in a sibling's return (flip: w27 w28 module continuous
  assignment); the actual in the second position (flip: w25 w26 first).
- L: the callee is a DPI import (flip: l06 SV function); the local is `int`
  (flip: l17 logic[7:0]); third position (flip: l16 first); same package
  caller (flip: l15, abstention; l11 module); one call per body (flip: l21
  l22).

## Switch identity

`R11U614_OFF=1` on the final binary: BuildUVMPkg and every cell of the pass
are byte-identical to the base binary. Each law's switch alone changes
BuildUVMPkg's bytes (each law fires there).

## Predicted movers (written before the gate)

- Surelog suite: TfClassTypedDefault (both modes) CMP_NOTEQUAL ->
  STRICT_NOTEQUAL. BuildUVMPkg stays CMP_NOTEQUAL (head 4). The uvm-1.2 /
  OVM rows (MiniAmiq, SeqDriver, SimpleUVM, Scoreboard) gain defaults in
  their databases (law 1) and keep their status.
- sv-tests: the `uvm` rows stay DIFFERENT (head 4 stands in `uvm_pkg`); no
  conversion predicted.
- probe: this pass's cases (new rows); older probe cases with a no-direction
  bare-type default whose golden opened with the pin move may convert (law
  1); no regression.

## Gate (final binary, `tests/sweep.sh --corpus "probe surelog svtests"`)

- probe: `regressions=0 conversions=53 changes=2 only-fresh=72`. The 72
  fresh rows are this pass's cases (all EQUAL). The 53 conversions are older
  probe cases the pin move opened (NOT_EQUAL -> EQUAL): r11u477repro/CD (19),
  v11u477repro/VP (4), r11u599repro/G (4), r10uvm143repro (2), r10uvm14repro
  (2), v11u607repro/dflt (2) and one each in r10uvm202, r10v143,
  r11u175uvm f3 / f4 / f5, r11u191dec/F, r11u213verify/SF, r11u223repro/F,
  r11u226verify/F, r11u229verify/H, r11u301repro/PV, v11u176repro/CM,
  v11u180repro/A, v11u207repro/B, v11u223repro/A, v11u271repro/VT,
  v11u299repro/VU, v11u414repro/VA, v11u583repro/I4, v11u599repro/S. The two
  CHANGEs move toward golden: r11u185verify/XP/x08_enum_ret_otherpkg_default
  and r11u259repro/L/l07_two_formals_same_td, NOT_EQUAL -> STRICT_NOTEQUAL.
- surelog: `regressions=0 conversions=0 changes=2`: TfClassTypedDefault
  default / testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL (as predicted).
- svtests: `regressions=0 conversions=0 changes=0` (DIFFERENT 174 as in the
  baseline; the uvm rows stand at head 4).
- The run's exit status was 1 for one reason: `law index STALE` (this README
  was written after `scripts/law_index.py` ran; the index reads it). Every
  stage ran to its end with the lines above.
