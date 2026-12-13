# Pass 706 (implementer)

Targets: Surelog GenForIfaceLocalparamNestedGen, PackedEnumArrayPattern;
uhdm2rtlil func_unpacked_table_param, pkg_struct_param_default_const_function,
iface_port_elab_array_count, pattern_index_key_struct_array,
struct_alias_array_pattern, pkg_param_cast_width,
default_pattern_enum_elem_rows. Base 3a027a8e6.

## Table by cause

| Cause | Rows it is first in | Rows it finishes | Status |
|---|---|---|---|
| member read of a packed-struct parameter whose value is not a pattern, in a continuous assignment, stays a symbolic `hier_path` (golden: a fresh BIN constant) | pkg_struct_param_default_const_function | pkg_struct_param_default_const_function | law § caConstStructMemberSlice706 |
| interface port view: the parameter copy's member-select operation lacks the view-named reference; an extra parameter copy | GenForIfaceLocalparamNestedGen | - | read (grid G), not taken |
| a parameter typed by an unpacked-array typedef binds an anonymous array_typespec, the typedef ends at the declarator | func_unpacked_table_param | - | read (grid H, every cell), not taken |
| a package typedef read through an interface port: typedef listing order, typedef end, var against net | iface_port_elab_array_count | - | read, not taken |
| an elaborated parameter typed by a packed array of an enum binds a logic_typespec (golden a packed_array copy with the enum) and its value is UINT (golden BIN named by the scope) | PackedEnumArrayPattern | - | read (grid E, every cell), not taken |
| a parameter typed by an unpacked array of structs keyed by index: typespec and tagged patterns | pattern_index_key_struct_array, struct_alias_array_pattern | - | read, not taken |
| a cast of a package parameter: owning package and vpiSize | pkg_param_cast_width | - | read, not taken |
| enum constants in a default pattern: golden folds them to INT constants | default_pattern_enum_elem_rows | - | read, not taken |

## § caConstStructMemberSlice706

In the elaborated view, a continuous assignment whose whole right-hand side is
a member chain (any depth) of a packed-struct parameter of the scope, whose
value is not an assignment pattern (a function call, a sized literal),
is written by golden as a fresh cell holding a constant without location:
BIN of the leaf's bits (the first member at the MSB), decompile the bits,
size the leaf's width (an int member under a narrower whole-name Lhs takes the
Lhs width), vpiConstType 3, a reference named by the scope (instance or
generate block) bound to the leaf member's typespec, and a Lhs named by the
scope. A select Lhs is cloned (the bounds parented at the select). The
generate-scope site records alike. Grid F (cases/F): 18 cells convert, both
modes; 6 controls equal before and after. Clauses: CLAUSES.

Abstentions: a struct-typed leaf (golden binds the function formal's
typespec), an interface (another emitter writes the read: residue f34).
Earlier divergences that stay: a struct of 64 bits or less valued by a call
(package fold UINT against BIN), an override by a package parameter (law 573's
HEX actual), wildcard import, concatenation, fill.

Checks on grid F: idnew 0, no new unreached object, golden objects missing
never rise; switch R11U706_CONSTMEMBER_OFF gives the base's bytes in all 37
cells and the nine rows. The parent comparator (`--parent 3`) shows one more
parent difference per fold of the kind the base already has (the member
typespec is the shared package one; golden binds a copy parented at the
reference).

## Predicted movers (written before the gate)

- surelog: none.
- uhdm2rtlil: pkg_struct_param_default_const_function, both modes, to EQUAL.
- probe: none of the existing cases changes verdict; the 24 new cases EQUAL.

No independent verifier has run on this pass yet (the master assigns one).
