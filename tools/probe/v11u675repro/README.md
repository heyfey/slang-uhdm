# v11u675: verification of pass 675

Verifier of r11u675 on base f8394d74a (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). The implementer's tree was verified as it stood (its
binary md5 a544b8cd…, identical to its final binary). Grids: `cases/` here
(residues and evidence) and `tests/probe/v11u675repro/cases/` (strictly equal
in both modes on the verified binary, each with a LAW file). Direction: LHS /
`<` / golden = Surelog; RHS / `>` = ours.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § strContTokenEnd675 | R11U675_STRCONTEND_OFF | ACCEPT-WITH-FIX: § strContCrNotCounted675v (R11V675_CRLFLEN_OFF) |
| § unitOobLastCallParent675 | R11U675_OOBCALLPARENT_OFF | ACCEPT (abstentions named on golden pairs: interface, program, generate, class, package, `$unit` subroutine) |
| § catReplFoldUnparented675 | R11U675_CATREPLUNPARENT_OFF | ACCEPT |

`R11V675_OFF=1` drops the fix; `R11U675_OFF=1` drops the pass (fix included).

## The fix

**§ strContCrNotCounted675v** (src/UhdmExporter.cpp, `strContEnd675`). The
token-end column counted the carriage return of a CRLF continuation: the
implementer's m01 with CRLF line ends (VS w02_crlf) read golden 2:6-2:38,
ours 2:6-2:39, a value neither golden nor the base (3:16) wrote. Golden's end
is the LF file's end, so a CR inside the literal is not counted. With the fix
w02_crlf is STRICT_EQUAL in both modes; R11V675_CRLFLEN_OFF gives the
implementer's bytes back on it. (The attribute's STRING value keeps the CR in
ours and in the base; the strict comparator does not read it as a
difference; not this law's field.)

## The master's 11 held-out cells (lc675)

Same on the implementer's and on the verified binary (default / `-elabuhdm`):

| Cell | base | verified | object audit |
|---|---|---|---|
| o01 many callers | STRICT_NOTEQUAL / STRICT_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | no flag |
| o02 name order vs hierarchy | STRICT_NOTEQUAL / STRICT_NOTEQUAL | STRICT_EQUAL / STRICT_EQUAL | no flag |
| o03 generate and class calls | STRICT_NOTEQUAL ×2 | same bytes (abstains) | no flag |
| o04 package / module classes | CMP_FAIL ×2 | same bytes | no flag |
| o05 interface, program, default arg | CMP_FAIL ×2 | same bytes (abstains) | no flag |
| r01 replication positions | CMP_FAIL ×2 (gn 111/575) | CMP_FAIL ×2 (gn 76/308) | no flag |
| r02 other parents | CMP_FAIL ×2 (gn 34/396) | CMP_FAIL ×2 (gn 29/391) | no flag |
| r03 generate, array, twice | STRICT_NOTEQUAL ×2 | STRICT_EQUAL ×2 | no flag |
| s01 continued string places | STRICT_NOTEQUAL ×2 | STRICT_EQUAL ×2 | no flag |
| s02 three lines, not last | CMP_FAIL ×2 (gn 20/46) | CMP_FAIL ×2 (gn 16/42) | no flag |
| s03 one-line controls | STRICT_EQUAL ×2 | same bytes | no flag |

o01, o02, r03, s01 are under `tests/probe/v11u675repro/cases/LC/`; the rest
under `cases/LC/` here.

### o05 (trace: `abstain R::f`, `abstain R::h`)

The law abstains on both methods on its clause "any call in an interface or a
program". Golden: `R::h` (called in interface `ifc` and in `top`'s continuous
assignment) is parented to top's `assign` call (`work@top.R::h`); `R::f`
(called in program `pg` and in top's `final`) to the program's call through
the elaborated program instance (`work@top.p.R::f`). Where each stands, on
pairs (cases/VO here unless marked):

- **Interfaces** are module definitions in the name order: v01 (`ifc` <
  `top`: golden top's call) / v02 (`zz` > `top`: golden `work@zz.R::f`); an
  interface alone v03 (`work@ifc.R::f`), uninstantiated v16 (`work@zz`). The
  law abstains (named; extending it to interface definitions is the next
  step, not done here).
- **Programs**: golden always takes the program's call through the
  elaborated instance (`work@top.p.R::f`), whatever the program's name: v05
  (`aa`) / v06 (`zz`), v04 alone. Programs compile after modules and then
  elaborate: the law abstains (named).
- **Continuous assignments and final blocks** stand in the module's source
  order with initial blocks: tests VO v07 (initial then final: final) / v08
  (final then initial: initial), both converted; v18 (final then assign:
  assign) / v19 (assign then final: final), v17 (assign then initial:
  initial): the law's parent and name are golden's, the cells stay CMP_FAIL
  for the call arguments' typed constants (another cause, the implementer's
  o26/o27 residue).

### o04

What is left is not this law's ground: (1) the class `M` declared in the
module: golden lists its out-of-body `M::f` on the MODULE (`work@top.M::f`,
parent the call), ours as a method of the class (`work@top::M::f`), a listing
cause of module-scope classes (the law reads the design's `$unit` methods
only); (2) the parents of the call arguments (`P::f(1)`, `Q::f(3)`,
`M::f(4)`: golden parents them to the call, the implementer's named residue);
(3) the order of three int_typespecs. The package class's `pk::P::f` is the
same in both.

### o03 and the generate / class abstention, on pairs

Golden's choice: a call in a generate scope wins over every module call,
before or after it in source and against a later-named module: v20 (generate
first) / v21 (generate last) both `work@top.g.R::f`; v24 (`zz` sorts after
`top`) still the generate's. A call in a class method wins over every module
call wherever the class stands: v22 (class first) / v23 (class last) both
`work@U::run::R::f`. The law does not model the elaborated or class call and
abstains; the pairs are in CLAUSES.

### The order rule attacked

All converted (STRICT_EQUAL both modes, tests VO): names that sort by case
(v10: `B`, `a`: golden `a`, byte order, not case-folded), by digits (v11:
`m10`, `m2`: golden `m2`, byte order, not natural), a module instantiated
nowhere beside the top (v12 `zz` after `top`: zz's / v13 `aa`: top's), a
parameterized child instantiated twice with different values (v14: the
definition's call, `work@zz.R::f`), a child instantiated only inside a
generate-if (v28: the definition's call), a default argument omitted (v26),
two `$unit` classes with methods of the same name (v29), a body that pass
670's eager binding reaches (v25). A second source file on the command line:
not measured (the cell runner passes one file). A package function calling
the method (v15) and a `$unit` function calling it (v09): golden takes the
module's call, the law abstains (a named gap). A module never instantiated:
v12/v13 (it is a top in both tools).

v27 (an out-of-body method calls the method, a module calls both): golden's
parent of `R::f` is the module call; ours is the same, but only because our
inner call has no `vpiFunction` binding (another cause); with that binding
the law would abstain there.

### r01 and r02 (§ catReplFoldUnparented675)

The law fires on every replication that is a direct operand of a
concatenation in an elaborated port actual: r01 u0 (first), u1 (last), u2
(two, middle), u3 (in a nested concatenation, count `(Pad-6)`), u4 (literal
count, multi-bit `2'b10`), u5 (positional); r02 u4 (concatenation under
`|`). In each golden's constant is the same object: no `vpiParent`, ref_typespec
with no full name, actual an int_typespec, listed as the operand of the port's
HighConn operation (reached). What is left: r01 u5 (positional): golden lists
a `ref_module` for the definition's positional instance, ours none (another
cause); the int_typespec of each folded constant carries `UINT:<element
width>` in golden, none in ours (base the same). r02: `~{Pad{1'b0}}` inside a
concatenation: golden folds the whole `~` to a 32-bit constant 4294967295,
ours keeps `~` over the folded replication (another fold; the replication is
the operand of `~`, not of the concatenation: outside the clause); a ternary
arm (u1) keeps the ternary as parent (the implementer's r16); the whole actual
(u0), `{8{i}}` (u2) and the continuous assignment are equal. The definition
view (default mode, the module's `ref_module`): golden keeps the unfolded
replication operation (opType 34, `ref_obj work@top.u0.data_i.Pad`) with the
concatenation as parent; the law does not touch it (ours equal there).

### s02 (§ strContTokenEnd675)

Every span is golden's after the law: the three-line string, the first
operand of a concatenation, an attribute followed by a second attribute, a
parameter override, a ternary arm. Left: the values of the two
concatenations of continued strings (`localparam string B = {"aa \<nl>bb",
"cc"}`: golden keeps the backslash-newline in the folded value, size 72;
ours drops it, size 56): a value of another fold, not a span. In
`-elabuhdm` two standalone cont_assign listings (base the same).

## Attack grid (held out), both modes, pristine against verified

| Grid | cells | converted | residues (cause) | away from golden | object flags |
|---|---|---|---|---|---|
| VO (`$unit` out-of-body calls) | 29 | 11 | 18 (abstentions named above; v09 v15 v17-v19 v27 other causes) | 0 | 0 |
| VS (continued strings) | 12 | 7 (w02 with the fix) | w06 instance span starts at its attribute; w07 no attribute in a generate block; w09 package parameter fold; w10 no attribute on an interface variable (all base's bytes); w04 w11 equal on both | 0 | 0 |
| LC (master's) | 11 | 4 | 7 (above) | 0 | 0 |
| implementer's (r11u675repro) | 68 | as its README | as its README | 0 | 0 |

Coverage of § unitOobLastCallParent675 on cells where golden parents the
method to a module call: VO 18 cells; the law writes golden's parent and
name in 15 (11 converted; v17, v18, v19, v27 CMP_FAIL for another cause), 3
named gaps where it abstains (v01 an interface call beside, v09 a `$unit`
function's call beside, v15 a package function's call beside). Every
abstaining cell is the base's bytes.

Object audit (`lcobjects.sh`: idlist of golden, base, verified; idnew; the
reached objects beyond golden): 240 cell-modes, no flag. No crash (every run
wrote its database).

Axes every cell shares and the cell that flips each: one class per cell (v29
two), the method `f(int a)` (v26 a default argument, o05 two methods, the
implementer's task o12), `initial` calls (v07/v08 final, v17-v19 assign),
the top named `top` (v10, v11, v12, v13 other names), one instance (v14 two,
v28 in a generate), one file (not flipped: the runner takes one file).

## Switch-off identity

`R11U675_OFF=1 R11V675_OFF=1` and `R11U675_OFF=1` alone: the verified
binary's database equals the pristine binary's byte for byte on all 120 cells
of every grid, both modes (240 + 120). `R11U675_OOBCALLPARENT_OFF` alone on
the OB and pass 670's QB grids: 56 of 56 the pristine bytes.
`R11U675_STRCONTEND_OFF` alone on the uhdm2rtlil and Surelog suite sources
with a continued string that slang accepts without flags (6 sources): the
pristine bytes.

## Pass 670 against pass 675

§ unitOobBodyBindsAsUnitSub670 binds references inside the body of a `$unit`
class's out-of-body method; § unitOobLastCallParent675 sets the method's
parent and names. On the OB grid and pass 670's QB grid with one law switched
off at a time: the other's result stands (QB 27 cells STRICT_EQUAL with 675
off, unchanged by 675; OB conversions the same with 670 off). Cross cell
v25 (a body 670 binds, called from a module): both on STRICT_EQUAL; 675 off:
fullname only; 670 off: CMP_FAIL with 675's names still golden's (16 dump
lines against 89 with both off). Neither undoes the other.

## The left rows

- **unpacked_struct_member_default**: checked on the pinned Surelog with a
  minimal case (`initial p.lo = 4'h7; assign o = p.lo;`): the elaborated
  right-hand side is the default `4'h5`, both modes. IEEE 1800-2017 7.2.2,
  10.3.2, 11.2.1 decide it: an internal record was written (not committed).
- **ClogParam, ClogOfParamOfInstanceInitializedByStructMember**: the
  minimal case (`child #(.Depth(Info.x))` with `Info = info_t'(10)`) shows
  golden leaving the override `Info.x` unfolded (`hier_path`, member ref
  unresolved) and `$clog2(Info.x)` unfolded. The parameter object's
  `UINT:999` is Surelog's general form (a plain `localparam` override writes
  it too, with the param_assign carrying the value), so nothing in the
  database contradicts the source: an unevaluated expression is a
  representation choice the LRM does not decide. No draft.

## Movers predicted before the gate

- surelog: TfClassTypedDefault (default, testflags) converts.
- uhdm2rtlil: concat_folded_replication_port_actual and
  yosys_issue_4871_multiline_string (default, testflags) convert.
- probe: r11u432repro TN/tn13, TP/tp04; r11u479repro PC/pc11, PC/pc11u;
  v11u402repro VO/vo02_static_used; v11u424repro VP/vp04; v11u501repro
  VA/va04_extern; v11u137repro brk/e01_repl_in_concat convert; 65 only-fresh
  (the implementer's 44, this pass's 21).
- svtests: none named. A `$unit` class's out-of-body static method called
  as `C::m(...)` from a module may move a row (a conversion if it does);
  none expected to regress.

## Gate (verified binary, md5 51031a64…; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`), exit 0

- probe: regressions=0 conversions=8 changes=0 only-fresh=65 only-committed=0
  (the 8 predicted: r11u432 TN/tn13, TP/tp04; r11u479 PC/pc11, PC/pc11u;
  v11u137 brk/e01_repl_in_concat; v11u402 VO/vo02_static_used; v11u424
  VP/vp04; v11u501 VA/va04_extern).
- surelog: regressions=0 conversions=2 (TfClassTypedDefault default,
  testflags).
- uhdm2rtlil: regressions=0 conversions=4 (concat_folded_replication_port_actual,
  yosys_issue_4871_multiline_string; default, testflags).
- svtests: regressions=0 conversions=0 changes=0.

Every mover was predicted; no unpredicted mover.

## Content scan (gate against the control sweep of f8394d74a)

280 pairs moved in content: 65 ONLY_SWEEP (this pass's new cases), 14 the
conversions above, 2 ApbSlave (`col`, the checkout path) and 199 NOT_EQUAL
(the ibex and prim_lfsr_perm uhdm2rtlil rows, SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard, and sv-tests' UVM, chapter-16 `-uvm` and chapter-18
rows): the checkout path in `__FILE__` strings. The pristine binary rerun on
each row's own command line in this worktree reads STRICT_EQUAL
(`--canon-fullname 2`) against the gate's database: all 45 suite pairs and
23 sv-tests pairs (every seventh). No open row moved; no uhdm2rtlil row's
bytes moved while its verdict stayed not equal.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 674, landing binary against
the control binary of that head: 11 held-out cells (`landing/`) and
the first pair of every clause table, 19 cells, both modes. Every run
exits 0 and no cell is further from golden. In each mode 9 convert to
STRICT_EQUAL, 4 stay equal and 6 stay open. No cell holds a key above
golden's and the base's count, none a new object without a parent
that golden does not have the same way; reached objects beyond
golden over all cells 203 to 104.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog: 2 conversions (TfClassTypedDefault in both modes).
uhdm2rtlil: 4 conversions (concat_folded_replication_port_actual and
yosys_issue_4871_multiline_string in both modes). sv-tests and
downstream: no row changed. Probe: 8 conversions (r11u432repro
TN/tn13 and TP/tp04, r11u479repro PC/pc11 and pc11u, v11u137repro
brk/e01_repl_in_concat, v11u402repro VO/vo02_static_used,
v11u424repro VP/vp04, v11u501repro VA/va04_extern) and 65 new cases,
all equal. Content scan against the control sweep: the converted
rows and nothing else.
