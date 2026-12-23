# Pass 695 (implementer): packed arrays of named types, pattern copies of struct parameters

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Key distance = (ours-only keys / golden-only keys) of the idlist key (kind,
name, line:col, parent kind, parent name), before (base 298373ca6) and after
(this pass's binary). `default` and `testflags` are the gate's two modes; for
the uhdm2rtlil rows both use the same command line and read the same.

| Test | What differs | Where / view | Cause | Taken | default before -> after | testflags before -> after |
|---|---|---|---|---|---|---|
| packed_typedef_elem_select | a package `typedef ele_t [N] T` used by a module: ours binds a bare per-use `T` copy (LAW S) where golden binds the one listing object; the object's range parent | module variable, net, port; both listings | package typedef of a named typedef with a packed dimension | yes: § pkgNamedDimsTdNoLawSCopy695, § pkgNamedDimsRangePhantom695 | 10/4 CMP -> 0/0 STRICT_EQUAL | same |
| elem_copy_field_write_alias | the copy of a struct parameter that is a `'{default: D}` item: golden binds a deep clone of the struct, ours the typedef | tagged pattern, elaborated | pattern copy of a struct parameter | yes: § patParamAggCopyClone695 | 1/20 CMP -> 1/1 STRICT_EQUAL | same |
| array_var_elem_copy_field_write | as above (five patterns, one clone each) | tagged pattern | as above | yes: § patParamAggCopyClone695 | 1/85 CMP -> 1/1 STRICT_EQUAL | same |
| typedef_chain_dims | `T [d] v` with T = `named [m]`: golden's elaborated variable drops the use's dimensions; a module-local alias clone as the element's actual | module variable | Surelog bug (IEEE 1800-2017 7.4.1/7.4.5; record outside the repository) plus a module-local alias clone | no (residue td/c02..c06) | 25/14 -> 25/14 | same |
| instance_array_port_slice | an instance array range in an unbraced generate-if makes an implicit net in the instantiated module | instance array | Surelog bug (IEEE 6.10, 27.5; record outside the repository) | no | 18/7 -> 18/7 | same |
| genfor_local_unpacked_array_pattern_assign | left-side binding in a generate scope | generate scope | pass 674's ground | no (not ours) | 7/5 -> 7/5 | same |
| genscope_fifo_dyn_write | packed array of a type-parameter element in a generate scope: golden puts the range on the logic_var with no typespec | generate scope | type parameter element in a generate scope | no | 7/5 -> 7/5 | same |
| struct_array_elem_pattern_assign | `2'(k)` folded in a pattern | pattern | evaluator fold, no rule found | no | 36/16 -> 36/16 | same |
| typedef_packed_alias_elem_dyn_row_select | `$unit` named-dims typedef: the first use's span, an unpacked element | `$unit` | `$unit` named-dims shape (un/u02, u05) | no | 26/8 -> 26/8 | same |
| func_const_table_packed_elem_select | a value fold of a package parameter; the import typespec's parent and copy | package function | fold plus pass 680's ground | no | 6/8 -> 6/8 | same |
| func_struct_array_member_cond_write | symbolic bound of a package function local | package function | not decoded this pass | no | 19/23 -> 19/23 | same |
| param_dyn_elem_select | a localparam typed by a package enum-array typedef: golden a deep packed_array clone | localparam typespec | parameter typespec of a packed array of a named type | no | 6/43 -> 6/43 | same |
| packed_struct_array_member_read | a port of a packed array of a package struct (net kind) | port | not decoded this pass | no | 9/26 -> 9/26 | same |
| param_default_pattern_packed_words | `'{default: RepWidth}` of a vector parameter; relayed to a child | parameter override | vector parameter pattern (sp/s12 shape) | no | 5/35 -> 5/35 | same |
| const_func_case_chain | a constant typespec ref of a function-case return | package function | not decoded this pass | no | 3/40 -> 3/40 | same |
| struct_unpacked_array_member_genvar | genvar-indexed member in a generate scope | generate scope | generate scope fold | no | 2/58 -> 2/58 | same |
| BitsSelectedPrimaryGenvar (Surelog suite) | `$bits` of a selected primary in a generate | generate scope | not read to a cause this pass | no | 14/48 | 14/56 |
| StructParamFuncBodyFieldCompare (Surelog suite) | a struct parameter's field read in a function body | function body | not read to a cause this pass | no | 33/31 | 33/31 |

## Laws

### § pkgNamedDimsTdNoLawSCopy695 (R11U695_F3NOLAWS_OFF)

src/ParamEmit.cpp (the FACE 3 builder of pass 111's package listing law),
src/TypeEmit.cpp (`bareScalarTypedefVarTs`), src/ModuleEmit.cpp
(`materializeDefNetTs`), state `namedDimsL695` in src/law/LawState.h.
Golden binds the one listing object L of a package `typedef ele_t [d] T` at a
module's every use of `p::T` (variable and definition net, port, procedural
write, one, two and three instances, both modes). The bare scalar-typedef
copy and the definition net's typedef copy are no longer made for it.

### § pkgNamedDimsRangePhantom695 (R11U695_F3RANGEPHANTOM_OFF)

src/ParamEmit.cpp. Golden parents L's range at an unreached packed_array_typespec
spanning the typedef's type (Surelog CompileHelper.cpp:710-719 compiles
`ele_t [d]` as a packed_array_typespec whose ranges the returned
logic_typespec shares), as the `$unit` form already writes. Measured by key
distance (range ^packed_array_typespec): 3 keys per cell.

### § patParamAggCopyClone695 (R11U695_PATAGGCLONE_OFF)

src/ExprEmit.cpp (inside the own-module parameter substitution of pass 545),
src/UhdmExporter.cpp (the clones are exempt from the left-side unparenting),
state `patAggClone695`. Surelog's getValue hands a pattern
`clone_tree(param->Rhs())` (CompileExpression.cpp:1144-1150); under
uniquifyTypespec UHDM's ref_typespec DeepCopy clones the typespec too. For a
parameter typed by a packed struct or union typedef of its own module, the
copy binds a fresh clone of the aggregate (typedef's name, the aggregate's
span, parent the copy's ref, no instance, member refs
`<ref>.<typedef>.<member>`, member typespecs parented at their refs, a module
enum member with its own enum copy).

Clauses and their cases: CLAUSES.

## Grid coverage (both modes)

Cases: tests/probe/r11u695repro/cases (all STRICT_EQUAL in both modes),
residues tools/probe/r11u695repro/cases.

- nd/pt (positions of a package `typedef ele_t [1:0] sh_t`): golden differs
  from the base in 13 of 15 cells; this pass gets 5 right (q01, q02, q07,
  q08, q13); the vector-typedef pair cells (q12, a02) stay equal; every other
  cell has fewer keys than the base.
- sp (struct parameter patterns): golden differs from the base in 16 of 19
  cells; this pass gets 8 right (s02, s06, s10, s13, s14, s17, s20, s21);
  s01, s05 and s09 are equal on both.
- Objects neither golden nor the base has (idnew): 0 in every cell, both
  modes; lcobjects flags none; parent records do not rise in any cell that
  was equal on the base.
- All three switches off: all 98 grid cells byte-identical to the base in
  both modes.

## Predicted movers (written before the gate)

uhdm2rtlil: packed_typedef_elem_select, elem_copy_field_write_alias,
array_var_elem_copy_field_write convert to EQUAL in both modes. No other
target row moves. Other rows that use a package `typedef <named> [d] T` in
a module or a module struct parameter as a `'{default: ...}` value may also
move toward golden; no row is expected to leave EQUAL.

## Residues

- Package named-dims typedef: struct member (q04), block local (q10),
  function (q03), generate scopes (q06, q11), package-internal uses (q05),
  another package (q09), wildcard import (a03), dimensions written on the use
  (td c02/c05, a Surelog bug), the `$unit` form's other shapes (un u02, u03,
  u05; typedef_packed_alias_elem_dyn_row_select).
- Struct parameter pattern copies: continuous assignment (s03), later
  instances' definition struct_net (s07, s19), generate scope (s08), enum
  and vector typedef parameters (s11, s12), anonymous and unpacked structs
  (s16, s15), a package enum member's copy (s21, strictly equal, 9 keys).

## Gate (probe, surelog, uhdm2rtlil; frozen final binary)

Exit 0. regressions=0 in every stage.

- uhdm2rtlil: conversions=6. These are exactly the predicted rows,
  packed_typedef_elem_select, elem_copy_field_write_alias and
  array_var_elem_copy_field_write, each in both modes.
- surelog: no change.
- probe: conversions=9. These are earlier passes' named-dims cases
  (r11u284 E e03, e06, e07, e09; r11u510 A a3; v11u111 f3 y31; v11u134 bc05;
  v11u284 VE ve05, ve06), all from this pass's binding of the package
  listing object.
- probe: changes=2, both open cases.
  - v11u111 f3 x40: 9 to 2 file records.
  - r11u284 E e11 (a wildcard import in the module header): 10 to 12 file
    records. Its keys fell from 14 to 8 and from 12 to 6. Golden writes a
    use-site clone located at the use, which is the a03 residue; ours now
    binds the unlocated listing object where it bound an unlocated bare copy.

Content scan against the control: 82 pairs moved.

- 18 are this pass's new cases.
- 6 are the three converted rows.
- 9 are probe cases of earlier passes, all with fewer keys.
- 45 are open Surelog and uhdm2rtlil rows (UVM, ibex, prim_lfsr_perm). Rerun
  with the base binary on their own command lines, all 45 read STRICT_EQUAL
  to ours: the checkout path, not content.
