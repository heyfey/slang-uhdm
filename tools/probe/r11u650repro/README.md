# r11u650repro: whole objects golden lists that ours does not write

Implementer of pass 650 on the matrix slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4 (base 55bd3d0be). No independent verifier has run yet
(the campaign's verifier follows).

Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Table by cause (both modes read; d = default, t = the test's flags)

| test | first difference | where / view | cause | taken |
|---|---|---|---|---|
| varsel_flat_alias_elem_write (u, d/t) | `enum_const CR_Count` golden-only | def view: the `vpiActual` of the `ref_obj CR_Count` in port `r_i`'s array_typespec size `[CR_Count]` (header import) | the port size's late binding answers an enum constant | yes: `§ portDimEnumConstBind650` |
| varsel_flat_alias_elem_write | `constant INT:7 / vpiIntConst` vs ours `UINT:7 / vpiUIntConst` | elab view: `array_net u.r_i` range, the fold of `[CR_Count]` under `- 1` | a size dimension naming an enum constant folds to the enum's own value | yes: `§ dimSizeEnumConstFoldIsEnumValue650` |
| paramod_struct_default_array_fill (u, d/t) | `package p` golden-only | the `vpiInstance` of the `p::sel_e` copy under the struct parameter copy `DynDefault.dyn_t.mul_op_b_sel` (and `dyn_t.mul_op_b_sel`) | the member's enum copy is instanced at the enum's home package | yes: `§ memberEnumCloneEnumHome650` |
| paramod_struct_default_array_fill | `struct_typespec dyn_t` end 56:16 vs ours 40:4 | elab parameter `DynDefault`'s typespec copy (strict field) | a parameter's typespec copy takes the module typedef's stretched end | yes: `§ paramTsCloneTakesStretchedEnd650` |
| ibex_top, ibex_top_tracing (u, d/t) | `enum_const MuBi4True` under `prim_mubi_pkg::mubi4_t` | the strict pairing of a package enum's constants; the row's dumps differ in 282k lines (struct spans, pmp_cfg_t, mubi function refs, ...) | long tail, several causes; the first is not the enum constant of this pass's laws | no |
| genscope_func_stream_slice_param, genscope_func_typedef_multirange (u, d/t) | `gen_scope` golden-only under `gen_scope_array gen_out_non_linear` | def view: a typedef declared in a generate block is not listed (`vpiTypedef logic_typespec matrix_col_t`); elab: generate-local localparams read in nested loops fold (`NumSboxes` -> `INT:16` with an int typespec) where ours keeps the ref | two or more causes, 2800-3000 dump lines | no |
| BlockPackageImport (s, d/t) | `module_inst` golden-only (the module's lists) | def and elab: an `import` declared in a procedural block is listed as a MODULE item: `import_typespec (p)` at the first import item and the package's subroutines in `vpiTaskFunc` (cells g7 w / n / wn in the scratch of this pass: `initial begin import p::*; ... end` lists `p::f` even when unused) | a block-level import acts as a module-level one: every import site of the exporter (87 `WildcardImport` arms) reads only `body.members()` | no: the rule is clear, the change touches every import arm; left for its own pass |
| foreach_typeparam_packed_array_elems (u, d/t) | `module_inst work@dut` golden-only | elab view: a top port `input p::data_t [0:0] d1` is a `packed_array_var` (vpiVariables) in golden, a `logic_net` in ours, and the element typespec is named `data_t` (not `p::data_t`) | packed array of a package typedef at a top port; near pass 648's ground (bounds of packed arrays over package typedefs) | no |
| hex_literal_wildcard_digits (u, d/t) | `package p` golden-only | the `vpiInstance` / ordering of the `int_typespec` copies of package localparams `localparam [dev_w-1:0] UCODE` read through `inside` | ranged untyped package parameters' typespec copies (spans, ranges, instance); pass 646's package ground | no |

## Laws

### § memberEnumCloneEnumHome650 (R11U650_MEMBERENUMHOME_OFF)

Sites: `src/TypeEmit.cpp`, buildStructTs and buildUnionTs, the package-enum
member arm of a struct/union PARAMETER copy (structCloneMemberRefParent).
The older arm (wave 59, no law name) instances the member's enum copy at
the struct's CONTAINER package (none for a module struct). Golden instances
it at the ENUM's own home package: module struct over `p::e_t` (EI/ei01,
ei04 parameterized, ei05 imported, ei06 `parameter`, ei07 union, ei11
interface), and a struct in package `q` over `p::e_t` (ei02: golden `p`,
ours `q`, an unreached object there). This law takes the cell over under
its switch; the older code is untouched.

### § paramTsCloneTakesStretchedEnd650 (R11U650_PARAMTSSTRETCH_OFF)

Sites: record in `src/TypeEmit.cpp` emitTypedefs (module struct and union
listings, declaration span); drain `paramTsStretchDrain650` in
`src/UhdmExporter.cpp`, called before the save in `uhdm_main.cpp` (the
parameters' typespec copies are minted late). When the module typedef's
listing END was moved (§ defNetTypedefEndWrite134, `s_t arr [2];`), every
struct/union typespec of that name still at the declaration span whose
parent is a ref_typespec held by a PARAMETER's `vpiTypespec`, in the same
definition, takes the moved end. Golden st01: the parameter's copy
2:11-4:14, the pattern operation's copy 2:11-2:46.

### § portDimEnumConstBind650 (R11U650_PORTDIMENUM_OFF)

Site: `src/TypeEmit.cpp` buildUnpackedRanges, the def-view size reference
beside § unitPortDimBind580. A port's array_typespec or a subroutine
argument's io_decl size `[C]` naming an enum constant (header-imported,
`$unit`) binds the enum_const; a module parameter stays dangling (PD/p).

### § dimSizeEnumConstFoldIsEnumValue650 (R11U650_DIMENUMFOLD_OFF)

Site: `src/TypeEmit.cpp` buildUnpackedRanges, the generic fold arm of a
size dimension. `[C]` naming an enum constant folds to the enum_const's
own value: `INT:<v>`, vpiIntConst, the enum_const's size (3 for a
`logic [2:0]` base, 64 for none). Parameters keep their encodings (DF/l,
u, n, b).

The clause table is `CLAUSES`.

## Grid (both modes, pristine P / patched N)

Cases under `tests/probe/r11u650repro/cases/{EI,ST,PD,DF}` (EQUAL in both
modes on the final binary) and residues under
`tools/probe/r11u650repro/cases/`.

| grid | cells | golden differs from base | patched right | new objects (idnew, both modes) |
|---|---|---|---|---|
| EI | 13 | 9 (ei01 04 05 06 07 09 10 11; ei02 unreached) | 9 | 0 |
| ST | 15 | 9 (st02 04 11 14 + unreached in 01 06; residues 05 07 10 12 13 15) | 6 reached (st02 04 11 14 + st01 06 copies), residues abstain | 0 |
| PD | 9 | 7 (a b cu o t; i q residues) | 5 | 0 |
| DF | 9 | 5 (e e2 m; e3 pk residues) | 3 | 0 |

Cells equal on the base keep their parent records (strictcmp.parent
`--parent 3`, both modes: no change).

Residues: ST/st05 (union: the elaborated variable kind differs first),
st07 (an initialized array: other differences first), st10 (two
overriding instances), st12 (interface), st13 (declarator in a generate
block), st15 (a formal moved the typedef); PD/i (interface definition's
array net), PD/q (`pk::C`: golden keeps the ref in the elab fold);
DF/pk (packed range bound `[C:0]` folds INT at size 3 in golden, ours
UINT 64), DF/e3 (`enum int unsigned`: golden's enum_consts are INT, ours
UINT).

## Predicted movers

Conversions: uhdm2rtlil varsel_flat_alias_elem_write and
paramod_struct_default_array_fill, both modes (4 rows). Possible further
movers: any suite row with a module struct parameter over a package enum,
a stretched module typedef with a struct parameter, or an enum constant as
an unpacked size; none other is named in advance. The probe stage: this
pass's new cases only.

## Gate (implementer: stages probe, surelog, uhdm2rtlil)

Frozen final binary, one run, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=35 (this pass's cases)
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0
      paramod_struct_default_array_fill default/testflags CMP_NOTEQUAL -> CMP_EQUAL
      varsel_flat_alias_elem_write     default/testflags CMP_NOTEQUAL -> CMP_EQUAL

The movers are the predicted four. svtests and downstream were not run
(predicted: no sv-tests row moves by verdict; the four conversions are
uhdm2rtlil rows whose downstream verdict the master's gate reads).

## Content scan (against the control sweep of the base)

Rows whose bytes moved and whose pristine rerun on the row's own command
line still differs (the rest is checkout-path noise: SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard, ApbSlave, 15 ibex_* rows, prim_lfsr_perm):

| row | law | read against golden |
|---|---|---|
| uhdm2rtlil ibex_cs_registers, ibex_top, ibex_top_tracing (d/t, open) | memberEnumCloneEnumHome650 | the `ibex_pkg::*_e` copies under the module structs `dcsr_t`, `status_t`, `status_stk_t` and their parameter copies take `vpiInstance ibex_pkg`: priv_lvl_e 9/9, x_debug_ver_e 3/3, dbg_cause_e 5 instanced in golden, 0/0/2 before, 9/3/5 after; the only change of the row (15 added `vpiInstance`). Toward |
| uhdm2rtlil union_array_elem_member_write (d/t, open) | dimSizeEnumConstFoldIsEnumValue650 | a size fold now `INT:3 / vpiIntConst` as golden; golden-diff 8 -> 4 dump lines. Toward |
| uhdm2rtlil elem_copy_field_write_alias (d/t, open) | paramTsCloneTakesStretchedEnd650 | the `CtrlDefault` parameter copy of `ctrl_t` now ends 45:25 as golden; golden's second copy (under the `'0` constant's ref_typespec, 38:4) is one ours does not write (older difference; ours binds that ref to the parameter's copy). Golden-diff 145 -> 129 lines. Toward |
| uhdm2rtlil array_default_struct_enum_member, array_elem_field_write_whole_default, array2d_enum_struct_row_default (d/t, equal) | memberEnumCloneEnumHome650 / paramTsCloneTakesStretchedEnd650 | the multiset of struct/enum typespec spans and instances now equals golden's; rows stay equal |
| probe r11u624repro A/*, v11u624repro D/E/QB (41 cases, equal) | paramTsCloneTakesStretchedEnd650 | the parameter's copy of a module struct with an array declarator now ends where golden's does (a field the strict comparator excuses for copies); all stay STRICT_EQUAL; per span the multiset equals golden's |
| surelog Tnoc (d/t, open) | memberEnumCloneEnumHome650 | 203 firings, all `...u_selector.DEFAULT.DATA_TYPE.flit_type`: a parameter typed by a TYPE parameter overridden by an interface struct. Golden lists no struct copy there (residue EI/ei14_typeparam: golden's `DEF` takes the type parameter's default `logic_typespec`, ours a struct copy, an older difference); the law writes `vpiInstance` on the member copy inside that object. No object added; content inside an object golden lacks: neutral |

## Residues added after the gate

EI/ei14_typeparam (the Tnoc shape above), a CLAUSES abstention.
