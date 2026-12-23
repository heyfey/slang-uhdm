# Pass 726 (r11u726repro): OverriddenTableSelect to equal: a select of a kept concatenation parameter folds to its operand, a generate localparam's operator fold is 32 bits wide, a relayed parameter copies the parent's concatenation, a ternary default shares the taken arm's concatenation

Implementer pass. No independent verifier has run on this pass yet.
Base 6978f4a9f (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Every row was read on the base and on the final binary in both modes
(default, and the testflags mode `-elabuhdm` / `--elabuhdm`) with `uhdm-cmp`,
the strict comparator and the dumps. Distances are `all/vis`: the object keys
golden and ours do not share, with and without the parent in the key.

| Row | Divergences in order (object, both sides) | Cause | Taken |
|---|---|---|---|
| OverriddenTableSelect (s) | 1. C1: `assign row1[i] = mat_p[1][i]` in `rtr.g` (18 cont_assigns): golden the operand constant of the elaborated `mat_p` concatenation (re-parented at the cont_assign), ours a `var_select`. 2. C2: `ones_lp` (untyped, `mat_p[1][i][0] + ...`) in `rtr.g`: golden size 32, ours 1. 3. C3: `rtr`'s `mat_p` relayed `.mat_p(mat_p)`: golden a copy of the parent's (reordered) operation at the actual's span 21:31, its reference named by the parent instance; ours the parent's declaration default re-emitted (`UINT:139503`, or a source-order operation). 4. C4: `m_default`'s `mat_p` (default `(sel_p == 0) ? TA : TB`): golden the import copy `TB`'s operation itself, reordered, parented at `mat_p`'s param_assign; ours `UINT:139503` at 19:87. 5. (after 1-4 in scratch builds) the copy's typespec reference: golden named `work@top.m_override`, ours `work@top`; its target bound late. | 1: Surelog's ExprEval concatElementPosition picks the operand object of a kept concatenation. 2: the generate localparam's fold of an operator is an int. 3: NetlistElaboration clones the parent's complex value. 4: reorderAssignmentPattern's vpiConditionOp arm reorders the taken arm's object. | **Yes: § paramOpOperandSel726, § genLpOpFoldInt32Size726, § relayOpValueCopy726, § ternDefaultOpShare726.** STRICT_EQUAL in both modes. 364/330 -> 274/244 (default), 386/352 -> 260/230 (testflags); the rest is unreached typespec copies (golden copies the package `bit_typespec` per instance) and the `import_typespec` parent, neither read with collection on. |
| struct_array_param_pattern (u) | 1. Strict first: a constant 7:35 (`DecLcStateWidth`) in the package listing. 2. `key_sel_e'('0)` in a pattern: golden `UINT:0`, ours the cast operation. 3. `lc_phase: DecLcStDev`: golden a clone of the parameter's value constant with a typespec copy whose range reference is unbound, parented at the param_assign. Then typespec copies per pattern row. | Read on the dumps only; not removed in a scratch build. | No. 398/378 unchanged (both modes). |
| struct_param_indexed_member_read (u) | 1. Strict first: the struct member typed by a typedef of a packed array of a typedef: golden a `logic_typespec` with `vpiElemTypespec`, ours a typedef-alias copy. Then 369 dump hunks of typespec copies and ranges. | Typespec copies per use (pass 725's ground). Not removed in a scratch build. | No. 750/434 unchanged (both modes). |
| ibex_dummy_instr (u) | 1. The range of `lfsr_seed_t` (`logic [LfsrWidth-1:0]`) at 720:17-32: golden `INT:31` size 64 at 720:18-27, ours the operation `LfsrWidth-1`. | Pass 723's shape (a range bound reading a package parameter). Not taken here. | No. 658/562 unchanged (both modes). |
| FuncStructVal (s) | 1. Strict first: golden `UINT:32` at 499:39 inside `cfg.VLEN = (CVA6Cfg.XLEN == 32) ? 32 : 64` of `build_config_pkg::build_config`; ours an unlocated, unparented `INT:32`. | Our function-evaluation copy folds the ternary. Not decoded further. | No. 861/593 unchanged (both modes). |

Only OverriddenTableSelect got a chain removed in scratch builds (five
causes, nine builds); the last four rows got their first divergences only.

## The laws

| Law | Switch | Site | Grid |
|---|---|---|---|
| § paramOpOperandSel726 | R11U726_OPSEL_OFF | ModuleEmit.cpp, the helper paramOpOperandSel726, the generate-scope arm of emitGenScopes and the module arm of emitContAssigns | cases/A, B b03, E e01 |
| § genLpOpFoldInt32Size726 | R11U726_LPOPSIZE_OFF | ModuleEmit.cpp emitGenScopes, the non-literal generate localparam arm | cases/C |
| § relayOpValueCopy726 | R11U726_RELAYOP_OFF | ParamEmit.cpp, deepCopyConcat726 and the ovUnreduced9 admission; the typespec references re-bound at the end of drainShareDefParamTs (relayRt726, LawState.h) | cases/B, E e02 |
| § ternDefaultOpShare726 | R11U726_TERNOP_OFF | ParamEmit.cpp, the generic tail of emitParameters | cases/D, E e03 |

The clauses, their pairs and abstentions are in `CLAUSES`. Instances: two
and three instances (A a13, D d05, E e01 e02 e03), generate-for (A, B, D,
E), generate-if (A a14, E e04), module body (A a02 a11), override (A a04
a13, E e01).

Equal cases: `tests/probe/r11u726repro/cases/` (STRICT_EQUAL in both
modes). Residues: `tools/probe/r11u726repro/cases/` (A a03 a05 a06 a08 a09
a12, B b05 b07, C c02 c05 c07 c09 c13 c14 c15, D d03 d04, E e04); each is
named in `CLAUSES` or is the other side of a pair.

## Predicted movers (written before the gate)

- OverriddenTableSelect (surelog): CMP_NOTEQUAL -> STRICT_EQUAL in both modes.
- Possibly other rows with a two-dimensional packed parameter written as a
  concatenation and read by a double select, a relay `.P(P)` of such a
  parameter, a ternary default over package parameters, or an untyped
  generate localparam with an operator initializer. Expected to move toward
  golden or stay; any row that leaves EQUAL is a regression to explain.

## Gate and content scan

The gate (`probe surelog uhdm2rtlil`) and the content scan against the
control run on the frozen final binary; their results are in the pass's
report, and the master's landing gate measures them again.
