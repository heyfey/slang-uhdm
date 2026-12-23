# Pass 700 (implementer): generate-block vector typedefs, generate-block function bodies, var_select index folds, dotted size casts of function-built struct parameters

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Distance = `all` / `vis` of the idlist key (kind, name, line:col, parent
kind): keys on one side only, all objects and the name/position part of the
reachable ones. Before = the control sweep of base d0896cfa3; after = this
pass's binary with the gate's command lines.

| Test | First divergence (both modes unless noted) | Cause | Taken | default all/vis before -> after | testflags all/vis before -> after |
|---|---|---|---|---|---|
| genscope_func_typedef_multirange | gen_scope `gen_out_non_linear`: no vpiTypedef listing of the block's vector typedefs; then the bound refs of a function local typed by a module typedef; then every gen-local parameter read in the block's functions folded | three causes of the generate block | yes: § genVecTypedefListed700, § genFnLocalTdBoundKeepsRef700, § genFnGenLocalParamRef700 | 572/568 -> 518/518 | 572/568 -> 518/518 |
| genscope_func_stream_slice_param | as above | as above | yes: the same three laws | 598/594 -> 518/518 | 598/594 -> 518/518 |
| (both genscope rows, next) | `assign matrix_indices[j / NumSboxes]...` in a nested generate-for: golden folds the gen-local localparam in the index arithmetic to INT with a typespec ref named after the variable; ours keeps ref_obj. The same at module level (cells IX/h1, IX/h2), so a base defect of the continuous-assignment index fold | decoded, not taken | no | | |
| StructParamFuncBodyFieldCompare | the size cast `Cfg.XLEN'(1)` in a pattern of a type-parameter-typed localparam whose struct value comes from a function call: golden an operation (vpiOpType 67) with logic_typespec [63:0]; ours void_typespec | size cast by a member of a function-valued struct parameter | no (not decoded to its site) | 64/48 -> 64/48 | 64/48 -> 64/48 |
| StructParamPatternInitCast | the same size cast: ours a constant of vpiSize 1000000 (the binary digits of XLEN read as a decimal size; a literal-valued struct is fine) | our bug, same site as above | no | 79/73 -> 79/73 | 79/73 -> 79/73 |
| BitsSelectedPrimaryGenvar | input port `p_pkg::kd_t [N-1:0] rom_digest_i`, read in a generate-for as `x[k].v`: ours a packed_array_var in the module's variables, golden a packed_array_net (without the generate both equal) | packed-struct array ports read in generate scopes (the ground of passes 697/699) | no (not ours) | 62/50 -> 62/50 | 70/58 -> 70/58 |
| ParamUnpacked2DDefault | the IdTable parameter's map_t copy carries a ref_typespec golden lacks; then the function local `ret` (golden ref_var, ours packed_array_var), golden's implicit logic_net `ret`, `'{default:...}` expanded to array_expr by golden, the `build_map()` call folded by golden. Testflags first at parameter MapEntries (golden Rhs null) | long chain of the unpacked 2D default pattern | no | 79/67 -> 79/67 | 93/75 -> 93/75 |
| param_2d_unpacked_default_map | as ParamUnpacked2DDefault, default mode | as above | no | 128/112 -> 128/112 | 128/112 -> 128/112 |
| ParamSubstituteComplex | FPU_FEATURES' elaborated pattern member: golden folds the concat `{XFVEC && XF8, ..., 1'b1, 1'b1}` to `BIN:0011` (vpiSize 5, no typespec); ours keeps an operation of substituted operands. A concat of refs only folds in both | value of golden's evaluator, rule not found | no | 95/71 -> 95/71 | 95/71 -> 95/71 |
| loopvar_param_struct_elem_guard | the module's import copy of package parameter Info: golden keeps the pattern operation (vpiReordered), ours a constant; parent differences | pattern-valued package parameter copies (pass 694's ground) | no (not ours) | 169/119 -> 169/119 | 169/119 -> 169/119 |
| struct_param_member_bit_select | package `CFG_FN = build(CFG)`: golden substitutes the argument by CFG's pattern (an operation at CFG's span parented at CFG's param_assign); ours keeps ref_obj p::CFG | pattern-valued package parameter as a call argument (694-adjacent) | no | 151/137 -> 151/137 | 151/137 -> 151/137 |

## Laws

### § genVecTypedefListed700 (R11U700_GENVECTD_OFF)

src/ModuleEmit.cpp (emitGenScopes: the gen-block typedef listing and the
gen-scope variable loop), src/TypeEmit.cpp (`genVecTypedefTs700`; the
elaborated element copy of laws 517/682), uhdm_main.cpp (the listing's parent
restored before the save), state `genVecTd700`, `genVecTdOwner700` in
src/law/LawState.h.

Golden's gen_scope lists a vector typedef (logic or bit, ranged or scalar)
declared in its generate block, as it lists packed structs and enums. The
listing object is named after the typedef, at the typedef's type span,
parented and instanced at the gen_scope, bounds as written. Uses:

- a variable of a ranged typedef binds a fresh copy (no parent, no instance,
  computed bounds folded bare: GT/gt21 against gt04); a scalar one binds the
  listing object itself (gt07);
- an initialized variable of the typedef spans its name (gt11; an inline-typed
  one keeps decl..init, gt10);
- a net binds the listing object, which keeps its gen_scope parent (gt08);
- the element of an unpacked array is the elaborated copy (gt22..gt24).

Grid: generate-if, generate-for of 1 and 3 iterations (gt14), nested blocks
(gt16), two and three instances with overrides (gt09, gt12), functions using
the type (gt01, gt18, gt19, gt20), both modes. Residues (A): other typedef
kinds, an alias, a genvar bound, and other uses listed in CLAUSES; each reads
as on the base except the genvar bound (r_genvar_bound: was CMP_FAIL with 24
golden objects missing, now STRICT_NOTEQUAL on the file of three bare bound
constants golden writes without location).

### § genFnLocalTdBoundKeepsRef700 (R11U700_GENFNLOCALTD_OFF)

src/TypeEmit.cpp (the genBlockFnScope setter). Inside a function of a
generate block, a local whose declared type is a typedef name keeps its
typespec's bound as golden writes it (the typedef's ref), where the
gen-block-function fold of an inline-typed local's bound applies. GF/gf03
(module typedef), gf02 (gen-block typedef); the inline local gf04 is the
other side (it keeps a base residue). Module twin gf06 equal before and after.

### § genFnGenLocalParamRef700 (R11U700_GENFNLOCALP_OFF)

src/ExprEmit.cpp (the gen-scope function parameter fold). Inside a function
or task declared in a generate block, a read of a parameter declared in a
generate block (the block's localparam, a genvar) is not folded: golden keeps
`ref_obj <block>.<function>.N` with no actual in every statement position
(return expression, assignment right side, index, if condition, loop bound;
cells GP/r_many_positions, r_genfor). A module parameter or localparam still
folds (gp02, gp02b, which keep a fold-typespec residue of the base: INT against
UINT, the int_typespec's parent). GP/gp01 and gp03 strictly equal.

## Checks

- Grid, both modes (default and `-elabuhdm`/`--elabuhdm`): every case under
  tests/probe/r11u700repro reads STRICT_EQUAL, every one CMP_FAIL on the base
  except the twins gt00, gt25, gf06, gp00 (equal before and after).
- idnew.py: no new key on any cell except r_genvar_bound (three bare bound
  constants, as many beyond golden as on the base).
- lcobjects.sh: FLAG only on r_genvar_bound (oo_n = oo_p = 3, go 24 -> 3).

## Predicted movers (written before the gate)

- probe stage: the new cases under tests/probe/r11u700repro (new rows);
  no existing probe row moves.
- surelog stage: none of the five Surelog targets converts. Other rows with
  vector typedefs or parameter reads in generate-block functions may move
  toward golden; none is expected to convert.
- uhdm2rtlil stage: the two genscope rows stay open (distance 572/598 -> 518).
  Possible conversions among uhdm2rtlil rows with a gen-block vector typedef
  and no other difference; none predicted by name.
- Downstream: not run (master's landing gate).

## Continuation (master's second brief)

### Rows that convert (both modes, strictly equal)

| Row | default all/vis before -> after | testflags before -> after |
|---|---|---|
| genscope_func_typedef_multirange | 572/568 -> 134/134, STRICT_EQUAL | 572/568 -> 134/134, STRICT_EQUAL |
| genscope_func_stream_slice_param | 598/594 -> 134/134, STRICT_EQUAL | 598/594 -> 134/134, STRICT_EQUAL |
| StructParamPatternInitCast | 79/73 -> 47/41, STRICT_EQUAL | 79/73 -> 47/41, STRICT_EQUAL |

The 134 keys left on the genscope rows are objects neither comparator reaches
(weakly referenced and unreached copies); both comparators read the pair equal.
StructParamFuncBodyFieldCompare moves 64/48 -> 44/28 in both modes and stays
open: its next divergence is the second member's operation (`M_SW`), where
golden writes vpiSize 64 on the `|` operation and parents the `Cfg.XLEN`
constant at the package's `unsigned'(64)` cast with an int_typespec. Ours
parents it at a `$unsigned` sys_func_call and writes no typespec.

### § loopCaLhsVarSelIdxFold700 (R11U700_LHSVSIDX_OFF)

src/ExprEmit.cpp, inside the left-side reach of law `loopCaLhsSelIdxFold622`.
On the left side of a loop-generate body's continuous assignment, a parameter
read in an element index of a var_select (`m[j / N][j % N] = ..`,
`m[j][N - 1] = ..`) folds as a bit-select index already did. The result is
the parameter's constant (INT for a computed localparam, UINT for a literal
parameter), size 32, with a ref_typespec named by the var_select
(`work@top.h[0].m`) onto the parameter's declared int_typespec, at the read's
span, parented at the index operation. Grid IX:

- equal now: module localparam, module parameter at default and overridden
  (three instances), operand and bare index, generate-for of one and eight
  iterations, both modes;
- controls, equal before and after: the bit-select twin ix03, the right-side
  twin ix04, the module-scope twin ix11 and the generate-if bare index ix10.

Abstentions: a package parameter, which golden folds at a span one column
short (r_pkg_param); a var_select index inside an always_comb of the loop
(r_proc_varsel).

The neighbouring passes (read from their clause files): law `hpIdentIdxElemBitSel696`
concerns an identifier index in a HIERARCHICAL PATH component (`r[P].v[0]`),
whose index golden keeps by name, a different selector (hier_path), not a
var_select of a variable. Law `genCaSelIdxGenLocalBinds697` binds the select's
base VARIABLE on the right side of a generate scope's continuous assignment;
this law touches only the parameter read inside the index, on the left side.

### § genLpVarSelIdxOpFold700 (R11U700_VSIDXOP_OFF)

src/ExprEmit.cpp, the var_select element-index loop. The one-hop fold of
law `genLpIdxOpOperandFold112` (a localparam of the ENCLOSING generate block) now
also reaches an operand of a var_select's index operation and a bare index:
golden holds the constant named by the var_select. This is the genscope rows'
`matrix_indices[j / NumSboxes][j % NumSboxes]` shape. Grid: Lhs (ix15), Rhs
(ix16), bare index (ix17), under an outer generate-for (ix18), both modes.
A localparam of the select's own block keeps the reference (ix06, equal
before and after).

### § spDottedCastBinKeepsOp700 (R11U700_CASTBINOP_OFF)

src/ModuleEmit.cpp, law 109's elaborated value builder. The defect: law 109's
case C read the width of `Cfg.M'(x)` as the decimal string of the BIN digits
of the function-built parameter's member (`Cfg.XLEN'(1)`, XLEN = 8 gave
UINT:0 at vpiSize 1000; XLEN = 64 gave vpiSize 1000000). That was a v1.87
quirk; on v1.96 golden keeps the cast:

- operation 67 typed (ref_typespec named by the instance) by an elaborated
  logic_typespec [M-1:0], spanning `Cfg.M`, whose left bound is the reduced
  INT M-1 (size 64, no parent) and right bound UINT:0;
- the compiled typespec with the written `Cfg.M - 1` bound stays unparented
  beside it;
- the literal operand is unchanged.

Case B (a builder the assembler bails on, the value a struct_var; the base
wrote a void_typespec) gets the same cast (sc11, StructParamFuncBodyFieldCompare).

The probe case sc09 is strictly equal in the default view. Its elaborated
view keeps a base difference in the struct member's range (the `Cfg` ref's
actual). Residue sc01: an elaborated continuous assignment reading a member
of that parameter is a hier_path in golden (the value no longer reduces) and
a folded constant in ours. Residue sc10 (an override by a function call)
carries one ref_typespec more than golden and the base in the overridden
instance's path, which the law does not reach (its trace fires for the other
two instances only).

### Not taken

BitsSelectedPrimaryGenvar (item 3 of the brief): not started; the gate queue
was held by the master's landing gate.

## Predicted movers (written before the gate)

- probe: the new IX and SC cases (only-fresh rows); no existing row moves.
- uhdm2rtlil: genscope_func_typedef_multirange and
  genscope_func_stream_slice_param convert (both modes). Other uhdm2rtlil rows
  with a parameter in a loop-generate var_select index may move or convert;
  none predicted by name.
- surelog: StructParamPatternInitCast converts (both modes);
  StructParamFuncBodyFieldCompare moves closer and stays open.

## Gate

First gate (the first three laws): exit 0, every stage regressions=0
conversions=0; 33 new probe rows EQUAL.

Second gate, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the
frozen final binary of all six laws, exit 0:

- probe: regressions=0 conversions=3 changes=0 only-fresh=50 (the 50 cases
  of this pass, every one EQUAL); conversions r11u109repro/grid/f1/c01_x64,
  r11u180repro/cases/S/s01, r11u195repro/cases/S/s01 (NOT_EQUAL -> EQUAL);
- surelog: regressions=0 conversions=2 (StructParamPatternInitCast, both
  modes);
- uhdm2rtlil: regressions=0 conversions=4 (genscope_func_typedef_multirange
  and genscope_func_stream_slice_param, both modes).

Movers against the prediction: as predicted, plus the three probe rows of law
109's grid and pass 180/195 cases (the case C cast). Content scan against the
control of d0896cfa3: 63 rows with different bytes besides the new cases. 45
are the noise of the first scan (UVM-family Surelog rows, ApbSlave, ibex*,
prim_lfsr_perm: the base binary run again today writes the same bytes, and
both gates of this pass write the same bytes on every one of them). The rest are moved by this pass, all toward golden:

- the converted rows;
- Tnoc;
- StructParamFuncBodyFieldCompare 64 -> 44;
- the open probe rows r11u109repro/grid/f1 b01..b04 and c05 (54/54/59/53/54
  -> 44/44/44/43/46).
