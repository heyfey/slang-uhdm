# Pass 616 (r11u616repro): a typedef of one class used from another scope, `CLS::T`, which Surelog v1.95 resolves

Implementer's README. Direction everywhere: LHS, `-`, golden = Surelog v1.95;
RHS, `+` = ours. No independent verifier has run yet (pass 616's verifier
follows).

## 1. Census: which targets stand behind this head

| target | first difference on the base (566f12eed) | this head? | after this pass |
|---|---|---|---|
| BuildUVMPkg d/t | pass 614's `constant` default (11486:51), then pass 614's two others; `uvm_recorder::m_recur_states` element `logic_var` (golden `enum_var` -> `recursion_state_e`) is the first of THIS pass | yes (after 614) | `m_recur_states` and the five other retyped variables equal golden; the row's head is still pass 614's (not in this base) |
| MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (uvm-1.2) | `ref_obj <null> under io_decl` (census195 rank 13), not this head | partly: uvm-1.2 holds `uvm_sequencer_base::seq_req_t request`, `uvm_mem_mam::alloc_mode_e mode / locality_e locality`, `uvm_resource_types::access_t` elements, which this law retypes | bytes move at those variables; the verdict stays (other heads stand first) |
| ClassScopedClassTypedef d/t | `typedef uvm_resource_types::rsrc_shared_q_t table_q_t;` inside a class: golden shares (and renames) the target's class_typespec | no: the ALIAS-TYPEDEF site (grid S s06), not a class property | not taken (residue S/s06) |
| ClassScopedTypedefMember d/t | same alias-typedef site (`typedef types::shared_q_t table_q_t;`) | no | not taken |
| ClassAliasScopeType d/t | `nettype MyBaseT::T narrowTsum`: a scope that is a TYPEDEF of a class, golden's struct_typespec named for the nettype | no (the scope is a typedef: clause 2 of this law, golden does not resolve it on a class property either, R2/p4) | not taken |
| probe rows (results/golden_probe.csv) | r11u414repro/cases/IT/it03 converts; r10uvm36repro/t48a (the only moved row of the old laws' cases in the gate) is not this head | | see §6 |

The old laws' 90 r10sd11repro cases live under tools/probe (not in the gate);
they hold method locals, formals, return types and out-of-body bodies: sites
this pass does not take (§4).

## 2. What v1.95 does (decoded)

Surelog commit 3192da6144 (src/DesignCompile/CompileType.cpp:1828-1890,
compileTypespec's paClass_scope arm) looks a `CLS::T` whose scope is not a
package up as a CLASS and follows the member's definition chain: a typespec
already bound on the way, else the typedef's definition node compiled anew in
the owner class. compileTypeDef (CompileHelper.cpp:696-1250) chose that node
per written form, which gives three answers, all measured (grid K):

1. NAMED target (struct, union, enum without base, a type name: class handle,
   typedef, package typedef): the owner's LISTING object, shared
   (k07 k08 k09 k10, and k04 with builtins).
2. KEYWORD target (int, byte, longint, integer, time, bit / logic / reg with
   literal packed dims, signing, string, real): an unnamed fresh copy spanned
   at the typedef's written type, parented by the variable
   (k01 k02 k03 k17 k22 k27 k28 k31 k32 k37 k38; string / real k12 k18 are
   right at the variable, their remaining difference is the class listing).
3. ENUM WITH A BASE: an unnamed, unlocated fresh enum, its base reference
   named by the variable's full name and bound to a fresh, unparented copy of
   the base (k05 k06 k21, builtins).

The variable kind follows the typespec (int_var, logic_var, struct_var,
enum_var, class_var, ...). The class-relation boundary measured on golden
(grid R, R2): resolved for an owner in the compilation unit, in a scope
enclosing the user class (same package, same module / interface), or NESTED in
any class (lexically or through a base, any package); NOT resolved for an
owner of another package reached through an import (r03 r22 r27 r30, p6 p8),
a scope that is a typedef of the class (p4, r29), a specialized scope
`C#(...)::T` (p2, r09 r10), or three segments (r04). Order of the classes
(owner named `pol` or `zpol`, grid K vs KZ) does not matter.

## 3. The law

`§ clsScopedTdPropResolved616`, switch `R11U616_CLSTDPROP_OFF` (and
`R11U616_OFF`). Sites: src/EmitHelpers.h `clsScopedTdForm616` (the predicate),
src/UhdmExporter.cpp the class property arm (`foreignTd73` now
`deg73 && form616 <= 0`), `classAssocElemVar` (the array-element half), and
`clsTdFreshCopy616` with the write-phase drains (forms 2 and 3). State:
src/law/LawState.h `clsTdFresh616`, `clsTdFreshOrder616`.

It takes over two cells of older laws on golden pairs that show the v1.94
form gone: the law classScopedTypedefPropIsBareLogicVar73's bare logic_var on a
class property written `CLS::T` (pairs R2 p1/p2, p3/p4, p5/p6, p7/p8: golden
keeps the bare logic_var exactly on the second case of each), and the
unnamed element degradation in `classAssocElemVar` for the same spelling as an
array element (E e_s_q vs x_s_import). Where golden still writes the old form
the old laws stay: imported owners, specialized scopes, typedef scopes, the
bare inherited spelling (E x_*_inhbare, e07 of pass 614's material), and
shortreal / chandle / event targets (k33 k29 k30: golden logic_var).

Clauses and their pairs: CLAUSES (one line each). Abstentions (base bytes):
typedef unpacked dims (k13 k16 k24), a non-literal packed bound (k40: golden
FOLDS the bound in the fresh copy), realtime (k41), an enum with a named base
(k34), the enum forms under --nobuiltin (k04 k05 r01_e: our class enum listing
is not built there, a separate v1.95 head), an enum property with an
initializer (r14_init_e: golden names the reference `pol::A`), a bit / logic /
reg target as an array element (e_l_q), and every site other than a class
property (grid S: locals, formals, returns, alias typedefs, struct members,
casts, `$bits`, package and module variables; each has its own v1.95 form,
read in §5).

## 4. Grid and coverage

Grids (sources under bin/gen_*.py; cases under tests/probe/r11u616repro/cases
(strictly EQUAL on the final binary) and tools/probe/r11u616repro/cases
(residues)): K (typedef kind, 40 cells, two class orders), R and R2 (relation
of the scopes, placement, qualifiers, 75 cells), E (array element: 7 kinds x
5 dimension forms + controls, 49 cells), S (other sites, 39 cells). Each cell
in two modes (--nobuiltin as the probe harness, and builtins as the UVM rows).

Columns: base nobuiltin, final nobuiltin, base builtin, final builtin.

| cell | base | final | base (builtin) | final (builtin) |
|---|---|---|---|---|
| **grid K** | | | | |
| k01_int | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k02_logic4 | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k03_bit | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k04_enum_nobase | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| k05_enum_bit2 | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| k06_enum_int | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| k07_pstruct | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k08_ustruct | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k09_punion | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k10_clshandle | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k11_td_of_td | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k12_string | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k13_queue | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k14_dyn | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k15_assoc | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k16_fixed | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k17_packedarr | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k18_real | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k19_pkgtd | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k20_typeparam | NORUN | NORUN | NORUN | NORUN |
| k21_enum_logic | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| k22_byte | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k23_cls_q | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k24_pstruct_arr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k25_pkgtd_arr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k26_logic4_arr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k27_int_unsigned | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k28_bit_signed8 | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k29_chandle | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k30_event | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k31_integer | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k32_time | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k33_shortreal | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k34_enum_named_base | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k36_td_of_qtd | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k37_longint | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k38_reg2 | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| k39_pkg_enum_td | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k40_param_dim | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| k41_realtime | NOT_EQUAL | NOT_EQUAL | - | NOT_EQUAL |
| **grid R** | | | | |
| r01_unrel_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r01_unrel_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r01_unrel_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r02_derived_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r02_derived_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r02_derived_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r03_otherpkg_import_e | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| r03_otherpkg_import_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r03_otherpkg_import_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r04_otherpkg_qual_e | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| r04_otherpkg_qual_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r04_otherpkg_qual_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r05_unit_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r05_unit_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r05_unit_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r06_nested_in_user_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | STRICT_NOTEQUAL |
| r06_nested_in_user_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r06_nested_in_user_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r07_nested_sibling_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | STRICT_NOTEQUAL |
| r07_nested_sibling_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r07_nested_sibling_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r08_own_scoped_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r08_own_scoped_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r08_own_scoped_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r09_param_default_e | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| r09_param_default_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r09_param_default_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r10_param_spec_e | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| r10_param_spec_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r10_param_spec_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r11_fwd_e | NORUN | NORUN | NORUN | NORUN |
| r11_fwd_i | NORUN | NORUN | NORUN | NORUN |
| r11_fwd_s | NORUN | NORUN | NORUN | NORUN |
| r12_static_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r12_static_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r12_static_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r13_rand_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r13_rand_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r13_rand_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r14_init_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| r14_init_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r14_init_s | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| r15_unit_in_module_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r15_unit_in_module_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r15_unit_in_module_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r16_unpacked_use_e | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| r16_unpacked_use_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r16_unpacked_use_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r17_owner_in_base_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r17_owner_in_base_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r18_module_both_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r18_module_both_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r19_generic_own_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r19_generic_own_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r20_generic_user_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r20_generic_user_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r21_unit_owner_pkg_user_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r21_unit_owner_pkg_user_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r22_pkg_owner_unit_user_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r22_pkg_owner_unit_user_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r23_interface_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r23_interface_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r24_two_props_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r24_two_props_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r25_late_owner_i | NORUN | NORUN | NORUN | NORUN |
| r25_late_owner_s | NORUN | NORUN | NORUN | NORUN |
| r26_base_otherpkg_nested_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r26_base_otherpkg_nested_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r27_explicit_import_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r27_explicit_import_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r28_base_samepkg_nested_grand_i | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r28_base_samepkg_nested_grand_s | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| r29_owner_nested_in_unrel_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r29_owner_nested_in_unrel_s | EQUAL | EQUAL | EQUAL | EQUAL |
| r30_import_into_class_pkg_also_local_i | EQUAL | EQUAL | EQUAL | EQUAL |
| r30_import_into_class_pkg_also_local_s | EQUAL | EQUAL | EQUAL | EQUAL |
| **grid R2** | | | | |
| p1_generic_own_scoped | NOT_EQUAL | EQUAL | - | EQUAL |
| p2_generic_own_specialized | EQUAL | EQUAL | - | EQUAL |
| p3_scope_is_class | NOT_EQUAL | EQUAL | - | EQUAL |
| p4_scope_is_typedef | EQUAL | EQUAL | - | EQUAL |
| p5_owner_in_user_pkg | NOT_EQUAL | EQUAL | - | EQUAL |
| p6_owner_imported | EQUAL | EQUAL | - | EQUAL |
| p7_owner_nested_in_base | NOT_EQUAL | EQUAL | - | EQUAL |
| p8_owner_imported_base | EQUAL | EQUAL | - | EQUAL |
| **grid E** | | | | |
| e_b_a | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_b_aa | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_b_d | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_b_f | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_b_q | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_c_a | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_c_aa | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_c_d | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_c_f | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_c_q | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_e_a | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_e_aa | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_e_d | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_e_f | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_e_q | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | EQUAL |
| e_i_a | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_i_aa | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_i_d | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_i_f | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_i_q | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_l_a | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_l_aa | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_l_d | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_l_f | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_l_q | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_s_a | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_s_aa | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_s_d | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_s_f | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_s_q | NOT_EQUAL | EQUAL | NOT_EQUAL | EQUAL |
| e_t_a | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_t_aa | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_t_d | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_t_f | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| e_t_q | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| x_b_import | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| x_b_inhbare | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| x_c_import | EQUAL | EQUAL | EQUAL | EQUAL |
| x_c_inhbare | EQUAL | EQUAL | EQUAL | EQUAL |
| x_e_import | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| x_e_inhbare | NOT_EQUAL | NOT_EQUAL | EQUAL | EQUAL |
| x_i_import | EQUAL | EQUAL | EQUAL | EQUAL |
| x_i_inhbare | EQUAL | EQUAL | EQUAL | EQUAL |
| x_l_import | EQUAL | EQUAL | EQUAL | EQUAL |
| x_l_inhbare | EQUAL | EQUAL | EQUAL | EQUAL |
| x_s_import | EQUAL | EQUAL | EQUAL | EQUAL |
| x_s_inhbare | EQUAL | EQUAL | EQUAL | EQUAL |
| x_t_import | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| x_t_inhbare | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| **grid S** | | | | |
| s01_local_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s01_local_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s01_local_s | EQUAL | EQUAL | - | - |
| s02_formal_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s02_formal_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s02_formal_s | STRICT_NOTEQUAL | STRICT_NOTEQUAL | - | - |
| s03_return_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s03_return_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s03_return_s | EQUAL | EQUAL | - | - |
| s04_task_out_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s04_task_out_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s04_task_out_s | STRICT_NOTEQUAL | STRICT_NOTEQUAL | - | - |
| s05_extern_local_i | EQUAL | EQUAL | - | - |
| s05_extern_local_l | EQUAL | EQUAL | - | - |
| s05_extern_local_s | EQUAL | EQUAL | - | - |
| s06_alias_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s06_alias_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s06_alias_s | NOT_EQUAL | NOT_EQUAL | - | - |
| s08_struct_member_i | STRICT_NOTEQUAL | STRICT_NOTEQUAL | - | - |
| s08_struct_member_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s08_struct_member_s | EQUAL | EQUAL | - | - |
| s09_cast_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s09_cast_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s09_cast_s | EQUAL | EQUAL | - | - |
| s10_bits_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s10_bits_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s10_bits_s | NOT_EQUAL | NOT_EQUAL | - | - |
| s11_pkg_var_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s11_pkg_var_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s11_pkg_var_s | EQUAL | EQUAL | - | - |
| s12_module_var_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s12_module_var_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s12_module_var_s | EQUAL | EQUAL | - | - |
| s13_block_local_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s13_block_local_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s13_block_local_s | EQUAL | EQUAL | - | - |
| s14_formal_dir_i | NOT_EQUAL | NOT_EQUAL | - | - |
| s14_formal_dir_l | NOT_EQUAL | NOT_EQUAL | - | - |
| s14_formal_dir_s | STRICT_NOTEQUAL | STRICT_NOTEQUAL | - | - |


Coverage (K, R, R2, E in both modes, S in --nobuiltin; counted from the
table): of 265 grid cell-modes the base reads not equal in, 164 convert to
EQUAL, 2 move from NOT_EQUAL to STRICT_NOTEQUAL (r06_e, r07_e builtin: the
variable is right, the nested class's enum listing names its base reference
`rs_t` where golden writes `p::rec::pol::rs_t`, another head), and 99 stay at
their verdict: the abstentions of §3, the 29 S cells, and cells whose variable
is now right and whose remaining difference is another head (the class
listing of string / real / typedef-of-typedef / package typedef: k11 k12 k18
k19, E e_t_*; a struct `'0` initializer: r14_init_s, the same on a class's own
typedef; the enum listing under --nobuiltin). 70 cell-modes the base already
reads EQUAL stay EQUAL (the unresolved controls).

Object identity (`idnew.py` with idlist195, golden / base / final, every cell,
both modes): no object key the final database has more of than both golden
and the base. Moved cells: every one moved toward golden (objects missing and
extra both fewer or equal). Switch-off: with `R11U616_OFF` the final binary's
dumps equal the pristine binary's on all 167 cells.

## 5. Sites not taken (residues, grid S)

Each site has a v1.95 form of its own; none is the class property's:
s01 / s13 a method or block local `CLS::T x` of a keyword target (golden adds
an unparented fresh copy), s02 / s14 / s04 formals, s03 a return type (golden
an unnamed copy where ours names it `rs_t`), s06 an alias typedef (golden
renames the SHARED target's object: the three ClassScoped* suite tests), s08 a
struct member, s09 a cast, s10 `$bits`, s11 / s12 package and module
variables of a `$unit` class's typedef (golden int_var where ours writes a
logic_net). The older laws at those sites (names in tests/LAWS.md:
classScopedTdDeclTsUnsupported11, classScopedTdFormalUnsupported34,
classScopedTdImportCopy*) are untouched.

## 6. Movers

Predicted (before the gate): probe: the 47 new cases (EQUAL), the existing
row r11u414repro/cases/IT/it03 (NOT_EQUAL -> EQUAL; measured with a filtered
run); bytes of probe rows with a class property `CLS::T` that stay not equal
(r10uvm31repro/t41a, r11u412repro OR or01 or05, r11u414repro IT it01 it02,
r11u432repro TP tp04, v11u206repro D d03, v11u249repro P p17, v11u279repro VN
vn01, v11u414repro VA va24 VI vi07, v11u424repro VP vp04 vp06). Surelog suite:
no verdict change; bytes move in BuildUVMPkg (six variables, all equal to
golden after: uvm_sequence_request::request, uvm_mem_mam_cfg::mode and
::locality, uvm_printer / uvm_recorder ::m_recur_states, uvm_resource_debug
::access), MiniAmiq, Scoreboard, SeqDriver, SimpleUVM. sv-tests: bytes of the
UVM rows move, no verdict change expected (pass 614's heads stand first).

## 7. Gate and content scan

Gate: `tests/sweep.sh --corpus "probe surelog svtests"` on the frozen final
binary, after `scripts/law_index.py` (rc 0):

    probe:   CONVERSION r11u414repro/cases/IT/it03 NOT_EQUAL -> EQUAL
             regressions=0 conversions=1 changes=0 only-fresh=47 only-committed=0
    surelog: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests: regressions=0 conversions=0 changes=0
             (BOTH_REJECT=330 DIFFERENT=174 EQUAL=1785 SLANG_ONLY=1
              SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1)

The 47 new cases read EQUAL. Content scan (`scripts/content_scan.sh`, this
gate against the control sweep of the base, strict comparison with
`--canon-fullname 2`): 43895 pairs STRICT_EQUAL, 216 moved:

| verdict | rows | what they are |
|---|---|---|
| ONLY_SWEEP | 47 | the new cases of this pass |
| NOT_EQUAL | 166 | it03 (the conversion); BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (9 suite rows over both flag sets); 156 sv-tests rows that all compile uvm_pkg (chapter-16 *-uvm, chapter-18 `_N` variants, generated uvm_classes / uvm-examples / easyUVM / tnoc, testbenches uvm_*, uvm/uvm_files) |
| STRICT_NOTEQUAL | 2 | ApbSlave (default, testflags): `col` of `begin` objects from a macro of svunit_defines.svh, the length of a `__FILE__` path; the pristine and the final binary run on the row from the same checkout read STRICT_EQUAL to each other, and the final's output equals the gate's |
| RAW_STRICT_EQUAL | 3 | Tnoc (testflags), sv-tests tnoc, r11u123canon t07: same content, read by the raw walk |
| RAW_NO_VERDICT | 1 | Tnoc (default): too large for the scan; its testflags twin reads RAW_STRICT_EQUAL |

The movers match the prediction of §6 for the suite and the UVM rows. The
probe rows named in §6 besides it03 did not move: their `CLS::T` is a return
type or a formal (sites of §5), not a class property, so the law does not fire.
In every UVM row the law moves the same six variables of uvm_pkg (§6), all
equal to golden after (6/6 in BuildUVMPkg, checked one by one); the rows'
first difference against golden stands where it was (pass 614's constant at
uvm 295:51 in the sampled sv-tests rows uvm_sequence and 16.2--assert-uvm,
11486:51 in BuildUVMPkg; `ref_obj` under `io_decl` in MiniAmiq, Scoreboard,
SeqDriver, SimpleUVM).

No independent verifier ran on this pass in this slot; the coordinator assigns
the verify-pass.
