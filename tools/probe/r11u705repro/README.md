# Pass 705 (r11u705repro): package-subroutine array bounds, a package function's return location, the case-B cast bail

Implementer: opus, effort medium. Base 3c5079466 (Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier ran inside this pass; the
campaign's verifier follows.

Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause (ten target rows, both modes)

Distances are object keys golden and ours do not share
(`all` with the parent in the key, `vis` without), default mode; the
testflags mode reads the same unless noted.

| row | first divergence on the base (uhdm-cmp) | cause | taken | before all/vis | after all/vis | verdict after |
|---|---|---|---|---|---|---|
| func_struct_array_member_cond_write (u) | `ref_obj NumPart` in the package function's `part_access_t [NumPart-1:0]` bound (ours a substituted constant); next the variable's folded range; next the return's unlocated packed_array_typespec/var (15:22-15:49) | 1. own-package parameter bound kept as a bound ref (§ pkgSubOwnBoundRef705); 2. the variable copies that bound (§ pkgSubVarBoundCopy705, lifts law 687's named abstention); 3. the return located at its type (§ pkgRetArrAtType705) | yes, all three | 42/40 | 6/4 | STRICT_EQUAL both modes (converts) |
| StructParamFuncBodyFieldCompare (s) | the `|` operation of member M_SW: golden vpiSize 64 | 1. law 109's bail stops at a case-B cast (§ caseBCastNoBail705) | yes | 44/28 | 44/28 | uhdm-cmp equal; STRICT_NOTEQUAL fullname both modes |
| (same, next) | strict: the package struct typedef member's vpiExpr constants (`Cfg.XLEN`'s `unsigned'(64)` value): golden copies parented at the (unparented) port-range operation, ref_typespec unnamed; ours the package constant under `$unsigned` | Surelog's evaluator clones the value per substitution | no (read, not decoded on pairs) | | | |
| (same, next) | strict: `INT`'s struct_typespec member refs named `work@X.INT.S_SW` (ours `work@X.S_SW`), then a walk depth difference at the M_SW cast | not decoded | no | | | |
| ParamSubstituteComplex (s) | FPU_FEATURES' elaborated member IntFmtMask: golden folds `{XFVEC && XF8, XFVEC && (XF16 \|\| XF16ALT), 1'b1, 1'b1}` to `BIN:0011`, vpiSize 5, no typespec; ours keeps operation 33 of substituted operands (the FpFmtMask concat of bare parameters is folded by both, with the typespec) | a fold of a concatenation whose operands are `&&`/`\|\|` operations and literals; the value is 4 digits at the member's width 5 | no: no pair grid built in this pass (named) | 95/71 | 95/71 | |
| StructPatternCompare (s) | LHS null against our package parameter constant at 6:25 (ours writes an object at a slot golden leaves empty) | not decoded; the key tally is led by golden's elaborated struct typespec copies (constant ^range 280, logic_typespec ^ref_typespec 148, typespec_member 104) | no | 1356/1222 (t: 1412/1280) | same | |
| struct_param_compare_genif (u) | LHS null against our package parameter constant at 2:25 (same shape as StructPatternCompare) | not decoded; same key profile (golden's per-use struct typespec copies) | no | 1204/1098 | same | |
| ff_reset_loop_named_pattern_cfg_index (u) | LHS null at the elaborated child module_inst u_child (a vector of the instance) | not decoded; keys led by enum_const ^enum_typespec 96, typespec_member 64 (golden's per-use enum/struct copies) | no | 722/660 | same | |
| genscope_packed3d_indexed_partsel (u) | LHS null at the top module_inst's parameter W (ours writes a typespec golden leaves out) | not decoded; keys led by golden's 100 unparented generate-scope param_assigns with int_typespecs (pass 700's residue "the fold inside an indexed part-select") | no | 890/886 | same | |
| genvar_param_slice_by_struct_array_member (u) | the package parameter's value: golden keeps operation 33 (a concat of tagged patterns), ours folds it to a 200-bit BIN constant | a fold golden does not do (pattern-valued concat) | no | 730/712 | same | |
| param_genscope_localparam_elem_override (u) | a generate-scope localparam's value: golden keeps operation (`{...}` with a bit_typespec), ours a folded UINT constant | same family (a fold golden does not do) | no | 910/846 | same | |
| param_packed_3d_elem_override (u) | the child override `INIT[1][2]`: golden keeps the var_select (the brief's known Surelog bug: an element select of a multi-dimensional packed parameter does not fold), ours a folded `2'b01` | Surelog leaves a 2-D packed element select unfolded in an override | no | 1029/965 | same | |

The far rows (700 to 1400 keys) were read to their first divergence and
their key profile only; the three-deep chain with scratch builds the brief
asks for was not delivered for them (see "What is left").

## Laws

### § pkgSubOwnBoundRef705 (`R11U705_PKGSUBBOUND_OFF`, TypeEmit.cpp, the § patDefBoundPkgParamSubst arm of makeTypespec)

Inside a subroutine of a package (a local, a formal, the return, a task, a
static function, a begin-block local), a packed_array_typespec bound
`N-1` or `N` that names a parameter of that same package is not
substituted by the parameter's value: golden keeps `ref_obj N` bound to the
parameter's param_assign Rhs constant of the view being written
(`pkgParamDefRhs`). A parameter imported from another package keeps the
substitution (b08), and so does a module function over an imported
parameter (b07). The range is recorded (`pkgSubBoundRng705`) for the
variable's copy.

### § pkgSubVarBoundCopy705 (`R11U705_PKGSUBVARBOUND_OFF`, TypeEmit.cpp makeEnumArrayVar; TaskFuncEmit.cpp at law 687's two sites)

A package subroutine's local or return over such a recorded range takes the
packed_array_var form (law 687's struct element, law 554's enum element)
with a copy of the typespec's bound: its references are named
`<variable>::<name>` and keep their binding. This lifts law 687's named
abstention `pkgOpBound687` where the bound came from the law above
(687's README: "golden writes the bound as an operation over a ref_obj
bound to the parameter's value there, which neither form writes").

### § pkgRetArrAtType705 (`R11U705_PKGRETLOC_OFF`, TypeEmit.cpp, law 152's leaf-location test)

A function's return variable has a linked declared type with no syntax of
its own, so law 152's "bare-written package leaf keeps the span" test read
no syntax and left the return's packed_array_typespec (and with it the
return variable) unlocated. Golden locates them at the return type
(b24 4:22-4:31, b05, b25); the written return type stands in.

### § caseBCastNoBail705 (`R11U705_CASEBNOBAIL_OFF`, ModuleEmit.cpp, law 109's pattern assembler)

Law 109 stops giving members the member's width after the first member
with a void cast (the assembler's bail). Since § spDottedCastBinKeepsOp700
a CASE B cast (the struct parameter's value is a struct_var) is an
operation over a logic_typespec, not a void cast: golden gives every
member its width (StructParamFuncBodyFieldCompare M_SW vpiSize 64; cb/c01
Z vpiSize 16). Only that cast is taken out of the bail search; law 700's
switch also turns this off.

## Grid and coverage

`cases/pb` (both modes, default and `-elabuhdm`/`--elabuhdm`): 32 cells.
Golden differs from the base in 25; this binary reads 19 of them
STRICT_EQUAL in both modes (b02 b05 b08 b09 b10 b11 b12 b13 b14 b15 b20 b21
b24 b25 b28 b29 b30 b31 b32); 6 are residues (b16 qualified, b18 package
typedef, b19 package variable, b22 initialized local, b26 operation-valued
parameter, b27 class method), none moved away from golden (b22 76 -> 46,
b26 76 -> 34 dump lines; b16 b18 b19 b27 unchanged). The 7 controls equal on
the base stay byte-identical (b01 b03 b04 b06 b07 b17 b23). Axes: local,
formal, return, task, static, begin block, localparam, untyped unsized
parameter, plain bound, enum and struct element, other-package import,
module import, wildcard import at the call, two instances, generate-for of
three, generate-if instance, class method, qualified bound.

`cases/cb`: 5 cells (case B one, two, three members, two instances; case A).
None is equal on the base or after (the case-B builder keeps other base
differences); the law moves c01 c04 c05 toward golden (one size each),
c02 c03 unchanged. Probe cells tests/probe/r11u109repro/grid/f1 b01-b04 move
from CMP_FAIL to STRICT_NOTEQUAL; every other f1 cell and every pass-700 SC
cell is byte-identical.

Object check (lcobjects.sh over pb both modes, cb, the 109/700 cells): no
FLAG, idnew empty everywhere. `R11U705_OFF=1` gives the pristine bytes on
all 41 cells.

## Predicted movers (written before the gate)

- uhdm2rtlil func_struct_array_member_cond_write, default and testflags:
  CONVERSION to EQUAL.
- surelog StructParamFuncBodyFieldCompare, both modes: CMP_NOTEQUAL ->
  STRICT_NOTEQUAL (an improvement, not a conversion).
- probe: the new pass-705 cases (fresh, EQUAL); r11u109repro/grid/f1
  b01_casts b02_shl b03_x32 b04_dec CMP_FAIL -> STRICT_NOTEQUAL.
- any other suite row with a package function whose local, formal or return
  is a packed array of a package typedef over that package's parameter
  (OpenTitan-style package helpers in Earlgrey/ibex rows) may move toward
  golden; sv-tests not run by the implementer (no target there; such
  package helpers are rare in sv-tests).

## What is left

- StructParamFuncBodyFieldCompare: strict divergences in the package
  struct typedef's vpiExpr constants (golden's per-substitution clones),
  `INT`'s member ref names, a walk depth difference at the M_SW cast.
- ParamSubstituteComplex: the concat fold of `&&`/`||` operands (pairs not
  built).
- The seven far rows: first divergence and key profile only (table above).

## Gate (implementer: probe, surelog, uhdm2rtlil; sv-tests and downstream not run)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: `regressions=0 conversions=0 changes=4 only-fresh=26 only-committed=0`;
  CHANGE r11u109repro/grid/f1 b01_casts b02_shl b03_x32 b04_dec NOT_EQUAL ->
  STRICT_NOTEQUAL; the 26 fresh pass-705 cases all equal.
- surelog: `regressions=0 conversions=0 changes=2`; CHANGE
  StructParamFuncBodyFieldCompare default and testflags CMP_NOTEQUAL ->
  STRICT_NOTEQUAL.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`; CONVERSION
  func_struct_array_member_cond_write default and testflags.

Every mover was predicted; no unpredicted mover.

## Content scan (gate against the control sweep of 3c5079466)

79 pairs moved in content: the 26 fresh probe cases, the 4 r11u109 f1
cells, the 4 mover rows above, and 45 rows that read NOT_EQUAL at a
`__FILE__` path (the ibex and prim_lfsr_perm uhdm2rtlil rows, both modes;
ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM). The pristine binary
rerun on each of those 45 rows' own command line in this worktree reads
STRICT_EQUAL (`--canon-fullname 2`) to the gate's database in all 45: the
pass did not touch them. No open row moved.
