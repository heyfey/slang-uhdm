# r11u831repro: the sanitizer binary of head 4a96761823 over the whole corpus, and a start the elaborator's cycle guard missed

Base: 4a96761823 (passes up to 825). Pins slang v12.3, Surelog and UHDM
v2.3, uhdm2rtlil v0.71.5. A crash pass: the address-sanitizer binary of the
base, with freed memory filled and a live-set check, over every source the
exporter can be run on; then every death found, at its owner.

## Step 0

- The sweep (section "The sweep") found no use of freed memory and no stale
  object in any run. It found one death of the RELEASE binary that is not the
  sanitizer's larger stack: the Surelog suite row Scoreboard (default mode)
  in the elaborated view, `--elabuhdm`: pristine exits by SIGSEGV (rc -11).
- The backtrace (gdb on the release binary) is about 65,000 frames of UHDM's
  `propagateParamAssign` (templates/ElaboratorListener.cpp:34-105) under
  `ElaboratorListener::enterAny` -> `enterVariables` (:107-127), reached by
  `listenRef_obj` <- `listenHier_path` <- `listenMethod_func_call` (the
  argument `dut.m_imp` of `m_ap.connect(dut.m_imp)`) <- a function of the
  top module. The class_var it enters is a CLASS MEMBER (`my_scoreboard::m_imp`,
  `uvm_analysis_imp #(int, my_scoreboard)`), reached through the actual of a
  ref_obj while the listener is inside the hierarchy.
- § elabPropCycleGuard793 (uhdm_main.cpp) hides the param_assigns of a
  cyclic class_typespec from the elaborator, but only for a class_var whose
  parent chain reaches a named instance before a class_defn or a package. A
  class member is not such a start, so its cycle is not guarded.
- Minimal source (cases/S/s06_hier_member, STRICT_EQUAL in the parse view):
  a class `S` with a member `W #(int) w`, `W` with a member `D d`, `D` with a
  member `D next` (a list node), and the top reads `dut.w`. The release
  binary dies in the elaborated view (rc 139); Surelog `-elabuhdm` dies the
  same way (rc 139, the same recursion), so golden has no elaborated view.
- The fix is at the owner of the guard: the start set of 793's walk becomes
  every class_var (§ elabPropCycleAnyStart831, `R11U831_ELABCYCLEANY_OFF`).
  It changes no byte where the base writes a database (argument and
  measurement below).

## The law as landed: § elabPropCycleAnyStart831

The first form of the plan was measured and refuted. That form made every class_var a
start. Its trace sweep over every elaborated view fired on 82 runs. One of
them, tests/probe/r11u271repro/cases/T/t29_uvm_registry (a static member
`me` of a parameterized class read only inside the class), changed bytes.
The argument above holds for the listener's propagation. It misses
`class_typespec::DeepCopy`, which copies `Param_assigns` into every clone the
listener makes while a vector is hidden. So a cyclic typespec that the listener
never propagates must keep its vector.

As landed (uhdm_main.cpp, in the § elabPropCycleGuard793 block, switch
`R11U831_ELABCYCLEANY_OFF`, trace `R11U831_TRACE`): a class_var outside the
hierarchy is also a start of 793's walk when a ref_obj carries its name and
that ref_obj's parent chain reaches a module, interface or program before a
class_defn, a package or the design. The definition counts here: the
module_inst of allModules has an empty name, and the listener clones its
processes into each instance. Before listenDesigns the ref_objs are unbound
(the listener binds them), so the start is matched by name. Within that set the
rule hides only what 793 hides: a class_typespec with param_assigns whose
class reaches a cycle.

| case | parse view | elaborated, base | elaborated, 831 | switch off |
|---|---|---|---|---|
| S/s06_hier_member (member read `dut.w` in a module initial) | STRICT_EQUAL | rc 139 | rc 0, fires `w` | rc 139 |
| S/s10_noncyclic (s06, `int next`) | STRICT_EQUAL | base bytes | base bytes, no fire | base bytes |
| S/s11_member_noread (no read of `w`) | STRICT_EQUAL | base bytes | base bytes, no fire | base bytes |
| S/s12_extends_cycle (cycle through `extends`) | STRICT_EQUAL | rc 139 | rc 0 | rc 139 |
| S/s13_genblock (read under generate-for/if) | STRICT_EQUAL | rc 139 | rc 0 | rc 139 |
| S/s14_interface (read in an interface) | STRICT_EQUAL | base bytes | base bytes, fires | base bytes |
| S/s15_two_class_cycle (cycle over two classes) | STRICT_EQUAL | rc 139 | rc 0 | rc 139 |
| S/s16_two_instances | STRICT_EQUAL | rc 139 | rc 0 | rc 139 |
| tools: S/s07_call_arg (`f(dut.w)`) | CMP_FAIL (older) | rc 139 | rc 0 | rc 139 |
| tools: S/s08_pkg_var (package var) | CMP_FAIL (older) | base bytes | base bytes, no fire | base bytes |
| tools: S/s09_task_local (task local) | CMP_FAIL (older) | rc 139 | rc 0 | rc 139 |
| r11u271 T/t29_uvm_registry | (its own) | base bytes | base bytes, no fire | base bytes |

Every cell gives the same result with and without `--single-unit`. The parse
view is byte-identical to the base on every cell. Surelog `-elabuhdm` dies
on s06, s07, s12, s13, s15 and s16 (golden has no elaborated view). On s09 it
writes an elaborated database. Ours, now written, differs from it: the
parse-view cause of s09 (its local's class_typespec keeps the parameter and
the param_assign that golden does not write) carries into the elaborated
view. This is a residue of older causes, not of this law. The Surelog row
Scoreboard (default mode, elaborated view) now exits 0 with one start
(`m_imp`).

## Byte identity

The set of starts of the landed rule is a subset of the set of starts of the
first form. So every run where the landed rule hides a vector is one where the
first form's trace fired. The first form's trace sweep covered every elaborated
view of tests/probe (72600 runs with and without `--single-unit`), tools/probe
(30570 runs), the Surelog and uhdm2rtlil suites (both modes) and the sv-tests
rows other than UVM: 111245 runs, 2 jobs. It fired on 82 runs: t29, the
Surelog rows Scoreboard, MiniAmiq and SeqDriver (both modes), and 76 tools/probe
cells (r11u760, r11u770, r11u771 and r11u783 class and package cases). On all
82 runs, three binaries ran one after the other: the base, the landed rule,
and the landed rule with the switch off. 81 runs give the base's exit status
and bytes under the landed rule, and all 82 do with the switch off. The 82nd
is Scoreboard: the base dies by SIGSEGV, and the landed rule exits 0 when not
capped (rc 3 under the comparison's 7 GB address-space cap is a memory
refusal). MiniAmiq and SeqDriver end by memory in base and fix alike (not
measured).

## The sweep

The counts per corpus and view are in the pass report. 0 sanitizer reports of
freed or out-of-bounds memory and 0 stale objects over every measured run. Every
sanitizer stack overflow was confirmed on the release binary: all of them
exit 0 there except Scoreboard (above).

No independent verifier is recorded here; the pass is delivered as a patch.
