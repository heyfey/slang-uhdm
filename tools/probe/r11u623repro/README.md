# Pass 623 (r11u623repro): an expression golden keeps where ours folds it, and the reverse

Implementer pass (census heads 2 and 5 of the landed head: golden writes an
`operation` where ours writes a `constant`, and the reverse). No verifier has
run yet. Direction in every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.

The strictly equal cases are under `tests/probe/r11u623repro/cases/` (grids B,
M, P, X); the residues, the controls that are not strictly equal in both
modes and the evidence cells stay under `cases/` here. Clause table:
`CLAUSES`. A grid is run with the campaign's cell runner (both binaries
against golden, `SLFLAGS=-elabuhdm OURFLAGS=--elabuhdm` for the other mode).

## 1. Census by cause (the 14 rows of the brief, both modes)

Read from the control sweep of the base (07cdd0197) against golden, by the
first operation/constant flip and its parent chain (default and testflags
give the same cause in every row).

| Row | Direction | Place, listing | Expression | Why golden does the other | Taken |
|---|---|---|---|---|---|
| genfor_local_unpacked_array_pattern_assign | golden folds | ELAB gen-scope cont_assign, indexed part-select BASE inside an assignment pattern (also under a struct cast) | `a_i[g*4 +: 4]` | `compileAssignmentPattern` turns `reduce` to Reduce::Yes for an instance (CompileExpression.cpp:4751-4755); the base goes through `reduceExpr` | yes: § patCaGenIpsBaseReduce623 |
| OverriddenTableSelect | golden keeps | param_assign Rhs, package and every elaborated copy (overrides) | a MULTIDIMENSIONAL package parameter's value | `isMultiDimension ? Reduce::No : reduce` (CompileHelper.cpp ~4320) | no |
| param_genscope_localparam_elem_override | golden keeps | ELAB gen-scope param_assign (32 copies) | a multidimensional gen-scope localparam | same | no |
| genvar_param_slice_by_struct_array_member | golden keeps | package, def and elab param_assign | a 200-bit concatenation of casts | wide value: reduce gives up above 64 bits | no |
| prim_lfsr_perm | golden folds | a 160-bit package value | wide constant | golden writes a BIN constant, ours an operation | no |
| bits_pkg_typedef_alias | golden keeps | range of a port's logic typespec (3 copies) | `$bits(pk::alias_t)-1` | `$bits` of an ALIAS typedef is a `ref_obj` with no actual in Surelog, reduce fails | no |
| packed_array_enum_alias_elem_read / _width | golden keeps (typespec), folds (var) | range of a packed_array typespec vs the elaborated var's range | `NumAgentsIdx-1`, an enum constant read through an alias | the typespec is compiled with Reduce::No, the variable's range reduced | no |
| struct_member_elem_writes_update_range | golden keeps | struct member's range in a package typedef's typespec copies | `N-1` | the copies golden reduces and keeps differ from ours in number (an extra op copy) | no |
| struct_member_typeparam_array | golden keeps | member range of a struct in a `localparam type` | `N-1` | typespec compiled with Reduce::No | no |
| packed_typedef_elem_leaf_width | golden folds | `$unit` typedef range, the instance copy | `IW-1` | one more typespec copy in ours, kept as an operation | no |
| ibex_dummy_instr / ibex_if_stage | golden folds | a package typedef's range in the module's typedef list | `LfsrWidth-1` | the instance-listed copy is reduced | no |
| DivisionOfSize | golden folds | the module's import copy of a package parameter | a cast of a concatenation | Surelog v1.95 folds it where laws 252 / 111 write v1.94's operation (pass 619 residue) | no |

The causes are distinct; only the first is a rule of the expression compiler
that the grid could prove whole. The typespec-range rows (bits_pkg,
packed_array_enum_alias, struct_member_*, packed_typedef, ibex) are one
family — which COPY of a typespec Surelog reduces — but each row differs in
the number of copies, so it is a copy-count question first, not a fold
question; the multidimensional and wide rows are the parameter path.

## 2. Laws

### § patCaGenIpsBaseReduce623 (src/ExprEmit.cpp, the indexed part-select arm; R11U623_PATIPSBASE_OFF)

The base of an indexed part-select inside an assignment-pattern value of an
ELABORATED generate-scope continuous assignment is Surelog's reduced
constant: `reduceExpr`'s encoding (helper `red623`: `*` `-` `/` `%` INT at
64, `<<` `>>` `|` `&` `^` UINT at 64, `+` UINT when both operands are
unsigned and INT otherwise at the wider size, unary minus INT, a genvar UINT
at 64), located at the first operand of the outermost binary operation
(parentheses around the whole base read through, `redSpan623`), with NO
parent. Leaves: integer literals, genvars, parameters, `$bits`, `$clog2`;
any other form abstains. The struct-pattern flatten (`flattenPatternCaRhs`,
ModuleEmit) leaves these constants parentless (state `patIpsBase623` in
LawState.h).

Surelog: CompileExpression.cpp:4751-4755 (`compileAssignmentPattern`: `else
if (instance) reduce = Reduce::Yes`), the indexed part-select arm compiles
its base with that `reduce`; UHDM templates/ExprEval.cpp:4407 (`reduceExpr`)
and its operator arms (:4631 shifts, :4654-4720 add, :4889 sub, :4925 mult).

### § patCaGenBitSelIdxReduce623 (src/ExprEmit.cpp, the bare bit-select arm; R11U623_PATBSIDX_OFF)

The same reduction on a bit-select INDEX that is an operation (§
patCaGenIdxValueRender112 takes the bare genvar): the folded constant is
parented at the bit_select, as golden's (cases X/x04). Folded before the
index would be emitted, so no operation is left in the serializer.

### § connIpsBaseReduceEnc623 (src/ExprEmit.cpp, the `genvarConnFold` arm; R11U623_CONNIPSENC_OFF)

The elaborated port-connection fold of an indexed part-select base wrote
`INT` for every computed base; golden's is the same `reduceExpr` fold, so a
bare genvar, a sum of unsigned operands, a shift and a bitwise operator are
`UINT` (B/b25, b46, b47, b50); a product stays INT (b48, b49). Only the
encoding changes (value, span and object are the base's).

`R11U623_OFF=1`: 174 runs (every cell, both modes) byte-identical to the
pristine binary.

## 3. Grid and coverage (final binary, 87 cells x 2 modes)

Grids: B (forms and places of the base), P (first probes), M (minimal pairs
and placements), X (bit-select index and pattern element).

| | default | --elabuhdm |
|---|---|---|
| golden differs from the base | 73 | 73 |
| ours STRICT_EQUAL | 63 | 65 |
| moved to STRICT_EQUAL | 49 | 51 |
| base STRICT_EQUAL, ours not | 0 | 0 |
| cells where idnew prints a key | 0 | 0 |

Every cell where golden folds a base or index the laws read and the form is
in the closed set reads golden's constant; the cells still not equal are
the abstentions below or another cause in the same cell (b17 a keyed
pattern's tagged key, b20 / p10 an extra `vpiActual` on a generate-if
operand, p11 an extra `vpiActual` on a wire array, b32 / b51 the elaborated
struct pattern, m10 an interface's generate listing, m11 a qualified package
parameter in the definition, b08 a parameter width's full name).

## 4. Residues

| Cause | Cells | Rows |
|---|---|---|
| a pattern in an `always_comb` (golden folds; not a cont_assign) | B/b22, M/m09, P/p12 | - |
| the pattern ELEMENT itself (`'{g*4, b}`): golden folds | X/x05-x09, P/p16 | - |
| a bare non-genvar parameter base: golden writes the parameter's own value object | B/b06, B/b07 | - |
| a conditional base: golden writes the chosen arm | B/b12 | - |
| a base with a signal operand: golden substitutes the genvar operand only | B/b26, P/p14 | - |
| a dotted path's select | B/b31 | - |
| genfor_local_unpacked_array_pattern_assign after the law: the port high-conn bases keep a parent golden lacks (DEF listing) and `fmux_in` carries an actual golden lacks | - | genfor_local_unpacked_array_pattern_assign x2 |
| the other 13 rows of the census | - | see §1 |

## 5. Predicted movers (written before the gate)

- probe: the 62 new cases EQUAL (fresh). Earlier cases with an
  elaborated port connection whose indexed part-select base is a bare
  genvar or a sum / shift / bitwise operation of genvars and unsized
  literals may move toward golden (UINT); none may leave EQUAL.
- uhdm2rtlil: genfor_local_unpacked_array_pattern_assign (both modes) moves
  inside but stays not equal (§4); genvar_shadows_child_port and
  unpacked_3d_subarray_actual may move inside (connection bases).
- surelog: no conversion expected; rows with a generate-scope connection
  `x[i +: W]` may move inside.
- svtests, downstream: not run (no sv-tests row is among the targets;
  predicted no change of verdict).

## 6. Observed (gate on the final binary: probe, surelog, uhdm2rtlil)

- probe: regressions=0 conversions=0 changes=0 only-fresh=62 (the 62 new
  cases EQUAL). surelog: regressions=0 conversions=0 changes=0.
  uhdm2rtlil: regressions=0 conversions=0 changes=0. Exit 0.
- Content scan against the control sweep of the base: 49 pairs not
  STRICT_EQUAL. A rerun of the base binary on each row's own command line
  leaves 4 (45 were the checkout path: the UVM rows of the Surelog suite and
  the ibex / prim rows of uhdm2rtlil):
  - genfor_local_unpacked_array_pattern_assign, both modes: the folded
    bases now read golden's constants (dump diff to golden 352 -> 168
    lines); the first divergence is now `fmux_in`'s extra `vpiActual`
    (§4). idnew prints nothing.
  - genvar_shadows_child_port, both modes: two port-connection bases
    (`a[i +: (3 - i)]`) move from INT to golden's UINT (64 -> 56 lines);
    idnew prints nothing. Predicted.
  - unpacked_3d_subarray_actual (predicted as a possible mover) did not
    move; no Surelog-suite row moved (as predicted).
