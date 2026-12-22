# r11u788repro: the base of a dotted read in a copy reached through a provider

Base: the pushed head ef1cee9da2 plus pass 783 as delivered (a local
commit). Implementer pass; the master assigns the verifier. No independent
verifier has run on these laws yet.

Targets, in order: uvm_param_vif_config_db (structural), cause C
(uvm_many_to_one, uvm_use_models_pipelined_get_put: the `edges_t` copy) and
cause A (uvm_ac_config_db: `actual`). The pass delivers after cause P, which
took two rules; C and A are left open (below).

## The rows on the base and after the laws

| Row | Base | After both laws |
|---|---|---|
| uvm_param_vif_config_db | NOT_EQUAL stage1; past stage one depth at uvm_misc.svh 162 `string_in.len()` in tb_params_pkg's copy | NOT_EQUAL stage1; past stage one the walk is equal (1185937 objects); the stage-one difference left is a residue the base has too (below) |
| uvm_many_to_one | STRICT_NOTEQUAL type | the same bytes |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type | the same bytes |
| uvm_ac_config_db | STRICT_NOTEQUAL actual | the same bytes |

After the first law alone the param_vif walk moved to uvm_globals.svh 553
(`str.substr(s,e-1)` in tb_params_pkg's uvm_split_string), the second law's
site.

## § hierBaseKeepsOwnFormal788

src/TypeEmit.cpp, in the hier_path half of § cloneViaProviderTopClone476
(reHomeLateDrain476). Switch `R11U788_HIERBASEOWN_OFF` (it also turns the
second law off; with it set, every P cell and all 79 cases of
tests/probe/r11u476repro and v11u476repro give the base's bytes in both
views).

Pass 476 moved every element of a hier_path in a copy reached through a
provider (`package b; import a::*;` where a imports up and b does not) to
the provider's top-view clone's formal. Surelog v1.96's golden binds the
FIRST element, when it is a formal, to the copy's OWN formal, in both views
(P/p01, p02, p06 a task, p07 three levels, p08 a class handle, p11). A later
member element resolved to a formal of its name keeps the provider's
(p10, p11), and a base bound to a body local still moves to the provider's
local (p17, the paren-less TF-ITEM production; pass 476's
`p_.get_randstate()` in uvm_component::m_set_cl_msg_args, which the
param_vif row showed when the first build also held locals).

## § hierCallArgProviderDef788

The same site. Switch `R11U788_HIERARGDEF_OFF`.

Surelog binds a reference written directly as an argument of a method call
in the path to the path base's formal (`str.substr(s, s + 1)`: golden `s`
-> io_decl `str`, in every copy; a Surelog quirk, ours already reproduces it
in the home and the direct importers). In a copy reached through a provider
golden keeps what the copy's source bound: the provider copy's formal of
that name (P/p12, p13 a formal, p14 a local). The operand of an argument
expression (`s + 1`) stays the copy's own (p12). An argument bound to its
own formal (the base a package variable, p16; UVM
`uvm_random_seed_table_lookup.exists(inst_id)`) stays the copy's own.

## Grid (both views, nd = parse, ne = elaborated)

Converters (STRICT_NOTEQUAL on the base, STRICT_EQUAL with the laws, both
views): p01, p02, p06, p07, p08, p11, p12, p13, p14. Unchanged bytes and
equal: p03, p04, p05, p09, p10, p16, p17, p18.

Neighbours: the 79 cases of tests/probe/r11u476repro and v11u476repro give
the base's bytes except five that move toward golden: CC/cc10, CC/cc11,
VP/vp07, VP/vp17, VP/vp24 read STRICT_EQUAL in the parse view (the view
golden_probe.csv records); in the elaborated view cc10 and vp17 read
STRICT_EQUAL, cc11, vp07 and vp24 keep their first divergence.

r11u241repro/cases/CF/e09 (q reaches r's `rf` through p; `v.a` with `v` a
formal) moves in the parse view from differ:depth at #241 to differ:line at
#280: the base of `v.a` binds q's own `v` as golden does, and the four line
differences now reached are the typespec copies of § cloneAggTsAtHomeListing241
(every ref_typespec target is the base's; no new object). The elaborated
view keeps its first divergence.

## Residues

- P/p19 (tools/probe/r11u788repro/cases/P): the import inside a generate
  block. Past stage one the walk is equal with both laws; stage one fails
  on the block import's typedef listing (import_typespec), pass 787's cause.
- uvm_param_vif_config_db, stage one: the typedef `uvm_pack_bitstream_t`'s
  bit_typespec carries vpiInstance sfr_test_pkg where golden has uvm_pkg
  (uhdm-cmp's lhsPath package(uvm_pkg) / rhsPath package(sfr_test_pkg)).
  The base writes the same; not reproduced on a cell yet.
- Cause C (the `edges_t` copy): the home ref_var of the loop variable of
  `foreach (x.prop[k])` in uvm_phase.svh is typed with the typedef's own
  array_typespec where golden uses the property's array_var-parented copy;
  § cloneLvSharesHomeUnitTs465 (the $unit import of uvm_pkg) sets it. The
  cells without a $unit import read EQUAL on the base; the ones with it
  fail stage one on other causes first. No minimal cell yet.
- Cause A: golden binds the indexed_part_select `data` in
  `accesses[i0].data[i1*8+:8]` (uvm_reg_map.svh 2245, a local queue of
  structs) to the struct's typespec_member in every importer copy; ours
  leaves it null. Three cells bind correctly on the base; no minimal cell yet.
