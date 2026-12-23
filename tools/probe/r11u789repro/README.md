# Pass 789 (implementer): dimension queries, generate-scope call folds

Base: the pushed head of pass 785 with pass 786 as delivered (786's verifier
laws are not in this base). No independent verifier has run yet.

## Census (step 0)

`census.tsv` holds the first-divergence census of the probe cases that fail
uhdm-cmp on the control sweep of the pushed head before pass 786. It was made
by reading every NOT_EQUAL row of that sweep's probe csv (rows filtered
through `scripts/fence.py`), taking Surelog's golden from the shared golden
cache (`scripts/check_probe.py`'s cache key) and our database from the
control sweep, and reducing each pair with `scripts/census.py`'s first
divergence (golden kind, our kind, first field one side has, side). 386
cases, 121 heads; columns: rank, cases, golden kind, our kind, field, side,
pass directories, examples.

## Laws

### § rqDimArgFold789 (src/ModuleEmit.cpp, `R11U789_RQDIM_OFF`)

A range query that names its dimension, by a second argument (`$high(d, 2)`)
or by element selects (`$high(d[0])`), folds to that dimension's bound.
UHDM's ExprEval bound-query arm lists the operand's dimensions outer to
inner (an array net's or variable's unpacked ranges, then the packed ranges
of its element typespec), strips one per element select, takes the
dimension the second argument reduces to, and hands back the range's own
bound constant. The answer then takes the forms the whole-operand laws
already write: the unlocated size form of § ndaUnpackedQueryFold784 for an
unpacked size `[N]`, the located bound literal for a range, sized to the net
by the net-declaration site of § ndaRangeQueryFold216 and shared with the
port typespec at the generate site of § genScopeRangeQueryFold216.
Grid tests/probe/r11u789repro/cases/D (21 cases), residues in
tools/probe/r11u789repro/cases/D. Clauses: CLAUSES.

It converts tools/probe/v11u784repro/cases/QV x01, x02, x03 (the brief's
targets).

Pass 785's `$bits` / `$high` arm residue (r10vrgg9 x_high, x_left, y_low,
y_right, x_bitsstruct): NOT served. Those are one-argument whole-operand
queries; their remaining difference is the location and sharing of the
constant, and this law only reads the dimension and element forms (the
cells read byte-identical before and after it).

### § genCallFoldUnbound64_789 (src/ModuleEmit.cpp, src/TaskFuncEmit.cpp, `R11U789_GENFOLD64_OFF`)

The generate-scope call fold is writeCont_assign's reduced constant,
parented at the continuous assignment, and only adjustSize sizes it, which
runs when bindVariable finds the left side (a named net or variable of the
module: caLhsAdjustBind106). An element select, or a net declared in the
generate block, binds nothing: the constant keeps the evaluator's 64 bits
and its ref_typespec binds the declared typespec itself (no clone). The
base sized every such fold at the left side's width and cloned the
typespec. Grid tests/probe/r11u789repro/cases/G (g01 to g14: a select, a
net or a variable of a generate-for or generate-if; g08 the bound module
port keeps 32). Only for a function returning a predefined integer type:
one returning a packed vector (`[31:0]`, `logic [3:0]`) onto a variable of
the block reads the variable's width with a typespec clone in golden
(tests/probe r11u717repro/cases/E f06 and its neighbours,
v11u282repro/cases/VL/vl04_ips_rhs_call, v11u608repro/grid/s03_pkg_fn_in_gen),
where the base already agrees. A first form of the law without that
restriction regressed those 12 rows in the gate's probe stage; the gate was
stopped and the restriction added (see Measurements).

### § genvarActualFolds789 (src/ModuleEmit.cpp, `R11U789_GENVARACT_OFF`)

The generate-scope site of § evalFuncValuedActualFolds786's rule: in a
generate block's continuous assignment, evalFunc reduces a genvar actual as
it reduces a literal, so an actual made of genvars, literals and package
parameters binds the formal and a body that selects the formal folds.
Converts 786's s07 (tests/probe/r11u789repro/cases/V/v12_genvar_s07 is its
copy) and moves s33 to uhdm-cmp equal. Grid tests/probe/r11u789repro/cases/V.

## Residues (golden first)

- D d22: `assign o = $high(d, 2)` at module level. Golden the packed bound
  literal, located, with its decompile; ours folds through the base's
  module-site range-query fold, unlocated, no decompile.
- D d15 (`[4'd3:0]`), d25 (`int d [5]`), d26 (`[W-1:0]`): the law abstains.
- G g05: a module-level element-select target. Golden 64 bits; ours the
  return width (another site).
- V v07, v08, v10, v11: a localparam of the block or of the module as the
  actual in the generate scope. Golden folds and also rewrites the
  parameter's value object with the formal's typespec; ours keeps the call
  (the base's answer).
- V v01, v02 and 786's s33: the iteration whose run copies the other arm
  keeps the first iteration's location (uhdm-cmp equal; strict column). The
  location map of § compoundCopiesRhsLoc786 is keyed by the assignment's
  span, which the iterations share.
- tests/probe/v11u196repro/cases/DF/x02 (a defaulted formal in a generate
  loop): still kept by § evalFuncOmittedDefaultKeepsCall196's generate-scope
  arm; golden folds it.
- Head 8's remainder (r11u455 OC oc01, oc07, oc10; r11u460 OB ob01; v11u455
  VB vb01; v11u460 VO vo19): golden binds a wildcard-imported package
  function over the method the class inherits or declares, against IEEE
  1800-2017 8.13, 8.24 and 26.3. Named residues, no law.

## Measurements

- Switch-off identity: with `R11U789_OFF=1` the law binary writes the same
  bytes as the base on every grid cell and every neighbour cell, both views
  (226 runs).
- Neighbour cells (tests/probe r11u784, v11u784, r11u216, v11u216,
  r11u221verify, r11u164, v11u164, r11u785, v11u785; 362 cases, both views):
  byte-identical to the base.
- Mover check before the gate: base and law binary over every probe row
  whose source holds a range query, or a function and a generate
  construct (1929 rows, EQUAL ones included), plus the not-EQUAL rows:
  bytes move in 17 rows; 16 EQUAL rows stay strictly equal (the fold now
  carries its parent; r11u153verify fa g05, r11u204verify V191 fd2,
  r11u434 BD bd24, r11u660 G g15 g27 g28 g29 g48 g49 g51 H h11, r11u712 g
  g03, v11u434 VB vb10, v11u660 G g12 and Q q10, v11u712 o o15) and
  v11u497 k16_genfor_branches moves toward golden (still strict fullname).
- Gate numbers: see the final report.
