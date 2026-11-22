# r11u506 — § paramSizeCastLogicTs506, § dottedSizeCastLogicTs506, § paramSizeCastNoParamTs506, § paramSizeCastMasks506, § pkgSizeCastRefBindsRhs506: the v1.88 size cast by a value parameter is a logic_typespec [W-1:0]

Base a5c4abd49 (v1.88 matrix, passes 494 to 504 landed). Census control /tmp/int504; later control /tmp/int505.
No independent verifier has run. Measured on the law binary against the same binary with `R11U506_OFF=1`
(byte-identical to the base binary /tmp/pris_a5c4abd49.bin on every grid case still in tools/probe, 8 of 8).

## Census (control /tmp/int504, uhdm-cmp first divergence, LHS = golden)

tools/probe/r11u506repro/census506.py (census501.py pointed at /tmp/int504; writes the cmp logs of this head to $LOGD) (2652 rows: probe NOT_EQUAL 1512, uhdm2rtlil 632, sv-tests 419, Surelog
rows of results/golden_surelog.csv minus the fenced names 89). Head `logic_typespec` / `vpiRange` golden-only:
**127 rows** (probe 93, Surelog 8, uhdm2rtlil 26). Every one of them is the typespec of a CAST (no variable,
port, parameter, function return, struct member or $bits argument among them). By the RHS object:

| ours (RHS) | rows | shape |
|---|---|---|
| int_typespec (P) | 83 | `P'(x)`, P a bare value parameter |
| struct_typespec | 43 | `Cfg.M'(x)`, M a member of a struct-valued parameter (§ hierSizeCastBaseStructTs151, v1.87) |
| integer_typespec | 1 | v11u415repro/cases/VB/vb05 |

Rows: Surelog Earlgrey_0_1, Kmac, Rggen, StructParamFieldRange (default and testflags); uhdm2rtlil
StreamOperatorBitReverseFunction, comb_case_whole_unpacked_array_write, cva6_struct_param_field,
dyn_write_1bit_unpacked_array, isacode_fold, latch_fifo_dynfield, latch_packed_dyn_write,
lrm_param_override_positional, pkg_param_cast_width, prim_lfsr_perm, rp32_r5p_mouse,
rp32_r5p_mouse_soc_simple_top, var_port_packed_dim (both modes); probe: 93 cases (list in tools/probe/r11u506repro/cl_probe.txt,
cl_probe.txt; example r10earl106repro/h1_head106).

## The rule (Surelog v1.88, commits 646dcd691d, 818c5a8cfa/699dd27ffd)

- third_party/Surelog/src/DesignCompile/CompileExpression.cpp:3254-3326: in the paCast arm, a casting type that is
  a bare ps_type_identifier naming a NON-TYPE parameter found in `component->getParameterMap()` (:3276) is a size
  cast: a logic_typespec at the name (`populateCoreMembers(Simple_type, Simple_type, lts)`) with one loc-less range
  `[P - 1 : 0]`: Left_expr an operation vpiSubOp over compileExpression(name, Reduce::No) (a ref_obj at the name)
  and constant UINT:1 (size 64, vpiUIntConst); Right_expr constant UINT:0. compileTypespec() of the parameter is
  not called, so the parameter's own typespec is never minted or stamped by the cast.
- The map holds the component's own parameters and every package parameter a header, body or file-scope import
  copied in (third_party/Surelog/src/DesignCompile/CompileHelper.cpp:197-213, `clone->setImportedPackage`). A
  generate scope is its own component (no parameters): the old path, unsupported_typespec. A subroutine-local or
  $unit parameter, a `pkg::P` and a `(P)` spelling are not this path.
- CompileExpression.cpp:3347-3421: `Cfg.M'(x)` (StringConst + Constant_select) is the same size cast whenever the
  base is a value parameter, or (generate scope) compileTypespec answered null / struct / union / unsupported:
  the typespec spans base to member select (`populateCoreMembers(Simple_type, sel, lts)`), its width operand the
  hier_path compileExpression builds (hier_path at the base token, both ref_objs at the member token).
- Inside a package the unreduced name binds: the ref_obj's vpiActual is the package param_assign's Rhs constant
  of that listing (golden b10, b31).
- The netlist fold now applies the width: `W'(16'h1ff)` W=8 into logic [15:0] is UINT:255 (v1.87 kept 511,
  § sizeCastNamedWidthNoCast158v), `W'(V)` masks unsigned (UINT:3), the dotted form too (d09).

## The laws

| law | switch | site | what |
|---|---|---|---|
| § paramSizeCastLogicTs506 | R11U506_PARAMCASTTS_OFF | src/ExprEmit.cpp `sizeCastBareParam506`, the bind arm of the cast case and the unbound arm before the catch-all | mint the logic_typespec [P-1:0]; def ref_obj without full name, elab ref_obj `prefix.P` |
| § dottedSizeCastLogicTs506 | R11U506_DOTCASTTS_OFF | src/ExprEmit.cpp `sizeCastDottedParam506`; src/TypeEmit.cpp def-view generate CastExpression arm | the dotted twin, any scope |
| § paramSizeCastNoParamTs506 | R11U506_CASTNOPTS_OFF | src/ParamEmit.cpp `findParamSizeCastParen405` | a bare cast no longer mints the computed-init parameter's int_typespec (only `(P)'(x)` does) |
| § paramSizeCastMasks506 | R11U506_CASTMASK_OFF | src/ExprEmit.cpp tryFoldConst, § sizeCastCaLitMask158 | the folded cont-assign value is masked to W (bare and dotted widths) |
| § pkgSizeCastRefBindsRhs506 | R11U506_PKGREFRHS_OFF | src/ExprEmit.cpp `pkgSizeCastRefBind506`, drained in src/UhdmExporter.cpp at design end; state in src/law/LawState.h pass 506 | package-scope width ref bound to its param_assign Rhs |

`R11U506_OFF` drops the pass. Abstains: generate scopes (bare), subroutine-local params, $unit params, class
bodies reaching a package parameter, `pkg::P`, `(P)`, genvars, type parameters.

## Grid (cases/B, cases/D; pristine /tmp/pris_a5c4abd49.bin vs law binary, uhdm-cmp + uhdm-strictcmp)

| case | pristine | law | note |
|---|---|---|---|
| B b01-b06, b08, b09, b12, b14, b15, b16, b17, b21, b23, b24, b26, b27, b29, b30, b33, b34, b36 | NOT_EQUAL | EQUAL | |
| B b10, b31 (package function) | NOT_EQUAL | EQUAL | § pkgSizeCastRefBindsRhs506 |
| B b07 `p::W'`, b11 gen-if, b19 gen-for, b35 `p::W'` fold | EQUAL | EQUAL | abstention controls |
| D d02, d03, d05, d07, d08, d09 | NOT_EQUAL | EQUAL | |
| D d01, d04 (cont assign) | NOT_EQUAL | STRICT_NOTEQUAL | residue R1 |
| B b13 `(W)'`, b28 `(W)'` computed | NOT_EQUAL | NOT_EQUAL | residue R2 (out of the law) |
| B b18 function-local localparam | NOT_EQUAL | NOT_EQUAL | residue R3 (abstains) |
| B b20 package parameter initializer | NOT_EQUAL | EQUAL | § pkgSizeCastRefBindsRhs506 |
| B b22 interface | NOT_EQUAL | NOT_EQUAL | residue R5 (pre-existing head) |
| B b25 class static call | NOT_EQUAL | NOT_EQUAL | residue R6 (pass 501's call head) |
| B b32 `W'(-1)` | NOT_EQUAL | NOT_EQUAL | residue R7 |
| D d06 struct override | NOT_EQUAL | NOT_EQUAL | residue R8 |

Moved to tests/probe/r11u506repro/cases (38, LAW files): every EQUAL or STRICT_NOTEQUAL cell above. check_probe on the 38 moved cases
(with their added comment line): law EQUAL 36, STRICT_NOTEQUAL 2 (d01, d04, fullname); `R11U506_OFF=1` EQUAL 4,
NOT_EQUAL 34.

## Residues (first differing object, LHS golden)

- R1 d01, d04: uhdm-strictcmp `fullname` on the ELABORATED cont_assign copy's hier_path `Cfg.XLEN` (golden none,
  ours the chain `work@dut.Cfg.XLEN` the canonical mode computes; raw `--canon-fullname 0` reads STRICT_EQUAL).
  The always_comb copy (d05) is equal. Not decoded.
- R2 b13, b28: golden int_typespec (W) at the cast with vpiExpr (the paren spelling, compileTypespec path), ours
  integer_typespec. A different v1.88 face.
- R3 b18: the function-local localparam is listed on the function, golden on a begin; separate head.
- R5 b22: the elaborated interface's cont_assign missing (pristine has the same face).
- R6 b25: `C#()::f(a)` func_call vs ref_obj (class static call head).
- R7 b32: golden keeps `W'(-1)` UNFOLDED in the elaborated cont_assign (operation 67 over operation 1), ours a
  constant. Not decoded (ExprEval's logic_typespec cast fold of a negative operand).
- R8 d06: the struct-pattern override param_assign Rhs (golden operation 75, ours a folded constant).

## Movers (law binary vs `R11U506_OFF=1`; no row moved away)

| set | rows | moved | detail |
|---|---|---|---|
| probe cluster (cl_probe.txt) | 93 | 42 | NOT_EQUAL -> EQUAL 38, -> STRICT_NOTEQUAL 4; 51 stay NOT_EQUAL |
| probe boundary (boundary.txt, random) | 300 | 2 | NOT_EQUAL -> EQUAL 2 (EQUAL 264 -> 266, STRICT_NOTEQUAL 23, NOT_EQUAL 13 -> 11) |
| probe cases with a `name'(` cast outside both sets (castnames.txt) | 817 | 43 | NOT_EQUAL -> EQUAL 41, -> STRICT_NOTEQUAL 2 |
| Surelog Earlgrey_0_1, Kmac, Rggen, StructParamFieldRange (both modes) | 8 | 2 | Kmac d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| uhdm2rtlil cluster rows (both modes) | 26 | 18 | CMP_NOTEQUAL -> CMP_EQUAL, strict equal: StreamOperatorBitReverseFunction, dyn_write_1bit_unpacked_array, isacode_fold, latch_fifo_dynfield, latch_packed_dyn_write, lrm_param_override_positional, rp32_r5p_mouse, rp32_r5p_mouse_soc_simple_top, var_port_packed_dim |
| sv-tests random (sv30.txt, fenced names excluded) | 30 | 0 | identical verdicts |

Predicted: the cluster rows convert or change head, no EQUAL row moves. Observed: as predicted; the 2 boundary and
43 extra probe movers are not-equal cases with the same cast shape below their census head.

Heads after the law (uhdm-cmp, LHS golden):
- Earlgrey_0_1 d/t: `ref_typespec (prim_cipher_pkg::sbox4_32bit)` RHS-only, the vpiTypespec ours hangs on the
  `for (int k = 0; ...)` init constant `0` in package function sbox4_32bit (prim_cipher_pkg.sv:330:18, int_typespec
  330:10); golden has none. Not this pass's shape.
- Rggen default `begin` vpiOpType, testflags `operation` vpiParent (18:20); StructParamFieldRange d/t and
  cva6_struct_param_field d/t `constant` UINT golden-only (golden folds `Cfg.XLEN'(lit)` in a parameter
  initializer to a constant, ours keeps the cast operation); comb_case_whole_unpacked_array_write `operation`
  vpiOpType (4:28); pkg_param_cast_width `operation` vpiSize (63:20); prim_lfsr_perm `func_call (lrotcol)`.
- the 51 cluster probe cases still NOT_EQUAL: constant UINT / vpiDecompile 36 (the same dotted-cast fold in
  parameter initializers: r11u109repro f1, r11u301repro SC, v11u301repro VC, ...), operation 8, ref_typespec 3,
  func_call 1, logic_typespec vpiRange 3 (r11u415repro BC/bc05 and v11u415repro VB/vb05 integer_typespec,
  v11u411repro VG/vg05 int_typespec (L)): not decoded.

Next layer: the v1.88 fold of a size cast by a struct-parameter member (and by a bare parameter) inside a
parameter initializer, about 36 probe cases plus StructParamFieldRange and cva6_struct_param_field.
