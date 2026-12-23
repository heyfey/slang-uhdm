# r11u590repro: a generate-block declaration typed by a bare type name is a statement (implementer pass 590)

Base 333ef1500 (Surelog / UHDM v1.94, uhdm2rtlil v0.71.2, slang v12.2).
Direction in every diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` =
ours. **No independent verifier has run on this pass yet.**

## Head

After the v1.94 pin move, the definition view's `named_begin` of a generate
block holds statements ours lacks: golden-only `vpiOpType`, `named_begin`
under `gen_if` / `gen_for` / `case_item` / `gen_if_else`. 156 probe cases and
36 suite rows (18 tests) carried it.

## Cause in Surelog

Surelog bc4bb7bf9d (#4314, in v1.94) added a `paNet_declaration` arm to
`compileStmt` (CompileStmt.cpp:941-988). A declaration `T w;` whose type
is a bare user type name parses as a Net_declaration. In a generate block
of a module DEFINITION it now goes through `compileVariable`
(CompileType.cpp:251-436) and becomes a statement of the block. Surelog's
source told us where the boundaries are. Every clause below was proved on
the golden grid.

## Law § defGenBareNamedTypeStmt590 (switch R11U590_DEFGENNAMED_OFF)

Site: src/ModuleEmit.cpp, the gen-block data-declaration loop of the
def-view `emitBranch`, before the older qualified-name arm (§ 9). State
`defGenBlockTdTs590()` at the end of src/law/LawState.h.

Rule. Golden emits one `assignment` per declarator, appended to the block's
statements. The assignment is blocking, has vpiOpType 82, spans the
declarator, and has an Rhs only when an initializer is written. Its Lhs
depends on what the type name resolves to:

| clause | golden Lhs | pair (case path; tests/probe/r11u590repro/cases unless marked tools/) |
|---|---|---|
| the name resolves in the definition's compilation unit to a typedef (`$unit`, or one brought by a file-scope import) | the typedef's own var class (struct_var, union_var, enum_var, logic_var, bit_var, int_var, ...) bound to the SHARED typespec | O/u_st (unit: struct_var) vs O/m_st (module typedef: ref_var); O/fu_st (file import: struct_var) vs O/pw_st (import inside the module: ref_var) |
| a typedef of the module shadows a unit typedef | the unit one wins | O/sh_st, O/shg_st |
| the name resolves in the unit to a class (also generic default, file import) | class_var with a fresh class_typespec at the type name | K/cu, K/cupar, K/cfu, K/cfupar, K/cuvirt vs K/cm, K/cg (module / block class: ref_var) |
| unit typedef of a class | ref_var + unsupported_typespec | K/cutd vs K/cu |
| a typedef of the SAME block | var class + a def-view copy of the typespec (bare name, unparented, one per typedef); a vector / atom copy carries a Typedef_alias ref to a twin copy | O/g_st, O/g_en, O/g_vec vs O/go_st (outer block: ref_var) |
| same block, alias of a type name | ref_var + unsupported_typespec | O/g_al vs O/g_vec |
| everything else: module typedef, import inside the module (wildcard or explicit), type parameter, outer-block typedef, module or block class, covergroup | ref_var + unsupported_typespec named and spanned at the type name | O/m_*, O/pw_*, O/pe_*, O/tp_*, O/go_st, K/cm, K/cg, tools/ K/covg |
| unpacked dims (fixed, range, queue, dynamic) | nothing on the Lhs | F/u_plain vs F/u_udim, F/u_urange; tools/ F/u_queue, F/u_dyn |
| `var`, `static`, `const` forms; two declarators | stmt-ified alike; `const` sets VpiConstantVariable; one statement per declarator | F/u_var, F/u_static, F/u_two; tools/ F/u_const |
| block enum copy | built without the syntax override, spanned over the whole typedef, base ref fullname bare; no written base type → no base ref; a base range that names an identifier → every enum const VpiSize 1 | E/lit vs E/gpar; E/noran; E/int |
| block struct copy, member written with a type name | resolved like a declaration: CU typedef kept, else unsupported_typespec at the member type name | M/unit_st, M/mod_st, M/blk_al vs M/lit |
| generate construct | if, else, for, case, nested, unnamed, region, interface alike | C/* (20 cases) |

The Rhs (tools/ F/u_init, F/u_initv, F/u_init_pos, F/u_init_op, K/cuinit)
reuses § 202's initializer emission. A `null` becomes an unparented constant
(UINT:0, size 64, vpiNullConst). Constants inside an assignment pattern are
unparented. In these cases the def view equals golden. The remaining
difference is in the elaborated view (see residues).

Abstentions (named; the case stays in tools/):
- O/u_ua: a `$unit` typedef of an unpacked array. Golden writes array_var.
- O/u_pas: a packed array over a non-scalar element. Golden binds a packed_array_typespec our registry does not hold.
- O/u_real, O/u_str: real/string have no shared object.
- M/blk_st, blk_vec, blk_pa, unit_pa, mod_pa: block struct members that need a binding or dims we do not model.
- Any var class not in the law's tables.

## Measurements (final binary)

- Grid, 139 cases, pristine → law:
  - 66 CMP_FAIL → EQUAL
  - 9 CMP_FAIL → STRICT_NOTEQUAL
  - 6 EQUAL and 1 STRICT_NOTEQUAL unchanged
  - 57 CMP_FAIL stay CMP_FAIL
- 82 cases moved to tests/probe/r11u590repro/cases with LAW files.
- The elaborated view (the slang dump from uhdmtopModules to weaklyReferenced) is byte-identical to pristine on all 139 cases. The law touches only the definition view.
- R11U590_DEFGENNAMED_OFF=1 gives output byte-identical to the pristine binary on 295 inputs (the grid plus the 156 target cases).
- Target probe cases: 144 EQUAL, 12 STRICT_NOTEQUAL. Each of the 12 matches its v1.92 baseline status.
- Suite rows (verify_golden with filter): 20 of 36 convert, regressions=0.
  - uhdm2rtlil, both modes: genscope_enum_array_port, genscope_enum_const, genscope_struct_member, ibex_wb_stage, inst_out_elem_array, nested_gen_struct_member, typaram_sig_header_localparam
  - surelog, both modes: GenTypeParamVarDecl, IfGenTypeBinding, TypeDefGenScope

Full gate (tests/sweep.sh, all five stages, final binary): exit 0.
- probe: regressions=0, conversions=144, changes=12 (each change is NOT_EQUAL → STRICT_NOTEQUAL), only-fresh=82 (this pass's new cases)
- surelog: regressions=0, conversions=6
- uhdm2rtlil: regressions=0, conversions=20 (the 14 predicted, plus genscope_struct_array_elem_field_case_write, ibex_ex_block and ibex_multdiv_fast in both modes)
- downstream: regressions=0
- sv-tests: regressions=0, conversions=2 (bsg_wormhole_concentrator_in, bsg_wormhole_router: DIFFERENT → EQUAL)

## Residues, by first difference after the law

- Elaborated view only (def view SAME): grid cases F/*_init*, F/*_const, F/*_queue, F/u_dyn, K/covg, K/cuinit, O/*_un, O/g_us, O/fu_*, O/u_real, O/u_str (gen_scope), O/*_int, O/u_byte, O/u_integer (var), O/*_vec (decompile), O/g_vec, O/g_int, O/g_al, O/g_alu, O/g_pq (the elaborated gen_scope lacks the block typedef), E/mlp, E/mpar (elab enum const size). Rows: gen_enum_const_parent_shadow (named_begin), genscope_packed3d_indexed_partsel and typeparam_genscope_struct (decompile).
- A packed dimension over a named type: F/u_pdim (§ 9's packed arm writes ref_var, golden packed_array_var). Rows: genscope_packed_be and genscope_fifo_dyn_write (golden stmt-ifies `T [N] w;` for a module/block typedef, ours writes nothing).
- Qualified names `p::T` (older § 9 arm): O/q_vec, O/q_int, O/q_un, O/q_us.
- Anonymous enum/struct declarations: M/anon_en, M/anon_st (another cluster).
- Abstentions: O/u_ua, O/u_pas, M/blk_*, M/unit_pa, M/mod_pa, K/cpq.
- Rows with another first difference: genfor_local_unpacked_array_pattern_assign (constant decompile in a pattern), genscope_member_partsel_func_bound (func_call span), genscope_struct_array_elem_member_write (constant parent).

## Files

- gen_grid.py: writes the grids.
- run_grid.sh: verdict per case plus the def-view statement summary.
- defstmts.py: the def-view assignment summary.
- defblocks.py: compares the def-view named_begin blocks text for text.
