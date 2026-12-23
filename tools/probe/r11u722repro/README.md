# Pass 722 (r11u722repro): prim_lfsr_perm to equal: an override naming a concatenation parameter folds to BIN, generate-scope initial and assertion reads keep the parameter reference, a replication operand folds, an unsized clone unbinds its own scope's references

Implementer pass. No independent verifier has run on this pass yet.
Base 6a0c4717a (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Every row was read on the base and on the final binary in both modes with
`uhdm-cmp`, the strict comparator and the dumps. Distances are `all/vis`:
the object keys golden and ours do not share, with and without the parent
in the key (default / testflags).

| Row | Divergences in order (object, both sides) | Cause | Taken |
|---|---|---|---|
| prim_lfsr_perm (u) | 1. P1: the elaborated `StatePerm` param_assign of `lfsr_i`: golden `BIN` of 160 bits at the default's span, ours the operation `{32'h.., ...}` copied from `RndCnstLfsrPermDefault`. 2. P2: `DefaultSeedLocal` in the `ASSERT_INIT` immediate assertion of an `initial` in `gen_gal_xor`: golden an unbound `ref_obj`, ours the folded constant. 3. P3: `assign cmp_val = {{(LfsrDw-1){1'b1}}, 1'b0}` in `gen_max_len_sva`: golden `BIN` of 32 bits parented at the cont_assign, ours the operation. 4. P5 (found after 1-3 were removed in scratch builds): `cnt_q`, `cmp_val` in the ternary Rhs of `assign cnt_d` (an unsized `'0` in it): golden unbound, ours bound. | 1: Surelog evaluates the referenced parameter's kept operation when it binds the actual. 2: the generate-scope process fold does not reach an immediate assertion's condition nor an initial procedure. 3: ExprEval's concat arm appends a replication operand at its own width (`genTernConcatSafe23` declined it). 4: DetectUnsizedConstant's clone, Rhs half. | **Yes: § ovCatParamFoldsBin722, § genProcAssertParamRef722, § genInitialParamRef722, § genCaReplOperandWidth722, § genCaUnsizedCloneOwnRefsUnbound722.** STRICT_EQUAL in both modes. 314/188 -> 298/170 (both modes; the rest is unreached objects and parents). |
| ibex_dummy_instr (u) | 1-4 as prim_lfsr_perm (removed). 5. P4, now first: the range of `RndCnstLfsrSeed`'s typespec `lfsr_seed_t` (`logic [LfsrWidth-1:0]`, package parameter bound): golden `INT:31` at the span of `LfsrWidth` (720:18-27), size 64, and `0`; ours the operation `LfsrWidth-1` with `ref_obj` `work@ibex_dummy_instr.RndCnstLfsrSeed.LfsrWidth`. | P4: a top module's parameter typed by a package typedef whose range reads a package parameter. Grid E: every such cell differs from golden on several objects before the range (e01-e06); e07, a literal range, is equal. | Partly: 621/529 -> 610/514 in both modes. P4 decoded on grid E, not coded: the cells are far from golden on other objects first. |
| OverriddenTableSelect (s) | 1. `m_default`'s elaborated `mat_p` (default `(sel_p == 0) ? TA : TB`): golden the operation of `TB`'s initializer (a concatenation of concatenations, `vpiReordered`) typed by the package's `bit_typespec` at 8:39; ours `UINT:139503` at the default's span. | The default ternary picks a package parameter whose kept initializer golden copies. Not removed in a scratch build. The pass's first draft of § ovCatParamFoldsBin722 moved this row away (the `m_override` actual `TB`, a nested concatenation, which golden keeps): grid A a42 a45 a46 measured it and the law abstains there. | No. 364/330, 386/352 unchanged. |
| FuncStructVal (s) | 1. Strict first: an unparented, unlocated `INT:32` constant of ours (rhsPath `constant`) where golden holds the `UINT:32` at 499:39 inside `cfg.VLEN = (CVA6Cfg.XLEN == 32) ? 32 : 64` of `build_config_pkg::build_config`. | Our function-evaluation copy folds the ternary. Not decoded further. | No. 861/593 unchanged. |
| struct_array_param_pattern (u) | 1. Strict first: a `constant` 7:35 (`UINT:5`, `DecLcStateWidth`) of ours under `package(pi_pkg) > param_assign` where golden holds nothing at that place. | The order or the set of the package's param_assigns. Not decoded further. | No. 398/378 unchanged. |
| struct_param_indexed_member_read (u) | 1. Strict first: the struct member `PipeRegs` of `impl2_t`: golden `logic_typespec (p::grp_fmt_alias_t)` 28:5-20 with a `vpiElemTypespec`; ours a typedef-alias copy `grp_fmt_alias_t` 26:11-37 with `vpiTypedefAlias`. | A typedef of a packed array of a typedef (`fmt_unsigned_t [0:NUM_G-1]`) as a struct member. Not decoded further. | No. 750/434 unchanged. |

The last four rows got their first divergence only; none was removed in a
scratch build (the pass spent its builds on the first two rows).

## The laws

| Law | Switch | Site | Grid |
|---|---|---|---|
| § ovCatParamFoldsBin722 | R11U722_OVCATBIN_OFF | ParamEmit.cpp, the override admission of ovUnreduced9 and the encoding chain | cases/A |
| § genProcAssertParamRef722 | R11U722_GENASSERTREF_OFF | StmtEmit.cpp (the three immediate assertion arms raise immAssertCond722), ExprEmit.cpp (the generate-scope process fold) | cases/B |
| § genInitialParamRef722 | R11U722_GENINITREF_OFF | ModuleEmit.cpp emitGenScopes (the process kind), ExprEmit.cpp | cases/B |
| § genCaReplOperandWidth722 | R11U722_REPLOPND_OFF | ModuleEmit.cpp, genTernConcatSafe23 and § caNonTernFoldEnc27's bit-string arm | cases/D (C: module-net Lhs evidence) |
| § genCaUnsizedCloneOwnRefsUnbound722 | R11U722_UNSIZEDRHSREF_OFF | ModuleEmit.cpp emitGenScopes, and the drain unsizedRefUnbind722 before the save (uhdm_main.cpp): the elaborator binds the references after the export | cases/F |

The clauses, their pairs and abstentions are in `CLAUSES`. Each law has
two and three instances, an override and a generate-for among its cases
(A a11 a12 a13 a20; B b40 b41 b47 b48; D d27 d28 d32; F f16 f17).

With every switch off the final binary writes the base's bytes on every
grid cell in both modes (310 of 310) and on prim_lfsr_perm.

## Measurements

`measure/grid_*.txt`: every cell, base (P) and final (N), both modes.
Equal cells are under `tests/probe/r11u722repro/cases`, residues here
under `cases`. No cell went from equal to unequal; cells equal on both
binaries whose bytes moved are B b34 (default mode) and F f01 f04 f06
f12 f16 f17 f18 (elaborated mode), each closer to golden's dump.

`measure/lcobjects.txt` (both modes, all grids): idnew = 0 everywhere.
go_n rises by one (two for d22) over go_p on D d01 d15 d22 d23 d26 d28
d29 d30 d33 (default mode): golden's leftover leaf constants of the
folded operation (`constant 4:24 ^-`, `4:32 ^-`) were matched on the
base only by the instance operation the base kept and golden folds;
ours now writes the definition's operation alone, whose leaves are
parented in the base too. Unreached objects; no comparator field.

Logs: no `error` in slang's log of any row run; every exit status 0.

## Predicted movers (written before the gate)

- Converts in both modes: u:prim_lfsr_perm.
- Content moves, not converting: u:ibex_dummy_instr (closer).
- Possible content moves on rows that hold: a generate-scope `initial`
  or `final` reading a parameter, an immediate assertion in a
  generate-scope process reading a parameter, a generate-local
  cont_assign whose Rhs has an unsized constant and reads its own
  scope's variables, a generate-scope concatenation with a replication
  operand, an override naming a parameter whose initializer is a flat
  concatenation (ibex, opentitan, black-parrot families).
- No row should leave EQUAL.

## Gate and content scan (after the predictions above)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary,
exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=129 (this
  pass's cases, all EQUAL and strictly equal)
- surelog: regressions=0 conversions=0 changes=0
- uhdm2rtlil: regressions=0 conversions=2 changes=0:
  prim_lfsr_perm default and testflags, CMP_NOTEQUAL -> CMP_EQUAL
  (strict equal). As predicted.

The stages svtests and downstream were not run (no target there; the
verifier and the landing gate run them). Predicted for them: no mover;
a generate-scope initial or assertion reading a parameter is the shape
most likely to occur in sv-tests.

Content scan against the base's control sweep: content moved in 133
pairs: the 129 new probe cases (ONLY_SWEEP), prim_lfsr_perm in both
modes (the conversion) and ibex_dummy_instr in both modes (predicted).
ibex_dummy_instr moved toward golden only: 621/529 -> 610/514, its
objects beyond golden 87 -> 74, no object of ours that neither golden
nor the base has. One probe pair of another pass reads RAW_STRICT_EQUAL
(bytes, not content). No other row moved.
