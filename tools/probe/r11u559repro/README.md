# r11u559repro — Surelog folds a function call to a constant, we kept the call (census rank 3)

Implementer pass 559. Base 1b1d46ddd (b7f6e66cc: slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71; plus the verified pass 557 and the cases of pass 555).
No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The question and the answer

Census head rank 3: golden `constant`, ours `func_call`, first differing field `|vpiDecompile`.
Open on the base, both modes each: uhdm2rtlil ff_nested_cfg_guard, func_local_array,
packed_func_formal_elem_width, pkg_struct_param_const_function,
pkg_struct_param_default_const_function; Surelog StructParamConstFunction. The head groups four
mechanisms; the first divergence of each on the base:

| row | first divergence (golden / ours) | mechanism | this pass |
|---|---|---|---|
| func_local_array | elab `cont_assign` Rhs: `constant` UINT:2 size 2, loc-less, `ref_typespec (work@foo)` to a clone of the return type / `func_call (func1)` | evalFunc runs `state[i][i] = 1'b1` with Surelog's store rule; three exporter gates declined (below) | landed, EQUAL both modes |
| packed_func_formal_elem_width | elab `param_assign NEXT` Rhs: `constant` UINT:2 at the call's span typed by the local `next_n`'s int_typespec / `func_call (gnn)`; also the `assign s0 = SUB[0]` family folds in golden | § elabParamCallCmpPoison12 (r10rgg12, ParamEmit.cpp) declines `next_n += ((sub[i] != 0) ? 1 : 0)`, measured KEEP on an older Surelog; v1.92 folds | residue |
| StructParamConstFunction, pkg_struct_param_const_function, pkg_struct_param_default_const_function | `child`'s `param_assign Cfg` Rhs: `constant` 130-bit BIN / `func_call (default_cfg)`; golden's `parameter Cfg` carries the BIN value | UHDM #1178 (01422ac): evalFunc folds a returned assignment pattern over the formals with foldPatternToConstant (ExprEval.cpp:8511-8527) | residue |
| ff_nested_cfg_guard | `child`'s `param_assign CFG` Rhs: `constant` 130-bit BIN / `func_call (buildCfg)` over `setUserCfg()` | a struct built by member writes through two nested calls | residue |

## The laws

| law | switch | site |
|---|---|---|
| § loopRunsAssigns559 | R11U559_LOOPRUNS_OFF | src/EmitHelpers.h `forRunsOnce559`, read by the definite-assignment walk of `uninitStaticRead557` (the RequireConstant decision of every `tryEval557` / `rc557`) |
| § selLhsRootWrite559 | R11U559_SELROOT_OFF | src/TaskFuncEmit.cpp, Emu497 `exprStmt`, the select / member Lhs arm |
| § varSelWriteClobbers559 | R11U559_VARSELCLOB_OFF | src/TaskFuncEmit.cpp Emu497 (`clobber559`, `arr559`, `materialize559`, `write559`, `reads559`) and `varSelClobberValue559`; src/ModuleEmit.cpp the elaborated module cont_assign fold and § evalFuncSelectKeepsCall148's V arm |

`R11U559_OFF` drops all three. With it set, every case of this grid, the r11u148share E grid,
func_local_array, packed_func_formal_elem_width, func_table_index_var_select and
func_plane_bitsel are byte-identical to the pristine binary (34 databases, `cmp`).

### § loopRunsAssigns559

Surelog's `ExprEval::evalStmt` runs a for loop (third_party/Surelog/third_party/UHDM/templates/
ExprEval.cpp:8195-8262) and every assignment it executes stores through `setValueInInstance`
(:7314), so a static local assigned in the body of a loop that runs holds a value after it.
The v11u557 definite-assignment walk let a loop body's assignments die with the loop, withheld
`EvalFlags::RequireConstant`, and slang v12.2 then failed the static local: the call was kept
(golden V v03 v06 fold, `f = acc` after `for (i = 0; i < 3; i = i + 1) acc = i + a;`). A loop is
claimed to run only when its header alone decides it: every loop variable and initializer assigns
a constant, the stop condition reads only those, parameters and constants and holds on entry
(evaluated by slang in a frame of the subroutine, every formal given a temporary), and the body
holds no break, continue or return. A loop whose bound is a formal (v11u557 S/a25) depends on
the call and abstains.

### § selLhsRootWrite559

`setValueInInstance` stores under `lhsname`, the select's own name (ExprEval.cpp:7314-7325; the
bit_select arm of an unpacked local, :6932-6968, per element since UHDM #1161), and a select's
indices are reads. Emu497's select-Lhs arm forgot every name of the Lhs, the index `i` of
`st[i] = ...` included, so the replay stopped at the loop's next condition and the folded call's
constant lost the `ref_typespec` § evalFuncFoldRetTs497 attaches (golden V v03: the return type's
clone). Now only the root is forgotten, when the write is one the replay can value (its
right-hand side and every index known); otherwise, and for a concatenation Lhs, the old rule
stands. The guard is measured: a select write whose right-hand side reads a select of an
unvalued formal (`c[x] = state[x][0] ^ ...`) leaves invalidValue set in Surelog and the run stops
there; without the guard the first build stamped the next loop's `int x = 0` and regressed
uhdm2rtlil func_table_index_var_select and func_plane_bitsel (both modes) to CMP_NOTEQUAL
(`ref_typespec` ours-only under that constant). Grid V v12 holds the shape (EQUAL on the pristine
and the final binary, NE on the unguarded one).

### § varSelWriteClobbers559

Surelog compiles `st[i][j] = v` with a `var_select` Lhs. No arm of `setValueInInstance` handles
it: it takes the plain-name `else` (ExprEval.cpp:7828-7836), ERASES the first param_assign named
`st` and pushes the reduced `v` as `st`'s whole value (:7898-7903). An element write `st[k] = v`
updates the first param_assign of `st` whose value is an array_expr, or pushes a new one
(:6932-6968). A read `st[k]` takes the first param_assign named `st` (getValue, :383-405): an
array_expr's element k, or bit k of a whole constant (0 past its width). So v1.92 folds
func_local_array (and § evalFuncSelectKeepsCall148's e05, the same body) to 2 — slang's value too,
by coincidence — and v04 / v08 / v09 to 1, 0, 0 where slang's evaluator gives 5, 5, 6.

The law runs Emu497 with that store rule (an entry list per unpacked local array, materialized
into slang's frame before each read) and, at the elaborated module cont_assign, uses the model's
value for the fold instead of slang's, and lifts § evalFuncSelectKeepsCall148's V arm for the
written select-of-select of an unpacked local (that arm was measured on an older Surelog that
kept e05; v1.92 folds it). It abstains (the base behaviour stands) unless: the body has a
select-of-select write of a local `[N]` / `[0:N-1]` array of integral elements of at most 64
bits, no user call, no array initializer or whole-array write, every read of such an array is a
single element select, every value is known, and the function's value is stored last by `^ | &
+ - *` (a result that does not depend on the operand widths; v02 / v05 return the read bit itself
as a located BIN constant, not modelled). The generate-scope cont_assign site is untouched.

## Grid (tools/probe/r11u559repro/grid.sh; golden = Surelog v1.92)

| cell | shape | pristine | new |
|---|---|---|---|
| V/v01_auto | func_local_array's body, automatic | NE | EQUAL |
| V/v02_clobber_other_row | `st[i][3-i] = 1'b1` in a loop, `f = st[1]` (golden: the literal, BIN:0, located) | NE | NE (residue) |
| V/v03_elem_only | static, `st[i] = i + 1` in a loop, `f = st[2] ^ a` | NE | EQUAL |
| V/v04_varsel_lit_idx | `st[1][2] = 1'b1`, `f = st[1] ^ a` (golden 1, slang 5) | NE | EQUAL |
| V/v05_varsel_last_row0 | `st[0][2] = 1'b1`, `f = st[0]` (golden: the literal, BIN:1, located) | NE | NE (residue) |
| V/v06_loop_scalar | static scalar assigned in a loop, read after | NE | EQUAL |
| V/v07_auto_loop_scalar | v06 automatic (control) | EQUAL | EQUAL |
| V/v08_clobber_or | element writes, then `st[0][1] = 1'b0`, `st[0] \| st[1]` (golden 0) | NE | EQUAL |
| V/v09_elem_after_clobber | an element write after the clobber starts a second entry (golden 0) | NE | EQUAL |
| V/v10_two_clobbers | two clobbers around an element write (golden 7 = slang's; control) | EQUAL | EQUAL |
| V/v11_selsel_read | a select-of-select read (golden keeps; the model abstains; control) | EQUAL | EQUAL |
| V/v12_unvalued_sel_rhs | select write over an unvalued formal's select, then a loop (§ selLhsRootWrite559's abstention; control) | EQUAL | EQUAL |
| r11u148share E/e05_local_unpk_arg | func_local_array's body (probe baseline NOT_EQUAL) | NE | EQUAL |

The cells EQUAL on the new binary are under tests/probe/r11u559repro/cases/V with a `LAW` file;
the residues stay here.

## Predicted and observed movers

Predicted before the gate: func_local_array (both modes) and the probe case
r11u148share/cases/E/e05_local_unpk_arg (§ evalFuncSelectKeepsCall148's e05, the same body),
plus this pass's own cases. No Surelog-suite or sv-tests row: no other open row of census rank 3
has a select-of-select write of an unpacked local or a static local assigned in a
constant-header loop and read after it.

Observed (full gate on the final binary, compared with pass 557's verified gate on the same
base): exactly those. func_local_array default and testflags CMP_NOTEQUAL -> CMP_EQUAL;
r11u148share/cases/E/e05_local_unpk_arg NOT_EQUAL -> EQUAL; the ten cases of
tests/probe/r11u559repro EQUAL (only-fresh). Every other CONVERSION / CHANGE line of the gate is
one pass 557's verified gate printed too (its rows against the b7f6e66cc baselines). Scoreboard
default, SeqDriver and SimpleUVM (both modes) also read CONVERSION in this gate and not in pass
557's: the pristine binary reads them CMP_EQUAL in this worktree as well (its third_party is now a
hard-linked copy, so UVM's `__FILE__` names this checkout), so they are the slot's layout, not
this pass; the main tree measures them.

The first build (without the guard of § selLhsRootWrite559) regressed uhdm2rtlil
func_table_index_var_select and func_plane_bitsel (both modes, CMP_EQUAL -> CMP_NOTEQUAL); the
guard and grid V v12 come from that.

## Residues

- packed_func_formal_elem_width (both modes): first difference `param_assign` of `NEXT`, golden
  `constant` UINT:2 size 32 at the call's span 60:39-60:47 typed by the `int next_n` local's
  int_typespec / ours `func_call (gnn)`. The decline is § elabParamCallCmpPoison12 (r10rgg12,
  src/ParamEmit.cpp `elabParamCallSymbolic`): `next_n += ((sub[i] != 0) ? 1 : 0)` was measured
  KEEP on an older Surelog (r10rgg12 cell a_formal_tern) and v1.92 folds it; reduced to one
  function with a literal packed-2D parameter actual it still differs the same way. Golden also
  folds `assign s0 = SUB[0]` (and s1, s2) to 16'b... constants while keeping SUB's own
  `param_assign` a func_call. A law over § elabParamCallCmpPoison12 needs that grid measured again
  on v1.92 (FuncInModule, census rank 8, reads the same poison).
- StructParamConstFunction, pkg_struct_param_const_function, pkg_struct_param_default_const_function
  (both modes): first difference `param_assign` of `Cfg` in `child`, golden `constant` 130-bit
  BIN (and the `parameter Cfg` carries the BIN value) / ours `func_call (default_cfg)`. UHDM #1178
  (01422ac, ExprEval.cpp:8511-8527 and foldPatternBits :2576-2587): evalFunc folds a returned
  assignment pattern over the formals with foldPatternToConstant, a pattern-valued formal against
  the member's type. Not reached (the struct-parameter fold machinery of ParamEmit.cpp).
- ff_nested_cfg_guard (both modes): first difference `param_assign` of `CFG` in `child`, golden
  `constant` 130-bit BIN / ours `func_call (buildCfg)` over `setUserCfg()`: a struct built by
  member writes through two nested calls. Not reached.
- V/v02, V/v05: golden returns the bit the read took as a located BIN constant (`f = st[k]`
  straight from a clobbered array: BIN:0 / BIN:1, size 4, at the written literal's span, decompile
  `1'b0` / `1'b1`); the model abstains (only a fresh binary reduction is folded). First
  difference: `cont_assign` Rhs, golden `constant` / ours `func_call (f)`.
- v11u557 S/a25 (`for (int i = 0; i < a; i++) t = i;`, `a` a formal) and S/a23 (one-arm `if` on a
  formal): whether the loop runs or the arm is taken depends on the call; § loopRunsAssigns559
  abstains. Still `func_call (f)` / golden `constant`.
- r11u148share E/f03_local_varsel_read (`return t[1][0]` of a packed 2-D local): v1.92 folds it
  (BIN:1, no decompile); still kept by § evalFuncSelectKeepsCall148's V read arm. Not this pass.

## Sweep (final binary, one full gate)

    probe       regressions=0 conversions=101 changes=6 only-fresh=44 only-committed=0
    surelog     regressions=0 conversions=13 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=130 changes=0

Exit 0. The counts are against the b7f6e66cc baselines: pass 557's conversions are in them (the
lines above). This pass's own: probe e05_local_unpk_arg and the ten r11u559repro cases, uhdm2rtlil
func_local_array (2); the surelog count includes the three layout rows named above.
