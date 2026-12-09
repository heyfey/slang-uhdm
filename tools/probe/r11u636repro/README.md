# Pass 636 (r11u636repro): a ref_typespec is the first object uhdm-cmp names

Implementer pass. Base fd1bf3d35 (the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`). The pass's
verifier follows; no independent verifier has run yet.
Direction in every diff: LHS / `-` / golden = Surelog v1.95; RHS / `+` = ours.

Cells are run like the probe stage runs a case (`--single-unit`), both modes
(default, and `-elabuhdm` / `--elabuhdm`), pristine and patched binary, and
every cell is read with the all-objects check
(`tools/probe/v11u608repro/bin/idnew.py golden base ours`) and the parent
comparator. Strictly equal cases live under
`tests/probe/r11u636repro/cases/{P,U,F}`; the residues stay under
`cases/{P,U,F}` here. Clause table: `CLAUSES`.

## 1. The ten suite tests (both modes, first difference on the base)

| test (corpus) | base | after this pass | cause / what stands between it and EQUAL |
|---|---|---|---|
| bits_of_local_typedef (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted. Two differences, both in `localparam ... = (SramByte == top_pkg::TL_DBW) ? 1 : $clog2(SramByte / top_pkg::TL_DBW)`: the operand in `$clog2`'s argument is bare in golden (§ qualPkgFoldCallArgBare636) and the condition's operand spans `top_pkg::` (§ qualPkgFoldTernSpan636). |
| param_unit_narrow_fold (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted. The elaborated `assign` reading a `$unit` parameter folds to a constant without location and typespec in golden (§ unitParamCaRhsNoLocTs636). |
| PortActualFuncCall (Surelog) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted (twin of the next; one shape). Port actual `.a(g(d))`: def-view arguments bare (§ defConnCallArgBare636), elaborated arguments bound to the definition's net (§ connCallArgDefNet636), operation arguments named by the port (§ connCallOpArgByPort636), an implicit `logic_net` named by the function in the parent (§ connCallImplicitNet636). |
| inst_port_func_call_actual (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted (same four laws). |
| typedef_packed_alias_elem_dyn_row_select (uhdm2rtlil) d/t | NOT_EQUAL | unchanged (byte-identical) | not taken: the elaborated element typespec copy of an unpacked array of a typedef (golden's copy has no typedef alias reference and its span ends at the declaration), then hier_path against bit_select, part_select parents, definition names: several causes, 99 head-diff lines. |
| iface_array_member_logic_elem (uhdm2rtlil) d/t | NOT_EQUAL | unchanged | not taken: same typespec-copy cause plus interface member paths (24 head lines, 375 in all). |
| unpacked_elem_packed_row_select (uhdm2rtlil) d/t | NOT_EQUAL | unchanged | not taken: same typespec-copy cause, 76 head lines. |
| ParamUnpacked2DDefault (Surelog) d/t | NOT_EQUAL | unchanged | not taken: the typedef `IdTable.map_t` of a 2-D unpacked default; 108 to 177 head lines. |
| param_2d_unpacked_default_map (uhdm2rtlil) d/t | NOT_EQUAL | unchanged | not taken: not the same shape as its twin (two instances with overrides); long tail. |
| ibex_pmp (uhdm2rtlil) d/t | NOT_EQUAL | unchanged | not taken: 27529 head lines; § unitParamCaRhsNoLocTs636 does not reach it. |

Four tests (eight rows) convert. The three typespec-copy tests share one cause
that is a v1.95 copy behaviour with long tails behind it; they are left whole.

## 2. The laws

### § qualPkgFoldTernSpan636 (src/ExprEmit.cpp, R11U636_TERNSPAN_OFF)

Extends the predicate of law pkgQualOperandSpanInParam218 (a folded
package-qualified operand in a parameter initializer spans `pk::` only),
whose walk stopped at a conditional. Golden: under a conditional the
CONDITION and the FALSE arm span `pk::` (e09 5:39-5:43), the TRUE arm keeps
the whole name (e02 5:35-5:40), as law pkgQualBoundSpanTernary298 measured for
a range bound. The true arm is told by the existing stack `ternTrueArmOps31`.

### § qualPkgFoldCallArgBare636 (src/ExprEmit.cpp, R11U636_CALLARGBARE_OFF)

At the stamp of law qualPkgParamFoldTs (stampFoldedPkgParamTs): a qualified
package parameter folded in a parameter initializer's operation carries no
typespec when a system or user function call stands between it and the
param_assign (p02 `$clog2(B / pk::A)` bare, p04 `B / pk::A` typed; p17 against
p16). Surelog compiles call arguments through compileTfCallArguments without
the typed lookup.

### § unitParamCaRhsNoLocTs636 (src/ModuleEmit.cpp, R11U636_UNITCARHS_OFF)

The typedParamRhs mint of an elaborated continuous assignment's right side:
when the parameter is declared in `$unit` the constant has no location and no
typespec reference (u01 against the module localparam u10; u08/u15; two
instances u13/u16).

### § defConnCallArgBare636 (src/ExprEmit.cpp, R11U636_DEFCONNCALLARG_OFF)

The formal-typespec stamp on a user call's arguments (stampCond48) abstains
in the definition listing's port connection (f01 against `assign t = g(d)` f11).

### § connCallArgDefNet636, § connCallOpArgByPort636, § connCallImplicitNet636 (src/ModuleEmit.cpp)

In the elaborated port connection whose actual is a user function call
(the CALL HighConn block):

- R11U636_CONNCALLARGDEF_OFF: a reference argument binds the instantiating
  DEFINITION's object (defView139), where the base cleared it (f01, f09, f10
  a child `mid`). Module scope only; in a generate block golden leaves it unbound.
- R11U636_CONNCALLOPARG_OFF: an operation argument's references are named
  `<parent>.<inst>.<formal>.<name>` (bound like the above) and its typespec
  reference `<parent>.<inst>.<formal>` (f02, f18; generate block f16).
- R11U636_CONNCALLNET_OFF: the parent instance gains one implicit
  `logic_net` named by the function (vpiNetType 1, span of the name), unless a
  net of that name exists (f01; two instances one net f07; f19).

## 3. Grid

86 cells (P 52, U 16, F 18), both modes. Golden differs from the base in 63
cells per mode; the final binary makes 38 of them strictly equal
(tests/probe/r11u636repro: 61 cases, 23 of them equal on the base too and
kept as the pairs' other side). Cells with an object neither golden nor the
base has: 0 (idnew.py prints nothing on all 172 runs). Parent records: no
cell equal on the base gains one. `R11U636_OFF=1` gives the base's bytes on
all 172 runs.

Residues (tools/probe/r11u636repro/cases), by cause:

- folded true arm / typed fold of a qualified parameter in the elaborated value
  (golden's int_typespec of `pk::A`): P e02 e04 e11 e12 c06;
- comparison value encoding: P p07 p09;
- a declaration range, a generate-block localparam: P c04 p28 p29;
- elaborated fold of a call (`$countones`, `$signed`/`$unsigned` INT vs UINT,
  user function): P p18 p19 p20 p21;
- `$unit` based-literal initializer encoded HEX in golden, UINT in ours:
  U u02 u03 u05 u06 u07; a package parameter's elaborated assign: U u09;
- port actual calls: a qualified call under an import adds vpiTaskFunc (F f04);
  a call under an operation actual (F f05); a generate block's definition view
  (an operation argument written as a ref_obj, no vpiFunction: F f06 f16, the
  uhdm2rtlil row ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor);
  a literal argument (golden folds the call: F f08).

## 4. Predicted movers (written before the gate)

- surelog: PortActualFuncCall default, testflags: conversions.
- uhdm2rtlil: bits_of_local_typedef, param_unit_narrow_fold,
  inst_port_func_call_actual, default and testflags: conversions (6 rows).
- probe: the 61 cases of tests/probe/r11u636repro are new rows (all EQUAL);
  no existing case moves.
- regressions: 0 in every stage.
- open rows whose content moves (content scan): uhdm2rtlil
  unit_scope_param_slice default/testflags (the elaborated `$unit` parameter
  constants lose loc and typespec, as golden; other differences remain).

## 5. Gate and residues

One gate on the frozen final binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil"`, exit 0):

- probe: regressions=0 conversions=1 changes=0 only-fresh=61. The 61 are this
  pass's cases (all EQUAL). The conversion is not predicted:
  r11u501repro SC/sc36_port_actual (`.i(C::f(i))`, a class static call as a
  port actual) STRICT_NOTEQUAL actual -> EQUAL. § connCallArgDefNet636 binds
  its argument to the definition's net, as golden does; both modes are
  STRICT_EQUAL and idnew.py prints nothing.
- surelog: regressions=0 conversions=2 (PortActualFuncCall d/t, predicted)
  changes=1. The change is Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT
  (slang timeout, 180 s). It was rerun alone: the final and pristine
  binaries write byte-identical databases, in 196 s and 168 s on a machine
  at load 8 to 20. This is the machine, not the patch.
- uhdm2rtlil: regressions=0 conversions=6 (all predicted).

Content scan against the control sweep of fd1bf3d35: 117 pairs moved.
61 are only in this sweep (this pass's cases). The rest:

- the predicted conversions and sc36 above;
- unit_scope_param_slice d/t: predicted. The elaborated `$unit` parameter
  constants (14:36, 15:36) lose location and typespec as in golden;
  head-diff 255 -> 229 lines, other causes remain;
- 36 rows (ibex_* and prim_lfsr_perm, both modes): the pristine binary on
  the row's own command line writes the gate's bytes, so this pass does not
  move them;
- ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (UVM, both modes):
  the final and pristine binaries write the same bytes on the row's own
  command line. The checkout path differs from the control's run.

Residues by cause: see section 3. Suite rows left: the six untaken tests of
section 1. ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor d/t
(a generate-for port actual call: the definition view's call has no
vpiFunction, 2 lines) has the same cause as F f06.
