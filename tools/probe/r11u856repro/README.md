# Pass 856 (implementer): batch rows of the Surelog suite about statements, blocks and subroutine calls

Direction in every diff and log: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Step 0: the 24 rows on the base binary, both modes

Base: the scratch commit 01d556507d (head 1ff1c71fe2 + task 853 + pass 850),
its binary `pristine.bin`. Rows run the gate's way
(`scripts/verify_golden.py --corpus surelog --mode both --filter ...`).
Every run of ours exits 0 (`slang-rc: 0`), every row is CMP_NOTEQUAL in the
default mode; in the testflags mode the 13 Icarus / Yosys / YosysTests /
YosysTestSuite rows are CMP_NOTEQUAL with the same first difference, the 11
Verilator rows read NO_DATABASE (the test passes `-noelab`).
Keys: object keys (kind, name, line:col, parent kind and name) of
`idlist23`, golden-only / ours-only of golden's total, default mode.

| row | keys | first difference (uhdm-cmp, golden / ours) |
|---|---|---|
| Icarus/ivltests/disable_fork.v | 0 / 0 of 100 | `disable fork_label` under `#100`: ours writes vpiExpr -> the named_fork, golden none |
| Icarus/ivltests/pr522.v | 0 / 0 of 188 | `disable configloop` under for/if/begin: ours vpiExpr -> named_begin, golden none |
| Icarus/ivltests/pr540.v | 0 / 0 of 311 | same, two disables (configloop, configtlp) |
| Icarus/ivltests/pr540b.v | 0 / 0 of 457 | same, two disables |
| Verilator/t_math_pow.v | 86 / 86 of 591 | every object of the `$write` macro lines 53 columns apart (macro expansion columns) |
| YosysTests/.../test17c.v | 1 / 0 of 294 | `(* keep *) reg a;` in a generate region: golden's Rhs-less assignment carries the attribute, ours not |
| YosysTests/.../test17d.v | 2 / 0 of 297 | same, two attributes |
| YosysTests/.../test17e.v | 2 / 0 of 298 | same, two attributes |
| Icarus/ivltests/mhead_task.v | 2 / 1 of 96 | `other_main.passed;` golden method_func_call + vpiPrefix ref_obj, ours task_call bound |
| Icarus/ivltests/task-scope.v | 3 / 2 of 165 | `n.incr(1);` same |
| Verilator/t_for_funcbound.v | 3 / 2 of 312 | `strings.stringStart(...)` same |
| Verilator/t_func_v.v | 3 / 2 of 125 | `ul1.doit(4'b0)` same |
| Icarus/ivltests/task_bypath.v | 4 / 2 of 99 | `test.foo;` `test.bar;` same (the module's own name) |
| Verilator/t_mem_twoedge.v | 5 / 3 of 575 | `test.clear;` same; then the parent of `result`'s logic_typespec |
| Icarus/ivltests/task_scope.v | 6 / 4 of 139 | `j.set(..)` same |
| Verilator/t_cover_line.v | 6 / 5 of 419 | `t1.center_task(..)` same; then constants' parents (part select bounds, if condition) |
| Verilator/t_dpi_context.v | 8 / 4 of 218 | `a.test1;` ... four calls, same |
| Verilator/t_for_local.v | 2 / 2 of 285 | `for (byte unsigned i=5; ...)`: golden byte_var, ours int_var |
| Verilator/t_gen_alw.v | 3 / 3 of 431 | ref_obj `j` (integer) in a generate always: ours binds vpiActual, golden not; constants' parents; `result` typespec parent |
| Verilator/t_dpi_string.v | 7 / 0 of 123 | `generate begin : DSM string SOME_STRING; end endgenerate`: golden's named_begin holds a Rhs-less assignment of the string_var, ours none |
| Verilator/t_dpi_openfirst.v | 29 / 23 of 235 | io_decl of an open array formal `input int i []` lacks its range; `$write` macro columns |
| Yosys/simple/task_func.v | 0 / 1 of 957 | ours gives a constant in a function's named block a ref_typespec golden lacks; tail order |
| YosysTestSuite/simple/task_func.v | 0 / 1 of 957 | same |
| Verilator/t_func_endian.v | 3 / 5 of 495 | a 1-bit io_decl `input Nibble;` gets a vpiTypedef from ours; constants' parents; `result` typespec |

### The regrouping, by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | what else stands after it |
|---|---|---|---|---|---|
| A. a call STATEMENT whose callee is written `a.b...` | `CompileHelper::compileTfCall` (CompileHelper.cpp:4857-4877, the user-call arm: a `paConstant_bit_select` sibling of the first name mints a method_func_call named after the SECOND name, prefix ref_obj named after the first, `getTaskFunc(first name)` overrides) | the user-call arm of `emitExpr` (ExprEmit.cpp, the plain task_call / func_call mint and the interface-callee arm ifaceOwnCallCalleeFormRoutes222) | 9: mhead_task, task-scope, task_bypath, task_scope, t_for_funcbound, t_func_v, t_dpi_context, t_mem_twoedge, t_cover_line | mhead_task (2/1) | t_mem_twoedge: `result` typespec parent (pass 857's ground); t_cover_line: constants' parents (pass 855's ground) |
| B. `disable <block>` whose target encloses the disable through a statement Surelog compiles parentless | `compileStmt` paDisable_statement (CompileStmt.cpp:876-895): `searchObjectName` climbs `VpiParent()` from the statement being compiled; a for / delay-control / if body is compiled before its holder is parented | `emitStmt` Disable arm (disableTargetScopeChain405) | 4: disable_fork, pr522, pr540, pr540b | disable_fork (0/0) | none seen |
| C. a variable declaration in a generate region / block stmt-ified as a Rhs-less assignment | `compileStmt` on a generate item declaration (CompileStmt.cpp, the `paData_declaration` arms; attributes read at the head of compileStmt, CompileStmt.cpp:126-135) | the region / gen-block declaration loop of `emitBranch` (ModuleEmit.cpp, genRegionEveryItem509 and the declaration arms) | 3 (+1): test17c, test17d, test17e (the attribute); t_dpi_string (a `string` declaration not stmt-ified) | test17c (1/0) | none seen |
| D. a subroutine's own objects | io_decl typespec / range of a formal (`compileTfCallArguments` side, CompileHelper task/function compile) | TaskFuncEmit.cpp | 4: t_func_endian, t_dpi_openfirst, task_func.v x2 | task_func.v (0/1) | constants' parents, macro columns |
| E. a loop variable's type | for-init declaration `byte unsigned i` | StmtEmit.cpp for arm | 1: t_for_local | t_for_local (2/2) | none seen |
| F. a reference's binding in a generate always | late binding of `integer j` | ExprEmit.cpp | 1: t_gen_alw | t_gen_alw (3/3) | constants' parents, `result` typespec |
| not mine | macro expansion columns (pass 854) | | 1: t_math_pow | | |

Order by rows the mechanism converts: A (7 rows can convert outright, two
keep another ground's difference), B (4), C (3, t_dpi_string a fourth if the
string declaration is the same step), then D/E/F one each.

(Measured after law A: the `result` typespec parent of t_mem_twoedge and the
constants of t_cover_line were faces of the same call: both rows convert.)

## The laws

Four laws, each at the one function every site goes through. `R11U856_OFF`
drops the pass; each law has its own switch. Grids (both views, golden =
Surelog's `-parse` / `-elabuhdm`): `cases/HC`, `cases/DB`, `cases/AT`,
`cases/FL`; the converted cells are copied under
`tests/probe/r11u856repro/cases/` with a `LAW` file; controls and residues
stay here. Clauses and their cases: `CLAUSES`.

### § hierStmtCallMethodShape856 (`R11U856_HIERSTMTCALL_OFF`), src/StmtEmit.cpp `hierStmtCall856`

Surelog: `CompileHelper::compileTfCall` (CompileHelper.cpp:4857-4877). Every
call statement and every `void'(...)` reaches the user-call arm. If the
first name is followed by a `paConstant_bit_select` (a dotted callee), the
arm writes a `method_func_call` with:

- its name: the second written name, located there;
- its prefix: a `ref_obj` named after the first name, its subscript
  dropped, located at the first name;
- no link;
- arguments only when there are exactly two names (the argument list is the
  second name's sibling).

`getTaskFunc(first name)` then replaces the whole shape when that name names
a subroutine.

The `--elabuhdm` view is UHDM's ElaboratorListener cloning that object.
uhdm_main runs it over our database the way Surelog does. Its
`isFunctionCall` writes a `method_task_call` when the calling instance has a
task of that name, `bindTaskFunc` links it, and the prefix's actual is the
instance, gen_scope or interface. So writing the definition object right is
the whole law.

The function runs on what the statement arm emitted:

- it takes the plain task_call / func_call that is named after the callee;
- it takes the interface arm's method_func_call when that call has a
  subscript or three names;
- otherwise it returns the object unchanged.

The labelled form follows: `labelHierModCallKeep415v` (which kept the
named_begin because the bare call was wrong) stands down while this law is
on. With it off, v11u415's residue va08 converts too.

Grid HC, 33 cells × 2 views:

- 27 cells move CMP_FAIL to STRICT_EQUAL in both views: hc01-03, hc05-13,
  hc18-28 except hc15, hc30, hc31, hc33.
- The controls hc04, hc14, hc16 and hc17 stay equal.
- hc15, hc29 and hc32 abstain with the base's bytes.

### § disableChainCutAtLateParent856 (`R11U856_DISABLECUT_OFF`), src/StmtEmit.cpp Disable arm

Surelog: `searchObjectName` (CompileStmt.cpp:81-115) climbs `VpiParent()`
from the disable's holder. It stops at the first statement whose parent is
set only after its body compiles:

- for (:3255);
- foreach (:549);
- a case / randcase item (:1545);
- wait (:745-766);
- a `#` delay (CompileHelper.cpp:3346-3363).

These are the breakers of predWalkThroughEarlyParented605. A target block
reached through a breaker gets no vpiExpr. A target that is the breaker's
own body still binds (db23). A task target is found by getTaskFunc first
and stays bound (db29).

Grid DB, 30 cells × 2 views:

- 13 breaker cells move to STRICT_EQUAL;
- the 17 transparent cells stay equal;
- nothing else moves.

### genDeclStmtAttrs856 (`R11U856_GENDECLATTR_OFF`), src/ModuleEmit.cpp generate declaration loop

REMOVED BY THE VERIFIER (tools/probe/v11u856repro/README.md, item (b)): the
same decision is pass 854's genDeclAttrs854, which the base holds; this
copy ran before it and parented at03's shared attribute at the FIRST
assignment where golden parents it at the LAST.  No site, no switch, no
clause line; the cases at01 / at03 under tests/probe went (copies stand
under tests/probe/v11u854repro/cases/AT).  The text below is the
implementer's record.

Surelog `compileStmt` reads the leading `paAttribute_instance`
(CompileStmt.cpp:126-135) and hangs the ONE list it compiled on what the
declaration returns. So every declarator's assignment lists the same
attribute objects, parented at the first assignment. These are fresh
objects, not the net's.

Grid AT, 12 cells × 2 views:

- at01 and at03-06, at10 move to STRICT_EQUAL;
- at09 elab moves to STRICT_EQUAL too;
- at02 and at11 stay equal;
- at07, at08 and at12 keep the gen_scope net attribute golden has
  (ElaborationStep's, a residue);
- at09 parse keeps the module net attribute (a residue); its difference
  goes from 10 lines to 5.

### § forHeaderAtomVarKind856 (`R11U856_FORVARKIND_OFF`), src/StmtEmit.cpp for-loop variables

The loop variable's object is the one its integer atom names, the
getSimpleVarFromTypespec mapping:

| atom | object |
|---|---|
| byte | byte_var |
| shortint | short_int_var |
| longint | long_int_var |
| time | time_var |

The base wrote int_var for all four.

Grid FL, 12 cells × 2 views:

- fl02-06, fl09, fl11 and fl12 move to STRICT_EQUAL;
- fl01, fl07 and fl10 stay equal;
- fl08 (typedef of byte) gets the right kind, but golden also lists the
  alias `byte_typespec (b_t)`, which we do not (a residue).

## Checks

- Switches: `R11U856_OFF` over all four grids, and each law's own switch
  over its grid, both views. All 344 cells give the base's bytes
  (`pn=SAME`).
- Object keys (`idlist23`): no object that neither golden nor the base has.
  This holds in 0 of 172 grid cells, and in 0 of the 37 row cells that have
  a database.
- Rows (`verify_golden.py --filter`, both modes): 28 move CMP_NOTEQUAL to
  CMP_EQUAL (17 default, 11 testflags); 9 stay.
- Not equal and not this pass's:
  - t_math_pow (macro columns, pass 854);
  - t_func_endian (io_decl typedef, constants' parents, `result` typespec);
  - t_gen_alw (a `j` vpiActual, constants' parents);
  - t_dpi_openfirst (open-array formal range, macro columns);
  - task_func.v ×2 (a constant's ref_typespec, pass 855's ground);
  - t_dpi_string (a `string` declaration in a named generate block not
    stmt-ified; mechanism C's neighbour, a fifth law).

## Stages before the gate (final binary)

- uhdm2rtlil: `regressions=0 conversions=8`. These are the base's 8
  (issue_3773 v2, issue_78 v0, issue_191 r35 and issue_289, both modes).
  None of them is mine.
- surelog: `regressions=0 conversions=30`. These are the 28 row cells
  above, plus 2 rows outside the brief's list:
  - Verilator/t_for_break.v default, moved by law B (`disable outer_block`
    through a for loop);
  - Verilator/t_interface_mp_func.v default, moved by law A
    (`padsif[0].fOut(3);` and `padsif_arr[i].fOut(3);`).

## Prediction for the gate (probe surelog uhdm2rtlil svtests)

| stage | regressions | CONVERSION lines |
|---|---|---|
| probe | 0 | the base's 3 (v11u276 VC/vc03, v11u410 VP/vp03, v11u479 VC/vc19); fresh cases: the base's 110 plus this pass's 27 |
| surelog | 0 | the 30 above |
| uhdm2rtlil | 0 | the base's 8 |
| svtests | 0 | none predicted |

## Gate (final binary, `probe surelog uhdm2rtlil svtests`): exit 0, as predicted

| stage | result |
|---|---|
| probe | `regressions=0 conversions=3 changes=0 only-fresh=137` |
| surelog | `regressions=0 conversions=30 changes=0` |
| uhdm2rtlil | `regressions=0 conversions=8 changes=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

## Content scan against the base's control sweep

180 pairs moved:

- 137 ONLY_SWEEP: the fresh probe cases;
- the 3 probe cases and 8 uhdm2rtlil cells of the base's own movers;
- the 30 surelog conversions;
- 2 open rows outside the conversions, both nearer golden:
  - Verilator/t_altera_lpm.v. Golden-only / ours-only keys go from 49 / 28
    to 29 / 12, and the dump difference from 2949 to 2867 lines. These are
    law B's disables of `READER` and law A's `convert_to_ver_file` call.
  - Verilator/t_func_dotted.v. Keys go from 67 / 47 to 32 / 16, and the
    dump difference from 558 to 362 lines.

t_func_dotted holds the one cell with an object key that neither golden nor
the base has: `func_call getName` under `method_func_call checkName`, at
40:25 and 112:22. The source is `ma. checkName (ma. getName(1'b0));`.

- The argument is the base's own object: the same func_call, name and span,
  which the base hung under its task_call.
- Golden writes it as the expression-position hier_path
  `ma.getName`.
- The base's hier_path arm (ExprEmit.cpp, the `if (!callStmtCtx0)` arm,
  `plainH`) refuses a callee text with a blank after the dot. That is a face
  of the base in expression position, not of this pass.
- Law A moved the argument to golden's parent; the argument's kind stays
  the base's.
- Not fixed here: it is a fifth rule, and the pass holds four laws.

## Residues

| case | what golden has that we do not |
|---|---|
| HC/hc15, hc29 | the first name is a package / $unit subroutine: golden's collapsed func_call (pass 172 models it in subroutine bodies only) |
| HC/hc32 | a subscript on a later name (`u.v[0].t(1)`): Surelog reads the select as the argument list; not decoded |
| AT/at07, at08, at12 | the gen_scope net's attribute |
| AT/at09 | an initialised declaration's module net attribute (parse view) |
| FL/fl08 | a typedef'd loop variable's alias typespec listing |

## Slips

The DB cells db01-db17 under `cases/DB` were written by a Python heredoc,
not the Write tool. The ones promoted to tests/probe (db02, db06, db10,
db14, db16) were written again with the Write tool.

No independent verifier has run on this pass yet.
