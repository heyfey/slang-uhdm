# v11u541 — adversarial verification of pass 541

Base 59c40ae70 (docs-only on c862089fc; the binary equals c862089fc's), the implementer's
patch applied. Verifier: v11u541. The five laws under test: § tpAggOvrDefPortDefault541,
§ unpArrPkAggElemTs541, § pkgLocalTdBeatsImport541, § scopedPkgTdCastListing541,
§ tpAggDefaultBindsAtParam541 (`R11U541_OFF` drops the pass).

Direction: golden = Surelog v1.88 (`surelog -parse -nobuiltin -nocache`), ours = slang-uhdm.

## Verdict: ACCEPT

No pristine-right, patched-wrong cell in 111 cells (36 of the implementer's cases, 75 new
ones). No verifier fix: the verified patch is the implementer's source unchanged, plus this
pass's cases, this README and tests/LAWS.md regenerated.

## Gate on the final binary (the implementer's source; base 59c40ae70) against the control rows of c862089fc

| stage | rows | moved | detail |
|---|---|---|---|
| probe, full (check_probe.py) | 35990 (35924 control + 25 r11u541 + 41 v11u541) | 5 toward golden, 0 away | to EQUAL strict-equal: v11u193repro BC bc06_typedcast, v11u308repro VT vt09_pkgtd, v11u315repro VK vk05_pkg_type_cast (STRICT_NOTEQUAL name(2)); v11u259repro VM vm02_local_shadow_td, v11u464repro VT vt01 (NOT_EQUAL). The 66 new cases: 64 EQUAL, 2 STRICT_NOTEQUAL as claimed (v11u541 PL pl12 fullname(2), TP tp11 line(1)). Totals EQUAL 32915, STRICT_NOTEQUAL 2172, NOT_EQUAL 903 |
| uhdm2rtlil, both modes | 3066 | 22, all toward golden | exactly the claim: CMP_EQUAL strict-equal packed_2d_row_single_index, pattern_field_param_default, typeparam_bits_ancestor_member, unpacked_array_typedef_packed_elem (d/t); CMP_NOTEQUAL -> STRICT_NOTEQUAL enum_array_unpacked_elem_write fullname(16), ff_whole_array_reset_varselect_elem_write fullname(32), rp32_r5p_alu/bru/mdu/wbu type(1), struct_arrayfield_nested_read fullname(4) (d/t) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4, toward golden | PatternFieldParamDefault d/t STRICT_NOTEQUAL name(2) -> CMP_EQUAL; TypeParamBitsBoundType d/t CMP_NOTEQUAL -> CMP_EQUAL (both strict-equal) |
| sv-tests, all | 2346 | 0 | generated/rsd/rsd.sv read TIMEOUT under load in the full run (control SURELOG_CRASH); rerun alone: SURELOG_CRASH, as the control |
| downstream, full | 1533 | 2 toward IDENTICAL (side effects, §2.8) | packed_2d_row_single_index EQUIVALENT -> IDENTICAL (its database is now CMP_EQUAL); struct_member_typeparam_array DIVERGENT -> IDENTICAL (database still CMP_NOTEQUAL, unchanged row: not claimed). Not identical and not excused 0 |

Rows moving away: 0 in every stage.

## Citations checked

Each one was read at the pinned Surelog (51a0770979, v1.88):
DesignComponent.cpp:108-117 (`insertDataType`, emplace unless `overwrite`),
CompileHelper.cpp:163-168 (importPackage copies the imported package's DataTypeMap, which
already holds that package's own imports, so the copy is transitive),
CompileHelper.cpp:686-692 (local typedef inserted with `overwrite=true`),
CompileType.cpp:2119-2129 (a named type with ranges resolves through
`component->getParameters()`, the type_parameter's default), :2137-2183 (the ranges wrapper:
struct/enum/union -> packed_array_typespec, logic -> logic_typespec),
CompileType.cpp:1643-1690 (paPackage_scope: `pack->getDataType(name)` then the TypeDef's own
typespec, no clone). All hold as cited.

## Reproduction (implementer's grid, at the base, `grid.sh`)

Every cell of the implementer's grid reproduces: the 25 moved cases read STRICT_EQUAL; the
residues read as listed (e05, n03, n13, s01, s04 NOT_EQUAL; n01, n04, n05, t08
STRICT_NOTEQUAL; n02, n06 controls STRICT_EQUAL).

## Switch-off identity

| check | cases | result |
|---|---|---|
| `R11U541_OFF=1` vs pristine, the 111 grid cells | 111 | 111 byte-identical |
| `R11U541_OFF=1` vs pristine, 20 random probe cases (seed 5411, check_probe.py) | 20 | 20 byte-identical |
| `R11U541_OFF=1` vs pristine, 20 random uhdm2rtlil rows, both modes (verify_golden.py) | 38 databases | 38 byte-identical |
| each switch alone, 111 cells | | TPAGGOVRDEF moves 15 back to pristine (TP), UNPPKAGG 15 (EA, TP t06/t07), PKGLOCALTD 22 (PL, RP, SC sc10), SCOPEDCAST 14 (NM, SC; 13 to pristine, sc10 also needs PKGLOCALTD), TPAGGDFLT 8 (SM); 73 cells differ pristine vs patched, the union of the five |

## Attack grid (new cases, pristine c862089fc vs patched)

Groups: PL/PLX pkgLocalTdBeatsImport541 (declaration order, enum/struct/logic on either
side, 3-package chains, interface, $unit import, explicit import, two imports, a local typedef
that reads a parameter from the import, enum literals, package functions/parameters, consumer
package, scoped use; PLX are the same shapes WITHOUT the shadow, the controls of the PL
residues); TP tpAggOvrDefPortDefault541 (union/struct/enum/typedef'd logic overrides, bit/int/
vector/signed/struct defaults, two instances, unpacked/multi-dim, constant range, wire port,
non-ANSI, package struct override, internal net); EA unpArrPkAggElemTs541 (struct/union/enum
elements, 3 packed x 2 unpacked dims, ascending ranges, unpacked struct member, package
variable, function local, queue, packed typedef element, wire, generate scope, parameterized
dims, scoped package struct, unpacked-of-unpacked typedef); SC scopedPkgTdCastListing541
(always_comb, module/package function, generate, enum/struct targets, mixed bare and scoped,
package/$unit localparam, interface, a shadowing package's typedef, initial, parameter port
default, two uses, signed/bit targets); SM tpAggDefaultBindsAtParam541 (parameter before,
two type-parameter members, union default, overridden member type, body parameters, package
member, nested struct).

| case | pristine | patched | bytes | where |
|---|---|---|---|---|
| EA/ea01_struct_var | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| EA/ea02_union | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| EA/ea03_enum_3pk_2unp | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| EA/ea04_ascending | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| EA/ea05_unpacked_struct_member | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| EA/ea06_pkg_var | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| EA/ea07_func_local | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| EA/ea08_dynamic | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| EA/ea09_packed_td_elem | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| EA/ea10_wire | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| EA/ea11_genscope | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| EA/ea12_plain_logic | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| EA/ea13_param_dims | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| EA/ea14_struct_scoped_pkg | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| EA/ea15_unp_of_unp | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| PL/pl01_td_before_import | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl02_local_enum_vs_struct | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl03_local_struct_vs_logic | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl04_uses_port_param_cast_func | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| PL/pl05_chain3_c_shadows_a | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| PL/pl06_chain_mid_shadows | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| PL/pl07_interface_import | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl08_unit_import | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl09_explicit_import | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl10_two_imports | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl11_local_dep_on_import | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| PL/pl12_scoped_use | NOT_EQUAL | STRICT_NOTEQUAL | moved | tests/probe |
| PL/pl13_both_imported_mod | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| PL/pl14_enum_import_literal | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl15_func_return_in_pkg | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl16_consumer_pkg | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl17_import_unused_shadow_enum_both | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PL/pl18_param_pkg_typed | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| PLX/px19_two_pkgs_same_name_noshadow | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| PLX/px20_chain3_noshadow | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| PLX/px21_chain_mid_noshadow | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| PLX/px22_local_dep_noshadow | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| PLX/px23_func_noshadow | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| SC/sc01_always_comb | STRICT_NOTEQUAL | STRICT_EQUAL | moved | tests/probe |
| SC/sc02_mod_func | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| SC/sc03_pkg_func | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| SC/sc04_genblock | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| SC/sc05_enum_scoped | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| SC/sc06_struct_scoped | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| SC/sc07_mixed_bare_scoped | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| SC/sc08_pkg_localparam | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| SC/sc09_interface | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| SC/sc10_shadow_pkg_cast | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SC/sc11_unit_localparam | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| SC/sc12_task_initial | STRICT_NOTEQUAL | STRICT_EQUAL | moved | tests/probe |
| SC/sc13_param_port | STRICT_NOTEQUAL | STRICT_EQUAL | moved | tests/probe |
| SC/sc14_two_uses_same | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SC/sc15_signed_td | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SM/sm01_param_before | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SM/sm02_two_tp_members | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SM/sm03_union_default | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| SM/sm04_overridden | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SM/sm05_body_param | STRICT_NOTEQUAL | STRICT_NOTEQUAL | same bytes | tools/probe |
| SM/sm06_pkg_and_tp | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| SM/sm07_nested_struct | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp01_union_ovr | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| TP/tp02_bit_default_struct | STRICT_NOTEQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp03_vecdefault_enum | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp04_logic_td_ovr | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| TP/tp05_two_insts | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp06_unpacked_dim | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| TP/tp07_multidim | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp08_int_default | STRICT_NOTEQUAL | STRICT_NOTEQUAL | same bytes | tools/probe |
| TP/tp09_inout_wire | NOT_EQUAL | NOT_EQUAL | moved | tools/probe |
| TP/tp10_pkg_struct_ovr | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp11_nonansi | NOT_EQUAL | STRICT_NOTEQUAL | moved | tests/probe |
| TP/tp12_signed_default | NOT_EQUAL | STRICT_EQUAL | moved | tests/probe |
| TP/tp13_struct_default_ovr | NOT_EQUAL | NOT_EQUAL | same bytes | tools/probe |
| TP/tp14_const_range_ovr | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |
| TP/tp15_internal_net | STRICT_EQUAL | STRICT_EQUAL | same bytes | tests/probe |

Totals (75 new cells): NOT_EQUAL -> STRICT_EQUAL 28, STRICT_NOTEQUAL -> STRICT_EQUAL 4,
NOT_EQUAL -> STRICT_NOTEQUAL 2 (pl12 fullname, tp11 line), STRICT_EQUAL -> STRICT_EQUAL 7
(controls at the abstain boundary), STRICT_NOTEQUAL unchanged 2 (tp08, sm05), NOT_EQUAL
unchanged 32 (18 with bytes moved; each moved cell's first difference is later than or the
same object as pristine's, checked one by one); pristine-right -> patched-wrong 0.
41 cases (39 STRICT_EQUAL, 2 STRICT_NOTEQUAL) moved to tests/probe/v11u541repro/cases with
LAW files; 34 stay here.

## Residues (patched, first differing object), ranked by how many cells share them

1. A module listing does not take Surelog's first-writer-per-name across two wildcard imports
   (`import a::*; import b::*;` with `t` in both lists both). PL pl13 shows it under the law;
   PLX px19 (no shadow) shows the same first divergence on pristine and patched, so it is a
   pre-existing residue the law exposes, not a law break.
2. A cross-package typedef-of-typedef reached transitively (`b::ww = a::w`, `b::tt = t5`):
   PL pl05, pl06 and PLX px20, px21 share the first divergence (the module's
   `ref_typespec work@dut.b::ww` has no counterpart); pristine-wrong in the no-shadow form too.
3. A package typedef whose range reads an imported parameter (`logic [W-1:0]`, W from a):
   pl11 and px22, the constant's fullname / value; pre-existing.
4. A package function returning a package typedef read at a module (`inc(i)`): pl04, px23,
   the `ref_typespec work@dut.i` actual; pre-existing.
5. TP: a union override (tp01), an unpacked port dim (tp06, moved forward to the next
   object), a struct default (tp13), a `wire` port (tp09: port typespec now right, the
   logic_net's vpiNetType remains), int default (tp08 STRICT_NOTEQUAL unchanged).
6. EA: union element (ea02), unpacked-struct member (ea05), package variable (ea06), function
   local (ea07), queue (ea08), packed typedef element (ea09, like the implementer's e05),
   wire (ea10, moved to vpiNetType), generate scope (ea11), parameterized dims (ea13, moved
   to the range operation), scoped package struct (ea14, moved to the net), unpacked typedef
   element (ea15).
7. SC: package function (sc03), generate (sc04, moved), mixed bare+scoped (sc07, moved),
   package localparam (sc08, moved), interface (sc09, moved), $unit localparam (sc11).
8. SM: union default (sm03, the law abstains: syntax kind is not StructType), body
   parameters (sm05 STRICT_NOTEQUAL, unchanged).

## Reproduce

    tools/probe/v11u541repro/grid.sh <out> <tag> <bin> tests/probe/v11u541repro/cases/*/* tools/probe/v11u541repro/cases/*/*
