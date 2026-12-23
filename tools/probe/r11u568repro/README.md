# r11u568repro: census head "golden constant, ours constant, first differing field vpiDecompile" (implementer pass 568)

Base 492fcfd61 (66ac91ee9 plus the verified passes 562, 564 and 565).
Matrix slang v12.2, Surelog / UHDM v1.92. Direction in every diff: LHS / `-`
/ golden = Surelog v1.92; RHS / `+` = ours. No independent verifier has run
on this pass yet.

## Target rows and clusters

Twenty rows, ten tests, each in default and testflags. The head is a shared
first differing field, not a shared rule: the ten tests fall in nine
clusters. Three are closed by the laws below (two of them convert their
test); the other six are named residues.

| cluster | tests | rule (golden) | Surelog v1.92 source | this pass |
|---|---|---|---|---|
| W | param_array_wildcard | an override concatenation of sized `'b` literals for an unpacked array of packed vectors folds to one BIN; a literal whose leftmost digit is x / z / ? is extended with that digit, as written (case kept) | UHDM templates/ExprEval.cpp:5369-5383 (reduceExpr, concatenation, vpiBinaryConst) | § ovArrCatBinXExtend568, converts |
| G | genscope_cond_fold_runtime_arm | a loop-generate continuous assignment reading a `bit` / `logic` parameter gets a clone of the instance's elaborated param_assign Rhs (`1'b0` BIN) with the parameter's own typespec | src/DesignCompile/CompileExpression.cpp:3767-3815 (instance netlist param_assigns: clone_tree of Rhs, parent the param_assign, typespec the parameter's when the clone has none) | § loopCaParamReadBitLogic568, converts |
| B | reordered_pattern_param_override (partly) | a package struct-pattern value naming a same-package parameter is a clone of that parameter's definition Rhs constant (`3'h0` HEX size 3, its ref_typespec actual), span of the reference | CompileExpression.cpp:1341-1372 (getValue's component arm: clone_tree(param->Rhs()) at :1371) | § pkgPatParamRefCloneRhs568; the test does not convert (residue R-B below) |
| A | TypeParamPortBits, typeparam_port_bits_localparam | a struct-returning function whose body is a pattern, called as a parameter value, folds to a BIN constant of the struct width | UHDM templates/ExprEval.cpp:8700-8717 (evalFunc) and foldPatternToConstant :2702 | residue (= r11u553 R2) |
| D | iface_member_packed_elem_select | a range bound `pt.ICCM_BANK_INDEX_LO` (member select of a struct parameter) is a copy of the pattern member literal `9'h004` (logic_typespec, span of the pattern member 16:69) | getValue's member path, same clone family as B | residue |
| E | bits_type_param | `$bits(entry_t)` in the definition view is computed with the type parameter's default (3); only the elaborated param_assign Rhs carries the override (50, size 32) | not decoded | residue |
| F | BlackParrotComplex | `parameter int A3[0:2] = {1, 2, 3}; parameter A = A3[2];` (a concatenation): the elaborated Rhs folds to `1'b0` (bit select on the concatenation's value); golden also instantiates genblk1/BAD | not decoded | residue |
| G' | Rggen | constant at 14:19 is a 400-bit zero BIN (bit_typespec 9:5-9:22); ours a 1-bit BIN 0 | not decoded | residue |
| I | yosys_issue_6406_sv_casts | the elaborated continuous-assignment folds of size casts are signed INT without masking: `8'(3) - W'(5)` INT:-2 size 8, `8'(-1) + 8'd1` INT:256, `-W'(5)` INT:-5 (ours UINT 254, INT 0, UINT 251); also a union_typespec and logic_typespecs ours lists that golden does not | ExprEval reduceExpr subtraction / negation (not decoded further) | residue |

## Laws

| law | switch | Surelog v1.92 source | rule | abstains |
|---|---|---|---|---|
| § ovArrCatBinXExtend568 | R11U568_OVCATXEXT_OFF (R11U568_OFF drops the pass) | third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:5369-5383 | in the elaborated, overridden unpacked-array-of-packed-vector parameter whose override is a concatenation of sized `'b` literals (ParamEmit.cpp, the textual fold), a literal shorter than its size is extended with its leftmost digit when that digit is x / X / z / Z / ?, else with zeros; the digits keep the case they were written in (`4'bX1` -> `XXX1`) | every other override shape (the fold itself bails on a non-`'b` leaf) |
| § loopCaParamReadBitLogic568 | R11U568_LOOPBITLOGIC_OFF | src/DesignCompile/CompileExpression.cpp:3767-3815 | in the loop-generate continuous-assignment fold (ExprEmit, the c9 arm of § loopCaParamReadKeepsLiteral116, its residues R1u / R1v), a parameter declared `bit` / `logic` / `reg` (scalar or packed vector of the keyword, no typedef) is read as the elaborated param_assign Rhs constant's encoding through the same adjustCopiedParamConst64 / baseSpellingOk105 gates, with a ref onto the parameter's own typespec (bindOrParkParamTs) | a typedef or other keyword type (`byte`, g12), an `int` (§ 116 F1 owns it), an Rhs that is not a constant, an overridden child where ours keeps the ref_obj (g14), a top-level ternary golden folds to its taken arm (g01, g02, g04, g05: another mechanism) |
| § pkgPatParamRefCloneRhs568 | R11U568_PATREFCLONE_OFF | src/DesignCompile/CompileExpression.cpp:1341-1372 (clone_tree at :1371) | in a package's definition-view struct-pattern value, a same-package parameter reference whose definition Rhs is a constant becomes a copy of that constant (value, decompile, size, const type), span of the reference, parent the parameter's param_assign; its ref_typespec takes the source Rhs's state as the design ends (finish241: size and actual re-read after § unsizedBasedParamRhsSize106; no ref when the source has none) | an Rhs that is not a based literal (`int N = 3`: the mint already writes that integer and later passes settle its size per declared type; v11u236 e14 regressed to size 64 before this fence), `P = Q` (b13: golden takes the Value path), a positional pattern (b14) or a `default:` member where ours keeps a ref_obj (b17); the top view and import copies are other arms (residues) |

Code: src/ParamEmit.cpp (the override concatenation fold), src/ExprEmit.cpp
(loopCaBitLogicTyped568 beside baseSpellingOk105; the c9 loop-CA arm; the
paramInitPkg pattern arm), src/UhdmExporter.cpp (the drain at the head of
finish241). State: src/law/LawState.h section "pass 568" (patRefClones568).
Trace: `R11U568_TRACE=<dir>` writes one line per firing.

## Grid (tests/probe/r11u568repro/cases/{W,G,B}; residues cases/{B,G,R} here)

Driver: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh plus
build/uhdm-strictcmp). Pristine = the base binary.

W (override `T` of `logic [7:0] T [1:0]`, read by a loop CA; w01 is the
test itself and stays in its corpus):

| case | override | pristine | pass 568 |
|---|---|---|---|
| w02 | `{{4'bx, 4'bz1}, {4'b1, 4'bz}}` | NOT_EQUAL (`000x00z1...`) | STRICT_EQUAL |
| w03 | `{{4'b0, 4'b01}, {4'b1, 4'b10}}` (control) | STRICT_EQUAL | STRICT_EQUAL |
| w04 | `{{4'b?, 4'bx1}, {4'b1, 4'b?0}}` | NOT_EQUAL | STRICT_EQUAL |
| w05 | `{{4'bX, 4'bX1}, {4'bZ, 4'b1x}}` (case kept: `XXXXXXX1ZZZZ001x`) | NOT_EQUAL | STRICT_EQUAL |
| w06 | `{{4'bxx01, ...}}` full width (control) | STRICT_EQUAL | STRICT_EQUAL |
| w07 | `{{2'bx, 6'b1}, {2'b1, 6'bx}}` | NOT_EQUAL | STRICT_EQUAL |

G (`for (genvar i ...) assign o[i] = ...` reading a parameter):

| case | shape | pristine | pass 568 |
|---|---|---|---|
| g07 | `bit EnMask = 1'b0`, `m[i] & {4{EnMask}}` | NOT_EQUAL | STRICT_EQUAL |
| g08 | `logic [3:0] K = 4'hA`, `m[i] & K` | NOT_EQUAL | STRICT_EQUAL |
| g09 | `bit [3:0] K = 4'b0101`, `m[i] ^ K` | NOT_EQUAL | STRICT_EQUAL |
| g10 | `logic K = 1'b1`, replication | NOT_EQUAL | STRICT_EQUAL |
| g11 | `bit`, ternary inside a concatenation | NOT_EQUAL | STRICT_EQUAL |
| g13 | `localparam bit`, replication | NOT_EQUAL | STRICT_EQUAL |
| g03, g06, g15 | no loop / a bit-select / `int` (controls) | STRICT_EQUAL | STRICT_EQUAL |
| g01, g02, g04, g05 | top-level ternary on the parameter | NOT_EQUAL | NOT_EQUAL (closer: g01 90 -> 84, g02 136 -> 130 diff lines); golden folds the ternary to its taken arm |
| g12 | `byte K` | NOT_EQUAL | NOT_EQUAL (fenced out, unchanged) |
| g14 | overridden child | NOT_EQUAL | NOT_EQUAL (ours keeps a ref_obj, unchanged) |

B (`package pk; parameter P = <x>; ... parameter s_t V = '{a: 4'd1, c: P};`, read by a module):

| case | P | pristine | pass 568 |
|---|---|---|---|
| b01 | `3'h0` | NOT_EQUAL | PASS_CMP, STRICT_NOTEQUAL file (top view, pre-existing) |
| b03 | `3'h5` | NOT_EQUAL | PASS_CMP, STRICT_NOTEQUAL file (same) |
| b06 | `3'h0`, `default: '0` | NOT_EQUAL | PASS_CMP, STRICT_NOTEQUAL file (same) |
| b08 | `3'b101` | NOT_EQUAL | PASS_CMP, STRICT_NOTEQUAL file (same) |
| b11 | `3'sd2` | NOT_EQUAL | STRICT_EQUAL |
| b12 | `'h5` (unsized: no actual in golden) | NOT_EQUAL | STRICT_EQUAL |
| b04 | module-local (control) | STRICT_EQUAL | STRICT_EQUAL |
| b05, b10 | controls (`P = 5` style) | STRICT_NOTEQUAL | unchanged |
| b02, b09, b15, b16 | top-view encodings | NOT_EQUAL | NOT_EQUAL, closer (81 -> 73, 34 -> 21, 146 -> 130, 43 -> 35) |
| b07, b13, b14, b17 | other arms | NOT_EQUAL | unchanged |

The strict "file" residue of b01 / b03 / b06 / b08 is the TOP (elaborated)
package listing's copy of the pattern member: its ref_typespec's actual is a
location-less `int_typespec [2:0]` where golden binds the located
`int_typespec 2:3-2:21`. Pristine writes the same object (measured): it is
the top-view arm, not this law.

Switch-off identity: `R11U568_OFF=1` on the pass binary writes the same
.uhdm bytes as the pristine binary on all 46 grid cases (W, G, B, R and the
r11u553 P cases).

## Residues (first differing object after this pass)

- R-B reordered_pattern_param_override: the definition-view package listing's
  `cause: DBG_CAUSE_NONE` member (constant 18:17) — golden the clone `3'h0`
  HEX size 3 parent the param_assign 9:13 with ref_typespec onto
  int_typespec 9:3-9:34; ours `BIN:000` size 3, no decompile, no parent, no
  typespec, minted by emitExpr directly from emitParameters (the arm that
  expands a pattern carrying `default:`, not the arm this law covers).
  Reduced: cases/R/r01-r03 (r02: wildcard import, the same BIN:000 in the
  top package listing; r01 / r03: the override actual's tree).
- A TypeParamPortBits, typeparam_port_bits_localparam: elaborated
  param_assign Rhs 33:7 — golden `64'b...0101...0100000` BIN (ExprEval.cpp:8700-8717,
  foldPatternToConstant :2702), ours UINT:21474836512; second layer a
  hier_path vpiSize 1 (golden) versus 5. Cases r11u553repro/cases/P.
- D iface_member_packed_elem_select: constant 16:69 under range 60:40-60:78 —
  golden `9'h004` HEX size 9 with the member's logic_typespec, ours UINT 4
  size 64; further down, ref_obj `pt` spans and full names.
- E bits_type_param: definition-view param_assign Rhs 15:40 — golden UINT:3
  (default types), ours 50.
- F BlackParrotComplex, G' Rggen, I yosys_issue_6406_sv_casts: as in the
  cluster table.

## Movers (predicted)

A trace run (`R11U568_TRACE`) of the pass binary over the fence-filtered
corpus tests and probe cases that hold the shapes (a package with an
assignment pattern; a `bit` / `logic` / `reg` parameter beside a genvar; a
`'b` literal led by x / z / ?: 2095 rows) fired in 28. Each was then run on
the pristine and the pass binary:

- convert: uhdm2rtlil genscope_cond_fold_runtime_arm and param_array_wildcard
  (default and testflags); probe r10earl102repro/g4_neg102,
  r11u163repro/cases/oa/o01, r11u170verify/cases/oa/o04 and o05,
  r11v163repro/cases/oa/h01 and h05 (all six § ovArrCatBinXExtend568).
- fire without a verdict change: surelog FuncStructVal (open), ValueSize
  (equal); uhdm2rtlil StructParameterInitializedWithPatternAndReferenced
  (equal), pkg_param_cast_width, struct_array_param_pattern and
  reordered_pattern_param_override (open); probe r11u114repro f1 a06 / a15 /
  a22 / a24, r11u284repro lp8_gf_l1, r11u289repro m16_concat_param,
  v11u282repro vl02_ips_rhs_paramop, v11u236repro e14 (equal);
  r11u232repro ol12, v11u232repro lx00-lx04 (open).
