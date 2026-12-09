# Pass 631 (r11u631repro): a condition Surelog reads as a REAL keeps the operation

Implementer pass, base 794be696d (branch
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`).  No
independent verifier had run when this README was written; the campaign's
verifier follows.

Direction everywhere: LHS, `<`, golden = Surelog v1.95; RHS, `>` = ours.

## Census of the 12 suite tests by cause (pristine binary of the base, each row's own command line, both modes)

The three census heads (`operation` / `constant` ranks 2 and 38,
`sys_func_call` / `constant` rank 45) are where a test first differs, not a
cause.  Dump-diff lines are golden against ours, both modes (default /
testflags), the checkout path lines included.

| test | where golden keeps the expression | cause | after it | this pass |
|---|---|---|---|---|
| real_param_condition (u) | `Q ? 1'b1 : 1'b0` and `!Q` in module-scope continuous assignments, `localparam real Q = 0.25` | R: `ExprEval::get_value` refuses a REAL constant, so the reduce of `?:` / `!` / `&&` / `\|\|` over it is invalid; a whole-valued real parameter (`N = -0.0`) is written `UINT:0` and folds | the `N ? 1'b1 : 1'b0` cell: golden installs the literal arm `1'b0` (same cause: the whole-value read) | **converted, both modes** (78 lines -> 0 reachable; only the order of the unreachable tail differs) |
| bits_pkg_typedef_alias (u) | `$bits(pk::alias_t)-1` in port ranges: `alias_t` a typedef of a package struct typedef, read package-qualified | B: Surelog does not size `$bits` of a qualified alias (the wildcard-imported and the module-local alias fold: cells B b04, b05) | P: the elaborated package's alias `struct_typespec` has no parent in golden when the alias is read qualified (ours: the package; cell B b12), giving `pk::pk::alias_t` names (151 lines) | not taken: two causes, neither decoded to a law (cells under `cases/B`) |
| typedef_bits_child_port_actual (u) | `$bits(fl_t)` of a module-local struct typedef whose member type depends on parameters, in a struct member range | its own | typespec copies of `res_addr_t` / ranges of the child's ports (239 lines) | not taken |
| unit_typedef_bits_port_width (u) | `$bits(op_e)`: a `$unit` typedef of another file Surelog does not see; golden binds an implicit `logic_net op_e` | Surelog quirk (implicit net) | 217 lines | not taken |
| struct_member_typeparam_array (u) | the range `[N-1:0]` of a struct member `entry_t [N-1:0] arr` (type-parameter element) | K: a packed range over a user-type element kept | member ref_typespec names, the port range kept/folded the other way, an extra struct copy (172 lines) | not taken |
| struct_member_elem_writes_update_range (u) | the range `[N-1:0]` of `racl_role_t [N-1:0] racl_vec` (package typedef element) | K | typespec copies of `racl_role_t`, an `int_typespec` parent (190 lines) | not taken |
| packed_array_enum_alias_elem_read, packed_array_enum_alias_width (u) | `[NumAgentsIdx+1:0]` over an enum-alias element (ports, a variable) | K | `packed_array_var` against our `logic_net` for an enum-alias array, extra `int_typespec`s (301 lines each) | not taken |
| OverriddenTableSelect (s) | an overridden unpacked table parameter's value (a concatenation) in the elaborated `param_assign` | its own (param value) | 3012 / 4597 lines | not taken |
| StructPatternParamBitSelect (s) | a child's struct pattern override value (assignment-pattern operation) | its own (param value) | 1004 / 2498 lines | not taken |
| genvar_param_slice_by_struct_array_member (u) | a struct-array parameter pattern with casts | its own (param value) | 5803 lines | not taken |
| param_genscope_localparam_elem_override (u) | a generate-scope localparam's concatenation | its own (param value) | 6306 lines | not taken |

Taken: cause R, the only cause whose test had nothing behind it.  Cause K
(4 tests) has a large second layer in every test; cause B needs cause P as
well; the four parameter-value tests have thousands of lines behind them.

## The law

§ caRealCondKeeps631 (switch `R11U631_REALCOND_OFF`; `R11U631_OFF` drops the
pass), src/ModuleEmit.cpp, the module-scope elaborated continuous assignment
(`emitContAssigns`, `topView`):

- UHDM `templates/ExprEval.cpp`: `get_value` sets `invalidValue` on a
  `vpiRealConst` ("leave it to client tools"); `case vpiConditionOp` reads
  its condition, `case vpiNotOp` its operand, `case vpiLogOrOp` /
  `case vpiLogAndOp` both operands through `get_value`, so a REAL operand
  there leaves the reduce invalid and `writeCont_assign` keeps the
  operation.  A comparison or arithmetic reads reals through `get_double`
  and folds (r08, r40: no change).
- What reads REAL: a real literal; a module's own real parameter whose value
  is fractional.  A whole-valued real parameter is written `UINT:<n>` /
  `INT:<n>` by Surelog's elaboration (golden param_assign of `1.0`, `0.0`,
  `-0.0`, `2.0`, `3.0e9`), so it is read as that integer: the ternary folds
  by it like an integer condition, and the existing literal-arm install
  (§ caTernLitArmKept545) gives golden's arm.  `realCondRead631` is the
  reader.
- The keep half: the general fold (`tryFoldConst`) is not run when the
  whole right side is `?:` / `!` / `&&` / `||` with a REAL-read operand
  there (the operation is emitted as written).
- The fold half: the module-scope ternary walk accepts a whole-valued real
  condition and continues by its truth; when the selected arm is not an
  integer literal the walk is left as it was (abstention: the INT mint
  below it is v1.87's, wrong for an `int` condition too, r60).

Clauses with their pairs: `CLAUSES`.  Every pair differs in one token
(checked with `diff`).

## Grid (cases/R, 62 cells; both modes: default and `-elabuhdm`/`--elabuhdm`)

| | default | elab |
|---|---|---|
| golden differs from the base | 49 | 49 |
| equal on base and patched | 13 | 13 |
| converted to STRICT_EQUAL | 30 | 30 |
| moved, still not equal | 1 (r42 shortreal: the kept ternary is right; golden's `short_real_typespec` against our `real_typespec` remains, another cause) | 1 |
| unchanged, not equal (abstentions and other causes) | 18 | 18 |
| left equal | 0 | 0 |

Coverage: golden differs from the base on 49 cells; the law moves 31 of
them to golden's operation or fold (30 STRICT_EQUAL, r42 with another cause
left); the other 18 are the CLAUSES `A` lines and other causes, unchanged.

Objects (idnew, golden / base / patched): prints nothing on every cell in
default mode.  In elab mode it prints 2 keys on r02, r28, r48 (`!Q` kept):
the base writes a THIRD elaborated cont_assign for every module-scope
continuous assignment under `--elabuhdm` (golden two for `!`, three for
`?:`); the patched database gives that unreached copy its own kept
operation as it already does for an operation the base keeps (r23
`Q ? a : b`: golden 2 operations, base 3).  Not a new kind of object; the
default mode (the gate's) is clean.

Switch identity: `R11U631_OFF=1` and `R11U631_REALCOND_OFF=1` each give the
pristine bytes on all 62 cells.

## Movers

Predicted: uhdm2rtlil real_param_condition, default and testflags,
CONVERSION; probe: the 43 new cases only (20 older probe cases with a real
value next to `?` `!` `&&` `||` in a continuous assignment: byte-identical
pristine against patched); Surelog suite: none (the other 22 target rows
byte-identical); sv-tests: none (94 candidate files with a real value and
one of the four operators: byte-identical; the sv-tests stage is not run).

Observed (gate `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the
final binary, exit 0): probe regressions=0, only-fresh=43 (the new cases);
surelog regressions=0 conversions=0 changes=0; uhdm2rtlil regressions=0,
CONVERSION real_param_condition default and testflags.  As predicted.  Not
run: sv-tests (the on/off check above), downstream.

## Residues

- cause R abstentions: `cases/R` r11 (generate scope), r14 (parameter
  value), r18-r21 (package and imported parameters), r24, r30, r49 (a real
  operand below the top operator), r35 (variable initializer), r37
  (interface), r51 (a whole value beyond int64), r56, r60 (non-literal arm
  of a whole-value read), r26b, r27b, r45b (`||` / `&&` integral read:
  BIN:1 where golden writes UINT:1, the base's encoding), r42
  (short_real_typespec), r57 (a concatenation target, the base's).
- cause B / P: `cases/B` (b01, b03, b06-b11 golden keeps `$bits(pk::alias_t)`;
  b04 local alias and b05 wildcard alias fold and are equal; b12 shows P
  alone).
