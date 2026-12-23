# r11u513 — § classCallParamClone513: a class-scope call on Surelog's clone road binds a per-call copy of the method carrying the class's param_assigns (v1.88)

Base c90079028 (v1.88 matrix, passes 494 to 511 landed). No independent verifier has run on this pass yet.

## Cluster (pass 512 census, row C)

Nine sv-tests rows DIFFERENT at HEAD: testbenches/uvm_agent_active, uvm_agent_env, uvm_agent_passive,
uvm_driver_sequencer_env, uvm_monitor_env, uvm_scoreboard_env, uvm_scoreboard_monitor_agent_env,
uvm_scoreboard_monitor_env, generated/easyUVM/top. First difference (LHS golden): `func_call
(packet_in::create)` at the class token, linked to `function (work@sequence_in::body::create)` (a copy
of packet_in's own `create`, the `uvm_object_utils` one, uvm_object_defines.svh:504), where ours wrote
the v1.87 `ref_obj (packet_in::create)`: § classStaticCallBinds501 abstained on every class whose
binding Surelog clones.

## The rule (Surelog bc5730cbe4, v1.88)

- third_party/Surelog/src/DesignCompile/CompileExpression.cpp:6925-6956: the class_scope arm mints the
  func_call for ANY compilation-unit class (parameterized or not) and records the written `#(...)` of
  the FIRST segment (`Sibling(Class_type_name)`, :6933-6949): an ordered override in written order, a
  named one by its parameter name, each compiled with Reduce::Yes and a null parent.
- third_party/Surelog/src/DesignCompile/CompileDesign.cpp:287-345 `bindPendingClassMethodCalls`:
  - the method is the first of the ClassDefinition's OWN task_funcs with the final name (:298-305). The
    class_defn also lists the subroutines a file-level import copies in (UVM's
    `uvm_component::create` on every class after `import uvm_pkg::*`), which the bind never sees: a
    component class without its own `create` stays unlinked (`monitor::type_id::create`).
  - when the class's param_assign list is not empty (:313) — any value parameter, localparam, or a
    parameter a file-level import hands the class, imported first and, quirk, twice (pc17: K, J, K, J,
    W, L) — the call binds a `clone_tree` copy of that method made with ElaboratorContext(&s, false,
    true) (:315-317), parented at the call (:336), carrying one param_assign per class param_assign in
    the class's order (:320-334): Lhs the class's parameter object, Rhs the k-th WRITTEN ordered
    override (k counts the class's list, so pc17's `R#(3)` lands on the imported K), else the named
    override of that name, else the class's own Rhs object; the param_assign has no location.
  - a copy per CALL (pc06 two calls, pc07 two specializations: two copies each); a class whose
    parameters are all types has an empty list and links its own function (pc13).
  - a function is linked (:339-343); a task copy is made and left unreferenced (pc12: unlinked call).
  - the list is drained once after the class phase (:345, :455), so a call compiled at elaboration is
    never bound (§ classStaticCallBinds501's frontier, unchanged).
- The copy is taken at compile time: no stored full names (`*clone = *this` copies whatever is stored;
  the copy's objects read their names from the new parent chain, `work@top.f`, `work@sequence_in::
  body::create::tmp`), except a hier_path and its elements (pc23 `x.s`, `x`); and a uniquified typespec
  copy carries no vpiInstance (UhdmWriter stamps the design instance on the $unit typespec later; pc23
  `st_t`).
- A class-scope call written in a PART-SELECT's range (`x[K::f(3):0]`, directly or as an operand of the
  bound) is a func_call spanning the qualifier `K::` with no vpiFunction, for a plain class (pc29, pc34,
  pc36: a 501 residue) and a clone-road class (pc30, pc31) alike, in a continuous assignment, a process
  and a class method; a bit-select index (pc32), an indexed part-select base (pc33) and a plain operand
  (pc35) keep the class-token span and the link. The range is compiled the way 501's parameter-value
  calls are (`inParamAssign501`); this pass does not decode the Surelog arm beyond the grid.

## The laws (R11U513_OFF drops the pass)

| law | switch | site | rule |
|---|---|---|---|
| § classCallParamClone513 | R11U513_CLSCLONE_OFF | src/ExprEmit.cpp (the § classStaticCallBinds501 call arm: mint and record, written overrides through the specialization slang built for them), src/TypeEmit.cpp (syntax road), src/ExprEmit.cpp § classCallResultMemberRef413 (`C::mk().s`), src/UhdmExporter.cpp final287 (design-final copy and link), src/EmitHelpers.h `unitClassStaticCall501` (`clone513` out-parameter), src/law/LawState.h (`clsCallClones513`) | the clone road above. A call § 501 already links is recorded too (`via501`) and takes the copy when its class_defn carries param_assigns (a parameter package imported before an `include`d class file: easyUVM, pc24). The class_defn's param_assigns and own methods (VpiParent == class_defn) are read design-final, so the predicate is the emitted class, not a syntactic guess. |
| (same law, sub-switch) | R11U513_CLONENAME_OFF | src/UhdmExporter.cpp | the copy's owned objects drop stored full names (hier_path and its elements excepted) and a design vpiInstance on a uniquified typespec |
| § classCallPartSelBound513 | R11U513_PSELBOUND_OFF | src/EmitHelpers.h `inPartSelRange513`, both 501/513 branches of the ExprEmit call arm | part-select range: unlinked, span to the final `::` |

Abstains (call minted, no copy, no link; traced `unmodelled override`): an override the law cannot bind
to an expression (a TYPE override beside a value parameter; the syntax road's `#(...)`), when the class
needs a copy. With R11U513_OFF=1, or R11U513_CLSCLONE_OFF=1 plus R11U513_PSELBOUND_OFF=1, the final
binary writes the pristine bytes on all 36 grid cells (72 checks, 0 differ).

## Grid (golden v1.88; pristine c90079028 vs final)

Cases tests/probe/r11u513repro/cases/{PC,SC} (moved, LAW files) and tools/probe/r11u513repro/cases/PC
(residues and controls). SC/sc07, sc08, sc19, sc22, sc38 are pass 501's clone-road residues, moved here
from tools/probe/r11u501repro/cases/SC (one copy of each source).

| cases | shape | pristine | final |
|---|---|---|---|
| SC sc38, PC pc24 | file-level import of a parameter package, class in the same file / in an `include`d file | NOT_EQUAL | EQUAL |
| SC sc07, sc08, sc19; PC pc19 | `R#(16)::f`, `R#()::f`, `R#(.W(4))::f`, `R#(4, 7)::f` | NOT_EQUAL | EQUAL |
| SC sc22; PC pc06, pc07 | localparam class; two calls; two specializations (a copy per call) | NOT_EQUAL | EQUAL |
| PC pc09, pc10, pc11, pc16, pc18, pc20, pc22, pc23 | in a class method; locals and a loop; a nested call in the body; in a package function; continuous assignment; child instance; two classes and a call as an argument; `C::mk().s` | NOT_EQUAL | EQUAL |
| PC pc12 | static task (call unlinked) | NOT_EQUAL | EQUAL |
| PC pc13 | type-parameter-only class (no param_assigns: links its own function) | NOT_EQUAL | EQUAL |
| PC pc17 | import + own parameter + localparam (K, J, K, J, W, L; `R#(3)` lands on K) | NOT_EQUAL | EQUAL |
| PC pc08, pc25, pc26 | `C::type_id::create` with own `create`; `R#(4)::type_id::create`; class without its own `create` (unlinked) | NOT_EQUAL | STRICT_NOTEQUAL (the controls' face below) |
| PC pc21 | control: `C::type_id::create`, no parameters (§ 501 links, no copy) | EQUAL | EQUAL |
| PC pc29, pc30, pc31, pc34, pc36 | part-select range: plain / localparam class, cont assign / always_comb / initial / class method | NOT_EQUAL | EQUAL |
| PC pc32, pc33, pc35 | controls: bit-select index, indexed part-select, operand (linked) | EQUAL | EQUAL |
| PC pc27, pc28 (tools) | controls without the call: the reg_t `type_parameter T` depth face, and the location of a class typedef's type parameter | STRICT_NOTEQUAL | STRICT_NOTEQUAL |
| PC pc14 | `R#(2+3)::f`: golden's override is the reduced constant 5 at the first operand's span (5:18-5:19); converted by the verifier (tools/probe/v11u513repro, R11V513_OVREDUCE_OFF), moved to tests/probe | NOT_EQUAL | EQUAL (verified binary) |
| PC pc15 (tools) | residue: `R#(P)::f` with a module parameter: golden's override is a constant 6 parented at the module's param_assign with the module's typespec; ours the ref | NOT_EQUAL | NOT_EQUAL |

## Movers (final binary vs pristine c90079028)

Predicted by name before measuring: the nine cluster rows; pass 501's clone-road residues sc07, sc08,
sc19, sc22, sc38 and the probe cases its README names (v11u274 VR/vr33, v11u429 VC/vc05); any case
writing `<unit class>[#(..)]::f(` where the class has a parameter, a localparam or a file-level
parameter import. For the part-select frontier (added after the v4 measurement): the seven
tools/probe cases writing a class-scope call inside brackets (r11u246 X/x02, v11u312 VP/vp11, v11u474
VR/vr11, v11u201 C/c06, v11u240 P/p06, v11u272 VM/vm17 and VL/vl17).

| stage | measured set | moved toward golden | still not equal | moved away |
|---|---|---|---|---|
| sv-tests (main harness, --uvm-dir) | 212 rows: 172 UVM-tagged + 11 testbenches (overlap) + 40 random; control `ctl_svtests.csv` | 9 DIFFERENT -> EQUAL (strict equal): the nine cluster rows | 0 of the cluster | 0 (203 rows unchanged) |
| probe, gate harness (scripts/check_probe.py) | 1374 tests/probe cases: 1055 with a unit-class static call and a parameter / localparam / import, 300 random, the 32 r11u513 cases | 6 NOT_EQUAL -> EQUAL: r11u479 PC/pc18, r11u483 IV/iv24 iv25, v11u274 VR/vr33_class_struct_param, v11u413 VA/va09, v11u493 Z/z09_paramclass; the 32 r11u513 cases 29 EQUAL + 3 STRICT_NOTEQUAL | 41 NOT_EQUAL: 36 byte-identical to pristine; 5 changed: v11u429 VC/vc05 (head moved past the call to a `bit_typespec (ft)` instance, dump diff 268 -> 117 lines), r11u314 SC/sc08_ownclass, XT/xt07_scopedcall_param, v11u314 VS/vs09_ownclass_lv, VS/vs22_param_default (the call `grid::sg()` in a hier_path index is now golden's linked func_call with its copy; the head, the earlier hier_path naming face `h.idx[grid::sg]` where golden writes `h.idx`, is unchanged and the copy's chain names inherit it: dump diff 224 -> 250, 60 -> 60, 270 -> 294, 56 -> 60 lines) | 0 by head; 3 by dump-diff size (above) |
| probe evidence (tools/probe, converge.sh) | 385 tools/probe cases of the same shape + the 7 bracket cases | 3 NOT_EQUAL -> EQUAL: r11u506 B/b25_class, v11u501 VA/va05_param_default, v11u201 C/c06_ternary_call; 6 more with changed bytes, every one with fewer dump-diff lines or its head past the call (r11u159 cv/s01, r11u246 X/x02, r11u413 CM/cm06, v11u272 VL/vl17 VM/vm17, v11u501 VA/va06) | 339 NOT_EQUAL | 0 |
| Surelog suite (main harness, both modes) | 39 class / UVM names (AmiqEth, BlackBePipeInt, BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, UVMNestedSeq, the Class* family, ...) x 2 | 0 status moves; one database changed: Scoreboard default (`my_scoreboard::type_id::create` is now golden's unlinked func_call) | 11 CMP_NOTEQUAL rows, heads unchanged (the `ref_typespec` under a constant at 450:14 on the UVM rows, a FuncStatic param_assign constant, BlackBePipeInt's) | 0 |
| uhdm2rtlil (main harness, both modes) | 4 class rows + 40 random x 2 | 0 (byte-identical databases) | rp32_r5p_wbu x 2 (pre-existing) | 0 |

## Residues

- PC pc14 (`R#(2+3)::f`): golden's override Rhs is Surelog's Reduce::Yes constant `5` located at the
  first operand (5:18-5:19); ours emits the operation `2+3`. First differing object: the copy's
  param_assign Rhs (LHS constant, RHS operation). Converted by the verifier (v11u513, § classCallParamClone513
  clause R11V513_OVREDUCE_OFF); the case now lives in tests/probe/r11u513repro/cases/PC/pc14_expr_ov.
- PC pc15 (`R#(P)::f`, P a module parameter): golden's Rhs is a constant `6` parented at the module's
  param_assign 4:28-4:33 with the module's int typespec; ours the `ref_obj (work@top.P)`.
- PC pc08, pc25, pc26 (moved, STRICT_NOTEQUAL) carry a face outside this law, present without the call
  (controls pc27 and pc28, STRICT_NOTEQUAL on both binaries): the depth of reg_t's `type_parameter T`
  walk, and a class typedef's type parameter with no location.
- Unmodelled overrides (traced, no copy, no link): a type override beside a value parameter, and the
  syntax road's `#(...)`. No measured row carries one.

## Notes

- No independent verifier has run on this pass yet.
- Pass 501's README records the move of its five residues; one copy of each source exists.
