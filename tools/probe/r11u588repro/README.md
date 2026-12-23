# r11u588repro: a foreach loop variable's read binds what the foreach lists (implementer pass 588)

Base 333ef1500 (Surelog and UHDM v1.94, uhdm2rtlil v0.71.2: the pin move).
Direction in every diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` =
ours. No independent verifier has run on this pass yet.

## The census head and what changed

Head: both sides write the `module_inst` and ours has a `vpiName` golden
lacks (uhdm-cmp stops in the definition listing's `Nets()`): 256 probe
cases from 41 older passes that were EQUAL or STRICT_NOTEQUAL on v1.92, and
24 suite rows (12 tests, all `foreach`).

Read whole, the block shows one thing in 251 of the 256 cases: in the
DEFINITION listing (`uhdmallModules`, and the same in `uhdmallInterfaces`
and `uhdmallPrograms`) ours mints an implicit `logic_net` named like a
foreach loop variable and binds every read of the loop variable to it;
golden v1.94 mints nothing and binds the read to the object the foreach
lists in its `vpiLoopVars`, or leaves it unbound when that object is the
`ref_var` placeholder. The remaining 5 cases (pass 481's
`vifTdRefVarLocalImplicitNet481`) are a second Surelog change, cluster B
below.

`lvread.py` checks the rule on every `ref_obj` whose name is a loop variable
of an enclosing foreach. Over the goldens of all 1132 probe cases that
contain `foreach` (every listing but the weaklyReferenced tail; the reads it
finds sit in `uhdmallModules`, `uhdmallInterfaces`, `uhdmallPrograms` and
`uhdmallClasses`), each read binds the loop variable the innermost declaring
foreach lists (LV), or nothing when that object is a `ref_var` (NONE):

| listed object | reads | golden |
|---|---|---|
| int_var 211, array_var 158, logic_var 132, string_var 26, class_var 11, struct_var 3, real_var 2, integer_var 2, enum_var 2, byte_var 2, bit_var 2 | 551 | LV 545 |
| ref_var | 359 | NONE 359 |

The 6 exceptions read differently for reasons outside this rule: 4 NONE
over an int_var (a hier_path base `r.lo`, r11u258 A/a06; a `$unit`
function, v11u417 VC/vc21; class methods, v11u417 VC/vc36 and v11u432
VO/vo02: no module, interface or program listing); 2 OTHER (a block local
`int k` inside the foreach body shadows the loop variable, v11u456
VW/vw15). Pristine misread 362 of the LV reads (a minted `logic_net`) and
217 of the NONE reads (a minted net, the module, block or subroutine
declaration of the same name, an io_decl); patched, all 908 LV and NONE
reads equal golden's (and the 6 exceptions stay as pristine wrote them,
equal to golden).

The Surelog change: `UhdmWriter::lateBinding` (v1.94 UhdmWriter.cpp:3449,
3612-3628, 3833; commit bc4bb7bf9d, "Fix sv-tests false errors") now sets
`foreachLoopVar` when the parent walk meets a foreach that lists the name as
a `ref_var` or `ref_obj`, stops the walk there and skips the module search
and the implicit-net mint (`if (ref->Actual_group() || foreachLoopVar)
continue;`). v1.92 skipped that entry and walked on, to a declaration of the
same name or to the mint. The binding to the resolved variable is done
later (the comment: "the elaborator binds it later"); golden shows it bound
to the listed object.

## Laws

### § foreachLoopVarReadBindsListed588 (ExprEmit; R11U588_LVLISTED_OFF)

A read of a foreach loop variable (slang `Iterator`) in the definition
listing of a module, an interface or a program (ExprEmit's
`implicitNetModule`, `elabProgProc443()` or `elabIfaceProc443()`) binds the
object the declaring foreach lists in `vpiLoopVars`; nothing when that
object is the unresolved `ref_var` / `ref_obj` placeholder. No implicit net
is minted, and no declaration of the same name is reached. StmtEmit's
foreach registers the listed object of each named loop variable while its
body is emitted (`foreachListedLoopVar588()` in LawState.h, whichever
`declLoopVar` arm wrote it, re-listed enclosing objects included), and
restores the enclosing registration when the foreach closes.

A second site (ModuleEmit, the same switch) covers a subroutine of an
instantiated interface, whose unbound reads are bound after the fact by
§ ifcTaskFixupWalksWait456's walk: there, when the innermost foreach that
lists the name lists the placeholder, the read stays unbound instead of
reaching § loopVarShadowedByTfDecl456v's task local or formal (pair
C/c14b_ifc_task_nolocal vs C/c14_ifc_task_local; C/c15_ifc_task_formal;
v11u456 VS/vs01-vs05, VW/vw01, vw05).

In those listings it takes over, for the iterator, these older laws:
the mint arm of ExprEmit's Iterator branch with § implicitNetOnePerName405
(the shared wire per name; pair S/s00_base vs S/s05_two_loops, golden binds
each loop's own int_var), § loopVarReadBindsModuleDecl439 (pair
S/s00_base vs S/s01_mod_var: golden v1.94 leaves the read unbound where
v1.92 bound `logic_net work@top.i`), § ifaceLoopVarReadBindsDecl445
(S/s10_ifc_var, r11u445 SI cases) and § elabProgLoopVarReadBinds443's
shadow abstention (S/s11_prog_var, r11u443 PF/pf32), and in interface
subroutines § loopVarShadowedByTfDecl456v (C/c14, c15). They are not edited;
with the switch set, they write what they wrote.

Abstention: a loop variable named like a PORT of the enclosing module
whose foreach lists a resolved variable (`loopVarNamesPort588`). Golden
lists the placeholder over the port's typespec there and leaves the read
unbound; our listing writes the resolved variable (the port's internal net
has no typespec in the definition object when the foreach is written, so
`declLoopVar`'s shadow arm finds nothing), and binding it would add an
actual golden lacks. The read keeps the earlier arms (pristine's bytes).
An interface port is already listed as the placeholder (S/s17_ifc_port),
and there the law fires.

Clauses and their golden evidence (every pair differs in the one property;
`diff` the two dut.sv):

| clause | evidence |
|---|---|
| binds the listed object when it is a resolved variable | (B) S/s00_base vs S/s01_mod_var (`int i;` in the module: int_var bound vs ref_var, read unbound); S/s02b_block_nolocal vs S/s02_block_local (`int i;` in the begin); S/s09b_task_formal_other vs S/s09_task_formal (the formal named `x` vs `i`); S/s12b_pkg_wild_import_other vs S/s12_pkg_wild_import (the imported package variable named `x` vs `i`); S/s17b_ifc_port_other vs S/s17_ifc_port |
| nothing when it is the placeholder | the same pairs, the other side; K/k05_cg_array (covergroup array: ref_var listed) |
| no implicit net | every cell: no golden net sits at a loop variable's read (the nets named `i` golden lists in S/s01, s04, s08, s10-s13, s15-s19 are the declarations, located there, and ours writes them alike) |
| the innermost declaring foreach | S/s06_nested_outer_read (inner reads the outer `i` and its own `j`), S/s07_nested_same_name (inner `foreach (b[i])` re-lists the outer object; golden binds it) |
| definition listing of a module, interface or program | modules C/c01-c04, c12; interfaces C/c05, c08, c14, c15, S/s10, s17; programs C/c07, S/s11. (A) Uninstantiated interfaces and programs (C/c06, c13) and package subroutines: golden reads the same way and the older arms (the uninstantiated-holder flags, § foreachLoopVarObjs9) already write it, pristine EQUAL and unchanged. Class methods are outside the rule: golden leaves the read unbound over a resolved int_var (v11u417 VC/vc36, v11u432 VO/vo02) and the law does not fire there (classMethodNoBind's arm precedes it; C/c09 unchanged). C/c10_pkg_func is a residue of another difference (below) |
| port abstention | (A) S/s04b_port_other vs S/s04_port; residues S/s04_port, s18_nonansi_port, s19_port_logic |

Coverage on the grid: 61 loop-variable reads in law cells (r05's hier_path
base and r06's shadowing local excluded); golden LV 39, reproduced 39;
golden NONE 22, reproduced 19 (the 3 port abstentions). On the 1132 foreach
probe cases: 904 of 904 LV / NONE reads in module, interface and program
listings (the 4 class / hier_path exceptions excluded) equal golden's
(above).

## Grid (tests/probe/r11u588repro/cases, residues under cases/ here)

Axes: the holder and the process kind (C), the iterated array's type, which
decides the listed object's kind (K), a declaration of the loop variable's
name in an enclosing scope (S), the read's position and the statement it
sits in (R). `grid.sh <out> <pristine> <patched>` reruns it; `lvread.py`
prints the reads; `dumpdiff.py` writes golden/ours dump diffs of probe
cases from a `check_probe.py` work directory.

| cell | golden read (listed object) | pristine -> patched |
|---|---|---|
| C/c01_mod_initial | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| C/c02_mod_always | i@4:38 LV (int_var) | NOT_EQUAL -> EQUAL |
| C/c03_mod_task | i@4:36 LV (int_var) | NOT_EQUAL -> EQUAL |
| C/c04_mod_func | i@3:51 LV (int_var) | NOT_EQUAL -> EQUAL |
| C/c05_ifc_inst | i@4:34 LV (int_var) | EQUAL -> EQUAL |
| C/c06_ifc_uninst | i@4:34 NONE (ref_var) | EQUAL -> EQUAL |
| C/c07_prog_inst | i@4:34 LV (array_var) | EQUAL -> EQUAL |
| C/c08_ifc_task | i@4:36 LV (int_var) | EQUAL -> EQUAL |
| C/c09_mod_class_method | (no loop-variable read in a listing lvread walks) | EQUAL -> EQUAL |
| C/c10_pkg_func | (no loop-variable read in a listing lvread walks) | NOT_EQUAL -> NOT_EQUAL |
| C/c11_mod_func_class_pair | i@3:63 LV (array_var) | NOT_EQUAL -> EQUAL |
| C/c12_child_inst | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| C/c13_prog_uninst | i@4:34 NONE (ref_var) | EQUAL -> EQUAL |
| C/c14b_ifc_task_nolocal | i@4:43 LV (int_var) | EQUAL -> EQUAL |
| C/c14_ifc_task_local | i@4:43 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| C/c15_ifc_task_formal | i@4:47 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| K/k01_int | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k02_logic_elem | i@4:34 LV (logic_var) | NOT_EQUAL -> EQUAL |
| K/k03_assoc_string | i@4:30 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k04_2d | i@4:37 LV (int_var), j@4:41 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k05_cg_array | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| K/k06_queue | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k07_dyn | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k08_assoc_int | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| K/k09_packed_dim | i@4:34 LV (logic_var) | NOT_EQUAL -> EQUAL |
| K/k10_string_var | i@4:34 LV (string_var) | NOT_EQUAL -> EQUAL |
| R/r01_index | i@4:30 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r02_if_cond | i@4:30 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r03_while | i@4:37 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r04_call_arg | i@5:36 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r05_struct_member | r@5:32 NONE (int_var) | EQUAL -> EQUAL |
| R/r06_inner_local | i@4:39 OTHER (int_var), i@4:54 OTHER (int_var) | EQUAL -> EQUAL |
| R/r07_case_item | i@4:32 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r08_display | i@3:42 LV (int_var) | NOT_EQUAL -> EQUAL |
| R/r09_cont_lhs_sel | i@3:30 LV (logic_var), i@3:33 LV (logic_var) | NOT_EQUAL -> EQUAL |
| S/s00_base | i@5:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s01_mod_var | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s02b_block_nolocal | i@4:47 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s02_block_local | i@4:47 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s03_mod_param | i@5:34 NONE (ref_var) | EQUAL -> EQUAL |
| S/s04b_port_other | i@4:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s04_port | i@4:34 NONE (ref_var) | NOT_EQUAL -> NOT_EQUAL |
| S/s05_two_loops | i@4:40 LV (int_var), i@4:68 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s06_nested_outer_read | i@4:54 LV (int_var), j@4:58 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s07_nested_same_name | i@5:49 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s08_mod_net | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s09b_task_formal_other | i@4:47 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s09_task_formal | i@4:47 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s10_ifc_var | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s11_prog_var | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s12b_pkg_wild_import_other | i@6:34 LV (int_var) | NOT_EQUAL -> EQUAL |
| S/s12_pkg_wild_import | i@6:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s13_pkg_explicit_import | i@6:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s14_gen_block_var | i@6:36 NONE (ref_var), i@6:36 NONE (ref_var) | NOT_EQUAL -> NOT_EQUAL |
| S/s15_mod_var_after | i@4:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s16_unit_var | i@5:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s17b_ifc_port_other | i@4:34 LV (int_var) | EQUAL -> EQUAL |
| S/s17_ifc_port | i@4:34 NONE (ref_var) | NOT_EQUAL -> EQUAL |
| S/s18_nonansi_port | i@5:34 NONE (ref_var) | NOT_EQUAL -> NOT_EQUAL |
| S/s19_port_logic | i@4:34 NONE (ref_var) | NOT_EQUAL -> NOT_EQUAL |

## Movers

Prediction (before the gate, from the foreach probe scan and the brief's
lists): the 251 foreach target probe cases leave their v1.94 status, 240 to
EQUAL and 11 back to the STRICT_NOTEQUAL they read on v1.92; the 5 cluster-B
targets stay; every other probe case containing `foreach` whose definition
listing misread a loop variable converts (the r11u439 LM/LS, r11u445 SM/SI/
SP/SG, r11u443 PF/IF, v11u439 VL, v11u445 VB/VI/VN/VS, v11u456 VS/VW
families: 124 more); suite rows: the twelve foreach tests of rows588, less
the ones whose older difference returns (foreach_comb and
foreach_typeparam_packed_array_elems were not equal on v1.92 either);
sv-tests: foreach rows of chapter 12 and the process-class rows of chapter
9 (`foreach` loops in a module, pass 405's wire-per-name source).

Observed, full gate on the frozen binary (all five stages; work directory
named in the final report):

| stage | regressions | movers |
|---|---|---|
| probe | 0 | 364 CONVERSION (240 targets, 124 others, all `foreach`), 12 CHANGE NOT_EQUAL -> STRICT_NOTEQUAL (11 targets and r11u443 PV/pv06: each the STRICT_NOTEQUAL detail it had on v1.92), 55 new cases of this pass (EQUAL) |
| surelog | 0 | 10 CONVERSION: ForeachArray, ForeachRealIndex, ForeachSquare, LoopVar, SynthForeach (both modes); 2 CHANGE: ForeachNettypeNone CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:type(1) |
| uhdm2rtlil | 0 | 14 CONVERSION: foreach_index_signed_shift, foreach_member_update_range, foreach_nettype_none, foreach_struct_member_array, lrm_foreach_2d, yosys_issue_5878_foreach_always_ff_multidim, yosys_issue_5878_nd_unpacked_port_read (both modes) |
| downstream | 0 | none |
| sv-tests | 0 | 7 CONVERSION DIFFERENT -> EQUAL: chapter-12/12.7.3--foreach-synth, 12.7.3--foreach, chapter-6/6.6.7--nettype_resolution_fn, chapter-9/9.7--process_cls_await, _kill, _self, _suspend_resume |

Not predicted by name: ForeachRealIndex, foreach_member_update_range and
foreach_struct_member_array (not in rows588; foreach tests whose head the
census put elsewhere) and chapter-6 nettype_resolution_fn; each holds a
foreach loop-variable read in a module process. The gate exited 1 only
because tests/LAWS.md was regenerated before this README's last edit (the
index lists the laws a README mentions); regenerated, `law_index.py
--check` passes. The master regenerates it at landing.


## Residues

Target probe cases not converted (16), by their first difference after
the law:

- 11 STRICT_NOTEQUAL, each with the detail it had on v1.92 (older passes'
  residues): `fullname` 5 (r11u540 FE/a10_unpacked_struct_member; v11u540
  F/r07_unpacked_logic, r09_unpacked_int, r11_elem_select_path,
  r15_unpacked_vec); `type` 5 (v11u187 F/f11, v11u417 VT/vt08, v11u497
  k37_foreach, v11u539 A/f11_foreach_local, v11u587 VF/f22_task_tp);
  `line` 1 (v11u587 VF/f21_local_shadow).
- 5 NOT_EQUAL, cluster B (below): r11u481 RN/rn24, rn30; v11u481 VA/va12,
  va41, va58; first difference unchanged (`logic_net work@top.g` minted by
  ours, golden binds the block local's ref_var).

Suite rows of rows588 still open: foreach_comb (uhdm-cmp stops at the
range operation `N-1` of a declaration, operand `ref_obj N`, 7:17: an older
difference, the row was CMP_NOTEQUAL on v1.92 too);
foreach_typeparam_packed_array_elems (module_inst `vpiVariables`
packed_array_var d1 34:26, older, CMP_NOTEQUAL on v1.92); ForeachNettypeNone
(NEW test, now STRICT_NOTEQUAL differ:type(1)).

Grid residues (cases/ here; each byte-identical to the pristine binary's
output):

- S/s04_port, s18_nonansi_port, s19_port_logic: the listing. A loop
  variable named like a module port is listed by golden as the ref_var over
  the port's typespec (int_typespec 1:18 for `input int i`); ours lists the
  int_var over the element type. `declLoopVar`'s shadow arm finds the
  port's internal net in netMap but that definition `logic_net` has no
  typespec, and the module's `Ports()` are not attached yet when the
  process is emitted (measured: `Ports()` null at that point). Next step:
  reach the port's typespec through the TsCache the port writer fills
  (`sharedTypespec` on the internal symbol), then drop the abstention.
- S/s14_gen_block_var: a generate-block local named like the loop
  variable; golden lists the ref_var over an `unsupported_typespec (i)` and
  the iterated reference over `unsupported_typespec (arr)`, ours the
  resolved objects; the read is unbound on both sides. Generate scopes are
  pass 590's ground.
- C/c10_pkg_func: a package function's foreach over a package array; in the
  ELABORATED package listing golden types the loop variable as the array
  (`array_var p::f::i` over an array_typespec), ours `int_var`. Not a read;
  the law does not fire in packages.


## Cluster B (not taken): a block local reached through a loop or an if

Five target cases (r11u481 RN/rn24, rn30; v11u481 VA/va12, va41, va58),
§ vifTdRefVarLocalImplicitNet481's ground: a statement-block local that is
a `ref_var` (a virtual-interface typedef local) read in the condition of a
`while`, a `do ... while`, or an `if` nested in an `if` / `while`. v1.94
binds the read to the local's `ref_var`; v1.92 (and ours) minted the
implicit net. Surelog commit 9d6a2c15d6 ("Set loop/if parents early") gives
if / if-else / while / do-while / forever / repeat their parent before the
body compiles, so the compile-time `bindVariable` walk from a condition now
reaches the declaring begin through them. Golden grid (residue/B, Surelog
v1.94 only; `logic_net work@top.g` minted or not):

| cell | statement | golden |
|---|---|---|
| b01 | `if (g == null)` | bound |
| b02 | `while (g == null)` | bound |
| b03 | `if (x) if (g == null)` | bound |
| b04 | `if (x) x = (g == null);` | minted |
| b05 | `x = (g == null);` | minted |
| b06 | `repeat (2) if (g == null)` | bound |
| b07 | `forever if (g == null)` | bound |
| b08 | `for (...) if (g == null)` | minted |
| b09 | `case (x) 1: if (g == null)` | minted |
| b10 | `do n++; while (g == null && n < 3);` | bound |
| b11 | `while (n < 2) x = (g == null);` | minted |

So the condition window of § refVarLocalWindowBinds5 / § 57 now passes
through if / while / do / forever / repeat (not `for` or `case`), and a
while / do-while condition joins the if condition. The window is shared
with the class-method binding of law 28 (the Surelog commit names 12 UVM
goldens that lose 3 nets each), so it is a law of its own; this pass does
not start it.
