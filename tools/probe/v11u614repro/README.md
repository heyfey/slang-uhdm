# v11u614repro — verifier of pass 614 (r11u614repro)

Verdict: **ACCEPT-WITH-FIX** for all three laws.

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § typedFormalKeepsDefault614 | ACCEPT-WITH-FIX | the law ADDED a folded constant where golden writes a `ref_obj` to an own-package parameter (implementer's abstention d14, and 6 held-out cells) | abstain there: the default stays dropped (R11V614_PKGPARAMDV_OFF) |
| § logicFormalTruncOnly614 | ACCEPT-WITH-FIX | string constants, unsized based constants and hex/octal constants over 64 bits: 11 held-out cells where the law wrote a size/value golden lacks | transcribe get_value's forms (R11V614_TRUNCFORM_OFF) |
| § evalBodyUnboundLocalArgTs614 | ACCEPT-WITH-FIX | a package caller declared BEFORE the callee: pristine-right, patched-wrong (vl15) | count only callers declared after the callee (R11V614_CALLERORDER_OFF) |

Base ffd2cebfa (Surelog / UHDM v1.95). Patched tree proven to be the patch
(`git apply -R --check` passes, the build had nothing to do, `build/slang-uhdm`
md5 = the implementer's frozen b5.bin). Direction everywhere: golden first.

## 1. Reproduction

Every cell of the implementer's grids (96 `dut.sv`, D E L N W) rerun with the
pristine and the implementer's binary through its `cell.sh`: every verdict of
its README reproduced (D 26 EQ, W/N 32 EQ, L 14 EQ on the patched binary; the
residues d05 d05b d14 d14b d24 d28 d28b w16 w17 w27 w28 l03 l06 l11 l15 l22 NE).

## 2. Switch-off identity

On all 199 cells (implementer's 96 + this pass's 103 that slang accepts):

- verified binary with `R11U614_OFF=1`, and with the three law switches set:
  byte-identical `.uhdm` to the pristine binary, 199 / 199;
- verified binary with `R11V614_OFF=1`, and with the three fix switches set:
  byte-identical to the implementer's binary, 199 / 199;
- each fix switch alone moves: TRUNCFORM 10 cells, CALLERORDER 3,
  PKGPARAMDV 8.

## 3. Attack grid (held out: `cases/VD`, `cases/VW`, `cases/VL`)

Cases reading strictly EQUAL on the verified binary are under
`tests/probe/v11u614repro/cases/<G>/`, the others here under `cases/<G>/`.
pr / pa / vf = pristine / implementer / verified verdict.

### VD — § typedFormalKeepsDefault614 (32 cells)

Axes: the default's FORM (package parameter, `P + 1`, localparam, a call
`h(P)`, `$bits`, a cast, a function call, a real, a struct pattern, a unary
minus, a concat, a class parameter, a `$unit` parameter, a module parameter,
scoped `q::Q` / `p::P` / `B::BP`, imported unscoped `Q`); the formal's type (a
typedef, a type parameter, a class); the scope (package, class in package,
pure virtual in package, module, interface, generate block, `$unit`); `var`
keyword; direction-keyword twins (vd01b vd03b vd05b).

- Golden keeps the default on all 30 no-direction cells.
- A default that names a parameter of the subroutine's OWN package by its
  simple name: golden writes `ref_obj (p::g::k::P)` bound to the
  parameter's value constant (bare in a class of the package), while our
  default path folds the name to `constant UINT:5`. The direction-keyword
  twin keeps that fold on the base binary (§ formalDefaultBindsLikeBody13
  residue R3). Cells: d14 vd01 vd02 vd15 vd25 vd29 vd30 vd33. The
  implementer's law ADDED the folded constant (an object golden lacks at
  that slot, and in vd01 / vd25 / vd30 an operation or call holding it). The
  fix abstains there and the default stays dropped.
- The boundary of the abstention, measured on minimal pairs:
  - d14 `P` against vd31 `p::P`: golden writes the folded constant for the
    scoped name, and the law writes it (EQ).
  - vd33 against vd23: the same `Q` declared in `p` itself, or imported from
    `q`. Golden folds the imported one, and the law writes the constant there
    (toward golden; its typespec is another head).
  - Another package's scoped parameter folds in golden too (vd21, EQ). So
    does a module, class or `$unit` parameter (vd03 vd04 vd14 vd20, EQ).
- Coverage: of 30 cells where golden writes the dropped default, the
  verified law writes golden's object in 23. That is 19 EQ, plus vd10 SN on
  a struct typespec span, vd16 / vd23 with the constant written but its
  typespec missing (another head), and vd26 with the class formal's `null`
  right. It abstains on the 7 own-package-parameter cells. Away from golden:
  0.
- vd13 (`const ref` with a constant default) is rejected by slang and
  removed.

### VW — § logicFormalTruncOnly614's forms (52 cells)

Axes: the formal (logic / bit vectors, `integer`, `shortint`, `int
unsigned`, a typedef chain of logic, a typedef of bit, a packed struct of
logic, an enum over logic, a module type parameter of bit / logic); the
actual's FORM (decimal wider than the formal, `5'sd17`, `8'hFF` into signed,
`'d17`, `'h11`, `'hB` against `4'hB`, `70'h5` / `70'o21` / `70'd17` against
`64'h5`, `64'hFFFF_FFFF_FFFF_FFFF`, `8'hxx`, `6'o21`, a real, strings of 1,
2, 3, 5, 6, 32 and 33 characters, `"a\xff"` into a signed formal, a package
parameter, a localparam, `16+1`, `-1`, `-5'sd1`, `8'(17)`); the call site
(package return, class method, module initial, module localparam, package
parameter, generate condition, continuous assignment, an SV callee in a
return).

- UHDM `get_value` (templates/ExprEval.cpp:2301-2408) and the test at
  :8789-8794 read three forms the law did not:
  - An unsized based constant (size -1) compares as `uint64` and is wider
    than any formal: `'d17` and `'h11` become `UINT:1 size 4`. The law kept
    `DEC:17` / `HEX:11` and set the size to -1, where the pristine binary had
    size 4.
  - A string constant is read byte by byte into a 32-bit `int` whose shift
    count wraps at 32. Golden `"abc"` into `logic [15:0]` gives
    `UINT:25187 size 16`, and `"abcde"` gives `UINT:25798`: the wrap is
    measured. The law kept `STRING:abc` and set size 24, against the
    pristine binary's 16. More than 32 characters is invalid and keeps its
    own value (vw57 against vw58).
  - A hex or octal constant over 64 bits is invalid and keeps its own size
    (`70'h5`: `HEX:5 size 70`). The law wrote `UINT:5 size 4`, a value
    golden lacks.
- The fix transcribes all three forms. All 29 cells where golden's actual
  differs from the pristine binary's are reproduced on the actual. vw35,
  vw36, vw46 and vw47 stay NE on the folded return of the evaluated callee
  (golden `UINT:18`, ours `INT:2`, the implementer's w27 / w28 head). The
  implementer's law reproduced 18 of the 29. In the other 11 it moved a
  field away from golden: vw07 vw20 vw38 vw39 vw41 vw42 vw43 vw56 vw58 (the
  size) and vw40 vw44 (the value).
- The older behaviour this law rewrites has no § name. It is the stamp-site
  sizing of commit 097da374a ("Func-call arg ts/size rules", const_fold_func:
  "loop(2) -> UINT:2 size 4"), measured on a logic formal. It sized every
  vector formal's constant, and golden re-sizes only on a logic_typespec.
  Every form the master listed reads right on the verified binary: bit,
  `int unsigned`, `shortint`, `integer`, typedef chain, typedef bit, packed
  struct, type parameter, parameter / localparam / folded / negative / real
  actuals, every call site.

### VL — § evalBodyUnboundLocalArgTs614 (26 cells)

Axes: the callers (two callers, two calls in one return, the caller declared
before the callee, callers before and after, a later caller reaching an earlier
one, a caller in a class / interface / `$unit` / module function / task /
another package, a call nested in the caller's return, an `if` in the caller
before its return); the callee (two unassigned locals, one local assigned
before, the local assigned after, an SV call before the DPI call, a `begin`
block, the call nested `!d(...)`, a compound assignment, a declaration
initializer, an SV callee with an output, a string local, `automatic`); two
packages with the same shape; a module that imports the package; a module
continuous assignment written before the function.

- **Break: vl15.** The caller is declared before the callee: pristine EQ, the
  implementer's law stamps, golden is bare. Surelog evaluates the caller's
  return when it compiles the caller, and a later callee has no body yet.
  The minimal pair is l02 against vl15 (two functions swapped). vl24 has one
  caller before and one after, and golden stamps. The fix counts only
  package callers declared after the callee.
- Gaps, where golden stamps and the law abstains. Each is kept as a residue
  case. The pristine binary is bare in all of them.
  - vl08: a module function caller called by a continuous assignment.
  - vl09: a compound assignment. Golden stamps, and § 195's operator gate
    stops our walk.
  - vl11: a declaration initializer.
  - vl13: an SV call before the DPI call. The run goes on past a call that
    gives a value. The implementer's "first call" clause holds only after a
    DPI call (l21).
  - vl17: the call nested in another call in the caller's return.
  - vl26: a caller before the callee, evaluated through a later caller.
    After the fix this cell is bare again; the implementer's law stamped it
    by accident.
  - l15 (the implementer's): a caller in another package.
- Golden is bare where the law is bare: a caller in a class, an interface,
  `$unit` or a task (vl05 vl06 vl07 vl19).
- Coverage: golden stamps in 21 VL cells, and the verified law stamps 15.
  The 6 gaps are named above. Away from golden: 0.
- Why the law stops at the package: it scans only the callee's own
  package's functions. Golden stamps through any evaluated caller (l15, and
  vl08 through a module continuous assignment), but not through one in a
  class, an interface or `$unit`. Extending the scan needs its own
  declaration-order grid across packages. It is left to the next pass.

### Invariants of the held-out grids, and the cell that flips each

- VD: one subroutine per cell. The flip is vd26 (two formals).
- VD: the defaults are never overridden by a call. The implementer's d20 /
  d21 flip that.
- VW: the call stands in a package return with a DPI callee. vw30 to vw37,
  vw46 and vw47 flip it.
- VW: the actual is in the second position. The implementer's w25 / w26
  flip it.
- VL: the callee is a DPI import. vl18 and vl13 flip it.
- VL: the local is an `int`. vl21 flips it (string).
- VL: one package. vl20, vl07 and l15 flip it.

## 4. Prediction of the movers (written before the gate)

- probe: the implementer's 53 conversions and 2 CHANGEs again. The 72
  implementer cases and this pass's 72 cases are fresh rows, all EQUAL. No
  regression.
- surelog: TfClassTypedDefault, default and testflags, CMP_NOTEQUAL to
  STRICT_NOTEQUAL. BuildUVMPkg stays CMP_NOTEQUAL (head 4).
- uhdm2rtlil (first run of the pass): there may be conversions in rows whose
  evaluated function takes a bit vector or string constant (law 2) or has a
  no-direction typed default (law 1). No regression. Databases of open rows
  move where a package function has a no-direction bare-type formal with a
  default, or a constant actual stamped into a non-logic vector formal.
- svtests: no conversion. The uvm rows stand at head 4.

## 5. Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

- probe: `regressions=0 conversions=53 changes=2 only-fresh=144`: the 53
  conversions and 2 CHANGEs of the implementer's gate, line for line (144
  fresh = 72 implementer + 72 verifier cases). Attribution by switch: all 55
  probe movers revert with `R11U614_TYPEDDEFAULT_OFF` alone, none with the
  other two switches.
- surelog: `regressions=0 conversions=0 changes=2`: TfClassTypedDefault
  default / testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL (fullname), as predicted.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0` (DIFFERENT 174, one
  TIMEOUT, as the baseline).
- Movers: exactly the predicted ones; no uhdm2rtlil conversion (the
  prediction allowed some, none came).

## 6. Content scan (verified gate against the base sweep of the master)

`contentscan.sh`: 47 238 pairs with different bytes, of which 268 are not
STRICT_EQUAL (plus 144 new probe rows). Most are noise from the worktree
path: `__FILE__` strings (UVM macros, ibex's assertions) and
`vpiIncludedFile` name the checkout that ran the sweep. The rows were
measured again by running the pristine binary on each one in this worktree,
with the same command lines (`rerun.sh` in the scratch):

- uhdm2rtlil: all 36 moved rows (ibex_*, prim_lfsr_perm, both modes) are
  byte-identical, structure for structure, to the pristine binary run in the
  same worktree. The pass moves no uhdm2rtlil database, so no downstream
  verdict can move.
- surelog: ApbSlave (both modes) is path noise only. BuildUVMPkg,
  MiniAmiq, Scoreboard, SeqDriver and SimpleUVM (11 rows) are measured by
  io_decl, keyed (name, line, kind of the default's object):
  - golden's defaults missing: base 276-323 per row, verified 0, except
    BuildUVMPkg 5;
  - defaults golden lacks: 0 on both binaries.
  - BuildUVMPkg's 5 are `UVM_FILE file = UVM_STDOUT`, an own-package
    parameter where golden writes a `ref_obj`: the verifier's abstention.
    Without the fix the law would have written a folded constant at all 5.
  - Laws 2 and 3 move BuildUVMPkg as the implementer measured: the
    `uvm_re_match::retval` stamp now matches golden's count (3).
  - Tnoc (canon overflow, dumps too large to read) is not read.
- svtests: 26 of the 157 moved uvm rows were read. Each has the uvm_pkg
  defaults: golden's missing defaults go from 312-324 to 5 (the same 5
  abstentions), and 0 extra.
- probe (open rows):
  - u02_union_default_arg, g04_default_arg and n04_default_enum_member move
    toward golden only.
  - t07_nested_struct_dag16 is a canon overflow, byte-unchanged in
    structure (pa = pr).
  - **v11u155repro MF g06** gains golden's default `'0`, but with a
    `vpiTypespec -> struct_typespec (s_t)` golden lacks. This is the stamp of
    the omitted-default call `f()` on the default (§ omittedDefaultTs607's
    typing). The direction-keyword twin `input s_t op = '0` (scratch
    cases2/g06in) carries the same extra typespec on the base binary. So it
    is an older law's residue that the new default exposes, not something
    this pass decides. Flagged for the master.

Rows read against golden: 5 probe, 11 surelog, 36 uhdm2rtlil and 26
svtests, spread over the three laws. Law 1 is in every UVM row; laws 2 and
3 are in BuildUVMPkg and the UVM rows' `uvm_is_match`.

## 7. Round 2: a subroutine declared in two places

The master's landing check found a break on its held-out cell d03:
`extern function void g(base b = null);` with the definition
`function void R::g(base b);`. Golden has one constant, under the
prototype's io_decl. The law also wrote a second one under the definition's
io_decl, located at the prototype's `null` (3:35). The cause: slang gives an
out-of-block definition's formal its prototype's default through
`getDefaultValue()`, and the law emitted whatever default the symbol
carried. The pristine binary did the same on the direction-keyword path (x01b
`input base b`). The law carried that behaviour into the no-direction cell.

Rule, measured on golden: a default is written only under the io_decl of the
declaration whose OWN port syntax has `= expr`. Fix
`R11V614_OWNDEFAULT_OFF` (also dropped by `R11U614_TYPEDDEFAULT_OFF`):
`ownSyntaxNoDefault614` reads the formal's `FunctionPort` declarator
initializer, and the default is dropped when it is absent. This applies on
both paths, so x01b (pristine-wrong) is right as well.

Grid `cases/VX` (all strictly EQUAL on the final binary, under
`tests/probe/v11u614repro/cases/VX`):

| cell | the two declarations | golden constants | base | implementer / round-1 binary | final |
|---|---|---|---|---|---|
| x01 | extern class-typed `= null`, definition without | 1 (prototype) | 0 | 2 | 1 |
| x01b | x01 with `input` | 1 | 2 | 2 | 1 |
| x02 | definition repeats `= null` | 2 | 0 | 2 | 2 |
| x04 | three formals, the definition repeats only `c = 3` | 3 | 0 | 4 | 3 |
| x07 | pure virtual `= 1`, override repeats it | 2 | 0 | 2 | 2 |
| x09 | extern task, definition without | 1 | 0 | 2 | 1 |
| x10 | extern static function | 1 | 0 | 2 | 1 |
| x11 | extern `new(base b = null)`, definition without | 1 | 0 | 1 | 1 |
| x12 | parameterized class, out-of-block definition | 1 | 0 | 2 | 1 |
| x14 | forward `typedef class base` | 1 | 0 | 2 | 1 |
| x15 | module function exported to DPI | 1 | 0 | 1 | 1 |
| x17 | class in a package, out-of-block in the package | 1 | 0 | 3 | 1 |
| x18 | second formal `base b = null`, definition without | 1 | 0 | 2 | 1 |
| x19 | DPI import with a default | 1 | 0 | 1 | 1 |

On the final binary, 0 of 14 cells hold an object that neither golden nor
the base has.

slang rejects these, so they are out of scope:

- a definition whose default is spelled differently from the prototype's;
- a default on the definition only;
- an override that drops a superclass default (pure virtual, virtual, or an
  interface class);
- a nested class's `O::R::g` definition.

The master's 38 held-out cells (briefs/lc614) on the final binary: 27 EQ, 1
SN, 10 NE. d03 is EQ now. The residues, with golden's form named:

- d19 `L` (own-package localparam): golden `ref_obj (p::g::k::L)` bound to
  the localparam's value constant. Ours drops it (the abstention).
- d20 `P + 1`: golden `operation` (`+`) over `ref_obj P` (bound) and
  `constant 1`. Ours drops it (the abstention).
- w01 (actual `P`) and w10 (actual `B`, an enum constant): golden leaves the
  actual `ref_obj` without a typespec. Ours stamps it with the formal's
  typespec on both binaries. This is not a constant actual, so it is not
  this law's cell.
- w02 `-1` and w03 `1+1`: the actual is an `operation`. Golden leaves it
  bare, and ours stamps it on both binaries.
- l01 (a `logic [31:0]` local into an `int` output formal): golden stamps
  `retval`, and the law does not. It is a gap (golden does, the law does
  not), not a break.
- d10, d15, d16: other heads, unchanged by round 2.

Switch identity on 258 cells (every grid of the pass and the master's 38):

- `R11U614_OFF=1`, and the three law switches set: pristine bytes, 258/258;
- `R11V614_OFF=1`: the implementer's bytes, 258/258;
- `R11V614_OWNDEFAULT_OFF=1`: the round-1 binary's bytes, 258/258;
- the round-2 binary differs from round 1 only on d03.

Prediction for the round-2 gate (written before it runs):

- The round-1 movers again: probe with 53 conversions and 2 CHANGEs,
  surelog with the 2 TfClassTypedDefault CHANGEs.
- Probe gains 14 fresh rows (VX).
- Some probe rows may convert where an out-of-block definition omits a
  direction-keyword default (the pristine copy is gone).
- No regression in any stage.
- uhdm2rtlil and svtests verdicts are unchanged.

### Round-2 gate (final binary; `--corpus "probe surelog uhdm2rtlil svtests"`; exit 0)

- probe: `regressions=0 conversions=53 changes=2 only-fresh=158` (the 14 VX
  cases are new).
- surelog: `regressions=0 conversions=0 changes=2`, the TfClassTypedDefault
  pair.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.
- The movers are the round-1 list line for line (57 lines), as predicted.
  The extra probe conversions the prediction allowed did not come.

Content scan (the new `contentscan.sh` with `--canon-fullname 2`, against
the control sweep of ffd2cebfa):

- 268 rows are not STRICT_EQUAL. They are the same 268 rows as round 1, read
  in §6: uhdm2rtlil and ApbSlave are checkout-path noise only, and the UVM
  rows move toward golden.
- Tnoc (3 rows) and t07 read RAW_STRICT_EQUAL.
- io_decl defaults in BuildUVMPkg and MiniAmiq on the final binary:
  - golden's missing defaults: 323 to 5 and 276 to 0;
  - defaults golden lacks: 0.

UVM count the master asked for: io_decls whose default stands on another
line than the io_decl, the shape of the d03 copy. The counter reads 1 on x01
with the round-1 binary and 0 on golden and on the final binary.

| rows | golden | base | final |
|---|---|---|---|
| surelog BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave | 0 | 0 | 0 |
| svtests: 5 chapter-16/18 and uvm-examples rows | 0 | 0 | 0 |
| svtests uvm_agent_class_1 | 8 | 8 | 8 |

The 8 in uvm_agent_class_1 are the same objects on all three: defaults on
a continuation line. The round-1 binary also reads 0 on BuildUVMPkg, so no
UVM out-of-block definition omits a default this rule acts on.

## Landing check (master, land-change 1a)

The first verified patch was sent back from this check: in
`extern function void g(base b = null);` with `function void R::g(base b);`
the binary wrote the prototype's constant a second time under the
definition's io_decl, where golden has none (round 2, section 7). The
second-round patch, applied on the head that holds passes 610 and 608:

61 held-out cells (sources under `landing/`; goldens of Surelog v1.95;
judged by the lines the patched dump adds to the base's dump against
golden's, and by object identity):

- d01-d20, l01-l07, w01-w11 (the 38 cells of the first check): 24 from
  not equal to STRICT_EQUAL (d03 among them), 4 toward golden without
  reaching it (d10, d15, d16, l01), 4 equal before and after, 6
  untouched (d19, d20: the own-package parameter abstention; w01, w02,
  w03, w10: actuals that are not constants).
- y01-y20, the axis of round 2 varied further (an override with another
  default, an extern virtual method and its override, an interface
  class, a class declared in a module, the default an expression, a
  string, an enum constant, a typedef'd vector, the class's own
  parameter; two defaults of which the definition repeats none or one;
  `input` repeated; a call that takes the default; a class in a package;
  two extern methods defined in the other order; a task with an output;
  a constructor; no default at all; a modport import; a pure virtual
  prototype implemented by an extern method): 12 to STRICT_EQUAL, 2
  toward golden (y04, y11), 6 equal before and after.
- z01-z03: a non-constant default behind `input` (the form the base
  already wrote): equal before and after.

In these 61 cells: a line the patched binary adds that golden lacks: 0;
an object neither golden nor the base has: 0; right before and wrong
after: 0.

One cell found afterwards by the content scan of the landing gate
(below) is not clean, s01: `function automatic int fm(lvl_e m = pa::HI);`
with `lvl_e` imported from `pa`. Golden folds a PACKAGE-SCOPED enum
constant in a default into a constant (`INT:2`, size 2); a plain `HI`
is a ref_obj in golden too (s03, s04: equal). The base wrote no default
there (the v1.94 rule), the patched binary writes a ref_obj to `HI`:
the object the base already writes for the same default behind
`input` (s02) and with a scoped type name (s05, s06), all three not
equal before and after. So the law's rule (the default of every formal
is kept) holds and the value's form is the default emitter's older
residue, which this law now also shows on the no-direction form (the
implementer's residue D/d24); s01's distance to golden grows from 6
lines to 10. s07 / s08 (a package-scoped PARAMETER) fold on both
binaries and are equal. Carried as a residue for a pass on the form of
a default's value, with the struct `'0` stamp of v11u155repro MF/g06.

Pairs rerun: x01 / x02 differ in the definition's `= null` alone; d01 /
d02 in `input` alone; w04 / w02 in `logic` against `bit` alone; l02 /
l08 in the one assignment. The return-against-assignment clause named
l01 / l10, which differ in named arguments too: the line now names l02 /
l10 (positional in both; golden stamps the local in l02 and leaves it
bare in l10).
x01b / x02 differ in the direction keyword and in the repeated default:
y10 (`input`, the default repeated: golden writes it under both
declarations, equal before and after) is the cell that differs from
x01b in the repeat alone.

Seen here, not this pass's and not read by either comparator: golden
gives a default that is not a constant (an operation, a reference to an
enum constant or a parameter) the io_decl as its `vpiParent`; ours
writes the default without a parent, in the form the base already
wrote behind a direction keyword (z01, z02) and in the form this pass
adds (d08, d09, d13, d14, d18, y05, y07). Both comparators walk from the
io_decl down and read the pair equal.

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier
predicted and no other: 53 probe cases to EQUAL (older cases the pin
move had opened), 158 new probe cases, all EQUAL; two probe cases and
TfClassTypedDefault (both modes) from a structural difference to a
strict one. No uhdm2rtlil, sv-tests or downstream verdict moves.

Bytes against the control sweep: 11 Surelog-suite databases (the UVM
rows and TfClassTypedDefault), 0 of 3132 uhdm2rtlil, 0 of 1570
downstream.

Content against the control sweep (`scripts/content_scan.sh`): moved in
59 probe pairs (the 55 gate movers and the four open rows of section 6:
g04_default_arg and u02_union_default_arg toward golden only;
n04_default_enum_member toward golden by 12 lines with the scoped-enum
default of s01 above in it; v11u155repro MF/g06 with the struct `'0`
stamp), in the 11 Surelog-suite pairs and in 156 sv-tests pairs, all
UVM rows. BuildUVMPkg read again here, golden against control against
landing: 2623 lines added, 2 removed, the distance to golden falls from
27679 lines to 25086; the one typespec link added is golden's stamp on
`uvm_re_match::retval`; no object golden lacks (the lines counted
beyond golden are the `vpiParent` of a default's operand, which ours
writes and golden does not: the parent difference named above).
