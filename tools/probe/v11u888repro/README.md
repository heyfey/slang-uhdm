# Pass 888 (verifier): ACCEPT-WITH-FIX

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>`, ours.
Base: the scratch commit of slot G (pushed head 135b6976ab plus pass 885 as
verified).  base = that tree's build; rebased = the implementer's patch on it
(merged clean, prep log `prepv=0`); verified = rebased plus the fixes below.
Judged by object keys (idlist23, golden / base / patched, both views) and by
the strict comparator (`--parent 1` for the parent, reading only).

## Verdict per law

| law | verdict | rule written twice? |
|---|---|---|
| § timeInitVarIsNet888 | ACCEPT-WITH-FIX | was: its predicate and § timeModVarIsNet406's are one rule (same clauses; `const` and the system-call abstention exist only with an initializer). Now one predicate: `timeDeclIsNet888(sym, needInit)` answers both halves in makeVar (§ timeDeclOnePredicate888v); 406's text is reached only with R11V888_ONEPRED_OFF (same bytes either way) |
| § structMemberVarInit888 | ACCEPT-WITH-FIX | no: the older rule is unnamed code (`literalInitNet`, PartSelectInFor, no §) in the same branch; the law is the member-scan-first decision placed before it. Fixed: a `wire` declaration abstains (it added a cont_assign with a fresh logic_net), and the literal is written at the struct's width |
| § dpiOpenArrayFormalIsDynamic888 | ACCEPT | no: the dynamic-array formal's own arm is CALLED (its condition widened by `open888`, one loop for one or more unsized dimensions), not copied; the typespec unwrap asks the same helper |
| § dpiExportBelowProto888 | ACCEPT-WITH-FIX | no: pass 216 measured the shape (FENCE 3 of `dpiExportItem216`, its R2) and fenced it out; this is its first implementation. The class, clone and DPI-import guards had no legal source: cut (§ dpiExportGuardsCut888v); the generate guard IS reachable (X/x_gen_task_below, golden the same two entries): a named abstention |

## Item (0): the four cells with an object "neither golden nor the base has"

v31 (`time x = pk::TP;`), v32 (`time x = A + B;` imported), r11u505 P/p15_pkg,
r11v54 grid/xb5, and the verifier's P grid (p02, p05, p07, p10, p12):

- REACHED: yes.  The constant is the cont_assign's vpiRhs (dump: `cont_assign
  ... vpiRhs: constant 5:12 UINT:7`), in the database as written with the
  collection on; golden's constant is the same object with `vpiParent:
  cont_assign`.  The key reading (`constant '' 5:12 ^-`) is a parent artefact.
- Comparators: uhdm-cmp equal and STRICT_EQUAL in both views for v31, v32 and
  every P-grid time cell.  `--parent 1`: v31 `constant 5:12 UINT:7 parent=1`
  (d and e), v32 `time_typespec 7:3 parent=4` (d) / 3 (e).
- Root cause: the net declaration assignment's right side for a package
  parameter fold (`emitContAssigns`, the ModuleNda cell, the fold of
  ExprEmit's package-parameter arm) leaves the whole-right-side constant
  unparented (qualified read) or at the parameter's param_assign (an
  imported read), and the net's typespec at its ref_typespec.  The base has
  exactly these parents on the `reg` and `wire` twins: P/p01 `reg [63:0] x =
  pk::TP` (parent=1), p03 `wire`, p06 and p11 imported, p08, p09, v33, v34:
  all STRICT_EQUAL and STRICT_NOTEQUAL parent on the base.
- Decision: not fixed, no abstention.  Abstaining would keep the base's
  CMP_FAIL time_var where the law gives golden's objects and values; the fix
  of the parent is a change of the net declaration writer for every `reg`,
  `wire` and `time` net reading a package parameter (many equal rows, parent
  only, no verdict) with three different parent rules (qualified,
  imported, operation).  Residue, minimal source P/p01_reg_pk (base).

## Item (a): the tables

### `time` and its neighbours (module body, `x = 1`, both views; golden / base / verified)

| declaration | golden | base | verified |
|---|---|---|---|
| time, time unsigned, static time, (* attr *) time, time x = 5, y | logic_net + nda | time_var | logic_net + nda, STRICT_EQUAL |
| realtime, real, shortreal, integer, integer unsigned, int, shortint, longint, byte, bit, bit [3:0], logic, logic [3:0], string, enum | the variable | the variable | = |
| reg, reg [3:0] | logic_net + nda | = | = |
| chandle = null | chandle_var | CMP_FAIL (other) | = base |
| typedef time, type parameter = time | time_var | = | = |
| var time (no init) | time_var | = | = |
| struct packed { time f; } x = 1 | struct_var | struct_net + nda | struct_var, EQUAL (§ structMemberVarInit888) |
| class member, task static local, initial static local, $unit | the variable | = | = |
| generate-if, generate-for, interface (with or without init) | logic_net (+ nda) | time_var or none | = base (406's abstention) |
| module inside a generate block | logic_net + nda | time_var | EQUAL |

`time` is alone among the integer atoms; `realtime` is a time_var.
Initializer forms (time x = ...): literal, based unsized, `'1`, `-1`, `5ns`,
`{..}`, `P ? 2 : 3`, a parameter, a package parameter (qualified, imported, an
int one, `+ 1`, two declarators), another variable: all EQUAL.  A user
function `f()`: CF, golden folds the call, ours keeps the func_call at the
cell: the base's reg twin T/t_reg_userfn has the same func_call (residue,
pass 887's ground).

System calls (golden logic_net + nda in every form; base reg twin):
$time, $realtime, $random CF; $unsigned(3) CF; $clog2(4), $bits(y),
1 + $clog2(4) EQUAL.  The abstention is "anywhere in the expression" (the
visitor; c_time_plus abstains).  It is wider than the defect by the three
folded forms: a gap (C/c_time_clog2, c_time_bits, c_time_plus), not a break.

### Packed struct with an enum member (module body; golden / base / verified)

| initializer | golden | base | rebased | verified |
|---|---|---|---|---|
| 1'b1, 2 declarators, two instances, pkg typedef, another struct var | struct_var + Expr | struct_net + nda | EQUAL | EQUAL |
| '0, '1, 1, 8'h12 (1-bit and 4-bit structs, enum or mixed members) | struct_var, literal at the struct width | struct_net + nda (the same constant) | CF: size -1 / -1 / 64 / 8, a value neither has | EQUAL (§ structVarLitAtTarget888v) |
| `wire s_t x = 1'b1` | struct_var + Expr | struct_net + nda | CF: + cont_assign with a fresh logic_net (break) | = base (§ structMemberVarInitWireAbstains888v) |
| var s_t x = 1'b1 | struct_var | CF | SN endcol | SN endcol (span; residue) |
| anonymous struct | struct_var | CF | SN endcol | = |
| (* keep *) | struct_var + attribute | CF | CF (attribute missing, 12 keys to 0) | = |
| parameter P, '{..} | struct_var | CF | = base (abstention) | = |
| expression, concatenation | struct_var | EQUAL | = | = |
| generate-for | struct_var | CF | = base (abstention) | = |
| logic, nested logic, int, bit, union members | as the base | = | = | = |

### DPI open-array formals and dynamic formals

EQUAL in both views (base CF): int, bit [7:0], logic, logic [3:0] [][],
byte [][][], shortint, real, string, chandle, output, inout, two formals, no
direction, context task, pure with a return, a C name, package, $unit,
interface, generate block; ordinary functions `[][]` in a task, package,
class, `[][][]`.  Residues: a typedef element (SN type), mixed `[][4]`,
`[4][]` (D/d18: nearer, not equal), packed `bit []` (D/d17, base bytes).

### Exports below their definition

EQUAL (base CF): a function, a task with a C name, two subroutines, above and
below mixed, a program, an interface function, two instances, a task with
input and output formals, a called function, an export followed by another
item.  Golden's entry at the export item is a `function` of the
subroutine's name for a task and for a function (vpiAccessType 3,
vpiDPICStr 2, no io_decl, the item's span).  Abstentions: package (d23,
X/x_pkg_func_below), `$unit` (d24), generate block (X/x_gen_task_below).

### vpiSize of `reg x [-2:2]` (t_dpi_open)

| range | golden | ours (LRM) |
|---|---|---|
| [0:4] [4:0] [1:5] | 5 | 5 |
| [-4:-1] | 4 | 4 |
| [-2:2] [2:-2] | -3 | 5 |
| [-1:0] | none (0) | 2 |

A Surelog fault, not copied: compileRanges reads the bounds as uint64_t
(CompileExpression.cpp about 5250) and compares them unsigned; IEEE
1800-2017 7.4.2 / 20.7.  Cells R/ra_*.  t_dpi_open.v default is a candidate
for the list of failing tests with this reason.

## Item (b): rows with a module-body `time` declaration with an initializer

Unisim (XilinxUnisimLibrary): STARTUPE2 (71), STARTUPE3 (70), MMCME2_ADV
(1285), MMCME3_ADV (1213), MMCME4_ADV (1224), PLLE2_ADV (212-214) convert
(§ timeInitVarIsNet888; `time fb_delay=0, clkvco_delay, ...` and
`time clkout_ps_eg = 0;`); FIFO18E1 (561-568) and FIFO36E1 (591-598) move and
stay open (another mechanism).  Elsewhere in the Surelog suite the
declarations stand in packages (ariane tb_pkg), interfaces (uart_if,
jtag_if), classes or tasks (gpio_scoreboard, clk_rst_if, Tnoc): out of the
law's scope.

## Neighbours (base against verified, bytes, both views)

4059 cells (the implementer's 3686 plus passes 885's directories): 35 moved,
none under tests/probe, no exit status moved.  14 of them have no database
on either side (slang rejects the cell or Surelog fails: the byte comparison
of two absent files).  The other 21: 17 to STRICT_EQUAL, G/g05 14 to 5 keys,
VL/vl01 CF to SN line, r11u505 P/p15_pkg 28 to 17 and r11v54 grid/xb5 55 to
45 (each one parent key, item (0)).  v11u885 K/k09_time converts (pass 885's
cell, `time` in its ground).

## Switch-off identity

258 cells with a database (266 minus 8 slang or Surelog rejects), both
views: R11U888_OFF + R11V888_OFF gives the base's bytes, R11V888_OFF gives
rebased's bytes, every cell.  R11V888_ONEPRED_OFF and R11V888_EXPGUARD_OFF
move no cell (the same bytes by construction).

## Gate prediction (written before the gate)

Surelog stage: regressions=0; conversions: pass 885's 7 lines plus the
implementer's 17 (Icarus decl_assign1 d,t; Unisim STARTUPE2, STARTUPE3,
MMCME2_ADV, MMCME3_ADV, MMCME4_ADV, PLLE2_ADV d,t; Verilator t_dpi_openfirst,
t_dpi_qw, t_enum_name3 d) = 24.  Probe: regressions=0, only-fresh = 186
(passes 885) + 33 + 70 = 289.  uhdm2rtlil and sv-tests: no mover.  Content
movers: the above, FIFO18E1/FIFO36E1, t_dpi_open, AzadiRTL t and Earlgrey
(pass 885's), issue_00655.

## Gate (verified binary; stages probe, surelog, uhdm2rtlil, svtests): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=289 (186 of
  pass 885, 33 of the implementer, 70 of this verifier), as predicted.
- evidence: runs=151148 deaths=4 exit5=4, all four known (tu03_packed_fn,
  cq04_param, both views): 0 new.
- surelog: regressions=0 conversions=24 changes=0: the 7 lines of pass 885
  and the 17 of this pass, exactly the prediction.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

## Content scan (gate against control/base883, two jobs)

323 databases moved: 289 fresh probe cases and 34 suite lines.  The 24
conversion lines; the rest, by bytes against the base binary's database
(vg.sh, golden cache hits only):

| row | base vs verified | object keys to golden (base, verified, extra) |
|---|---|---|
| YosysTests issue_00655 d, t | STRICT_EQUAL (pass 885's) | 11, 11, 0 |
| AzadiRTL t | STRICT_EQUAL (pass 885's) | unchanged |
| Earlgrey_f49474bc d, t | not rerun (the brief forbids it); pass 885's list names it, the implementer's scan of pass 888 alone does not | |
| Unisim FIFO18E1.v d, t | moved | 227, 141, 0 |
| Unisim FIFO36E1.v d, t | moved | 227, 141, 0 |
| Verilator t_dpi_open.v d | moved | 169, 0, 0 (vpiSize only: the Surelog fault above) |

No uhdm2rtlil row moved, no sv-tests row moved (the tnoc and t07 readings
are the known RAW_STRICT_EQUAL noise), every UVM row STRICT_EQUAL.

## Rows left (first keys on the verified gate)

| row | go / oo | first difference | minimal source |
|---|---|---|---|
| t_dpi_open.v d | 0 / 0 | array_net vpiSize -3 for `reg x [-2:2]` (Surelog fault) | R/ra_m2_2, r11u888 R/r04 |
| t_dpi_string.v d | 7 / 0 | golden `assignment 14:17 ^named_begin DSM`, a string_var under a named block of a generate region | r11u888 R/r02 |
| t_display_string.v d | 1 / 4 | ours `func_call foo 12:29 ^param_assign` (the localparam's call not folded) | r11u888 R/r03 |
| issue_00314 top.v d, t | 22 / 1 | golden `logic_var lbuf`, `logic_var diff`, `integer_var i` under the task's `begin`: the VARIABLES of a task body (their ranges read the task's parameters) | r11u888 R/r01 |
| pr377.v d, t | 0 / 12 | ours a second logic_net `A` with its range typespec | r11u888 R/r05 |
| t_udp.v d | 4 / 3 | golden's constants of the primitive delay unparented (ours at the part_select), the REAL 0.1 | r11u888 R/r06 |

## Residues of the laws

- The parent of a package-parameter fold in a net declaration assignment
  (item (0)): P/p01_reg_pk on the base.
- `time x = f();` (user function): the call kept where golden folds; the
  base's reg twin T/t_reg_userfn the same.
- `time x = $time;` and the other system calls: the abstention (C grid).
- `time` in a generate block, generate-for, interface: 406's abstention.
- `wire s_t x = 1'b1;`, `var s_t`, anonymous struct (endcol), (* attr *),
  a parameter or a pattern initializer of an enum-member struct.
- DPI: a typedef element (SN type), mixed `[][4]` / `[4][]`, packed `bit []`.
- Exports: package, `$unit`, generate block.

## Surelog bugs

One: the unpacked size of a range that crosses zero (record outside the
repository, not filed).

## Slips

The three edits of `timeDeclIsNet888` in src/EmitHelpers.h were made by a
small script of exact replacements instead of the Edit tool (the result is
the same three replacements; the build and every cell above are on it).

## Landing check (master, land-change 1a)

The verified patch was applied on the head that holds passes 885 and
887 and on pass 886 as verified (the verifier's base held pass 885
only). Nothing conflicted: src/EmitHelpers.h and src/TaskFuncEmit.cpp
are the verifier's byte for byte, and the pass's hunks of
src/ModuleEmit.cpp and src/TypeEmit.cpp are the verifier's line for
line. The base binary of this check is the landing build of pass
886, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | variables of the built-in data types declared with an initializer in a module body | not equal | STRICT_EQUAL, both views |
| z02 | variables and nets of typedef types with an initializer, with and without a keyword | not equal | the same bytes, both views |
| z03 | variables declared in generate blocks and in an interface, with and without an initializer | not equal | the same bytes, both views |
| z04 | DPI imports and exports of functions and tasks with several formal shapes | not equal | STRICT_EQUAL, both views |

z02 and z03 hold what the laws abstain on (a typedef of `time`, a
generate block, an interface) and keep the base's bytes.

Deaths: the patched binary was run on every source of the pass's four
directories (265 sources) in both views: 524 runs exit 0 and 6 exit 3
(slang rejects the three sources of `cases/X` the verifier names).

Held cells (the landing cells of the earlier passes, pass 886
included: 372 and 370 a view): every one writes the same bytes before
and after in each view. Two cells of the elaborated view,
`v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand (the same bytes): Surelog did not give a golden for
them in this run. `v11u844repro/landing/z04` has no database on
either binary.

Own cells (261 a view): the 103 gated cases (33 of the implementer,
70 of the verifier) are STRICT_EQUAL after in both views (12 before).
Of the 158 evidence cells 88 are equal in the default view and 91 in
the elaborated view (76 and 79 before). The others are the residues
the two READMEs name. By reached object keys no cell view is further
from golden than before and 226 are nearer. In 24 cell views (12
cells: a `time` initialised from a package parameter, a
concatenation, a conditional, a signed literal or a user function) a
key reads new that neither golden nor the base has: each differs from
golden's key in the parent only, which is not part of equal (the
verifier's item (0)); 10 of the 12 cells are STRICT_EQUAL.

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 886:

    probe       regressions=0 conversions=0 changes=0 only-fresh=284 only-committed=0
    evidence    runs=152307 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=55 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: Icarus
decl_assign1.v and Unisim STARTUPE2.v, STARTUPE3.v, MMCME2_ADV.v,
MMCME3_ADV.v, MMCME4_ADV.v and PLLE2_ADV.v in both modes, Verilator
t_dpi_openfirst.v, t_dpi_qw.v and t_enum_name3.v in the default mode
(17 lines), and the 103 fresh probe cases (33 of the implementer, 70
of the verifier), all EQUAL. Content scan against the control sweep
of the head: the 344 moved databases are the 125 of this pass (its
103 cases, the 17 lines, Unisim FIFO18E1.v and FIFO36E1.v in both
modes and Verilator t_dpi_open.v, open and nearer to golden) and the
219 of pass 886's verifier, and none else.
