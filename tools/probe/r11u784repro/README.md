# Pass 784: calls golden folds (census heads 4, 12 and 13 of r11u776repro)

Implementer pass on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4), base `649556cbbb` (pass 779 landed). Targets: the open
probe cases at heads 4 (golden a constant, ours a `func_call`), 12 (golden a
constant, ours a `sys_func_call`) and 13 (golden a `ref_obj`, ours a
`func_call`) of `tools/probe/r11u776repro/census.tsv`: 52 cases.

## Step 0: the shapes

| head | shape | cases | taken |
|---|---|---|---|
| 13 | an out-of-body class method `return f(v)` whose callee is `$display(a); return a;` | 13 | laws 1 and 2 |
| 4 (a) | a callee with an omitted default argument (evalFunc binds defaults from UHDM v1.94; law 660's abstentions) | 8 | no: several rules |
| 4 (b) | r11u287 EV: a literal actual of a loop function | 9 | no: third law spent |
| 4 (c) | a struct-parameter actual | 4 | no |
| 4 (d) | v11u559 l25 / l28: a `$display` in the function body | 2 | law 1 |
| 4 (e), (f) | vf10; f03, x1 | 3 | no |
| 12 (a) | a net declaration's `$high` / `$low` / `$left` / `$right` of an unpacked array | 9 | law 3 |
| 12 (b) | r10uvm93 streaming cases (Surelog dies in the elaborated view) | 2 | no |
| 12 (c), (d) | t08 `$bits` of a type parameter; vw43 | 2 | no |

## The laws

### § evalStmtSkipsDisplay784 (switch `R11U784_DISPLAYSKIP_OFF`)

UHDM v1.94 added a `uhdmsys_func_call` arm to `ExprEval::evalStmt`
(`third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp`). It runs
`$display`, `$displayb`, `$displayo`, `$displayh`, `$write`, `$writeb`,
`$writeo`, `$writeh`, `$strobe`, `$monitor`, `$info` and `$warning` as no-ops.
Any other system task sets invalidValue. So golden evaluates a body that holds such a
statement as the body without it. The source arm is how the rule was found.
The pairs of grid `cases/D` prove each clause (see `CLAUSES`):

- the package listing's `return f(v)` share (§ pkgRetCallFoldSharesCalleeRet300):
  a01 `$display`, a04 `$write`, a05 `$strobe`, a06 `$info`, a07 `$warning`,
  a08 `$displayh`, a11 two displays, a14 in a begin-end, a17 after the return,
  a12 a returned literal. These fold. a03 `$error`, a09 `$fatal`, a10
  `$strobeb` (a display-family name the arm does not list), a19 `$finish`,
  a18 a display under an if, and a20 an add (§ retAddKeepsCallFormalLeak504)
  keep the call.
- the out-of-body method's class_defn copy (b01, b04) and the importer
  package's copy in the elaborated view (b05). The in-body method keeps the
  call (b03, as golden keeps oc01's `h()`). `$error` keeps it (b02).
- the loop run of a continuous-assignment fold (§ loopRunsAssigns559) and the
  replayed fold typing (Emu497 in TaskFuncEmit.cpp): c01 `$display`, c03
  `$info` and c06 `$write` fold. c02 `$error` and c04 `$strobeb` keep.

The "exactly one statement" clause of the one-return model becomes "exactly
one statement that is not a skipped display". On a body without a display
the bytes are the same as before; the neighbour scan below shows no EQUAL
case moved.

### § oobClsPropActualShares784 (switch `R11U784_CLSPROPACT_OFF`)

In the class_defn copy of an out-of-body method, an actual that is a class
property is an unvalued name to evalFunc, like a formal. A callee `return a;`
hands it back: the call is replaced by the ref_obj. The base abstained here
(457's "a class property read as an actual abstains").

- Golden folds b06 (no display) exactly as b07 (with one).
- An own property (b06), a static one (b08), an inherited one (b09) and a
  package no module imports (b11) all fold.
- The in-body method keeps the call (b10).
- A callee returning a literal over a property actual is not claimed (b12,
  residue).

### § ndaUnpackedQueryFold784 (switch `R11U784_UNPKQUERY_OFF`)

Surelog's `compileBound` (`src/DesignCompile/CompileExpression.cpp`) takes
`ranges->at(0)` of the operand's typespec. For an `array_typespec` that is
the first UNPACKED dimension. So a net declaration's bound query of an
unpacked array folds like a packed one (§ ndaRangeQueryFold216): to the
first unpacked dimension's bound, in the elaborated cells, masked and sized
to the net (grid `cases/Q`).

- The size form `[N]` is Surelog's range `[0:N-1]`, built without a location:
  `$low` / `$left` give the unlocated `UINT:0`, `$high` / `$right` the
  unlocated `INT:N-1` (n01, n02, n17, n18, n07 `[W]`, n19 a narrow net).
- A written literal range gives its bound literal (n03 `[1:5]`, n04 `[5:1]`,
  n06).
- With two dimensions, the first one's bound is taken (n11).
- Ports, module variables (n05), net arrays (n12), generate-for (n09),
  generate-if (n13), an interface (n20) and a written assignment in a
  generate scope (n21) all fold.

Not claimed:
- n08, an arithmetic bound `[W-1:0]`: golden re-parents the array's own
  reduced bound object at the assignment.
- n10, a module-level written assignment: no caller of the plan reaches it,
  and its packed twin n15 is not folded either.
- n22, a parameter of unpacked type.

History (asked by the master): pass 221 (§ ndaPortQueryKeepsStamp221v)
measured golden keeping the call for a port on Surelog v1.87, and the
probe baseline at `767d7e7da6` (v1.87) reads `r11u221verify/cases/NP/p01`
STRICT_NOTEQUAL. The v1.88 baseline (`28bde8815c`) records it NOT_EQUAL,
and it has stayed so since. So the mover is in v1.87..v1.88, not
v1.92..v1.96, and no `results/moved_by_surelog-v1.9*.txt` names it. Ten
commits in that range touch `CompileExpression.cpp`. Old Surelog pins were
not built to isolate which one.

## Results

Cells on the frozen binary against the base, both views:

- Targets: 14 of the 52 convert.
  - H12: 9 (r11u216repro NQ/n12, r11u221verify NP/p01-p07, v11u212repro
    E/e16).
  - H13: 3 (r11u455repro OC/oc02, v11u455repro VM/vm02, VS/vs01).
  - H4: 2 (v11u559repro L/l25, L/l28).
  - The neighbours v11u559repro L/l26 and L/l27 convert as well.
- Switch-off: with `R11U784_OFF` the binary gives the base's bytes on all
  603 cells (grid, targets, the neighbour probe directories of laws 216,
  219, 300, 455, 457, 497, 504 and 559), in both views.
- Objects neither golden nor the base has: 0 except c05. There the
  unlocated constants are those the base already writes for the same
  function without the display (c07).
- Neighbours: no EQUAL case moved. r11u497repro C/c05_display_stops moves
  toward golden (still not equal: law 497's call fold).

## Residues

- H13 rule (i), 6 cases (oc01, oc07, oc10, ob01, vb01, vo19): slang binds
  the class's own or inherited `f`; golden binds the package's `p::f`
  (law 455's rule).
- H13 rule (ii), 4 cases (vg01, vg04, vg05, vo17): the importer package's
  copy of a kind-3 share. Golden writes an unbound clone of the ref_obj
  parented at the copy's return_stmt; clone457 copies kinds 1 and 4 only.
  They move toward golden.
- a16: `$display(a); a = a; return a;`. Golden folds; the one-return model
  abstains.
- b12: a property actual with a literal return.
- c05 / c07: a generate-for call of a loop function (array_typespec column).
- n08, n10, n14 (the size of the array range operand: 64 against 32,
  pre-existing), n22.
- H4 (a) 8, (b) 9, (c) 4, (e) 1, (f) 2; H12 (b) 2, (c) 1, (d) 1.

No Surelog bug found. No independent verifier has run yet.
