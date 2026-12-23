# Pass 673 (r11u673repro) — implementer

Base 74979d4c1. Grids: `cases/N`, `cases/V`, `cases/T` here (residues) and
under `tests/probe/r11u673repro/cases/` (the strictly EQUAL cases, each with a
`LAW` file). Clauses: `CLAUSES`. LHS / golden = Surelog v1.96; RHS = ours.

## Table by cause

| cause | law (switch) | targets | grid |
|---|---|---|---|
| a `$unit` subroutine's STATEMENT call: arguments bind | `§ unitStmtCallArgBinds673` (`R11U673_UNITCALLARG_OFF`) | void_func_call_in_case_arm (u, both modes) | N: 38 of 38 cells STRICT_EQUAL in both modes (31 CMP_FAIL on the base) |
| packed-array formal over an imported package typedef: element binds the elaborated twin | `§ formalPkdElemTopTwin673` (`R11U673_FORMALELEMTOP_OFF`) | void_func_call_in_case_arm (u) | V: 18 of 27 STRICT_EQUAL both modes; v01/v03/v04 convert, v02/v05/v10/v11/v12/v19/v20/v25 lose their parent diffs; 9 residues |
| `type(...)` as an expression operand is an operation vpiTypeOp | `§ typeOpOperation673` (`R11U673_TYPEOP_OFF`) | TypeOperatorExpr (s, both modes) | T: 36 of 46 cells STRICT_EQUAL both modes; 10 residues |
| `type(a) == type(b)` folded to a constant when both sides compile | `§ typeOpEqualityFolds673` (`R11U673_TYPEOPFOLD_OFF`, also off with `R11U673_TYPEOP_OFF`) | TypeOperatorExpr | T t30-t38, t46-t49 |
| a bare `$root` argument of a system call is an unbound ref_obj | `§ rootArgBare673` (`R11U673_ROOTARGBARE_OFF`) | TypeOperatorExpr | T t01, t03, t05 convert; t02, t04 stay equal |

## The laws

**§ unitStmtCallArgBinds673** (ExprEmit.cpp, beside § unitSubCondWindowBinds542).
Surelog's compileTfCall parents a statement call to its scope before it
compiles the arguments (CompileHelper.cpp:4997 / :5004), so bindVariable's
climb from an argument reaches the subroutine's io_decls and binds; the same
call in expression position stays bare. The window shares § 542's dead ends:
for body / case item (ctrlBodyDepth28), named-block local and `$unit`
variable (evCtrlBindSym108), cast operand, plain concatenation operand,
indexed part-select base. Coverage: every N cell.

**§ formalPkdElemTopTwin673** (TypeEmit.cpp, packed-array element of a
formal). When a package typedef has an elaborated twin (pkgTopTypedefTs, made
by a scalar formal of the same typedef elsewhere) the element of a
packed-array formal written in an importer binds the twin, as the scalar path
already does. Abstains in the typedef's own package (v09, golden keeps the
def). Residues: v06/v07 (qualified `p::S [1:0]`: golden's packed_array is
unlocated), v13 (return type), v14/v26 (a local `S [1:0]`: golden struct_var
element, ours logic_var — first divergence before the law), v15 (2-dim:
endcol), v16 (typedef of typedef), v22 (generate), v24 (packed+unpacked).
v08 keeps one parent diff (q's def view), v21 two (import_typespec);
neither is read by the gate's comparators.

**§ typeOpOperation673** (ExprEmit.cpp TypeReference case, helper
`typeOpOperandTs673`; StmtEmit.cpp case-item parenting). Surelog v1.94
(bfefcc6116) compileTypeOperator (CompileExpression.cpp:7924): operation
vpiOpType 81 at the `type(...)` span, one ref_typespec operand at the same
span when compileTypespec answers. Measured on T: keyword / integer type —
fresh typespec at the inner type span (literal bounds only); typedef name —
the typedef's typespec; type parameter — no operand; unsized integer literal
— unsigned int_typespec, real literal — real_typespec, at the type(...)
span; operation / select / member — no operand. A type-operator case item is
parented at the enclosing scope (t40 against t52's constant item).
Abstains (keeps § typeRefExprIsTextRef401's ref_obj): a variable / net /
parameter name (golden binds the declaration typespec of a keyword-typed
variable, nothing for a typedef-typed one or a parameter: t16, t23, t24,
t27, t29, t45), a non-literal range bound, a macro-expanded operand.
Residues t42 (continuous assignment: golden's elaborated copy drops the
operands), t43 (generate-if condition).

**§ typeOpEqualityFolds673** (ExprEmit.cpp BinaryOp). Surelog's
foldTypeEquality (CompileExpression.cpp:8252): `==`, `!=`, `===`, `!==`
between two type operators that both compile become UINT:1 / UINT:0, size 1,
decompile "1" / "0", spanning left start to right end; equal = same UHDM
kind, same signing, same width (range direction ignored: t46). A type
parameter on either side (t30, t36): no fold. When either side abstains the
whole equality keeps the base's objects (counter typeOpHold673), so no
half-converted equality is written (t37 residue). Residue t39: a
localparam initializer (slang folds first; golden's constant carries a
ref_typespec).

**§ rootArgBare673** (ExprEmit.cpp ArbitrarySymbol arm). A bare `$root`
argument of a system call (`$coverage_control(1, 2, 3, $root)`) is golden's
unbound ref_obj `$root` (paDollar_root arm, CompileExpression.cpp:2369 /
:4552); the base minted an implicit logic_net for it. `top` there (t02)
still binds the implicit net.

T t44 keeps one parent diff (int_typespec of `.T(int)` parented at the
type_parameter in golden): pre-existing on the base, shown without any type
operator by t51 (equal on base and patched, same parent diff).

## Targets not taken

- unit_typedef_var_shadow (u): Surelog quirks: `$unit` x takes the module's
  T, `$bits` kept, cont_assigns missing. slang is right by the LRM.
- unit_struct_member_pkg_type (u): golden's member type is an
  unsupported_typespec `DataPath` (the imported typedef unresolved) and `r`
  a struct_var where ours writes a struct_net: a Surelog defect.
- MultiDimParamFuncCall (s): constant-function fold tail (passes 651, 668).
- struct_member_typeparam_array (u): passes 647 / 653 ground.
- typeparam_relay_member_range (u): tail of passes 637 / 652 / 661.
- instance_array_port_slice (u): pass 662 residue K/J (generate bounds).

## Predicted movers (written before the gate)

- uhdm2rtlil void_func_call_in_case_arm default and testflags: CMP_NOTEQUAL -> EQUAL.
- Surelog TypeOperatorExpr default and testflags: CMP_NOTEQUAL -> EQUAL.
- sv-tests chapter-6/6.23--type_op_compare.sv: DIFFERENT -> EQUAL (measured by
  hand: STRICT_EQUAL 213 objects; the sv-tests stage is not run by this pass).
- Possibly other `$unit` subroutine rows with statement calls (law 1) and
  rows with packed-array formals over imported package structs (law 2):
  toward golden only, read in the content scan.
- No probe case of an earlier pass: the 105 probe cases with `type(` are
  byte-identical pristine against patched in both modes.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` through heavy.sh on the
frozen final binary (one run):

- probe: EQUAL=47021 NOT_EQUAL=632 SLANG_FAIL=1 STRICT_NOTEQUAL=2314 (of
  49968); regressions=0 conversions=1 (v11u408repro VT/vt02 NOT_EQUAL ->
  EQUAL: a `$unit` task's statement call `inner(o)`, § unitStmtCallArgBinds673)
  only-fresh=92 (this pass's cases, all EQUAL).
- surelog: regressions=0 conversions=3: TypeOperatorExpr default and
  testflags CMP_NOTEQUAL -> CMP_EQUAL; FuncArrayFormalMember testflags
  STRICT_NOTEQUAL fullname -> CMP_EQUAL (§ formalPkdElemTopTwin673: a packed
  formal `op_t [3:0]` over an imported package struct; not predicted by
  name, inside the law's predicate).
- uhdm2rtlil: regressions=0 conversions=2: void_func_call_in_case_arm
  default and testflags CMP_NOTEQUAL -> CMP_EQUAL.
- The sweep's exit status was 1: its law-index check read tests/LAWS.md
  stale, because this README was written after `law_index.py` ran (the
  index lists the pass directory). Regenerated; `--check` reads current.
  The stages were not rerun.

Content scan against the control (74979d4c1): 164 pairs moved. The UVM
rows, Tnoc, the ibex rows and prim_lfsr_perm are path noise (the control ran
in another checkout; `__FILE__` text): the pristine binary run in this
checkout writes the same database as the final one (strict-equal, Tnoc
byte-identical). Moved by the laws: the targets above, FuncArrayFormalMember
(both modes) and 21 probe cases of earlier passes, every one toward golden
with no key beyond golden and the base: r11u155 FN n01-n10, v11u155 FN d01-
d08, r11u162verify dfn d01/d02, v11u152 KP p03 / KY y03, r11u236 E e11,
v11u236 C c03 (parent differences against golden down, e.g. FN n01 9 -> 5,
C c03 39 -> 24), v11u408 VT vt02 (converts), v11u304 VN vn38 / vn39 (still
CMP_FAIL, golden diff unchanged in size; the element of q::rd2's formal now
binds the q twin of pk::el_t, the shape of V v08 where golden agrees).

No independent verifier has run on this pass yet.
