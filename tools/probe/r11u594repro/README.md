# Pass 594 (r11u594repro): control statements parented before their body (Surelog v1.94)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.

## What changed in Surelog

The census head: golden lists an `io_decl` (or an `int_var` / `class_var` /
`logic_var` local) as the `vpiActual` of a `ref_obj` that ours leaves bare,
under a function or a task.  All 36 target probe cases, the two uhdm2rtlil
targets (`comb_task_loop_var_shadows_outer_loop`,
`func_local_nested_struct_field_write`) and both UVM shapes of the sv-tests
rows (`uvm_policy::push_active_object`'s `obj`, `uvm_report_message_element_base::print`'s
`printer`) are one change:

Surelog 9d6a2c15d6 (#4317, "Set loop/if parents early") gives an `if` /
`if_else` (CompileStmt.cpp:1466, :1484), a `while` (:707), a `do-while`
(:726), a `repeat` (:688) and a `forever` (:536) their `VpiParent(pstmt)`
BEFORE their body and their condition are compiled.  The eager
`CompileHelper::bindVariable` walk (the one § controlBodyNoBind28,
§ refVarLocalWindowBinds5, § evCtrlOperandBinds108 and their siblings model)
used to dead-end at such a statement, which had no parent yet; it now climbs
through it to the begin / task / function and binds.  `for`
(compileForLoop, :3255), `foreach` (:549) and `case` items (:1545, :1629)
are still parented by their caller after their body: they still dead-end.

Contexts where it shows (where the late-binding list does not rescue the
reference anyway): an in-body class method (function, task, static, `new`,
parameterized class), a `$unit` function, a function of an uninstantiated
interface.  A module, package or instantiated-interface function binds every
reference in both versions (grid X, `x_mod_*`, `x_pkg_*`, `x_ifci_*`: equal
on both binaries).

## Laws

### § ctrlStmtParentedEarly594 — switch `R11U594_CTRLEARLY_OFF`

StmtEmit.cpp `CtrlBodyEarly594`: the six § controlBodyNoBind28 raise sites
of an `if` / `if_else` / `while` / `do-while` / `repeat` / `forever` body
raise no `ctrlBodyDepth28`; `for`, `foreach` and `case` items keep raising
it.  Every reader of the depth follows (the § 28 gate, the § 57 same-depth
block local, § 108's event control, § 21's inc/dec, § 5's condition
windows, § 165's dropped call, § 218 / § 542's interface and `$unit`
windows), which is what golden shows: grid RD, one pair per reader.

Older laws whose cells this law takes over (never edited; with the switch set
the earlier bytes return):
- § controlBodyNoBind28: its `in_if` / `in_while` cells (r10uvm28 t38c) and
  the arm "one control body deeper — if / forever" of § evCtrlOperandBinds108
  (a2 d06/d07) are golden-BOUND on v1.94.  Pair: `CB/b_if` (binds) against
  `CB/b_for` (bare).
- § blockLocalSameCtrlDepthArgBinds57: the depth-mismatch cell b2 f:36
  (`outr` declared at an if-body depth, read one `if` deeper) now binds
  (r10uvm57repro/b2_shape is a target and converts).  Pair `RD/r_blk_if` /
  `RD/r_blk_for`.
- § droppedCallArgTakesTheOrdinaryWindow165: its "same forms at d1 go bare"
  cells, where d1 is an `if` body, bind on v1.94
  (r10uvm165repro/g165_a_sep converts).

### § loopCondIsWindow594 — switch `R11U594_LOOPCOND_OFF`

StmtEmit.cpp `LoopCondWindow594`: the `while` / `do-while` condition and the
`repeat` count, compiled with the now-parented loop statement as their
parent, open the same window an `if` condition opens (§ refVarLocalWindowBinds5's
CondWindow5 and MethodWindow161's lift of `classMethodNoBind`).  v1.92 left
them bare (§ refVarLocalWindowBinds5 arm a2 b04, § 64's c13 — those cells
are taken over).  A `for` condition stays bare (pair `LC/c_while` /
`LC/c_for`), and the window keeps the depth half (`LC/c_while_nested` binds,
`LC/c_while_in_for` stays bare).

### § droppedArgBlockLocalBinds594 — switch `R11U594_DROPBLK_OFF`

StmtEmit.cpp `emitDroppedArg14`: the statement-position re-emission of a
call slang rejected (§ droppedCall14) looked an argument name up in the
subroutine scope only, so a local of an enclosing unnamed statement block was
left bare where golden binds it (`DA/d_blk`; pristine-wrong already at depth
0, and exposed by § ctrlStmtParentedEarly594 in the target
r10uvm165repro/g165_c_forms, `forge.absent(label_nm, slot)` inside an `if`
body).  The lookup now walks the open blocks (§ 57's stack) innermost first;
the first block that declares the name decides: bound when
`blkLocalSameCtrlDepth57` admits it (unnamed, open at the reading depth),
bare otherwise (`DA/d_named`, `DA/d_named_if`).  Not reached: the
§ droppedCallArgTakesTheOrdinaryWindow165 depth gate still shuts every
argument inside a `for` / `foreach` / `case` body, where golden binds a
same-depth block local (residue `DA/d_blk_for`).

## Grid

`tests/probe/r11u594repro/cases/` (each strictly EQUAL on the final binary)
and `tools/probe/r11u594repro/cases/` (residues).  Columns: pristine
(base 3b461620f) / final.

| group | cells | pristine | final |
|---|---|---|---|
| CB (statement kind, in-body class task) | 13 | 6 equal (top, for, foreach, case, nested in for), 7 CMP_FAIL | 13 STRICT_EQUAL |
| RD (readers: event control, inc/dec, nested if/case/assert condition, block local, assignment) | 14 | 7 equal (for twins, assignments), 7 CMP_FAIL | 14 STRICT_EQUAL |
| LC (loop conditions) | 7 | 3 equal (if, for, while in for), 4 CMP_FAIL | 7 STRICT_EQUAL |
| X (context x {nested if, for, while, for cond}; UVM shapes) | 38 | 22 equal, 16 CMP_FAIL | 38 STRICT_EQUAL |
| DA (dropped call argument) | 6 | 2 equal (named, subroutine local), 4 CMP_FAIL | 6 STRICT_EQUAL |
| residues (oob x4, d_blk_for, d_shadow, unit call arg) | 7 | — | see below |

Coverage: of the cells where golden binds through one of the five
statements or in a loop condition (CB 7, RD 7, LC 4, X 16 in-body / `$unit` /
uninstantiated-interface cells, 2 UVM), the laws reproduce all; the
out-of-body method (2 cells) and the `$unit` statement call argument are the
named abstentions.  Of the 36 target probe cases all 36 read STRICT_EQUAL
on the final binary; both uhdm2rtlil targets read STRICT_EQUAL by
`scripts/converge.sh`.

## Residues (first differing object on the final binary)

- `cases/X/x_oob_if`, `x_oob_while` (out-of-body method, `extern` +
  `function void c::f`): golden binds every formal reference, top-level
  `if (a > 0)` included, and leaves the `func_call`'s `vpiFunction` unset;
  ours binds none and sets `vpiFunction`.  Same on the pristine binary: a
  separate cluster of v1.94 (lead: Surelog 6e684b37d9, "Unspecialized class
  scope is legal in the class's own out-of-class method").  `x_oob_for`,
  `x_oob_forc` are equal on both and kept beside them.
- `cases/U/u_unit_callarg` (`$unit` function): golden binds a
  statement-position call's argument `sink(a)` at depth 0 too; ours never
  does (pristine the same).  Separate cluster (lead: UHDM 7b590a8 /
  55a86e5, unbound task/function names in `$unit` functions).
- `cases/DA/d_blk_for`: see § droppedArgBlockLocalBinds594 (the § 165 depth
  gate).
- `cases/DA/d_shadow`: judge-equal both binaries (the binding is right);
  STRICT_NOTEQUAL on the file/span of an enclosing `begin` that a block
  local shadowing a subroutine local leaves unlocated — unrelated to the
  binding.

## UVM rows (sv-tests)

`X/x_uvm_obj` reduces `uvm_policy::push_active_object` (`if (obj != null)
m_policy_stack.push_front(obj); else ...`, the `obj` argument of a built-in
queue method inside an `if` arm) and `X/x_uvm_printer` reduces
`uvm_report_message_element_base::print` (`if (_action & ...)
do_print(printer);`).  Both are CMP_FAIL on pristine with exactly the
golden-only `vpiActual -> io_decl` of the sv-tests head, and STRICT_EQUAL on
the final binary: the 142 rows of the two shapes (briefs sv594.txt) should
pass this object once pass 591 is on the branch; what stops them next is not
measured here.

## Stages (final binary)

Run: probe, uhdm2rtlil, surelog (`tests/sweep.sh --corpus "probe uhdm2rtlil
surelog"`), exit 0.  Not run: sv-tests (a byte scan of every sv-tests row
that compiles stand-alone, the 1742 EQUAL rows and the 391 non-UVM not-equal
rows, found no database that moves; the UVM rows still stop at the time
literal of pass 591 on this base), downstream (the master's landing).

- probe: regressions=0 conversions=75 changes=0 only-fresh=78 (this pass's
  cases).  The 75 conversions are the 36 targets and 39 more cases of the
  same rule that v1.94 had opened (r10buvm5 a1/a2/v4, r10uvm28 t38c/t38d,
  r10uvm57 b4/b5/v1/v3/v4, r10uvm161 g161_a/c, v11u542 g10_while_cond /
  g11_dowhile, ...).
- uhdm2rtlil: regressions=0 conversions=4 (comb_task_loop_var_shadows_outer_loop,
  func_local_nested_struct_field_write, both modes).
- surelog: regressions=0 conversions=2 (SVSwitch, both modes).

No independent verifier ran inside this pass (the campaign's verifier
follows).
