# v11u516 — verification of pass 516, and the one-rule reconciliation of passes 514, 515 and 516

Base **0543368e9** (v1.88 matrix: passes 494-515 landed). Implementer patch /tmp/r11u516.patch (r11u516).
Verified patch /tmp/r11u516.verified.patch = `git diff 0543368e9` of /tmp/wt_v11u516b. Pristine =
/tmp/pris_0543368e9.bin (md5 0000369746d7ce9b20f3b7d2947d6f6e); verified binary md5 3b90d12928f94dadf81a64cff659d4e1
(Release, in-tree deps). Verdict = uhdm-cmp, then uhdm-strictcmp; golden = Surelog v1.88 with the
check_probe.py arguments. Phase 1 ran on the scaffold dbd94e6cf (74db0c453 + the pass 515 implementer patch),
phase 2 on 0543368e9 after pass 515's verified patch landed.

## Verdict: ACCEPT-WITH-FIX

Every implementer number reproduces (phase 2 binary, against the master's control rows at 0543368e9):
grid 46 gate cases EQUAL 43, STRICT_NOTEQUAL 3 (u08, x10 type; f04 line); uhdm2rtlil 12 rows -> CMP_EQUAL
(func_eval_wide_ops, func_local_decl_width_assign, func_loop_return, func_replication_const_eval,
func_scope_local_array, func_unbound_module_param_ref, both modes) and 6 -> STRICT_NOTEQUAL (func_downward_loop,
func_unused_local_undriven endcol; func_formal_elem_member_dyn_read line); Surelog BitsElemSelectUnpacked d/t
CMP_NOTEQUAL -> CMP_EQUAL, FuncStatic d/t STRICT_NOTEQUAL(type) -> CMP_EQUAL; probe the 29 named movers
(27 § evalFuncUnsizedFill516: r10earl_repro/t, r10rgg13repro/top, r10rgg6repro 11, r10vrgg2repro 14; 2
§ bitsSelectStripsDims516) and v11u192repro Q qk07 NOT_EQUAL -> STRICT_NOTEQUAL; sv-tests 0 moved.
No implementer cell went pristine-EQUAL -> patched-not-EQUAL. Three laws were wrong at a boundary the grids did not
vary (the fixes below), and the shared rule of 514/515/516 needed one implementation.

## Reconciliation: one rule, three sites

The rule: an untyped `localparam P = f(...)` takes the typespec and width of the variable evalFunc stored its
value under (UHDM templates/ExprEval.cpp:7876-7896, :8615-8703). Three passes wrote it:

| site | law | when it runs | what it knew |
|---|---|---|---|
| src/ParamEmit.cpp `emitParameters` | § constFuncFoldReturnTs514 (R11U514_FUNCFOLDTS_OFF) | at emission | the function's RETURN typespec only, no replay |
| src/TaskFuncEmit.cpp `stampEvalFuncLocals497` post-pass | § paramFoldRetTs515 (R11U515_PARAMFOLDTS_OFF + its verifier's INSTPATH, DEFPARAM, CAFOLD, CADEFPARAM) | after the 497 replay | the stored-under variable (a local for `return t`), the elaborated scope, the `assign y = P;` copy |
| src/TaskFuncEmit.cpp (the implementer's own Trig/pfolds copy) | § evalFuncParamFoldSize516 (R11U516_PARAMFOLD_OFF) | same post-pass | the same as 515, plus a resize of non-INT/UINT values |

At 0543368e9 514 typed the constant first, so 515's `!Typespec()` guard abstained everywhere 514 had fired:
42 of 515's 87 cases read NOT_EQUAL (r11u515 CA p01-p15, P p06; v11u515 A a03 a34 a47 a49, C c02-c98).
The one implementation is 515's site; the others stay as switches:

- 516's duplicate trigger, fold map and param_assign walk are gone; its only extra (a width for a value in another
  form than INT/UINT) is a widening `else if` inside 515's site under R11U516_PARAMFOLD_OFF. It fires on no grid
  cell and no corpus row (switch off: 0 of 511 grid databases change).
- **R11V516_FOLD514_OFF** (`lawFixOn(516, ...)`): 514 records every constant it types (LawState.h
  `funcFold514()`); where the replay folded the call, 515's site erases 514's reference and types the constant
  itself, and drops the drained typespec § caFoldTsFollowsPa487 kept on the `assign y = P;` copy (it keeps one
  exactly when the param_assign Rhs is typed, which 514 made true), so the copy reads as 515 alone wrote it.
  Where the replay did not fold, 514's typing stays. 514 also abstains on a defparam'd parameter (the same
  guard as R11V515_DEFPARAM_OFF: golden v11u515 A a47 a49, C c47 c49).
- **R11V516_NOCLONE_OFF**: evalFunc clones the returned constant only for a logic return type
  (ExprEval.cpp:8649-8684, `uhdmlogic_typespec` -> clone_tree); any other return type hands back the stored object
  whose reference points at the declared typespec, no clone in the tail. 515 always cloned; 514 never did. With the
  rule split, the 514 cases (r11u514 CF f01 f02 f04 f06 f09) keep 514's bytes and the logic cases keep 515's.
- **R11V516_SHAREDCA_OFF**: a constant shared with the `assign y = P;` fold (an INT adjusted in place by
  adjustSize to the left side) already has its final width; 515's resize had put 32 back (v11u515 C c38: golden 8).

Measured on the 511 grid databases (every case under r11u514/v11u514/r11u515/v11u515/r11u516/v11u516, tests and
tools): pristine EQUAL 188, verified 307; pristine EQUAL -> verified not EQUAL: 0. R11U516_OFF = pristine bytes
on all 511. R11V516_FOLD514_OFF alone: 132 databases change, EQUAL 249 (the 42 515 cases back to NOT_EQUAL).
With R11U514_FUNCFOLDTS_OFF the verified binary still reads 307 EQUAL (514's law is subsumed where it is right).
Every r11u515repro and v11u515repro gate case reads EQUAL or its README's STRICT status (CA/P p04 line, P p05 line;
v11u515 A a05 a39 C c46 went STRICT line -> EQUAL).

## Verifier fixes to pass 516 (all `lawFixOn(516, ...)`: R11U516_OFF or R11V516_OFF drops them)

| fix | switch | site | rule, golden cases |
|---|---|---|---|
| basedLit | R11V516_BASEDLIT_OFF | src/TaskFuncEmit.cpp fill, src/ExprEmit.cpp width half | only a plain decimal literal sizes a range (`12`, `(12)`, `logic [7:0] W = 12`); a based or sized one (`'d12`, `4'hc`, `12'd12`, `32'sd12`, `int W = 32'd12`, header `W = 32'd12`) runs at width 1. W w01-w18, V v01-v11, A a29 |
| override | R11V516_OVERRIDE_OFF | same two sites; src/EmitHelpers.h `paramInitCallsSub516` | the placeholder holds the DEFAULT value for a continuous assignment's run, so an overridden parameter's instance type is not the width (golden 8, ours 16: A a20 a31 a32, O o01-o07): abstain. A run from a parameter initializer of the same scope uses the instance's value (r10rgg13repro/top: 32) and keeps the law |
| partCount | R11V516_PARTCOUNT_OFF | src/ExprEmit.cpp `bitsRootWidth95Applies` | a trailing part select answers its range COUNT (CompileExpression.cpp:6299-6311, `|l - r| + 1`, an indexed select its width): `$bits(arr[2:3])` on `logic [7:0] arr [8]` is 2, `$bits(pa[1:0])` on `logic [3:0][7:0] pa` is 2. D d04 d11 d13 d15 |

## Attack grid (tools/probe/v11u516repro/cases; pristine 0543368e9 -> verified)

| grid | cells | NOT_EQUAL -> EQUAL | EQUAL both | STRICT | NOT_EQUAL both |
|---|---|---|---|---|---|
| A unsized fill: widths, types, nesting, loops, early return, param/gen-cond callers, overrides | 33 | 9: a01 a04 a05 a07 a12 a15 a18 a24 a30 | 3: a13 a22 a23 | a02 a26 type (both) | 19 |
| W/V width parameter boundary | 29 | 2: v01 v02 | 1: v10 | | 26 |
| O override order | 7 | 0 | 0 | | 7 |
| C caOpConstArgBare: net, var, indexed part, nested ops, unary, member, ?:, call-in-call, ==, concat, gen block, two instances, genvar | 21 | 8: c01 c02 c03 c04 c12 c14 c16 c21 | 1: c08 | | 12 |
| D $bits strip | 15 | 9: d01 d03 d04 d05 d06 d07 d11 d13 d15 | 1: d02 | | 5 |
| E packed table | 13 | 0 | 1: e04 | | 12 |
| G param fold forms | 13 | 3: g07 g11 g13 | 2: g06 g09 | | 8 |
| R return fill | 11 | 1: q10 | 2: q06 q11 | q05 type (from NOT_EQUAL), q07 fullname (both) | 6 |

No cell went EQUAL -> not EQUAL. The 47 EQUAL/STRICT cells are gate cases under tests/probe/v11u516repro/cases
with LAW files; the 95 others stay here.

## Residues (first differing object, golden first)

1. Fold-result value form (the implementer's H): `assign y = f(..)` where the run returns a part select or a
   wider local: golden `BIN:00000101`, ours `UINT:5` (A a03 a06 a08-a11 a19 a27-a29 a33, W, V v03-v09 v11). The
   law's half (the listing literal's width) is right in each.
2. Override in a continuous-assignment run: golden sizes with the default (8), ours keeps the instance type
   (A a20 a31 a32, O o01-o07); computing the default-valued type is not modelled.
3. A packed table in other contexts: signed table golden `00110000` for element `8'h3` (E e09), bit table golden
   `1'b0` (e01), parameter index, generate scope, interface, header parameter, override, struct element.
4. caOpConstArgBare abstains on paths through non-binary operators or other operand kinds (C c05-c07 c09-c11
   c13 c15 c17-c20): pristine bytes.
5. `$bits` of an indexed part select with a variable base: golden keeps the sys_func_call (D d12 d14); a typedef'd
   array element, a package array, a parameter array (d08-d10).
6. Return fill: parameter, generate-condition, comb+CA, loop and int/package callers (R q01-q04 q08 q09).

## Gate (verified binary, against the master's rows at 0543368e9, /tmp/int515)

| stage | rows | toward | away |
|---|---|---|---|
| probe (tests/probe, 33931 cases; the 47 new v11u516 cases run separately) | 33885 common | 75 (29 pass-516 movers, qk07, 10 r11u515, 35 v11u515) | 0 |
| uhdm2rtlil both modes | 3066 | 18 | 0 |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 | 0 |
| sv-tests | 2346 | 0 | 0 (identical to the control; the 6 baseline regressions the harness prints are the control's too) |
| downstream (uhdm2rtlil plugin) | 1533 | 0 | 0 (DIVERGENT 35, EQUIVALENT 88, IDENTICAL 1320: the control's counts; no row changed verdict) |
| tests/probe/v11u516repro (47 new) | EQUAL 43, STRICT_NOTEQUAL 4 (a02 a26 q05 type, q07 fullname) | | |

The pass 516 grid cases and every 514/515 gate case were also run with each switch alone (table above). An
independent verifier for the reconciliation itself has not run.
