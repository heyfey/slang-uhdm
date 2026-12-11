# v11u651: verifier of pass 651 (caCopyCallValueTs651)

Base `d18247841` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
Surelog and UHDM v1.96), the implementer's patch (written on 55bd3d0be) applied
with `git apply -3`, `src/law/LawState.h` merged with both sides kept.
Verifier, slot B. Direction everywhere: `<` / LHS = golden (Surelog), `>` / RHS = ours.

## Verdict

§ caCopyCallValueTs651: **ACCEPT-WITH-FIX**.

What broke: the law erases the typespec the drain made for the copy
(`s.Erase(made)`), and that typespec is not always a leaf. A parameter typed by
an imported typedef carries a Typedef_alias reference (the module-import named
clone of modImpTdParamTsClone409); a vector parameter carries ranges with bound
constants. Erasing the typespec alone left those objects in the serializer with a
freed parent, and the save died of a segmentation fault (exit 139, both modes) on
legal SystemVerilog the implementer's grid lacked:

| cell | what | implementer's binary | verified |
|---|---|---|---|
| X/x01_tdimp | `import pk::*; localparam w_t P = fw(1); assign o = P;` | 139 / 139 | STRICT_EQUAL / STRICT_EQUAL (base CMP_FAIL) |
| X/x02_tdimp_twice | the same in a module instantiated twice | 139 / 139 | STRICT_EQUAL both (base CMP_FAIL) |
| X/x04_vec_ovr_pkgcall | `parameter logic [7:0] P = pk::fv(8'd1)`, one instance overridden by `pk::fv(8'd5)` | 139 / 139 | STRICT_EQUAL both (base STRICT_EQUAL) |
| X/x07_pkgvec_imp (residue) | `import pk::*; assign o = PV;`, `parameter logic [7:0] PV = fw(2)` in the package | 139 / 139 | CMP_FAIL both, content as the base (another cause) |
| X/x03_tdimp_genfor3 | x01's module in a generate-for of three, unsized argument | 139 / 139 | STRICT_EQUAL both (base CMP_FAIL) |
| O/o09_vec_local_call_ovr | `parameter logic [7:0] P = 8'd1` overridden by a module function call | 139 / 139 | STRICT_EQUAL both (base STRICT_EQUAL) |
| O/o13_vec_ovr_signedret (residue) | `logic signed [7:0] P = fv(8'sd1)` returning -2, one instance overridden | 139 / 139 | CMP_FAIL both, 33 to 10 dump lines toward golden |

(default / --elabuhdm.)

The fix, § caCallTsEraseOwned651v (`R11V651_ERASEOWN_OFF`, src/UhdmExporter.cpp,
`ownedTree651v` and the law's loop): per firing the tree owned by the replaced
typespec is collected (objects whose parent is the tree: a Typedef_alias
reference, ranges, bound constants / references / operations and their own
typespec references; a shared object, parented elsewhere, stays); a form it does
not model (an enum, an aggregate, a vector with an element or index typespec)
makes the law abstain with the base's bytes. Then ONE pass over every object of
the serializer: a firing whose tree is still held by an object outside it (as that
object's parent, or as the actual of another ref_typespec than the copy's own)
abstains too. Only then is the copy re-pointed and the whole tree erased. No
state; no new header.

How the code knows nothing that stays refers to the erased objects: (1) the
typespec is minted by `makeParamTs` in the drain for this one reference (the
shared-enum path of makeParamTs is an enum_typespec, which the collector does not
model: abstains; traced on c03 and t23); (2) its children are found by parent;
(3) the one scan checks the two ways a typespec subtree is held, by parent and by
a reference's actual, over every object in the serializer; (4) the law runs at
the end of `exportDesign`, before UHDM's elaborator (`--elabuhdm`) clones
anything, so the elaborated clones are made from the final tree. The scan never
fired on any cell (trace over 138 cells x 2 modes: the abstentions are c03 and t23,
enum typespecs, where the law's later `src` check abstains anyway). The map
`f1ElabBare111` keyed by a logic typedef copy is read only during emission, before
the law. Exit status 0 of both modes on all 276 runs, `uhdm-dump` 0 on all 828
databases, both comparators read every database.

Two assignments reading one P (L/l01), P read by an assignment and an instance
override (L/l02), a module instantiated twice (L/l03, X/x02), in a generate-for of
three (L/l04, O/o10, O/o11), in a generate-if (L/l31), elaborated (`--elabuhdm` on
every cell): exit 0, STRICT_EQUAL, no new object, no new unreached object.

## 1. Reproduction on d18247841 (rebased binary = implementer's patch on this base)

The 31 cells of grid F, both modes (`rF.txt` in the verifier's scratch): 14 convert
to STRICT_EQUAL in both modes: a01 a02 a04 b04 b06 b07 b11 b13 b14 b15 c06 c08 s02
s03. The implementer's base converted 6 of them (b04 b13 b15 c06 c08 s03) and left
a01 a02 a04 b06 b07 b11 b14 s02 open on its residue A (the returned literal's
width): passes 652 to 659 closed residue A on this base, so the law converts them
now. They are moved from tools/probe/r11u651repro/cases/F to
tests/probe/r11u651repro/cases/F with LAW files. Controls b03 b05 b08 b12 c05 c09
c11 s01 s04 equal on both; c04 c07 STRICT_NOTEQUAL line on both (residue B);
b09 b10 c01 c02 c03 c10 CMP_FAIL on both, SAME bytes. idnew printed nothing, no new
unreached object; totals patched = base except b04 (+3 toward golden: 80/72/75
default, 90/85/88 elab).

The six probe movers, both modes, on the rebased and on the verified binary:
r11u137 fc06_localparam, r11u497 a03_param_call, r11u515 CA/p04_typed_int_return,
r11u516 f04_typed_param: STRICT_NOTEQUAL line to STRICT_EQUAL; r11u294
ps25_ufcall and v11u294 vs16_userfn: fullname, objects differing 2 to 1 (the
remaining one `work@kid.CFG.d[1].d` against `CFG.d[1].d`, not this law).
r11u515 P/p04_typed_int_return: equal on both, SAME bytes.

## 2. The attack grid (held out, built from the construct's axes)

Cases: tests/probe/v11u651repro/cases/{X,T,L,O} (52 STRICT_EQUAL on the verified
binary, both modes) and tools/probe/v11u651repro/cases/{X,T,L,O} (29: residues and
controls that are not equal on the base either). With the implementer's F, E, P,
Q, R: 138 cells, 276 runs. Every run: exit 0 (pristine and verified), uhdm-dump
0; per key (idlist, kind name line:col ^parent): no key above both golden's and
the base's count except the one read below; the sum beyond golden never rises
over the base's; unreached objects (unreach) never rise; reached objects beyond
golden never rise.

| axis | cells | result (default / elab the same) |
|---|---|---|
| P's type | int t01, integer t02, byte t09, shortint t10, longint t18, logic t16, bit t17, module typedef of int t06 / int unsigned t07, package typedef qualified t21 and imported x01 | all STRICT_NOTEQUAL line or CMP_FAIL to STRICT_EQUAL |
| P's type, abstaining | logic [7:0] t03, bit [7:0] t04, signed vector t05, [39:0] t20, typedef bit [7:0] t08, `logic [7:0]` with an x value t19, `logic [3:0]` with x/z t13 | t03-t20 equal on both (bare-vector arm); t13 CMP_FAIL both, SAME |
| return against P | wider return t11 (equal both), narrower t12 (CMP_FAIL to EQUAL, +3 toward golden), signed return into unsigned t14 (to EQUAL), typedef'd return t25 (equal both), struct t24 and enum t23 (SAME, CMP_FAIL other cause), real t15 (SAME, CMP_FAIL other cause) | |
| initializer form | call whole (all), in parentheses o06 (to EQUAL), call of a call o12 / l26 (moves, the left endcol is the inner call's span, not this law), call under `?:` o04, under a cast `int'(...)` o03b, system call `$clog2` o05 | o04 o03b o05 SAME |
| argument form | unsized `'h5` l22, sized `8'h5` l23, unbased `'1` l24, expression l25, a call l26, default arguments omitted l27 | all to EQUAL except l26 (endcol, other cause) |
| the function | module automatic (all), module static l21, package (b13), package bare after import l18, `$unit` l19, class static l20 (bytes move, content SAME: strict p/n equal, CMP_FAIL other cause), interface l36 (SAME) | |
| the read | whole cont_assign (all); two assigns l01; port actual of an override l02; bit/part select l09 (SAME); concatenation l32 (equal both); procedural `initial` l33 (equal both); net declaration assignment l08 (abstains, golden clones the return typespec there: residue) | |
| where P stands | localparam, port `parameter` l29, overridden by a sized literal o01 (to EQUAL), overridden by the parent's call-valued P o02 (equal both, SAME), overridden by a call l30 (bytes, content SAME), override `.P(i)` in a generate-for o07 (SAME, equal), vector overridden by a literal o08 / by a module call o09 (equal both) | |
| package parameter | read bare after a wildcard import l12, qualified l13, qualified with an import l14, imported vector l15/x07, imported typedef'd l16, qualified typedef'd l17, in a module instantiated twice o14 | l12 l14 o14 bytes move, content SAME (strict base/verified STRICT_EQUAL, totals equal); l13 l16 l17 SAME |
| generate and multipliers | generate-if l05, generate-for of three l06, the same with an unsized argument l34, a localparam inside the loop l07: abstain (residues); module twice l03, in a generate-for of three l04 / o10 / o11 (unsized), in a generate-if l31: to EQUAL | |
| the erase (fix) | x01-x06 above | |

Coverage: of the cells where golden's copy carries the return typespec and the base's
does not, the verified law reproduces it in 52 cells, both modes (STRICT_EQUAL after, not before: 14 of F, e01 e06 of E, 36 of the verifier's grid); it abstains in
c02 l05 l06 l07 l34 (generate), l08 (net declaration), b10 (typedef'd return),
c03 (enum return), c01 / l36 (interface), and follows our Rhs's own
location in e02 e03 (below).

The one printed key (idnew), read and named: e02 / e03 (both modes),
`int_typespec '' 9:15 ^ref_typespec`. The copy clones the typespec our param_assign
Rhs carries; the evaluation replay (evalFuncLocalLitTs497) types that Rhs by the
local accumulator `automatic int unsigned s` (9:15) where golden's Rhs carries
the inner function's return (2:22). The copy replaces the base's declared-type
clone (16:14), one object beyond golden before and after, the total unchanged
(152/153/153), and the cell moves CMP_FAIL to STRICT_NOTEQUAL line (dump lines 8 to
6 default, 58 to 56 elab). Residue of the replay's reach, not of this law.

Parent records (`uhdm-strictcmp --parent 3`): the objects the law writes (the
clone and its ranges) have golden's parent kind (`^ref_typespec`); the parent
differences that show on golden against verified (t22 7, x05 5, l37 10, o10 13,
b04 1, ...) are package typespecs and import typespecs the base had the same way
(the base pairs read CMP_FAIL, so the strict walk could not reach them there).

What every cell has in common, and the cell that flips it: a single top module
(l03 l04 o10 o11 two-level); `int unsigned` functions (t-grid every type); the
call in a localparam (l29 parameter port, o01 override); one assign (l01 two);
`o` an output port (l08 net, l33 initial); the function before the parameter
(l10 a port parameter whose default calls a function declared after it); no
import (l12-l18, x01-x06); literal arguments (l25 expression, l26 call, l27
omitted).

## 3. Clauses

The implementer's table (tools/probe/r11u651repro/CLAUSES) holds on this base:
b13 / c09 (call / literal), b13 / c11 (typed / untyped), c08 / c07 (UINT clone /
negative INT), b13 / c10 (whole / under an operator), A b10 b12 c01 c02 c03. The
verifier's lines (this directory's CLAUSES): the fix (x01 / x05 a minimal pair, A
x04 / x07), and the abstentions the implementer's table did not name: the net
declaration assignment (l08), the generate-if and generate-for (l05, l06), the
Rhs typed by a local through the replay (e03, e02), the negative signed vector
value (o13).

## 4. Switch-off identity

The whole probe set of the worktree (48673 cases, the probe harness's arguments
`dut.sv --single-unit --nobuiltin`, verifier's scratch `ident1.txt`), four runs a
case: the verified binary with `R11U651_OFF=1` against the pristine binary, and
with `R11V651_OFF=1` against the implementer's rebased binary: 48673 / 48673 byte
identical with the same exit status in both comparisons. Exit statuses: 48655
cases 0 on all four, 12 cases 4 and one case 3 on all four (slang rejects them,
the same on every binary), and 5 cases 0 / 0 / 139 / 139: the implementer's
binary and `R11V651_OFF=1` die of a segmentation fault on
v11u651repro X/x01 x02 x03 x04 and O/o09 (a vector parameter overridden by a
module function call), where the base and the verified binary exit 0.
On the attack grid and the movers (146 cells, both modes, `--nobuiltin`, 292 runs
of each binary, scratch `ident_grid.txt`): `R11U651_OFF=1` gives the pristine bytes
and exit status on 292 / 292; `R11V651_OFF=1` gives the implementer's bytes on
278 and dies like it (139 on both) on the other 14: t22 l15 l37 l38 o09 o10 o13,
both modes.

## 5. Pass 660 together with this law (note 2 of the brief)

`git apply --check` of pass 660's patch on this worktree (the verified tree):
exit 0, it applies. Measured here without it: func_default_args (uhdm2rtlil,
default and testflags) moves by this law alone at y4's copy, `int_typespec 12:14`
(the localparam `int G`) to `5:22` (`g`'s return), the object golden has there
(dump lines 179 to 175); the row stays NOT_EQUAL on y1 / y2 (pass 660's folds).
Pass 660's report names y4's typespec as the one strict difference left after its
laws; this law writes exactly golden's object there. The pair is the master's to
measure at landing.

## 6. Census head 3 (one line each)

The law does not fire on any of the four (trace `R11U651_TRACE=1`, default and
--elabuhdm, each row's own command line; exit 0):

- BlackBePipeInt (surelog): no call-valued typed parameter is read whole by a
  continuous assignment; the head is a member read of a package struct pattern
  inside a kept ternary (the implementer's P/p06, p07), and the folds behind it
  (P/p03, Q/q01) are pass 648/649 ground.
- GenForStructParamBound (surelog): the head is a generate-for bound
  `CFG.HSK.DLY` where golden's leaf constant is typed by the member's int; a
  shared leaf under a generate bound, not a copy of a call-valued parameter.
- const_func_case_chain (uhdm2rtlil): the parameter is typed by a package typedef
  and overridden (golden's BIN shared with the assignment, ours a UINT copy typed
  `pk::ifmt_logic_t`), the law's typedef-return abstention and the override value's
  kind stand before it; the replay's stamp of later case arms (evalFuncLocalLitTs497)
  is the head.
- genloop_inst_no_override_pkg_param_child (uhdm2rtlil): a constant typed by a
  logic_typespec of a package struct (struct typespec copies with folded ranges;
  pass 624 withdrew a law there).

## 7. Gate

Prediction, written before the gate:
- probe: conversions r11u137repro/grid/fc/fc06_localparam,
  r11u497repro/cases/A/a03_param_call, r11u515repro/cases/CA/p04_typed_int_return,
  r11u516repro/cases/F/f04_typed_param; changes r11u294repro/cases/PS/ps25_ufcall and
  v11u294repro/cases/VS/vs16_userfn (fullname 2 to 1); only-fresh 72 (the 20 cases
  of tests/probe/r11u651repro, 8 of them moved from tools/, and the 52 of
  tests/probe/v11u651repro), all EQUAL; regressions 0.
- surelog, uhdm2rtlil: no verdict mover; content movers (both modes)
  MultiDimParamFuncCall, func_default_args, packed_func_formal_elem_width (the
  copy's typespec moves from the parameter's declared one to golden's return
  typespec).
- svtests: no verdict mover; content may move in generated core rows whose cores
  hold call-valued typed parameters (ariane / cva6, ibex, rggen, rsd, tnoc), each
  read in the content scan.

Gate on the frozen verified binary (md5 cf8ad22a071cd7f4c7a8837a542f56c6),
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit status 0:

```
probe      regressions=0 conversions=4 changes=2 only-fresh=72 only-committed=0
surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
svtests    regressions=0 conversions=0 changes=0
CONVERSION r11u137repro/grid/fc/fc06_localparam STRICT_NOTEQUAL differ:line(1) -> EQUAL
CONVERSION r11u497repro/cases/A/a03_param_call STRICT_NOTEQUAL differ:line(1) -> EQUAL
CONVERSION r11u515repro/cases/CA/p04_typed_int_return STRICT_NOTEQUAL differ:line(1) -> EQUAL
CONVERSION r11u516repro/cases/F/f04_typed_param STRICT_NOTEQUAL differ:line(1) -> EQUAL
CHANGE r11u294repro/cases/PS/ps25_ufcall STRICT_NOTEQUAL differ:fullname(2) -> differ:fullname(1) [fullname -1]
CHANGE v11u294repro/cases/VS/vs16_userfn STRICT_NOTEQUAL differ:fullname(2) -> differ:fullname(1) [fullname -1]
```

The 72 only-fresh rows read EQUAL. Every mover is a predicted one; sv-tests' one
TIMEOUT row is the baseline's.

Content scan against control/d18247841 (exit 1 = content moved): 53269 pairs differ in
bytes; 52980 STRICT_EQUAL, 72 ONLY_SWEEP (the new cases), 4 RAW_STRICT_EQUAL,
14 STRICT_NOTEQUAL, 199 NOT_EQUAL.
- probe: the 6 gate movers; r11u123canon t07 RAW (the pristine binary in this
  worktree writes the gate's bytes).
- Predicted content movers, read against golden (dump lines golden-base ->
  golden-verified, objects golden/base/verified, idnew, unreached base/verified):
  MultiDimParamFuncCall default 415 -> 411, 560/562/562, 0, 3/3; testflags
  494 -> 490, 629/664/664, 0, 40/40; func_default_args default 179 -> 175,
  237/233/233, 0, 1/1; testflags 129 -> 125, 153/149/149, 0, 1/1;
  packed_func_formal_elem_width default 402 -> 398, 529/531/531, 0, 2/2;
  testflags 352 -> 348, 445/447/447, 0, 2/2. In each the copy of the call-valued
  parameter moves from the parameter's declared int_typespec to golden's return
  typespec; nothing else moves.
- Checkout-path noise, shown by the PRISTINE binary on each row's own command line
  in this worktree (uhdm-strictcmp --canon-fullname 2 against the gate's database):
  surelog ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (both modes where
  listed) STRICT_EQUAL; uhdm2rtlil 17 ibex rows and prim_lfsr_perm, both modes,
  STRICT_EQUAL (36 rows); Tnoc both modes byte-identical (raw walk STRICT_EQUAL).
- sv-tests: 156 NOT_EQUAL (UVM testbenches, uvm_classes, uvm-examples, easyUVM,
  chapter-16 / chapter-18 UVM and constraint rows) and tnoc RAW: a spread sample
  of 20 (every 8th) STRICT_EQUAL against the pristine binary's database; tnoc raw
  walk STRICT_EQUAL, and the law does not fire in it (trace). No sv-tests row of
  the cores with call-valued typed parameters (ariane, ibex, rggen, rsd) moved.
- Downstream: the uhdm2rtlil rows whose bytes moved while their verdict stayed
  not equal are func_default_args and packed_func_formal_elem_width (both modes).

## Residues, ranked

1. Generate scopes (c02, l05, l06, l07, l34): golden clones the return typespec
   on the copy of an assignment inside a generate-if / generate-for; the law
   abstains (keeps the base's declared typespec).
2. The replay's typing of the Rhs (e02, e03): the copy follows our Rhs, located
   at the local accumulator; golden's at the inner return.
3. Net declaration assignment (l08): golden's copy carries the return typespec;
   the law reads only a continuous assignment.
4. Negative values (c04, c07, o13): the shared INT Rhs / the INT:-2 value.
5. Typedef'd, enum, interface returns and places (b10, c03, c01, l36).

## Slips

- The first identity script compared missing outputs as DIFF; fixed before it ran.
- A first grid identity loop named the pristine binary by a wrong path (every run
  read DIFF); rerun with the right path (`ident_grid.txt`).
- A list of the converted cell names (869 bytes, no corpus test) was written by a `tee` slip to a file
  under the system temporary directory; left there (no removal outside the scratch).
- One case (o03) used `int unsigned'(...)`, which Surelog rejects (SURELOG_FAIL);
  replaced by o03b `int'(...)`.

## Landing check (master, land-change 1a)

On the head after passes 661 and 660 (one conflict in
src/law/LawState.h, both sides kept), the landing binary against the
binary of the head, 24 held-out cells under `landing/` (`k01` to
`k24`), both modes: a parameter typed by a typedef of a typedef read
after an import, qualified without an import and after a header
import with two reads; a vector with its width from a parameter, with
unsized bounds, with pass 657's kept `$bits` bound, with operations
and `$clog2` as bounds; a struct, an enum, a signed vector with a
negative value, `integer`, `byte`, `longint`, `real` and `time`, a
type parameter, a packed array, a module typedef; an override by a
call in a child instantiated twice, a child whose default is the call
inside a generate-for of three and a generate-if, a localparam of a
generate-for of three, a package parameter read bare and qualified,
an interface, a parameter of the port list, pass 660's omitted
default argument, a net declaration and a port actual, one parameter
read by an assignment and an override.

| | default | elaborated |
|---|---|---|
| cells with a golden | 24 | 24 |
| exit status 0 | 24 | 24 |
| STRICT_EQUAL on the base | 7 | 7 |
| STRICT_EQUAL on the landing binary | 9 | 9 |
| nearer golden by dump lines, verdict unchanged (k09) | 1 | 1 |
| the base's bytes or distance | 14 | 14 |
| further from golden | 0 | 0 |

`k21` (a localparam set by a call that omits a default argument, read
whole by an assignment) goes from STRICT_NOTEQUAL to STRICT_EQUAL: it
is the shape pass 660 left one `line` difference short in
func_default_args.

Objects, all of them, split into reached and unreached (56 cell runs
with the clause pairs): no new unreached object, the totals and the
objects beyond golden unchanged in every cell. One cell holds keys
above golden's and the base's count, `k09` (negative values, residue
4): the four typespec objects the base writes for the two copies
stand under other keys after the pass (the located typespec of the
declaration becomes the clone of the return typespec and a
location-less vector typespec); golden has neither set, the counts
are equal (10 beyond golden before and after) and the dump is 15
lines nearer.

The first clause pair of both laws rerun in both modes (4 cells):
every pair reads as its line says.

### The landing gate

Full gate on the landing binary (the head after pass 660 with this
patch), exit 0, `regressions=0` on all five stages:

    probe      regressions=0 conversions=4 changes=2 only-fresh=72 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream regressions=0
    sv-tests   regressions=0 conversions=0 changes=0

Movers, all predicted: uhdm2rtlil func_default_args in both modes from
STRICT_NOTEQUAL to CMP_EQUAL (pass 660 had left it one `line`
difference short: the typespec this law writes); probe r11u137repro
fc06_localparam, r11u497repro A/a03_param_call, r11u515repro
CA/p04_typed_int_return and r11u516repro F/f04_typed_param to EQUAL,
r11u294repro PS/ps25_ufcall and v11u294repro VS/vs16_userfn one
`fullname` difference nearer. Content scan against the control sweep of
the head: the 72 new cases, those rows and two open rows read against
golden by all objects in both modes: MultiDimParamFuncCall (Surelog
suite) and packed_func_formal_elem_width (uhdm2rtlil), each one object
of ours golden lacks and one of golden's ours lacks fewer, totals
unchanged. No other row moved.
