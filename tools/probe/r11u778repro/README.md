# Pass 778 (r11u778repro): sized gen-scope member reads typed in place; a parameter-reading gen ternary keeps its arm; a `$unit` class's scoped call drops the index

Implementer pass on heads 1(a) and 3 of the census of pass 776 (`tools/probe/r11u776repro/census.tsv`). Direction
everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the local commit "pushed head ce319eb3a5 plus
pass 776 as verified" (= pushed head ad386dbd7e's sources); base binary = pass 776's verified build. No independent
verifier has run yet (the campaign's verifier follows). Head 7 went to pass 779 by the master's decision: its decode
and cells stand in section 5 as named residues, and no law of this pass touches it.

## 0. Step 0: the 44 cases of head 1(a) (struct-pattern member constants without a ref_typespec)

All 44 read CMP_FAIL in both views on the base binary, the same head in both. Sorted by the context of the read:

| shape | cases | context | minimal cell | taken |
|---|---|---|---|---|
| A1 | 3 | a generate block's constant right side reads a SIZED member (`(C.a == 8'd2) ? ..`) at law 624's site | r11u146repro hp/g7_genblock_ctl | yes: laws 1 and 2 |
| A2 | 8 | a generate-block instance override `.C(B)` of a package parameter: golden types the TOP's import copy of package B (another holder), with several other differences | r11u268repro cases/Q/q07_gen_if_bare (q07 q10 q17 vq02 vq04 vq11 vq14 dx06) | no: more than one rule |
| A3 | 2 | a dimension or a generate condition reads the member | r11u143verify p137_pathbase/sp04_genblock_net_range, v11u137repro brk/kcases/k12_imported_param_path | no |
| B1 | 7 | module-level continuous assignments: 289's named residues (delay, comma list, implicit net, select Lhs, include) | 289's residues | no (stop rule) |
| B2 | 4 | package-internal reads | | no |
| B3 | 4 | `localparam type` struct, `a ? I.x : I.y` | | no |
| B4 | 8 | imported package parameters read in module expressions; the simple shapes are already equal (cases/B b01-b10, all STRICT_EQUAL on base); the open ones import through packages, read from two instances or import into `$unit` | cases/B (controls) | no: not one rule on the grid |
| B5 | 2 | a nested `CFG.HSK.DLY` read | | no |
| B6 | 1 | a configuration parameter read | v11u94repro b2_cfg94 | no |
| B7 | 4 | a pattern passed as a function argument | | no |
| B8 | 1 | a single shape | r11u196repro cases/V191/hd01 | no |

## 1. § genScopeConstReadSizedTs778 (`R11U778_GENSIZEDREAD_OFF`, src/ModuleEmit.cpp, law 624's stamp loop)

Law 624 types, in place, the instance's struct-pattern member constant that a generate block's constant continuous
assignment reads (UHDM ExprEval::hierarchicalSelector, templates/ExprEval.cpp:4285-4320 named, :4371-4385
positional). Its clause "an UNSIZED literal only" was measured on whole reads (`assign o = C.a`, 624's b18). The
grid shows that the evaluator types a sized operand just as it types an unsized one when the read stands inside an
operation (G g01 sized against g17 unsized: both typed). A member that some generate block reads WHOLE is golden's
shared object (the assignment holds the operand itself) and stays bare (g12 typed against g09 whole). An enum-typed
member follows the same split (g20 typed; 624's f02_enum_member, a whole read, bare). Module-level reads (g02) and
non-constant right sides (g05) are untouched (624's own clauses). 624's CLAUSES line is rewritten.

Residue (one rule, not taken): a member read under a folded arithmetic or unary operation (`PS.x + 8'd1`, `~PS.x`).
Golden folds the whole operation to a fresh constant, and the base already differs there for unsized members (g11).
Cells: cases/G g06 (minimal) g10 g11 g13 g14 g15 g16; g18 (a three-iteration generate-for) and g19 (an interface)
move toward golden and stay STRICT_NOTEQUAL on column order.

## 2. § genTernArmKeptParamRead778 (`R11U778_TERNPARAMARM_OFF`, src/ModuleEmit.cpp, genTernBoundArmKept626's site)

626's arm law (a gen-scope ternary with a constant condition installs the selected sized arm as itself) abstained
when the ternary reads a parameter or enum: the orphaned ternary clone then minted a stray ref_obj. Golden keeps the
sized arm there too (F f02, G g01, r11u626 V w32_dec8_pcond). Under § saveCollectsUnreached669 the orphan is not
reached by any walk, so it is no longer judged. 626's abstention line in its CLAUSES is rewritten.

## 3. § scopedCallIdxDirectClassDrop778 (`R11U778_SCOPEDCALLDIRECT_OFF`, src/ExprEmit.cpp) — head 3, cuts back law 314

314 names `h.idx[item::sget]` for a trailing select indexed by a static class call. Surelog v1.96 binds `C::m()` as a
func_call when the first segment names the called method's outermost class and that class is declared in `$unit`.
The hier_path's name then drops the index (`h.idx`), as for any call. The render stays for a typedef alias (S s02), a
package class (qualified s04, imported s03, read inside its package s10; 314's sc10, vs01, vs21) and a module class
(s07). An inner class reached through the outer `$unit` class drops the index too (s08). 314's README clause is
rewritten (pass 314 has no CLAUSES file).

Residues of head 3: tests/probe/r11u217verify/cases/GS/g01 (a genvar index `b.d[k]`, another shape) and r11u314
SC/sc09_extern_ctl (STRICT_NOTEQUAL fullname).

## 4. Measurements (base = pass 776's verified binary)

- Law cells: tests/probe/r11u778repro/cases, 24 cells, all STRICT_EQUAL in both views. Converted from CMP_FAIL:
  G g01 g12 g17 g20, F f02, S s01 s05 s06 s08 s09.
- Neighbour probe directories (r/v11u 22, 137, 146, 287, 312, 314, 217, 498, 530, 537, 570, 583, 624, 626, 683),
  base against the patched build, byte for byte in both views: every moved case is either STRICT_EQUAL now or moved
  toward golden. Converted (NOT_EQUAL in results/golden_probe.csv; predicted gate conversions, 35):
  r11u137 hb08, r11u146 hp/g7, r11u22 grid b07 b08 d18 d20 f04, r11u312 MS/ms02, r11u314 SC sc01 sc02 sc04-sc08 sc11
  sc12, XT/xt07, r11v22 adv v02 v03 v10 v13, v11u314 VS vs02 vs03 vs09 vs13-vs17 vs19 vs20 vs22 vs23 vs25.
  The gate found two more, outside the neighbour list, both by § genTernArmKeptParamRead778 (its switch alone
  returns them): r11u433repro GR/gr13 and v11u433repro VW/vw18 (a gen-scope `W ? 3 : 4` on a parameter).
  tools/probe cells that convert: r11u626 V/w32_dec8_pcond and v11u626 B b08 b10 bp02 bp09. Toward golden:
  r11u626 V/w32_genfor (elaborated view equal; parse keeps the separate lhs-actual residue), r11v22 adv/v05 (the
  arm now golden's; the parameter constant's ref_typespec is older), v11u624 g03, g09, q03 and r11u624 f02 (bytes
  equal to the base after the whole-read clause).
- Objects neither golden nor the base has (idlist key count above both): 0 on all 68 law and grid cells.
- Switch identity: with `R11U778_OFF=1` the patched build writes the base's bytes on every neighbour cell.

## 5. Head 7 (given to pass 779): decode and cells

Surelog CompileExpression.cpp:1213-1217: when the instance's getComplexValue(name) is a constant, `setRange(constant,
Value)` (CompileHelper.cpp about line 6457) types it in place with a fresh location-less logic_typespec `[lr:rr]` of
UINT constants. The shape needs the parameter's bit-select read under a nested operation: X/x09_r_alone_default
(`a ^ R[0]`, equal) against X/x16_single_two_reads (`a ^ R[1] ^ R[0]`, fails). Cells: cases/X (x05-x07, x10, x11,
x16 fail; the rest are equal controls).

## 6. Prediction for the gate, and the gate

Probe stage: the 37 conversions above plus the 24 new cases of this pass as fresh rows, and pass 776's nine
conversions and 154 fresh rows that come from the base. No regression. Suite stages: no movers expected (`regressions=0`).

Gate (stages probe, surelog, uhdm2rtlil, svtests; exit 0): probe `regressions=0 conversions=46 changes=0
only-fresh=178`. The 46 are the 35 predicted, the 2 of 433 above, and pass 776's nine base movers (r10buvm8 v21_s1
v21_s2 v5b8, r11u300 RX/h02, v11u300 VB/vb18, v11u477 VP vp05 vp08, v11u504 VK/k35 VN/n13; final.bin writes the
base's bytes on them). Surelog, uhdm2rtlil and sv-tests stages: `regressions=0 conversions=0 changes=0`.
