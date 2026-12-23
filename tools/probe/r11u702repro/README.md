# Pass 702 (implementer)

Targets: eleven open rows of the v1.96 matrix, both modes:
FilterProtectedMacroDef (s), struct_array_param_pattern, ibex_pmp,
ibex_dummy_instr, prim_lfsr_perm, genloop_inst_no_override_pkg_param_child,
stamped_gen_param, OverriddenTableSelect (s), ff_nested_cfg_guard,
struct_param_indexed_member_read, FuncStructVal (s).

Each row was read with uhdm-cmp's own Compare code rebuilt so that it records
the path to every failure (visit-once, failures swallowed in turn). The counts
below are cmp failure sites, a lower bound: a swallowed failure skips its
subtree, and the strict comparator runs only once cmp reads a row equal.

## Laws

| Law | Switch | Site | What |
|---|---|---|---|
| § fpRegionDefineDropped702 | R11U702_FPREGIONDEFINE_OFF | uhdm_main.cpp, lineSplitsV | Surelog v1.96 does not run a `define inside a filtered translate_off region (the macro-definition rules of SV3_1aPpTreeShapeListener return early while the region is open). slang drops the region too, so the two agree and a `define line no longer makes § fpAbstainOnMatcherSplit120v re-parse without the region handlers. `undef, `undefineall and `include are still run by Surelog and still split. |
| § evalFuncUnvaluedOpStops702 | R11U702_UNVALUEDOPSTOP_OFF | src/TaskFuncEmit.cpp, Emu497::assign | (Unvalued means a FORMAL whose actual reads a signal. A local the replay could not value abstains: r43, and the four rows the first form regressed. So does an actual that reads no signal but that the replay cannot value, such as a nested call over a parameter: the eight v11u546repro E cases the second form regressed.) evalStmt reduces a store's right side with the run's own invalidValue. Most operator arms read operands with get_value(invalidValue, ..), so an operand that reads an unvalued local or formal stops evalFunc and no later literal is stamped. Binary `+` (own flag), concatenation, replication, unary `+`, a bare name and a select do not stop it, unless an operand below them stops it. A compound assignment and a read of a non-local name abstain. |
| § pkgMemberSelOpStructTs702 | R11U702_OPSTRUCTMEMBERTS_OFF | src/ModuleEmit.cpp, § pkgMemberSelReadOperandTs624's stamp | hierarchicalSelector binds the member typespec of the walked operation's own struct typespec (bMemberTs), not the package declaration's. In an instance's import copy that is the instance's struct clone, whose ranges are folded. So § pkgMemberSelFoldedRangeOnly624v's abstention now reads a typespec with constant ranges, and the operand is stamped as golden stamps it. |

Clauses: CLAUSES. Golden grids:
- F: run with `-filterprotected`, elaborated mode.
- R and I: both modes, plus instance, generate and package axes (r37-r42).
- H and G: both modes, plus generate-for, three instances and generate-if (h10-h12).
- tests/probe/v11u624repro and r11u624repro: re-run with no status change. K k20 and k21 now convert.

Checks:
- idnew printed nothing on R r01, F f01, H h01, H h11 and K k21.
- lcobjects shows no FLAG on any grid.
- Parent differences on h01, h11 and k21 are the base's own family (import_typespec, enum_typespec and part_select constant parents). h07 goes from 15 to 14, k02 and k19 are unchanged.

## Predicted movers (written before the gate)

- surelog testflags FilterProtectedMacroDef: CMP_NOTEQUAL -> EQUAL
- uhdm2rtlil default and testflags ibex_pmp: -> EQUAL
- uhdm2rtlil default and testflags genloop_inst_no_override_pkg_param_child: -> EQUAL
- probe: the 60 new cases under tests/probe/r11u702repro, all EQUAL

## Chains (base ea9096b4a; cmp failure sites; the same after this pass unless converted)

| Row | Sites | Divergences, in walk order |
|---|---|---|
| FilterProtectedMacroDef (testflags) | 4 | One cause: ours keeps `sim_only` and the `ifdef branch, while golden drops the region's `define. Default mode was already EQUAL. **Converted** (§ fpRegionDefineDropped702). |
| ibex_pmp (both) | 2 | `matched = 1'b0` and the `for (int r = 0` literal: golden leaves them bare (the access_fail initializer stopped the run), ours stamps them. **Converted** (§ evalFuncUnvaluedOpStops702). |
| genloop_inst_no_override_pkg_param_child (both) | 4 | One per instance: golden stamps the import copy's accum_cnt operand with the member typespec of the operation's struct copy, ours abstains (§ 624v). **Converted** (§ pkgMemberSelOpStructTs702). |
| struct_array_param_pattern | 17 | #1-4: a folded package-parameter constant inside the pattern points to golden's COPY of the parameter's logic_typespec, whose range ref_obj is unbound; ours shares the declaration's typespec, whose ref is bound. #5-7: a struct member's range Left_expr is golden's folded constant, our operation. #8: `key_sel_e'('0)` is folded to a constant in golden. |
| ibex_dummy_instr | 14 | The lfsr_seed_t and lfsr_perm_t typedef ranges are folded in golden. The lfsr_i param_assign holds a constant in golden. DefaultSeedLocal is a ref_obj in golden where ours has a constant. The gen_max_len_sva cont_assign right side is folded in golden. The cmp_val and cnt_q ref_objs are unbound in golden, bound in ours. |
| prim_lfsr_perm | 8 | lfsr_i Param_assigns[8] is a constant in golden, an operation in ours. Also DefaultSeedLocal, the gen_max_len_sva fold, and the unbound cmp_val and cnt_q refs, as in ibex_dummy_instr. |
| stamped_gen_param | 2 | The gen-scope localparam constant's typespec is golden's unlocated clone of the member's packed-array type (parent ref q2::impl_t::UnitTypes). Ours uses q2::row_t at 11:11. |
| OverriddenTableSelect | 31 | The param_assign right side is an operation in golden, a constant in ours. The gen-scope cont_assign right sides are folded constants in golden, var_select(mat_p) in ours. |
| ff_nested_cfg_guard | 2 | Golden folds `cfgp::CFG = buildCfg(setUserCfg())` (member writes, a struct argument) to a 130-bit BIN constant. Ours keeps the func_call. |
| struct_param_indexed_member_read | 18 | Typedef alias names (p::grp_fmt_alias_t). Package Typespecs: 6 in golden, 7 in ours. Range folds. hier_path names: Impl.PipeRegs[0] in golden, [p::ADDMUL] in ours. |
| FuncStructVal | 38 | The cva6_cfg_t typespec_member Actual_value constants are located in golden. Ours are at 0:0 with no typespec. |

## Decoded, not taken

- The evaluator folds of ff_nested_cfg_guard (a function building a struct by member writes, taking a struct argument), OverriddenTableSelect, ibex_dummy_instr, prim_lfsr_perm and struct_array_param_pattern #5-8. These are values only golden's evaluator folds; no rule was found on pairs in this pass.
- The H-grid hier_path fold. When the member read is the cont_assign's whole right side as a select (`D.b[0][7:0]`), golden folds it to a constant (h02 h05 h06 h08 h09 h13).
- Typespec-clone identities: stamped_gen_param, struct_array_param_pattern #1-4.
- R r14 (`1'b1 | 1'b0`) and r15 (constant arguments) keep a base divergence that is not this law's; the stamp itself is golden's.

No independent verifier has run on this pass yet (implementer pass; the verifier is v11u702).

## Gate (final binary, probe + surelog + uhdm2rtlil): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=60 (the new cases)
- surelog: regressions=0 conversions=1 (FilterProtectedMacroDef testflags)
- uhdm2rtlil: regressions=0 conversions=4 (ibex_pmp, genloop_inst_no_override_pkg_param_child, both modes)

Movers match the prediction.

Two earlier gates sent the stop law back:
- The first form read every unset local. It regressed Surelog FuncLocalArrayElemFold and TfItemUnpackedLocal, and uhdm2rtlil func_local_array and func_local_array_elem_fold, all in both modes: the stop fired on locals the replay cannot value.
- The second form read every unset formal. It regressed tests/probe/v11u546repro E e10 e14 e16 e17 e18 e19 e22 e26: the stop fired on nested-call actuals.

Content scan against the control: 50 row-modes moved besides the 60 new probe cases.
- The five predicted row-modes.
- The rest of the ibex family and prim_lfsr_perm, and the UVM rows (MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave). Rerun in this worktree, the pristine binary writes them STRICT_EQUAL to the gate's databases. They differ from the control only by worktree paths.
