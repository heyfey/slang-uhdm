# Pass 768 (r11u768): the UVM rows of sv-tests, causes in user code

Base: the pushed head 1771cab6a plus pass 762 round 2 as delivered (a local
base commit, never pushed; "base" below is that tree's build). The measure is
the comparators' chain on the 156 UVM sv-tests rows (builtin mode, parse view,
`--single-unit`; the table of first divergences after every scratch build),
with the equal UVM-style Surelog rows (SimpleUVM, SeqDriver, MiniAmiq,
ApbSlave in both modes, Scoreboard default) after the last build. No Surelog
run on a UVM row or on BuildUVMPkg: every golden comes from the cache. The
cells run in four modes (nobuiltin and builtin, parse and elaborated view)
with both comparators; probe mode is the nobuiltin parse view.

No independent verifier has run on this pass yet; the master assigns one.

Causes inside `uvm_pkg` (what BuildUVMPkg shows) are pass 767's and are not
touched here.

## The table by cause

| # | First divergence | Where | Cause | Law |
|---|---|---|---|---|
| 1 | `constant` 134:60: golden a constant (`uvm_pkg::UVM_INFO` folded), ours the ref_obj | the `uvm_info` expansion in a method of a `$unit` class (pass 762's cell N/n05) | Surelog's paPackage_scope arm (CompileExpression.cpp:3661-3707) folds a written `pkg::NAME` through `pack->getValue` while `m_elabMode` is true, its default (CompileHelper.h); only CompilePackage clears it. So the fold holds in every scope that is not a package, where ours folded only under a module | § qualEnumFoldOutsideModule768 |
| 2 | the folded constant's parent | the same fold under a module, an interface, a program, `$unit` | the fold is substituted into its consumer: a call (system, function, method function, task, method task), a case item and a continuous assignment take the constant as their child; a procedural assignment's right side and a return leave it parentless | § qualEnumFoldConsumerParent768 |
| 3 | `parameter UVM_ALL_ON` 288:28: golden binds `UVM_DEFAULT = UVM_ALL_ON`'s reference to the design-level copy, ours to the Rhs ref_obj `UVM_FLAGS_ON` | uvm_object_globals.svh 289, with the user's `import uvm_pkg::*;` in the compilation unit | UhdmWriter::lateBinding reaches the design-level `$unit` import copy before the package's param_assign Rhs rule, whatever the Rhs kind (the measurement of law 214 for a clone body, law 146's arm for a constant or an operation) | § unitHoistBindsRefRhs768 |
| 4 | `unsupported_typespec (uvm_resource_types::rsrc_q_t)` 1694:3: golden the placeholder, ours the class typedef's class_typespec | the importing module's (and interface's) net copy of uvm_component::new's hoisted local `uvm_resource_types::rsrc_q_t rq` | the importing component compiles the written type in its own scope, where a class-scoped typedef does not resolve: compileTypespec's last arm mints an unsupported_typespec named as written at `C::` (the 635 mechanism, for a class scope) | § impNetClsScopedTdUnsupported768 |
| 5 | `class_typespec (uvm_resource)` 53:3-53:32: golden the specialization's typespec (type_parameter `uvm_integral_t`, param_assign) on the importing module's def-view net copy and the bare-name one (53:3-53:15) on the elaborated class_var, ours the two reversed | the hoisted nested local `uvm_resource#(TYPE) __tmp_rsrc__` (`uvm_resource_builtin_int_read` in uvm_component::new) copied into the importing module | not taken: next cause. Minimal cell tools/probe/r11u768repro/cases/X/x01_ctor_nested_local_param_spec (CMP_FAIL in all four modes at `class_typespec (q)` 11:7-11:15, ours swapped; Surelog log clean) | none |

Rows (first divergence of the 156 UVM rows):

| First divergence | Base | Laws 1, 2 | + law 3 | + law 4 (final) |
|---|---|---|---|---|
| `constant` 134:60 (cause 1) | 115 | 0 | 0 | 0 |
| `parameter UVM_ALL_ON` 288:28 (cause 3) | 8 | 123 | 0 | 0 |
| `unsupported_typespec (...rsrc_q_t)` 1694:3 (cause 4) | 0 | 0 | 115 | 0 |
| `class_typespec (uvm_resource)` 53:3-53:32 (cause 5) | 0 | 0 | 0 | 115 |
| `class_typespec (uvm_resource)` 53:3-53:15 | 10 | 10 | 10 | 10 |
| CMP_EQUAL, STRICT_NOTEQUAL `file` (pass 767's: package file fields) | 2 | 2 | 10 | 10 |
| a user package (bidirect_bus_pkg 3, apb_slave_agent_pkg 2, seq_arb_priorities_pkg, messaging_pkg, apb_agent_pkg, adpcm_pkg) | 9 | 9 | 9 | 9 |
| `ref_typespec work@packet_out` / `packet_in` | 8 | 8 | 8 | 8 |
| `decompile:` | 3 | 3 | 3 | 3 |
| `package uvm_pkg` | 1 | 1 | 1 | 1 |

(The base's 9 "user package" rows include `package uvm_pkg`; the column sums
are 156.) No row converts to STRICT_EQUAL. Eight rows (generated
uvm_classes_2: agent, component, driver, env, monitor, scoreboard, sequencer,
test; beside the base's two, uvm-examples apb_protocol_monitor and uvm_files)
move from CMP_FAIL to CMP_EQUAL with STRICT_NOTEQUAL `file`: their strict
divergences are all `file` fields of objects in package sources
(uvm_cmdline_report.svh, uvm_lru_cache.svh, uvm_resource_defines.svh,
uvm_phase.svh), the BuildUVMPkg kind that pass 767 owns.

SimpleUVM, SeqDriver, MiniAmiq, ApbSlave (both modes) and Scoreboard
(default) read STRICT_EQUAL on the final binary, byte-identical to the base's.

## The laws

### § qualEnumFoldOutsideModule768 (src/ExprEmit.cpp, `R11U768_QUALENUMFOLD_OFF`)

The module enum fold arm (a written `pkg::NAME` enum constant becomes the
constant golden writes) now also takes a read whose scope walk reaches the
compilation unit (a `$unit` class method, a `$unit` function or task, a
`$unit` class out of body, a parameterized `$unit` class), an interface
(process, continuous assignment, task, function, or the definition walk) or a
program. A walk that reaches a package abstains: the package arms own it.
Grid: tests/probe/r11u768repro/cases A (positions in a `$unit` class method,
scoped against bare), B (scopes), C (scope by position), D (held out: a
macro, two instances, hex and unsized enums, a derived class, nested in a
system call, a ternary, a static task, a parameterized class with a type
parameter, a module task and method call). The bare spelling keeps the
reference in every position (A a02 ... a16). Abstentions: a `$unit` class
property initializer (B/b15: golden folds, the walk does not reach it). Cells
whose first divergence is another cause: a program's initial and task
assignment (B/b05, C/prg_c07: the program's variable listing), an interface
generate block (D/d08) and a second interface instance in the parse view
(D/d09); a bare parameter read (A/a19).

### § qualEnumFoldConsumerParent768 (src/ExprEmit.cpp, `R11U768_QUALENUMPAR_OFF`)

The folded constant is parented at its consumer when that consumer is a
system function call, a function call, a method function call, a task call,
a method task call, a case item or a continuous assignment; a comparison
keeps the operation (the base's); a procedural assignment's right side and a
return stay parentless. Pairs: P/p01_asgn against each of p02 to p08 (one
module header, one position each), p09 (comparison), p10 (a function call
nested in a system call: the inner call). A system task call is not in the
set: no cell measured it.

### § unitHoistBindsRefRhs768 (src/UhdmExporter.cpp, `R11U768_UNITHOISTREF_OFF`)

In the binding arm of law 146 (a package listing's reference to a parameter
of its own package, with a `$unit` wildcard import of that package), a
reference whose parameter's param_assign Rhs is itself a reference now binds
the design-level copy as the constant and operation Rhs already did. Pair:
U/u04 (`import p::*;` in the compilation unit, a chain of three) against
U/u05 (no such import: the Rhs ref_obj). u08 (an Rhs from another package)
and u11 (untyped parameters) read equal; u04, u06 (a chain of four) and u10
(an operand) convert the bind and stay STRICT_NOTEQUAL at the typed
parameter's typespec parent (residue); u09 (a module's own import) keeps the
base's bytes.

### § impNetClsScopedTdUnsupported768 (src/ModuleEmit.cpp, `R11U768_IMPNETCLSTD_OFF`)

The importing module's def-view net copy of a package declaration (a
package variable or a hoisted out-of-body constructor local) whose type is
written `C::td` (C a class, one segment each side, not from a macro) is typed
by a fresh parentless unsupported_typespec named `C::td` and spanned over
`C::`, as golden writes it. Pair: H/h11 (`rt::q_t rq;`) against H/h10 (`pq_t
rq;`, a package typedef of the same specialization: the shared
class_typespec). Alike: a `$unit` import (h01), a module import (h02), an
interface (h03), a typedef of a plain class (h04), a package variable (h07),
two importing modules (h08), a generate block (h09); golden's and ours'
counts of the placeholder are equal in each. Abstains: `up::rt::q_t` (h06:
golden names it `up::q_t`). Every H cell stays CMP_FAIL at another cause
first (the package's own task_func listing of the out-of-body constructor,
the vpiTypedef `q_t` parented at the module in golden): residues, the
law's object reads golden's in each.

## Coverage

Cells: 110 under cases A, B, C, D, H, P, U, X plus pass 762's N n02, n04,
n05, in four modes, base.bin against the final binary. Every A, B, C, D, P
cell golden differs from the base on reads equal on the final binary except
the residues named above. Objects neither golden nor the base has: 0 in
every cell and mode (key listing with the comparator's id walk). With
`R11U768_OFF=1` the final binary writes the base's bytes on every cell in
every mode (113 cells, 452 runs).

## Predicted movers (written before the gate)

Probe stage. My cases under tests/probe/r11u768repro (84, all STRICT_EQUAL)
are new rows. A scan of 2088 neighbouring probe cases (every case with a
scoped enum read or a `$unit` import with parameters or a class-scoped
declaration in an imported package) against base.bin: 37 change bytes. 13
convert from STRICT_NOTEQUAL to EQUAL:
tests/probe/r11u146repro/grid/fa/f5,
tests/probe/r11u153verify/cases/fa/g11_alias_then_enum,
tests/probe/r11u271repro/cases/N/n12_mod_two_inst_enum,
tests/probe/r11u271repro/cases/N/n13_gen_enum,
tests/probe/r11u303repro/cases/EP/e03_plain,
tests/probe/r11u492repro/cases/Q/q10_enum_td,
tests/probe/r11u542repro/cases/P/p3_modfn_case,
tests/probe/v11u176repro/cases/PQ/q04_rtl_qual_enum_case,
tests/probe/v11u176repro/cases/PQ/q09_qual_prog,
tests/probe/v11u300repro/cases/VB/vb22_enum_formal,
tests/probe/v11u303repro/cases/VE/ve04_nda,
tests/probe/v11u303repro/cases/VE/ve09_nested,
tests/probe/v11u303repro/cases/VE/ve10_gencase.
Three stay EQUAL with changed bytes (r11u271repro N/n03, r11u88repro grid
a3_ndassign, q1_ifnda); 21 stay STRICT_NOTEQUAL with fewer or the same
divergences, none farther from golden.

Surelog stage: no mover (the five UVM-style rows are byte-identical; no
other suite row was predicted to move).

sv-tests stage: no row converts; the eight UVM rows above move from
CMP_NOTEQUAL toward STRICT_NOTEQUAL; every other UVM row changes bytes.

## Gate (final binary, stages probe, surelog, svtests; exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=151` (84 of
  them this pass's cases, all EQUAL; the rest pass 762's). The 13
  predicted conversions above were judged with the strict comparator's
  `--parent 3`; the committed baseline already reads them EQUAL, so the
  gate shows no mover there (a slip of the prediction, not of the result).
- surelog: `regressions=0 conversions=0 changes=2`: BuildUVMPkg both
  modes CMP_NOTEQUAL to STRICT_NOTEQUAL `file`, the base's (pass 762
  round 2) move against the committed baseline; the five UVM-style rows
  are byte-identical to the base's.
- svtests: `regressions=0 conversions=10 changes=0`: DIFFERENT to
  STRICT_NOTEQUAL for the eight uvm_classes_2 rows (this pass) and
  apb_protocol_monitor and uvm_files (the base's).

Content scan against the control sweep of 1771cab6a: 309 pairs moved:
151 ONLY_SWEEP (the new cases of passes 762 and 768), 156 NOT_EQUAL UVM
sv-tests rows (123 moved their first divergence forward: 115 from cause 1
to cause 5, 8 from cause 3 to STRICT_NOTEQUAL `file`; the other 33 keep
their first divergence), BuildUVMPkg both modes NOT_EQUAL (the base's
bytes: final and base.bin write the same database), and two
RAW_STRICT_EQUAL (a probe case where final and base.bin write the same
bytes; Tnoc, where no law of this pass fires and two runs of one binary
differ in bytes).

## Residues

- Cause 5 (115 UVM rows): next cause, cell X/x01.
- B/b15 (`$unit` class property initializer: law 1 does not reach it).
- B/b05, C/prg_c07: the program's variable listing (another cause).
- D/d08: the interface generate block's shape; D/d09 parse view: the
  second interface instance's left side binds to the first instance's
  enum_var in golden.
- A/a19: a bare parameter read in a `$unit` class.
- U/u01, u02, u03, u04, u06, u07, u09, u10: the typed parameter's typespec
  parent of the `$unit` copy.
- H/h01 ... h11: the package's task_func listing of the out-of-body
  constructor and the module's vpiTypedef parent (another cause).

No Surelog error on any cell: no Surelog bug recorded.

## Slips

- The a13/a14 cells (a task called from a function, which slang rejects)
  were first rewritten by a python script, against the rule that a file is
  edited only by exact replacement or written whole; every later edit kept
  the rule.
- The first table run (laws 1 and 2) started without its PID recorded; it
  was left to finish.
