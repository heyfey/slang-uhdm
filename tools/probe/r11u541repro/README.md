# r11u541 — typespec kind and name heads of pass 539's census (ranks 15, 16, 17, 29, 33)

Base c862089fc (the v1.88 matrix, passes 494-542; the work started at 1442a2c30 and was
rebased onto 004a09789, 84089ceea and c862089fc, and measured again at c862089fc). Five
switched laws (`R11U541_OFF=1` drops the pass). No independent verifier has run on this
pass, and no full tests/sweep.sh run either (the master gates at landing).

Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## The census rows at the base, split by the object that holds the typespec

| rank | head (golden / ours / field) | tests | face (holder, declared where) | this pass |
|---|---|---|---|---|
| 16 | logic_typespec / packed_array_typespec / struct/order | TypeParamBitsBoundType, packed_2d_row_single_index, typeparam_bits_ancestor_member, typeparam_cast_in_genblock | definition-view PORT `T [N-1:0] p`: T defaults to logic, the instance overrides it with a struct or enum (and names N) | § tpAggOvrDefPortDefault541 |
| 29 | packed_array_typespec / logic_typespec / vpiRange | enum_array_unpacked_elem_write, ff_whole_array_reset_varselect_elem_write, unpacked_array_typedef_packed_elem | definition-view NET of an unpacked array whose element is a packed array of an enum / struct typedef (`e_t [N-1:0] v [M]`) | § unpArrPkAggElemTs541 |
| 17 | logic_typespec / struct_typespec / vpiName | rp32_r5p_alu, _bru, _mdu, _wbu | the PACKAGE typedef listing: riscv_isa_i_pkg declares `csr_adr_t` (logic) and wildcard-imports riscv_priv_pkg, which declares a struct `csr_adr_t` | § pkgLocalTdBeatsImport541 |
| 15 B | logic_typespec / logic_typespec / name (strict) | PatternFieldParamDefault, pattern_field_param_default | the target of a cast WRITTEN with the package scope (`pk::size_t'(x)`) at a module-scope site | § scopedPkgTdCastListing541 |
| 15 A | same | FuncStruct, packed_typedef_elem_select | the § evalFuncLocalLitTs497 stamp on a literal stored in a package-function local typed by a package scalar typedef | residue (decoded, below) |
| 33 | struct_typespec / logic_typespec / vpiPacked | struct_member_typeparam_array, struct_arrayfield_nested_read, relayed_typeparam_dependent_default | a type parameter's anonymous packed struct DEFAULT whose members name other parameters | § tpAggDefaultBindsAtParam541 (first divergence moved, rows not equal) |
| 26, 32 | | func_nested_case_no_default, stamped_gen_param, struct_param_indexed_member_read; packed_typedef_elem_leaf_width, typaram_pav_dims, typedef_chain_dims | | not addressed (stamped_gen_param is the known corpus failure) |

## The laws

- § tpAggOvrDefPortDefault541 (src/ModuleEmit.cpp, the definition-port typespec;
  `R11U541_TPAGGOVRDEF_OFF`). Surelog compiles the definition's `T [N-1:0] p` against the
  definition component's own parameter list
  ([CompileType.cpp:2119-2129](../../../third_party/Surelog/src/DesignCompile/CompileType.cpp#L2119),
  `component->getParameters()` gives the type_parameter's DEFAULT typespec). It then wraps
  that default with the written ranges (:2137-2183), so golden's def port is
  § tpDimVecWraps510's logic_typespec over the default whatever the instance binds. Ours
  took the override-gated pending road, because tpVecLeafAlias120 reads the RESOLVED leaf
  and abstains on an aggregate. That road resolved the port against the instance's struct
  and wrote a packed_array_typespec over it. The law sets `vecDefault120` when
  tpAggregateLeafAlias41 names a type parameter whose default typespec is a logic or bit
  vector, so the existing branch (§ tpDimPortTsIsDefault41 + v11u510's AGGOVR wrapper)
  builds the wrapper. It abstains on an aggregate default.
- § unpArrPkAggElemTs541 (src/TypeEmit.cpp, makeTypespec's packed-array-of-typedef arm;
  `R11U541_UNPPKAGG_OFF`). writeNets compiles a net's typespec from the Signal's type node
  with its packed dimensions only
  ([UhdmWriter.cpp:873-886](../../../third_party/Surelog/src/DesignCompile/UhdmWriter.cpp#L873),
  Reduce::No). compileTypespec's named-type arm then wraps the enum or struct typedef in a
  packed_array_typespec (CompileType.cpp:2137-2145). The unpacked dimension only moves its
  end (UhdmWriter.cpp:884-885). Ours fell to the integral fallback, an empty
  logic_typespec. The arm now peels a fixed-size unpacked array before the packed walk.
- § pkgLocalTdBeatsImport541 (src/ParamEmit.cpp importShadowOf + the package import-clone
  builders, src/ModuleEmit.cpp the module's transitive import listing;
  `R11U541_PKGLOCALTD_OFF`). A package's datatype map holds one entry per name
  ([DesignComponent.cpp:108-117](../../../third_party/Surelog/src/Design/DesignComponent.cpp#L108)).
  The wildcard import emplaces the imported package's entries first
  ([CompileHelper.cpp:163-168](../../../third_party/Surelog/src/DesignCompile/CompileHelper.cpp#L163)),
  and under v1.88 the local typedef OVERWRITES its name (:686-692, `overwrite=true`). So
  the package lists its own `t` and every use binds it, and the imported same-named
  typedef is listed neither in the package nor in a module that imports the package. The
  v1.87 rule importShadowOf encoded (the import wins) answers "no shadow" under the law.
- § scopedPkgTdCastListing541 (src/ExprEmit.cpp, the named-typedef cast arm;
  `R11U541_SCOPEDCAST_OFF`). A cast written `pk::t'(x)` at a module-scope site takes no
  per-use clone. The scoped name reaches compileTypespec's paPackage_scope / paClass_scope
  arm (CompileType.cpp:1643-1690: `pack->getDataType(name)`, then `getTypespec()`), which
  returns the package TypeDef's typespec itself. The bare spelling under an import keeps
  the clone that compileDatastructureTypespec's SimpleType arm makes (:908-922). This is
  § castPkgVecTdBareViewClone123's measured split, at the arm its record does not reach.
- § tpAggDefaultBindsAtParam541 (src/TypeEmit.cpp makeTypeParamDefaultTs;
  `R11U541_TPAGGDFLT_OFF`). An anonymous packed struct default whose members name other
  parameters bound to ErrorType at `LookupLocation::max`, so § typeParamAnonAggDefault107
  abstained and the logic_typespec stand-in was written. Bound at
  `LookupLocation::after(<the type parameter>)` instead, it is § 107's struct_typespec
  (Surelog's paTYPE arm, CompileHelper.cpp:3760, then the paStruct_union arm,
  CompileType.cpp:1786-1906).

## Grid (`grid.sh`; golden = `surelog -parse -nobuiltin -nocache`)

Cases that read STRICT_EQUAL on the final binary moved to tests/probe/r11u541repro/cases
with a LAW file. The rest stay here.

| case | pristine 84089ceea | final laws (84089ceea build) | where |
|---|---|---|---|
| EA/e01_mod_enum_pk_unp | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e02_pkg_enum_pk_unp | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e03_scoped_enum_pk_unp | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e04_struct_pk_unp | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e05_vec_td_pk_unp | NOT_EQUAL | NOT_EQUAL | residue here |
| EA/e06_enum_pk_noUnp | STRICT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e07_enum_pk_unp_port | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| EA/e08_enum_pk_unp_2d | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW unpArrPkAggElemTs541) |
| NM/n01_pkgfunc_local | STRICT_NOTEQUAL | STRICT_NOTEQUAL | residue here |
| NM/n02_modfunc_local | STRICT_EQUAL | STRICT_EQUAL | here (control, no law) |
| NM/n03_modfunc_pkgtd_import | NOT_EQUAL | NOT_EQUAL | residue here |
| NM/n04_modfunc_pkgtd_scoped | STRICT_NOTEQUAL | STRICT_NOTEQUAL | residue here |
| NM/n05_pkgfunc_packed_ret | STRICT_NOTEQUAL | STRICT_NOTEQUAL | residue here |
| NM/n06_pkgfunc_no_literal | STRICT_EQUAL | STRICT_EQUAL | here (control, no law) |
| NM/n11_param_cast_scoped | STRICT_NOTEQUAL | STRICT_EQUAL | tests/probe (LAW scopedPkgTdCastListing541) |
| NM/n12_param_cast_imported | STRICT_EQUAL | STRICT_EQUAL | tests/probe (LAW scopedPkgTdCastListing541) |
| NM/n13_param_cast_modtd | NOT_EQUAL | NOT_EQUAL | residue here |
| NM/n14_param_cast_scoped_plain | STRICT_NOTEQUAL | STRICT_EQUAL | tests/probe (LAW scopedPkgTdCastListing541) |
| NM/n15_param_cast_scoped_top | STRICT_NOTEQUAL | STRICT_EQUAL | tests/probe (LAW scopedPkgTdCastListing541) |
| NM/n16_ca_cast_scoped | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW scopedPkgTdCastListing541) |
| RP/r01_import_shadow_struct | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW pkgLocalTdBeatsImport541) |
| RP/r02_import_shadow_unused | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW pkgLocalTdBeatsImport541) |
| RP/r03_no_import_same_name | STRICT_EQUAL | STRICT_EQUAL | tests/probe (LAW pkgLocalTdBeatsImport541) |
| RP/r04_import_shadow_struct_used | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW pkgLocalTdBeatsImport541) |
| SM/s01_tp_default_struct_member_tp | NOT_EQUAL | NOT_EQUAL | residue here |
| SM/s02_tp_default_struct_member_tp_nodim | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggDefaultBindsAtParam541) |
| SM/s03_tp_default_struct_plain | STRICT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggDefaultBindsAtParam541) |
| SM/s04_tp_default_struct_member_tp_param | NOT_EQUAL | NOT_EQUAL | residue here |
| TP/t01_struct_ovr_n_ovr | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t02_struct_ovr_n_kept | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t03_enum_ovr_n_ovr | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t04_vecdflt_struct_ovr | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t05_vec_ovr_n_ovr | STRICT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t06_relay_struct | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t07_two_dims | NOT_EQUAL | STRICT_EQUAL | tests/probe (LAW tpAggOvrDefPortDefault541) |
| TP/t08_output_port | NOT_EQUAL | STRICT_NOTEQUAL | residue here |

The 25 moved cases read EQUAL / strict-equal on the final binary (scripts/check_probe.py --filter r11u541repro: EQUAL=25 of 25, strict equal=25). The grid columns were measured at 84089ceea (pristine and the same five laws); the grid was not re-run at c862089fc.

## Residues (first differing object, final binary)

- NM n01, n05 (and FuncStruct, packed_typedef_elem_select's function locals): golden's
  literal stamp is the variable's own per-use copy `w_t` (vpiTypedefAlias -> `p::w_t`); ours
  stamps the listing object `p::w_t`. ExprEval::setValueInInstance reads
  `local_vars[lhsname]` (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:7876-7896),
  and § evalFuncLocalLitTs497 stamps before LAW S (bareScalarTypedefVarTs) moves the
  variable to the copy. A design-final re-point after LAW S was written and dropped: the
  stamped constant's parent chain does not reach the function at that point, and the
  version that records the walked subroutine could not be measured in this session.
- NM n03 (module function, imported typedef): the same stamp, cmp-visible. n04 (scoped
  `p::w_t` formals): golden mints a `p::w_t` copy at the formal's span. n13 (module typedef
  cast in a localparam): an integer_typespec where golden has `size_t`.
- TP t08 (an OUTPUT `T [N-1:0]` port): uhdm-cmp equal; strict `fullname` of the elaborated
  struct's member refs (`s_t.a` vs ours `work@dut.u.T.s_t.a`).
- EA e05 (a VECTOR typedef element `w_t [1:0] v [2]`): unchanged, a different object.
- SM s01, s04 (the struct default with an `entry_t [N-1:0]` member): the default is a
  struct_typespec now. The next difference is the port typed by the default-struct
  parameter (golden packed_array_typespec 10:35, ours the element struct).
- Rows: typeparam_cast_in_genblock (the gen-scope cast's ref_typespec name),
  relayed_typeparam_dependent_default (a packed_array_typespec port wrapper over the
  relayed struct), struct_member_typeparam_array (the member range's operation),
  struct_arrayfield_nested_read (member ref fullname `bundle_t.arr` vs golden `arr`),
  enum_array_unpacked_elem_write and ff_whole_array_reset_varselect_elem_write (fullname
  `q_e.W` of the enum's base range refs), rp32_r5p_* (`type`: a constant golden folds,
  riscv_priv_pkg.sv 31:21).

## Movers

Predicted by name before the measurement, from the census and a fence-filtered scan of
the uhdm2rtlil and Surelog test sources for the five shapes (`pk::T'(`,
`T_e [..] v [..]`, `parameter type T = struct`, `parameter type T = logic`): the target
rows above. Also, as possible movers that must stay put: CastWidthFromPackage,
PackageCast, blocklocal_struct_width, yosys_issue_2114_package_enum_in_interface,
port_chained_type_param, rp32_r5p_gpr_1r1w, rp32_r5p_mouse, rp32_r5p_mouse_soc_simple_top
(uhdm2rtlil, CMP_EQUAL), and TypedefPack, GenForBitsTypeParamNested,
LocalParamShadowsImport, ParamPortBareType, PositionalTypeParam,
StructParamPatternChildOverride, TypeParam, TypeParamBitsOverride, TypeParamCastBoundType,
TypeParamElab, TypeParamOverride, TypeParamPortBits, TypeParamRelayNameCapture,
VirtualClass (Surelog suite).

Final binary at c862089fc against the master's control /tmp/int542 (same rows):

| set | rows | moved | detail |
|---|---|---|---|
| Surelog suite, targets + predicted (17 tests x 2 modes) | 34 | 4 | PatternFieldParamDefault d/t STRICT_NOTEQUAL name(2) -> CMP_EQUAL strict-equal; TypeParamBitsBoundType d/t CMP_NOTEQUAL -> CMP_EQUAL strict-equal |
| uhdm2rtlil, targets + predicted + 60 random CMP_EQUAL (89 tests x 2) | 178 | 22 | to CMP_EQUAL strict-equal: packed_2d_row_single_index, pattern_field_param_default, typeparam_bits_ancestor_member, unpacked_array_typedef_packed_elem (d/t, 8 rows); CMP_NOTEQUAL -> STRICT_NOTEQUAL: enum_array_unpacked_elem_write fullname(16), ff_whole_array_reset_varselect_elem_write fullname(32), rp32_r5p_alu, _bru, _mdu, _wbu type(1), struct_arrayfield_nested_read fullname(4) (d/t, 14 rows) |
| probe: 300 random + every case of r11u510, v11u510, r11u523, v11u523, r11u525, v11u525 | 458 | 0 | |
| sv-tests, 40 random | 40 | 0 | |
| this pass's moved cases | 25 | | EQUAL 25 |

Every mover is a predicted target row and moved toward golden. No predicted CMP_EQUAL row
moved; regressions 0. Still not equal among the targets: FuncStruct d/t,
packed_typedef_elem_select d/t (rank 15 A), typeparam_cast_in_genblock d/t,
relayed_typeparam_dependent_default d/t, struct_member_typeparam_array d/t, and ranks 26/32.
The downstream stage was not run. All claims here are database rows.

## Reproduce

    tools/probe/r11u541repro/grid.sh <bin> <out> tools/probe/r11u541repro/cases/*/* tests/probe/r11u541repro/cases/*/*
    python3 tools/probe/r11u541repro/sample.py <control dir> <out dir>   # the boundary filters (seed 541)
