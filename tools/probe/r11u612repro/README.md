# r11u612repro — golden keeps an operation where we wrote its folded constant

Census head (census604 rank 2): golden `operation`, ours `constant`
(`|vpiOpType` golden-only), 10 tests / 20 row-modes, all CMP_NOTEQUAL.
Reverse head (control, not ours): DivisionOfSize,
genfor_local_unpacked_array_pattern_assign, ibex_dummy_instr, ibex_if_stage,
packed_typedef_elem_leaf_width, prim_lfsr_perm.

## Census by group (first difference, base binary)

| group | tests | place | expression / operands | cause |
|---|---|---|---|---|
| G1 | foreach_comb | elaborated foreach loop variable's typespec | `logic [N-1:0]` range, N a parameter | golden keeps the declaration's unreduced range (`N-1` operation, ref_obj N unbound) on the LOOP VARIABLE only; the array ref_var is folded (§ foreachElabDeclTs587 consistent). Ours: `makeTypespec(*arrSym)` (StmtEmit, loop variable) folds. Residue. |
| G2 | int_param_logical_imply | elaborated param_assign value | `A -> B`, int localparams | UHDM `ExprEval::reduceExpr` has no arm for vpiImplyOp: the operation fails to reduce. **Law § unreducedOpKeepsParam612.** |
| G3 | packed_array_enum_alias_elem_read, packed_array_enum_alias_width | port / net range bound | `NumAgentsIdx+1`, NumAgentsIdx an imported enum constant | golden keeps the bound's operation; first of ~300 diff lines (v1.94 packed_array_var ports among them). Residue (cases/RG r01 vs r02). |
| G4 | struct_member_elem_writes_update_range, struct_member_typeparam_array | struct member range | `N-1` in a member typed by another package's typedef / `entry_t [N-1:0]` in a localparam type | golden keeps the member range; large diffs. Residue (cases/RG r05 vs r06). |
| G5 | bits_pkg_typedef_alias | port range | `$bits(pk::alias_t)-1`, alias of a package typedef | golden keeps `$bits` of an alias (size -1 typespec); `$bits` of the base folds. Residue (cases/RG r03 vs r04). |
| G6 | param_genscope_localparam_elem_override, OverriddenTableSelect, genvar_param_slice_by_struct_array_member | parameter value | multi-dim packed concatenation in a generate-block localparam / an instance's elaborated param through a default ternary; a package `logic [199:0]` concat of `96'(...)`, `104'(...)` casts | concat: § multiDimPackedParamNoFold / § pkgPackedConcatFolds496 family; the cast: UHDM `get_value` refuses a based constant over 64 bits, so a cast / arithmetic op with such an operand fails to reduce (cases/PC c11 / c14 keep, c12 `65'(8'h1)` / c17 concat fold). Diffs of 4500 to 6000 lines. Residue. |

## Law § unreducedOpKeepsParam612 (switch R11U612_UNREDOP_OFF)

Source: UHDM `templates/ExprEval.cpp`, `reduceExpr`'s operation `switch
(optype)` lists no case for vpiImplyOp, vpiIffOp, vpiCaseEqOp, vpiCaseNeqOp,
vpiWildEqOp, vpiWildNeqOp: `default` leaves `invalidValue`, the operation and
every ancestor stay operations, while each operand is reduced on its own
level. Golden (elaborated listing of a module / interface parameter):

- the param_assign value is the operation tree; parameter operands are
  their value constants (size 32, signed int_typespec, at the reference's
  span: the § elabParamOpLeafValueFold85 machinery), a reducible operand
  subtree is one constant (§ elabParamOpSubtreeFold86);
- a typed parameter's operation carries the parameter's typespec, an untyped
  one none;
- a module parameter that reads such a parameter (not overridden, not a
  package's) keeps its own operation, the read parameter's operation shared
  as the operand (re-parented to the reader);
- the continuous assignment reading P keeps the definition's object (the
  existing `exprElabParamUnreduced` path).

Sites: ParamEmit.cpp `unreducedOp612` (predicate, follows parameter
references), the elaborated fold gate (`!unreducedOp612(*init)`), the leaf /
subtree fold hook beside `srlgUnsizedShiftBails85`, the rhs-operation
typespec stamp (untyped abstains); ExprEmit.cpp
`elabParamOpLeafValueFold85` (a reference to such a parameter yields its
operation).

Clauses: CLAUSES. Cases: tests/probe/r11u612repro/cases/IM (23, all
strictly EQUAL on the final binary; base: 19 NOT_EQUAL, 4 controls EQUAL).

## Grid (tools/probe/r11u612repro/cell.sh; golden, base, final)

IM (33 cells, default mode) + IME (7 cells, `--elabuhdm`):
golden keeps the operation and base folds: 26 cells; final strictly equal:
19 of them + vs02_param (probe) + int_param_logical_imply; moved away
(base equal, final not): 0. Remaining kept-operation cells are the A
clauses (i09, i11, i12, i13, i15, i23, i24). Controls k_add, k_add_under_add,
k_xor, i25 unchanged EQUAL; i02 (`||`) and i19 (`==`) fold in golden and
stay NOT_EQUAL on an unrelated size/encoding difference, unchanged.
PC (19), MD (7), FE (6), RG (6) cells: residue grids, byte-unchanged.

### Invariants of the IM grid and the cell that flips each

| invariant | flipped by |
|---|---|
| module scope | i18 (interface), i13 (generate block, A), i09 (package, A) |
| localparam | i14 (parameter port), i10 (parameter of a child) |
| typed `int` | i07 / i07b (untyped), i08 (`bit`), i17 (`logic [3:0]`) |
| operands are parameters | i04 (literals) |
| one instance, no override | i10, i22, i26 (two instances, one overridden) |
| value read only by a cont-assign | i21, i24 (read by a parameter), i12 (operator in the cont-assign, A) |
| operator at the root | i05 (under `+`), i06 (`+` under it), i15 (condition of `?:`, A) |
| default mode | IME cells (`--elabuhdm`) |
| parameter value position | i11 (range bound, A) |

## Predicted movers (written before the gate)

- probe: `v11u401repro/cases/LE/vs02_param` NOT_EQUAL -> EQUAL; 23 new rows
  r11u612repro EQUAL.
- uhdm2rtlil: `int_param_logical_imply` default and testflags
  CMP_NOTEQUAL -> EQUAL.
- Surelog suite: none (the operators appear in no parameter value of the
  suite: grep over every source of both suites, fenced list filtered).
- svtests (not run by the implementer): none predicted.

## Gate (final binary, `--corpus "probe surelog uhdm2rtlil"`, exit 0)

    probe:      regressions=0 conversions=1 changes=0 only-fresh=23 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Conversions: v11u401repro/cases/LE/vs02_param NOT_EQUAL -> EQUAL;
int_param_logical_imply default and testflags CMP_NOTEQUAL -> CMP_EQUAL.
Exactly the prediction. svtests not run (implementer).

## On/off scan (final binary, R11U612_UNREDOP_OFF unset / set, same three stages)

46431 databases; 33 differ in bytes. 22 are the law's: the 19 law cases of
cases/IM, vs02_param, int_param_logical_imply in both modes. 11 are older
probe cases (10 EQUAL, 1 NOT_EQUAL, verdicts unchanged) whose uhdm-dump is
identical in both runs. Rerun alone with the law off, one of them
(r10v182repro v182_g_names) gives the gate's bytes. So these are
run-to-run serialization noise, not the law. No Surelog-suite database moves,
and no uhdm2rtlil database moves except the target. The other nine census
tests keep their base bytes, and with them their head.

No independent verifier has run on this pass at the time of writing.
