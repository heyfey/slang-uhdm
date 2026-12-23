# Pass 784, verifier (v11u784repro): ACCEPT-WITH-FIX

Verifier of pass 784 (implementer: tools/probe/r11u784repro) on the v1.96
matrix (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). Base: the
pushed head dff4473fb5 (passes 769, 771 to 781 landed); the implementer wrote
the pass on 649556cbbb and the master moved it onto this base by a three-way
merge without conflict. The moved sources are the implementer's patch byte for
byte (`git diff HEAD -- src` against the moved patch: identical).

| law | verdict | change |
|---|---|---|
| § evalStmtSkipsDisplay784 | ACCEPT | clause table corrected (a18, a17), four abstentions named |
| § oobClsPropActualShares784 | ACCEPT | three abstentions named |
| § ndaUnpackedQueryFold784 | ACCEPT-WITH-FIX | § unpkQueryVecBoundShares784v: a based-literal bound is not claimed |

No independent verifier ran beside this one; the master's landing gate is the
second full run.

## 1. The merge and the conversions

Binaries: base = the master's landing build of the base; rebased = the tree
as moved (md5 5c9796f3ffc6ec05522027f4855a3135); verified = with the fix
below (md5 6e209c49e587ea6454863870e5f33c50).

By the gate's chain (scripts/check_probe.py, the strict comparator of the
campaign): the 16 converted cases and the 50 cases of the pass, base against
rebased: 53 NOT_EQUAL to EQUAL (the 16 conversions and 37 of the 50), 13
EQUAL to EQUAL, none other. The 16 conversions: r11u216repro NQ/n12;
r11u221verify NP/p01 to p07; r11u455repro OC/oc02; v11u212repro E/e16;
v11u455repro VM/vm02, VS/vs01; v11u559repro L/l25, l26, l27, l28. All 16 read
STRICT_EQUAL in the elaborated view as well.

By object keys (kind, name, parent kind of every object in the file), both
views: 26 of the 32 case-views hold no key off golden's count. Every key off
golden's count in the other six (OC/oc02, VS/vs01, VM/vm02 in the parse view:
an import_typespec's parent and unreached constants; the NP, NQ, E cases in the
elaborated view: one port `a` of the definition listing) is the base's own
count: the pass moves none of them, and the comparators do not reach them.

Two residue cells of other passes also read STRICT_EQUAL in both views now:
tools/probe/r11u221verify/cases/NP/p08 and Q/q11 (not gate rows).

## 2. Switch-off identity

2215 cells (the pass's grid, this grid, the master's y01 and y02, and every
case of the probe directories of laws 212, 216, 219, 221, 287, 300, 455, 457,
460, 497, 504, 559 and 660 with their verifiers), both views:

- `R11U784_OFF=1`: the base's bytes on all 2199 cells our binary writes (15
  cells slang rejects exit 3 and one exits 4 on all binaries alike).
- `R11V784_OFF=1`: the moved tree's bytes on all of them; the verified binary
  differs from the moved tree on three cells only (QV x16, x29, x30, where it
  gives the base's bytes).
- Each switch of the implementer alone, on the 106 cells the pass moves:
  `R11U784_DISPLAYSKIP_OFF` restores the base on 38, `R11U784_CLSPROPACT_OFF`
  on 13, `R11U784_UNPKQUERY_OFF` on 42; the 12 cells that need laws 1 and 2
  together (b07, oc02, the VG, VM, VE, VX, VU, VO cells) are restored by
  either; y01 by the first.

## 3. The attack grid (tools/probe/v11u784repro/cases, held out)

Axes and the cell that flips each item the pass's grid held fixed:

| axis | cells |
|---|---|
| task name | `$monitorb` v01, `$writeh` v02, `$fdisplay` v03, `$fwrite` v04, `$stop` v05, `$monitor` v16, `$displayo $writeb $writeo $displayb` v17, `$strobeh` v18, `$swrite` v20 |
| the display's arguments | none v06, `a++` v07, a call v08 |
| other statements | a void call v09, `void'(...)` v10 |
| the statement's place | a named block v11, under `if (1)` v12, a stopping task after the return v13, the callee of the callee v14, the caller v15, a case arm v19 |
| loop run (law 559) and replay (law 497) | `$fatal` v21, `$display(i, acc)` v22, before the loop v23, a while loop v24, `$monitorb` v25, generate-if v26 (its control v31), two instances v27, under an if in the loop v28, an automatic function with an unsized actual v29, the display as the whole loop body v30 |
| law 2: the actual | const w01, initialized w02, `this.v` w03, `h.v` w04, `q2[1]` w05, a class parameter w06, a package variable w07, `logic [7:0]` w08, static const w09, two formals w10 and w13, a module's class w11, `local` w12, a parameterized class w14, two classes w15 |
| law 3: the query | dimension argument x01 x02, element x03, `$size` x04, `$increment` x05, `$dimensions` x06, `$unpacked_dimensions` x07, in a sum x08, in a concatenation x09, two declarators x10, `[1]` x11 |
| law 3: the array and its declaration | a variable's initializer x12, a struct member x13, a typedef'd array type x14, based-literal range x16 x29 x30, decimal range x27, packed based range x28, `[4'd5]` x17, `[W+1]` x18, signed net x19, non-ANSI port x20, `int` element x21, output port x22, `[0:0]` x23, generate-for instances with `['h5]` x24, `[(5)]` x25, `['h5]` x26 |

Both views, golden / base / verified, by verdict and by object keys:

- Law 1: folds where golden folds on every cell the model accepts (v02, v06,
  v07, v08, v16, v17, v22 to v24, v26 to v30), keeps where golden keeps (v01,
  v03 to v05, v09, v10, v18 to v21, v25). No cell where the relaxed classifier
  accepts a body and golden keeps the call was found. Golden folds and the
  model abstains (the base's bytes): v11, v12, v13, v14 (named in CLAUSES).
  The pass's clause "a display under an if keeps the call" was wrong as a
  rule: a18 keeps because its condition reads the unvalued formal; with
  `if (1)` (v12) golden folds. The clause is restated and v12 named.
- Law 2: converts w01, w02, w08, w09, w10, w12 to w15 (a const, an
  initialized and a static const property fold like a plain one: no value is
  read); `this.v` (w03), `h.v` (w04) and a module's class (w11) keep in golden
  and in ours. Golden folds and the law abstains: w05 (an array element), w06
  (a class parameter), w07 (a package variable).
- Law 3: converts x10, x11, x19 to x23, x27; the folded constant equals
  golden's on x17, x18, x24, x25, x26 (those stay not equal at the array's own
  range constant, the base's). Not touched and right: x04 to x09, x28.
  Golden folds and the law abstains: x01, x02, x03 (named), x14. x12: golden
  writes the call as the variable's expression, ours writes no expression
  (the base's). x13: the base's.
- The break: x16, x29, x30 (below).

`--parent 3` of the strict comparator on every cell `uhdm-cmp` reads equal on
the base (143 cell-views): no rise on the verified binary (before the fix x16
and x29 rose, elaborated view). Objects neither golden nor the base has: c05
(the pass's named abstention, equal to the base's c07 plus the display) and
v26 (one unlocated constant without a parent; its control v31 without the
display has the same object on the base and reads STRICT_EQUAL there: the
base's own, law 559's in a generate-if).

## 4. The fix: § unpkQueryVecBoundShares784v (switch `R11V784_VECBOUND_OFF`)

src/ModuleEmit.cpp, the unpacked branch of rqFoldPlan216. On an unpacked
range written with based literals (`[4'd6:4'd2]`, `['h6:'h2]`) golden does
not mint a literal: it hands the range's own bound constant over, re-parented
at the assignment (and resized to the net when unsized). The law wrote a
fresh copy: one object more than golden, a key `(constant, range)` above both
golden's and the base's count, and the strict comparator's parent count rose
(x16 and x29 elaborated view). The decimal twin x27 folds to a fresh constant
in golden (equal), the packed twin x28 is the base's fold (equal). The fix
leaves a based-literal bound unclaimed, like the arithmetic bound n08: the
base's bytes on x16, x29, x30.

## 5. The master's held-out cells

y01, both views, golden / base / verified (calls written in the file):
- p's own class copy: `C::m1` `f(v)` folds as golden; `m3` (`$error`) and
  `m4` (`$warning`, `a + 1`) keep as golden; `in_body` keeps as golden.
- `m2` `g(k)` (`$write`, `$info`): folds in p's copy; the module stage
  calls 18 (base) / 10 (ours) / 6 (golden) in the elaborated view.
- `m5` `f(q[1])`: golden folds everywhere, ours keeps (law 2's abstention
  w05).
- The importer s's copies of m1 and m2: golden folds, ours keeps (the pass's
  residue rule (ii)): the first divergence left.
- `loopf` (display in the loop) and `stopf` (`$finish`), called from
  continuous assignments: golden keeps both, ours keeps both.
- Dump distance 485 to 385 (parse), 1879 to 1792 (elaborated).

y02, both views: w0 to w6, w8 (size, ranges, two dimensions, net array) and
the interface fold as golden; w7 (`$high(v) + $low(v)`) and the module-level
`assign wc` keep as golden; `$size` is the base's; wa (`$high(d, 1)`) and wb
(`$high(d[0])`) golden folds, ours keeps (named abstentions x01, x03): the
first divergence left. Dump distance 932 to 564 (parse), 4034 to 3600
(elaborated).

## 6. Interplay with pass 782 (not in this base)

D/b05, elaborated view: the verified binary reads STRICT_EQUAL; under
`--parent 3` four objects differ, all `int_typespec 3:18` that golden parents
at the `ref_typespec` of the reference (its own copy) and ours leaves
parentless and shared: that is pass 782's rule (cloneBuiltinTsInstHomeTop782,
an importing package's copy of a package subroutine). This pass writes the
handed-back `ref_obj s::C::g::v` at the return statement with the base's
typespec link; 782's site keys on the import clones of package subroutines,
and C::g is a class method's copy, so on the READMEs it does not reach these
four. b05 is the cell the master rechecks at landing with both.

Handed back like a formal (b06, parse view): golden's `ref_obj q::C::g::v`
stands in the return's place with `vpiParent: func_call (f)`, and golden keeps
the discarded `func_call (f)` object (parent the return statement, argument
that ref_obj). Ours writes the same object with the same parent; the two
dumps sorted line by line are identical.

## 7. Residues and bugs

- Head 13 rule (i) (r11u455repro OC/oc01 read): `class C extends B` with
  `B::f` and an imported package `p::f`; the out-of-body `C::g` calls `f(v)`.
  The source is legal. LRM 8.24 puts an out-of-block method body in the class
  scope, and inherited members are found there (8.13) before a
  wildcard-imported name, which is only visible when nothing else is found
  (26.3). So `f` is `B::f`, as slang binds it. Golden folds the call as `p::f`
  (`$display(a); return a;` handed back as `ref_obj q::C::g::v`), so Surelog
  evaluated the package function. This is a Surelog bug, decided by the LRM.
- Surelog crash: `typedef logic [3:0] arr_t [5]; module dut (input arr_t d
  [2]); endmodule` makes Surelog v1.96 end in a segmentation fault (exit 139)
  after `[INF:UH0706] Creating UHDM Model...`, in the parse and the elaborated
  view. A port of an unpacked array type with a further unpacked dimension is
  legal (7.4, 23.2.2). slang accepts it. The cell is kept out of the trees.
- The law's abstentions in CLAUSES; the pass's residues as in its README.

## 8. Gate

Prediction (written before the run): probe `regressions=0`, the 16
conversions above, the pass's 50 cases and this pass's 47 cases fresh and
EQUAL; surelog, uhdm2rtlil and svtests `regressions=0`, no conversion, no
change.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified
binary (md5 6e209c49e587ea6454863870e5f33c50), after `scripts/law_index.py`
(`--check`: current): exit 0.

| stage | result |
|---|---|
| probe | regressions=0 conversions=16 changes=0 only-fresh=97 only-committed=0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 |

The 16 CONVERSION lines are the 16 cases of section 1, as predicted; the 97
fresh cases are the pass's 50 and this pass's 47, all EQUAL.

Content scan against the control sweep of the base (the strict comparator of
the campaign; the tree's build is the same binary): 61292 pairs differ in
bytes, 61172 STRICT_EQUAL, 97 ONLY_SWEEP (the new cases), and

| row | scan | read against golden (parse view; base / verified dump lines to golden; keys) |
|---|---|---|
| the 16 conversions | NOT_EQUAL or STRICT_NOTEQUAL against the control | EQUAL in the gate |
| r11u497repro C/c05_display_stops | NOT_EQUAL | 35 / 29; no key above golden's and the base's count; open |
| v11u455repro VG/vg01 | NOT_EQUAL | 131 / 100; same; open (rule (ii)) |
| v11u455repro VG/vg04 | NOT_EQUAL | 162 / 137; same; open |
| v11u455repro VG/vg05 | NOT_EQUAL | 225 / 204; same; open |
| v11u460repro VO/vo17 | NOT_EQUAL | 145 / 114; same; open |
| r11u123canon t07_nested_struct_dag16 | RAW_STRICT_EQUAL | known in every scan |
| sv-tests tnoc | RAW_STRICT_EQUAL | known in every scan |

Each open row moves toward golden: the call golden folds is folded in p's
class copy, every key the verified database holds off golden's count is held
at the same count by the base's, and the elaborated view reads the same way.
No Surelog-suite, uhdm2rtlil or sv-tests row moved content, so no downstream
verdict can move.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head; the verified patch
applies on it without conflict and the four sources equal the
verifier's tree byte for byte. On the landing binary, against the
landing binary of the head, both modes, every run of our binary
exits 0:

- The 97 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02): both fail `uhdm-cmp` on the head and
  on the landing binary and both move toward golden, with no key
  above golden's and the head's count and none of golden's
  objects lost: z01 (callees with a display, with a write and an
  info, with an error, with a warning; out-of-body methods over a
  property, a formal and an array property's element; an
  importing package; module functions with a display in a loop
  and with a finish): key distance 131 to 101 parse, 287 to 232
  elaborated; left: the importer's copies and the array
  element's argument (the verifier's abstention). z02 (the four
  bound queries over size, ascending and descending ranges and
  two dimensions, of ports, a variable and a net array; a
  dimension argument, an element, `$size`, a module-level
  assignment; an interface; two instances): 490 to 144 parse, 660
  to 282 elaborated; left: the query with a dimension argument
  and the query of an element (the verifier's abstentions).
- 102 further held-out cells of passes 745 to 781 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 784 and 782 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: 16 probe cases from
NOT_EQUAL to EQUAL (r11u216repro NQ/n12; r11u221verify NP/p01 to
p07; r11u455repro OC/oc02; v11u212repro E/e16; v11u455repro
VM/vm02, VS/vs01; v11u559repro L/l25 to l28) and its 97 cases
fresh and EQUAL; no row of the Surelog, uhdm2rtlil, downstream
and sv-tests stages moves (the gate's other 33 probe conversions
are pass 782's). Content scan against the head's sweep: beside
both passes' cases and conversions, content moved in five open
probe cases, all of this pass's ground and all named by the
verifier (r11u497repro C/c05_display_stops; v11u455repro VG/vg01,
vg04, vg05; v11u460repro VO/vo17: nearer golden, no key above
golden's and the base's count); nowhere else. The one cell both
passes touch (tests/probe/r11u784repro/cases/D/b05_oob_importer_copy)
reads the same bytes on the joint binary as on this pass's alone,
STRICT_EQUAL in both modes.
