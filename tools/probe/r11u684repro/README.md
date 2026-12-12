# Pass 684 (r11u684repro) — implementer

Family: struct and array parameters valued by assignment patterns, their
overrides and selects. Base 54e847917. Grid `cases/P` (a package struct
pattern parameter whose member reads a parameter, in every view it is
written) and `cases/O` (the same parameter as an override of a child's
bit-vector formal), both modes. `grid.sh OUT PRISTINE PATCHED CASE_DIR...`
runs a grid. Direction: LHS / golden = Surelog; RHS = ours.

No independent verifier ran on this pass yet (implementer only).

## Table by cause

Key distance = keys (kind, name, line, parent kind) of either database not
in the other, default mode / test-flags mode, before -> after.

| Target | Suite | Before | After | Cause | Taken |
|---|---|---|---|---|---|
| reordered_pattern_param_override | u | 151 / 151 | 55 / 55, STRICT_EQUAL both modes | D1-D5 below | yes |
| ParamUnpacked2DDefault | s | 79 / 93 | 79 / 93 | function-local `map_t ret` (golden ref_var, ours packed_array_var) and golden's implicit logic_net `ret`; the 2-D `'{default:{..}}` expansion to array_expr with vpiOverriden (pass 680's ground); the constant-function fold of the table (golden's evaluator) | no |
| param_2d_unpacked_default_map | u | 128 / 128 | 128 / 128 | the same causes as ParamUnpacked2DDefault | no |
| StructParamPatternInitCast | s | 79 / 79 | 79 / 79 | `Cfg.XLEN'(1)` in the elaborated INT pattern: ours a constant of size 1000000 UINT:0, golden a cast operation (op 67) with a logic_typespec [63:0]; Cfg typespec clones in the unreached tail | no |
| StructParamPatternChildOverride | s | 109 / 109 | 109 / 109 | the same Cfg.XLEN cast; the child's INT typespec (golden logic_typespec 7:38, ours the struct_typespec) | no |
| ParamSubstituteComplex | s | 95 / 95 | 95 / 95 | golden folds `{XFVEC && XF8, ...}` to a size-5 BIN constant without typespec; ours keeps the concatenation by the older RULE 4 (r9psc) | no (an older law's rule; a new law needs its own grid) |
| GenForStructParamBound | s | 87 / 85 | 87 / 85 | tail typespec clones; the cmp head a ref_typespec under the constant 10:39 (int_typespec 8:27) | no |
| struct_param_member_bit_select | u | 151 / 151 | 151 / 151 | a package struct parameter valued by a function call: golden folds it to the op75 of constants, ours keeps the func_call and the member's concatenation | no |
| pkg_struct_param_default_const_function | u | 159 / 159 | 159 / 159 | golden folds `assign w_o = ...` to a constant typed by the int_typespec 28:5, ours keeps the expression; a constant under the op75 34:19 we parent and golden does not | no |
| PackedEnumArrayPattern | s | 142 / 142 | 142 / 142 | not read to its head this pass | no |
| array_var_elem_copy_field_write | u | 86 / 86 | 86 / 86 | outside the family; not read to its head | no |
| lrm_package_export | u | 96 / 96 (strict name) | 96 / 96 | the alias name of the cloned formal typespec 6:32 in the call argument `inc(a)`: golden `nib_t` 4:11, ours `base_pkg::nib_t`; not short | no |

The objects of reordered_pattern_param_override that differed on the base,
each one a cause that the P and O grids isolate:

- D1: the elaborated package `pk`, which keeps the tagged tree (no qualified
  read of the parameter elsewhere). The member `cause: DBG_CAUSE_NONE` is, in
  golden, a copy of the parameter's Rhs constant (its decompile, value and
  typespec reference) parented at that parameter's param_assign. Ours was a
  parentless BIN constant. Law § pkgPatMemberParamClone684.
- D2: the module's definition-listing copy of the imported parameter. The
  same member is, in golden, a copy at the member value's span, parented at
  the tagged_pattern, with a module-named typespec reference. Ours handed back
  the package parameter's own Rhs (its declaration's span, parented at its
  param_assign). Law § impCopyMemberParamClone684.
- D3: in the same module copy, the `default: '0` value constant is parented
  at its tagged_pattern in golden and bare in ours. Law
  § impCopyDefaultValueParent684.
- D4: in the elaborated flat op75, the member constant's typespec reference
  binds, in golden, the parameter's own located int_typespec. Ours bound law
  red81's unlocated mint, or nothing for a typed parameter. Law
  § pkgPatFlatMemberParamTs684.
- D5: the child override `child #(.RV(DCSR_RESET_VAL))` with a `bit [31:0]`
  formal. Golden keeps law bitRangeOvPatReorder663's reordered op75; ours
  folded it to a 32-bit constant, because law 663 abstained on a member that
  reads a parameter (its residue o44). Law § bitRangeOvPatParamMember684.

## The laws

Each law has a `// § <name>684` comment at its site and a switch
`R11U684_<X>_OFF` (`lawOn(684, ...)`).

### § pkgPatMemberParamClone684 (src/ExprEmit.cpp; R11U684_PATMEMBERCLONE_OFF)

**Rule.** Take the ELABORATED package listing that keeps a struct pattern's
tagged tree. There, a member value that reads a parameter of the same package
is a copy of that parameter's Rhs constant: value, decompile, size and
constant type, plus a typespec reference to the Rhs's own actual typespec. The
copy is parented at the parameter's param_assign and sits at the member
value's span.

**Surelog's source.** getValue's param_assign arm returns
`clone_tree(param->Rhs())` (CompileExpression.cpp). This is the same road law
pkgPatParamRefCloneRhs568 found for the definition listing.

**Typespec binding.** The reference is bound when the design is finished, in
finish241 after law 568's drain, from the Rhs that the parameter's
param_assign holds at that point. A copy made at the site also takes that
Rhs's size, so an unsized `5` keeps size 32 and UINT.

**Pairs.** p10/p20 (a parameter-read member against a literal), p12/p10
(typed against untyped typespec), p18/p13 (an unsized Rhs keeps 32 and UINT).

**Abstentions.** A parameter of another package (o11), a cast (o09), and an
Rhs that is not a constant.

### § pkgPatFlatMemberParamTs684 (src/ParamEmit.cpp; R11U684_PATFLATMEMBERTS_OFF)

**Rule.** In the ELABORATED flat op75 of a struct pattern written in a
package, a member constant that reads a same-package parameter carries a
reference to the typespec of the parameter's Rhs. This covers the package's
elaborated listing and a module's elaborated copy. For a typed parameter the
reference binds the declared type; for an untyped one it binds the
parameter's own located int_typespec, not law red81's unlocated mint. Bound
by the same drain.

**Pairs.** p01/p21 (against a literal), p02/p01 (untyped against typed).

**Abstention.** Another package's parameter: golden writes no typespec there
(o11).

### § impCopyMemberParamClone684 (src/ExprEmit.cpp; R11U684_IMPMEMBERCLONE_OFF)

**Rule.** Take the module's definition-listing copy of an imported package
struct parameter that keeps its tagged tree. There, a member that reads a
parameter of that package is a copy of the parameter's Rhs at the member
value's span. The copy is parented at the tagged_pattern, and its typespec
reference is module-named and bound to the Rhs's actual. The law fires only
where the handed-back object stands away from the member value, that is, where
it is the parameter's own Rhs.

**Pairs.** p13/p22 (against a literal), p14/p13 (typed against untyped).

### § impCopyDefaultValueParent684 (src/ExprEmit.cpp; R11U684_IMPDEFAULTPARENT_OFF)

**Rule.** The same module copy parents its `default:` value constant at the
tagged_pattern, as the member setters' import arm already does for every
member. The package's own listings leave it bare.

**Pair.** p17/p16.

### § bitRangeOvPatParamMember684 (src/ParamEmit.cpp; R11U684_OVPATPARAMMEMBER_OFF)

**Rule.** A member valued by a bare read of a PACKAGE parameter no longer
stops law bitRangeOvPatReorder663. Golden keeps and reverses the op75 there
as for a literal member. The member is the copy above, and its typespec is
§ pkgPatFlatMemberParamTs684's.

**Pair.** o01/o05 (a logic formal folds, which is law 663's boundary; it holds
with a parameter-read member).

**Abstentions.** A module parameter (o06) and a read inside a cast (o09).
Golden reorders in both; the base's fold is kept.

Clause table: `CLAUSES`.

## Grid coverage

Cells: 29 P/O cases plus law 663's o44, each in both modes, 70 cells in all.

- Cells where golden differs from the base: 25 cases (50 cells).
- Cells our binary reads STRICT_EQUAL: 29 cases (58 cells), including
  law 663's residue o44, which this pass converts.
- Still not equal:
  - p06/p07, a 72-bit struct. Golden flattens the elaborated package; ours
    keeps the tagged tree. This is a width rule of its own, unchanged.
  - o05: the span of a logic formal's folded constant, as on the base.
  - o06 and o09: abstentions.
  - o11: moved toward golden (199 -> 118 keys); the remainder is the
    definition listing's ref_obj `p::q::QV` where golden folds.

**Object check** (lcobjects.sh, idnew, strictcmp `--parent 3`), both modes:

- Unreached objects added: none.
- Parent records: none rose in a cell that was equal on the base.
- p02/p08/p11 show go 7 -> 8. The base's unlocated law-red81 int_typespec
  mint (gone now, oo 3 -> 0) had a range child that matched one of golden's
  four unreached int_typespec clones by key. Golden's tail holds four such
  clones and ours two, which is an existing tail cause.
- o03/o04/o10 show `idnew` = 1 (`ref_typespec ^operation`). The base already
  writes an unreached `ref_typespec (work@dut)` parented at the module copy's
  pattern op. Ours now also writes golden's reached reference under the
  override's op75, so the key count reads 2 against golden's 1. Golden parents
  its tail counterpart at a `parameter work@dut.RV` instead. No new object of
  our making.

## Residues

- P p06, p07: the 72-bit struct flattening rule.
- O o05: the logic-formal fold span.
- O o06: a module-parameter member.
- O o09: a cast member.
- O o11: another package's parameter.
- I i01: the nameless reference in an instance copy that feeds a generate
  condition (rule not found), as in StructPatternCompare and
  struct_param_compare_genif.
- I i03: the hier_path span; i02 and i06: other causes.
- The other targets, by the causes in the table above.

## Predicted movers

- reordered_pattern_param_override reaches STRICT_EQUAL in both modes (uhdm2rtlil stage).
- The probe stage gains this pass's 29 cases, all EQUAL.
- No other suite row converts. Content may move, toward golden, in open rows
  where a package struct pattern parameter has a member that reads a
  parameter of its own package, or where such a parameter overrides a
  bit-vector formal.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary
(byte-identical to the binary the grids above ran), exit 0:

- probe: EQUAL=48587 NOT_EQUAL=623 SLANG_FAIL=1 STRICT_NOTEQUAL=2292;
  regressions=0 conversions=10 changes=0 only-fresh=29 (this pass's 29
  cases, all EQUAL). The 10 conversions were not predicted. They are law 568
  verifier's cases v11u568repro VB x01 x08 x11 x15 x24 x25 x28 x29 x33 x40,
  each STRICT_NOTEQUAL file -> EQUAL. Each is the base's law-red81 unlocated
  int_typespec mint (no file) replaced by the parameter's own located
  int_typespec, by § pkgPatFlatMemberParamTs684, as on p02.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 changes=0:
  reordered_pattern_param_override, both modes, CMP_NOTEQUAL -> CMP_EQUAL
  (strict: equal), as predicted.

### Content scan against the base's control sweep

The scan read 92 moved pairs: 55832 STRICT_EQUAL, 49 NOT_EQUAL,
14 STRICT_NOTEQUAL and 3 RAW_STRICT_EQUAL, plus 29 ONLY_SWEEP (the new
cases). Leaving out the converted rows and the 10 VB cases, 26 rows remain.
Each was rerun with the base binary and the final one on its own command
line:

- 23 rows read STRICT_EQUAL between the two binaries, so they differ only in
  the checkout path inside a `__FILE__` string: the 15 ibex rows,
  prim_lfsr_perm, ApbSlave, MiniAmiq, Scoreboard, SeqDriver and SimpleUVM.
- uhdm2rtlil struct_array_param_pattern (both modes): 828 -> 820 keys, all
  toward golden. Four surplus constants at the parameter's param_assign
  (10:54, 11:54) are gone, and four of golden's tagged-pattern member
  constants (33:116 ... 39:116) are now written.
- surelog StructPatternCompare and uhdm2rtlil struct_param_compare_genif
  (both modes): this law now writes, on the member constant `sel: SeedInfoSel`
  of each instance's copy of the imported `IsolatedPageSel` (u0, u1), the
  typespec reference to the parameter's bit_typespec. Golden holds it there
  too; the base wrote none.
  - Golden's reference is nameless; ours carries the instance name
    (`work@dut.u0`). The I grid shows the instance name in golden for an
    assign (i04, i05) and for a top-level generate condition (i06), but not
    for i01 and this row. The rule is not found; it is named as a residue in
    CLAUSES.
  - The key count reads +2 (1400 -> 1402, 1240 -> 1242). The base already
    held `ref_typespec ^constant` keys above golden's count elsewhere, so
    golden's two objects, now written, add to the surplus by key. uhdm-cmp's
    report is unchanged.
  - Switch R11U684_PATFLATMEMBERTS_OFF restores the base's output there. This
    is the one point a verifier should judge.

### I grid (instance copies, after the gate; not in the gate)

Cells i01-i06 under `cases/I`, a non-top module importing the package, both
modes:

- i04 (assign reads the parameter) and i05 (assign reads a member) read
  STRICT_EQUAL; the base was CMP_FAIL.
- i01 reads STRICT_NOTEQUAL fullname, the residue above; the base was
  CMP_FAIL.
- i03 (qualified read in the generate condition) reads STRICT_NOTEQUAL endcol,
  the hier_path's span, another cause; the base was CMP_FAIL.
- i02 and i06 stay CMP_FAIL for other causes: i02 is unchanged, i06 moved
  383 -> 349 keys.

They stay in tools/probe as evidence, because the gate ran before they
existed.
