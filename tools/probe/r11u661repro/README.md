# Pass 661 (r11u661repro): what golden writes in a generate scope

Implementer pass on base c102ed266 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier has run on this pass yet.

## Table by cause

Five uhdm2rtlil targets, ten rows (default and testflags `--nobuiltin`),
read golden against ours on the base. Both modes show the same causes.

| test | what differs | view | cause | taken |
|---|---|---|---|---|
| gen_enum_const_parent_shadow | the definition listing's named_begin lacks the statements of `enum logic {..} s;`; the gen_scope lacks its enum_var | definition and elaborated | an anonymous enum variable in a generate block was dropped (only a typedef'd enum had a law) | yes: § genScopeAnonEnumVar661, § defGenAnonEnumStmt661; now STRICT_EQUAL in both modes |
| genscope_struct_array_elem_member_write | the definition statement of `lane2_t l;` binds a member `ops2_t [2:0]` whose element is a block typedef | definition | pass 590's block typedef copy was not used for a member of another block struct (pass 590's blk_pa abstention) | yes: § defGenBlkMemberTdCopy661; now STRICT_EQUAL in both modes |
| genscope_struct_array_elem_member_write | the parent of constant indexes in hier_path bit-selects | definition | invisible to the strict comparator (CP cells read STRICT_EQUAL on the base) | not needed |
| genscope_member_partsel_func_bound | hier_path `r_q.ar.addr[31-:]` | all | a long tail: the func_call span covers only the name in golden; the call decompiles empty; a missing constant parent; vpiTaskFunc idx_width at design level from a file-scope import; typedef ar_t parented by the design; the elaborated argument StrbW substituted as INT:8 with its param_assign | no |
| genscope_func_typedef_multirange, genscope_func_stream_slice_param | a gen_scope under a gen_scope_array, then about 2800 dump lines | elaborated | several causes: (F1) inside a for-generate nested in an if-generate, the outer block's localparam is substituted as an INT constant with a per-constant int_typespec copy (128 sites), where ours keeps a ref_obj; (F2) the elaborated gen_scope lacks the block typedef `matrix_col_t` (pass 590's g_vec residue); (F3) the function typespecs should bind that copy; (F4) in the function body golden keeps the ref_obj where ours substitutes; (F5) weaklyReferenced parameter copies | no |

typeparam_relay_member_range (the head mate of genscope_member_partsel_func_bound,
the long tail of passes 637 and 652) is not a target and was not read again.

## Laws

`R11U661_OFF=1` turns off the whole pass. All three laws are in
src/ModuleEmit.cpp.

### § genScopeAnonEnumVar661 (`R11U661_GENANONENUM_OFF`)

Site: emitGenScopes, the EnumType arm of the variable loop.

Rule: a variable of a generate block whose type is an anonymous enum
written in the declaration becomes an enum_var of each gen_scope. Each
declaration has one enum_typespec per scope, shared by its declarators.
The typespec is parented at the last declarator, and its base reference
is named by that variable. An initializer gives the enum_var the
declarator's span and its initial value.

### § defGenAnonEnumStmt661 (`R11U661_DEFGENANONENUM_OFF`)

Site: emitDefGenStmts, the declaration loop.

Rule: in a generate block's definition listing, each declarator of an
anonymous enum declaration becomes one statement:

- an assignment (vpiOpType 82, blocking) holding a logic_var named by the declarator;
- the logic_var's ref_typespec binds its own unparented enum_typespec, whose base reference is bare;
- with an initializer, the assignment spans the declarator and holds the value as its Rhs.

### § defGenBlkMemberTdCopy661 (`R11U661_DEFGENBLKMEMBER_OFF`)

Site: emitDefGenStmts, the struct and union member scan of pass 590's
defGenBareNamedTypeStmt590.

Rule: a member whose type names a struct typedef of the same generate
block binds pass 590's single statement-scope copy of that typedef. The
abstentions are a typedef holding a named type itself, a vector typedef,
an enum typedef, and a typedef of an enclosing block.

- **Bare member:** the member binds the copy itself. The copy takes the member as its parent and names its own fields' references `<T>.<member>.<S>.<field>`. The last bare binding of the block wins.
- **Under packed dims:** the member gets a packed_array_typespec spanning its written type, with one range per written dimension. Its element reference is named `<T>.<member>` and bound to the copy; the copy's parent and names are unchanged.

The flat typespec the struct builder gave the member is erased from the
file.

Each clause has a pair or an abstention in `CLAUSES`.

## Grid

The cells are under `tests/probe/r11u661repro/cases` (42 that read
STRICT_EQUAL in both modes, with LAW files) and
`tools/probe/r11u661repro/cases` (residues and the CP exploration).

- **AE (30 cells):** if, else, for with 1/2/3 iterations, case, nested, unnamed, interface, two instances, an instance inside a generate, always_ff. Value forms: sized, unsized and decimal values. Base types: bit, int, implicit, vector, parameter. Also an initializer, an unpacked dimension, module level, a shadowed constant, an anonymous struct.
- **BP (26 cells):** bare and packed members; two dims; parameter, sized and unsized bounds; for3; two instances; a module typedef; nested, vector, enum and union typedefs; sharing with `S v;`; two members, two typedefs, bare plus dims.

Both modes (default and `--elabuhdm`), 56 cells each:

- golden differs from the base in 53 cells;
- 39 of them read STRICT_EQUAL on this pass's binary;
- the 3 others were equal on the base and stay equal.

By all objects (idlist, idnew, unreach):

- default mode: no cell's sum beyond golden rises, and no new key appears;
- `--elabuhdm`: one exception, AE e17_inst_in_gen (the module holding the block is instantiated inside a generate block). The sum beyond golden goes from 86 to 94: 4 enum_var and 4 ref_typespec copies, all unreached.
  - These are the base's own duplicate gen_scopes under `--elabuhdm` (8 against golden's 4), which now carry the enum_var too.
  - The controls show the same: e28 (a typedef'd enum, the older law) reads 94 beyond golden on the base, and e29 (logic) reads 84 on the base.
  - The patched e17 is object for object the base's e28.

## Residues

| cause | cells |
|---|---|
| module-level anonymous enum: golden's enum_typespec is unparented with a bare base reference; ours is parented and named (older) | AE e20, e22 |
| an enum base naming a parameter | AE e21 |
| an unpacked dimension | AE e23 |
| an anonymous struct in a generate block | AE e30 |
| the elaborated gen_scope's typedef copy folds the member bound where golden keeps the written form (older; the definition view is right) | BP b08, b09, b10 |
| a module typedef as member type (golden: unsupported_typespec) | BP b11 |
| a block typedef holding a named type, a vector, an enum, an enclosing block's typedef | BP b12, b13, b17, b21 |
| a union container: the elaborated union_var and typedef missing (older) | BP b18 |
| CP: constant-parent exploration, invisible to strict; c08 has a var_select cause | CP c01..c08 |

## Predicted movers

- **uhdm2rtlil:** gen_enum_const_parent_shadow and genscope_struct_array_elem_member_write, default and testflags. 4 conversions, CMP_NOTEQUAL to CMP_EQUAL.
- **probe:** 42 only-fresh rows (this pass's cases), no other change.
- **surelog:** none.

The content scan may show open rows with anonymous enums or block struct
members in generate blocks moving toward golden.
