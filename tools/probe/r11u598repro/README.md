# Pass 598 (r11u598repro): the UVM chain, steps 3 and 4 (Surelog v1.94)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Base a6aef50d1 (passes 591 and 594 landed).  No independent verifier ran
inside this pass (the campaign's verifier follows).

## The chain

The 152 open sv-tests rows that compile UVM (briefs sv598.txt) all stopped at
`io_decl: (rhs)` of `uvm_pkg::uvm_copier::object_copied` (uhdm-cmp's LHS:
golden's object, under a golden `ref_obj` we bound and golden left bare).
Walked on `uvm/uvm_files.sv` (the smallest row), compiled directly with each
binary and compared with its cached golden:

| step | where the row stopped | reduced case | rule | law, switch | pairs |
|---|---|---|---|---|---|
| 3 | `io_decl (rhs)` 107:18, `object_copied` (uvm_copier.svh): `else if (!m_recur_states[rhs].exists(lhs))`; ours binds the index `rhs`, golden bare | `tests/probe/r11u598repro/cases/UVM/uvm_copier` | the index of a built-in method call's receiver step is bare in every eager-only window | § methRecvIdxBare598, `R11U598_METHRECVIDX_OFF` | CLAUSES lines 1-6 |
| 4 | `int_var (__tmp_curr)` 451:11, `uvm_reg_mem_hdl_paths_seq::__m_uvm_execute_field_op` (`uvm_print_named_qda_string`, uvm_printer_defines.svh:469-473): `__tmp_curr++;` in a while body inside a case item; golden binds the block local, ours bare | `tests/probe/r11u598repro/cases/UVM/uvm_print_while` | a statement inc/dec in a for / foreach / case body binds a local of an unnamed block opened at its own control depth | § incDecBlkLocalInOpaqueBody598, `R11U598_INCDECBLK_OFF` | CLAUSES lines 9-15 |
| end | `uvm/uvm_files.sv` reads uhdm-cmp equal and `uhdm-strictcmp` STRICT_EQUAL (201758 objects) with both laws | | | | |

The chain stops because a row reached EQUAL (two laws, not five).

## Laws

### § methRecvIdxBare598 — switch `R11U598_METHRECVIDX_OFF`

Surelog builds a dotted path with a select step (`q[j].size()`,
`m[a].exists(b)`, `m[a][b].exists(k)`) in the `while (dotedName)` loop of
CompileExpression.cpp: the index is compiled with the `hier_path` as its
`pexpr` (:7516-7518) and the path is parented only after the loop (:7641).
The eager `bindVariable` walk from a reference in the index therefore
dead-ends at the parentless path: in every window where only the eager walk
binds (an in-body class method's condition and call-argument windows, the
else-if / while / repeat windows pass 594 opened, a `$unit` function's
condition window, an uninstantiated interface's subroutine) the reference is
bare.  A module or package function binds it late (UhdmWriter late binding).
A plain bit select `q[j][k]` is compiled by compileSelectExpression under a
parented `pexpr` and binds.

Code: ExprEmit.cpp, the receiver builder of § builtinRecvIndexedStepIsBitSelect74
raises `methRecvIdxDepth598()` (LawState.h) around the index emission; the
bind gate reads it beside § ipsBoundOperandBare594v (the same windows: cast
silence term, the `$unit` window of § unitSubCondWindowBinds542, the § 218
uninstantiated-interface predicate).  It only removes bindings.

Older laws taken over (cells only, nothing edited): § classArgBind12's call
argument window, § refVarLocalWindowBinds5 / § ctrlStmtParentedEarly594's
condition windows, § unitSubCondWindowBinds542, § uninstIfaceBodyBindsInMethodWindow218
no longer bind a receiver-step index.  The top-level cells (`top_idx`,
`c_top_bi`, `a_top_bi`) were already wrong on v1.92's law set; the else-if /
if-body cells (`elif_idx`, `ifb_idx`, the UVM head) are what pass 594 exposed.

Abstentions (residues, `tools/probe/r11u598repro/cases/MI`): a receiver index
that itself holds a select, member path, call or method call (`n_idx_bi`,
`n_idx_bsel`, `n_idx_call`, `n_idx_hp`: golden builds another element there,
named `qq[].size::j`; ours keeps its shape; the reference is bare on both
sides with the law); the with-clause receiver `c_top_with` (golden parents
the index at the bit_select and names it through it; bare on both sides
with the law); `this.qq[j].size()` (`n_this`: golden drops the index
altogether, § 175's implicit-root decline).  All CMP_FAIL / STRICT_NOTEQUAL
on both binaries, the binding itself now golden's.

### § incDecBlkLocalInOpaqueBody598 — switch `R11U598_INCDECBLK_OFF`

§ incDecStmtOperandBinds21 raises its statement-position token only outside
a control body (`ctrlBodyDepth28 == 0`).  Surelog's `paInc_or_dec_expression`
hands the enclosing scope (the block) to compileExpression as `pexpr`; the
walk climbs blocks and stops at the first declaration it finds, so a local of
an unnamed block opened INSIDE a `for` / `foreach` / `case` body is found
before the walk reaches the still-parentless loop or case item (pass 594:
those three are still parented after their body).  A formal, a subroutine
local, a block opened outside the body, a named block's local, and a block
local read one `for` deeper stay bare.

Code: StmtEmit.cpp raises the token at any depth with the law on; the bind
gate (and the § uninstProgIncDecBinds439v / § uninstIfaceIncDecBinds441 arms
the token also opens) admits at `ctrlBodyDepth28 > 0` only a symbol
`blkLocalSameCtrlDepth57` accepts (unnamed block local open at that depth).

## Grid

Cases: `tests/probe/r11u598repro/cases/{MI,ID,UVM}` (71 MI + 22 ID + 2 UVM, each STRICT_EQUAL
on the final binary) and `tools/probe/r11u598repro/cases/MI` (6 residues).
Drivers: `grid.sh <out> <case>...` (converge + strict verdict per case),
`refcmp.py <golden.dump> <ours.dump>` (every ref_obj / ref_var whose
`vpiActual` differs, keyed by header and parent).

Axes. MI: method (`exists`, `size`, `num`, `first(k)`, `last(k)`,
`delete(k)`, `len`, `randomize`, `sum() with`), array (assoc with a class /
int / string key, queue of queues, dynamic array, string queue, nested
two-dimensional), position (top-level if condition, under `!`, bare,
else-if, if body, while condition, case condition, assert, call argument,
call statement, assignment right side, return, ternary, else arm), index
form (formal, function local, class property, `j + 1`, literal, nested
select / call / path), context (in-body method, static method, out-of-body
method, `$unit` function, uninstantiated interface, module function).
ID: body (for, nested for, foreach, case item, top level), what is read
(unnamed block local, named block local, formal, subroutine local, loop
iterator, select index, select base), position (statement, right side),
pre/post, nesting (while, plain begin, for inside the block), context
(class, `$unit`, uninstantiated interface, package).

| group | cells | pristine | final |
|---|---|---|---|
| MI | 77 | 37 STRICT_EQUAL, 40 CMP_FAIL | 71 STRICT_EQUAL, 6 residues (above) |
| ID | 22 | 10 STRICT_EQUAL, 12 CMP_FAIL | 22 STRICT_EQUAL |
| UVM reductions | 2 | 2 CMP_FAIL | 2 STRICT_EQUAL |

Judged by references (refcmp.py) on every cell: each reference the final
binary writes differently from the pristine one has golden's `vpiActual`
(or golden's bareness) at the same place; no binding golden lacks is added.
Coverage: of the MI cells where golden leaves a receiver index bare and
pristine bound it (34), the law makes every one bare; 34 cells convert, and the 6 residues stay not equal on the element shape alone; of the ID cells where
golden binds and pristine did not (12), all 12.

Switch identity: on all 101 grid cells (the 97 above and four cells left out of the case set: module / package twins whose array declarations differ outside this law), `R11U598_OFF=1` and both switches
together give the pristine binary's bytes; each switch alone restores the
other law's binary.

## Prediction (written before the stages)

- probe: regressions=0.  Only this pass's cases are new.  Older cases may
  move only where an in-body class method / `$unit` / uninstantiated
  interface writes a built-in method call on an indexed receiver in a window
  or an inc/dec of a block local inside a for / foreach / case body; any such
  mover must be a conversion.
- sv-tests: regressions=0.  `uvm/uvm_files` converts (measured by hand).
  The other 151 UVM rows of sv598.txt compile the same package: those whose
  own test code adds nothing new convert; some stop at a further object.
  No non-UVM row is predicted to move verdict.
- surelog (run because the five UVM tests move bytes): regressions=0; the
  five UVM tests (BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM)
  stop first at a `begin` (census7, `vpiDecompile` / `vpiName`), before
  these objects, so no verdict moves.
- Not run: uhdm2rtlil (no class / `$unit` / uninstantiated-interface windows
  that these laws read in synthesisable tests; predicted no mover),
  downstream (the master's landing).

## Stages (final binary)

`tests/sweep.sh --corpus "probe surelog svtests"` on the frozen final binary.
Every stage ran to the end with regressions=0; the run's exit status was 1
only for the law index's staleness check (tests/LAWS.md's "also mentioned
by" column, which this README's mentions of older passes change; the index
was regenerated afterwards and reads current).

    probe     regressions=0 conversions=0   changes=0 only-fresh=95 (this pass's cases, all EQUAL)
    surelog   regressions=0 conversions=2   changes=0 (BuildUVMPkg, both modes: CMP_NOTEQUAL -> CMP_EQUAL)
    sv-tests  regressions=0 conversions=133 changes=0

Predicted against observed:
- probe: as predicted (no older case moved verdict).
- sv-tests: 133 of the 152 targets convert, no row outside them moves:
  `uvm/uvm_files` and `generated/uvm-examples/apb_protocol_monitor` to EQUAL,
  131 rows DIFFERENT -> STRICT_NOTEQUAL (uhdm-cmp equal; the strict
  comparator differs, see below).
- surelog: NOT as predicted.  BuildUVMPkg (both modes) converts to
  CMP_EQUAL: its census7 head (a `begin`'s `vpiDecompile` / `vpiName`) was
  not where this package-only test stopped on this base.  MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM keep their verdicts.

## Where the rows stop now (the next steps of the chain)

- 131 STRICT_NOTEQUAL rows (sampled testbenches/uvm_sequence,
  testbenches/uvm_agent_env, chapter-16/16.10--property-local-var-uvm): one
  strict walk divergence, golden `ref_obj (actual)` uvm_globals.svh:343:18 in
  the package function `uvm_init` (`if ((cs != actual) && (cs != null))`,
  an else arm), ours a `class_var (uvm_pkg::cs)` of uvm_component.svh:1598 at
  that place: our `cs` reference (a formal of `uvm_init`) appears to take a
  class variable named `cs` declared in another subroutine as its actual.
  Not read further; uvm/uvm_files (which compiles the same package) is
  STRICT_EQUAL, so the trigger is in what these tests add.
- 17 generated/uvm-examples rows (two sampled, uvm_vif_config_db and uvm_test_init):
  uhdm-cmp first difference `method_func_call (max)` in `hier_path (q.max)`
  uvm_printer.svh:1527 (`qq = q.max;`, a parenthesis-less built-in method
  call).
- chapter-16/16.2--assert-uvm, 16.2--assume-uvm: `logic_net (work@adder.c)`
  of the test's own module (ours has it, golden lists none there).

## Residues

`tools/probe/r11u598repro/cases/MI`: n_idx_bi, n_idx_bsel, n_idx_call,
n_idx_hp (nested select / path / call in a receiver index), c_top_with
(with-clause receiver), n_this (`this.` root); first differing object on
the final binary: the receiver-step element (bit_select / ref_obj) whose
name and parent golden writes otherwise; the binding itself is golden's.
