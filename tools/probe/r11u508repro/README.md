# r11u508 — § lintEnumParamTs508: Surelog v1.88's UhdmLint gives a typed parameter's operation Rhs its typespec

Base 71b211f37 (v1.88 matrix, passes 494 to 505 landed). Control sweep /tmp/int505. LHS is always
golden (Surelog v1.88), RHS ours. No independent verifier has run on this pass yet.

## The head

Pass 507's census: 356 of the 437 not-equal sv-tests rows (generated/basejump 355, generated/tnoc 1)
open with `ref_typespec` golden-only, under an `operation`. In basejump the operation is the Rhs of
`localparam int lg_max_cfgs = `BSG_SAFE_CLOG2(max_cfgs);` (bsg_test/bsg_dramsim3_pkg.sv:5) in the
package's definition view (allPackages). `typedef enum bit [lg_max_cfgs-1:0]` reads that parameter.

## The rule: who stamps, measured, not assumed

The brief named CompileHelper::getObject (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:346-377),
reached through ExprEval while an enum base range is reduced. gdb on the pinned Surelog binary refutes
that path. `CompileHelper::getObject` is never called on p07, p16, p27, p30, p35 or p45. The one
`Serializer::MakeRef_typespec` per stamped parameter has this stack:

    UHDM::ExprEval::getValue <- ExprEval::reduceExpr <- ExprEval::size <- UhdmLint::leaveEnum_typespec <- VpiListener

- The writer runs UhdmLint unconditionally, after the elaborator and the adjuster and before
  SynthSubset and Save (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:5334-5377; lint at :5341-5342).
- `UhdmLint::leaveEnum_typespec` (third_party/Surelog/third_party/UHDM/templates/UhdmLint.cpp:214-232)
  calls `ExprEval::size(baseType, inst = enum->Instance() ? Instance : VpiParent, full = true)`. That
  reduces every range bound of the base typespec. An alias base such as `typedef logic [b-1:0] w_t`
  is included.
- `ExprEval::getValue` (templates/ExprEval.cpp:324) walks `inst` and its VpiParent chain. At each
  level it reads Param_assigns, then Parameters, then the enum constants of the scope's Typespecs.
  A `pkg::name` lookup starts in the design's TOP package. When the matching param_assign's Rhs is
  an `operation` with no typespec and its Lhs parameter has one, the operation gets a new
  location-less `ref_typespec` to that typespec. The ref_typespec is written in place on the
  param_assign's own Rhs (ExprEval.cpp:383-399).
- The Rhs is then reduced with the same `inst` (ExprEval.cpp:487). So every typed parameter the
  reduction reaches is stamped, through operations, ternary branches and system-call arguments.
- The code is UHDM 99071e8 ("fold pattern values against declared geometry"), the companion of
  Surelog 4764cf8ffb.
- UhdmLint's only other ExprEval use, `$past`'s second argument (UhdmLint.cpp:317-338), runs with
  inst = nullptr. It can only reach a `pkg::name` in a top package, whose Rhs is already folded.

uhdm_main.cpp had skipped the lint on the premise that it is read-only ("no Erase, no Make, no
setters"). That premise held up to v1.87 and is false at v1.88.

## The law

- **§ lintEnumParamTs508** (`R11U508_LINT_OFF`; `R11U508_OFF` drops the pass): uhdm_main.cpp
  `runLint508` runs `UHDM::UhdmLint` on our design, as Surelog's writer does.
  - Placement: before SynthSubset under `-synth`. Otherwise after the last post-export pass
    (§ parseViewSizeExprEval228) and before § fpLineFiller120 and Save. With -elabuhdm, that is
    after the elaborator, the adjuster and their consumer laws.
  - The lint's diagnostics are silenced; no database byte depends on them.
  - The lint's reach is ExprEval's own, so the transcription is the library call itself, not a
    re-implementation.
  - `R11U508_TRACE=<dir|1>` lists every param_assign the lint stamped, as name and file:line.
  - No LawState.h section: the pass has no state.
- With either switch set, the databases are byte-identical (md5) to the pristine binary on p01,
  p07, p16, p28, p45 and p47.
- With the law on, a case where no stamp fires is byte-identical too: p01, p40, p45, p47.
  - Exception: p09 (enum over `b = $clog2(a)`). The lint's reductions mint orphan constants, so its
    bytes differ. It is EQUAL, strict equal, on both binaries; the orphans are the weaklyReferenced
    tail Surelog has as well.

## Grid (cases/PT; golden = Surelog v1.88 `-parse -nobuiltin -nocache -sv`, ours `--single-unit --nobuiltin`)

p01-p25 are pass 507's grid; p26-p48 are this pass's faces. "stamps" = golden-only
ref_typespec-under-operation blocks in the pristine dump diff (line:col of the stamped Rhs,
stamps.py). The verdict is uhdm-cmp and then uhdm-strictcmp (grid.sh).

| case | stamps | pristine | this pass | lives in |
|---|---|---|---|---|
| p01 | 0 | EQUAL | EQUAL | tests/probe |
| p02 | 0 | EQUAL | EQUAL | tests/probe |
| p03 | 0 | EQUAL | EQUAL | tests/probe |
| p04 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p05 | 0 | EQUAL | EQUAL | tests/probe |
| p06 | 0 | EQUAL | EQUAL | tests/probe |
| p07 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p08 | 0 | EQUAL | EQUAL | tests/probe |
| p09 | 0 | EQUAL | EQUAL | tests/probe |
| p10 | 0 | EQUAL | EQUAL | tests/probe |
| p11 | 0 | EQUAL | EQUAL | tests/probe |
| p12 | 0 | EQUAL | EQUAL | tests/probe |
| p13 | 0 | EQUAL | EQUAL | tests/probe |
| p14 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p15 | 1 3:30 | NOT_EQUAL | EQUAL | tests/probe |
| p16 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p17 | 0 | EQUAL | EQUAL | tests/probe |
| p18 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p19 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p20 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p21 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p22 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p23 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p24 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p25 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p26 | 1 3:22 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p27 | 2 3:22,4:22 | NOT_EQUAL | EQUAL | tests/probe |
| p28 | 1 3:22 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p29 | 1 1:55 | NOT_EQUAL | EQUAL | tests/probe |
| p30 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p31 | 2 3:30,4:31 | NOT_EQUAL | EQUAL | tests/probe |
| p32 | 1 3:24 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p33 | 1 5:22 | NOT_EQUAL | EQUAL | tests/probe |
| p34 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p35 | 1 2:22 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p36 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p37 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p38 | 1 3:23 | NOT_EQUAL | EQUAL | tests/probe |
| p39 | 1 3:22 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p40 | 0 | EQUAL | EQUAL | tests/probe |
| p41 | - | SURELOG_FAIL | SURELOG_FAIL | tools/probe |
| p42 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |
| p43 | 2 3:22,4:22 | NOT_EQUAL | EQUAL | tests/probe |
| p44 | 1 3:21 | NOT_EQUAL | EQUAL | tests/probe |
| p45 | 1 3:22 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p46 | 3 3:22,4:22,5:22 | NOT_EQUAL | EQUAL | tests/probe |
| p47 | 0 | NOT_EQUAL | NOT_EQUAL | tools/probe |
| p48 | 1 3:22 | NOT_EQUAL | EQUAL | tests/probe |

Faces:
- **p26-p48 stamp:** a bare-identifier bound `[b:0]` (p26), a chain `c = b * 2` (p27, both
  stamped), an alias base (p28), a module parameter port (p29), through `$clog2(x)` (p30), `logic [7:0]`
  and `int unsigned` (p31), implicit `[7:0]` (p32), `q::x + 1` (p33), an interface (p34), a
  parameterised child's definition (p35), an enum in a package read by an importer (p37), parentheses
  (p38), unary minus (p39), sized members (p42), w = b + 0 beside a logic typedef (p43), a parameter
  passed on (p44), a class (p45), a ternary with two parameter branches (p46: all three stamped) and
  `$bits(w_t)` (p48).
- **No stamp:** no enum reader (p01-p03, p05, p06, p08, p10-p13, p17, p40), a sys_func_call Rhs
  (p09), untyped (p04, p14), `p::b` from a module (p19: the top package is folded), an importer (p20),
  an enum variable (p22), a member value (p23), a generate scope (p36: resolves in the instance), a
  function-local typedef (p47).
- **Result:** 20 cells convert, and all 13 controls stay EQUAL. No cell moved away from golden.
- **On the gate harness** (check_probe.py --filter '^r11u508repro/'): pristine 13 EQUAL, 20 NOT_EQUAL;
  this pass 33 EQUAL, strict equal. The 33 cells live in tests/probe/r11u508repro/cases/PT/ with
  LAW = lintEnumParamTs508.

## Residues (tools/probe/r11u508repro/cases/PT; first divergence, golden vs ours, on this pass)

- **p26, p32, p39** (the stamp now matches): the enum base range's bound. Golden folds `b` / `-b` /
  implicit-range `b` to a constant (sized 32, typed) where ours keeps ref_obj / operation.
- **p28, p35**: enum_const vpiSize. Golden 129 / 9 (the base width); ours 64 / 17. p35's 17 is the
  child override's width, while the definition is sized with the default.
- **p45**: the class's `typedef enum` is not emitted in ours (golden `vpiTypedef enum_typespec` under
  class_defn), so the lint never visits it and the stamp stays golden-only.
- **p04, p14**: the untyped `localparam b = ... $clog2(a)`'s folded constant typespec (no stamp involved).
- **p19, p20**: the module/importer enum range `p::b - 1` / `b - 1`. Golden folds the operand to a
  typed constant.
- **p22**: the anonymous enum variable's range bound is folded in golden.
- **p23**: enum_const e0 = b: golden UINT:129 decompile `b`.
- **p36**: gen-scope enum_const vpiSize (golden 1).
- **p47**: the function-local typedef's `begin` / variables listing.
- **p41**: Surelog writes no database (packed-array enum base); not a case.
- **Probe, a different face:** r11u26repro/m9 and v11u232repro/cases/LX/lx00 (2 stamps, 1 stamp)
  keep the golden-only stamp on this pass. Those Rhs are assignment patterns typed by a struct (`in_t
  ENP = '{a: E0, b: E1}`, `cva6_user_cfg_t cva6_cfg = '{...}`). They are stamped at compile time by
  CompileHelper::getValue's complex-value branches (CompileExpression.cpp:1077-1100, 1162-1178,
  1196-1201, 1269; `attachDeclParamTypespec` :1040), not by the lint.
- **Corpus rows, the same different face:** Surelog suite AssignmentPatternInAssignmentPattern,
  CastAssignmentPattern, NestedFuncSameFormal (both modes), NoParamSubs, ParamNoSubst (testflags),
  Tnoc (both modes); uhdm2rtlil iface_struct_field_param_width, ImportedDoubleCastedParameter (both
  modes). All 14 keep the ref_typespec-under-operation head on this pass. sv-tests generated/tnoc
  (a decided exception) also keeps it.

## Predicted and measured movers

Prediction before measuring:
- sv-tests: the 355 basejump rows lose the head. Every basejump row compiles bsg_dramsim3_pkg, and
  the 60-row census had exactly one stamp per row (the dump diff control vs this pass is that one
  7-line block plus file paths).
- Probe: at most the 14 not-equal cases that hold an enum with a ranged base and a typed operation
  parameter.
- Surelog suite / uhdm2rtlil: the 14 rows with the head could move. No EQUAL row anywhere can move:
  an EQUAL row has no golden stamp, and the lint reproduces Surelog's only where our structure is
  Surelog's.

| stage | rows | control (pristine) | this pass |
|---|---|---|---|
| sv-tests basejump, 60 random (seed 508) | 60 | 60 DIFFERENT | 52 EQUAL, 8 DIFFERENT |
| sv-tests non-basejump, 60 random | 60 | 59 EQUAL, 1 DIFFERENT | unchanged |
| sv-tests basejump family, whole (+ tnoc) | 360 + 1 | 355 DIFFERENT, 5 SURELOG_ONLY; tnoc DIFFERENT | **328 EQUAL**, 27 DIFFERENT, 5 SURELOG_ONLY; tnoc DIFFERENT |
| probe: every case with a ranged enum or `$past` (1244) + 300 random (seed 508) | 1531 | | 1 mover: r11u184repro/cases/T/t06_header_param_width NOT_EQUAL -> STRICT_NOTEQUAL fullname(1); 0 away; 0 strict-detail changes |
| Surelog suite: the 10 head rows + 60 random EQUAL (seed 5080), both modes | 132 | | 0 status/strict moves |
| uhdm2rtlil: the 4 head rows + 60 random EQUAL, both modes | 124 | | 0 status/strict moves |
| grid | 48 | 13 EQUAL | 33 EQUAL |

Against the v1.87 baselines (results/), every basejump row was EQUAL. All 328 return to it, and the
27 left are rows v1.88 moved. The 60 non-basejump sv-tests rows and the Surelog and uhdm2rtlil
samples read the same as the control. Their v1.87-baseline "regressions" are the control's.

## Where the basejump rows' head moves next (27 rows, census507.py on this pass's outputs)

- **26 rows: `ref_typespec` ours-only, under a module `parameter`.** The rows are bsg_dff_reset,
  bsg_dff_reset_en, bsg_dff_negedge_reset, bsg_counter_clear_up[_multi|_saturating],
  bsg_counter_dynamic_limit, bsg_counter_set_down, bsg_scoreboard_dealloc_alloc, bsg_credit_to_token,
  bsg_channel_tunnel_out, bsg_fifo_1r1w_small_hardened_multi, bsg_parallel_in_serial_out_dynamic,
  bsg_serial_in_parallel_out_dynamic, bsg_ready_to_credit_flow_converter, bsg_cache_dma_to_wormhole,
  bsg_wormhole_to_cache_dma_fanout/_inorder, bsg_source_sync_channel_control_master/_slave,
  bsg_wormhole_broadcast, bsg_wormhole_router_adapter_in/_out, bsg_tag_master[_decentralized] and
  bsg_tag_trace_replay.
  - The parameter is untyped and is used as a size-cast width: `width_p'(reset_val_p)`
    (bsg_dff_reset.sv:17), `step_width_lp'(0)` (bsg_credit_to_token.sv:44), `cord_width_p'(0)`
    (bsg_wormhole_broadcast.sv:83), `ptr_width_lp'(up_i)`.
  - Ours gives that parameter a ref_typespec to the cast's int_typespec, located at the cast. Golden
    has none.
  - Every such row was EQUAL at v1.87, so v1.88 dropped this link. That is the next law; the source
    is not decoded here.
- **1 row, bsg_imod_range:** `begin` golden-only under gen_region.

## Scripts

grid.sh BIN OUTDIR CASEDIR... runs a grid. stamps.py WORKDIR... counts the stamps. The sv-tests,
Surelog-suite and uhdm2rtlil rows were run with the main checkout's check_svtests.py /
verify_golden.py (--jobs 2, --filter on the row lists), SLANG_UHDM = this pass's frozen binary.
