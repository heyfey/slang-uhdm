# Pass 717 (implementer): six uhdm2rtlil rows on function calls in bounds, constant evaluation and pattern elements

Base 428a4b48b (Surelog v1.96 matrix). Equality is judged with gc on, both
modes (default `--single-unit`, testflags `--single-unit --nobuiltin`). No
independent verifier ran in this pass.

## Table by cause (first)

Distances are idlist keys, `all` (parent kind kept) and `vis` (parent
stripped), golden against ours, the same in both modes unless noted.

| Test | What differs (all objects) | Where / view | Cause | Taken | all base -> after | vis base -> after |
|---|---|---|---|---|---|---|
| func_const_table_packed_elem_select | `ref_obj W` under the `$clog2(W)` argument of the bound of a formal's per-declaration typedef clone: golden unbound, ours bound to the package parameter | package function formal, both views | the system-call argument arm of the syntax emitter binds where § pkgTdCloneRefNoBind18 leaves operands unbound | yes, § tdCloneSysArgNoBind717 | 14 -> 14 | 6 -> 6 (STRICT_EQUAL; the keys left are parents of unreached copies) |
| genscope_member_partsel_func_bound | (1) `func_call idx_width` spans the whole call where golden spans the name, in the bounds `[idx_width(StrbW)-1:0]` and `[31 -: idx_width(StrbW)]`; (2) hier_path `r_q.ar.addr[idx_width(StrbW)-1:0]` named with the raw call where golden renders the call empty (`[ - 1:0]`, `[31-:]`); (3) design and generate-scope `vpiTaskFunc` of the file-scope `import math_pkg::idx_width;` missing; (4) the call argument `StrbW` in the generate block's process: golden the parameter's constant at its param_assign, ours a `ref_obj` | module def and elaborated gen scope g[0] | (1) span, (2) hier_path rendering, (3) explicit `$unit` import listing, (4) generate-process argument fold | yes, § psBoundCallNameSpan717, § hierSelCallBoundEmpty717, § unitExplicitImportTfListed717, § gsBoundCallArgFolds717 | 32 -> 12 | 12 -> 0 |
| enum_funcsized_member_replication | (1) `efm_pkg::DecLcStateWidth = vbits(NumLcStates)` folds UINT:5 in golden, INT:5 ours (package elaborated listing and the module's import copies, both views); (2) a range bound `P-1` over a function-derived package parameter is golden's INT constant at the span of `P` alone (`18:23-38`, `21:27-43`), ours the operation or a whole-span UINT constant; (3) the replication count `DecLcStateNumRep` in the module's process is parented at the package param_assign in golden, at the operation in ours; (4) weaklyReferenced integer_typespec order | package top listing, module import copies, process | (1) package call encoding; (2) range fold over a call-derived parameter; (3) replication count parent; (4) listing order | (1) yes, § pkgCallUintEnc717; (2)-(4) no (no rule proven in this pass) | 29 -> 29 | 17 -> 17 (first difference moved from the value to (2)) |
| packed_func_formal_elem_width | (1) the elaborated instance's `assign s0 = SUB[0]` (and s1, s2) are new cont_assigns with the folded `16'b...` BIN constant in golden, ours shares the definition's; `OFF[i]` is not folded in golden; (2) the localparam `SUB`'s typespec is the function's formal `bit [N-1:0][15:0]` (43:44) in golden, its own declaration in ours; (3) bit_typespec copies in weaklyReferenced | elaborated instance | evaluator fold of a select of a function-valued packed localparam | no | 20 -> 20 | 18 -> 18 |
| func_const_eval_packed_param_bit | golden keeps the calls `g(n)`, `h(n)` in the generate blocks (func_call with the elaborated arguments), ours folded them: the bodies loop over an `integer j` declared outside the loop and read `P[j]` in an `if` | gen scopes, both views | § evalFuncNoPoisonReadParam287's scan does not claim a loop whose index is declared outside the loop, nor an if condition that reads a parameter select | yes, § evalLoopOuterIndexRuns717 and § evalIfCondParamSelKeeps717 | 32 -> 20 | 28 -> 16 (STRICT_EQUAL) |
| struct_array_elem_pattern_assign | (1) `2'(k)` in the `g_leaf` pattern: golden four constants (size 2, UINT k) at 22:39, ours an operation with an integer_typespec and `ref_obj k`; (2) the pattern constants `3` (22:61) unparented in golden, parented at the indexed part select in ours; (3) `2*n+1` operands (25:27, 25:31) parented in golden, not in ours; (4) bit_selects and cont_assigns at 13:10, 14:10 ours only; (5) 14:22, 15:33 constant parents | elaborated gen scopes and the module | five separate causes; (1) is passes 683, 695 and 712's ground | no | 52 -> 52 | 28 -> 28 |

Shared causes: (1) and (2) of genscope_member_partsel_func_bound are the
bound-position property of § psBoundCallNameSpan717, which also decides the
argument fold (§ gsBoundCallArgFolds717). The call-derived package parameter
of enum_funcsized_member_replication is the same family as
packed_func_formal_elem_width's function-valued localparam, but the two do
not share a proven rule.

## Laws (switch `R11U717_<NAME>_OFF`, all off with `R11U717_OFF`)

- § tdCloneSysArgNoBind717 (TypeEmit.cpp, `R11U717_TDCLONESYSARG_OFF`)
- § lawSCopySysArgClone717 (TypeEmit.cpp, `R11U717_LAWSSYSARG_OFF`)
- § psBoundCallNameSpan717 (ExprEmit.cpp, `R11U717_PSBOUNDCALL_OFF`)
- § hierSelCallBoundEmpty717 (ExprEmit.cpp, `R11U717_HSCALLBND_OFF`)
- § gsBoundCallArgFolds717 (ExprEmit.cpp, `R11U717_GSBNDCALLARG_OFF`)
- § unitExplicitImportTfListed717 (ModuleEmit.cpp, UhdmExporter.cpp, LawState.h, `R11U717_UNITEXPTF_OFF`)
- § evalLoopOuterIndexRuns717 (ModuleEmit.cpp, `R11U717_LOOPOUTERIDX_OFF`)
- § evalIfCondParamSelKeeps717 (ModuleEmit.cpp, `R11U717_IFPARAMSEL_OFF`)
- § pkgCallUintEnc717 (ParamEmit.cpp, `R11U717_PKGCALLUINT_OFF`)

Clauses, pairs and abstentions: CLAUSES. Grids: cases/A (formal and local
typedef clones), C (call spans and hier_path names), E (constant-function
bodies), G (genvar casts in patterns, not taken), M (two and three instances
and generate iterations per law), R (package call encodings), S (generate
process argument folds), U (explicit `$unit` imports).

## Chains per row (each divergence removed in a scratch build)

- func_const_table_packed_elem_select: one cause, the bound `ref_obj W` of
  the formal clone's `$clog2(W)` (build 1, § tdCloneSysArgNoBind717); STRICT_EQUAL
  in both modes from build 1 on.
- genscope_member_partsel_func_bound: (1) call span 52:44 / 53:32 (build 2,
  § psBoundCallNameSpan717); (2) hier_path names `[ - 1:0]`, `[31-:]` (build 2,
  § hierSelCallBoundEmpty717); (3) design and gen-scope g[0] vpiTaskFunc of
  `import math_pkg::idx_width;` (build 4, § unitExplicitImportTfListed717);
  (4) the `StrbW` arguments at 52:54 and 53:42 folded at the param_assign
  (build 4, § gsBoundCallArgFolds717; the indexed width on the member path
  in build 10). 32/12 -> 12/0, STRICT_EQUAL both modes.
- enum_funcsized_member_replication: (1) UINT encoding of the call-valued
  package parameter (build 5, § pkgCallUintEnc717, value lines gone);
  (2) the `P-1` range folds at P's span (not taken); (3) replication count
  parent (not taken); (4) weaklyReferenced order (not taken). 29/17 -> 29/17.
- packed_func_formal_elem_width: (1) elaborated cont_assigns `SUB[i]` folded
  to BIN constants in golden; (2) `SUB`'s typespec is the callee's formal
  typespec in golden; (3) weaklyReferenced bit_typespec copies. None taken.
  20/18 -> 20/18.
- func_const_eval_packed_param_bit: the folded `g(n)` / `h(n)` calls; both
  clauses are needed together (the body is `for (j = ...) if (P[j])` with
  `integer j` declared outside the loop): build 3 (§ evalLoopOuterIndexRuns717 and
  § evalIfCondParamSelKeeps717). 32/28 -> 20/16, STRICT_EQUAL both modes.
- struct_array_elem_pattern_assign: (1) `2'(k)` cast folded per iteration
  in golden (grid cases/G g01, g03, g05: golden size-2 UINT constant; a bare
  `k` folds to a 64-bit decompiled constant, g04; a concatenation folds
  whole, g06); (2) the `3` width at 22:61 unparented in golden; (3) 25:27,
  25:31 parents; (4) cont_assigns 13:10, 14:10. None taken (G is the grid
  for (1); no pair separates the pattern position from the cast). 52/28 ->
  52/28.

## Checks

- Every switch off (`R11U717_OFF=1`): 197 grid cells and the six rows in
  both modes write the base's bytes (cmp).
- Exit status 0 of ours, uhdm-dump and both comparators on every cell and
  row; no `error` in our logs, no `SNT:`/`ERR:` in Surelog's.
- Grids (prun, `--nobuiltin`): 197 cells, 167 STRICT_EQUAL on the final
  binary, no cell equal on the base left equal-less.
- lcobjects: the only FLAGs are idnew `int_typespec '' <decl> ^-` in the
  cells § gsBoundCallArgFolds717 converts (S s01 s06 s07 s09 s12 s15, M m03
  m04 m09, C c04 c05 c24): the declared typespec copy of the folded constant
  is unparented where golden parents it at the ref_typespec, the shape the
  base writes for a qualified call's argument (S s19). The object count
  equals golden's.
- Parents (strictcmp.parent.bin `--parent 3`): no rise in any cell equal on
  the base.
- A first gate (before the abstention of a body that calls a user
  subroutine) read surelog EvalFuncNamed CMP_EQUAL -> CMP_NOTEQUAL in both
  modes: `simple_func = simple_minus(...)` folds INT in golden. The law
  now abstains on such a body (cases R r19, residue, and r20); EvalFuncNamed
  is equal again in both modes and every other grid cell writes the same
  bytes as before the change.

## Predicted movers (written before the gate)

uhdm2rtlil, both modes, to STRICT_EQUAL: func_const_table_packed_elem_select,
genscope_member_partsel_func_bound, func_const_eval_packed_param_bit. No
other row predicted; regressions 0.

## Gate (probe, surelog, uhdm2rtlil; the frozen final binary)

Exit 0. probe: regressions=0 conversions=3 (r11u233verify N/n01,
r11u296repro RF/rf15_dim_slot, v11u236repro A/a17: STRICT_NOTEQUAL endcol ->
EQUAL, each by § psBoundCallNameSpan717 alone), the 129 new cases of this
pass all EQUAL. surelog: regressions=0 conversions=0. uhdm2rtlil:
regressions=0 conversions=6, the three predicted rows in both modes. Not
predicted: the three probe conversions (call spans in part-select bounds of
older cases).

Content scan against the base's control: the six uhdm2rtlil databases of
the four rows the laws reach (the three conversions and
enum_funcsized_member_replication, whose UINT value moved and stays not
equal), the three probe conversions, the 129 new cases, and
r11u123canon arms/t07_nested_struct_dag16 RAW_STRICT_EQUAL (raw bytes moved,
content equal; the base and this pass write the same bytes for it on three
runs each, so a sweep-run order difference, not this pass).
