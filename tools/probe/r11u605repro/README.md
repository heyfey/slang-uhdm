# Pass 605 (r11u605repro): the UVM chain, steps A and B (Surelog v1.94)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Base 08af23f66 (passes 588 to 599 and 583 landed).  No independent verifier
ran inside this pass (the campaign's verifier follows).

## The chain

| step | where the rows stopped | the object | reduced cell | law, switch |
|---|---|---|---|---|
| A | 131 sv-tests UVM rows, STRICT_NOTEQUAL `differ:depth(1)` | `ref_obj cs` uvm_globals.svh:343:12 in `uvm_init` (`if ((cs != actual) && (cs != null))`, in an `else begin ... end` arm): its `vpiActual` | `tests/probe/r11u605repro/cases/PW/pf_else_ifp` (and the grid) | § predWalkThroughEarlyParented605, `R11U605_PREDWALK_OFF` |
| B | 17 generated/uvm-examples rows, DIFFERENT | `hier_path (q.max)` uvm_printer.svh:1527 (`qq = q.max;`) in the copy of `uvm_table_printer::emit` an importing package lists (`test_top_pkg::uvm_table_printer::emit`): golden `method_func_call (max)`, ours `ref_obj (max)` bound to a minted `func_call` | `tests/probe/r11u605repro/cases/BB/oob_que_max_rhs`, `bb_loc_size` | § cloneBareBuiltinIsMethodCall605, `R11U605_BAREBUILTIN_OFF` |
| C | chapter-16/16.2--assert-uvm, 16.2--assume-uvm | `logic_net (work@adder.c)` | `tools/probe/r11u605repro/cases/C/c2_unit_import_pkgvar` | none (not small; residue below) |

### Step A, the object

On chapter-16/16.10--property-local-var-uvm (pristine binary) the strict
walk diverges at object 209984: golden `ref_obj (actual)` at depth 11, ours
`class_var (uvm_pkg::cs)` uvm_component.svh:1598 at depth 12.  The walk
prints an object's subtree only on its first visit; ours binds the first
`cs` of line 343 (the FORMAL of `uvm_init`) to the package listing's
`class_var uvm_pkg::cs` (the copy `CompilePackage::collectObjects_` makes of
the out-of-body constructor `uvm_component::new`'s local `cs`, § 148's
decode) and walks into it there; golden binds the formal's `io_decl`
(already visited, so it prints nothing).  uhdm-cmp reads the pair equal (the
visited set hides the target).  uvm/uvm_files is EQUAL with the same wrong
binding only because its walk visits `uvm_pkg::cs` earlier.

The writer is § pkgSubRefBindsPkgVarOverFormal81: in a package's own
subroutine, a reference that reaches late binding loses its formal (or a
TF-item local, § 148) to the package listing entry of the same name, except
a reference bound EARLY, `condPredEarlyBound81`: an if / case / assertion
predicate with only blocks between it and the subroutine.  That walk is
v1.92's.

### Step A, the rule (golden v1.94)

Surelog 9d6a2c15d6 (#4317, "Set loop/if parents early", the commit pass 594
decoded for class methods) parents an `if` / `if_else`
(CompileStmt.cpp:1466, :1484), `while` (:707), `do-while` (:726), `repeat`
(:688) and `forever` (:536) before their condition and body are compiled.
So in a package subroutine:

- a `while` / `do-while` condition and a `repeat` count are early-bound
  predicates like an `if` predicate (keep the formal);
- above any early predicate, an `if` arm, an `else` arm (an `else if`
  included), a `while` / `do-while` / `repeat` / `forever` body no longer
  break the chain; a `for`, a `foreach` and a `case` item still do;
- (pre-existing, same walk) a `wait` body and a `#` delay-controlled body
  break it (both statements are parented after their body: CompileStmt.cpp
  :745-766, CompileHelper.cpp:3346-3363); an `@` event-controlled body
  (:1514, parented first), a `fork`, a named block do not.
- A `for` condition, a `wait` condition, a `case ... inside` item, an
  assignment and a ternary stay late (the package entry wins), as before.

Code: ExprEmit.cpp `condPredEarlyBound81`, a law-guarded first arm (loop
conditions open the predicate; above a predicate only `for` / `foreach` /
`case` / `wait` / `#` break).  § 81 / § 148 are not edited; with the switch
set the v1.92 walk returns.  § ctorEatenLocalBindsPkgCopy152 skips the walk
and is unchanged.

Older laws whose cells this takes over: § pkgSubRefBindsPkgVarOverFormal81's
`condPredEarlyBound81` (arm c7's ladder: "ONE conditional or loop statement
anywhere in the chain breaks it"; its `ElseClause` / `LoopStatement` /
`DoWhileStatement` / `ForeverStatement` / `ConditionalStatement` breakers) and
§ tfItemLocalLosesToPkgVar148, which rides the same call.  Pairs: CLAUSES
lines 1-9 (each v1.92 breaker against `for`).

Grid (tools/gen.py, gen2.py; tools/run.sh, rv.py, tab.sh): 15 enclosures
(top, if arm, else arm, while / do / repeat / forever / for / foreach body,
case item, plain block, if-in-for, for-in-if, if-in-while, if-in-case) x 10
positions (if predicate, else-if predicate, case condition, case item,
while / do-while condition, repeat count, for condition, assignment,
assertion) x 4 contexts (package function formal, package task formal,
TF-item body local of a paren-less package function, out-of-body method
formal of a package class) = 600 cells; plus a task grid of 11 enclosures
(wait, event control, delay, fork, unique if, else-if body, case default,
named block, while-in-for, if-in-repeat, top) x 8 positions (if, wait
condition, while condition, assignment, case inside item, unique if,
ternary, three-arm else-if) = 88 cells.  Judged by the reference itself
(the `vpiActual` of every `v`).

| grid | cells | golden keeps the formal / local | pristine right | final right |
|---|---|---|---|---|
| 4 contexts x 150 | 600 | 288 | 344 of 600 (wrong: 256, all "pristine takes the package entry, golden keeps the formal") | 600 |
| task grid | 88 | 28 | 64 of 88 (wrong: 20 transparent-statement cells, 4 wait / delay cells the other way) | 88 |

Coverage: of the 316 cells where golden keeps the formal / local, the law
reproduces 316; of the 372 where golden takes the package entry, 372.  All
688 cells are STRICT_EQUAL on the final binary (122 kept as cases under
`tests/probe/r11u605repro/cases/PW`).  The four contexts give identical
wrong-cell sets on pristine (the law's population is § 81's: a formal and a
TF-item local alike, function, task and out-of-body method alike).

### Step B, the rule (golden v1.94)

UHDM b96740a (#1214, "hier_path: built-in methods without parentheses", in
v1.94) gave `hier_path::DeepClone` (templates/clone_tree.cpp:1369-1398) a
step before its actual-kind switch: the LAST element, a `ref_obj` whose
preceding `ref_obj`'s actual is an `enum_var` / `string_var` / `array_var`
(isBuiltinNoArgMethod, :37-92), is REPLACED in the cloned vector by a
`method_func_call` named after it, parented at the cloned path, with the
element's span and no actual; the switch (§ builtinArrayReadBindsMintedFuncCall182's
mint, the struct-member scan) is skipped.  `CompileHelper::importPackage`
clones every imported subroutine, so the copy an importing package lists is
where it shows; the home listing keeps its bare `ref_obj`.

Code: UhdmExporter.cpp, `bareBuiltin605` in the clone-body hier_path loop
(the loop of § pkgCloneMember10 / § 182 / bind9), run first on the last
element.  It reads the receiver's actual KIND only: on a receiver of these
three kinds every legal parenthesis-less member read is a built-in call
(slang types it so), and slang rejects every name outside UHDM's lists
that the grid tried.  Older law taken over: § builtinArrayReadBindsMintedFuncCall182
(its `size` / `max` / `min` cells on an `array_var` receiver; the mint stays
for packed arrays and nets, where `isBuiltinNoArgMethod` is false) and its
arm C cell C2 (a queue of a struct with a member `size`: the conversion now
wins over the member, `bb_qstruct_size`).

Grid (tools/genb.py, genb2.py): receivers fixed / queue / dynamic /
associative array, string, enum (packed arrays: slang rejects `.size` /
`.max` on them) x their methods (max min size sum product unique num
pop_front pop_back unique_index len toupper atoi first last name next) x
position (right side, if condition, `$display` argument) x home (free
package function, out-of-body method), and boundary cells (formal, package
variable, class property, struct with a member of the name, queue of such
structs, selected receiver `q[0].size`, foreach loop variable, parenthesised
call, a body local named `size` beside, home only).  Judged by the last path
element's kind and actual (tools/hp.py) in every listing.

| | cells (slang accepts) | golden converts (clone) | pristine right | final right |
|---|---|---|---|---|
| B grid + boundaries | 106 | 91 | 15 | 106 |

All 106 match golden's element on the final binary; 48 are STRICT_EQUAL
(cases under `tests/probe/r11u605repro/cases/BB`); 58 keep an unrelated
uhdm-cmp difference that is the first difference on pristine too (a
package's dynamic / associative / queue `array_var`, no dump-visible
difference: `tools/probe/r11u605repro/cases/BB/fn_que_size_rhs`,
`fn_dyn_sum_rhs`).  Coverage: 91 of 91.

### Switch identity

On all 794 cells slang accepts (688 A + 106 B): `R11U605_OFF=1` gives the
pristine binary's bytes in 794 of 794; `R11U605_PREDWALK_OFF` alone moves
back exactly the 280 cells law A changed, `R11U605_BAREBUILTIN_OFF` alone
exactly the 91 law B changed; no cell needs both.

## Older probe cases whose bytes move with the verdict unchanged (measured by hand)

r10uvm81repro/c5_bindpos81, c7_uvminit81, v81d_earlybound,
r10uvm148repro/g148_a_prod, g148_e_early: STRICT_EQUAL on both binaries
(the target is visited before), and the reference judge (598's refcmp.py)
reads 2 / 3 / 2 / 2 / 3 references differing from golden on pristine, 0 on
the final binary.  r10uvm148repro/g148_d_kind keeps 10 differing references
on both (a separate cluster: golden v1.94 binds the TF-item local of a
`function automatic` / `function static` in an assignment, where § 148
takes the package entry; not this pass).

## Prediction (written before the stages)

- probe: regressions=0; only-fresh = this pass's 170 cases (all EQUAL).
  Conversion: r10v182repro/v182_g_names (measured by hand: CMP_FAIL ->
  STRICT_EQUAL, law B).  Of 33 probe cases holding a paren-less built-in
  in an imported package, only that one moves bytes.  Law A: older cases
  with a formal shadowed by a package listing entry move bytes (above); no
  other verdict move predicted.
- surelog: regressions=0.  SeqDriver (and MiniAmiq) hold UVM 1.2's
  `qq = q.max;` in importer clones: bytes move; verdicts of MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM do not move (they stop earlier, at a
  `begin`).  BuildUVMPkg stays CMP_EQUAL (no importer).
- sv-tests: regressions=0.  Of the 131 STRICT_NOTEQUAL UVM rows most become
  EQUAL (16.10--property-local-var-uvm measured: EQUAL); some may stop at a
  further object.  Of the 17 uvm-examples DIFFERENT rows most convert
  (uvm_test_init measured: EQUAL).  16.2--assert-uvm / 16.2--assume-uvm stay
  DIFFERENT (step C).  No non-UVM row predicted to move.
- Not run: uhdm2rtlil (no package subroutine with a shadowing package
  variable or importer clone in synthesizable tests expected; predicted no
  mover), downstream (the master's landing).

## Stages (final binary)

`tests/sweep.sh --corpus "probe surelog svtests"` on the frozen final
binary, exit 0.

    probe     regressions=0 conversions=1   changes=0 only-fresh=170 only-committed=0
    surelog   regressions=0 conversions=0   changes=0
    sv-tests  regressions=0 conversions=147 changes=0

- probe: CONVERSION r10v182repro/v182_g_names NOT_EQUAL -> EQUAL (law B),
  as predicted; the 170 new cases all EQUAL.
- surelog: no verdict moves, as predicted.  Bytes move in MiniAmiq and
  SeqDriver (both CMP_NOTEQUAL before and after, first difference unchanged:
  `int_var index__` of `uvm_reg_mem_hdl_paths_seq::__m_uvm_field_automation`,
  uvm-1.2 line 2045:17); Scoreboard and SimpleUVM write the same bytes with
  both binaries (by hand).  BuildUVMPkg stays CMP_EQUAL.
- sv-tests: 147 conversions, all among the 152 targets, none outside:
  131 STRICT_NOTEQUAL -> EQUAL (law A), 15 DIFFERENT -> EQUAL (laws A and
  B: the uvm-examples rows), 1 DIFFERENT -> STRICT_NOTEQUAL
  (generated/uvm-examples/uvm_param_vif_config_db).  The TIMEOUT row
  (generated/uvm-examples/uvm_tb_build_ss_tb) is TIMEOUT in the baseline
  too.
- Not run: uhdm2rtlil, downstream.

UVM target rows per status: before 131 STRICT_NOTEQUAL, 19 DIFFERENT,
2 EQUAL; after 148 EQUAL, 1 STRICT_NOTEQUAL, 3 DIFFERENT.  Rows whose bytes
move with the verdict unchanged (predicted, not byte-measured): the two
EQUAL rows uvm/uvm_files and generated/uvm-examples/apb_protocol_monitor
(the `uvm_init` formal's binding changes; the judges cannot see the target
when it was visited before), and the three rows still DIFFERENT.

## Where the remaining UVM rows stop

- chapter-16/16.2--assert-uvm, 16.2--assume-uvm (2, DIFFERENT): step C,
  `logic_net (work@adder.c)` (residue below).
- generated/uvm-examples/uvm_param_vif_config_db (1, STRICT_NOTEQUAL): in
  the copy `tb_params_pkg::uvm_oneway_hash` (a package importing packages
  that import uvm_pkg), `string_in.len()` uvm_misc.svh:139:29: ours binds
  the path head `string_in` to the io_decl of ANOTHER importer's copy
  (`sfr_agent_pkg::uvm_oneway_hash::string_in`, walked there); golden binds
  an object already visited (lead: clone_tree.cpp:1346-1366, v1.94 re-points
  a clone's formal to the clone's own io_decl).
- generated/uvm-examples/uvm_priority_grab_lock (1, DIFFERENT): the test's
  own `seq_arb_driver::run_phase` declares `seq_arb_item REQ;` (a local
  named like the inherited class type parameter `REQ` of `uvm_driver`):
  ours lists `class_var (…::run_phase::REQ)` 91:16, golden none.

## Residues

- Step C, `tools/probe/r11u605repro/cases/C/c2_unit_import_pkgvar`: a
  `$unit` `import p::*` of a package with a variable `c`, and a module with
  its own `output reg [8:0] c`.  Golden hoists the package variable into
  the module as two `logic_net c` at the package declarator's span, WITHOUT
  a `vpiTypespec`, binds the port's low conn and the always block's `c` to
  that hoisted net, and lists an `int_var` in the elaborated view; ours
  writes the hoisted nets with a typespec (uhdm-cmp's first difference:
  `ref_typespec (work@adder.c)` ours only) and binds the port's own net.
  Several objects; not small; untouched.  (`c1_unit_import_ctorlocal`, the
  out-of-body constructor-local variant, fails first elsewhere.)
- Step B boundaries kept as pair members (not STRICT_EQUAL for an unrelated
  reason, the element itself golden's): `cases/BB/bb_pkgv_size`,
  `bb_q2_sel_size`; slang rejects `bb_enm_next_name`, `bb_str_upper_len`
  (a chained parenthesis-less call).
