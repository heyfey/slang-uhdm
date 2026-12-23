# r11u495 — a C-style `[N]` is sized by its folded constant; a pattern row is sized by the operand count

Base 0d377880d (the matrix bump to Surelog v1.88 / UHDM v1.88). Target: the v1.88 `vpiSize`
cluster of the bump census, 528 rows whose first divergence is a `vpiSize` the golden carries
where ours writes 1 (or nothing): array_net 205, constant 161, array_var 116, parameter 35,
operation 6, interface_array 4 by first object (470 probe, 50 uhdm2rtlil, 8 surelog rows).
No independent verifier has run on this pass yet.

## Verdict

Two laws, one per Surelog rule, each on its own switch. 352 of the 528 rows return to their
v1.87 status (322 probe, 28 uhdm2rtlil, 2 surelog); 176 stay not equal, none of them on a
size-form `vpiSize` any more (their first divergences belong to other v1.88 changes, listed
under Residues). No row moved away; the 300-case boundary sample moved 0.

## Law 1 — § sizeFormFoldedDim495 (switch R11U495_SIZEFOLD_OFF)

Surelog c99b16d9bd "Size a C-style unpacked dimension from its folded constant (#4255)".
`CompileHelper::compileRanges`, the "Specified by size" branch
(third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4951-4989):

- `:4964-4972`: under `Reduce::Yes`, `size *= ExprBuilder::evalExpr(...)` when valid (`sized`).
- `:4983-4989` (new in v1.88): when `!sized` and `compileExpression` folded the same node to a
  `constant`, `size *= ExprEval::get_value(rexp)` if it is valid and > 0.
- `:5076-5094`: the folded `rexp` becomes operand 0 of the range's right bound `rexp - 1`.

So the emitted range is its own witness: a size-form range (`UINT:0` left, `vpiSubOp` right)
whose first operand is a constant contributes that constant. Under `Reduce::No` (definition
views) or a name the reducer cannot see, the operand stays a ref_obj/operation and the dim
still contributes 1. `[2*2]` and every named `[P]`, `[L]`, `[P*2]`, `[$clog2(16)]` now
contribute their value wherever v1.87 counted them 1.

Implementation: `rangeSizeFolded495` reads the folded operand off an emitted range (UINT, INT,
DEC, BIN, HEX, OCT values, 1..2^30); `sizeFormFold495` multiplies it back in for each
declarator dim the old site counted as 1 (§ fixedUnpackedCount6's "not an integer literal"
predicate, or § caImportedPkgHoistUnpackedSizeFolds80's "names something" predicate). Sites:

| site | object | old law it amends |
|---|---|---|
| src/TypeEmit.cpp `emitArrayVar` | module/generate/interface array_var | § fixedUnpackedCount6 |
| src/TypeEmit.cpp `emitArrayNet` | array_net (ports, nets) | the § 6 twin |
| src/UhdmExporter.cpp class property arm | class array_var | § fixedClassPropIsArrayVar6 |
| src/ModuleEmit.cpp package hoist (var and net) | imported package array | § caImportedPkgHoistUnpackedSizeFolds80 |
| src/ModuleEmit.cpp interface-array port | interface_array + element views | the `m[N]` -> one element rule (sizeDimFoldsWithoutParams) |
| src/ParamEmit.cpp unpacked-array parameter | parameter (elab package copy, import copies) | unpackedDimsAllLiteral |

The interface-array port site has no range witness at the decision point (the elements are
emitted before the range); it keeps every element of the connected array (the commit's own
case, povik/sv-elab#304). The parameter site keeps its view rule (definition package listing
and module-local localparams stay 1: cell sp02 and golden w_unpk_param).

## Law 2 — § patternElemWidthByCount495 (switch R11U495_PATELEMW_OFF)

Surelog 8505cd807d "A packed assignment pattern wider than its element width folded to
garbage (#4185)". `CompileHelper::adjustOpSize`, logic_typespec branch
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:5625-5638): the element width is
`fullSize / nelem`, `nelem` the pattern op's operand count, when that divides; else the old
`fullSize / innerSize` (which is the element COUNT). Site: src/ExprEmit.cpp, the nested packed
pattern stamp (`tot9`, ParameterPackedArray's law). `logic [1:0][2:0][3:0]` rows read 12 (was
6), `logic [0:0][3:0]` reads 4 (was 1).

## Grid (golden = Surelog v1.88, one object per row; base = build188, new = this pass)

Cells under tests/probe/r11u495repro/cases (gate) and tools/probe/r11u495repro/cases (evidence).
Every array_var / array_net / interface_array / parameter object of the 19 cells reads golden's
`vpiSize` on the new binary except `sn03 bus.w` (we do not emit that net at all, both binaries).

| cell | shape | golden | base | new |
|---|---|---|---|---|
| sv01 | `v[4]` / `[2*2]` / `[P]` / `[L]` / `[P*2]` / `[0:P-1]` | 4 4 3 5 6 3 | 4 1 1 1 1 3 | golden |
| sv02 | `a[P]`, `b[P][Q]` default / `#(4)` / `.P(6),.Q(3)` | 3 6 / 4 8 / 6 18 | all 1 | golden |
| sv03 | generate-for `[N]`, `[K]`, if-generate `[N]` | 3 4 3 | 1 1 1 | golden |
| sv04 | `[A][4]` `[4][A]` `[A][B]` `[0:A-1][B]` `[A][0:1][B]` | 8 8 10 10 20 | 4 4 1 2 2 | golden |
| sv05 | module var `[N]` | 4 | 1 | golden |
| sv06 | class `int a[D]` / `b[W]` / `c[4]` | 5 3 4 | 1 1 4 | golden |
| sn01 | child ports `i[M]`, `o[M]` x2 instances, `l[3]`, `r[0:M-1]` | 4 4 / 2 2 | 1 1 / 1 1 | golden |
| sn02 | `wire w[N]`, typedef'd `t[N]`, `w2[N][2]` | 3 3 6 | 1 1 2 | golden |
| sn03 | interface `d[N]` (elab) / def view | 3 / 1 | 1 / 1 | golden |
| sp01 | pkg `TBL[N]`, `LIT[2]`, `RNG[0:N-1]`, `MUL[N*2]`: elab / def | 3 2 3 6 / 1 1 1 1 | 1 2 3 1 / all 1 | golden |
| sp02 | module localparam `A[N]`, `B[2]` (control) | 1 1 | 1 1 | 1 1 |
| sp03 | import copies `D[CNT]`, `E[CNT+1]` | 2 3 | 1 1 | golden |
| si01 | iface port `arr[R]`, default R=3 | 3 | 1 | golden |
| si02 | iface port `arr[R]`, `.R(2)` | 2 | 1 | golden |
| si03 | `[2]`, `[1+1]`, `[0:R-1]` (control) | 2 2 2 | 2 2 2 | 2 2 2 |
| sx01 | pkg vars hoisted into the importer `[PN]` `[LN]` `[4]` `[PN][0:1]`, net `[PN]` | 3 2 4 6 3 | 1 1 4 2 1 | golden |
| sx02 | `$unit` `[UN]`, `[$clog2(16)]`, `[$bits(logic [2:0])]` | 3 4 3 | 1 1 1 | golden |
| pw01 | `logic [1:0][2:0][3:0]` row ops | 12 12 | 6 6 | golden |
| pw02 | `[0:0][3:0]` / square `[1:0][1:0][1:0]` / `[2:0][1:0][3:0]` | 4 / 4 / 8 | 1 / 4 / 6 | golden |

Case verdicts on the new binary: EQUAL si01 si02 sn01 sv01 sv03 sv04 (were NOT_EQUAL), sp02
STRICT_NOTEQUAL fullname(6) on both binaries (control, unrelated naming); these seven are in
the gate with LAW files. The other twelve stay NOT_EQUAL on other laws (first divergences):
si03 range-bound constant of `[1+1]`; sn02 typedef'd element net typespec; sn03 the missing
interface net `w`; sp01/sp03 a parameter-operand ref_obj under the dim op; sv02 a dim bound
constant of the overridden instance; sv05 the function-local `[N]` ref_obj; sv06 the class
dim constant's typespec; sx01/sx02 hoist and `$unit` bound encodings; pw01/pw02 the element
select fold of the pattern parameter (`P[0][0]`, a v1.88 UHDM select fold).

## Movers (predicted = the cluster's size-form objects; measured)

| set | rows | back to v1.87 status | still not | moved away |
|---|---|---|---|---|
| probe cluster | 470 | 322 (299 EQUAL, 23 STRICT_NOTEQUAL with the v1.87 strict detail) | 148 | 0 |
| uhdm2rtlil cluster | 50 | 28 CMP_EQUAL + strict equal | 22 | 0 |
| surelog cluster | 8 | 2 (IfGenTypeBinding x2) | 6 | 0 |
| boundary (300 random other probe cases) | 300 | — | — | 0 moved |

uhdm2rtlil rows back: hier_path, ibex_register_file_ff, ibex_register_file_fpga,
issue326_packed_mem, latch_axi_adapter, mem_init_for_param, mem_multi_always_write,
MemoryInGenblock, param_packed_array_subst, param_struct_field_bitsel,
param_unpacked_struct_array, ParameterPackedArray, ParameterPackedArraySurelogSubstitution,
struct_param_dim (default and testflags each). Law 2 alone converts the three pattern tests
(6 rows); law 1 the rest.

Switch check: with `R11U495_OFF=1` the new binary writes byte-identical databases to the base
binary on 139 sources (the 19 cells and 120 cluster cases).

## Residues (176 rows; no size-form vpiSize among them)

First divergence on the new binary, by family (Surelog commit that moved the golden):

- 91: a package parameter's RHS folds to a `BIN` constant (`localparam logic [7:0] C =
  {4'hA, 4'h5}`; ibex_alu, PkgParamAsFunctionArg, r11v11u118, r11u111, r11u114) —
  0c946cf656 "compileParameterDeclaration: fold a concatenation assigned to a PACKED package
  parameter (#4202)" (CompileHelper.cpp compileParameterDeclaration). All 20 ibex rows sit here
  now; their `PmpCfgRst[PMP_MAX_REGIONS]` size is already right.
- 66: a constant's `vpiSize`: base-type-less enum width 32 (r11u409, 38c8083796 UHDM
  "base-type-less enum width"); untyped parameter's sized override keeps the literal size
  (r11u427, ae342a3504); 64 -> 32 on a $unit localparam operand (r11u433/v11u433); module
  concat folds (r10rgg9 a_concat `{2'b10, 2'b11}` -> BIN:1011 size 4); ComplexExprSize,
  DefaultPatternInt.
- 11: a constant's `vpiDecompile` (r11u51 vb2_concat_bound, r11v131, v11u114 set1).
- 2: SystemCallSize: a RANGE-form `[$high(x):0]`-style dim (`work@top.d` golden 3, ours 2),
  § fixedUnpackedCount6's `srlgBoundCallDim` branch; not a size-form rule.
- 6 singletons (r10earl_repro/ud typespec, w_unpk_param cont_assign constant, r11u432 ud05
  typespec, up02 (strict), v11u114 g13 parent, v11u433 vu08 ref_obj actual).
