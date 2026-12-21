# v11u762repro: verifier of pass 762

Adversarial verification of r11u762repro (seven laws) on base 8af2698e1.
Modes, as in every number below: nd = `--single-unit --nobuiltin` against
`-parse -nobuiltin` (the probe gate view), ne = the same elaborated, bd / be =
the two views with the builtin classes. "Converts" means STRICT_EQUAL in the
mode named, collection on. Golden is Surelog v1.96 (the pinned one); it was
never run on a suite row: suite goldens come from the cache.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § oobClsRetEnumOperandFold762 | R11U762_OOBRETENUM_OFF | holds; extended by § oobClsRetEnumBasedFold762v (based-literal enum values) and § oobClsRetEnumInsideSetNoParent762v (`inside` set members) |
| § inheritedTdRetRefVar762 | R11U762_INHTDRET_OFF | holds; its span broke when the derived class name sorts before the base's (the master's h04): fixed by § inheritedTdRetSpan762v |
| § hoistedLocalSpecAtName762 | R11U762_HOISTSPECNAME_OFF | holds (S/sv02, sv07 convert by it) |
| § impPkgCopySpecPair762 | R11U762_IMPPKGSPEC_OFF | holds; no cell converts by it alone (as the implementer says); h05 per-importer objects read as golden |
| § stmtCallArgEarlyBound762 | R11U762_STMTCALLARG_OFF | holds for a whole argument; golden's boundary is the whole argument tree of a user call statement or void-cast call statement: widened by § stmtCallArgTree762v |
| § oobFormalClsTdListing762 | R11U762_OOBFORMALTD_OFF | held too wide: a target class that declares a typedef of itself keeps golden's placeholder; narrowed by § oobFormalTargetSelfTdAbstain762v (it removed pass 751's g02 object flags) |
| § nestedForeachShadowFreshVar762 | R11U762_FOREACHSHADOW_OFF | holds; 14 attack cells, 13 convert, none break |

`R11U762_OFF=1` gives base.bin's bytes, and `R11V762_OFF=1` gives
rebased.bin's bytes. Both checks ran on 357 cells in four modes and on
BuildUVMPkg. The cells are the cases and residues of both passes, the
master's h01 to h05, and the 56 neighbour cells that moved.

## The verifier's fixes (switches R11V762_*_OFF, all under R11V762_OFF)

- § inheritedTdRetSpan762v (TaskFuncEmit.cpp, `R11V762_INHTDSPAN_OFF`).
  - The case: § 10 has already made the Return a ref_var, which happens when the
    derived class sorts before the base.
  - Before the fix, the law abstained and the ref_var kept the typedef's span.
  - Golden puts the ref_var at the written name.
  - Converts: I "ba" cells, K k01–k06, h04.
- § stmtCallArgTree762v (ExprEmit.cpp, `R11V762_STMTCALLTREE_OFF`). Golden
  early-binds every reference in the argument tree of a user call that is
  itself a statement or a `void'` call statement, and that holds above
  if/else arms, repeat, event control, do-while and forever. It binds late
  for:
  - an assignment;
  - `new(...)`;
  - a system call statement, and a user call inside a system call;
  - a cast operand;
  - a wait, for, delay or case item.

  Converts: A grid (13 cells beyond the implementer's) and h01.
- § oobClsRetEnumBasedFold762v (StmtEmit.cpp, `R11V762_ENUMBASED_OFF`). The fold of a
  HEX/BIN/OCT enum value takes the enum_const's radix, value, size and
  decompile; g12, g13, g17 convert.
- § oobClsRetEnumInsideSetNoParent762v (StmtEmit.cpp, `R11V762_INSIDESET_OFF`).
  - Applies to a folded constant that is a member of an `inside` set (the
    operands after the first).
  - Golden gives such a constant no parent, so the fix writes none.
  - Before the fix, ours parented it.
  - Converts: g03.
- § oobFormalTargetSelfTdAbstain762v (TaskFuncEmit.cpp,
  `R11V762_TARGETSELFTD_OFF`). The rule: when the typedef's target class
  declares a typedef of its own specialization, golden keeps the definition's
  placeholder, and the law now abstains there.
  - Found by: the neighbour scan, on pass 751's
    G/g02_oob_formal_selfscoped. Under the implementer's law that cell lost
    the placeholder that golden writes, a golden object missing in ours
    (go_n 4 > go_p 2).
  - Abstains on: Y y01–y07, y10, y14, y21, y22. Each gives the base's bytes.
  - Still binds the listing on: y08, y09, y11–y13, y15–y19. All convert.

Clauses and pairs: CLAUSES (one property per pair).

## The master's items (golden / base / patched)

1. **Merge.** All 67 r11u762 cases read STRICT_EQUAL on rebased.bin and on
   the verified binary, in all four modes:

   | Cases | Change in all four modes (unless noted) |
   |---|---|
   | 37 | CF to EQ |
   | 13 | EQ to EQ |
   | 6 | SNE to EQ in nd and bd; EQ in ne and be |
   | 11 | SNE to EQ |

   The 68 residues of r11u762repro read as its report says.

   Per-switch coverage, measured on v2 in nd mode, each switch set alone
   against the full binary. The cells it moves:

   | Switch | Cells moved | Families |
   |---|---|---|
   | OOBRETENUM | 27 | E, G, h04 |
   | INHTDRET | 59 | I, K, Q, R, V, h04 |
   | HOISTSPECNAME | 10 | S, h05 |
   | IMPPKGSPEC | 9 | S, h05 |
   | STMTCALLARG | 40 | A, B, h01 |
   | OOBFORMALTD | 14 | T, X, h02 |
   | FOREACHSHADOW | 24 | F, H, h03 |

   BuildUVMPkg on the verified binary, in default and testflags:
   - `uhdm-cmp` EQUAL;
   - strict reads STRICT_NOTEQUAL `file`;
   - its bytes are the same as rebased.bin's.

   The UVM table and the five rows are under Gate.
2. **Statement call.** Every tests/probe case was byte-scanned base against
   rebased, then base against the verified tree (59,940 cells, nd mode). Only
   the 54 r11u762repro cases move. g31a3 also shows up, but slang rejects it
   in both builds, so no database is written.

   h01: nd and bd go from STRICT_NOTEQUAL `actual` on the base to
   STRICT_EQUAL (the void-cast reference now binds the formal); ne and be
   read STRICT_EQUAL on both.

   Golden's boundary is the A grid (46 cells): see § stmtCallArgTree762v.
   The base was already right for:
   - an `if` condition (a09);
   - a `case` expression (a10);
   - a `while` condition (a29);
   - a member read (a05);
   - a static call (a14).

   Residue: a parenthesized argument (a21, a37). golden keeps the formal;
   slang re-parses `(x)` as a sequence expression, so our syntax walk does not
   reach the argument list.
3. **Own-class formal.** h02: golden 109 objects, base 123, patched 109
   (nd); 14 objects beyond golden on the base, 0 patched; still CMP_FAIL
   on the base's `vpiInstance` of the in-class prototype formal's
   logic_typespec (not pass 763's placeholder; the placeholders' instance
   fields read as golden). The pass rightly removes the two base copies.
   The X grid has residues on these, named in CLAUSES:
   - x06: an enum (the same cause as t08: the nobuiltin listing has no class enum);
   - x07: a struct span;
   - x08: `p::cache::size_t`;
   - x10: a bare name in the definition, where golden binds the listing too
     (a gap in the law's "written `<OwnClass>::`" clause);
   - x13: a qualified prototype;
   - x14: a class of a module;
   - x15: a `$unit` class;
   - x11, x12, x16: only the base's prototype instance field is left.
4. **Inherited typedef return.** h04 converts in all four modes (the
   master's span break was the derived-first name order, fixed above).

   The I grid covers:
   - types: `longint unsigned`, `byte signed`, `logic signed [7:0]`, int, bit vector;
   - one, two and three levels;
   - a parameterized base.

   All of these convert in both name orders.

   Residues:
   - string and real (i09–i12): the base does not list them;
   - an enum in the nobuiltin modes (i17, i26);
   - a typedef of a typedef (i19, i28): golden binds the listing at the package typedef;
   - unpacked (i25): ours is an array_var where golden writes a ref_var;
   - a class in a generate-if (i35): a base difference.
5. **Enum fold.** Convert:
   - g03 `inside`, g12 and g13 after my fixes;
   - g06 unary `!`, g07 a parameterized class, g08 a static method with a
     formal, g09 a formal, g14 a concatenation;
   - g17 (logic-based enum).

   Already equal on the base:
   - g01 (an `if` arm);
   - g04 (a case item);
   - g05: a scoped constant of ANOTHER package. Golden keeps the reference
     and so do we (equal). This is the neighbour of pass 768's head.

   Residues:
   - g02: a return of a call;
   - g10: a `$unit` class (the law needs a home package);
   - g11: a call inside the operation (golden differs earlier);
   - g15: two importing packages. Golden also folds the importers' copies of
     the method; ours keeps the reference there. This is a gap. The cell
     still moves nearer, 52 to 42 dump lines.

   The implementer's residues:
   - e16, e17 and e22 read EQUAL in all modes.
   - e18: the class enum of the nobuiltin views (the same cause as x06).
   - e29: the module class's task_func copy.
   - e13: golden folds the whole operation to a 1-bit BIN constant. The
     law's abstention is right; this is another rule.
6. **Foreach shadow.** h03 converts in all modes. Attack H h01–h14 (two variables one
   shadowing, none shadowing, static and non-static, class of a module,
   `$unit` class, outer use after the inner loop, task without begin,
   three levels, generate-for): 13 convert, none break. f02's `--parent 3`
   difference is on base.bin too (the class_typespec of the static queue
   property has no parent).
7. **h05.** Object counts:

   | View | Golden | Base | Patched | Golden-only: base to patched |
   |---|---|---|---|---|
   | nd | 357 | 281 | 357 | 89 to 13 |
   | ne | 472 | 354 | 430 | 131 to 55 |

   The 13 objects that are ours beyond golden are the base's 13:
   - 12 nameless class_typespecs that golden parents under ref_typespec
     inside the importers' task_func copies (ours are unparented);
   - int_typespec 3:24 under type_parameter T.

   The `res` class_typespecs per importer and per local read as golden by
   parent, span, instance and attributes. Golden lists ap::comp::new in the
   importer's task_funcs, and so does ours. The implementer's "next
   difference" is the parents of those nameless typespecs.

   The S grid:
   - sv02 (named import) and sv07 (value parameter) convert by
     hoistedLocalSpecAtName762.
   - sv01, sv03, sv04 and sv06 stay CF on that same cause.
   - sv05 is equal on the base.
8. **`--parent 3`.** I ran it on every cell that `uhdm-cmp` reads equal on
   the base, in all modes and on every run directory: 2,230 readings.
   - One count rises: H/h14 (a class in a generate-for), 6 to 11.
   - It is unmasking, not a new difference. On the base the walk stops at
     the law's own type divergence. Patched, it reaches the three
     `class_typespec grid` of the generate copies, which golden parents
     under `class_var h`.
   - h15, the same module without shadowing, shows the same `parent=3` on
     base.bin.
   - 909 readings fall.

## Neighbours

Byte scan base against the verified binary on every tools/probe cell outside
the pass (34,428, nd). Rejected-source noise (rc 3 both) aside, 59 cells
move, in passes:

- 187, 747, 751, 758, 759, 760, 763;
- the verifiers v11u412, v747, v751 and v760.

vt04 of v11u523 segfaults in both binaries (base too).

Read against golden in four modes, the 56 cells that remain:
- 12 SNE to EQ, 10 CF to EQ, 1 CF to EQ in the builtin modes;
- 1 CF to SNE;
- 32 CF that stays CF (14 of them SLF elaborated).

No golden object is lost and no key rises above golden's and the base's
count (lcobj): pass 751's g02 was the one flag, and the self-typedef
abstention removed it.

## Prediction of the gate's movers (written before the gate)

- **probe:**
  - regressions=0;
  - conversions: none of the baseline's rows;
  - fresh rows: the 67 cases of tests/probe/r11u762repro and the 118 of
    tests/probe/v11u762repro, all STRICT_EQUAL.
- **surelog:** BuildUVMPkg default and testflags change from CMP_NOTEQUAL
  to STRICT_NOTEQUAL (changes=2). No other row.
- **uhdm2rtlil:** no change.
- **svtests:** apb_protocol_monitor and uvm_files go from DIFFERENT to a
  strict-only status (2). No other status changes; the other UVM rows stay
  DIFFERENT.

## Gate

The gate ran stages `probe surelog uhdm2rtlil svtests` on the frozen verified
binary (md5 38115307d8e10885b5c19b9c5f5e63ac, the tree's build), through the
sweep lock. Exit 0: every stage's comparison returns 0, and sv-tests exits
1 only on regressions.

- **probe:** regressions=0 conversions=0 changes=0 only-fresh=185 only-committed=0.
  The 185 fresh rows are the 67 r11u762repro cases and the 118
  v11u762repro cases, all EQUAL, strict equal.
- **surelog:** regressions=0 conversions=0 changes=2. BuildUVMPkg default
  and testflags go from CMP_NOTEQUAL to STRICT_NOTEQUAL differ:file(2).
- **uhdm2rtlil:** regressions=0 conversions=0 changes=0.
- **svtests:** regressions=0 conversions=2: apb_protocol_monitor and
  uvm_files go from DIFFERENT to STRICT_NOTEQUAL. Not equal, so nothing is
  promoted.

  Totals: BOTH_REJECT=330 DIFFERENT=161 EQUAL=1796 SLANG_ONLY=1
  STRICT_NOTEQUAL=2 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346).

The movers are exactly the prediction.

The other UVM-style rows: SimpleUVM, SeqDriver, MiniAmiq, ApbSlave and
Scoreboard stay CMP_EQUAL (equal). Scoreboard testflags is SLANG_REJECT, as
in the baseline.

First divergence (line 3 of `uhdm-cmp`) of the 156 UVM sv-tests rows:

| Head | base (control) | verified |
|---|---|---|
| uvm_pkg 3426:48 constant (the enum fold) | 148 | 0 |
| uvm_pkg 134:60 constant | 0 | 115 |
| class_typespec uvm_resource 53:3 | 5 | 10 |
| parameter UVM_ALL_ON 288:28 | 0 | 8 |
| ref_typespec packet_in / packet_out | 0 | 8 |
| a user package object | 0 | 9 |
| package uvm_pkg | 1 | 1 |
| decompile | 2 | 3 |
| CMP_EQUAL | 0 | 2 |

The verified column is the implementer's table (115 / 10 / 8 / 8 / 9 / 3 /
1 / 2).

## Content scan

The scan ran on the gate against control/8af2698e1 with the campaign's
strictcmp.bin.

- 60,224 pairs: 59,879 STRICT_EQUAL, 185 ONLY_SWEEP (the pass's new cases),
  158 NOT_EQUAL, 2 RAW_STRICT_EQUAL. Content moved: 343.
- NOT_EQUAL:
  - BuildUVMPkg default and testflags (the gate movers);
  - the 156 UVM sv-tests rows, exactly the UVM row list (open rows; heads
    in the table above).
- Rows outside the pass, each read:
  - probe r11u123canon/arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL):
    the gate's database is byte-identical to base.bin's on this case, and
    two runs each of base and verified give one md5. The control's copy is
    the one that differs. Not moved by this pass.
  - svtests generated/tnoc/tnoc (RAW_STRICT_EQUAL): base.bin's database on
    the row's own command line is byte-identical to the gate's. Only the
    control's copy differs. Not moved by this pass.

## Landing check (master, land-change 1a)

The verified patch stands on the head it was verified on; the five
sources equal the verifier's tree byte for byte. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0 and no Surelog log of a cell holds an
error:

- The 185 equal cases of this pass (implementer's 67, verifier's
  118): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Five held-out cells of the master, `landing/z01` to `z05`. z01
  (statement calls with a formal, a property and a local as
  arguments in out-of-body tasks and functions, one under a `void'`
  cast) reads STRICT_EQUAL in both modes (the parse view read
  STRICT_NOTEQUAL `actual` on the head; the cast's argument is the
  gap the verifier's argument-tree law closes). z03 (nested foreach
  loops reusing the loop variable's name) and z04 (enum comparisons
  in out-of-body returns; returns typed by an inherited typedef,
  among them `int unsigned` two levels up: the break of the span
  the verifier's span law removes) read STRICT_EQUAL in both modes
  (STRICT_NOTEQUAL and CMP_FAIL on the head). z02 (out-of-body
  formals typed through the own class) and z05 (hoisted constructor
  locals of specializations, two importers) stay not equal and move
  nearer golden (order-free distance 80 to 2 and 608 to 214 in the
  parse view, 84 to 3 and 922 to 524 elaborated), with no key above
  golden's and the control's count and no golden object lost.
- Two held-out cells of older class passes (generic class handles
  copied by importers; class typedefs on properties and pure
  virtual returns) move nearer in both modes (374 to 220 and 37 to
  25). 49 further held-out cells of passes 745 to 765 and seven
  pair cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 762 and 766 together, on the landing
binary that holds both, exit 0, `regressions=0` on all five stages.
This pass's movers: BuildUVMPkg of the Surelog suite, default and
testflags, CMP_NOTEQUAL to STRICT_NOTEQUAL `differ:file(2)`
(`uhdm-cmp` reads it equal), and apb_protocol_monitor and uvm_files
of sv-tests, DIFFERENT to STRICT_NOTEQUAL `differ:file(74)`; the
four baseline lines record the new status, so that a fall back to
a structural difference fails the gate. The 185 new probe cases
read EQUAL. Content scan against the control sweep of the head:
the 156 UVM rows of sv-tests and BuildUVMPkg in both modes (not
equal before and after; the table of first divergences above) and
the new cases; no equal row's content moved by this pass. The
sv-tests tnoc row timed out in this sweep (three builds ran beside
the gate); run alone the landing binary writes its database in 56
seconds, the head's binary in 69, the same size: the row's
baseline line stays as it was.
