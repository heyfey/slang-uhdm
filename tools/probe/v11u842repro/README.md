# Pass 842, verifier (v11u842repro)

Base: the pushed head 92a1a11b96 with pass 842 merged (the master's
`git apply -3`, clean; the merged build is the implementer's binary,
same md5). Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3;
RHS, `+`, `>` = ours. Cells are judged in both views (parse and
`-elabuhdm` / `--elabuhdm`), base binary (the build of the base) against
the implementer's binary against the verified binary, by verdict, by the
object list (`idnew.py` with `idlist23`: keys the pass has more of than
both golden and the base) and by objects at their place
(`tools/probe/v11u828repro/bin/placed.py`: added past golden, removed
where golden has it).

## Verdict

| law | verdict | the change |
|---|---|---|
| § macroBodyDeclOrder842 | ACCEPT-WITH-FIX | two verifier fixes: the order inside a nested expansion, and the same order at the function body's second-item anchor |
| § castReducesOperand842 | ACCEPT | none; one clause of the implementer's table restated (its pair varied two things) |
| § untypedNoTsOvLitEnc842 | ACCEPT | none; five gaps named as abstentions |

One line per law (golden's sites against the law's):

- § macroBodyDeclOrder842, the mechanism (the place of what a macro body
  declares is the place of its use in the expanded text): golden shows
  it at 19 cells of the held-out grid (13 lists ordered by
  `srcOrderLess`, 6 function and task bodies whose begin anchors at the
  second item); the implementer's law reached 12 (m16 in part, the 6
  body anchors not at all: that sort compares raw locations), the
  verified law reaches all 19. Written once: `srcOrderLess` for the
  lists, and the two anchor sorts now call `srcOrderLess` when an item
  is a macro location. macroArgParamOrder404's arm is not reached
  while the law is on (every macro-argument location is a macro location
  and takes the new branch first); it is the switch-off path, not a
  second rule: its 56 probe cases (r11u404repro, v11u404repro) keep
  their bytes in both views.
- § castReducesOperand842, the mechanism (Surelog's reducer enters a
  written cast and `$signed`, `$unsigned`, `$clog2`, UHDM
  templates/ExprEval.cpp:6160-6166, 6875-6927: no other system call
  reduces its argument there): golden shows the bare clone at 32 cells of
  the held-out grid, the law reaches 32 (26 equal, 6 moved toward golden
  and left by other mechanisms). Written once, in `srlgOperandsOf49`; its
  three users (the classifier `srlgIsOp49`, the operand scan, the
  whole-fold harvest) read the same answer.
- § untypedNoTsOvLitEnc842, the site (the override render of
  `emitParameters`): golden keeps the literal's own value at 27 cells
  of the held-out grid, the law reaches 27; golden does the same at 3
  more cells the law does not reach (a negated literal, an operation, a
  hop through a parent's parameter: named gaps). The encoding of a
  literal override of a parameter with no typespec is decided in one
  place now (the `ovEnc8` arm without `srlgAdjustSize`); the size step
  of untypedOvValueSize615 still abstains on such a parameter
  (`noParamTypespec`), so the two do not write the same field twice.

## 1. The merge reproduced

- Implementer's 46 gate cases and 6 residue cells, both views, base
  binary against the merged binary: the implementer's table exactly (the
  4 P, 9 L and 9 O conversions; l03, l09, l10, l19, o10, o15 the base's
  bytes; o12 equal before and after with other bytes). Every run exits 0
  (ours, `uhdm-dump`, both comparators).
- The 12 targets (each row's `cmds.txt` of the control base837, both
  modes, against the cached golden; keys by `idlist23` without the
  place, golden-only/ours-only):

| row | base | pass | first difference left |
|---|---|---|---|
| slang_issues/issue_972 | NOT_EQUAL, 0/0 | STRICT_EQUAL both modes | none |
| yosys_issues/issue_4413 | NOT_EQUAL, 4/0 | STRICT_EQUAL both modes | none |
| yosys_issues/issue_604 | NOT_EQUAL, 0/0 | STRICT_EQUAL both modes | none |
| sv_elab_issues/issue_38 | NOT_EQUAL, 0/0 | the base's bytes | the localparam's constant INT:0 in golden, UINT:0 ours |
| sv_elab_issues/issue_191 r35 | NOT_EQUAL, 8/7 | the base's bytes | the design's class listing |
| sv_elab_issues/issue_289 | NOT_EQUAL, 8/7 | the base's bytes | the same |
| yosys_issues/issue_2212 | NOT_EQUAL, 41/0 | the base's bytes | the self-instantiating module as a top |
| yosys_issues/issue_3960 | NOT_EQUAL, 4/0 | the base's bytes | the elaboration task in a generate region |
| sv_elab_issues/issue_67 | NOT_EQUAL, 36/0 | the base's bytes | the instance's ports and nets |
| sv_elab_issues/issue_240 h0 | NOT_EQUAL, 1/0 | the base's bytes | the attribute of a generate-block array |
| slang_issues/issue_1152 | NOT_EQUAL, 15/11 | the base's bytes | an interface-array port typespec |
| yosys_issues/issue_3618 | NOT_EQUAL, 1/8 | the base's bytes | the nested call's typespec and fold |

  The verified binary writes the implementer's bytes on all 24
  row-modes.
- Switch-off identity, by bytes, both views, on all 222 cells of the
  pass (the implementer's 52, the verifier's 164, the master's y01 to
  y06): `R11U842_OFF=1` gives the base's bytes on 444 of 444;
  `R11V842_OFF=1` gives the implementer's on 444 of 444;
  `R11U842_MACROBODYORDER_OFF` the base's on all 122 macro cells,
  `R11U842_CASTREDUCEOP_OFF` on all 186 cast cells (with the moved
  probe cases), `R11U842_NOTSOVENC_OFF` on all 132 override cells (with
  y06 and v11u615 DF d10, d11); `R11V842_NESTEDMACRO_OFF` moves only
  m16, `R11V842_BODYANCHORORDER_OFF` only the six anchor cells.

## 2. Generality: the master's cells and the held-out grids

The master's y01 to y06 (base / implementer / verified):

| cell | view | base | implementer | verified |
|---|---|---|---|---|
| y01, y02, y03 | both | STRICT_EQUAL | the same bytes | the same bytes |
| y04 | parse | STRICT_NOTEQUAL line, by place 5/5 | the base's bytes | STRICT_EQUAL, 0/0 |
| y04 | elab | STRICT_NOTEQUAL line, 10/10 | the base's bytes | STRICT_EQUAL, 0/0 |
| y05 | parse | CMP_FAIL, 0/2 | the base's bytes | the base's bytes |
| y05 | elab | CMP_FAIL, 0/2 | the base's bytes | the base's bytes |
| y06 | parse | CMP_FAIL, 12/12, 284 dump lines | 266 lines, 12/12 | the implementer's bytes |
| y06 | elab | CMP_FAIL, 4/2, 794 lines | 776 lines, 4/2 | the implementer's bytes |

- y04: every macro in it declares its names from macro ARGUMENTS
  (`P1(n, v)`, `TWO(a, b)`, `LP(n, v)`, `TD(n, w)`, `VAR(n)`), which
  macroArgParamOrder404 already ordered; the 5/5 objects are the
  function `f`'s `begin` (golden 25:5-25:19, the return statement; ours
  24:5-24:27, the macro's declaration) with its subtree. The begin
  anchors at the body's SECOND item, and our two anchor sorts
  (StmtEmit.cpp, TaskFuncEmit.cpp) compared raw locations, so a
  macro-buffer item sorted after every file item: the law's rule at a
  site `srcOrderLess` did not order. Fixed (§ bodyAnchorMacroOrder842v
  below); y04 is STRICT_EQUAL in both views.
- y05: the law reaches none of the fifteen because 13 of the right
  sides fold whole, and the base's whole-fold harvest already reads
  every parameter of a folding right side (so S and M, the two
  parameters with a range, were already typed as golden); the two that
  do not fold stop at a net (`$signed(S) + a`, golden's boundary,
  C/c11) or read only N (`16'(a) + 16'(N)`, whose int value takes no
  visible clone). The CMP_FAIL is a port range folded in a
  multi-name output declaration; the 2 objects only ours are the folded
  constants of `signed'(S)` and `16'(M)` at their continuous
  assignments (golden keeps S's own constant at 6:78 and another
  decompile for M): a cast of a bare parameter folded at a continuous
  assignment, another mechanism.
- y06: right now (both): u9 `.Q(3'b101)` and u10 positional `2'b11`
  over `Q = 4'd1`, u11 `.S(8'h3c)` over a replication. Left: u12.l0's Q
  through mid's B (golden keeps 8'h20 through the hop: the gap of o15 and
  B/b03), g[i].v's `.Q(i)` (a genvar: golden size 64, ours 32: B/b08),
  and the folded continuous assignments of u5 (`-4'sd3`) and u7
  (`4'b1x0z`), both on P, whose default `0` gives an int typespec (not
  the law's predicate). The forms the master names, on a parameter with
  no typespec (grid A, B): signed (a01, a09, a21) right, x and z (a03)
  and a string (a08) already right on the base, positional (b01), two
  levels (b04) and a generate loop (b07) right, a defparam (b02) a
  boundary: golden writes UINT at size 4, not the literal's base.

Held-out grids (the verifier's, built from the construct's axes; all
under tests/probe/v11u842repro/cases when equal in both views, else
tools/probe/v11u842repro/cases):

| grid | axes | cells |
|---|---|---|
| M | a macro body declaring parameters, localparams, typedefs, nets, variables, functions, instances, genvars, an import, ports, modules; in a port list (middle, first), a module, a package, an interface, the compilation unit, a class, a function, a task, a named block, a generate block; a macro in a macro, two on one line, across two lines, between declarations on one line, a pasted name, an argument and a body together; plain twins | 43 |
| C | the cast's form (size, signed', unsigned', a cast of a cast, `$signed`, `$unsigned`, `$clog2`, `$countones`, `$bits`) and its place in the operation (alone, first, after a bit-select, before a net, inside a concatenation, a unary, a shift), the operand (an add, a sub, a mul, a ternary with a folding and a non-folding condition, a part-select) | 29 |
| W | where the cast stands (a net declaration assignment, `always_comb`, a port actual, a function return, an interface, a generate loop, an instance in a generate loop) and the parameter (overridden, a port-list default, a package's, `bit`, signed, untyped unsized, untyped ranged, two parameters) | 15 |
| F | right sides that fold whole (a cast of a local call, of a part-select, of a bit-select operation, of an XNOR, casts on both sides, a local call of a cast) | 17 |
| A | the actual's literal form (signed, negative, x/z, `?`, underscores, upper-case base, unsized, unbased, plain, string, 1 bit, 32, 64, 68 bits, octal, a macro, parenthesized, an operation) | 22 |
| B, D, E | the way to override (positional, defparam, through a parent's parameter, two levels, generate-if, generate loop, a genvar, two instances, an interface); the default's form (string, unsized, `$clog2`, a parameter, a ternary, signed, unbased, a concatenation, hex, a shift); the declared type (signed, ranged, logic, integer) | 26 |

What every cell shares, and the cell that flips it: one file (no
`include`; the macros are defined in the same file: not flipped, the
order of buffers across files is `srcOrderLess`'s older rank rule and
untouched), `--nobuiltin` without `--single-unit` (the 12 targets and
the gate's suite rows run `--single-unit`), names that differ in every
cell of a pair, the overridden parameter read in a select (`M[in]`, as
the implementer's; B/b09 reads it in an interface), the cast's
parameter a `localparam logic [7:0]` (flipped by W/w05-w09, w13, w14).

Coverage (cells golden shows the rule at, against the cells the law
reaches): macro order 19/19 with the fixes (12/19 before them), the cast
32/32, the override 27/30 (the three gaps named).

### The verifier's fixes

- § nestedMacroDeclOrder842v (`R11V842_NESTEDMACRO_OFF`,
  `srcOrderLess`): two locations of one expansion, one of them inside a
  macro used in the body (`define OUT X; `IN Z;`), were compared across
  the two macro buffers, so Z came before I; each location is now
  walked out to the file one expansion at a time and the walks are
  compared from the outside in. Pair: M/m16_macro_in_macro (CMP_FAIL on
  the base and on the implementer's binary, STRICT_EQUAL) against
  M/m16p_macro_in_macro_plain (equal throughout).
- § bodyAnchorMacroOrder842v (`R11V842_BODYANCHORORDER_OFF`, the two
  second-item anchor sorts in StmtEmit.cpp and TaskFuncEmit.cpp; off
  with `R11U842_MACROBODYORDER_OFF` too): when an item of the body is a
  macro location, the items are sorted by `srcOrderLess`. Pairs: M/m28
  against m28p (macro first in a function), m29 against m29p (between
  two declarations), m30 against m30p (a task), y04; m07 and m07b
  (called functions) move to the plain twins' residue.

## 3. The batch rows

Icarus/ivltests/ptest011.v converts on the verified binary as on the
implementer's (default mode run: STRICT_EQUAL, 530 objects). The
nearest rows of the brief's list whose sources override a parameter
(YosysTests/simple/hierarchy, hierarchy_error, hierarchy_huge,
Verilator/t_gen_defparam, t_math_width, t_param_long,
t_param_wide_io): the pass leaves the base's bytes on all seven, and
none is the law's rule at a form it misses: hierarchy* and
t_param_wide_io first differ at a port range constant, t_math_width at a
ranged parameter `[3:0] A_W4 = A_ONE` over `A_ONE = '1` (golden UINT:15,
ours `'b1`: a hop from an unbased literal, ranged), t_gen_defparam at a
defparam of an int-typed parameter inside a generate block (golden
keeps the default 10), t_param_long at a `[255:0]` parameter's
decompile: each a parameter with a typespec, outside the predicate.

## 4. Objects by place, the moved probe cases

On all 223 cells (446 cell-views; 2 views of C/c24 do not count:
Surelog rejects `type(A)'(...)` with a syntax error, SNT:PA0207):
added past golden 0, removed where golden has it 0, new object keys 0;
every run exits 0 (ours, `uhdm-dump`, `uhdm-cmp`, the strict
comparator): no cell dies; no cell equal on the base reads otherwise.

- O/o12 and v11u615 DF/d10, d11: equal before and after with other
  bytes. Their dumps are identical to the base's line for line (the
  database is 10 bytes shorter on d10): the reached content did not
  move; the override is now written by this law's arm instead of the
  base's fallback, with the same value.
- r10earl_repro/ve: CMP_FAIL to STRICT_EQUAL in both views.
- r11u585 UC/u11, u33, v11u585 UC/c15, c68, c69: parse view
  STRICT_NOTEQUAL `file` to `type`, by place 0/3 before and after, the
  golden-versus-ours diff 31 lines to 18; elaborated view CMP_FAIL
  before and after, 61-80 lines to 48-67, by place unchanged (4-7 only
  golden's, 1 only ours): each a subset of the base's diff, nothing
  added.

## 5. The neighbours

Every probe case of the passes whose laws stand at the pass's sites or
read what it changes (404, 49, earl49, earl, 140, 145, 146, 232, 276,
427, 503, 520, 536, 557, 615, 779, 827, 837, 8, 585; implementer and
verifier directories; 2019 cases), base against verified, byte for
byte, both views: 2011 identical, 8 moved (ve, the five UC cases, DF
d10 and d11; read above). Cells right before and wrong after: 0.

## 6. The rows left

- sv_elab_issues/issue_38: golden types the value of a subtraction INT
  and a ternary hands its chosen branch's constant on unchanged:
  `localparam integer NB = N == 1 ? 0 : $clog2(N)-1` reads INT:0
  (R/r01), without the `-1` UINT:1 (r02); ours writes UINT:0 for the
  `integer` ternary (r01) where the subtraction alone is INT (r04).
- yosys_issues/issue_3960: golden writes an elaboration system task
  (`$info`) as a sys_task_call of the module (R/r06, 2 keys ours lacks),
  and a generate region that holds only such a task as a gen_region
  besides (r05, 4 keys); ours writes neither.
- yosys_issues/issue_2212: slang's limit. slang selects as tops only
  definitions no instance names, and `assert_always` instantiates
  itself, so slang's root has no instance of it and no body to walk;
  Surelog does not count a self-instantiation and lists it as a second
  top.

## Residues

Under tools/probe/v11u842repro/cases (35 cells) and the implementer's 6:
the cast (w01, w03: golden substitutes the parameter inside the cast at
a net declaration assignment and a port actual; w10: a generate loop;
w12: the interface's other field; f01-f04, f08, f10, f12: folds of
casts and calls, the typespec now golden's), the override (a02, a14:
expression actuals; a06, a15: unsized and unbased actuals; b02:
defparam; b03: the hop; b08: a genvar; b09: the interface; d02: pass
837's typespec of an unsized default), the order (m04: the interface's
continuous assignment; m07, m07b and their plain twins: the called
function's fold; m12 and its plain twin: functions), C/c13 (`$bits` of
an operation, another field), R/r01-r07 (the rows left).

## Surelog bugs

None found. C/c24 (kept out of both trees): Surelog rejects
`type(A)'(A + b)` with `[SNT:PA0207] Syntax error: unexpected '('`, slang
accepts it; IEEE 1800-2017 A.2.2.1 `casting_type ::= simple_type |
constant_primary | signing | string | const` names no type reference,
so the rejection is not a Surelog bug.

## Prediction for the gate (written before it runs)

Stages probe surelog uhdm2rtlil svtests on the verified binary, base
92a1a11b96 (its baselines hold pass 837's promotions): exit 0,
regressions=0 in every stage; probe conversions=1
(r10earl_repro/ve), changes=5 (r11u585 UC u11, u33; v11u585 UC c15,
c68, c69), the fresh cases of this pass (46 + 129 = 175) only-fresh;
surelog conversions=2 (Icarus/ivltests/ptest011.v, both modes);
uhdm2rtlil conversions=6 (issue_972, issue_4413, issue_604, both
modes); svtests regressions=0 conversions=0 changes=0.

## The gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (law index current): exit 0, the prediction exactly.

- probe: `regressions=0 conversions=1 changes=5 only-fresh=175
  only-committed=0`; the conversion r10earl_repro/ve, the changes the
  five UC cases (`differ:file(5)` to `differ:type(1)`).
- surelog: `regressions=0 conversions=2 changes=0`:
  Icarus/ivltests/ptest011.v, default and testflags.
- uhdm2rtlil: `regressions=0 conversions=6 changes=0`: issue_972,
  issue_4413, issue_604, both modes.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1952 of 2346).

## The content scan

The gate's databases against the control base837
(`scripts/content_scan.sh`): 73483 pairs differ in bytes, 73292 of them
STRICT_EQUAL (ids), 175 ONLY_SWEEP (the pass's fresh cases, all under
r11u842repro and v11u842repro), content moved on 14 rows besides:
the gate's movers and no other: r10earl_repro/ve, the five UC cases,
ptest011.v in both modes, issue_972, issue_4413 and issue_604 in both
modes. Two RAW_STRICT_EQUAL pairs (r11u123canon arms/t07_nested_struct_dag16
and the sv-tests Tnoc row) are read by the raw walk only; t07's bytes are
the same on the base binary and the verified one in both views, so its
pair is the control's run, not this pass; both rows read the same way in
the scans of the other passes of this round.

## Landing check (master, land-change 1a)

The verified patch applied on the head beside pass 840 as verified (the
merge was clean, and the four sources and the 429 new files read as in
the verifier's tree). The tree's build is the landing binary. Base
binary: the build of the head with pass 840.

- 227 held-out cells of earlier landings (225 with a golden in the
  elaborated view). 222 keep the base's bytes in both views. 5 move, in
  both views, each in one constant: the right side of the parameter
  assignment of an instance whose untyped parameter is overridden by a
  sized literal (`v11u799repro/landing/z01` to `z03`,
  `v11u804repro/landing/z01`, `v11u837repro/landing/z04`). The base
  wrote the unsigned encoding (`.A(8'd5)` as UINT:5, `.P(8'h36)` as
  UINT:54 with the text `54`). The landing binary writes what golden
  holds (INT:5 at size 8, HEX:36 with the text `8'h36`). Each cell is 4
  or 6 lines of dump nearer to golden, with no object added or removed
  by place. No cell moves away from golden.
- The master's cells (`landing/z01` to `z06`). z01 to z03 (tops and
  unused modules, interface and instance arrays, `$clog2` and casts)
  read STRICT_EQUAL on both binaries with the same bytes. z04 (macros
  that declare parameters, typedefs and variables in every scope) was
  not equal on the base (5 objects by place in the definition view, 10
  in the elaborated view) and reads STRICT_EQUAL in both views. z05
  (fifteen casts of parameters in continuous assignments) keeps the
  base's bytes and is not equal: 2 objects only ours, the fold of a cast
  of a bare parameter, which is another mechanism. z06 (literal
  overrides of untyped parameters) moves toward golden (284 to 266 and
  794 to 776 lines of dump difference) and is not equal: an override
  through a parent's parameter, a genvar as the actual and a parameter
  with an int typespec are left.
- The pass's 216 cells in four views (the two views, each also as a
  single compilation unit, which reads as its view in every cell). The
  175 gate cases read STRICT_EQUAL: 90 were not equal on the base, 3 are
  equal on both with other bytes and 82 keep their bytes. Of the 41
  evidence cells 10 move, all toward golden by dump lines, and 31 keep
  their bytes. In the elaborated view two of them (`M/m04_interface`,
  `W/w12_interface`) pass the structural comparison now.
- No run of our binary dies on any cell.
- By object keys over the pass's cells: 94 cell views nearer to golden,
  338 the same, none further. No reached key above golden's and the
  base's count.

### The landing gate

Passes 840 and 842 were gated together: one full gate of five stages on
the build of the tree that holds both (exit 0), against the head's
baselines. This pass's part of it:

- probe: `regressions=0 conversions=1 changes=5 only-fresh=253
  only-committed=0`: `r10earl_repro/ve` reads EQUAL, five cases of
  `r11u585repro` and `v11u585repro` (`UC/u11`, `UC/u33`, `UC/c15`,
  `UC/c68`, `UC/c69`) change their strict field from `file(5)` to
  `type(1)`, and 175 of the fresh cases are this pass's (78 are pass
  840's).
- surelog: `regressions=0 conversions=2 changes=0`: the batch command
  `Icarus/ivltests/ptest011.v` in both modes.
- uhdm2rtlil: `regressions=0 conversions=8 changes=0`: slang_issues
  issue_972 and yosys_issues issue_4413 and issue_604, each in both
  modes (2 are pass 840's).
- downstream: `regressions=0`: yosys_issues issue_604 from EQUIVALENT to
  IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`.

The content scan against the sweep of the head lists the converted
rows, the moved probe cases and the fresh cases of both passes, and
Earlgrey_f49474bc in both modes, which pass 840's README reads.
Nothing else moved.
