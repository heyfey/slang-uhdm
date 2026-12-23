# v11u494 — verifier of pass 494 (§ subroutineLifetimeLocal494)

Base 0d377880d (matrix bump to Surelog v1.88 / UHDM v1.88). Implementer patch: 55 files
(src/EmitHelpers.h, src/StmtEmit.cpp, src/TaskFuncEmit.cpp, tests/LAWS.md, 20 gate cases,
the pass README and 10 residue cases). It applies clean on the base.

## Verdict: ACCEPT-WITH-FIX

- Every implementer number reproduced row for row with an independent build (below).
- Attack grid: 48 new cases, 441 flag cells, **0 pristine-right -> patched-wrong**.
- One verifier fix, for a cell that is wrong on BOTH binaries but inside the law's own claim
  ("a written automatic wins; the flag goes on the element"): an ARRAY subroutine-body local
  written `automatic` (any subroutine lifetime) got 0 on its element. `§ r10fsv3` marks only
  the scalar fallback variable, so the queue, dynamic, associative and fixed-array factories
  never saw the written keyword. Surelog sets `automatic_status` from the keyword
  (CompileStmt.cpp:1152-1155) and writes it on compileVariable's result, the element
  (:1212). Fix: SITE 2 of the law also marks the element of an array local written
  `automatic`, under `lawFixOn(494, "R11V494_WRITTENAUTOARR_OFF")` (src/TaskFuncEmit.cpp,
  the subroutine-body loop). Cases: VB/vb04_static_arrays (now EQUAL) and
  VD/vd08_written_auto_arrays (flags all right; NOT_EQUAL on the R1 face).
- Two implementer residue cases are EQUAL on the gate harness (check_probe: cmp + strict):
  FA/fa14_class_method and FB/fb06_iface_prog_gen. Their dump differs only in the order of
  `weaklyReferenced` objects. The verifier moved them to tests/probe/r11u494repro/cases with
  LAW files and marked the two rows in the implementer's README.

## Binaries

| Binary | What it is |
|---|---|
| pristine | build188/slang-uhdm of the main checkout (base 0d377880d) |
| law | /tmp/wt_v11u494 build of the implementer patch only (frozen copy) |
| verified | the same tree plus the verifier fix (frozen copy) |

## Reproduction (law binary, then verified binary)

| Measurement | Implementer | Law binary | Verified binary |
|---|---|---|---|
| probe cluster, 1383 cases (implementer's rows, all NOT_EQUAL in the control) | EQUAL 886, STRICT_NOTEQUAL 104, NOT_EQUAL 393 | same, 1383 of 1383 rows identical | same, 1383 of 1383 rows identical |
| back to the v1.87 status | 983 | 982 identical + 1 STRICT_NOTEQUAL->EQUAL | same |
| v1.87 EQUAL -> STRICT_NOTEQUAL | 7 | 7: g23 type (R1 constant/ref_typespec); t07, tm10, tb04, vt01, vt13, vd01 col (local span) | same |
| boundary sample, 300 probe cases (seed 494, outside the cluster) | 300 of 300 = control | 300 of 300 = control | 300 of 300 = control |
| surelog corpus, 20 tests x 2 modes | 24 CMP_EQUAL+strict, 16 CMP_NOTEQUAL | 40 of 40 rows identical | (in the whole-corpus row below) |
| uhdm2rtlil corpus, 28 tests x 2 modes | 40 CMP_EQUAL+strict, 16 CMP_NOTEQUAL | 56 of 56 rows identical | (in the whole-corpus row below) |

## Wider boundary (verified binary, against the control sweep /tmp/bump188)

The implementer measured only the head-cluster rows of the corpora. The verifier ran the
whole surelog and uhdm2rtlil stages (the four fenced tests excluded by filter), the whole
sv-tests stage, and every probe case outside the cluster whose sources contain a function,
task or `automatic`.

| Stage | Rows | Same as control | Moved |
|---|---|---|---|
| surelog, both modes | 1758 | 1724 | 26 CMP_NOTEQUAL -> CMP_EQUAL+strict (the 24 above + FuncLocalLifetime x2, a v1.88 test that is new against the v1.87 baseline); 8 -> TIMEOUT under load, re-run below |
| surelog, the 6 tests (12 rows) that timed out, re-run with --timeout 1200 --jobs 1 | 12 | 12 | 0 |
| uhdm2rtlil, both modes | 3066 | 2966 | 92 CMP_NOTEQUAL -> CMP_EQUAL+strict (40 back to the v1.87 status, 52 rows new in uhdm2rtlil v0.71); 8 CMP_NOTEQUAL -> STRICT_NOTEQUAL (func_longint_lcg_eval line, func_nonansi_local_partsel_write col (tf-item span, R2), func_pow_64bit_eval line, iface_member_named_pattern_width endcol; x2 modes) |
| sv-tests, the 159 tests whose own file has a function or task and no UVM, plus 4 UVM-named chapter tests (the whole stage rebuilds goldens, about 5 h; it was cut to this subset) | 159 | 153 | 6 DIFFERENT -> EQUAL (13.3.1 task-automatic, 13.4.2 function-automatic, 9.7 process_cls_await / kill / self / suspend_resume) |
| probe, every case outside the cluster whose sources contain `function`, `task` or `automatic` | 8710 (7391 EQUAL, 550 STRICT_NOTEQUAL, 769 NOT_EQUAL in the control) | 8710 | 0 |

No row left a status the control had (0 regressions).

## Switch-off identity

78 cases (the implementer's 20 gate + 10 residue cases, the verifier's 48), output files
removed before each run and every binary run from a work directory of the same path length
(the database records the working directory, and `-o` does not truncate an existing file):

| Run | Compared with | Byte-different |
|---|---|---|
| law binary, R11U494_OFF=1 | pristine | 0 of 70 |
| law binary, R11U494_SUBLIFE_OFF=1 | pristine | 0 of 70 |
| verified binary, R11U494_OFF=1 | pristine | 0 of 78 |
| verified binary, R11V494_OFF=1 | law binary | 0 of 78 |
| verified binary, R11V494_WRITTENAUTOARR_OFF=1 | law binary | 0 of 78 |

(R11U494_SUBLIFE_OFF alone leaves the verifier fix on, by design: it is the law switch, the
fix has its own.)

## Attack grid

Cells = locals visible in uhdm-dump with the same (kind, name, line:col) on all three sides;
a cell is R when its vpiAutomatic multiset equals golden's. W->R = the law works; R->R = not
changed; W->W = residue; R->W = a break. Class-method bodies are not printed by uhdm-dump;
for them the cmp verdict is the check (va04, va05, va16, va24, va26, vb06: EQUAL).
"Head" is the first uhdm-cmp difference left on the verified binary; `-` is a golden-only
`ref_typespec` (on a constant or on a task-call ref_obj argument), the v1.88 R1 face.

| Case | Axis | Pristine | Verified | W->R | R->R | W->W | R->W | Head left |
|---|---|---|---|---|---|---|---|---|
| VA/va01_if_nested_begin | begin in begin; begin inside an if inside begins | NOT_EQUAL | EQUAL | 2 | 5 | 0 | 0 |  |
| VA/va02_for_in_begin | named begin, for loop body begin and nested begin | NOT_EQUAL | NOT_EQUAL | 2 | 6 | 0 | 0 | - |
| VA/va03_fork_variants | join_any, named join_none with fork-item decl, fork in fork | NOT_EQUAL | EQUAL | 4 | 3 | 0 | 0 |  |
| VA/va04_class_pkg_methods | package class: automatic function/task with begin/fork, static function automatic, plain method | NOT_EQUAL | EQUAL | 4 | 8 | 0 | 0 |  |
| VA/va05_param_class | parameterized class, two specializations | NOT_EQUAL | EQUAL | 2 | 6 | 0 | 0 |  |
| VA/va06_static_func_auto_local | function static with written automatic body/begin locals; written static in begin | NOT_EQUAL | EQUAL | 1 | 9 | 0 | 0 |  |
| VA/va07_array_locals | struct/enum/class/2-D/assoc/queue array locals, body and begin | NOT_EQUAL | NOT_EQUAL | 9 | 13 | 0 | 0 | class_typespec:\|vpiName:ours-only |
| VA/va08_var_kinds | string real event chandle time byte shortint longint shortreal realtime union enum virtual-interface | NOT_EQUAL | NOT_EQUAL | 19 | 4 | 0 | 0 | logic_var:struct |
| VA/va09_assert_variants | assert else-block, assume, cover, nested begin in pass action, deferred assert | NOT_EQUAL | EQUAL | 4 | 3 | 0 | 0 |  |
| VA/va10_event_controls | @(posedge), @(e or f), @(e) fork, iff guard with nested begin | NOT_EQUAL | EQUAL | 4 | 3 | 0 | 0 |  |
| VA/va11_named_unnamed | end labels, labeled begin, nested named begin | NOT_EQUAL | EQUAL | 4 | 3 | 0 | 0 |  |
| VA/va12_dpi | DPI import function/task, exported automatic function | NOT_EQUAL | NOT_EQUAL | 1 | 5 | 1 | 0 | int_var:\|vpiAutomatic:golden-only |
| VA/va13_task_func_shapes | void function, struct return, task (), task static, plain task with written automatic | NOT_EQUAL | NOT_EQUAL | 3 | 7 | 0 | 0 | - |
| VA/va14_generate_funcs | functions in a for-generate and an if-generate | NOT_EQUAL | NOT_EQUAL | 5 | 9 | 0 | 0 | ref_obj:\|vpiName:golden-only |
| VA/va15_iface_prog | interface automatic task (2 instances), program automatic task with fork | NOT_EQUAL | NOT_EQUAL | 4 | 5 | 0 | 0 | program:\|vpiFullName:golden-only |
| VA/va16_class_ctor | constructor locals, automatic method returning a class handle | NOT_EQUAL | EQUAL | 1 | 10 | 0 | 0 |  |
| VA/va17_pkg_task_fork | package automatic task with fork and written static, package function named begin | NOT_EQUAL | NOT_EQUAL | 5 | 5 | 0 | 0 | - |
| VA/va18_const_var_kw | `var` keyword locals | NOT_EQUAL | NOT_EQUAL | 0 | 3 | 0 | 0 | - |
| VA/va19_ctrl_bodies | if/else, unique case, case inside, wait, repeat, while bodies (static) | EQUAL | EQUAL | 0 | 11 | 0 | 0 |  |
| VA/va20_tfitem_begin | paren-less function/task headers with a body begin | NOT_EQUAL | NOT_EQUAL | 2 | 5 | 0 | 0 | - |
| VA/va21_ev_fork_begin | @(e) fork with nested event control, bare @(e); then begin | NOT_EQUAL | EQUAL | 3 | 3 | 0 | 0 |  |
| VA/va22_shadow_names | same local name at three levels, automatic vs plain function | NOT_EQUAL | EQUAL | 2 | 7 | 0 | 0 |  |
| VA/va23_unpacked_struct | unpacked typedef struct and anonymous struct locals | NOT_EQUAL | NOT_EQUAL | 2 | 3 | 0 | 0 | - |
| VA/va24_class_in_module | class declared in a module: @(x) begin local, `this` handle local | NOT_EQUAL | EQUAL | 3 | 5 | 0 | 0 |  |
| VA/va25_module_automatic_hdr | module automatic with a plain and an automatic function | NOT_EQUAL | EQUAL | 1 | 6 | 0 | 0 |  |
| VA/va26_extern_method | extern prototypes, out-of-body automatic definitions | NOT_EQUAL | EQUAL | 2 | 6 | 0 | 0 |  |
| VA/va27_multidecl_begin | multi-declarator locals with array declarators, body and begin | NOT_EQUAL | EQUAL | 6 | 5 | 0 | 0 |  |
| VB/vb01_module_procs | module initial fork, always_comb, always, final locals (no subroutine) | EQUAL | EQUAL | 0 | 9 | 0 | 0 |  |
| VB/vb02_virtual_methods | virtual/pure/protected/local automatic methods | NOT_EQUAL | NOT_EQUAL | 0 | 5 | 0 | 0 | class_defn:\|vpiVisibility:ours-only |
| VB/vb03_assert_if_inside | if and begin in an assert action, assert in begin, assert as a for body | NOT_EQUAL | EQUAL | 2 | 6 | 0 | 0 |  |
| VB/vb04_static_arrays | written static/automatic array locals in automatic and static package functions | NOT_EQUAL | EQUAL | 4 | 16 | 0 | 0 |  |
| VB/vb05_body_only_begin | function whose only statement is a begin; empty fork + named begin | NOT_EQUAL | NOT_EQUAL | 3 | 5 | 0 | 0 | - |
| VB/vb06_class_struct_enum_arrays | class method: class/enum/struct arrays and queues, body and begin | NOT_EQUAL | EQUAL | 7 | 12 | 0 | 0 |  |
| VB/vb07_task_static_body_begin | plain task: begin and fork locals, written automatic in begin | EQUAL | EQUAL | 0 | 7 | 0 | 0 |  |
| VC/vc01_randcase | randcase item begins (case_item parented, case_stmt not) | EQUAL | EQUAL | 0 | 5 | 0 | 0 |  |
| VC/vc02_deep_chain | named begin > @(e) > named fork > begin > named begin | NOT_EQUAL | EQUAL | 1 | 3 | 0 | 0 |  |
| VC/vc03_gen_iface_task | interface with automatic task instantiated in a generate loop | NOT_EQUAL | EQUAL | 2 | 5 | 0 | 0 |  |
| VC/vc04_class_static_task | static class task/function without lifetime | NOT_EQUAL | NOT_EQUAL | 0 | 8 | 0 | 0 | func_call:\|vpiArgument:golden-only |
| VC/vc05_program_automatic | program automatic header with plain and automatic subroutines | NOT_EQUAL | NOT_EQUAL | 2 | 5 | 0 | 0 | program:\|vpiFullName:golden-only |
| VC/vc06_auto_kw_in_if | written automatic / static / none inside an if body | EQUAL | EQUAL | 0 | 6 | 0 | 0 |  |
| VD/vd01_fork_in_loop | fork join_none inside a for loop, fork-item decls | NOT_EQUAL | EQUAL | 1 | 6 | 0 | 0 |  |
| VD/vd02_init_const | initialised and const locals, body and begin | NOT_EQUAL | NOT_EQUAL | 5 | 3 | 0 | 0 | int_var:\|vpiConstantVariable:golden-only |
| VD/vd03_star_event | @* begin, nested @(x), #1 @(x) begin | NOT_EQUAL | EQUAL | 2 | 4 | 0 | 0 |  |
| VD/vd04_tfitem_auto_kw | paren-less static/plain functions with written automatic/static and array locals | NOT_EQUAL | NOT_EQUAL | 0 | 6 | 0 | 0 | array_var:\|vpiArrayType:golden-only |
| VD/vd05_two_funcs_same_local | package automatic/plain function and task with the same local name, imported | NOT_EQUAL | NOT_EQUAL | 2 | 6 | 0 | 0 | - |
| VD/vd06_iface_gen_func | parameterized interface, function in an if-generate, called hierarchically | NOT_EQUAL | EQUAL | 2 | 4 | 0 | 0 |  |
| VD/vd07_packed_arrays_locals | packed 2-D, typedef'd packed, array of typedef, assoc of bit vector | NOT_EQUAL | NOT_EQUAL | 6 | 6 | 0 | 0 | logic_typespec:\|vpiName:golden-only |
| VD/vd08_written_auto_arrays | written automatic fixed/queue/dynamic arrays in automatic, plain function and plain task | NOT_EQUAL | NOT_EQUAL | 6 | 15 | 0 | 0 | - |

Totals over the 48 cases: W->R 140, R->R 300, W->W 1, R->W 0 (law binary before the fix:
W->R 133, R->R 285, W->W 2 over the 47 cases it ran).

## Residues, ranked

1. R1, golden-only `ref_typespec` on a constant or a task-call argument (v1.88): va02, va13,
   va17, va20, vb05, vd05, vd08; the implementer's fa04, fa07, fa08, fa19. Flags agree.
2. Exported DPI function (va12): `export "DPI-C" function ef;` + `function automatic int ef`.
   Golden marks the task_func vpiAutomatic:1 and its local 1; ours writes no flag on the
   task_func (TaskFuncEmit.cpp, the `dpiExport` branch skips the own-lifetime read), so the
   law reads 0 and the local stays 0. W->W, a task_func face, not the local rule.
3. Kind faces on locals, flags agree: realtime (golden logic_var, ours real_var; va08),
   anonymous struct local (golden logic_var; va23), `var int` local (golden makes a net; va18).
4. tf-item production (pass 139's rule, unchanged by this law): golden puts vpiAutomatic on
   the array_var and 0 on the element, and spans the local at its name (vd04; R2 of the
   implementer).
5. Other heads with no flag difference: program instance variables missing (va15, vc05),
   class_defn visibility / misnamed qualified methods (vb02), class static method call
   argument (vc04), class_typespec / logic_typespec names (va07, vd07), generate ref_obj name
   (va14), vpiConstantVariable on `const` locals (vd02).

## Files

- cases/: the verifier's cases that are NOT_EQUAL on the verified binary (the 28 EQUAL ones
  are in tests/probe/v11u494repro/cases with LAW files).
- v494run.sh (golden once, pristine and patched, cmp, strict, flag diff; env SURELOG,
  UHDM_CMP, UHDM_DUMP, PRI, PAT, SC), autoflags.py (per-variable flags of two dumps),
  v494cells.py (the cell tally), v494head.py (first cmp difference).
- No independent re-verification of the verifier fix ran; the full tests/sweep.sh gate was
  not run (memory limit); the stage runs above stand in for it.
