# r11u540 — three laws: dotted foreach loop variables, `$bits(<type parameter>)` cells, parameter rebinding through a formal

Implementer pass. Work began at fd1081876 and was rebased onto 1254ec2e8 (pass 536 landed); every number
below was measured there. Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.
No independent verifier has run. No full tests/sweep.sh run (the master gates at landing).

Clusters: the census heads of pass 539 (tools/probe/r11u539repro/table.md) whose tests no pass 528-539 README
names. Each row was re-read at the base (the 537 landing control's databases, both dumps and
`uhdm-strictcmp`). Almost every unnamed head is one or two tests with its own face. This pass takes the three
faces that have a decodable Surelog rule and cover more than one test:

| census head (pass 539) | tests at the base | face | law |
|---|---|---|---|
| `int_typespec / line / strict` (rank 8) | func_longint_lcg_eval, func_pow_64bit_eval (+ func_local_2d_unpacked_array, func_local_typedef_unpacked_array, named by passes 529 and 531 as residues) | the definition parameter `Seed` is re-typed with the module function's formal `int_typespec` although the call sits beside a net (`f(Seed) ^ d`) | § caParamRebindReducedOnly540 |
| `ref_typespec / ref_typespec / fullname / strict` (rank 5) | PositionalTypeParam, positional_type_param | `assign w = $bits(T)`: golden lists the definition's cell under every instance, ours a copy per instance (residue of pass 524) | § caBitsTypeParamShares540 |
| `ref_var / int_var / struct/order` | foreach_member_update_range, foreach_struct_member_array | `foreach (o.f[i])` over a member `e_t [7:0] f` (e_t a struct): golden keeps the loop variable a `ref_var` over an `unsupported_typespec` named `i`, ours an `int_var` | § dotForeachMemberTsVar540 |

Not taken: ranks 2 and 3 (constant decompile/size). Their 18 unnamed tests are 15 different faces, which
passes 516 and 522 had already recorded as residues. Rank 9 (`logic_net under module_inst`, 2 tests) is two
different faces. ArrayExprFuncArg (rank 8) is a different face: golden points the localparam at the function
RETURN typespec.

## The laws (`R11U540_OFF=1` drops the pass)

| law | switch | site | rule (Surelog / UHDM source) | abstains |
|---|---|---|---|---|
| § caParamRebindReducedOnly540 | R11U540_PARAMREBIND_OFF | src/ExprEmit.cpp, the definition-view parameter rebind (`defParamTsRef` / `defParamTsRebound`) | The rebind is ExprEval::evalFunc's argument binding (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8462-8520). It runs only when UhdmWriter::writeCont_assign's reduceExpr evaluates the call. If an operator in the call's path has a port, net, variable or part-select operand, reduceExpr's constantOperands pre-check (ExprEval.cpp:4341-4364) refuses the whole operation first, and the definition parameter keeps its declared typespec. The path test is § caOpConstArgBare516's elaborated-view test. | `f(P)` as the whole right side, `f(P) + 1`, `f(P) ^ 8'd3` (rebind kept) |
| § caBitsTypeParamShares540 | R11U540_BITSTPSHARE_OFF | src/ModuleEmit.cpp, emitContAssigns (`shareCell301`) | writeCont_assign (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2251-2280) clones a cell whose right side is not an operation only when reduceExpr returns a constant. A `$bits` of a type parameter's name never folds (§ bitsTypeParamArgNeverFolds53, CompileExpression.cpp compileBits), so every instance lists the definition's cell. | `$bits(d)` of a port (folds), `$bits(t_t)` of a typedef, an operation over the query (`$bits(T) + 1`, `$clog2($bits(T))`), a delayed assignment |
| § dotForeachMemberTsVar540 | R11U540_DOTFEVAR_OFF | src/StmtEmit.cpp, the foreach loop-variable kind (before the element drill) | A dotted loop list goes to decodeHierPath as written (UhdmWriter::swapForSpecifiedVar, UhdmWriter.cpp:2515-2537), which returns the MEMBER's typespec. The loop variable is getSimpleVarFromTypespec of that typespec (CompileType.cpp:79-248). A packed array over a struct, union or enum typedef is a packed_array_typespec, which that switch does not map, so the paFOREACH placeholder stays: a `ref_var` over an `unsupported_typespec` named for the variable, at its token. An unpacked array member is an array_typespec with no index, so the variable is an `array_var` over a fresh unnamed array_typespec (CompileType.cpp:220-234). | `logic [3:0][1:0]` and a vector-typedef element `v_t [3:0]` (logic_typespec, logic_var kept), a member that is not an array |

## Golden grid (pristine 1254ec2e8 -> this pass; grid.sh = Surelog + uhdm-cmp + uhdm-strictcmp)

Gate cases: tests/probe/r11u540repro/cases. Residues: tools/probe/r11u540repro/cases.

| grid | case | shape | pristine | this pass |
|---|---|---|---|---|
| FE | a01_port_struct_elem_arr | `foreach (o.f[i])`, output port, `e_t [3:0] f` | CMP_FAIL | STRICT_EQUAL |
| FE | a02_port_logic_2d | `logic [3:0][1:0] f` | STRICT col | STRICT col (residue) |
| FE | a03_port_vec_typedef_arr | `v_t [3:0] f`, v_t a vector | STRICT col | STRICT col (residue) |
| FE | a04_var_struct_elem_arr | module variable base | CMP_FAIL | STRICT_EQUAL |
| FE | a05_enum_elem_arr | enum element | CMP_FAIL | STRICT_EQUAL |
| FE | a06_nested_member | `o.x.f[i]` | CMP_FAIL | STRICT_EQUAL |
| FE | a07_struct_elem_single | `logic [3:0] g` member | STRICT col | STRICT col (residue) |
| FE | a08_module_typedef | module-local typedefs | CMP_FAIL | STRICT_EQUAL |
| FE | a09_int_body_read | the index read in the body (`d[i]`) | CMP_FAIL | STRICT_EQUAL |
| FE | a10_unpacked_struct_member | unpacked struct, `e_t f [4]` | CMP_FAIL | STRICT fullname |
| FT | c01_xor_net_after | `f(Seed) ^ d`, function after | STRICT line | STRICT_EQUAL |
| FT | c02_whole_rhs | `f(Seed)` (control) | STRICT_EQUAL | STRICT_EQUAL |
| FT | c03_before | function before the assignment | STRICT line | STRICT_EQUAL |
| FT | c04_logic_formal | `logic [31:0]` formal | CMP_FAIL | STRICT_EQUAL |
| FT | c05_plus_const | `f(Seed) + 1` (control) | STRICT_EQUAL | STRICT_EQUAL |
| FT | c06_and_net | `f(Seed) & d` | STRICT line | STRICT_EQUAL |
| FT | c07_localparam | body localparam | STRICT line | STRICT_EQUAL |
| FT | c08_int_formal | `int` formal | STRICT line | STRICT_EQUAL |
| FT | c09_longint_locals | longint locals (the corpus shape) | STRICT line | STRICT_EQUAL |
| FT | c10_net_first | `d ^ f(Seed)` | STRICT line | STRICT_EQUAL |
| TB | b01_positional | `#(logic [31:0])` | STRICT fullname | STRICT_EQUAL |
| TB | b02_named | `#(.T(logic [31:0]))` | STRICT fullname | STRICT_EQUAL |
| TB | b03_default | default T | STRICT fullname | STRICT_EQUAL |
| TB | b04_plus_one | `$bits(T) + 1` | CMP_FAIL | CMP_FAIL (residue) |
| TB | b05_bits_of_port | `$bits(d)` | STRICT file | STRICT file (residue) |
| TB | b06_two_inst | two instances | STRICT fullname | STRICT_EQUAL |
| TB | b07_typedef_actual | `#(h_t)` | CMP_FAIL | CMP_FAIL (moved toward golden: dump diff 63 -> 35 lines (b07), 79 -> 51 (b12); next face: the top module) |
| TB | b08_int_lhs | `output int n` | STRICT fullname | STRICT_EQUAL |
| TB | b09_clog2_bits | `$clog2($bits(T))` | STRICT type | STRICT type (residue) |
| TB | b10_localparam_type | `localparam type T` | STRICT fullname | STRICT_EQUAL |
| TB | b11_bits_typedef | `$bits(t_t)`, a typedef | CMP_FAIL | CMP_FAIL (residue) |
| TB | b12_enum_actual | `#(.T(e_t))` | CMP_FAIL | CMP_FAIL (moved toward golden: dump diff 63 -> 35 lines (b07), 79 -> 51 (b12); next face: the top module) |

Moved cases, run through scripts/check_probe.py `--filter r11u540repro/` from this worktree: EQUAL 22, STRICT_NOTEQUAL 1
(a10), of 23.

Switches (same `-o` path, md5): with `R11U540_OFF=1` the binary is byte-identical to pristine 1254ec2e8 on all
32 grid cases. Each switch alone restores pristine bytes on exactly its own cases: DOTFEVAR on the FE cases,
PARAMREBIND on c01, c03, c04 and c06-c10, BITSTPSHARE on the TB gate cases plus b07 and b12. It moves nothing
else, and c02, c05 and the other residues are byte-identical to pristine.

## Movers

Predicted by name before measuring (fence-filtered source scans of both corpora): foreach_member_update_range,
foreach_struct_member_array (dotted foreach over a member array); PositionalTypeParam, positional_type_param,
struct_member_typeparam_array (`assign x = $bits(<type parameter>)`); func_longint_lcg_eval, func_pow_64bit_eval,
func_local_2d_unpacked_array, func_local_typedef_unpacked_array, iface_arr_struct_field_partsel (a module call
on a parameter beside an operator).

Measured on this pass's binary against the 1254ec2e8 control rows (`--filter`, both modes):

| stage | rows | regressions | conversions | changes |
|---|---|---|---|---|
| surelog (8 named + 40 random CMP_EQUAL) | 96 | 0 | 2: PositionalTypeParam d/t STRICT_NOTEQUAL -> CMP_EQUAL (strict equal) | 0 |
| uhdm2rtlil (43 named incl. all 29 ibex_* + 60 random CMP_EQUAL) | 206 | 0 | 14: foreach_member_update_range, foreach_struct_member_array (CMP_NOTEQUAL -> CMP_EQUAL), func_local_2d_unpacked_array, func_local_typedef_unpacked_array, func_longint_lcg_eval, func_pow_64bit_eval, positional_type_param (STRICT_NOTEQUAL -> CMP_EQUAL), d/t each, all strict equal | 0 |
| probe (300 random + every case under r11u276, v11u276, r11u301, r11u428, r11u443, v11u443, r11u516, r11u524, r11u108 grid/f4, v11u111 brk/f6) | 838 | 0 | 0 | 0 |
| sv-tests (40 random EQUAL) | 40 | 0 | 0 | 0 |
| downstream (the 103 uhdm2rtlil rows above) | 103 | 0 verdict moves | IDENTICAL 95, EQUIVALENT 7, DIVERGENT 1 (struct_member_typeparam_array, DIVERGENT in the control too) | the seven converted tests IDENTICAL before and after |

struct_member_typeparam_array stays CMP_NOTEQUAL (first divergence unchanged, a struct_typespec span). Its
`assign width_o = $bits(bundle_t)` cell is now shared as in golden: the dump diff drops from 400 to 371 lines.

## Residues (first differing object, golden first)

| case | object |
|---|---|
| FE a02, a03, a07 | the loop variable's typespec is the MEMBER's own typespec object (golden `logic_typespec 2:27-2:43`, the member's type), ours a fresh one at the member name (2:44) |
| FE a10 | the unpacked struct member's array_typespec Elem ref_typespec full name (golden empty, ours `<in>s_t.f`), and its range parent |
| TB b04 | the elaborated `$bits(T) + 1` operation (operation leg of writeCont_assign) |
| TB b05 | `$bits(d)`'s elaborated fold constant is unlocated in golden, located in ours |
| TB b07, b12 | the top module listing (typedef / enum override actual), before the instance cell |
| TB b09 | `$clog2($bits(T))`: a strict `type` difference in the elaborated call |
| TB b11 | `$bits(t_t)` of a module typedef: golden folds the elaborated cell to `UINT:5` (size 8), ours keeps the call |
