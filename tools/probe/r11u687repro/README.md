# Pass 687 (implementer): packed arrays of named types

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Key distance = (golden-only keys, ours-only keys) of the idlist key
(kind, name, line:col, parent kind, parent name), before (base eaced6b41)
and after (this pass's binary); `default` / `testflags` are the gate's two
modes of the row.

| Test | What differs (first divergence) | Where / view | Cause | Taken | default before -> after | testflags before -> after |
|---|---|---|---|---|---|---|
| block_local_packed_struct_array_dyn_write | a block local `slot_t [N-1:0] slots` has a logic_var element (golden struct_var); the written `slots[s].key[j][c*W +: W]` is a named indexed part select (golden ref_obj `key` + an unnamed var_select) | always_comb local, written hier_path; both listings | element kind from the element typespec; base-selected element write spelling | yes: § structElemLocalVar687, § lvBaseSelElemRangeVarSel687 | 44/12 CMP -> 26/8 STRICT_NOTEQUAL | 44/12 -> 26/8 |
| dyn_elem_member_slice_compound_write | the written `key_slots_d[s].key[j][cnt*W +: W]`: as above | written hier_path | base-selected element write spelling | yes: § lvBaseSelElemRangeVarSel687 | 34/12 CMP -> 24/8 STRICT_NOTEQUAL | 34/12 -> 24/8 |
| func_struct_array_member_cond_write | a package function local `s_t [NumPart-1:0]` has a logic_var element (golden struct_var) | package function local | element kind | partly: the element (§ structElemLocalVar687 on the return/local through the fallback); the symbolic bound `NumPart-1` (golden an operation whose ref_obj is bound to the parameter's value, typespec located 15:22, ours folded at 0:0) is not taken (also pf/p05 on the base for an enum element) | 31/23 -> 23/19 | 31/23 -> 23/19 |
| param_dyn_elem_select | a localparam typed by a package enum-array typedef: golden a deep packed_array clone, ours a logic_typespec (module typedef: our int_typespec fallback in makeParamTs) | localparam typespec | parameter typespec of a packed array of a named type (grid lp: every cell fails on the base; pass 646's residue EA/ea03, ea17) | no: the parameter typespec builder, too wide for this pass | 43/6 -> 43/6 | 43/6 -> 43/6 |
| relayed_typeparam_dependent_default | a port `rule_t [NoRules-1:0]` with a RELAYED type parameter: ours an empty logic_typespec | definition listing | type parameter relaying (grid tp: all 8 direct cells already equal) | no | 30/7 -> 30/7 | 30/7 -> 30/7 |
| TypeParamMemberAccess | a struct member `entry_t [3:0] sbe` in the definition listing: golden the type parameter default (logic_typespec + element), ours the instance override | definition listing | type parameter default against override (pass 686's family: one struct of a type parameter) | no (not ours) | 21/36 -> 21/36 | 27/36 -> 27/36 |
| struct_unpacked_array_member_genvar | genvar-indexed unpacked struct array member in a generate scope | generate scope | generate scope fold | no | 58/2 -> 58/2 | 58/2 -> 58/2 |
| StructParamFuncBodyFieldCompare | struct parameter field read in a function body | function body | struct parameter fold (pass 683/684 family) | no (not ours) | 31/33 -> 31/33 | 31/33 -> 31/33 |
| typedef_packed_alias_elem_dyn_row_select | `$unit` typedef clones and port actual operations | $unit typedef, port actual | $unit typedef clone | no | 8/26 -> 8/26 | 8/26 -> 8/26 |
| packed_struct_array_member_read | an input port of a packed array of a package struct: golden packed_array_net + struct_net, ours a var; `$bits` hier_path items | port | net kind of a struct-array port | no | 26/9 -> 26/9 | 26/9 -> 26/9 |
| elem_copy_field_write_alias | a struct clone in a tagged pattern, a constant parent | pattern | outside the family | no | 20/1 -> 20/1 | 20/1 -> 20/1 |
| foreach_typeparam_packed_array_elems | type parameter packed array in foreach | type parameter | type parameter family (686) | no | 47/19 -> 47/19 | 47/19 -> 47/19 |
| BitsSelectedPrimaryGenvar | `$bits` of a selected primary in a generate | generate scope | generate scope fold | no | 48/14 -> 48/14 | 56/14 -> 56/14 |
| ClassAliasScopeType | class-scoped typedef | class scope | pass 686's class-scoped typedefs | no (not ours) | 23/10 -> 23/10 | 24/11 -> 24/11 |

Remaining in the two rows the pass moved: package parameters folded into a
select bound (constant parented at the param_assign with int_typespec
clones in golden; the same residue without the element select, hp/h21 on
the base), the import_typespec parent and copy, and constants of a pattern.

## Laws

### § structElemLocalVar687 (R11U687_STRUCTELEMVAR_OFF)

src/TypeEmit.cpp (`structElemWritten687`, `structElemVar687`,
`makeEnumArrayVar`), src/StmtEmit.cpp (block local), src/TaskFuncEmit.cpp
(function local, tf-item local, return, `pkgOpBound687`).

A subroutine local, a block local or a function return written `t [d] v`,
`t` a bare typedef name of a packed struct, one packed dimension: golden's
packed_array_var has a range and a struct_var element (ref_typespec to the
struct typespec, named by the variable), where the base wrote a logic_var
element (or no array form). Surelog: `compileVariable`'s
packed_array_typespec arm, the element from UHDM's
`getSimpleVarFromTypespec` of the element typespec.

### § lvBaseSelElemRangeVarSel687 (R11U687_LVELEMRANGEVARSEL_OFF)

src/ExprEmit.cpp (the written base-selected member path, beside the pass
634 split and taking over pass 652's abstention on this shape).

A written path `a[i].m[j][range]` (part select or indexed part select):
golden writes the member as ref_obj `m` (full name the dotted text up to
it) and the element select and the range as the two indices of ONE
unnamed, unlocated var_select whose full name is the path's (rendered)
name; references inside are named through it.

Clauses and pairs: CLAUSES.

## Grid coverage

Grids under tools/probe/r11u687repro/cases (residues, controls and the
grids of causes not taken: lp, pa, tp, im) and
tests/probe/r11u687repro/cases (39 cells, strictly EQUAL in both listings).
105 cells, both modes (default and `-elabuhdm`):

- golden differs from the base: 77 cells;
- this binary strictly EQUAL where the base was not: 39 cells (both modes),
  plus f13 and hp/h14 in the elaborated mode only;
- regressions (base equal, ours not): 0;
- cells with a key above both golden's and the base's count
  (lcobjects FLAG / idnew): 0 in both modes.

Residues by cause: union element (b03 f02), qualified name (b04 f05), two
dimensions (b05 f04), alias typedef (f10), vector typedef element (b10:
golden logic_var, the base's other difference), generate-scope process
(b07 b20 b22 b23), package subroutine bound operation (pf p01 p02 p03, p05
enum on the base), return clone layer in the definition listing (f13), two
element selects (hp/h11), package parameter fold in a range bound (hp/h19,
the same as hp/h21 on the base), a generate-scope write's base binding in
the definition listing (hp/h14).

Parent records (strictcmp --parent 3) rise only in cells that were not
equal on the base: el/b08 el/f06 (an imported typedef: the base's
packed_array_typespec element binds the package's struct_typespec where
golden binds the module's copy; plus the import_typespec parent) and
hp/h19 (the package parameter residue).

## Predicted movers (before the gate)

- probe stage: the 39 new cases EQUAL; no row leaves EQUAL.
- surelog / uhdm2rtlil stages: no row converts to EQUAL.
  block_local_packed_struct_array_dyn_write and
  dyn_elem_member_slice_compound_write move from CMP_NOTEQUAL to
  STRICT_NOTEQUAL in both modes; other open rows with a block or function
  local of a packed struct typedef array, or a written `a[i].m[j][range]`,
  may move in content only. regressions=0 in every stage.

## Gate (stages probe, surelog, uhdm2rtlil; exit 0)

    probe:      regressions=0 conversions=0 changes=0 only-fresh=39 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=4 only-fresh=0 only-committed=0

The 39 fresh probe rows are this pass's cases, all EQUAL. The four
changes are the predicted ones: block_local_packed_struct_array_dyn_write
and dyn_elem_member_slice_compound_write, CMP_NOTEQUAL -> STRICT_NOTEQUAL,
both modes.

## Content scan (against the control sweep of eaced6b41)

51 pairs not STRICT_EQUAL by content. 4 are the gate's changes. 45 (the
ibex and prim rows of uhdm2rtlil, and five surelog UVM rows in both modes)
are STRICT_EQUAL to the base binary rerun on the same command line from
this checkout: the checkout path, not content. The remaining 2 are
func_struct_array_member_cond_write in both modes, a target: read against
golden it moved toward golden (golden-only keys 31 -> 23, ours-only
23 -> 19; the local's struct element). No open row moved away from golden.
