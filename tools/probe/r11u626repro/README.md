# Pass 626 (r11u626repro): the constant a generate-scope ternary fold installs is v1.95's reduced arm

Implementer pass, base 56cfb2266 (branch
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`).  No
independent verifier had run when this README was written; the campaign's
verifier follows.

Direction everywhere: LHS, `<`, golden = Surelog v1.95; RHS, `>` = ours.

## Census by cause (the 107 cases of probe-census heads 2, 17 and 26, and the four suite rows)

The census head (`constant` / `constant`, golden's `vpiParent` first) is where
a case first differs, not a cause.  Read case by case against golden:

| cause | cases | what golden writes / ours | what opened it | this pass |
|---|---|---|---|---|
| A. unbound gen-scope ternary fold (§ genCaUnboundTernFold23 and its concat fence): golden installs v1.95's REDUCED ARM (the literal itself, or `reduceExpr`'s mint at the operator's own size and kind), parented at the cont_assign; ours the v1.87 `INT:<v>` at 64, unparented | 38 converted (r11v23 24, r11u23 14) + 7 abstentions (c07, c09, w15: a parameter / enum arm; c26, h06, x04, x05: a replication) | v1.95's `ExprEval::reduceExpr` `vpiConditionOp` arm "a SIZED constant arm keeps its own width" (`UHDM/templates/ExprEval.cpp:5309-5355`) and the per-operator sizes (`vpiAddOp` max operand size, `vpiMinusOp` the operand's, `vpiLogAndOp`/`vpiLogOrOp`/`vpiNotOp`/`vpiInsideOp` one bit) | a pin move (the transcription is of v1.87's `ExprEval`; none of these rows is in `moved_by_*.txt` because the probe baseline record starts at 28bde8815, after the move) | § genTernArmReduced626 |
| B. unbound non-ternary fold (§ caNonTernFoldEnc27): `&&` `||` `!` mint at one bit, ours 64 | 3 converted (r11u27 Ua21, Ua22, X05) | `vpiLogAndOp` / `vpiLogOrOp` / `vpiNotOp`: `VpiSize(1)` | pin move | § caFoldEncLogSize626 |
| C. bound gen-scope ternary fold (§ genCaTernaryFoldGenScope22): golden installs the selected LITERAL arm itself, the operand of the producer's orphaned ternary clone, untouched by `adjustSize` (DEC, BIN no wider than the target) or re-sized at the target (HEX, OCT); ours a fresh `INT:<v>` at the target width | 14 converted (r11v22 13, r11u22 c02) + 9 abstentions (r11u22 b07, b08, d18, d20, f04; r11v22 v02, v10, v13; v11u433 vw18: the ternary reads a parameter) | the same `vpiConditionOp` arm, then `CompileHelper::adjustSize(tps, …, true)` (`CompileHelper.cpp:4506`) | pin move | § genTernBoundArmKept626 |
| D. a `logic_typespec` minted for a folded xor's constant: golden's has no span and its range constants are in the tail, ours is located (census rank 17: the `vpiParent` is ours-only only because the first differing line is the typespec's) | 13 (r11u276 7, v11u276 6) | not read further | not this cause | not taken |
| E. golden keeps an operation where ours folds (rank 26): a size cast `W'(-1)` (r11v158 4, r11u170 1), an evaluated function body (r11v167 b06), a call argument xor (v11u248 r13) | 7 | not read further | not this cause | not taken |
| F. other parameter-value constants: an unpacked parameter array element (r11u151struct G2 3), an x-literal package parameter (v11u427 VP 2), a package parameter case item (r11u114 b13, v11u114 e03), a struct member of a function-built parameter (r11vu3 vK), member reads of an overridden parameter (v11u232 LX 5), memory slices (r11u169 m09, r11v169 mb12, r11u210 m03) | 16 | each its own | not this cause | not taken |
| suite: FuncStructVal (Surelog), reordered_pattern_param_override (uhdm2rtlil): a package-function parameter member value; StructPatternParamBitSelect (Surelog), real_param_condition (uhdm2rtlil): a MODULE-scope ternary with a real condition (golden keeps the operation) | 4 rows x 2 modes | not the gen-scope site | not this cause | not taken |

Converted on the final binary: 55 of the 107 (A 38, B 3, C 14).  The 52 others
are the abstentions of A and C (16) and causes D, E, F (36).

What a census head hides: a `vpiParent` difference is not read by `uhdm-cmp`
nor by the default strict comparator.  Every case of cause A also differed in
the SIZE (or value kind, or the object itself), which is what made it
not equal; the parent is fixed with it (the installed constant's
`res->VpiParent(assign)`, `UhdmWriter.cpp:2274`).  One parent difference is
left in every gen-local-target cell and reported separately: golden keeps the
Lhs variable's `logic_typespec` parented at the variable (the
`if (tps != nullptr) tps->VpiParent(nullptr)` of `writeCont_assign` does not
run when `bindVariable` finds nothing), ours unparents it for every gen-scope
cont_assign Lhs (`genLhsSyms`, ModuleEmit).  Next pass: skip a symbol
`caLhsBindVariableFinds25` does not find there (measured on T t01 / T t17:
the record `logic_typespec ... logic_var(lv)` is the last parent record).

## The laws

All four are in `src/ModuleEmit.cpp`; `R11U626_OFF` drops the pass.

### § genTernArmReduced626 (`R11U626_TERNARMREDUCED_OFF`)

At § genCaUnboundTernFold23's install (the unbound half: a generate-local
target `bindVariable` cannot find, so `writeCont_assign`'s
`simplified == false` arm reduces the Rhs with `tps == nullptr` and
`adjustSize` returns the reduced constant untouched).  v1.95's
`vpiConditionOp` arm hands back the reduced selected arm whenever it is a
constant with `VpiSize() > 0`; the `INT:<v>` / 64 mint the law-23 note
transcribed from v1.87 is left only for an arm that values without being a
sized constant.  So the installed object is:

* an integer-literal arm: the literal itself (span, decompile, encoding,
  size), parented at the cont_assign (T t01-t09, t48, t50; W *_lit);
* an operator, concatenation or system-call arm: `reduceExpr`'s own mint,
  encoded by § caFoldEnc27 as v1.95 sizes it (`vpiAddOp` the wider operand,
  UINT unless an operand is DEC/INT; shifts and bitwise UINT/64; `-x` INT at
  the operand's size; compares `BIN` at 1; `&&`/`||`/`!` UINT at 1; a concat
  `BIN:` at its natural width, no decompile; `$clog2`/`$bits` UINT/64),
  parented at the cont_assign (T t10-t34, t36, t37, t44-t47);
* an `inside` arm that holds: `UINT:1` at one bit (t38).

Abstains (keeps the law-23 mint): an `inside` that does not hold (golden keeps
the whole ternary, with its `inside` operands unparented, which this
emitter's ternary does not reproduce: t39), a replication (golden adds a
bit-string decompile and an `int_typespec`: t35), a parameter or enum
reference (golden installs the parameter's value constant with its typespec:
t40-t42), a cast (t43).  A `~` arm is refused by the existing law-22/23
operator fence (t24, t25).  A signed literal (t08) is installed and still
differs in the scope name golden's literal `ref_typespec` carries.

### § genTernNetFolds626 (`R11U626_NETFOLD_OFF`)

The unbound fold reaches every generate-local target `bindVariable` cannot
find, not only the own-scope variable `caLhsUnboundOwnLocal23` names: a
generate-local `wire` (P p08, p12) and a variable of an ancestor generate
block (P p11) fold in golden exactly as an own-scope `logic` (T t01), while a
module-body namesake binds (P p14, the bound half).  The binding face of law
23 (`genTernUnsizedNoBind23`) stays on its own-scope-variable predicate.
Abstains: an implicit net (P p17).

### § genTernBoundArmKept626 (`R11U626_BOUNDARMKEPT_OFF`)

The bound half (§ genCaTernaryFoldGenScope22: a target `bindVariable` finds,
`adjustSize(tps, …, true)` at `Bits(tps)`).  A sized literal arm reduces to
itself; `writeCont_assign` installs it as the operand of the cloned ternary,
which is left behind parented at the cont_assign (a tail object).
`adjustSize` leaves a `vpiDecConst` at its own size whatever the target and
does not touch a BIN literal no wider than the target; a HEX or OCT literal
is re-sized in place at the target width (its `invalidValue` tail; V
w1/w4/w8/w32/w64/int x hex4/hex5/hex8/oct6).  An unbased literal goes through
the `vpiUIntConst` arm, which clones it: `UINT:<v & mask>` at the target
width, the literal's span, no parent, and nothing references the clone of the
ternary (V *_unb).  The law emits the whole ternary (that orphan clone) and
installs its selected operand.

Abstains (keeps the law-22 `INT:<v>` mint): a signed literal (V *_sdec8, the
two's-complement arm), a BIN literal wider than the target (truncated in
place: V w4_bin8), an unbased literal into a target wider than 64 bits (V
w72_unb), and any ternary that reads a parameter or an enum constant (V
w32_dec8_pcond against its twin w32_dec8_lcond, which converts):
emitting such a ternary through `emitExpr` mints a stray location-less
`ref_obj` no walk reaches (the base binary leaves the same stray for a kept
gen-scope `P + a`: `stray/x3`, STRICT_EQUAL on both binaries, whose files hold a `ref_obj 'P' 0:0` golden's does not), an object golden does not have.  That
abstention keeps 9 target cases open (r11u22 b07, b08, d18, d20, f04; r11v22
v02, v10, v13; v11u433 vw18); they convert in b3 (an earlier build of this
pass) with the stray as the only extra object.  Next step: stop the generic
`NamedValue` path of `emitExpr` (ExprEmit.cpp, `auto* ref =
s.MakeRef_obj()` before the parameter-fold returns) from minting the ref it
abandons, a byte change in every row that emits such a reference (unreached
objects only).

### § caFoldEncLogSize626 (`R11U626_LOGSIZE_OFF`)

In § caFoldEnc27: `&&` and `||` (`vpiLogAndOp`/`vpiLogOrOp`) and `!`
(`vpiNotOp`) mint `UINT:<0|1>` at one bit in v1.95 (64 in v1.87).  Reaches the
non-ternary unbound fold (§ caNonTernFoldEnc27: N n01-n03, n05, n09, n10),
the ternary arm of § genTernArmReduced626 (T t21-t23, t45) and nothing else
(the module-scope site of caFoldEnc27 reads only an `INT` encoding).

## Grid and coverage

`gen_grid.py <out>` writes the grid: T (52 arm forms, own-scope gen-local
`logic [31:0]`), W (the target's type: 1, 8, 32, 33, 64 bits, int, byte, bit,
a packed struct, an enum x literal / add / logand), P (where the assignment
stands: gen-for, nested, a child instantiated once and twice, an interface,
module body, a bound module variable, a gen-local net, a net declaration
assignment, gen-case, an ancestor's variable, fill arms, a namesake, a signal
condition, an implicit net), V (the bound half: 7 target types x 9 arms, and
nested / untaken / two instances / gen-for / port / net / parameter
condition), N (the non-ternary fold, 14 operators).  202 cells, run in both
modes (`SLFLAGS=-elabuhdm OURFLAGS=--elabuhdm`), pristine against final:

* default mode: 174 STRICT_EQUAL on the final binary (pristine: 25), the same
  174 in the elaborated mode; no cell equal on pristine reads otherwise;
* cells where golden differs from the base: 177; the final binary is equal in
  149 of them; the 28 others are the residues below (each an abstention or
  another cause);
* `idnew.py` (objects the final database has more of than golden and base):
  nothing, in either mode, on every cell whose bytes moved and on all 107
  target cases;
* parent records (`strictcmp.parent.bin --parent 3`): on the two cells equal
  on the base whose bytes moved (T t17, t18) they fall from 2 to 1 (the
  constant now has golden's parent; the typespec record above remains).

Cases that read STRICT_EQUAL went to `tests/probe/r11u626repro/cases/` (158,
each `LAW` naming the laws its trace showed firing, and the clause pairs'
controls); the residues are under `tools/probe/r11u626repro/cases/` (28):

| residue | first differing object | why |
|---|---|---|
| T t08_sdec32 | `ref_typespec` of the literal: golden `work@dut.g`, ours unnamed | signed literal arm (installed) |
| T t24/t25 | golden folds `~` to `UINT` at the operand size, ours keeps the ternary | law-22/23 operator fence |
| T t35 | replication: golden's decompile is the bit string, plus an `int_typespec` | abstention |
| T t39 | golden keeps the ternary | abstention (inside false) |
| T t40/t41/t42, W enum_lit | golden installs the parameter / enum value constant with its typespec | abstention |
| T t43 | cast arm | abstention |
| P p14 (x2) | bound half on a namesake net: golden's literal under the orphan clone | law 22 declines namesakes |
| P p17 | implicit net | abstention |
| V *_sdec8 (7) | signed literal | abstention |
| V w4_bin8, w72_unb | BIN wider than the target, unbased into 72 bits | abstention |
| V w32_dec8_pcond | ternary reads a parameter | abstention (stray ref) |
| V w32_genfor | `(i == 0)` reads the genvar: abstention; the Lhs binding (`vpiActual`) golden has is missing on both binaries | abstention + another cause |
| N n07 | `~8'd0` non-ternary: golden folds `UINT:255` at 8, ours keeps the operation | caNonTernFoldEnc27's fence |
| W st_add/lit/logand | a packed-struct target: golden's elaborated assignment block (another cause); the Rhs constant moved toward golden | another cause |

## Predicted movers (written before the stage runs)

Probe stage: the 55 target conversions above (r11v23 24, r11u23 14, r11v22
13, r11u27 3, r11u22 c02) and this pass's 158 new cases; earlier probe cases
whose bytes move but stay EQUAL (law-23/27 cells with an installed constant,
e.g. r11v23 v02/v05: the constant gains golden's parent).  No regression.

Surelog and uhdm2rtlil suites: none.  The four laws fire only on a
generate-scope cont_assign whose Rhs is a constant-condition ternary or a
foldable operation onto a generate-local target (A, B, net fold), or a bound
target whose ternary reads no parameter and selects a literal (C); the law-25
note records that no corpus generate-scope cont_assign assigns a
generate-local target, and a corpus constant condition reads a parameter.
sv-tests: not run (no target row there, same reasoning); predicted none.

## Sweep

Stages `probe surelog uhdm2rtlil` on the frozen final binary: exit 0.

    probe:      regressions=0 conversions=55 changes=0 only-fresh=158 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

The 55 conversions are exactly the predicted ones (r11u22 c02; r11u23 14;
r11u27 Ua21, Ua22, X05; r11v22 13; r11v23 24); the 158 only-fresh rows are
this pass's cases.  Suites: none, as predicted.

Content scan against the control sweep of the base: 48046 STRICT_EQUAL, 3
RAW_STRICT_EQUAL, 158 ONLY_SWEEP (the new cases); 98 NOT_EQUAL are the 55
probe conversions and 43 suite pairs (four UVM rows of the Surelog suite, the
ibex rows and prim_lfsr_perm of uhdm2rtlil, both modes), 2 STRICT_NOTEQUAL
(ApbSlave, both modes).  Each of those 45 suite pairs, and the RAW Tnoc pair,
rerun with the base and the final binary on the row's own command line in one
checkout: byte-identical (the checkout path in a `__FILE__` string, not
content).  No open row moved.
