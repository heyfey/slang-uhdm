# r11u630: a constant golden writes where ours keeps an operation or a call (suite census heads 4, 27, 28, 29)

Base `ae1472f5f` (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`). Implementer, slot B.
No independent verifier has run yet (the campaign's verifier follows).

## 1. The eleven target tests, by cause (both modes read; pristine binary on each row's own command line)

Direction in every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.

| test (stage) | first difference | cause | after this pass |
|---|---|---|---|
| fold_one_bit_op_width (u2r) | elab `assign w = {&EXT, !EXT, EXT == 1, EXT > W, W >= 4 && EXT}`: golden the unlocated `BIN:00101` size 5, ours the concat operation | **K** (taken) | **converted, both modes** (its only difference) |
| func_default_args (u2r) | elab `assign y1 = g(4)` (`q = 3` omitted): golden `UINT:7` size 32 with the return int_typespec, ours the call | F (not taken) | unchanged; three differences: the binding of the omitted default, the kind (`g(4, 5)`: golden `UINT:9`, ours `INT:9`), the typespec of a substituted call-valued parameter (`y4 = G`) |
| ff_nested_cfg_guard (u2r) | a parameter whose value is a struct-returning call built by member writes (`buildCfg(setUserCfg())`): golden BIN 130, ours the call | S (not taken) | unchanged; 3,700 dump lines further |
| DivisionOfSize (u2r) | a nested size cast `3'({3'({3'h1})})` as a package parameter, imported into a module: golden's module copy holds the folded `UINT:1` (span, typespec, the parameter's value), ours the cast operation (def) and an unlocated, untyped constant (elab) | D (not taken) | unchanged; the tail also lists other integer_typespecs (cases D/d02..d08 reduce it) |
| packed_typedef_elem_leaf_width (u2r) | `$unit` `localparam int IW` in `typedef logic [IW-1:0] Idx`, a port `Idx [DW-1:0][SR-1:0]`: golden folds the bounds (`INT:3`, `INT:1`) in the typedef's and the port typespec's copies, ours keeps `IW-1`, and we hold one more Idx copy | R (not taken) | unchanged (case R/r07 reduces it) |
| ibex_dummy_instr, ibex_if_stage (u2r) | `parameter lfsr_seed_t RndCnstLfsrSeed` with `lfsr_seed_t = logic [LfsrWidth-1:0]` from the wildcard-imported ibex_pkg: golden folds the bound in the parameter's typespec clone (`INT:31`), ours keeps `LfsrWidth-1` | R (not taken) | unchanged; 15,000 / 45,000 dump lines further. Reduced: R/r05 (imported typedef as a parameter type) differs, the same with `p::Idx` written qualified is already equal |
| prim_lfsr_perm (u2r) | the override `.StatePerm(RndCnstLfsrPermDefault)`, a package parameter `= {160'h...}`: golden's elaborated param_assign is a BIN 160 constant with decompile and the module's typespec, ours the concat operation | P (not taken; the param_assign home of the same reduce arm) | unchanged; 1,158 diff hunks further |
| StructParamFieldRange (Surelog suite), cva6_struct_param_field (u2r) | `localparam it_t I = '{x: Cfg.XLEN'(1), ...}`: golden folds the member cast to an unlocated `UINT:1` size 64, ours keeps the cast (pass 301's caStructSetterCastMemberWidthNoFold301) | C (not taken) | unchanged; the tail also differs in the cast's logic_typespec copy and the string_typespecs of the tagged patterns |
| WildcardCastFold (Surelog suite) | `(dev_w)'('h0_8???)` as a package localparam: golden BIN 20 with the `?` digits, ours the cast; every `inside {UCODE}` read then substitutes it | W (not taken) | unchanged; 1,000 dump lines further |

Taken: K, the only cause that brings a test to EQUAL alone.  The others were read past their
first difference and each stands on two or more further causes (above); F is decoded below.

## 2. The law

### § caConcatReduceOperands630 (R11U630_CATREDUCE_OFF; `R11U630_OFF` drops the pass)

Site: `src/ModuleEmit.cpp`, the module-scope elaborated continuous assignment's general fold
(the `paramConcat` decision before `tryFoldConst`).

Golden's rule (Surelog's writeCont_assign reduces the Rhs; UHDM `templates/ExprEval.cpp`
vpiConcatOp arm, 5465-5772): the whole-Rhs concatenation becomes an unlocated BIN constant
(value, size, const type; no decompile, no parent) when every operand reduces to a constant,
and stays an operation when one does not.  A parameter read reduces to its value like a
literal: the earlier reading, "a concat of parameters stays an operation" (commit 37e96df8c,
param_int_types), held only because that test's `longint` operand is a 64-bit INT.  The arm
aborts on

* an operand it does not reduce: a nested concatenation, a direct part-select (the
  constantOperands gate, 4496-4520), a signal;
* an INT / UINT operand of 64 bits in a concatenation of more than one operand (5586-5631):
  an unsized decimal, a `longint` parameter, and every operator whose reduce returns a 64-bit
  integer: `-` `*` `/` `%` `**` `&` `|` `^` `<<` `>>` (4529-5300), `$bits`, `$clog2`.

What folds has the sizes of the reduce arms: a sized literal its width, a parameter its
type's width, `!`, the unary reductions, the comparisons, `&&` and `||` one bit (reduceCompOp
1917, the unary arms 5038-5155), `~` and unary `-` the operand's width, `+` the wider
operand's (4654), `N'(x)` N, a bit-select of a parameter one bit, `{n{x}}` n times x
(5363), a conditional its selected arm (5309).  The law models exactly these forms; any other
operand leaves the earlier decision in place.  The fold's bits are slang's value, so the law
also abstains where the modelled sizes add up to another width than slang's.

Coverage: grid P (55 cells, one header, the Rhs varied token by token), C (63), K (16): 134
cells default mode.  Golden differs from the base in 88; the law converts 77 to STRICT_EQUAL;
2 are a pre-existing typespec difference at a part-select golden keeps too (P/p22, K/k13, both
untouched); 9 are the named abstentions below.  0 cells leave EQUAL.  idnew prints nothing
except on C/c40 and P/p33 (`{$bits(a), 1'b0}`): the elaborated operation's `$bits` constant
is golden's own (golden id 87 under the elaborated operation); the count per key rises to 2
because the definition's copy, which golden writes parentless, is ours under the operation in
the base already (a parent difference `--parent 3` shows in both binaries).  `--elabuhdm`:
every cell byte-identical to the base (the law does not reach that flow).  Switches: with
`R11U630_OFF=1` or `R11U630_CATREDUCE_OFF=1` all 134 cells are byte-identical to pristine.

Clauses and pairs: `CLAUSES`.  Equal cases: `tests/probe/r11u630repro/cases/{P,C,K}`.

Abstentions (residues under `cases/`):
* P/p34, C/c44 `{A + 1}`: one operand, the reduce's 64 bits against slang's 32.
* C/c45 an untyped parameter `= 64'h1`: golden folds at 65 bits (a HEX value is not an
  integer constant); `[63:0] A = 1` (P/p50) keeps.  Not modelled.
* C/c60 a user function call operand: golden folds.
* C/c58 (and K/k16) the generate-scope assignment: golden folds; the generate site folds no
  concatenation today, not even a literal one.
* C/c59 the interface's assignment: golden's constant keeps a parent there.
* C/c61, C/c62 a concatenation or select left side: ours shares the definition's assignment.

## 3. Causes decoded and left

* F (func_default_args; probe head 9, 25 cases, most of them pass 196 / 204's `DF` cells):
  UHDM v1.95's `ExprEval::evalFunc` binds an omitted trailing formal to its default, reduced in
  the calling scope (`templates/ExprEval.cpp:8693-8714`); evalFuncOmittedDefaultKeepsCall196
  still keeps such a call.  `R11U196_DFLTARG_OFF=1` on the pristine binary folds them, and the
  difference left is the KIND: the fold path of `constCallFold`'s caller (`callFold`, "a
  LOC-LESS constant shaped by the result type") writes `INT` for an `int` return, where golden's
  kind is the kind UHDM's reduce of the body gives (`p + q` of two unsized decimals: `UINT`).
  The same kind difference stands with explicit arguments (cases F/f01 default, F/f02
  explicit: 4 dump lines each, `UINT:7` against `INT:7`).  A law needs a model of the reduce
  kinds through the function body; not done here.
* R (packed_typedef_elem_leaf_width; ibex_dummy_instr's and ibex_if_stage's first
  difference): the range bound of a typedef read through a wildcard import, or a `$unit`
  typedef, in the typespec copy a module parameter or port carries.  Cases R/r05, R/r07.
* D (DivisionOfSize): the module copy of an imported package parameter holding a cast;
  cases D/d02..d08 (d01, a literal, and d07 are equal).
* P (prim_lfsr_perm): the same concat reduce in an overridden parameter's param_assign
  (ParamEmit).
* C, W, S: above; C is pass 301's ground (head 6), the size cast in a package parameter
  (W, D) overlaps pass 629's size-cast fold.

## 4. Predicted movers

* uhdm2rtlil: fold_one_bit_op_width default and testflags, CONVERSION.
* Surelog suite: none predicted by name; a row whose elaborated module-scope whole-Rhs
  concatenation reads a parameter, or holds a 64-bit-integer operator operand, moves in
  content.
* probe: the new cases; v11u248repro R/r08_unary_xor and r10_inside (census head 39) do NOT
  move (their operand is a select of a packed-array localparam, not modelled).
* sv-tests (not run): rows with such a concatenation may move in content.

## 5. Gate (final binary; stages probe, surelog, uhdm2rtlil; sv-tests and downstream not run)

* probe: `regressions=0 conversions=0 changes=0 only-fresh=75` (the 75 new cases, all EQUAL).
* surelog: `regressions=0 conversions=0 changes=0`.
* uhdm2rtlil: `regressions=0 conversions=2 changes=0`: CONVERSION fold_one_bit_op_width
  default and testflags (predicted).

Content scan against the control sweep of the base: 49 pairs moved in content besides the 75
new cases.  Every ibex / prim row and the UVM and ApbSlave rows of the Surelog suite (45
pairs) are the checkout path inside a `__FILE__` string or a column: the pristine binary
rerun in this worktree on each row's own command line reads STRICT_EQUAL to the gate's
database under `--canon-fullname 2` (all of them).  The two target rows convert.  One open
row moved, not predicted by name: uhdm2rtlil param_unit_narrow_fold (both modes),
`assign new_pc = {A_RST_VAL, {ZERO_BITS{1'b0}}}` over `$unit` parameters: the elaborated Rhs
is now golden's unlocated `BIN:...111000000` size 32 (dump lines against golden 298 -> 256,
idnew prints nothing); the row stays open for its other causes.
