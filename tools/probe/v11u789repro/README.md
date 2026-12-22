# Pass 789, verifier (v11u789repro)

Base: the pushed head de3c9e35f0 (passes 769, 771 to 786 and 788 landed; pass
786 as verified).  The implementer's patch was moved onto it by the master
(three-way merge, no conflict); this tree is that patch plus the fixes below.
Cells: `tests/probe/v11u789repro/cases/{A,B,C,U}` (equal on the verified
binary in both views, each with a LAW file) and
`tools/probe/v11u789repro/cases/{A,B,C,U}` (residues and boundary cells).
Every cell was run in both views (default and `--elabuhdm`) with golden,
the base binary and the patched binary, and read by verdict and by object
keys (kind, name, line, parent kind: golden / base / patched).

## Verdicts

| Law | Verdict | What changed |
|---|---|---|
| § rqDimArgFold789 | ACCEPT | nothing; four gaps named (golden folds, the law keeps the base's call) |
| § genCallFoldUnbound64_789 | ACCEPT-WITH-FIX | its return-type clause was the shape of its cells: § genFoldRetKind789v; three places where golden keeps the call (or reduces a cast) and the law's parent added objects: § genFoldCastWrapAbstains789v, § genFoldBasedParamAbstains789v, § genFoldBodyParamAbstains789v; the value under a narrower target: § genFoldUnboundKeepsCallValue789v |
| § genvarActualFolds789 | ACCEPT-WITH-FIX | an explicit cast of a valued actual: § genvarActualCastFolds789v; four gaps named |

## 1. The merge (master's item 1)

- The implementer's 39 equal cases: STRICT_EQUAL in both views on the moved
  binary (`rebased.bin`) and on the verified binary; its residues read as
  its README says (d11 Surelog writes no database; d15, d22, d25, d26, g05,
  v05, v07, v08, v10, v11 the base's bytes; v01, v02 STRICT_NOTEQUAL col).
- tools/probe/v11u784repro QV x01, x02, x03 and tools/probe/r11u786repro S
  s07: CMP_FAIL on the base, STRICT_EQUAL on the patched binary (both views);
  s33 STRICT_NOTEQUAL col (the location residue); v11u196 DF/x02 the base's
  bytes.  Object keys: no key above golden's count, none of golden's lost,
  except the named location key of s33 / v01 / v02 (one constant at the
  first iteration's column: the same object, another location).
- Pass 786 as verified: every case of tests/probe and tools/probe
  r11u786repro and v11u786repro (375 cells) and every neighbour directory of
  item 5 (3645 cells, both views): exit status equal to the base's
  everywhere, byte-identical to the base except the 33 cells the pass moves
  (all toward golden, by keys; table in section 4).
- The three interplay points of 786's verifier laws, new cells: an x / z
  literal actual in a generate scope (U u03 `64'hx6`, u03b `'x`: the call
  kept, the base's bytes: § evalFuncUnknownBitsKeep786v holds at the
  generate site); a compound body in a logic-returning function in a
  generate scope (U u12: STRICT_EQUAL); a wrapped compound value (U u14
  `nn = 2147483647; nn += a + 1`: STRICT_EQUAL).
- `R11U789_OFF=1`: the base's bytes on every cell (section 6).

## 2. Law 1, § rqDimArgFold789 (master's item 2)

Held-out grid tools/probe/v11u789repro/cases/A and tests/probe/v11u789repro/
cases/A (40 cells, both views).  Axes and readings (golden / law):

| axis | cells | golden | law |
|---|---|---|---|
| dimension argument: localparam, sized `2'd2`, unsized based `'d2`, genvar in a generate-for, a parameter onto an unpacked range | a04, a23, a23b, a05, a30 | folds | STRICT_EQUAL |
| dimension argument an expression `1+1` | a01 | folds (UINT 7, located) | keeps the call: GAP |
| two element selects, a variable index | a06, a27 | folds | STRICT_EQUAL |
| part-select operand, struct member, packed-struct element | a07, a08, a09 | keeps the call | keeps (base bytes) |
| element type a typedef `e_t d [5]` | a10 | folds at the typedef's range | keeps: GAP |
| ascending packed / descending unpacked, `$low`, `$left` | a11, a11b | folds | STRICT_EQUAL |
| negative bound `[3:-4]`: `$high` / `$low` | a12b / a12 | folds / folds INT:-4 | STRICT_EQUAL / keeps: GAP |
| a bare parameter bound `[W:0]` | a13 | folds at the parameter's constant | keeps: GAP |
| net width 4, 1, 32, 64, signed 8 | a15, a15b, a15c, a15d, a15e | folds sized to the net | STRICT_EQUAL |
| an int / logic variable initializer | a15f, a16 | keeps the call | keeps (another site); a16w its net twin folds |
| generate-if net declaration, generate-if assignment to the port, block-local array, element select onto an element select | a18, a18b, a19, a19b | folds | STRICT_EQUAL |
| `$increment(d, 2)`, `$dimensions(d)` | a20, a20b | not the law's | base bytes |
| module instantiated twice in a generate-for | a21 | folds | STRICT_EQUAL |
| `$right` / `$left` of a size `[5]` | a24, a24b | size form | STRICT_EQUAL |
| a wire array, a bit variable with two packed dims, scalar elements | a28, a29, a33 | folds | STRICT_EQUAL |
| sized unpacked bound `[2'd1:4]` | a32 | the range's own constant | abstains (base bytes) |
| two queries in a generate-for | a31 | folds | STRICT_EQUAL |

Coverage: of the 33 cells where golden folds, the law reproduces 29 (the 4
gaps a01, a10, a12, a13 keep the base's call; no cell moves away).  The
master's y01: STRICT_EQUAL in both views (CMP_FAIL on the base), no key
above golden's.  Verdict ACCEPT.

## 3. Laws 2 and 3 (master's item 3)

### § genCallFoldUnbound64_789 and the fixes

Held-out grid tools/probe/v11u789repro/cases/B and tests/probe/v11u789repro/
cases/B (60 cells).  The return-type axis, `assign o[i] = f(i)` in a
generate-for, golden's fold:

| return type | cells | golden size | typespec | moved/abstained |
|---|---|---|---|---|
| int, integer, longint, shortint, byte, int unsigned | b12, b01, b02, b03, b04, b09 | 64 | the declared one | the implementer's law |
| typedef of int | b13 | 64 | shared | the law; residue: the typedef's position in the tail (STRICT_NOTEQUAL depth) |
| bit [31:0], bit [63:0], bit signed [7:0], bit | b08, b11, b43, b05 | 64 | the declared one | § genFoldRetKind789v (b05: golden keeps the untruncated value 2 of a `bit` return: residue) |
| enum of int, enum of logic [3:0] | b14, b41 | 64 | the declared one | § genFoldRetKind789v; residue: golden writes no decompile |
| logic, logic [7:0], reg [7:0], implicit [7:0], logic [3:0], typedef logic [7:0], logic signed [31:0], logic signed [7:0] | b06, b07, b42, b53, b18, b49, b10, b52 | the RETURN width (1, 8, 4, 32), the value masked to it (b52: UINT:251) | a clone, as the base | § genFoldRetKind789v |
| two-state packed struct | b47 | equal on the base | | abstains |

So the implementer's clause "only for a function returning a predefined
integer type" was the shape of its cells: the pair b08 `bit [31:0]` / b15
`logic [31:0]` (the two sources differ in `bit` / `logic` alone) shows
golden's boundary is the logic vector: 64 against 32.  And its description
of the 12 regressions ("golden the variable's width") was not golden's rule:
b16 (`logic [3:0]` onto a block variable of 8 bits) and b45 (onto a block
net of 8 bits) read 4 in golden, the return width; the regressed cells hold a
variable as wide as the return type.  The left-side axis (int return):

| left side | cells | golden | verified |
|---|---|---|---|
| element select of a module port / module variable / block variable array | g01, b21, b22 | 64 | STRICT_EQUAL |
| part-select of a port, concatenation, block net of 16 bits, block variable of 8 bits | b23, b25, b27, b19, b20, b40 | 64 | STRICT_EQUAL |
| bit select of a 2-bit port | b26 | 64, the untruncated values 1, 2 | § genFoldUnboundKeepsCallValue789v (`R11V789_CALLVAL_OFF`): the implementer's fold kept the target-truncated 0, 1; STRICT_EQUAL |
| whole module variable (bound) in a generate-if, the port (bound) | b24, b50, g08 | the target's width | STRICT_EQUAL |
| logic [7:0] / bit [31:0] return onto a 16-bit port (bound) | b44, b51 | 16, parented at the cont_assign | STRICT_EQUAL |
| a block net's declaration assignment `wire [15:0] w = f(i)` | c03 | folds, 16 bits, a clone | neither binary folds: another site (residue) |

Generate construct and actual axes: generate-case b28, generate-if nested in
a generate-for b29, unnamed generate-if b30, `i + 1` b31, a package function
b32, three iterations with two calls b33, a sized literal b37, a negative
result b39: STRICT_EQUAL.  A module instantiated in a generate-for with its
parameter overridden by the genvar (b34): golden INT, ours UINT (the flow
kind, a residue of § callFoldFlowKind660), size moved to golden's 64.

Breaks found and fixed (each a cell where the patched database held
objects neither golden nor the base has):

- b36 `parameter int Q = 'd3`, `assign o[i] = f(Q)`: golden KEEPS the call;
  the base folds it (its residue); the law's parent made the elaborated
  view keep the other emission's cont_assign, generate scope and
  gen_scope_array (8 objects).  b58 (bound), b59 (`32'd3`), b60 (`i + Q`):
  the same.  § genFoldBasedParamAbstains789v (`R11V789_BASEDPARAM_OFF`):
  the law abstains when an actual reads a module parameter declared with a
  based or sized literal; pair b35 (`Q = 3`: golden folds at 64) / b36.
- b55 `assign o[i] = int'(f(i))`: golden's elaborated Rhs is the reduced
  cast, located at the cast, with no parent and no typespec; the law's
  parent added the same chain.  § genFoldCastWrapAbstains789v
  (`R11V789_CASTWRAP_OFF`): the law abstains on a cast-wrapped call.
- v11u717 E e03, e05, e08, e11, l05 and r11u717 E j04, k06 (neighbour
  cells of pass 717, CMP_FAIL on every binary): golden keeps the call of a
  function whose body reads a parameter by its simple name under a select
  (`P[1]`, an imported `PK[1]`), in a condition (`if (Q)`) or inside a
  loop; the base folds it; once § genFoldRetKind789v reached the `[31:0]`
  return, the elaborated view gained 30 objects (e03: golden 361, base 367,
  then 397).  § genFoldBodyParamAbstains789v (`R11V789_BODYPARAM_OFF`): the
  law abstains there; the base's bytes come back.  Pair b67 (`pk::PK[1]`,
  golden folds) / b68 (imported `PK[1]`, golden keeps); b63 `a + pk::PW`
  folds (STRICT_EQUAL), b62 `a + W` keeps on every binary.  Not an
  abstention: v11u287 VM ml_genscope_mul (`r = a * N`: golden folds,
  STRICT_EQUAL under the law).  Gap: v11u717 E e14 (the read sits in a loop
  that never runs; golden folds, the law keeps the base's answer).
- The chain itself is golden's where golden folds through evalFunc: golden's
  elaborated fold is parented at the cont_assign of the emission it was
  cloned from (r11u434 BD bd24, every grid B cell: golden and the patched
  binary hold the same tail chain).  A first fix of mine re-parented the
  fold at the reached cont_assign; it moved bd24 away from golden and was
  dropped before any gate.

The master's y02 FINDING (int_typespec 8:22 under ref_typespec: golden 3 /
base 2 / patched 1): cells C c01 to c04 split it.  c01 (the element-select
fold of a package-parameter actual in the generate-if, alone): golden has NO
clone, the patched binary none (STRICT_EQUAL; the base had one).  c02 (c01
beside `q = f(4)` onto the port): golden one clone (the bound fold), patched
one (STRICT_EQUAL).  c03 (the block net's declaration assignment
`wire [15:0] w = f(i)` of two iterations): golden folds with one clone per
iteration, neither binary folds (the base's bytes).  So golden's 3 = 1
(bound `q = f(4)`) + 2 (the declaration assignment); the clause holds, the
base's second clone was a surplus, and the missing two belong to the
declaration-assignment site: a named residue (c03), not this law.

### § genvarActualFolds789 and § genvarActualCastFolds789v

Grid tools/probe/v11u789repro/cases/U and tests/probe/v11u789repro/cases/U
(the selecting body `nn += ((a[1] != 0) ? 1 : 0)`), golden / verified:

| actual | cells | golden | verified |
|---|---|---|---|
| `-i`, `i << 1`, `i * 3` (three iterations), two formals `f(i, 5)`, `pk::PP + i` | u04, u05, u16, u17, u07 | folds | folds; STRICT_NOTEQUAL col / file: the location residue of v01 / v02 |
| the genvar of a generate-for in a nested generate-if, onto a block variable, in a generate-if with a package parameter | u08, u11, u13 | folds | STRICT_EQUAL |
| `64'(i)`, `64'(6)` | u10, u24 | folds | § genvarActualCastFolds789v: STRICT_EQUAL |
| `64'(Q)`, `$clog2(Q + 2)`, `Q`, `i ? Q : 3` with Q `'d4` | u20, u21, u22, u19 | keeps (u19: iteration 0 folds, the condition is false and Q never read) | keeps |
| `Q` with Q `4` (typed / untyped), `i + Q` | u01, u15, u02 | folds and rewrites Q's typespec / keeps | keeps: GAP (u01, u15), as the implementer's localparam abstention |
| `i ? 2 : 3`, `i ? Q : 3` with Q `4` | u06, u23 | folds | keeps: GAP |
| `$clog2(i + 2)` | u09 | folds | keeps: GAP |
| a sub-module's parameter overridden by the genvar | u18 | folds | keeps: GAP |
| `64'hx6`, `'x` | u03, u03b | keeps | keeps (786's x/z rule) |

## 4. The EQUAL rows whose bytes move (master's item 4)

Seventeen EQUAL rows of the committed probe baseline change bytes (the
implementer's sixteen and tests/probe/v11u786repro/cases/B/s_gen_if, a case
of 786's verifier its base did not hold).  In every one the default view's
dump moves to golden's lines (the fold's `vpiParent: cont_assign`, two lines
per fold: gn=0 after, gp=2 before; V191 fd2 6 -> 4), and in the elaborated
view the tail gains golden's own chain of the clone source (cont_assign,
gen_scope, gen_scope_array: golden holds it, e.g. bd24 g=1 / p=0 / n=1
tail cont_assigns), so the comparators' fields do not move and every
moved field is golden's.

## 5. Neighbours (master's item 5)

3645 cells of passes 164, 196, 204, 216, 221, 282, 287, 497, 539, 608, 646,
660, 717, 784, 785, 786 and their verifiers, both views: the same exit
status as the base everywhere; byte-identical except 33 cells, every one
toward golden by keys (no key above golden's and the base's count except
the named location key of s33 / v01 / v02 / k16).  Pass 785's nine-case
`$bits` / `$high` residue keeps its bytes.  The 2997 further probe cases
holding a range query or a function in a generate construct: byte-identical
except the 17 EQUAL rows above and the pass's own cases.

## 6. Switch-off identity

6795 cells (the pass's own cases, the implementer's, the neighbour
directories of item 5 and the 2997 further probe cases), both views,
against the verified binary: `R11U789_OFF=1` gives the base's bytes on
every cell (0 differ); `R11V789_OFF=1` gives the implementer's (moved)
binary's bytes on every cell (0 differ).  Exit statuses equal everywhere
(seven slang rejections and two rc 4 on every binary).

## 7. Gate

Prediction, written before the gate: the probe stage converts no baseline
row except possibly rows of the pass's fresh cases (new rows); every EQUAL
row stays EQUAL (the 17 above, r11u717 E f06 / i02 / i04 / i05 / i06 /
j03 / j06 / j12 / k02 / k04 / k05, v11u717 E l06 / l07 / l10, v11u729 J
l06, v11u553 B b20, v11u282 VL vl04, v11u608 s03, r11u712 g03, v11u712
o15 change bytes and stay equal).  The Surelog, uhdm2rtlil and sv-tests
stages: no row changes status (the laws reach a range query naming a
dimension and a function call in a generate scope; no open suite row was
found whose first divergence is either).

Gate on the verified binary, stages probe, surelog, uhdm2rtlil, svtests,
exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=122 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

The 122 fresh rows are the two passes' new cases.  As predicted: no
baseline row moves.

## 8. Content scan

`scripts/content_scan.sh` of the gate against the control sweep of the
base (strict comparator), 61957 pairs: 61832 STRICT_EQUAL, 2
RAW_STRICT_EQUAL (bytes only), 122 ONLY_SWEEP (the fresh cases), 1
NOT_EQUAL: tests/probe/v11u497repro/cases/k16_genfor_branches (STRICT_NOTEQUAL
fullname on both binaries; its fold moves to golden's 64 bits and parent,
by keys toward golden, the location key of the 786 map its residue).  No
suite row's content moves.

## Residues (first differing object, golden first)

- A a01 (expression dimension argument), a10 (typedef element type), a12
  (`$low` of a negative bound: golden INT:-4 located), a13 (bare parameter
  bound): golden folds, the law keeps the base's call.
- B b05: a `bit` return; golden keeps the untruncated value UINT:2 where
  slang's call value is 0.
- B b13: typedef of int; the typedef's int_typespec sits elsewhere in the
  tail (STRICT_NOTEQUAL depth).
- B b14, b41: an enum return; golden's fold has no decompile.
- B b34, b35, b38: golden INT, ours UINT (the flow kind).
- B b36, b58, b59, b60: golden keeps the call of a based-parameter actual;
  the base folds it (the law abstains there).
- B b55, b56: a cast-wrapped call: golden reduces the cast (elaborated) or
  keeps it (default); the base folds the call (the law abstains).
- B b65: a based package parameter read in the body: golden INT, ours
  UINT (the flow kind).
- B b67, b68, b69: an imported or qualified package parameter: other
  divergences of the base (the package's import), the fold itself golden's
  (b67, b69) or the base's keep (b68).
- v11u717 E e14: a parameter read in a loop that never runs; golden folds,
  § genFoldBodyParamAbstains789v keeps the base's answer.
- B b61: a module-level call of a based parameter (another site, base bytes).
- C c03: a generate block net's declaration assignment folds in golden (16
  bits, a typespec clone per iteration); neither binary folds.
- U u01, u15 (unsized module parameter), u06, u23 (a conditional), u09 (a
  system function), u18 (an overridden sub-module parameter): golden folds,
  the law keeps.
- U u04, u05, u07, u16, u17 (and the implementer's v01, v02, s33): the
  iteration that takes the other arm keeps the first iteration's location.

## Surelog bugs

None new.  Seen and not filed: golden keeps the untruncated value of a
`bit` function (B b05: `return a + 1` of a `bit` return is 2), against
IEEE 1800-2017 13.4.1 (the return value takes the function's type).

## Landing check (master, land-change 1a)

The verifier's base was the head before passes 787, 790, 792 and
791 landed. The verified patch was moved onto the head that holds
them: src/ModuleEmit.cpp and src/TaskFuncEmit.cpp merge without
conflict; in src/law/LawState.h the pass's state block and the
blocks of passes 787 and 792 were all appended at the file's end:
both kept, this pass's last. The landing check judges the moved
form. On the landing binary, against the landing binary of the
head, both modes, every run of our binary exits 0:

- The 122 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  y01 and y02 of the verifier's report). z01 (bound queries with a
  dimension argument and of element selects, on ports with packed
  and unpacked dimensions, in the module and in a generate
  scope): from failing `uhdm-cmp` to STRICT_EQUAL in both modes.
  z02 (a generate scope's calls of a package function onto an
  element select, a block net and the module's port): fails
  `uhdm-cmp` before and after, nearer to golden; it holds one
  clone of the return typespec under a folded constant where
  golden holds three and the head two: the head's second clone
  was a surplus at a fold golden writes without one (the
  verifier's cell c01), and golden's other two come from the
  block net's declaration assignment, which neither binary folds
  (the residue c03).
- One older held-out cell changes bytes (pass 784's `landing/z02`:
  bound queries of unpacked arrays in net declaration
  assignments): it fails `uhdm-cmp` before and after and moves
  toward golden, nothing lost, nothing above golden's count.
- 115 further held-out cells of passes 745 to 792 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage, no conversion (the pass's target cases were new cases): its
122 cases are fresh and EQUAL; no row of the probe, Surelog,
uhdm2rtlil, downstream and sv-tests stages changes status.

Content scan against the head's sweep: beside the pass's cases, 30
equal probe cases change bytes and read equal, and the open case
v11u497repro k16_genfor_branches moves toward golden (the
verifier's reading by keys). 27 of the 30 are named in the two
READMEs (the seventeen of section 4 and ten of the prediction's
list). The other three (r11u539repro FL l11_genscope, r11u660repro
G g62_genif_logicret_sub, v11u784repro DV v26_loop_gen_if) were run
on the two landing binaries against golden in both modes: the same
move as the seventeen (the fold gains golden's `vpiParent`, the
elaborated view golden's tail chain), dump-line distance to golden
2 to 0 or 22 to 20 in the default mode and 28 to 0 in the
elaborated mode, nothing above golden's count. No suite database
moves.
