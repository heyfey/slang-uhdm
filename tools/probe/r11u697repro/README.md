# Pass 697: generate-scope references and type-parameter variables

Implementer pass (no independent verifier ran in this pass; the landing
takes a verify-pass). Base 4988b614e (pin set slang v12.2, Surelog/UHDM
v1.96, uhdm2rtlil v0.71.4).

Three laws, all in `src/ModuleEmit.cpp` (emitGenScopes):

| Law | Switch | Grid |
|---|---|---|
| § genCaGenArrayNetRefUnbound697 | `R11U697_GENARRNETREF_OFF` | cases/LA |
| § genCaSelIdxGenLocalBinds697 | `R11U697_SELIDXLOCAL_OFF` | cases/CI |
| § genTpPackedVarRangesOnly697 | `R11U697_GENTPPACKED_OFF` | cases/TQ (TP mixes it with the CI law) |

Clauses, minimal golden pairs and named abstentions: `CLAUSES`. Cases that
read STRICT_EQUAL in both modes are under `tests/probe/r11u697repro/cases`
(LAW files), residues under `tools/probe/r11u697repro/cases`.

## The laws

**§ genCaGenArrayNetRefUnbound697.** An unpacked-array NET declared in a
generate block (`wire [3:0] arr [2]`, `reg`, `wire s_t arr [2]`, a 4-state
struct element) is never the actual of a reference in that elaborated
generate scope's cont_assign: Lhs, whole Rhs, a ternary operand, from a
nested block. The same declaration as a variable (`logic`, an array_var)
binds. This is law 17 (§ genCaLhsArrayNetNeverBinds17) one scope down:
CompileHelper::bindVariable searches Variables() and Nets(), never
Array_nets(). Ours bound the array_net through the generate scope's netMap.
Pairs: la23/la24, la18/la20, la21, la25.

**§ genCaSelIdxGenLocalBinds697.** In an elaborated generate scope, a
cont_assign whose Rhs IS a select (bit, part, indexed part, variable select)
binds every reference in the select's index that names a VARIABLE declared
in this generate block, in a child instance exactly as in the top module.
writeCont_assign clones only an OPERATION Rhs (law 17's
§ genCaBoundLhsOperationRhsUnbindsRhs17), so the definition compile's
binding survives. Ours suppressed every Rhs reference in a child instance's
generate scope (`childGen`). Boundaries: an operation Rhs keeps it bare
(b01/b07), an ancestor block's variable stays bare (c13/c14), a port stays
bare (b01/b02), a block-local wire stays bare (c11, law 546).

**§ genTpPackedVarRangesOnly697.** A generate block's variable written as a
TYPE PARAMETER name with packed dimensions (`T [D-1:0] mem;`) is a
logic_var with one vpiRange per written dimension (bounds folded and
located as the module body's emitTypeParamArrayVar does, § tpArrBoundAtLeftOperand196
included) and no typespec, whatever the parameter resolves to. The module
body keeps the packed_array_var (tq01/tq18), a typedef name keeps its road
(tq06/tq08), a bare `T v` keeps its typespec (tq01/tq11). Abstains on an
initializer (tq20, named residue); an unpacked dimension (tq13) and a net
(tq21) are not this road.

## Targets (uhdm2rtlil rows; distances: all / vis keys, nearvis definition)

Both modes are listed: default (`--single-unit`) and testflags
(`--single-unit --nobuiltin`); the two modes read the same on every row.

| Row | Cause | Before all/vis | After all/vis | Verdict after |
|---|---|---|---|---|
| genfor_local_unpacked_array_pattern_assign | gen-local array_net Lhs bound (§ genCaGenArrayNetRefUnbound697) | 12 / 2 | 12 / 2 | **STRICT_EQUAL** (both modes) |
| genscope_fifo_dyn_write | type-param packed var shape (§ genTpPackedVarRangesOnly697) + rptr_q index unbound in a child gen scope (§ genCaSelIdxGenLocalBinds697) | 12 / 8 | 8 / 4 | **STRICT_EQUAL** (both modes) |
| genscope_func_typedef_multirange | gen-block typedef `matrix_col_t` (two symbolic ranges) and a function in a generate-if: golden lists the typedef in the gen_scope and folds `NumSboxes` in the function body to a constant with an int ref_typespec; not taken | 572 / 568 | 572 / 568 | CMP_NOTEQUAL |
| genscope_func_stream_slice_param | the same family (gen-block function body folding) | 598 / 594 | 598 / 594 | CMP_NOTEQUAL |
| stamped_gen_param | not reached in this pass | 230 / 216 | 230 / 216 | CMP_NOTEQUAL |
| genloop_inst_no_override_pkg_param_child | not reached in this pass | 259 / 203 | 259 / 203 | CMP_NOTEQUAL |
| struct_unpacked_array_member_genvar | not a generate fold: a struct member that is an unpacked array of an ANONYMOUS struct (`struct {..} m[2]`) gets, in golden, a ranged array_typespec with an Elem ref to a fresh struct_typespec; ours writes a bare array_typespec (grid cases/SA: sa01, sa04-sa07 fail on the base and on this pass alike, sa02 logic and sa03 named-struct elements are equal). buildStructTs' unpacked member arm calls anonAggregateElemTs, which returns nothing for a struct element; not taken | 60 / 56 | 60 / 56 | CMP_NOTEQUAL |

The keys that remain on the two converted rows are ones no comparator
reads: genfor has an extra `constant 0:0` and an `import_typespec` from the
base; fifo has the `logic [1:0] wptr_q, rptr_q` multi-declarator typespec
(pass 674's cause C) and parent-only differences.

## Grid coverage (binary it2 = final logic, both modes, 112 cells)

`prun.sh` cells, golden against the base binary and against this pass's:

| Mode | cells | golden != base | cells this pass makes STRICT_EQUAL | STRICT_EQUAL after | ofd WORSE | idnew (an object neither golden nor the base has) |
|---|---|---|---|---|---|---|
| default | 112 | 74 | 47 | 85 | 0 | 0 |
| -elabuhdm | 112 | 44 | 19 | 87 | 0 | 0 |

Coverage beyond the pairs of CLAUSES (all STRICT_EQUAL in both modes):
§ genCaSelIdxGenLocalBinds697 on a part select (b10), an index operation
in the top module (b08 top), an undriven variable (c12), a generate-for of
three (c15), three instances (c17), a gen-local Lhs (c18), a two-index
select (c19); § genTpPackedVarRangesOnly697 on a scalar (tq02), a packed
struct (tq04), two dimensions (tq05), a localparam type (tq07), a literal
dimension (tq12), 2-state and signed vectors (tq14, tq15), an operation
bound (tq22), two instances (tq09), a generate-for of three (tq10), a
nested block (tq16), the top module (tq17), a cont_assign writer (tq19);
both laws together on the fifo shape (TP tp01, tp05, tp06).

No verdict regresses in either mode. lcobjects.sh reads idnew=0 and
unr_new=0 on all 224 cells. The tq20 flag of the first iteration
(`constant '' 3:19 ^logic_var 'v'` twice in ours) was removed by the
initializer abstention.

## Residues

- LA struct cells (la01, la04-la09, la12, la13, la15, la16): the $unit typedef
  `s_t` is golden's struct_typespec where ours lists unsupported_typespec
  (first strict field `type`). The base has the same difference; this pass
  moves the cells from CMP failure to that one field.
- la22: a module port in a ternary is bound in ours in the default mode (gn
  20 -> 4); la02, la03, la17, la27: other base differences (la03 14 -> 10,
  la17 16 -> 12 keys).
- la10 (module level): struct typespec end line, the base's.
- b02 top: the port in an index is over-bound by the base in the default mode.
- tq03 (`int` override): the variable is right; the definition view's
  assignment statement shape stands (56 -> 27 default, 148 -> 43 elaborated).
- tq13, tq20, tq21: abstentions (see CLAUSES).
- SA: struct_unpacked_array_member_genvar's cause, decoded above, not taken.

## Prediction for the gate

Movers: uhdm2rtlil genfor_local_unpacked_array_pattern_assign and
genscope_fifo_dyn_write, CMP_NOTEQUAL -> EQUAL in default and testflags.
No other row changes status. The new probe cases (83) read STRICT_EQUAL.
Content may move on open rows with a gen-local unpacked net in a
cont_assign, a select Rhs indexed by a block variable in a child instance,
or a type-parameter packed variable in a generate block.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary,
exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=83 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0

The conversions are the prediction exactly: genfor_local_unpacked_array_pattern_assign
and genscope_fifo_dyn_write, CMP_NOTEQUAL -> CMP_EQUAL in default and
testflags. The 83 fresh probe rows are this pass's cases.

Content scan against the base's control sweep: 47 pairs NOT_EQUAL and 2
STRICT_NOTEQUAL. Four are the two movers (both modes). The other 45 (the
UVM-class surelog rows SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave
and the ibex / prim_lfsr_perm uhdm2rtlil rows) read STRICT_EQUAL against
the base binary rerun on each row's own command line in this checkout:
the checkout path differs from the control's, not the content. No open row
moved.
