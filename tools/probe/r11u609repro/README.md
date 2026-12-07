# Pass 609 (r11u609repro): a whole reference takes a select lvalue only when Surelog's late binder answers it

Implementer pass. Golden is Surelog v1.94's database; LHS / `A:` / `G=` is
golden, RHS / `B:` / `O=` is ours. No independent verifier has run yet (the
verifier of pass 609 follows).

## The head

Since 43ddc23e6 the strict comparator compares the object every reference is
bound to (`actual`). The largest family it opened: a whole read of a variable
in a subroutine that our database binds to a SELECT of the variable written
earlier (bit_select / part_select) where golden binds the declared variable,
and one suite row the other way.

| row | first differences on the base |
|---|---|
| sv-tests, 133 1800.2 UVM rows (`chapter-16/*-uvm`, `chapter-18/*`, `generated/uvm_classes_*`, `easyUVM`, `testbenches/uvm_*`) | `actual(4)`: `uvm_reg_single_bit_bash_seq::bash_kth_bit::val` read at 80169:27, 80181:26 (statement method-call arguments), 80193:14 (an `if` condition), 80198:76 (a statement call's argument) -> golden `bit_var@80152:23`, ours `bit_select@80166:10` |
| sv-tests, 15 `generated/uvm-examples/*` rows (UVM 1.2 copies, import clones) | the same four, plus three other heads (below, not this pass) |
| surelog BuildUVMPkg (both modes) | the same four |
| uhdm2rtlil ibex_compressed_decoder, func_noarg_nested, func_local_packed2d_outer_partselect (both modes) | `return instr;` / `return m;` in an ANSI function -> golden `logic_var`, ours the first `part_select` |
| uhdm2rtlil func_local_bitwrite_return (both modes) | `return e;` in a NON-ANSI function (`function f; input ...;`) -> golden `bit_select@36:5` (the first `e[0] = ...`), ours `logic_var` |

## The rule (Surelog, read; golden, measured)

Surelog has one producer for a whole reference bound to a select:
`UhdmWriter::lateBinding` (src/DesignCompile/UhdmWriter.cpp:3378), which
skips every reference already bound (`if (ref->Actual_group()) continue;`,
:3382) and walks the reference's `VpiParent` chain; at each `begin` it asks
(:3630-3667) the begin's `Variables()`, then its `Parameters()`, then the
first DIRECT `assignment` / `assign_stmt` whose `Lhs()` names the reference
and is neither `ref_obj` nor `ref_var` — the block's first bit / part /
indexed-part / var select lvalue. § localBlockStmtSelBinds122 (and, for nets
and formals, the first loop of `endSelTrack`) model that walk. Two facts of
the walk were missing:

1. **A reference bound at compile time never reaches it.**
   `CompileHelper::bindVariable` (CompileStmt.cpp:3524-3585) binds eagerly
   when the expression's parent chain already reaches the function / task /
   begin that declares the name: an `if` / `case` / `while` condition is
   compiled with the parented statement as its parent (CompileStmt.cpp:1457,
   § ctrlStmtParentedEarly594), a statement call's arguments likewise; an
   assignment, a `return`, an expression call's argument, a `for` condition,
   a cast operand are not. That is the window model §§ 5 / 218 / 481 already
   hold for `ref_var` locals; for a select-tracked reference it was never
   consulted, so a reference golden binds at compile time to the formal or
   local was re-pointed to the select (UVM's four reads, grid W).
2. **The block that answers is the one Surelog builds.** In an ANSI
   subroutine the body-level locals are statements of the body `begin`
   (golden lists them under the begin's `vpiVariables`, D/d03), so the body
   begin answers with the DECLARATION before it looks at its own selects;
   the first loop of `endSelTrack` re-pointed a local through its part-select
   arm without asking (D/d01). In a NON-ANSI subroutine the locals are
   compiled by `compileTfPortDecl` onto the function / task
   (CompileStmt.cpp:2848-2891 for a function without a parenthesised port
   list; :2413-2446 for a task whose leading declarations hold a port, up to
   the first item that is neither a port nor a data declaration) and the body
   begin holds no `Variables()`: it answers with its first select lvalue
   (A/a01, the func_local_bitwrite_return shape).

## The laws

`§ lateBinderOnlyRepointsUnbound609` — src/ExprEmit.cpp (the NamedValue
arm, where a whole reference joins `selWholeRefs`: it is marked in
`earlyBoundRefs609()` when it reads a subroutine's own formal or local in a
binding window: `condBindDepth5`, or a call argument of a STATEMENT call
(`stmtCallArgDepth481` with `classArgBindDepth12` / `stmtInstCallArgDepth481v`),
not under a cast operand, a receiver-qualified expression call, an indexed
part-select bound, a built-in receiver index, § 179's package def-view
receiver argument; the declaring scope a Subroutine at `ctrlBodyDepth28 ==
0` or an unnamed StatementBlock at its own depth (§ 57); never the function
return name) and src/StmtEmit.cpp `endSelTrack` (neither loop moves a marked
reference; the first loop leaves a local declaration, `localVarDecl122`, to
§ 122's walk). State: `earlyBoundRefs609()` in src/law/LawState.h, cleared
with the other select registries. Switches `R11U609_EARLYBOUND_OFF` (the
compile-time clause) and `R11U609_LOCALDECL_OFF` (the first loop's local
clause).

`§ nonAnsiLocalsAreTheSubroutines609` — src/StmtEmit.cpp
`noteBlockDecls122` / `nonAnsiBodyLocal609`: a body-level local of a
non-ANSI function (no parenthesised port list) or of a non-ANSI task (no
parenthesised port list, a port declaration among the leading declarations,
the local declared before any item that is neither a port nor a data
declaration) is not registered as a declaration of the body block, so § 122's
walk meets the body block's select first. Switch `R11U609_NONANSI_OFF`.

`R11U609_OFF` drops the pass; with it set the binary writes the pristine
bytes (measured on every grid cell, and on every row of the scan below).

## Clause table (tools/probe/r11u609repro/CLAUSES)

| law | clause | golden pair |
|---|---|---|
| lateBinder… | an `if` condition is a window, an assignment is not | W/w01_ifcond (logic_var) / W/w02_asg (bit_select) |
| lateBinder… | a call argument is a window only for a statement call | W/w03_stmtcall (logic_var; residue, other head) / W/w04_exprcall (bit_select) |
| lateBinder… | not under a cast operand | W/w11_ifcond0 (logic_var) / W/w10_castcond0 (bit_select) |
| lateBinder… | at the declaring scope's control depth (a `repeat` body raises none, a `for` body does) | W/w16_repeatbody (logic_var) / W/w15_forbody (bit_select) |
| lateBinder… | the target is declared by the subroutine, not the module | W/w21_local_func_cond (logic_var) / W/w22_modvar_func_cond (part_select) |
| lateBinder… | the first loop leaves a local to the declaring block | D/d01_decl_block_sel (logic_var) / D/d02_nested_block_sel (part_select) |
| nonAnsi… | a function without a parenthesised port list | A/a07_fn_emptyparens (logic_var) / A/a06_fn_noparens (bit_select) |
| nonAnsi… | a task with a port declaration | A/a14_task_noparens (logic_var) / A/a15_task_noparens_port (bit_select) |
| nonAnsi… | a task's local before any non-port, non-data item | tools A/a16_task_old_param (logic_var; residue, other head) / A/a15_task_noparens_port (bit_select) |

Each pair's `diff` is the one line (or, for the task port, the port line and
the argument it needs).

## The grid (cases under tests/probe/r11u609repro/cases, residues under tools/probe/r11u609repro/cases)

Sixty-two cases in three grids (A 20, D 14, W 28; 54 strictly EQUAL under
tests/probe, 8 residues here), every reference judged by its target
(golden / pristine / patched):

* **W** (where the read stands): if / case / while condition, case item,
  if condition with an operator, a cast, a literal of another width, a
  statement call (void function) with a name and with an operator, an
  expression call, a `for` condition, `$display`, an assignment, inside a
  `for` / `repeat` body, a formal (`w19`/`w20`/`w28`), a local versus a module
  variable read in a function, a module process (`w23`/`w24`: no window
  there, golden binds the select in a condition too, and so do both
  binaries), an in-body class task (`w27`, the UVM shape: the read in the
  `repeat` body's `if` condition is golden `bit_var`).
* **D** (where the select stands against the declaration): body-level select
  and read, nested block, part / bit, module function, module task, package
  function (definition and import listing), class function.
* **A** (the subroutine header): ANSI / non-ANSI function with a bit select,
  a part select, an operand read, a condition read; no parens with and without
  a port, local before the port, a `parameter` in the declarations; task with
  ports, old-style ports, `()`, no parens without a port, no parens with a
  port (unused and used), a `parameter` between the port and the local; a
  class function and a package function without parens.

Coverage: 30 references in 28 cells where golden's target differs from the
pristine binary's; the patched binary gives golden's target in all 30; 0
references moved away from golden (every other reference of the cells keeps
its target). D/d10-d14 (a block local of a module process with a part /
indexed part select, nested or not; a function local with an indexed part
select; a local also written whole) are fences: unchanged and equal on both
binaries.

What every cell shares, and the cell that flips it: one variable written by
one select (flipped: two selects `old_part` a02, select before a whole write
w05/x-cells' `r = 3'b0` first); a select with a constant index (flipped: the
UVM `val[k]`, row BuildUVMPkg; `cls_task_bit` w27 `val[k]`); the select an
assignment lvalue (the only lvalue golden's walk reads); a single module /
single instance (flipped: the package function d07 / a20 has a definition
and an import listing; elaborated listings are in every module cell); a
`logic` vector (flipped: `bit` in w27 and UVM's `uvm_reg_data_t`); automatic
subroutines (the UVM task is a class method, static by default).

Unmeasured, so outside every clause and untouched: an interface's or a
program's subroutine, an out-of-body class method, a non-ANSI class task.

## Census of the 123 opened probe cases (golden target kind -> ours, pristine)

Measured on the scan's pristine-equivalent databases (`R11U609_OFF`):
`ref_obj logic_var -> part_select` 24 references in 12 cases — THIS
family, all fixed (0 left on the patched binary). The rest are other heads,
untouched: `ref_obj struct_net -> array_net` 68 refs / 52 cases; a select
golden binds and we leave bare (`part_select` io_decl 30/8, logic_var 14/4,
int_var 4/2, array_var 2/1; `indexed_part_select` logic_var 34/7, io_decl
24/4, bit_var 8/2; `bit_select` array_var 19/7) and the reverse (`bit_select`
- -> array_var 55/7); same kind, another object (logic_var 30/13, int_var
26/2, string_var 16/1, interface_inst 7/7, struct_var 2/1); `logic_net ->
logic_var` 12/4, `logic_net -> interface_inst` 1/1, `array_var ->
logic_var` 1/1, and `logic_net -> part_select` 2/1 (a module net the net model
of § 151 re-points; not a subroutine reference).

uvm-examples rows (UVM 1.2 import clones), after this pass: `ref_obj i` in
`rq.get(i)` golden `class_var rq`, ours `int_var i` (90-160 refs a row);
`part_select crc1` in the clone of `uvm_oneway_hash` golden `bit_var`, ours
bare (36-64); `indexed_part_select data` golden `typespec_member`, ours bare
(uvm_many_to_one, 10). Not this pass.

## The on/off scan (frozen binary, each row run again with R11U609_OFF)

Every row of the probe, surelog, uhdm2rtlil and sv-tests stages ran through
a wrapper that wrote the patched database and the switched-off one beside it.
Moved databases, each judged reference by reference (strict `actual` records
golden-vs-on against golden-vs-off where the walk is equal; a uhdm-dump diff
of on/off with golden's target looked up where it is not):

* probe: 13 earlier cases (r10uvm122 g122_d_pos, r11u151 ARR/a08,
  r11u549 F/f07, r11u553 F/f03 F/f16, v11u553 A/a30 A/a38 B/b02 B/b06 B/b07
  B/b15 B/b19 B/b22 B/b25 B/b30) — 1 (g122_d_pos) or 2 references each moved, all to golden's
  target, 0 new differences; 20 other cases differed between the two runs
  and are byte-identical on and off when rerun serially (load
  nondeterminism, pass 608's subject, not this law);
* surelog: BuildUVMPkg, SimpleUVM, MiniAmiq, SeqDriver (both modes),
  Scoreboard (default): the four `bash_kth_bit::val` reads, bit_select ->
  bit_var (golden's); Earlgrey testflags timed out under the doubled run;
* uhdm2rtlil: the four target rows (both modes), ibex_if_stage / ibex_top /
  ibex_top_tracing (both modes: the 7 compressed-decoder references, to
  golden's logic_var), func_param_table_wrapper_override (both modes: `r`
  in `iota`, to golden's logic_var);
* sv-tests: the 148 UVM rows (133 conversions, 15 count changes of -4); the
  harness keeps the databases of the rows that stay not equal, and those
  that moved without a status change (16.2--assume-uvm, 16.2--assert-uvm,
  uvm_slave_agent, uvm_slave_agent_multi_seq_item, uvm_param_vif_config_db,
  uvm_overriding, uvm_priority_grab_lock, uvm_wait_for_signal) move the
  `bash_kth_bit::val` lines alone. tnoc read TIMEOUT under the doubled run;
  its two databases (on, off) are byte-identical: not a mover.

References moved away from golden's target: 0.

## Predicted movers (written before the gate)

* probe: CONVERSION r10uvm122repro/g122_d_pos, r11u151struct/cases/ARR/a08_function_body,
  r11u549repro/cases/F/f07, r11u553repro/cases/F/f03, F/f16,
  v11u553repro/cases/A/a38, B/b02, B/b06, B/b07, B/b15, B/b22, B/b25, B/b30;
  CHANGE v11u553repro/cases/A/a30 and B/b19 (actual(3) -> type(1)); the 54
  new r11u609repro cases EQUAL (only-fresh).
* surelog: CONVERSION BuildUVMPkg (both modes); no other status change.
* uhdm2rtlil: CONVERSION ibex_compressed_decoder, func_noarg_nested,
  func_local_packed2d_outer_partselect, func_local_bitwrite_return (both
  modes); database moves without a status change in ibex_if_stage,
  ibex_top, ibex_top_tracing, func_param_table_wrapper_override (both
  modes; the downstream stage is the master's).
* svtests: 133 CONVERSIONs (the 1800.2 UVM rows of `actual(4)`), 15 CHANGEs
  (the uvm-examples rows, count -4); tnoc may time out on a loaded machine
  (not a mover).

## Sweep

One gate on the frozen final binary, `tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, exit 0:

    probe       regressions=0 conversions=13 changes=2 only-fresh=54 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=133 changes=15

Every mover is the predicted one: the 13 probe conversions and the 2 probe
changes (a30, b19: actual(3) -> type(1)) named above; BuildUVMPkg (both
modes); ibex_compressed_decoder, func_noarg_nested,
func_local_packed2d_outer_partselect, func_local_bitwrite_return (both
modes); 133 sv-tests UVM rows STRICT_NOTEQUAL -> EQUAL and the 15
uvm-examples rows' `actual` count down by 4. tnoc did not time out in the
gate. The downstream stage was not run (the master's landing gate).
