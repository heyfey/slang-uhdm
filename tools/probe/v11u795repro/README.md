# Pass 795, verifier (v11u795repro): § condArmExecutedRet795, ACCEPT-WITH-FIX

Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the local commit "pushed head
9427fc5a8d plus pass 793 as verified" (b39928707a). The implementer's patch was moved onto it by the master;
src/ModuleEmit.cpp merged without conflict. The binaries: the base binary (the master's landing build of the
base); the moved build (the tree as delivered, before any edit of mine); the verified build (this README's
fixes). Probe cases measured in both views (default and `--elabuhdm` against Surelog `-elabuhdm`).

## Verdict

| law | verdict |
|---|---|
| condArmExecutedRet795 | ACCEPT-WITH-FIX: four breaks found on held-out cells, each fixed under its own switch (below) |
| condArmPkgCallee795v (verifier) | new abstention: a callee declared in a package |
| condFormalWritten795v (verifier) | new abstention: a condition that reads a formal the body writes |
| condInt64Agrees795v (verifier) | new abstention: a condition whose int64 reading is not slang's value |
| condArmLitForm795v (verifier) | the hex refusal extended to every decided statement; x/z, octal and too-wide literals refused |

With `R11V795_OFF=1` the verified build writes the moved build's bytes on every cell measured (188 cells, both
views); with `R11U795_OFF=1` it writes the base's bytes on every cell (the same 188 and the 3406 neighbour
cells, both views).

## 1. The merge (master's item 1)

On the moved build, both views, against the base binary:
- The 8 conversions of the implementer's gate reproduce (r11u539 FL/c01_if_local_then_return, v11u287
  VM/mi_lit_xor, v11u425 VB/vb07, v11u539 A/e08_if_taken_same, f09_if_formal_ret_literal, f10_if_formal_taken,
  g01_case_label_match, g06_case_default_noassign): STRICT_NOTEQUAL or CMP_FAIL on the base, STRICT_EQUAL.
- v11u273 VF/vf02_case_returns: STRICT_NOTEQUAL fullname to STRICT_NOTEQUAL type (default view), CMP_FAIL in
  both (elaborated): toward golden as the implementer said.
- The 25 own cases: all STRICT_EQUAL on the moved build, both views. On the verified build 24 stay; F/f20_ret_if_pkg
  (a package callee) goes back to the base's bytes under condArmPkgCallee795v and moves to the residues
  (tools/probe/r11u795repro/cases/F/f20_ret_if_pkg).
- The implementer's 27 residue cells: base bytes on every one except the four the law moves toward golden.
  F/f46_if_matches exits 4 on both binaries (slang rejects the `matches` condition): not ours.
- Every exit status of our binary, of uhdm-dump and of both comparators: 0.
- Passes 789 and 793 and their verifiers' cases: no byte moves (in the neighbour run, section 5, and in the gate).

## 2. Breaks found and the fixes

| cell (tools/probe/v11u795repro/cases) | golden | base | moved build | verified |
|---|---|---|---|---|
| C/c10 `k = 5; if (k > 3) return 7; return 6;` f(1) | 7 at the `7` | 7, no location | **6 at the `6`** (CMP_FAIL) | base |
| C/c11 `k = k + 5`, c12 a write in an earlier arm, c13 a loop, c14 `+=`, c15 `k++`, c25 a while | the written value's arm | right value, no location | **the actual's arm** (CMP_FAIL, 7 cells) | base |
| V/v17 `logic [7:0] k`, `k > -1`, f(3) | 7 (int64) | 5, no location | **5 at the `5`** | base |
| V/v20 `logic [7:0] k`, `k - 5`, f(3) | 5 (int64: -2) | 7, no location | **7 at the `7`** | base |
| V/v28 `logic [3:0] k`, `k + 4'd1 == 4'd0`, f(15) | 5 (no wrap) | 7, no location | **7 at the `7`** | base |
| V/v36 `int k`, `k > 0`, f(32'hffff_ffff) | 7 (4294967295) | 5, no location | **5 at the `5`** | base |
| V/v39 `int k`, `k + 1 > 0`, f(2147483647) | 7 (no overflow) | 5, no location | **5 at the `5`** | base |
| C/c23 `r = 'h4;` in the arm, `return r;` | keeps the call | INT:4, no location | **HEX:4 at the span** (a new key) | base |
| W/w11 `return 4'b10x1;` in the arm | keeps the call | none written | **a cont_assign and a constant golden lacks** (7 new keys) | base |
| W/w09 `return 8'o17;` | UINT:15 at the span | UINT:15, no location | **OCT:17** (CMP_FAIL) | base |
| W/w14 `return 300;` from `logic [7:0]` | UINT:44 at the span | UINT:44, no location | **UINT:300** (CMP_FAIL) | base |
| Y/y14 (the master's y01): a package function, two readers writing unpacked elements | one constant shared by both readers, no int_typespec of the formal | 0 constants at the span, 2 int_typespecs | **2 constants, 3 int_typespecs: two keys above golden and base** | base |

The fixes, each under its own switch, in `constCallFold` (src/ModuleEmit.cpp):
- § condFormalWritten795v (`R11V795_FORMALWRITE_OFF`): the law's frame binds the formals to the actuals'
  values, so a condition that reads a formal the body writes anywhere (assignment, compound, `++`/`--`, in a
  loop or an earlier arm) abstains. Golden runs the write (c10-c15, c25 share the written value's arm).
- § condInt64Agrees795v (`R11V795_INT64AGREE_OFF`): Surelog reduces the condition over int64 values (a formal
  holds the actual's bits masked to its width, read unsigned; no operator narrows or turns unsigned). The
  statement is decided only when an int64 reading of each condition and case item, over the modelled operators
  (literals, formals, `+ - * / %`, the comparisons, `== != === !==`, `&& || !`, `& | ^`, shifts, a bit select
  of a formal, a ternary, unary minus, conversions), gives slang's value. Elsewhere, or on an operator it does
  not model (`inside`, `~`), the law abstains (v17, v20, v28, v36, v39; v24, v26 lose their conversion).
- § condArmLitForm795v (`R11V795_LITFORM_OFF`): the implementer's hex refusal only covered statements that
  return or write the return variable. A literal written INSIDE any statement the law decided keeps the base's
  outcome when it is hex (c23 against c22: golden keeps the call), carries x or z (w11 against w02: golden keeps
  the call), is octal (w09: golden writes UINT, an abstention) or does not fit the return width (w14: golden
  masks, an abstention). A literal after the decided statement is the base's own straight-line fold and is not
  touched (r11u795 F/f44: the first version of this fix refused it and wrote a constant neither golden nor the
  base has; narrowed to the decided statement's range).
- § condArmPkgCallee795v (`R11V795_PKGCALLEE_OFF`): a callee declared in a package abstains. The master's y01
  flagged `constant 10:20 ^cont_assign` golden 1, base 0, moved 2 and `int_typespec 7:22 ^ref_typespec` golden
  0, base 2, moved 3. Pairs: the boundary is not the generate block (y3 against y2), the label (y4 against y3),
  the number of readers (y1, y2) or the left side's type (y9, y10, y13); it is a PACKAGE callee read by an
  UNTYPED left side (an unpacked element): y15 (package) against y16 (module), y14 against y5. Golden shares
  the package body's return constant itself among every such reader. § fnRetLitRhsSharesDefConst273 does the
  same for a module function, but for a package function it finds two return constants at the span
  (trace `RETLITSHARE_ABSTAIN ... candidates=2`) and abstains, so the law's located fold stays a copy per
  reader with its own int_typespec. The base has the same gap on the straight-line shape (y18: base 2
  constants, 2 int_typespecs, golden 1 and 0); the law must not carry it into new cells, so it abstains for
  every package callee (y1-y4, y6, y7, y9, y10, y13, y14, y15 and r11u795 f20 lose their conversion). A
  narrower predicate (package callee AND untyped reader) would need the reader at the fold site; left to the
  pass that teaches 273 the package candidate.

y01 on the verified build, both views: CMP_FAIL as on the base, nearer golden (default 185 to 137 dump lines,
elaborated 478 to 426), no key above golden's and the base's count (the two flagged keys at the base's 0 and 2).
y02: STRICT_NOTEQUAL fullname as on the base, 190 to 60 and 578 to 458 lines, no key above.

## 3. The held-out grid (tools/probe/v11u795repro/cases, 125 cells, both views)

Axes: the condition's operator (`>= < == != !` bare, `&& ||`, arithmetic, bit select, two formals, `%`, `>>`,
`inside`, ternary, `~`, mask, wrap), the value at the boundary (0, 1, negative bits, truncation by a sized
formal, 64 bits, x in the actual, hex/binary/decimal actuals and items), the control flow (else-if chain,
nested if, multi-label item, default first, no match, case in if, `unique`, `priority`, ternary return, return
in a loop in the arm, a call in the arm, an output argument, a static function, writes before the condition, a
local set in both arms, hex and parameter writes in the arm, a member, an array element, `+=`, a select write
of the return variable), the value form returned (sized decimal, binary, `'1`, negative, string, real, signed,
`'d`, octal, `'h`, x, too wide, wider sized, enum, package parameter, localparam, the formal itself), the
reader (parameter initialiser, localparam in module, package and `$unit`, an override, a dimension bound, a
generate condition, a generate-for with a genvar and with a literal, `always_comb`, a class method, a parameter,
cast, default or named actual, an interface, two instances in a generate-if, an operation on the call), and
the callee's home and readers (package against module, one and two readers, body and generate block, int,
logic and unpacked-element left sides).

What every cell shares (template invariants) and the cell that flips it: one function per cell (y01, y02 hold
several); `automatic` (c21 static); the call read by a continuous assignment (r01-r18 other readers); a single
module instance (r17 two); names (pick/k, the implementer's f/n; y01 sel/pick/two/after).

Verified build: 75 cells STRICT_EQUAL in both views (moved to tests/probe/v11u795repro/cases with LAW files);
61 of them convert from the base. Coverage on the held-out grid: golden shares the executed arm's literal in 96
cells; the verified law reproduces it in 61. The 35 it does not are named: package callee (11), formal written
(7), int64 disagreement (5), unmodelled operator (2: v24, v26), and the gaps of the implementer's law: local
condition (c19), parameter/cast/genvar actual (r12, r13, r08), ternary or call return (c08, c17), string
return (w05), compound write (w21), octal and too-wide literals (w09, w14). Cells where the verified law's value
or span is not golden's: 0. Cells with a key above golden's and the base's count: 0 (W/w07 shows one unreached
int_typespec without a parent; the cell is STRICT_EQUAL with collection on).

## 4. Clause table

The implementer's clauses stand (tools/probe/r11u795repro/CLAUSES); every pair reran on the verified build:
f42/f17, f37/f38, f45/f28, f37/f51, f53/f52 as stated. The verifier's clauses are in CLAUSES beside this README.
Pairs of the fixes: c22 against c23 (`4` against `'h4` in the arm: golden shares, golden keeps the call); w02
against w11 (`4'b1010` against `4'b10x1`). The abstentions name their residue cells. The int64 boundary on
minimal pairs where the law still decides: v17b (`k > 1`) against v17 (`k > -1`), v28b (f(14)) against v28
(f(15)), v36b (32'h7fff_ffff) against v36 (32'hffff_ffff), v16 (f(5)) against v20 (f(3)); the formal write:
c10b against c10; the package callee: y16 against y15.

## 5. Neighbours and rows

- tools/probe cells of passes 164, 196, 204, 216, 221, 273, 282, 287, 296, 497, 539, 553, 571, 608, 646, 660,
  712, 717, 784, 785, 786, 789, 793, r10rgg8, r10vrgg8 and their verifiers, plus every tools/probe cell whose
  source holds a function, an if or case and a return (3406 cells, base against verified, both views): 3319
  byte-identical, 87 differ. 27 of the 87 fail in slang on both binaries (exit 3 or 4), and 43 are this pass's
  own. 17 move with exit 0, the same in both views, all with `R11U795_OFF=1` at the base's bytes: 12 (default)
  and 11 (elaborated) become STRICT_EQUAL (r11u148share E/f10_param_sel_dead, r11u204verify DF/x05,
  r11u205dec D5/d02, r11u287 EV/c07_if_formalsel, r11u497 A/a09_if_untaken, B/b06_while_case, r11u660
  F/f28_branch_explicit, v11u287 VM/mi_lit_add, v11u539 A/g02_case_default_match_label, v11u553 A/a24, v11u557
  S/a24_static_case_all_arms; d02 too in the default view). The other 6 (r11u191dec C/c04, r11u204verify
  DF/e01, DF/e05, r11u205dec B3/b06, D5/d01, v11u196 DF/x01) stay not equal: in each the moved object is a
  cont_assign Rhs that takes golden's literal span and value. No key rises above golden's and the base's count.
  The elaborated dumps come nearer golden in all 6. In the default view b06, e01 and x01 read 2 to 4 lines
  further, only because the unparented int_typespecs are listed in another order.
- Suite rows (item 6), the row's own command line from the control sweep, base binary against the verified
  build, from this worktree's corpus copy: SimpleUVM, SeqDriver, MiniAmiq, ApbSlave, Scoreboard, BuildUVMPkg,
  BlackBePipeInt and Rggen in both flag sets, and the 26 ibex rows of uhdm2rtlil in both modes (72 rows). 64 are
  byte-identical, exit 0. ibex_top (testflags) differs in 505 bytes and reads STRICT_EQUAL between the two. A
  second run of the BASE binary differs from its first by the same 505 bytes and equals the verified build's
  output: the row is not deterministic run to run, and the pass does not touch it. 7 rows (Scoreboard testflags;
  ibex_controller, ibex_core, ibex_id_stage, ibex_lockstep in both modes) exit 3 on both binaries in this
  reproduction of the command line (an undeclared hierarchical name: the harness gives them more than the
  `slang:` line). Those are read in the gate below. Surelog was not run on any row.

## 6. Gate

Prediction, written before the run (stages probe, surelog, uhdm2rtlil, svtests; the baselines are the pushed
head's, without pass 793):
- probe: `regressions=0`. Conversions: the base's 15 (v11u427 VX vx01 vx07 vx09 vx10 vx16 vx17; v11u407
  VX/vx02; v11u487 VV/vv08; r11u491 OB/ob22; r11u432 UD/ud06; v11u586 AO b13_unsigned_not_d32,
  o08_unsigned_neg_d32; v11u532 CA/c04_unsigned_m1; r11u586 OV v46_unsigned_neg, v71_unsigned_neg_def8) and
  this pass's 8 (r11u539 FL/c01_if_local_then_return, v11u287 VM/mi_lit_xor, v11u425 VB/vb07, v11u539 A
  e08_if_taken_same, f09_if_formal_ret_literal, f10_if_formal_taken, g01_case_label_match,
  g06_case_default_noassign). One change: v11u273 VF/vf02_case_returns (toward golden). Fresh rows, all
  EQUAL: pass 793's 96, the implementer's 24 (f20 moved to the residues), this verifier's 75.
- surelog, uhdm2rtlil, svtests: `regressions=0`, no conversion, no change.

The gate on the verified build (frozen, md5 3868c4267e22bc6a29392a06ac1c6cc0), exit 0:
- probe: `regressions=0 conversions=23 changes=1 only-fresh=195 only-committed=0`: the 15 base movers and the 8
  conversions named above, the CHANGE v11u273 VF/vf02_case_returns `differ:fullname(5) -> differ:type(1)`,
  195 fresh rows (96 + 24 + 75). As predicted.
- surelog: `regressions=0 conversions=0 changes=0`. uhdm2rtlil: the same.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1952, TIMEOUT=1).
- The stages surelog and uhdm2rtlil ran inside this one gate, not in a separate run before it (the row check
  of section 5 stood in for it, to keep the sweep lock free).

Content scan against control/base793 (the base's landing sweep), comparator strictcmp.bin, 62345 pairs:
62235 STRICT_EQUAL; 2 RAW_STRICT_EQUAL (r11u123canon t07 and sv-tests tnoc, the known noise); 99 ONLY_SWEEP
(this pass's fresh cases: the implementer's 24, the verifier's 75); 9 moved: the 8 conversions (STRICT_NOTEQUAL
file or line against the control, EQUAL to golden in the gate) and v11u273 VF/vf02_case_returns (NOT_EQUAL
stage1 against the control: the CHANGE toward golden). No row of the Surelog, uhdm2rtlil or sv-tests stages
moved; no open row outside the pass's own cases and conversions moved.

## 7. Surelog bug (the implementer's f24)

`function automatic int f(int n); if (n) return 7; return 5; endfunction assign o = f(-1);` golden folds to the
`5` (ExprEval.cpp `if (val > 0)`); IEEE 1800-2017 12.4 takes any nonzero known value as true (7). The master
recorded it with controls. The verified law gives the base's bytes there in both views (F/f24 and F/f32).

No independent verifier other than this one ran; the master's landing check follows.

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with this pass
applied on the head (the sources the verifier built). Both modes,
collection on.

- The pass's 99 cases: STRICT_EQUAL in both modes, byte-identical
  to the verified binary's databases.
- Two held-out cells written before the verifier's fixes, kept
  under `landing/`: z01 (package and module functions with nested
  `if` and `case` returns, read by a localparam and by unpacked
  array elements) and z02 (functions whose `if` or `case` runs a
  return or a write, a compound condition, a negated condition).
  z01 fails `uhdm-cmp` before and after, z02 differs in a full
  name before and after. Both move toward golden: dump-line
  distance 185 to 137 and 190 to 60 in the default mode, 478 to
  426 and 578 to 458 in the elaborated mode. No key above golden's
  and the head's count, none of golden's objects lost. What is
  left is named in the abstentions above (a package callee, a
  written formal).
- 121 further held-out cells of passes 745 to 793 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the binary that holds this pass and pass 794
(both landed under it): exit 0, no regression in any stage. Probe:
the 8 conversions and the one change (vf02_case_returns, from five
full-name differences to one type difference) named above, nothing
else. The pass's 99 cases are fresh and EQUAL. No row of the
Surelog, uhdm2rtlil, downstream and sv-tests stages changes status.

Content scan against the head's sweep: those 9 cases are the only
databases that move. No other probe case and no suite database
changes even in bytes.
