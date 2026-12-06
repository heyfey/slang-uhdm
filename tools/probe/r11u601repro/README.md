# Pass 601 (r11u601repro): the size golden gives a constant from the place it is written for

Implementer pass. No independent verifier has run yet (a verify-pass follows).
Direction everywhere: LHS, `-`, G = golden (Surelog v1.94); RHS, `+`, N = ours.

## Head and targets

Census head `constant |vpiSize`, golden-only. First target: Rggen (both
modes) and sv-tests `generated/rggen/rggen.sv`, which stop at the `'0` of
`list = '0;` (rggen-sv-rtl/rggen_or_reducer.sv:14:19), a block local
`bit [N-1:0][15:0] list` of an automatic function that a localparam
initializer (`SUB_N_LIST = get_sub_n_list(N)`) calls; golden 400 / 464
bits (N x 16 of the first instance), ours `0` / 1.

Cut down (cases/PR/p05_lp_ovparam): the module is instantiated with
`#(.N(K))` (rggen_mux passes `.N(ENTRIES)`): the override is not a
literal, § evalFuncUnsizedFill516's literal-form scan marks the range
unsized and writes width 1. With `.N(3)` (p01) ours was already right.

## What golden writes (the rule)

The unsized fill (`'0` / `'1`) a run of the constant-function evaluator
assigns to a whole variable is rewritten in place at
`ExprEval::size(lhsexp, ..., inst, ...)` (UHDM templates/ExprEval.cpp:
7991-8016). The size is read in the `inst` the run was given:

- a run a continuous assignment starts reads the definition's
  placeholder: a module parameter sizes only when written as a plain
  decimal literal (§ evalFuncUnsizedFill516, still true on v1.94: u12,
  v11u516 A a09 a10 a27 a29 a33 all width 1 on golden);
- a run a PARAMETER INITIALIZER starts (Surelog EvalFunc.cpp, the
  reduction of a parameter per instance, § paramActInstVal521) reads the
  elaborated instance: every parameter has its value, the variable's full
  width stands whatever form the range's parameters are written in
  (§ paramRunFillFullWidth601);
- a PACKAGE parameter holds the value Surelog folded at the package's
  elaboration, so an expression-valued package parameter sizes even in a
  continuous assignment's run; a based / sized literal is not folded and
  keeps width 1 as in a module (§ pkgParamFillFolds601).

Second rule of the head (probe case v11u420 VT vt05): a positional
pattern that initializes an unpacked struct variable sizes every unsized
literal element at Bits(struct) (UHDM ExprEval::size, a `real` 64 since
v1.94: `struct { real r; int b; } s = '{1.5, 2}` gives the `2` 96 bits;
v1.92 gave 64 and ours wrote 64 for every element, equal by coincidence)
(§ structPosInitElemBits601).

## Laws

| law | switch | site | rule |
|---|---|---|---|
| § paramRunFillFullWidth601 | R11U601_PARAMRUNFILL_OFF | src/TaskFuncEmit.cpp (emu.stamp records the keys a parameter run stamped; `fill` sizes them at that run's variable's width) | a fill a parameter initializer's run stamps takes the variable's width in that instance, no literal-form scan |
| § pkgParamFillFolds601 | R11U601_PKGPARAMFILL_OFF | src/EmitHelpers.h `pkgParamFold601`, read by both scans of § evalFuncUnsizedFill516 (TaskFuncEmit.cpp `fill`, ExprEmit.cpp the cont-assign arm) | a package parameter written as an expression does not make the range unsized |
| § structPosInitElemBits601 | R11U601_STRUCTPOSELEM_OFF | src/ModuleEmit.cpp, after the struct_var's vpiExpr of § unpackedStructVarPosInit420 | the unsized literal elements of a positional pattern take Bits(struct) |

`R11U601_OFF=1` drops the pass.

Older laws taken over (not edited): § evalFuncUnsizedFill516's
literal-form scan (and its verifier fix R11V516_BASEDLIT_OFF) in the cells
of a parameter run and of a package parameter written as an expression
(pairs below); § unpackedStructVarPosInit420's operands (they kept the
literal's own 64).

## Clauses (also in CLAUSES)

| law | kind | clause | pair / residue (diff) |
|---|---|---|---|
| § paramRunFillFullWidth601 | B | a parameter initializer's run stamped the literal (TaskFuncEmit arm); a parameter initializer of the function's own scope calls it (cont-assign arm) | PR/m03_ca_plus_unused_lp (12) / CA/q09_ca_defexpr_lp (1): one added `localparam ... P = f(N);` |
| § paramRunFillFullWidth601 | B | the first parameter run's instance gives the width | PR/p02 (12) / PR/p03 (20): the two instance lines swapped |
| § paramRunFillFullWidth601 | A | a generate block's localparam | PR/g01_lp_genblk (golden 12, ours -1) |
| § pkgParamFillFolds601 | B | the range's parameter is a package's | PK/k07_mod_pkgimport (12) / PK/k14_mod_pkgimport_shadowed (1): one added local `W = 2 * 6` |
| § pkgParamFillFolds601 | B | the value is not itself a based or sized literal | PK/k08_pkg_ca_lit (12) / PK/k05_pkg_ca_based (1): `12` / `32'd12` |
| § structPosInitElemBits601 | B | positional pattern | SV/v01_int3 (96) / SV/v04_int3_named (64) |
| § structPosInitElemBits601 | B | unsized literal element | SV/v01_int3 (96) / SV/v02_int3_sized (`32'd2` 32) |
| § structPosInitElemBits601 | B | every member has a bit width | SV/v12_int_byte (40) / SV/v11_int_string (64 kept): `byte` / `string` |
| § structPosInitElemBits601 | B | a string literal is sized, a real literal is not | SV/v14_int3_str (96) / SV/v15_int3_real (64) |
| § structPosInitElemBits601 | A | an operation / reference element | SV/v08_neg, SV/v09_param |

The p09 / q09 cells also show the run boundary, with two lines differing
(the localparam and the assignment's right side).

## Prediction (written before the stages ran)

- surelog: Rggen default and testflags move bytes (the `'0` at
  rggen_or_reducer.sv:14:19 to 400 bits); CHANGE, a CONVERSION only if
  nothing stands behind it. CastStructMemberSize, CompoundAssignRhsAlias:
  no move (their constant is a parameter value, not this rule).
- uhdm2rtlil: ibex_cs_registers, param_string_default_inv,
  paramod_wide_array_param: no move (other rules). No uhdm2rtlil row is
  known to hold a package fill over an expression-valued package
  parameter, a parameter-run fill over a non-literal range or a positional
  struct-variable pattern of other than 64 bits: no mover predicted.
- probe: v11u420repro/cases/VT/vt05 converts (§ structPosInitElemBits601);
  the other VT / ST / US positional cases are two ints (64 = Bits): no
  byte move. a34_ovr_dt and b09 do not move. The new cases under
  tests/probe/r11u601repro appear as new EQUAL rows.
- svtests: generated/rggen/rggen.sv moves bytes (464 bits); the chapter-5
  structure rows with a positional pattern over a struct of other than
  64 bits may move (none named).

## Grid (cases/; driver grid.sh, BASE / NEW binaries from the environment)

Each cell is judged by the fill constant itself (decompile, vpiSize, value,
typespec reference, every copy) on golden (G), the base binary (B) and this
pass (N). "EQ" = uhdm-cmp equal and STRICT_EQUAL; "SN" = uhdm-cmp equal,
strict differs (fullname: the folded continuous-assignment copy of the
call's constant, ours a separate object, golden the shared one: an older
open cell, the same on B and N).

### PR: runs a parameter initializer starts (§ paramRunFillFullWidth601)

| cell | what varies | G | B | N | N verdict |
|---|---|---|---|---|---|
| p01_lp_ov3 | override `.N(3)` (control) | 12 | 12 | 12 | EQ (tools) |
| p02 / p03 | two overrides, order swapped | 12 / 20 | same | same | EQ |
| p04_lp_def | default only (control) | 4 | 4 | 4 | EQ (tools) |
| p05_lp_ovparam | override by a parameter (Rggen's shape) | 12 | 1 | 12 | EQ |
| p06_lp_ovexpr | override by `1+2` | 12 | 1 | 12 | EQ |
| p07_lp_ovlocalparam | override by a localparam | 12 | 1 | 12 | EQ |
| p08_lp_ovsized | override by `32'd3` | 12 | 1 | 12 | EQ |
| p09_lp_defexpr_lp | range over `M = N * 1` | 12 | 1 | 12 | EQ |
| p10 | p09 + override | 20 | 1 | 20 | EQ |
| p11 | header default `1 + 2` | 12 | 1 | 12 | EQ |
| p12 | p11 + override (control) | 20 | 20 | 20 | EQ (tools) |
| p13 | header default `32'd3` | 12 | 1 | 12 | EQ |
| p14 | declaration initializer `l = '0` | 12 | 1 | 12 | EQ |
| p15 | `'1` | 12 ones | 1 | 12 ones | EQ |
| p16 | `M = 32'd3` | 12 | 1 | 12 | EQ |
| p17_top_lp_defexpr | the top module itself | 12 | 1 | 12 | NOT_EQUAL elsewhere (an argument constant's typespec) |
| b01_lp_bodyparam | `parameter` (not localparam) in the body | 12 | 1 | 12 | EQ |
| n01_lp_nested | the fill in a function the called one calls | 12 | -1 | 12 | EQ |
| m01 / m02 | localparam call and cont-assign call, both orders | 12 | 1 (+ CA copy 12) | 12 | SN |
| m03 | q09 + one unused localparam calling f | 12 | 1 | 12 | SN |
| g01_lp_genblk | the localparam inside a generate block | 12 | -1 | -1 | NOT_EQUAL (abstention: no run stamped) |
| k01 / k10 | package function, module localparam call (`2 * 6` / `32'd12`) | 12 | 1 | 12 | NOT_EQUAL elsewhere (the folded CA copy's decompile `12'b0...`) |
| k03_pkg_pkglp | package function, package localparam call | 12, ts of P's typespec | 1 | 12, ts of the variable's | NOT_EQUAL (typespec reference: residue) |

### CA: continuous-assignment runs (the law must not fire)

| cell | G | B | N |
|---|---|---|---|
| q09_ca_defexpr_lp (pair of p09 and m03) | 1 | 1 | 1 (SN, older) |
| q05_ca_ovparam (override by K, def N = 1) | 4 (the default) | 12 | 12 (not this law: residue) |
| o01 / o02 / o03 (overrides 16 / 16,12 / 12,16, default 8) | 8 | 16 / 16 / 12 | unchanged (residue) |
| o04 (default instance first) | 8 | 8 | 8 |

### PK: package parameters in the range (§ pkgParamFillFolds601)

| cell | value of W | G | B | N |
|---|---|---|---|---|
| k02_pkg_ca | `2 * 6` | 12 | 1 | 12 (SN) |
| k04 | `$clog2(4096)` | 12 | 1 | 12 (SN) |
| k05 | `32'd12` | 1 | 1 | 1 (SN) |
| k08 | `12` | 12 | 12 | 12 (SN) |
| k11 | untyped `2 * 6` | 12 | 1 | 12 (SN) |
| k12 | `V` (V = 12) | 12 | 1 | 12 (SN) |
| k13 | `4'd3 * 4` | 12 | 1 | 12 (SN) |
| k06 | module function, `pk::W` | 12 | 12 | 12 |
| k07 | module function, `import pk::*`, `W` | 12 | 1 | 12 (NOT_EQUAL elsewhere) |
| k09_mod_ca | the module's own `W = 2 * 6` | 1 | 1 | 1 (SN) |
| k14_mod_pkgimport_shadowed | k07 + the module's own `W = 2 * 6` (one line: the pair of k07) | 1 | 1 | 1 (SN) |

(The SN of the PK cells is the older fold-copy cell, the same on B.)

### SV: positional pattern of an unpacked struct variable (§ structPosInitElemBits601)

| cell | G | B | N |
|---|---|---|---|
| v01_int3 `'{1, 2, 3}` | 96 each | 64 | 96 (EQ) |
| v02 `'{1, 32'd2, 3}` | 96, 32, 96 | 64, 32, 64 | 96, 32, 96 (EQ) |
| v03 `'{3{1}}` (control, § 420) | count 96, 1 at 64 | same | same (EQ) |
| v04 named `'{a:1, ...}` | 64 | 64 | 64 (EQ) |
| v05 `logic [7:0]` + int | 40 | 64 | 40 (EQ) |
| v06 typedef | 96 | 64 | 96 (EQ) |
| v07 `'1` element | 96 ones | `'1` -1 | 96 ones (EQ) |
| v10 `'h2` | 96 | -1 | 96 (EQ) |
| v11 int + string `'{1, "x"}` | 64, "x" 8 (no Bits) | same | same (EQ) |
| v12 int + byte `'{1, "x"}` | 40, "x" 40 | 64, 8 | 40, 40 (EQ) |
| v13 two ints `'{1, "ab"}` | 64, "ab" 64 | 64, 16 | 64, 64 (EQ) |
| v14 three ints `'{1, "ab", 3}` | 96 each | 64, 16, 64 | 96 each (EQ) |
| v15 three ints `'{1, 2.5, 3}` | 96, real 64, 96 | 64, 64, 64 | 96, 64, 96 (EQ) |
| v11u420 VT vt10 (gate) typedef int + string | 64 | 64 | 64 (EQ; the first stage run, before the member clause, regressed it to 32: the clause comes from this pair) |
| v08 `-2` | INT:-2 at 96 (folded) | an operation | unchanged (abstention) |
| v09 parameter `P` | UINT:2 at 96 (folded) | a ref_obj | unchanged (abstention) |
| r11u592 ST s01 s03 s04 s06 s09 s10 (tools) | Bits | 64 | Bits: all six now EQ |
| r11u592 ST s02 s05 | the REAL literal 1.5 at 64 | 32 | 32 (residue: a real literal at a shortreal / int member, not this law) |
| v11u420 VT vt05 (gate) | 2 at 96 | 64 | 96: EQ |

## Coverage

- § paramRunFillFullWidth601: golden sizes the fill at the instance's
  width in 27 PR cells; the base reproduced 5 (p01 p02 p03 p04 p12), the
  law reproduces 26 (all but g01). In the CA cells where golden writes
  width 1 (q09, k09, v11u516 A a09 a10 a27 a29 a33) the law does not fire.
- § pkgParamFillFolds601: golden sizes in 8 PK cells (k02 k04 k06 k07 k08
  k11 k12 k13); base 2, law 8. Golden width 1 in k05 (based) and k09
  (module): law abstains in both.
- § structPosInitElemBits601: golden sizes at Bits(struct) in 14 cells
  (v01 v02 v05 v06 v07 v10, s01 s03 s04 s06 s09 s10, vt05; v08 v09 after a
  fold) plus the string cells v12 v13 v14: 17; the law reproduces 15,
  abstains on v08 v09 (an element that is not a literal). Where golden
  keeps the literal's size (v04 named, v11 / vt10 string member, a real
  literal, a sized literal) the law adds nothing.

Switch identity (final binary): `R11U601_OFF=1`, and the three law
switches set together, give the base binary's bytes on every cell of the
pass plus vt05, vt10 and r10rgg13 (61 / 61 each).

## The six suite targets

- Rggen (both modes), generated/rggen/rggen.sv: § paramRunFillFullWidth601
  (the reducer is instantiated from rggen_mux with `.N(ENTRIES)`). What they
  stop at next (both, final binary): the `1` of `list_index += 1;`
  (rggen_or_reducer.sv:30:22) inside the same function: golden UINT:1, ours
  UINT:0: the right-hand constant of a compound assignment in a run, the
  CompoundAssignRhsAlias fix of Surelog v1.94 (#4214: `a += b` no longer
  writes its result into b's constant); not this pass's rule.
- CastStructMemberSize: not this rule. First differing constant: a range
  bound `pt.NB-1` (dut.sv:10:27): golden's left bound is the param's member
  constant copied from cfg_pkg::DEF (`4`, size 32, int typespec, 7:49),
  ours the folded `4` at 10:38, size 64, no typespec.
- CompoundAssignRhsAlias: not this rule. The `b = 2` constant (15:55) of a
  constant function: golden size 32 (int typespec), ours 64.
- param_string_default_inv: not this rule. Param_assign `e2` (12:40) value
  `4` with a string typespec: golden 64, ours 32.
- paramod_wide_array_param: not this rule. Param_assign of `cord_dims_p =
  dims_p` (7:63) value 2: golden 64, ours 32.
- ibex_cs_registers: not this rule (an int parameter value's size, the
  same family as the two above; not cut down).
These four are a cluster of their own: the vpiSize of a parameter's
value constant (32 for an int-typed value against 64 for an untyped one),
not a fill.

## The three probe cases of the head

- v11u420repro/cases/VT/vt05: § structPosInitElemBits601, EQUAL.
- r11u564repro/cases/A/a34_ovr_dt: not this rule. `assign q = '0;` in a
  module whose output port is typed by a type parameter `T` overridden to
  `logic [5:0]`: golden v1.94 writes the instance's type parameter as the
  definition's (no elaborated type_parameter, a void_typespec), and the
  fill keeps size 1; ours resolves T and sizes 6. A type-parameter
  override cluster (v1.94), not taken.
- v11u155repro/cases/IA/b09: not this rule. `f()` with an omitted argument
  whose default is `3`: UHDM v1.94 "ExprEval: bind omitted arguments to
  their defaults in evalFunc" (#1233) now folds the call: golden writes a
  folded cont_assign Rhs (`1'b1`) and sizes the default constant by the
  formal (3, logic typespec). A call-folding cluster, not taken.

## Residues (cases under cases/ here)

| case | first differing object after the pass |
|---|---|
| PR/g01_lp_genblk | the fill: golden 12, ours `'0` -1 (no run stamped for a generate-block localparam) |
| PR/k01 PR/k10 | the folded CA copy `12'b000000000000` of the localparam's value (golden decompile) |
| PR/k03 | the fill's typespec: golden the localparam P's (8:14), ours the variable's |
| PR/p17 | an argument constant's typespec reference (ours int_typespec, golden none) |
| PR/m01 m02 m03, CA/q09, PK/* | strict fullname: the CA's folded copy of the constant (older) |
| CA/q05 o01 o02 o03 | the fill of a continuous-assignment run in an overridden instance: golden the DEFAULT width, ours the first instance's (the v11u516 O grid's residue, still open) |
| SV/v08 v09 | the element is an operation / reference golden folds to a constant at Bits(struct) |
| r11u592 ST s02 s05 | a real literal at a shortreal / int member: golden 64, ours 32 |

## Neighbour note (pass 583's imported-package element constant)

Not the same site: § paramRunFillFullWidth601 and § pkgParamFillFolds601
act on the evaluator's fill rewrite (TaskFuncEmit.cpp `fill`, the
ExprEmit.cpp cont-assign arm of § evalFuncUnsizedFill516), and
§ structPosInitElemBits601 on a module struct_var's vpiExpr; the imported
package reader's element constant (`UINT:255` against `HEX:ff`) is written
elsewhere.

## Stages (implementer: probe, surelog, uhdm2rtlil, svtests; no downstream)

Run 1, binary before the string-member clause, `tests/sweep.sh --corpus
"probe surelog uhdm2rtlil svtests"` (exit 1):

    probe:      REGRESSION v11u420repro/cases/VT/vt10 EQUAL -> NOT_EQUAL
                CONVERSION v11u420repro/cases/VT/vt05 NOT_EQUAL -> EQUAL
                regressions=1 conversions=1 changes=0 only-fresh=23
    surelog:    regressions=0 conversions=0 changes=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0
    svtests:    regressions=0 conversions=0 changes=0

vt10 (`typedef struct { int a; string n; } t; t s = '{1, "x"};`) is the
cell that gave the member clause (pair SV v11 / v12); the final binary
writes its base bytes. The final binary differs from run 1's only in
§ structPosInitElemBits601 on a struct with a member without a width and on
a string literal element; its probe stage:

    probe (final binary, exit 0):
                CONVERSION v11u420repro/cases/VT/vt05 NOT_EQUAL -> EQUAL
                regressions=0 conversions=1 changes=0 only-fresh=28

(only-fresh: the 28 cases of tests/probe/r11u601repro, all EQUAL.) The
surelog, uhdm2rtlil and svtests stages were not rerun on the final binary:
the change since run 1 reaches only a positional struct-variable pattern
with a string literal element or a member without a width.

Prediction against observation: vt05 converted (predicted); Rggen both
modes and rggen.sv moved bytes with the verdict unchanged (predicted:
the next difference is the compound assignment above); no uhdm2rtlil or
other surelog / sv-tests row moved its verdict (predicted none). Rows
whose bytes moved with the verdict unchanged: Rggen (default, testflags),
generated/rggen/rggen.sv (read against golden: the fill now 400 / 464 bits
as golden, next difference 30:22). The uhdm2rtlil rows' bytes were not
compared (no on/off scan); none is predicted to move.
