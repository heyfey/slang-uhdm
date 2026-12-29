# Pass 856, verifier (v11u856repro)

Direction in every diff and log: LHS, `-`, golden = Surelog; RHS, `+` = ours.

Base: the master's scratch commit db92fc21ba (the pushed head 40f5ce0280
plus pass 854 as its implementer delivered it), its build `pristine.bin`.
Pass 856 as the master moved it there (`git apply -3`, no marker), its
build `rebased.bin` (the tree's build, same md5). The verified tree's build
is `verified.bin`. Pins slang v12.3, Surelog / UHDM v2.3, uhdm2rtlil v0.71.5.
Cells judged by `uhdm-cmp` + the strict comparator and by object keys
(`idlist23`: kind, name, line:col, parent kind and name) golden / base /
patched, both views (`-parse` / `-parse -elabuhdm`).

## Verdict per law

| law | verdict | what changed |
|---|---|---|
| § hierStmtCallMethodShape856 | ACCEPT-WITH-FIX | named actuals in written order (§ hierStmtCallNamedArgsWritten856v); the argument of item (a) repaired at the expression arm (§ dottedCallBlankSpelling856v) |
| § disableChainCutAtLateParent856 | ACCEPT-WITH-FIX (no byte changes) | its list of breakers is now ONE predicate with pass 605's walk (`lateParentedStmt856v`, src/EmitHelpers.h) |
| genDeclStmtAttrs856 | REJECTED, removed (written twice) | pass 854's genDeclAttrs854 decides it; see item (b) |
| § forHeaderAtomVarKind856 | ACCEPT-WITH-FIX | the kind now comes from `makeReturnVar` (one function); abstains on a typedef'd atom in a generate block's definition copy (§ forVarGenDefAliasAbstains856v) |

## The master's items

### (a) Verilator/t_func_dotted.v: the two objects past golden and the base

`ma. checkName (ma. getName(1'b0));` (lines 40 and 112). The call
statement is § hierStmtCallMethodShape856's method_func_call; its argument
`ma. getName(1'b0)` is an EXPRESSION-position dotted call. The base's arm
for that (`emitExpr`, ExprEmit.cpp, `if (!callStmtCtx0)`) is no law of its
own: its `plainH` test ("plain dotted identifiers only", no blank, tab or
line break in the callee text) has no § name and no pair in tests/LAWS.md.
Golden does not separate the spellings: grid BL (32 cells x 2 views: the
callee written `u.f(1)` s0, `u. f(1)` s1, `u .f(1)` s2, `u . f (1)` s3,
`u.`+line break+`f(1)` s4, `u./*c*/f(1)` s5, `u.  v. h(1)` s6 against
`u.v.h(1)` s7; as a right side R, an if condition I, a task's argument A,
the argument of a dotted call statement S) shows golden's hier_path `u.f`
(name without blanks), its ref_obj `u` and method_func_call `f` at their
own tokens, the path spanning the invocation, in every spelling and every
position. The base wrote a bound func_call for s1-s6 in all four positions
(the condition at line 105 of the row too). So the clause is a fault of that
arm and is repaired there: § dottedCallBlankSpelling856v
(`R11V856_DOTBLANK_OFF`) reads the callee's names past blanks, line breaks
and comments, writes the hier_path name without them and locates each
element at its own token.

| BL (both views) | base | 856 as delivered | verified |
|---|---|---|---|
| s0, s7 in R / I / A | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL |
| s1-s6 in R / I / A (18 cells) | CMP_FAIL | CMP_FAIL (same bytes) | STRICT_EQUAL |
| S s0, s7 | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL |
| S s1-s6 | CMP_FAIL | CMP_FAIL, a func_call under the method_func_call | STRICT_EQUAL |

The row: keys golden-only / ours-only 67 / 47 (base) -> 32 / 16 (as
delivered, 2 keys past golden and base) -> 2 / 2 (verified), 0 keys past
golden and base; uhdm-cmp equal, STRICT_NOTEQUAL `col` only: two
`delay_control` at 104:19 / 129:19 where golden has 104:2 / 129:2 (`` `ifndef
verilator #1; `endif``: the column of a statement after a conditional
directive on its line, a preprocessor residue of no law here).

### (b) genDeclStmtAttrs856 is pass 854's genDeclAttrs854

First measure on the merged tree: with `R11U856_GENDECLATTR_OFF=1`,
every AT cell of 856 (12 x 2 views) and the three rows read as with it on,
except at03, where 856's copy (which runs first, and 854 skips an
assignment that already has attributes) parents the shared attribute at the
FIRST assignment (3:18); golden and 854 at the LAST (3:21). No cell where
856 is right and 854 wrong (the verifier of 854 reads the same:
briefs/v854.for856.md). Removed: the `at856` start index and the whole block
in `emitDefGenStmts` (src/ModuleEmit.cpp is the base's file again), the
switch, the four clause lines, the cases tests/probe/r11u856repro/cases/AT
at01 and at03 (copies stand under tests/probe/v11u854repro/cases/AT, law
genDeclAttrs854). The one function is 854's (`emitDefGenStmts` after the
declaration loop, writing through `fillNetAttrs` in its verified form). No
clause only 856 had: at11 (a net declaration) is equal on the base, at07 /
at08 / at12 (the gen_scope attribute) are 854's, at09 (the initialised
declaration's module net, parse view) is a residue of both.

### (c) § hierStmtCallMethodShape856 and labelHierModCallKeep415v

With 856 on, labelHierModCallKeep415v decides no cell: every probe case of
r11u415repro and v11u415repro (61 cells x 2 views) is byte-identical with
`R11V415_LABELHIER_OFF=1` and without. Its text stays: it is the base's
behaviour when `R11U856_HIERSTMTCALL_OFF` (or `R11U856_OFF`) is set, and the
switch-off identity needs it. Golden drops the label of every call statement,
the abstentions of 856 included (`lb: $root.top.u.t(1);` HG/rt_lb: golden
a func_call `$root.top.u.t` under the begin, no named_begin), so the guard
`!lawOn(856, ...)` is the right reach.

Held-out grid HG (95 cells x 2 views, one template: a module instance `u`,
an instance-array element `ua[0]`, an interface instance `i`, an interface
port `p`, a generate block `g`, a generate-array element `ga[1]`, a class
handle `c`, `this`, `super`, `$root.top.u`, three names `u.v`, four names
`u.v.w`; x a task with one / two arguments, `void'(f(1))`, and for `u`,
`u.v`, `u.v.w`, `i`, `c` also no argument, named arguments, a default, a
void function, a call without parentheses, a partly named call, a labelled
call; and the call inside an assignment for every receiver):

| HG | cells | base -> verified |
|---|---|---|
| module instance, array element, generate block and array element, three and four names: statement forms | 39 | CMP_FAIL -> STRICT_EQUAL |
| the same receivers, labelled (`lb:`) | 6 | CMP_FAIL -> STRICT_EQUAL |
| interface instance and port, class handle, this, super: every form | 39 | STRICT_EQUAL, bytes unchanged |
| call inside an assignment `y = R.f(1)`, those receivers | 4 | STRICT_EQUAL, bytes unchanged |
| call inside an assignment through `ua[0]`, `ga[1]` | 2 | CMP_FAIL, bytes unchanged (an older residue) |
| `$root.top.u` | 5 | CMP_FAIL; bytes unchanged but rt_lb (label dropped, see above) |

Abstention hc32 (`u.v[0].t(1);`, a subscript on a later name), golden's
dump: `method_func_call (v)` 13:13 with prefix `ref_obj (work@top.u)` 13:11
and ONE argument, the constant `0` 13:15 (the subscript read as the argument
list: `compileTfCall` takes the sibling of the second name as the argument
list, and here that is the select); ours (base bytes) a task_call `t` bound
to work@leaf.t. A named residue: the rule would extend there (the argument
is the subscript's expression), but one cell does not pin it.

The clause "arguments are kept only when there are exactly two names":
golden drops the arguments for three and four names with one, two, named
and defaulted arguments (n3_*, n4_*: all STRICT_EQUAL), keeps them for two
(mi_*).

FIX § hierStmtCallNamedArgsWritten856v (`R11V856_NAMEDARGS_OFF`):
`u.t2(.b(2), .a(1));` (HG/mi_tn): golden's method_func_call lists the
actuals as written (2, 1); the law moved the task_call's formal-order slots
(1, 2), and for `u.t3(.b(5))` (mi_tp) a loc-less placeholder for the
unwritten formal would have been listed. Now the written order, nothing for
an unwritten formal (namedMethodArgsWritten4's rule, read with
`writtenFormalIdx4`).

### (d) § disableChainCutAtLateParent856: is the list complete, is it written once

Held-out grid DV (104 cells x 2 views): 22 statement forms between the
disable and its target (if, if-else, case, casez, case default, randcase,
for, foreach, while, do-while, repeat, forever, wait, `#` delay, `@` event,
an unnamed begin, a second named begin, fork-join, fork-join_none, a for
around an if, an if around a for, none) x 4 targets (a named begin, a named
fork, a task, a named block in another initial) plus 16 cells whose target
is a block inside the breaker. All 104 STRICT_EQUAL in both views on the
verified binary; 20 convert (for, foreach, case, casez, case default,
randcase, wait, delay, for+if, if+for, under a begin and under a fork), 84
were equal and keep their bytes. The task target and the other-initial
target are already right on the base. The list matches golden on every
cell.

Written once: the same five breakers were a second list in
predWalkThroughEarlyParented605's walk (`condPredEarlyBound81`,
src/ExprEmit.cpp). Both now ask `lateParentedStmt856v` (src/EmitHelpers.h);
the randcase item stays under each caller's switch (pass 605's
predWalkRandcaseBreaks605v, and R11U856_DISABLECUT_OFF here). The 605 walk
is byte-identical (its probe cases below; the gate).

### (e) § forHeaderAtomVarKind856: one function

The variable kind of a statement-scope variable is decided by
`makeReturnVar` (src/EmitHelpers.h: byte_var, short_int_var, long_int_var,
time_var since timeRetVar10, ...). The for header minted its integer
variables itself. The law now asks `makeReturnVar` on the canonical atom
(int and integer give the same objects as before), the implementer's own
four-way switch is gone. Grid FV (78 cells x 2 views: int, integer, byte,
shortint, longint, time, bit, logic, `logic [3:0]`, `bit signed [7:0]`,
real, shortreal, an enum typedef, a packed struct typedef, a typedef of
byte, byte / int / longint / shortint unsigned; in a function, an always,
an initial, a generate block's always; two variables in one header): 30
convert, 42 equal and unchanged, residues: the typedef of byte (`b_t`) in
the four places (fl08: golden's alias typespec), the enum and packed-struct
typedef in a generate block (bytes unchanged, an older residue). `var i`
with no type: both tools reject it, no cell.

FIX § forVarGenDefAliasAbstains856v (`R11V856_FORVARGENALIAS_OFF`): in a
generate block's process (gb_tdb) golden writes the DEFINITION copy of a
typedef'd atom loop variable as a ref_var over an unsupported_typespec and
the elaborated copy as a byte_var; the law wrote two byte_vars (one past
golden's count). It abstains there (base int_var in that copy): 0 keys past
golden and base; gb_byt (the atom written directly) converts.

### (f) The two open rows that moved (keys golden-only / ours-only, default mode)

| row | base | 856 as delivered | verified | past golden and base | law (switch runs) |
|---|---|---|---|---|---|
| Verilator/t_altera_lpm.v | 49 / 28 | 29 / 12 | 29 / 12 | 0 | § hierStmtCallMethodShape856 (with its switch set: 49 / 28) |
| Verilator/t_func_dotted.v | 67 / 47 | 32 / 16 | 2 / 2 | 2 -> 0 | § hierStmtCallMethodShape856 and § dottedCallBlankSpelling856v (item (a)) |

With only `R11U856_HIERSTMTCALL_OFF` set, the blank fix still acts in
expression position on its own (as on the BL cells R, I, A) and
t_func_dotted reads 39 / 38 with 7 keys whose parent is the base's
task_call: a combination of switches no identity asks for; with
`R11V856_DOTBLANK_OFF` too the row is the base's bytes.

## Content scan (verified gate against control/baseacc, the pushed head's sweep without pass 854)

`pairs with different bytes: 74832`: 74692 STRICT_EQUAL, 97 ONLY_SWEEP (the
fresh probe cases), 2 RAW_STRICT_EQUAL (probe t07, sv-tests tnoc: the known
noise), 40 NOT_EQUAL, 1 STRICT_NOTEQUAL. The 41 content movers:

| rows | whose |
|---|---|
| 24 surelog conversions of pass 856 (both modes where both) | 856, gate CONVERSION lines |
| test17c, test17d, test17e (both modes), t_genfor_hier (STRICT_NOTEQUAL endcol: control's state) | pass 854, gate CONVERSION lines |
| uhdm2rtlil issue_995, issue_2057, issue_240 h0 (both modes) | pass 854, gate CONVERSION lines |
| uhdm2rtlil testflags rp32_r5p_degu_soc_top, rp32_soc_vfriendly (open) | pass 854: the verified binary writes the base's (pristine.bin) bytes on both, every switch of 856 set or not |
| Verilator/t_altera_lpm.v, Verilator/t_func_dotted.v (open) | pass 856, item (f) |

No probe case and no sv-tests row moved in content. No row of
results/opened_by_slang_options.txt moved at all (none of the four open
movers above is in it; none of the 862 opened rows converts or moves).
uhdm2rtlil rows whose
bytes moved while their verdict stayed not equal: the two rp32 rows (pass
854's).

### (g) The rows not converted (keys golden-only / ours-only, base -> verified, default mode; no key past golden and base in any)

| row | keys | golden's first difference (uhdm-cmp) | mechanism |
|---|---|---|---|
| Verilator/t_func_endian.v | 3/5 -> 3/5 | golden: no ref_typespec under `io_decl (Nibble)` 81:13 (ours lists one); the part-select bound constants 17:26 / 17:29 unparented in golden | a 1-bit io_decl's typedef, constants' parents (pass 855's ground) |
| Verilator/t_gen_alw.v | 3/3 -> 3/3 | golden: no `integer_var work@t.test.j` 72:14 under the module_inst where ours writes it; constants 14:25 / 14:27 unparented | a generate always's loop variable listed on the instance; constants' parents |
| Yosys/simple/task_func.v | 0/1 -> 0/1 | golden: no ref_typespec under the constant 78:13 (`TEST`'s named block) | a constant's typespec in a function's named block |
| YosysTestSuite/simple/task_func.v | 0/1 -> 0/1 | the same | the same |
| Verilator/t_dpi_openfirst.v | 8/2 -> 8/2 | golden: `io_decl (i)` 20:55 of `input int i []` carries a range (constants 20:57) and an int_typespec 20:51; ours a logic_typespec | an open-array formal's dimension and element type |
| Verilator/t_dpi_string.v | 7/0 -> 7/0 | golden: `named_begin work@t.DSM` holds an assignment 14:17 whose Lhs is `string_var SOME_STRING`, and the gen_scope lists that string_var | a `string` declaration in a generate block: the declaration loop of `emitDefGenStmts` stmt-ifies only the integral and logic arms, and the elaborated gen_scope lacks the variable. Not an attribute (not genDeclAttrs854's), not a law of pass 157 (none of its seven laws is a declaration statement): a mechanism of its own |

### (h) The opened rows

See the content scan section.

## Gate: the prediction (written before it ran)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
`verified.bin`; baselines are the pushed head's (no pass 854 promotion).

- probe: regressions 0; fresh cases: pass 854's 49 (r11u854repro), the
  implementer's 25 (27 less AT/at01, at03), this README's 23; the census of
  deaths: no death the base does not have.
- surelog: regressions 0; CONVERSION lines: pass 854's 7 (test17c, test17d,
  test17e both modes, t_genfor_hier default); pass 856's 24 (the
  implementer's 30 less test17c/d/e x 2: disable_fork, mhead_task, pr522,
  pr540, pr540b, task-scope, task_bypath, task_scope both modes;
  t_cover_line, t_dpi_context, t_for_funcbound, t_for_local, t_func_v,
  t_mem_twoedge, t_for_break, t_interface_mp_func default); t_func_dotted
  stays open (STRICT_NOTEQUAL col, the `ifndef` column). Opened rows: any
  that converts is named apart.
- uhdm2rtlil: regressions 0; pass 854's 6 (issue_240 h0, issue_995,
  issue_2057, both modes); none of 856.
- svtests: regressions 0, no mover.

## Gate: the result

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
`verified.bin` (md5 a645147f7a181a75f0a77e2b034eb7ac), exit 0, exactly as
predicted:

| stage | `regressions=` line | movers |
|---|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=97 only-committed=0` | fresh: 49 of pass 854, 25 of the implementer, 23 of this README |
| census of deaths | `runs=142071 deaths=4 exit5=4` | the four are results/known_deaths.txt's two cells in two views; 0 deaths the base does not have |
| surelog | `regressions=0 conversions=31 changes=1 only-fresh=0 only-committed=0` | pass 854: test17c, test17d, test17e (both modes), t_genfor_hier (default) = 7; pass 856: 24 (disable_fork, mhead_task, pr522, pr540, pr540b, task-scope, task_bypath, task_scope both modes; t_cover_line, t_dpi_context, t_for_break, t_for_funcbound, t_for_local, t_func_v, t_interface_mp_func, t_mem_twoedge default); CHANGE t_func_dotted default CMP_NOTEQUAL -> STRICT_NOTEQUAL col(4) (item (a)); no opened row converts |
| uhdm2rtlil | `regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0` | all pass 854's (issue_2057, issue_995, issue_240 h0, both modes) |
| svtests | `regressions=0 conversions=0 changes=0` | none; uvm_tb_build_ss_tb reads TIMEOUT as in the baseline |

## Switch-off identity

- every switch of the pass off (`R11U856_OFF=1 R11V856_OFF=1`): the base's
  bytes on all 421 cells x 2 views (842 databases).
- only the verifier's off (`R11V856_OFF=1`): the implementer's bytes on 840
  of 842, the two others are at03 (genDeclStmtAttrs856, removed).
- each law alone, on its grids: `R11U856_HIERSTMTCALL_OFF` (HC + HG, 278),
  `R11U856_DISABLECUT_OFF` (DB + DV, 282), `R11U856_FORVARKIND_OFF` (FL + FV,
  194), `R11U856_HIERSTMTCALL_OFF R11V856_DOTBLANK_OFF` (BL, 64): the base's
  bytes on every one.
- neighbour passes' probe cases (tests/probe r/v11u 172, 176, 222, 244, 294,
  405, 415, 514, 605, 635, 762, 854; 1564 cells x 2 views): byte-identical
  to the base.

## Cells past golden and the base

Every grid cell, both views, by object keys: one cell, HG/rt_lb (`lb:
$root.top.u.t(1);`): the base's task_call `t` (golden a func_call
`$root.top.u.t`, the `$root` residue of rt_t1) now stands under the begin,
as golden's call does, because the label's named_begin (which golden does
not write) is gone. Named; not a new object.

## Grids

The generator is `mkgrid.py` (run from the repository root:
`python3 tools/probe/v11u856repro/mkgrid.py BL HG DV FV`); the cases promoted
to tests/probe/v11u856repro (STRICT_EQUAL in both views, each with a LAW
file) were moved there from cases/ (a rerun writes them here again).

| grid | cells | convert | equal, unchanged | residue |
|---|---|---|---|---|
| BL | 32 | 26 | 6 | 0 |
| HG | 95 | 45 | 43 | 7 (ae_ex, ga_ex, rt_*) |
| DV | 104 | 20 | 84 | 0 |
| FV | 78 | 30 | 42 | 6 (*_tdb, gb_enm, gb_pst) |

The implementer's grid (AT, DB, FL, HC; 114 cells x 2 views) reproduces on
the merged tree: 72 convert, 35 equal, residues AT/at09, FL/fl08, HC/hc15,
hc29, hc32 as the implementer named them.

What every cell shares, and the cell that flips it: one instance of each
module (HG `ua[2]` an array); every subroutine an automatic-free static one
(no `automatic` qualifier: not varied); integer arguments only; every
dotted call in an initial block (FV varies always / function / generate);
no macro (the t_func_dotted residue is a macro-conditional column, outside).

## Slips

- The duplicated hunk of src/ModuleEmit.cpp was taken out by a short Python
  replacement instead of the Edit tool; the result is the base's file (no
  diff).
- Grid cells are written by `mkgrid.py` (a committed driver), the promoted
  ones moved, not rewritten.

## Landing check (master, land-change 1a)

The verified patch was written on a base that held pass 854 as its
implementer delivered it. Applied on the head with pass 854 as
verified below it: the merge was clean, the pass's four directories
are the verifier's, and the step in the four sources is the
verifier's diff line for line (src/ModuleEmit.cpp is not touched:
the law on the attributes of a generate declaration is pass 854's
alone). Pass 857 is stacked above in the same landing. The landing
binary is the build of the three; the base binary is the build of
the head. The state with passes 854 and 856 was built by itself as
well.

- 242 held-out cells of earlier landings: all keep the base's bytes
  in both views but one, which pass 854 moves.
- The master's cells (`landing/z01` to `z04`): z01 (task and function
  calls through one and two instance names, named actuals in another
  order, a dotted call with blanks, calls in a fork and in a final
  block) and z02 (`disable` of a loop's block, of the enclosing
  block, of a task, `disable fork`) are STRICT_EQUAL in both views,
  from a structural difference. z03 (for headers with two `byte
  unsigned` variables, `shortint`, `longint unsigned`, `integer`,
  `time`, a typedef of `byte`, a `bit [2:0]` in a generate block)
  70 -> 10 differing dump lines (198 -> 78), ours-only keys 12 -> 0,
  golden-only 14 -> 2: the typedef'd atom, the named residue. z04
  (interface methods called through an instance, with a blank after
  the dot, through a generate array and through the top's name) goes
  to a strict difference (`col`), keys 7/5 -> 1/1. No cell holds a
  key above golden's and the base's count.
- The pass's own 421 cells in both views: the 48 gate cases are
  STRICT_EQUAL (43 from a structural difference). Of the 373 other
  cells 159 go from a structural difference to STRICT_EQUAL (160 in
  the elaborated view), 196 were equal and keep their bytes, and of
  the 18 not equal none stands further from golden than on the base
  (7 move toward it: AT at09, FL fl08, FV al_tdb, fn_tdb, gb_tdb,
  in_tdb, HG rt_lb). By object keys 169 cells are nearer, 252 the
  same, none further. One cell lists a key above golden's and the
  base's count, HG rt_lb, the cell the verifier names: the base's own
  task call, parented at the begin now.

### The landing gate

One gate for passes 854, 856 and 857, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=333 only-committed=0
    evidence    runs=143057 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=72 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 24 of the surelog conversions (Icarus disable_fork,
mhead_task, pr522, pr540, pr540b, task-scope, task_bypath and
task_scope in both modes; Verilator t_cover_line, t_dpi_context,
t_for_break, t_for_funcbound, t_for_local, t_func_v,
t_interface_mp_func and t_mem_twoedge in the default mode), the one
change (Verilator t_func_dotted.v from a structural difference to a
strict one) and 48 of the fresh probe cases. A row that neither the
gate of pass 854's verifier nor that of pass 857's read as this gate
does is this pass's. Content scan against the control sweep of the
head: beside the fresh cases 181 rows moved content. This pass's are
its 25 and one open row, Verilator t_altera_lpm.v, nearer to golden
(49/28 -> 29/12 object keys only golden has / only ours has, the
verifier's reading). No row reads SLANG_CRASH.
