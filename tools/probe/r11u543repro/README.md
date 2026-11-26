# r11u543: Surelog v1.88's per-parent genblk counter and the unnamed-block splice

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). Base 84089ceea (passes 540 and 538 landed; the work started at 004a09789 and
was rebased). Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Census heads taken

Rank 22 of pass 539's census (tools/probe/r11u539repro/census.md): `gen_scope_array / gen_scope_array /
vpiName`, 6 rows. 4 of them (GenBlockSiblingNames d/t, GenerateUnnamed d/t) are this pass's laws.
The other 2 (jeras_tcb_gpio d/t) are a different cause: the interface `tcb_if` takes the `DLY == 0` arm
(`gen_rsp`) where golden takes the else arm (`gen_dly.gen_rsp`, DLY = 1). That is a parameter value in
an interface instance, not a name. It is a residue.

The other heads in the brief, read at 9e7fd8fa6 (/tmp/int539 databases) and re-run at base
(every row's status matched the control), are all single-test shapes. None was taken:

| head | tests | first divergence (LHS golden / RHS ours) |
|---|---|---|
| 11 ref_obj fullname | pkg_param_elem_select | index ref_obj of `pkg::P[idx]`: `sbox_pkg::SBOX4::idx_dyn` / `work@m.idx_dyn` |
| | genscope_memory_dyn_index | `g[N - 1].dout_reg`: bit_select base / hier_path, ref_obj `...dout_reg.g.N` / `...dout_reg.N` |
| | BitsSelectedMember | struct_net `app_i.app_i` / array_net `app_i` |
| | typeparam_relay_name_capture, TypeParamRelayNameCapture | relayed type parameter clone: `r_t.data.W` / `work@slave.data_t.W` |
| 23 hier_path vpiFullName | genscope_member_partsel_func_bound | `addr[31-:]` (a func_call bound renders empty) / `addr[31-:idx_width(StrbW)]` |
| | iface_array_elem_member_partsel | the bound is an operation and renders in full / ours `[:0]` |
| | hierpath_packed_elem_field_partsel | 3 path elements (bit_select, ref_obj `tag`, part_select) / 2 (bit_select, part_select `tag`) |
| 24 int_typespec vpiParent | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base | the folded parameter constant's int_typespec spans the `int` keyword / the whole `parameter int W = 8` |
| 28 package vpiName | PackedEnumArrayPattern, enum_funcsized_member_replication, param_dyn_elem_select | a package `typedef enum_t [N:0] t` is a packed_array_typespec (with typedef alias), absent from the allPackages view / logic_typespec in both views |
| 31 ref_typespec under ? | array_default_struct_enum_member, array2d_enum_struct_row_default, array_elem_field_write_whole_default | def-view struct-pattern localparam: golden reduces the pattern (plain constants, parentless ref_typespec to the struct) / ours keeps tagged_patterns |
| 34 bit_select fullname | genscope_struct_array_elem_member_write, iface_member_select_shadowed_by_local | full-name path of a member select (`work@dut.g1.l.ops[2].ew8[1].ew8` / `l.ops[2].ew8[1]`; `mem_bank` level missing) |
| 35 constant vs bit_select | DefaultPatternPackedWords, packed_param_array_elem_if_arm | golden folds a cont_assign Rhs to a constant in the elaborated view / ours keeps the select |

## Laws

`R11U543_OFF` drops all four. Each law depends on the one before (a switch turns off the ones after it).

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § genBlkPerParent543 | R11U543_GENBLKPERPARENT_OFF | src/ModuleEmit.cpp, `genResetName9` in emitGenScopes | DesignElaboration.cpp:780-783 `m_genBlkIndex.try_emplace(parent, 1)`: the genblk counter is kept per parent ModuleInstance. A block that is elaborated item by item (DesignElaboration.cpp:1537-1539, `while (blockId) elaborateInstance_(..., child, ...)`) keeps one counter across its items | The v1.87 restart (`genblk1` for every unnamed child of an unnamed block or of a named else-if arm, the r9genun law) no longer happens. The name is slang's LRM index (`genblk2` for the second construct). |
| § genBlkHoistAny543 | R11U543_GENBLKHOISTANY_OFF | `genHoists9` | reduceUnnamedBlocks_ (DesignElaboration.cpp:2849-2866): the unnamed parent is spliced when ANY child triggers. A trigger is a `genblk` child whose leaf equals the parent's, or a named child. overrideParentChild then moves ALL the parent's sub-instances up (ModuleInstance.cpp:386-394) | An unnamed block with at least one triggering child is hoisted with every child. A child of a different `genblkN` name no longer blocks the hoist. An unnamed loop never triggers, because its leaf is `genblkN[i]` (g12, g17). The netlist guards are unchanged. |
| § genBlkHoistNoTrig543 | R11U543_GENBLKHOISTNOTRIG_OFF | the hoist loop in `pushGenBlk9`, and `emitBlock` | only the triggering child's `m_parent` is reset (ModuleInstance.cpp:383) | A hoisted child that did not trigger keeps the spliced block in its instance path. Its gen_scope_array full name and its primitives' names are `<parent>.<spliced>.<child>`, while its gen_scope stays `<parent>.<child>` (GenerateUnnamed `work@test1.genblk1.genblk2` / `work@test1.genblk2`). |
| § genBlkHoistTermPath543 | R11U543_GENBLKHOISTTERM_OFF | `emitGates`, after § genElseIfGateTermPath171 / § genElseBeginIfDepth176 | the definition path `indexedModName = parent->getFullPathName() + "." + modName` (DesignElaboration.cpp:1500) is built before the splice | The gate terminals of every hoisted child, triggering or not, are named under `<parent>.<spliced>.<child>` (g02 `work@dut.genblk1.genblk1.a`, g03 `work@dut.genblk1.u1.a`). This applies only where laws 171 and 176 left the prefix alone. |

Switch check: there are 17 grid cases and 3 switch settings: `R11U543_OFF`, the four switches set
together, and `R11U543_GENBLKPERPARENT_OFF` alone. In all 51 runs the database is byte-identical to
the pristine 84089ceea binary's. Delete the output file before each run: `-o` does not truncate an
existing file, so a smaller database leaves the old tail behind and its md5 differs.

## Grid (tests/probe/r11u543repro/cases/GB; cmp/strict, pristine 84089ceea -> this pass)

| case | shape | pristine | this pass |
|---|---|---|---|
| g01 | two unnamed ifs in an unnamed if | NE/NE | EQ/EQ |
| g02 | the same, a gate in each | NE/NE | EQ/EQ |
| g03 | a case-generate (named arm u1), then an unnamed if with a gate | NE/NE | EQ/EQ |
| g04 | the unnamed block declares a net (keeps its level) | NE/NE | EQ/EQ |
| g05 | a NAMED block with two unnamed ifs (control) | EQ/EQ | EQ/EQ |
| g06 | a named else-if arm with two unnamed ifs | NE/NE | EQ/EQ |
| g07 | three unnamed ifs | NE/NE | EQ/EQ |
| g08 | an unnamed if, then an unnamed for | NE/NE | EQ/EQ |
| g09 | the non-triggering sibling declares a net | NE/NE | EQ/EQ |
| g10 | a named child, then an unnamed child | NE/NE | EQ/EQ |
| g11 | g10 with gates | NE/NE | EQ/EQ |
| g12 | an unnamed for first (no trigger: the level stays) | NE/NE | EQ/EQ |
| g13 | the g01 module instantiated twice | NE/NE | EQ/EQ |
| g14 | two unnamed ifs one level deeper | NE/NE | EQ/EQ |
| g15 | an unnamed plain-else arm with two unnamed ifs | NE/NE | EQ/EQ |
| g16 | a NAMED for first, then an unnamed if | NE/NE | EQ/EQ |
| g17 | an unnamed for alone in an unnamed if | NE/NE | EQ/EQ |

`grid.sh BIN OUT CASE_DIR...` runs the grid (a copy of pass 539's).

## Movers

Predicted by name: the rank 22 rows whose first divergence is the reset name, GenBlockSiblingNames
d/t and GenerateUnnamed d/t (rows CMP_NOTEQUAL -> CMP_EQUAL, strict equal). No uhdm2rtlil row: that
corpus has no rank 22 row except jeras_tcb_gpio, which has a different cause.

Measured on this pass's binary, compared with the 84089ceea control (/tmp/int538):

| set | rows | conversions | regressions | changes |
|---|---|---|---|---|
| Surelog suite, the brief's rows (10 tests, d/t) | 20 | 4 (GenBlockSiblingNames d/t, GenerateUnnamed d/t: CMP_NOTEQUAL -> CMP_EQUAL, strict equal) | 0 | 0 |
| uhdm2rtlil, the brief's rows (30 tests) + 60 random CMP_EQUAL | 180 | 0 | 0 | 0 |
| probe, every case whose path contains `gen` (1607) + 300 random | 1907 | 0 | 0 | 0 |
| sv-tests, 40 random | 40 | 0 | 0 | 0 |

Downstream was not run. Downstream reads only uhdm2rtlil rows, and none of the 180 measured uhdm2rtlil rows changed status. The rest of that corpus was not measured.

## Residues

jeras_tcb_gpio d/t (rank 22, the interface parameter value). Every head in the table above.
