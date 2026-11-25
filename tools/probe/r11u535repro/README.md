# r11u535 — type-parameter casts, formals and returns; implicitly signed parameters

Verdict: five laws. Downstream iface_method_call_type_param_inst and
lrm_parameter_signed EQUIVALENT -> IDENTICAL; their uhdm2rtlil rows (both
modes) CMP_NOTEQUAL -> CMP_EQUAL strict-equal. Nothing moved away. No
independent verifier has run on this pass yet.

Direction everywhere: golden = Surelog (LHS, `-`), ours = slang-uhdm (RHS, `+`).

## Laws

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § castTypeParamRefName535 | R11U535_CASTTPNAME_OFF | src/ExprEmit.cpp (explicit-cast ref_typespec) | CompileExpression.cpp:3432-3447, isTypeParameterName CompileType.cpp:728 | `T'(x)` with T a type parameter: the cast operation's ref_typespec is named `T`, full name `<scope>.T` (`::` under a class scope). The plugin reads the name to size the cast for each instance. A typedef cast, a size cast and a scoped name abstain. A cast inside a generate block also abstains: golden leaves that ref bare (case c07). |
| § tpRetBindsDefault535 | R11U535_TPRETDFLT_OFF | src/TaskFuncEmit.cpp (return variable) | CompileType.cpp:2108-2133 | A function return type written as a bare module or interface type-parameter name binds the parameter's own default typespec object (typeParamDefaultTs), not a new one. The new one we minted had no range, so the plugin read a 1-bit result. The return variable keeps the span of the type token, and the shared object is not re-stamped. Class type parameters and functions in a generate block abstain. |
| § tpPackedFormalWrap535 | R11U535_TPFORMALWRAP_OFF | src/TaskFuncEmit.cpp (io_decl typespec) | CompileType.cpp:2108-2183 (the § tpDimVecWraps510 producer) | A formal written `T [N-1:0] d` gets a logic_typespec at the T token only. Its Elem is a ref to T's default object and its Ranges are the written dims, unreduced. This reuses tpDimVecWrap510 with `into`. We had written a bare, range-less logic_typespec, so the plugin read a 1-bit `data` formal. |
| § signedImplicitRhsIntTs535 | R11U535_SGNIMPLTS_OFF | src/ParamEmit.cpp (param_assign binding tail) | CompileType.cpp:1513-1534 | `parameter signed K = <computed>` (and `unsigned`, no range): Surelog types the parameter with a signed int_typespec. The elaborated default constant therefore has size 32 and its own ref_typespec to that int_typespec. A UINT value is masked to 32 bits. Ranged `signed [7:0]`, explicit types and untyped parameters abstain. |
| § signedImplicitOvIntTs535 | R11U535_SGNIMPLOV_OFF | src/ParamEmit.cpp (clsParam8) | CompileType.cpp:1513-1534 with adjustSize | For such a parameter, override actuals (and hops through it) are adjusted at Int, width 32. So `.K(-7)` is INT:-7 size 32 (we wrote UINT:0 ct 9) and `.K(7)` is UINT:7 size 32 (we wrote 64). |

`R11U535_OFF=1` reproduces the 797f3109f binary's dumps on all 30 moved
cases. No per-pass state was added.

## Grid (cases/, run_grid.sh; verdicts: dump, uhdm-cmp, strict, yosys flow)

The pristine binary is 797f3109f; the new binary is this patch.

| case | pristine | this pass | home |
|---|---|---|---|
| sgn g01 g03 g07 g11 (negative / computed default, signed / unsigned) | DD9 CMP! S! YS_DIFF | DM CMP= S= YS_IDENT | tests/probe |
| sgn g05 localparam signed | DD9 CMP! S! YS_IDENT | DM CMP= S= | tests/probe |
| sgn g06 g12 g16 g20 (overrides, hop) | DD2-13 CMP! S! | DM CMP= S= YS_IDENT | tests/probe |
| sgn g09 g14 | DD22 / DD13 CMP! YS_DIFF | DD4 CMP= S= YS_IDENT | tests/probe |
| sgn g02 g04 g08 g10 g13 g18 g19 (controls) | DM | DM | tests/probe |
| sgn g15 package `parameter signed K = -2` | DD13 CMP! YS_IDENT | DD4 CMP! | residue: the package int_typespec has no vpiInstance |
| sgn g17 `signed K = 4'b1010` | DD40 CMP! YS_DIFF | DD38 CMP! YS_IDENT | residue: ours puts a literal-width [3:0] range on the int_typespec, golden has no range |
| tpc c01 c05 (cast in an interface / module function) | DD8-10 CMP! YS_DIFF | DM / DD2 CMP= S= YS_IDENT | tests/probe |
| tpc c02 c03 c08 c09 | CMP! S! | CMP= S= | tests/probe |
| tpc c04 typedef cast, c07 generate-block cast (controls) | CMP= S= | CMP= S= | tests/probe |
| tpc c06 interface cont_assign | DD51 CMP! | DD46 CMP! | residue: golden lists the elaborated interface instance's cont_assign, ours none |
| tpc c10 class cast | DD11 CMP! YS_DIFF | DD6 CMP= S! YS_DIFF | residue: cast actual is an integer_typespec at T where golden has the default logic object |
| tpc c11 cast in a generate-block function | DD7 CMP! YS_DIFF | same | residue: cast actual is the default object in golden, a fresh one in ours |
| tpf f01 f02 f05 (formal `T [N-1:0] d`) | DD51-53 CMP! YS_DIFF | DD8 CMP= S= YS_IDENT | tests/probe |
| tpf f06 module local `T [1:0] v` (control) | CMP= S= | CMP= S= | tests/probe |
| tpf f03 f04 (formal `T d`, no dims) | CMP= S! YS_DIFF | CMP= S! YS_DIFF | residue: Surelog relocates T's shared default object to the last plain formal's T token (strict line/col only) |
| uar u01-u05 (unpacked-array parameter referencing `p::A`) | DD118-905 CMP! YS_DIFF | unchanged | residue, the ibex object, no law: see below |

## Measurements (b3 = this patch on 797f3109f; control /tmp/int534)

| set | result |
|---|---|
| downstream, 35 target rows | 2 EQUIVALENT -> IDENTICAL (iface_method_call_type_param_inst, lrm_parameter_signed), 33 unchanged (DIVERGENT 11, EQUIVALENT 19, STATUS_DIFF 3) |
| downstream, 60 random IDENTICAL rows | 60 IDENTICAL |
| uhdm2rtlil, target rows x 2 modes (70) | 4 CMP_NOTEQUAL -> CMP_EQUAL strict-equal (the two rows above, default + testflags), 66 unchanged |
| probe, 300 random cases | 300 unchanged (EQUAL 274, STRICT_NOTEQUAL 18, NOT_EQUAL 8) |
| sv-tests, 40 random rows | 40 unchanged |
| the 30 moved cases (scripts/check_probe.py) | EQUAL 30, strict-equal 30 |

Predicted movers: iface_method_call_type_param_inst (cast name, return,
formal) and lrm_parameter_signed (default K). Both moved, and nothing else in
the samples did. The full gate was not run by this pass.

## Rows re-checked and left open (first object the plugin reads differently)

- ibex_core, ibex_lockstep, ibex_top, ibex_top_tracing (E2 remainder):
  `parameter logic [33:0] PMPRstAddr[16] = ibex_pkg::PmpAddrRst` (and
  `PMPRstCfg`). Golden's param_assign Rhs is the package's pattern operation
  (vpiOpType 75, 16 constants `34'h0`). That is the package complex value
  that CompileExpression.cpp:1067-1100 returns for a `pkg::name` read. It
  appears in ibex_core's definition (no typespec), its elaborated view, and
  the overridden child cs_registers_i (array_typespec ref). Ours is
  `ref_obj ibex_pkg::PmpAddrRst`, so the plugin drops PMPRstCfg and
  PMPRstAddr from the child's paramod name. Grid uar u01-u05 reproduces
  this. A twin of § pkgPatParamSubst523 for an unpacked-array parameter's
  default or override is the next law.
- K6 typedef-over-type-parameter rows (typaram_typedef_2d, typaram_pav_dims):
  the stripped reachable dumps are equal, so the difference is in object
  sharing (the elaborated `e` and the definition entry_t). Not decoded.
- Interface-port typedef rows (func_zero_arg_reads_signal,
  iface_port_typedef_func_local_member, iface_array_port_elem_member_elem_read):
  golden shares the interface's struct_typespec with `typedef t.hdr_t hdr_t`
  (CompileType.cpp:812-868 compileDatastructureTypespec), and its vpiInstance
  is the last re-typedefing module. Golden also lists a module logic_net for
  a function-local variable of that type (the plugin's `wire \h`). Not
  landed.
