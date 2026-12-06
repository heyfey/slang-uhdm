# Pass 597 (r11u597repro): a block local under an if / loop body takes its subroutine's lifetime (Surelog v1.94)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
No independent verifier had run when this README was written (implementer's
notes; the verifier of pass 597 follows).

## What changed in Surelog

Census head: golden's variable carries `vpiAutomatic:1` and ours does not
(logic_var 20 probe cases, int_var 11, string_var 5; Rggen; sv-tests rggen.sv
and bsg_nonsynth_modular_inverse).  Read on six targets from four passes
(r10rgg8 a_bitret, r11u181 dw/d05, r10uvm57 a3_scope, r11u494 fa20, and on
the grid): every one is a variable declared in a `begin` (named or not, or a
fork arm) that sits under an `if` / `if-else` / `while` / `do-while` /
`repeat` / `forever` body inside an `automatic` function or task.  Locals in
`initial` / `always` bodies, in non-automatic subroutines and under `for` /
`foreach` / `case` keep no flag (a3_scope's `imsg` / `amsg`, grid).

The cause is the same Surelog commit as pass 594's: 9d6a2c15d6 (#4317, "Set
loop/if parents early") parents an if / if_else (CompileStmt.cpp:1466,
:1484), while (:707), do_while (:726), repeat (:688) and forever (:536)
BEFORE their body compiles.  `CompileHelper::compileDataDeclaration`
(CompileStmt.cpp:1213-1222) opens with the lifetime of the enclosing
subroutine by walking `pstmt`'s VpiParent chain to the first function / task
(stopping at a module_inst, package, interface_inst, program, class_defn or a
null parent).  On v1.92 that walk stopped at the parentless if / loop and the
local read static; on v1.94 it passes those six kinds and takes the
subroutine's own `VpiAutomatic`.  `for` (compileForLoop :3255), `foreach`
(:549), `case` (:1538), delay control and `wait` are still parented by their
caller after the body: the walk still stops there.

## Law

### § ctrlParentedEarlyLifetime597 — switch `R11U597_CTRLCHAIN_OFF`

`lifetimeChainAutomatic597` (src/EmitHelpers.h, next to
§ subroutineLifetimeLocal494's walk): the same walk as
`lifetimeChainAutomatic494` plus `if_stmt`, `if_else`, `while_stmt`,
`do_while`, `forever_stmt` and `repeat`.  Read at the block-local site of
§ subroutineLifetimeLocal494 (StmtEmit.cpp, SITE 1) as an `else if` after
that law's own test: it fires only where 494's walk answered false, with no
written lifetime on the local, and only while 494 itself is on.  The flag goes
through `auto80`, so it is written where § blockDeclAutomaticIsWrittenKw80
writes a written `automatic` (the variable, a ref_var, or the ELEMENT of an
array_var; grid T t12-t15).

Older law whose cells this law takes over (never edited; with
`R11U597_CTRLCHAIN_OFF=1` or `R11U597_OFF=1` the earlier bytes return):
- § subroutineLifetimeLocal494: its static cells "an if / loop body sees a
  parentless statement and stops" — r11u494 fa20 (while, repeat), fb02
  (do, forever), v11u494 va01 (if nested begin), va19 (control bodies), vb03
  (if inside an assertion action), r11u494 fb10.  Golden v1.94 writes the flag
  there; pair `K/k03_while` (flag) against `K/k02_for_as_if` (`for`, still
  static).  Its `for` / `foreach` / case / delay cells stay static and the law
  does not touch them (k02, k06, k08, k10, k12, k13).

## Clause table (also tools/probe/r11u597repro/CLAUSES)

All pairs are under tests/probe/r11u597repro/cases.  Golden v1.94 flag on
the first case, none on the second.

| clause | pair |
|---|---|
| passes if_stmt | K/k01_if - K/k02_for_as_if |
| passes while_stmt | K/k03_while - K/k02_for_as_if |
| passes do_while | K/k04_do_while - K/k02_for_as_if |
| passes repeat | K/k05_repeat - K/k06_for_as_repeat |
| passes forever_stmt | K/k07_forever - K/k08_for_as_forever |
| passes if_else (else arm) | K/k09_else - K/k10_case_as_else |
| passes if_else (then arm) | K/k11_then_of_ifelse - K/k10_case_as_else |
| other kinds stop: foreach | K/k03_while - K/k12_foreach |
| other kinds stop: delay | K/k07_forever - K/k13_delay |
| other kinds stop: wait | K/k07_forever - K/k14_wait |
| stops at the first kind outside the list | S/s09_if_in_while - S/s10_if_in_for |
| subroutine flag: automatic vs plain function | L/l01_func_auto - L/l02_func_plain |
| subroutine flag: automatic vs plain task | L/l04_task_auto - L/l05_task_plain |
| subroutine flag: class method written automatic | L/l08_class_method_auto - L/l07_class_method |
| no written lifetime on the local | L/l01_func_auto - L/l06_written_static |

No abstention: every golden cell of the grid with the flag is reproduced.

## Grid and coverage

60 cells (59 under tests/probe/r11u597repro/cases, one residue here), every
one run through Surelog v1.94 and both binaries (`run_cases.sh`):

- K (17): statement kind around the block: if, if-else then / else arm,
  else-if, unique if, while, do-while, repeat, forever (flag); for, foreach,
  case default, `#1`, `wait` (no flag); `@(...)` (flag, § 494 already).
- L (13): lifetime: automatic / plain / `static` function, automatic / plain
  task, written `static` local, written `automatic` local in a plain function
  (§ 80), class method plain / written automatic / `static` method, `module
  automatic` and `program automatic` headers (no flag: the subroutine's flag
  is its written qualifier), module `initial` (no flag).
- S (15): package, interface, `$unit`, generate-block function, two
  instances (both views), named begin, fork arm under while, if in while (flag),
  if in for / while in for (no flag), begin in while in begin, program
  function, package class task (no flag), three declarations in one block;
  out-of-body class method (residue, see below).
- T (15): logic, logic [7:0], bit, integer, longint, byte, string, real,
  enum, packed struct, class handle, dynamic array, queue, fixed array,
  array typedef (flag on the element, not the array_var, as golden).

Golden writes the flag on the block local in 40 cells.  38 are this law's
(the walk passes one of the six kinds); in the other two the flag comes from
older laws and was right on the pristine binary (k15 `@(r) begin`,
§ subroutineLifetimeLocal494; l11 written `automatic`,
§ blockDeclAutomaticIsWrittenKw80).  The law reproduces the flag in 38 of
38 (coverage 38/38, s01 in both views, s15 on all three locals) and adds
nothing in the 20 cells golden leaves without it.  Pristine: those 38 cells
not equal on exactly the missing flag; law binary: 59 cells STRICT_EQUAL, the
residue unchanged.

## Residue

- residue/s05_class_oob (out-of-body class method, plain `function`): golden
  writes no flag and neither binary does; the cell is not equal on both
  binaries at another object — the `ref_obj r` inside the while body of
  `C::f` has golden `vpiActual int_var C::f.r`, ours bare (the reference
  binding of class methods, pass 594's / 598's ground).

## Predicted movers (written before the stage runs)

- probe: the 36 target cases convert (each reads judge-equal and
  STRICT_EQUAL on the law binary by hand); the 59 new cases are new EQUAL
  rows.  No other probe case should move: a case that has an automatic
  subroutine with a block local under an if / loop body and is EQUAL now
  cannot exist on v1.94 (golden writes the flag there).
- surelog: Rggen (default, testflags) changes bytes and is predicted to
  convert if the flag is its last difference; the UVM-including tests
  (SimpleUVM, SeqDriver, MiniAmiq, AmiqEth, UVMSwitch...) change bytes with
  their verdict unchanged (UVM's automatic methods have such locals).
- uhdm2rtlil: rows with automatic functions / tasks whose body has a local in
  an if / loop block change bytes; no row predicted to convert or regress.
- svtests: generated/rggen/rggen.sv and
  generated/basejump/bsg_test_BaseJumpSTL_bsg_nonsynth_modular_inverse.sv
  predicted to convert if the flag is their last difference; the UVM rows
  change bytes and stay not equal.

## Observed (law binary l1, stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe:      regressions=0 conversions=37 changes=0 only-fresh=59 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=1 changes=0

- probe: the 36 target cases convert NOT_EQUAL -> EQUAL as predicted, plus
  one case not on the list: r10v122repro/q3scope (golden's four
  `vpiAutomatic:1` on block locals in `if` bodies of automatic package
  functions were its only difference on the pristine binary: the same rule;
  it was not filed under this head by the census).  The 59 new cases read
  EQUAL (only-fresh=59).
- surelog: Rggen (both modes) does NOT convert: after the law its first
  difference is another cluster, the `'0` fill constant at
  rggen-sv-rtl/rggen_or_reducer.sv:14:19 (`list = '0;`), golden vpiSize 400,
  ours 1.
- svtests: generated/basejump/bsg_test_BaseJumpSTL_bsg_nonsynth_modular_inverse.sv
  converts DIFFERENT -> EQUAL as predicted.  generated/rggen/rggen.sv does
  not: its next difference is the same rggen_or_reducer.sv:14:19 `'0`
  constant (golden vpiSize 464, ours 1).
- Bytes moved (trace scan, `R11U597_TRACE`, stages surelog, uhdm2rtlil and
  svtests on the law binary; same verdicts as the gate): the law fires in 4
  rows only — Rggen default and testflags (`begin_addrss`, `end_address`;
  bytes moved, verdict CMP_NOTEQUAL unchanged), sv-tests generated/rggen/rggen.sv
  (bytes moved, DIFFERENT unchanged) and the basejump row (converted).  No
  uhdm2rtlil row and no UVM row moves: UVM's class methods are not written
  `automatic`, and the subroutine's VpiAutomatic is its written qualifier
  (grid l07 / l12: golden leaves their block locals static), so the 152
  UVM rows read 0 changes.  The prediction that UVM-including suite tests and
  uhdm2rtlil rows would move bytes was wrong in that direction (fewer movers,
  not more).
- Switch identity: on the 60 grid cells and the 36 targets the law binary
  with `R11U597_OFF=1` and with `R11U597_CTRLCHAIN_OFF=1` writes the pristine
  binary's bytes (96 of 96 md5 equal, same source, same output path).
