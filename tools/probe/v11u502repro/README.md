# v11u502 — verification of r11u502 (§ tfItemLocalDeclaredAsData502, § tfItemLocalInitPrepends502)

Base b9b80e80e (v1.88 matrix, passes 494 to 501). Implementer patch /tmp/r11u502.patch (66 files) applied
clean. Binaries built in this worktree: pristine (base), patched (r11u502), fixed (r11u502 + the fix below).
Control /tmp/int503 = base + pass 503; every difference between it and the pristine binary below is
pass 503's (16 probe cases among the function/task set; none among the sv-tests, Surelog and uhdm2rtlil
rows below).

## Verdict: ACCEPT-WITH-FIX

Every headline number reproduced. No pristine-right -> patched-wrong cell on any grid or stage. One gap
fixed: § tfItemLocalInitPrepends502 abstained when the one body statement is a slang Block that is not an
unnamed begin, and dropped the initialisers.

## Fix (src/StmtEmit.cpp, `fixOn(502, "R11V502_WRAPBLOCK_OFF")`)

prependTfLocalInits (third_party/Surelog/src/DesignCompile/CompileStmt.cpp:1849-1882) prepends into the
body only when `tf->Stmt()->UhdmType() == uhdmbegin`. Any other single statement gets wrapped in a new
begin that carries its span (:1859-1869). slang holds a labelled begin, a fork, and a `for (int i ...)` or
`foreach` inside its implicit block as a `Block` statement. The emitted object is then named_begin,
fork_stmt, for_stmt or foreach_stmt, not begin. The patch returned that object without the assignments.
The fix wraps it like Surelog does: a new begin with the statement's span, the assignments first, then the
statement, re-parented to the begin. Cells vi10 (for), vi11 (fork), vi12 (labelled begin) and vi13 (foreach)
moved from NOT_EQUAL to EQUAL. The fix moves no row in any stage: on the 144 probe movers the patched
binary reads the same as the fixed one, and uhdm2rtlil shows 0 rows different from the implementer.

## Reproduction (fixed binary; the patched binary agrees except for the four fix cells)

| measure | claimed | measured |
|---|---|---|
| implementer grid TA/TI, 33 cells | 22 EQUAL, 7 STRICT type, 4 NOT_EQUAL residues; controls ta09, ta26 EQUAL | identical, cell for cell |
| probe, every gate case whose dut.sv holds `function` or `task` (10261, fence-filtered), pristine -> fixed | (implementer measured 474) 133 toward, 0 away | 144 toward (76 STRICT->EQUAL, 62 NOT_EQUAL->EQUAL, 6 NOT_EQUAL->STRICT), **0 away**, 1 side move (v11u253 vd02 STRICT col -> STRICT fullname, as claimed); 136 of the 144 back at their v1.87 baseline EQUAL |
| sv-tests, 31 rows (26 drawn from the 142 claimed movers, 4 from the claimed still-DIFFERENT, p168) | 142 DIFFERENT -> STRICT_NOTEQUAL, p168 -> EQUAL | 26 of 26 DIFFERENT -> STRICT_NOTEQUAL (value(9) 14, value(5) 7, value(11) 4, value(7) 1), 4 of 4 stay DIFFERENT, p168 DIFFERENT -> EQUAL; strict column identical to the implementer's for all 31 |
| Surelog suite, 20 tests x 2 modes (BuildUVMPkg, TaskDecls, Scoreboard, SimpleUVM, MiniAmiq, SeqDriver + 14 random; fence-filtered) | BuildUVMPkg d/t -> STRICT value(5), TaskDecls d/t -> CMP_EQUAL | the same; every other row unchanged. Heads: Scoreboard d and SimpleUVM d go from `array_var ...m_set_cl_verb::values` (uvm 3380:17) to `ref_typespec` under `constant` 450:14. MiniAmiq and SeqDriver keep that 450:14 head on both binaries. Scoreboard t stays SLANG_REJECT |
| uhdm2rtlil, full corpus (1533 tests x 2 modes, fence-filtered) | 34 rows -> CMP_EQUAL, 6 side moves | 34 rows -> CMP_EQUAL (32 STRICT col, 2 func_nonansi_local_init CMP_NOTEQUAL), 6 side moves (function_loop, many_functions, function_signed_implicit_port d/t; 4 col -> fullname, 2 fewer col), 0 away; pristine reads as /tmp/int503 on all 40 rows; 0 rows differ from the implementer's csv |

## Switch-off identity (uhdm-dump md5, each case in a fixed work directory, the old database deleted first)

| set | R11U502_OFF=1 vs pristine | the three R11U502_* switches together vs pristine | R11V502_OFF=1 and R11V502_WRAPBLOCK_OFF=1 vs patched |
|---|---|---|---|
| 84 grid cells (implementer TA/TI 33 + attack 51) | 0 of 84 differ | 0 of 84 | 0 of 84 |
| 20 random probe movers | 0 of 20 | 0 of 20 | n/a |
| 2 UVM rows (16.17--expect-uvm, 16.12--property-interface-uvm) | 0 of 2 | 0 of 2 | n/a |

Each switch alone changes its own part: on the 84 cells the fixed binary differs from TFDECL_OFF on 50,
from TFNAMESPAN_OFF on 55 and from TFINIT_OFF on 45. None of the three alone gives back the pristine
bytes (81, 78 and 81 of 84 still differ from pristine), as expected when the other laws stay on.

## Attack grid (51 cells; pristine -> fixed)

Axes: tasks vs functions vs class methods (in-body, extern, static) vs DPI. Port list vs no port list vs
body ports interleaved with locals. Locals of every kind: scalar, packed, multi-packed, fixed, 2-D, queue,
dynamic, assoc by string/int, struct packed/unpacked, enum, class handle, string, real, event, const.
static/automatic on the subroutine and on the local. Initialisers that call a function, a DPI import,
read a formal or an earlier local; several in one declaration; beside initialised nested-block locals.
Bodies that are empty, or a single statement of each kind (return, if, case, for, while, foreach, fork,
labelled begin, delay, system task, void cast, assignment). A body that starts with a labelled block.
Scopes: package, interface, program, generate if/for, $unit, two instances, recursion. A task parameter
breaking the tf-item walk.

| result | cells |
|---|---|
| wrong -> right (44, in tests/probe/v11u502repro/cases with LAW files) | VA va01-va04 va06-va12; VI vi01-vi20 vi22-vi24 (vi10-vi13 by the fix); VS vs01-vs03 vs05 vs07-vs12. va01 and vs12 were STRICT and EQUAL on pristine |
| wrong -> wrong (7, in tools/probe/v11u502repro/cases) | see residues |
| right -> wrong | **0** |

## Residues (ranked by reach; each ANSI twin measured on the fixed binary)

1. vi25, vi26: task with a body port and a `parameter` (§ tfItemTaskParamBreaksTheWalk145v). Golden v1.88
   compiles the declarations after the break as block items: the variable is listed on the task and on
   the body begin, the hoisted assignment comes first, and the begin is anchored at that declaration. Ours
   does none of this. The prepend of the pre-break `pre = 1` matches golden. This belongs to § 145v's
   v1.88 face, not to pass 502.
2. vs04: generate-for function, init constant `4'd1`. Golden gives it a ref_typespec in l[0] but none in
   l[1]; ours gives one in both. The ANSI twin shows the same residue.
3. va05: `sc = 1` to a written-automatic int in a `function static`. We add a ref_typespec on the constant
   and golden does not. Pristine does the same; the ANSI twin shows the same residue.
4. va13: missing range under the logic_typespec of `logic [1:0][3:0] pu [0:2]` (the multi-packed element).
   The ANSI twin shows the same residue.
5. vi21: golden does not list a `const` local in vpiVariables, we do. The ANSI twin is NOT_EQUAL on the same var.
6. vs06: golden binds `k` in `fx[k]` of an out-of-class method to an implicit module net `work@top.k`
   (Surelog quirk), ours binds it to the local. The ANSI twin shows the same residue.
7. The implementer's residues ta12, ta19, ta23, ti02 and the 7 STRICT type cells reproduce unchanged.

## Audit

The patch touches src/StmtEmit.cpp, src/TaskFuncEmit.cpp, tests/LAWS.md, tests/probe/r11u502repro and
tools/probe/r11u502repro only. No results/*.csv, no stray files, no fenced name. Every Surelog-suite and
uhdm2rtlil row list was built from the baselines minus the fenced names by word boundary.
