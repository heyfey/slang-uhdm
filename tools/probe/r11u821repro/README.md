# Pass 821 (implementer): a crash hunt over the whole corpus

Base: 5066fd0323 (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes 803 to 816 landed).  Direction in every diff: LHS, `<`, golden =
Surelog; RHS, `>` = ours.

## Step 0 (written before any source edit)

The two measures of pass 816's verifier (tools/probe/v11u816repro/README.md),
rebuilt from this base's sources into the pass's scratch:

- Measure 1: the seven exporter sources and a scratch copy of
  uhdm_main.cpp compiled with `-O1 -g -fsanitize=address
  -fsanitize-recover=address -fno-omit-frame-pointer`, linked to the
  tree's uninstrumented slang and UHDM libraries.  The scratch copy of
  uhdm_main.cpp adds the verifier's live-set check after exportDesign and
  before the save (every live object's parent, every live ref_typespec's
  actual and every live ref_obj's actual is in the Serializer's object
  table; pointers only).  It is not part of the patch.
  `ASAN_OPTIONS=detect_leaks=0:halt_on_error=0:hard_rss_limit_mb=6000`.
- Measure 2: the same binary with
  `max_free_fill_size=1000000:free_fill_byte=255`, its database compared
  byte for byte with the release binary's on the same arguments.

The builds ran one compiler at a time, under the campaign's build lock.

Check on the known defects of pass 816 (gate flags `--single-unit
--nobuiltin`, parse view `d` and elaborated view `e`):

| cell | setting | d | e |
|---|---|---|---|
| tools/probe/r11u816repro/cases/C/c01_import_initial | measure 1, `R11U816_KEYTSREF_OFF=1` | rc 1, 2 heap-use-after-free (read typedefParentModel134, UhdmExporter.cpp:1612 / :2410; freed by `FactoryT<ref_typespec>::Erase` from exportDesign's inlined defaultParamPatternClone624), then SEGV | the same |
| the same | measure 1, no switch | rc 0, 0 reports, 0 stale | the same |
| tests/probe/r11u816repro/cases/C/c06_own_localparam | measure 2, `R11V816_RONAME_OFF=1` | rc 1, SEGV under the fill | the same |
| the same | measure 2, no switch | rc 0, 0 reports, 0 stale, the release's bytes | the same |

So both measures see both known defects with their switches set and are
clean without them.

Time: 200 measure-1 runs (a random draw of the erase-law cases below, both
views), two at a time: 6.2 s.  Most probe cases run in a few hundredths of a
second under the sanitizer.  So the whole probe corpus (143,516 runs) is
about an hour and a quarter, the tools/probe cells (60,242 runs) about half
an hour; the suites run one row at a time.

Plan of the corpus run (base binary, measure 1, two at a time under
`nice -n 10`, one fixed database path per job, one table line per run):

1. the gate cases of the passes of every law that calls `Erase` (the 77
   call sites of src/ and uhdm_main.cpp, 35 passes: their `r11u<N>repro`
   and `v11u<N>repro` directories): 4878 cases, both views;
2. every other gate case of tests/probe (66880), both views;
3. every tools/probe cell (30121), both views;
4. the Surelog suite (1254 row runs: every row of base816's control with a
   `slang:` line and not SLANG_REJECT; excluded: BlackBePipeInt,
   BlackParrotComplex, BlackParrotSkipParam, Earlgrey_f49474bc) and the
   uhdm2rtlil suite (3220 row runs), each with the gate's arguments from
   its cmds.txt, from the test's directory, one row at a time.

Then the release binary (pristine) over tests/probe and tools/probe, both
views, exit status only; the release binary with the traces of the 13
sites' laws over the erase-law cases (which site each cell drives); and
measure 2 over every cell that drives one of the 13 sites plus a random
5000 of the others.

## Finding A: § typedParamRetLitSize646 frees a reference the end-of-export drain still holds

The one use of freed memory the measures found beyond pass 816's.

- Minimal source (tests/probe/r11u821repro/cases/A/a01_logic8):

      module dut(output [31:0] y);
        function automatic int f(); int b; b = 2; return b; endfunction
        localparam logic [7:0] P = f();
      endmodule

- Frames (measure 1, both views): a READ of 8 bytes at
  `drainShareDefParamTs` (ParamEmit.cpp, `e.rt->Actual_typespec()`) and a
  WRITE of 8 bytes at the same function (`e.rt->Actual_typespec(...)`),
  called from exportDesign; freed by `FactoryT<ref_typespec>::Erase` from
  `stampEvalFuncLocals497` (TaskFuncEmit.cpp, the erase of
  § typedParamRetLitSize646, one of the verifier's 13 sites); allocated in
  emitParameters (the elaborated param_assign's Rhs reference).  Under
  measure 2 the run dies in the same read.
- Owner and stale holder: § typedParamRetLitSize646 replaces the folded
  constant's reference by a fresh one (`rt2`) and erases the old one as
  "the constant's alone".  It is not: the elaborated param_assign's Rhs
  reference was parked in `pendingShareDefParamTs` (the share of the
  definition parameter's typespec, bound at the end of the export), and
  the drain then reads the freed reference and writes its actual into the
  freed block.  In the release binary that write lands in whatever the
  allocator gave the block to since.
- Release deaths: on the gate cases the release binary survived (the block
  was not reused in a fatal way); grid cell A/a05_two_inst_logic8 (the same
  parameter in a child instantiated twice) made the base release binary die
  of SIGSEGV in the parse view, with and without `--single-unit`, in this
  pass's measurement (prun's run of the same binary in another directory
  survived: the death depends on the layout).
- Cells it fires on in the corpus: tests/probe/r11u646repro/cases/RL rl03,
  rl07, rl09, rl21 and tests/probe/v11u646repro/cases/R/pt_logic_15_0, both
  views (10 runs; 20 use-after-free reports); no suite row, no tools/probe
  cell.  Grid A (scratch, 10 cells): a01, a04 (a parameter port), a05 (two
  instances), a08 (a package function), a09 (`logic signed`); not a02
  (`int`), a03 (`bit [7:0]`), a06 (a generate block), a07 (an interface),
  a10 (a `parameter` read by `assign y = P`: § typedParamRetLitSize646's
  shared-assignment abstention).

### The law: § litRefLeavesShareDrain821

Switch `R11U821_LITREFDRAIN_OFF` (`R11U821_OFF` drops the pass), at the
erase of § typedParamRetLitSize646 (TaskFuncEmit.cpp): the parked
`pendingShareDefParamTs` entries that name the erased reference leave the
list with it.  The constant holds `rt2`, which no entry names, so the drain
binds nothing it did not bind before: the entry's only effect in the base
was the write into the freed block.  Not a liveness test at the reading
line and no skipped erase: the reference is still erased, its holder goes
with it.

Measured (base = pristine, fixed = the release build of this tree):

- Measure 1 on the 646 cases (r11u646repro, v11u646repro, all cases) and
  grid A, both views, 212 runs: base 20 runs with reports, fixed 0, fixed
  with `R11U821_LITREFDRAIN_OFF=1` 20 (the earlier read comes back).
- Release bytes, the same cells, both views, with and without
  `--single-unit` (424 runs): 422 byte-identical; the 2 others are
  A/a05 parse view, where the base dies (139) and the fixed binary writes
  the database golden writes (STRICT_EQUAL, below).  With
  `R11U821_LITREFDRAIN_OFF=1` the fixed binary is the base: 422 identical,
  a05 parse view 139 on both.
- Against golden (prun, both views, `--single-unit`; Surelog's logs free of
  `ERR:`/`SNT:`): a01 a02 a03 a04 a05 a07 a08 a09 a10 STRICT_EQUAL on both
  binaries with the same bytes (a06, a generate block where the law does
  not fire, is CMP_FAIL on both, an older cause, not kept).
- Cases (tests/probe/r11u821repro/cases/A, all EQUAL): a01_logic8,
  a04_port_logic8, a05_two_inst_logic8, a08_pkgfn_logic8,
  a09_logic8_signed (the law fires), a02_int and a03_bit8 (it does not).
- Clause (CLAUSES): the erased reference is the one a parked entry names,
  which is when § typedParamRetLitSize646 erases at all (a logic-vector
  parameter): pair A/a01_logic8 / A/a02_int.  No abstention: an entry that
  names an erased reference never has a live object to bind.  In the whole
  corpus the erase of § typedParamRetLitSize646 (its trace `logic param
  ts`) fires on exactly the 5 cells above, both views, and every firing had
  a parked entry (a use-after-free report).

## The corpus run (measure 1), base binary

Gate flags; one table line per run (scratch tab.base.*).  "reports" are
sanitizer reports; "stale" runs where the live-set check found an object
whose parent or actual is not live.

| corpus | view | runs | runs with a report | use-after-free runs | stale | other |
|---|---|---|---|---|---|---|
| tests/probe, erase-law passes | d | 4878 | 5 | 5 (finding A) | 0 | |
| tests/probe, erase-law passes | e | 4878 | 5 | 5 (finding A) | 0 | |
| tests/probe, other | d | 66880 | 8 | 0 | 0 | 8 stack overflows; 3 rc 3, 10 rc 4 |
| tests/probe, other | e | 66880 | 8 | 0 | 0 | 8 stack overflows; 3 rc 3, 10 rc 4 |
| tools/probe | d | 30121 | 8 | 0 | 0 | 8 stack overflows; 474 rc 3, 111 rc 4 |
| tools/probe | e | 30121 | 12 | 0 | 0 | 8 stack overflows, 4 SEGV in UHDM's elaborator (below); 474 rc 3, 111 rc 4 |
| Surelog suite | d | 690 | 5 | 0 | 0 | 5 stack overflows; 3 rc 4 |
| Surelog suite | e | 564 | 1 | 0 | 0 | 1 stack overflow; 3 rc 4 |
| uhdm2rtlil suite | d | 3220 | 0 | 0 | 0 | |

rc 3 is slang rejecting the source, rc 4 the exporter's "unsupported
construct" exit (the release binary gives the same statuses).  The 38
stack overflows are the sanitizer build's larger frames in the deep
`emitExpr` / ASTVisitor recursion (r10vrgg8, r10vrgg9 v_deep*, r11u80 /
r11v80 grids, Compl1001, Earlgrey_0_1, YosysOldOr); run again with an
8-times larger stack (`ulimit -s 4000000`) all 38 exit 0 with 0 reports and
0 stale objects, and the release binary survives every one of them.  Listed,
not fixed.

### The same run on the final binary (sanitizer build of this tree's sources)

| corpus | view | runs | runs with a report | use-after-free runs | stale |
|---|---|---|---|---|---|
| tests/probe, erase-law passes | d / e | 4878 / 4878 | 0 / 0 | 0 / 0 | 0 / 0 |
| tests/probe, other | d / e | 66880 / 66880 | 8 / 8 | 0 / 0 | 0 / 0 |
| tools/probe | d / e | 30121 / 30121 | 8 / 12 | 0 / 0 | 0 / 0 |
| Surelog suite | d / e | 690 / 564 | 5 / 1 | 0 / 0 | 0 / 0 |
| uhdm2rtlil suite | d | 3220 | 0 | 0 | 0 |

The remaining reports are the same 38 stack overflows (two of them ran on
to the 600 s limit after the overflow this time: r10vrgg8 v8_recurse_uncond
and YosysOldOr testflags) and the same 4 SEGVs in UHDM's elaborator; with
the larger stack the 38 exit 0 with 0 reports and 0 stale objects, as on the
base.  The final binary's release build over tests/probe and tools/probe,
both views (203758 runs): the same exit status as the base on every run;
the only signals are the same 4 cells.

## Measure 2 (freed memory filled), base binary

Every run of the erase-law cells (the 15148 cell-views of the traced run:
the gate cases and tools/probe cells of the 35 erase-law passes and of pass
617) and a random 5000 of the other gate and tools/probe cell-views: 20148
runs, each against the release binary's database.

- 20084 exit 0 with the release's bytes, 0 reports, 0 stale objects.
- 10 die in the read of finding A (the 646 cells, both views).
- 3 stack overflows (r10vrgg8/9 cells, above).
- 33 rc 3, 16 rc 4, as the release.
- 2 exit 0 with other bytes than the release: v11u730repro A/a03 (e) and
  r11u698repro RH/h02_two_mid_ac (d).  The sanitizer build WITHOUT the fill
  gives the same other bytes (h02: both differ from the release at the same
  byte), and the fill's database reads STRICT_EQUAL against the release's
  (384 objects): the order of typespec copies follows the build's memory
  layout (the noise pass 816's verifier named), not a read of freed memory.

## The 13 erase sites of pass 816's verifier

"Driven": the release binary with the traces of the site's law
(`R11U<N>_TRACE=1`) over the 15148 erase-law cell-views and the variants
below; the trace named is the one at the erase (for 617 the law's own
traces, so an approximation).  On every driven cell-view measure 1 read 0
stale objects and 0 reports, and measure 2 the release's bytes, except site
4 (finding A).  The variants (scratch grid/S) put the bound or value behind
an import of a package parameter (the import copy is the deep clone that
parents an actual at its reference, the shape of 816): every one 0 reports,
0 stale, the release's bytes under the fill.

| # | site (base line) | law | driven (cell-views) | object hanging at the freed reference |
|---|---|---|---|---|
| 1 | ParamEmit 19526 | § tpAggCloneDeepCopy637 (orphan sweep) | 13 (r11u637 TA), and variants s637_imp, s19526_untyped (untyped imported bound) | none: the orphan constant's reference is erased only when parented at the constant and unreached; no stale object |
| 2 | ParamEmit 19752 | § elabHpMidOpIdxSel647 (orphan sweep) | 90 (r11u647/v11u647 HP) | none; variant s647_imp did not drive it |
| 3 | ParamEmit 62016 (verifier's 61706) | § caFoldTsFollowsPa487 | 194 (97 cells) and s487_imp | none: the pending clone's reference has no actual yet (the clone is the step the dropped entry skips) |
| 4 | TaskFuncEmit 19315 | § typedParamRetLitSize646 | 10 (5 cells) | NOT an object: the drain's parked entry; finding A, fixed |
| 5 | TypeEmit 14018 | § patMemberBoundPortSel655v | 6 (3 cells, interface ports) | none |
| 6 | TypeEmit 14187 | § patMemberBoundShare655v | 108 (54 cells, import copies of a struct parameter) | none |
| 7 | TypeEmit 14218 | § patMemberBoundCopy655 (shared) | 60 | none |
| 8 | TypeEmit 14263 | § patMemberBoundCopy655 | 394 and s655_tagged (`'{default: ..}` package value) | none |
| 9, 10 | TypeEmit 32225, 32234 | eraseExprTree617 (§ replacedRangesErased617v) | about 428 (617 law traces) and s617_imp | none |
| 11 | UhdmExporter 47722 | § cloneHomeIsListingRefVar781 | 50 (25 cells) | none |
| 12 | ExprEmit 78453 | § unreachedCopyDropsMint622v | 8 (r11u622 GC g01 ...) and s622_imp | none |
| 13 | ExprEmit 78527 | the mint sweep of 622v (no trace at the site) | not identified | not measured beyond the corpus run's 0 stale objects |

No guard was added at any of the 12 sites without a stale object.

## Other deaths (release binary)

Base release binary (pristine) over every dut.sv of tests/probe (71758)
and tools/probe (30121), both views, `--single-unit --nobuiltin`, exit
status only: 203758 runs, 4 signals, all tools/probe residue cells in the
elaborated view, all inside UHDM's own elaborator on a null field of our
database (not freed memory; measure 1: a SEGV on address 0 / 8, 0 stale
objects after the export):

| cell | frame | null field |
|---|---|---|
| r11u254repro/cases/F/f04_class | `ElaboratorListener::enterFor_stmt` (for_stmt DeepCopy in elabClass_defn) | the for-init assignment's Lhs for `this.k` |
| v11u254repro/cases/F/vf02_iface | the same | the for-init Lhs for an interface-port member `ip.cnt` |
| v11u254repro/cases/F/vf04_hier | the same | the for-init Lhs for a hierarchical path `u.x[0]` |
| v11u604repro/residue/B/b_size_type | `ExprEval::reduceExpr` from `UhdmAdjuster::updateParentWithReducedExpression` | `$size(logic [5:0])` written with no argument |

All four are recorded residues of their passes (r11u254's README: "The
`--elabuhdm` crash stays on `this.k`"; v11u254: vf02, vf04 "rc 139
remains").  Not fixed here: in each the base writes a parse-view database
(rc 0) and the fix is to write an object there (a for-init Lhs, the
`$size` argument), which changes those bytes; this pass may not change a
database the base writes.  Golden on f04 is no guide either: Surelog
reports `ERR:UH0705 Unsupported data type` on `this.k` and writes an
`int_var` Lhs.  They are convergence items for a pass of their own.

The suites: the control sweep of the base (base816) has no crash status in
either suite; the sanitizer runs above show no death but the stack
overflows the release binary does not have.

## Predicted movers (written before the gate)

The law changes only runs in which the drain held a freed reference; on
every measured cell where the base writes a database the bytes are the
base's.  Probe stage: the 7 new cases of this pass (A/a01, a02, a03, a04,
a05, a08, a09), fresh, all EQUAL; nothing else.  Surelog, uhdm2rtlil,
sv-tests: no mover.  Content scan: the 7 fresh cases and nothing else
(besides the known noise rows of every scan).

## Gate (final binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe      regressions=0 conversions=0 changes=0 only-fresh=7 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0
    sv-tests: BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)

The 7 fresh rows are this pass's cases, all EQUAL.  As predicted.  The
downstream stage was not run (the master's landing gate runs it).

Content scan against the control sweep of the base (base816): 71770 pairs
differ in bytes (the worktree path); 71761 STRICT_EQUAL, 7 ONLY_SWEEP (the
fresh cases), 2 RAW_STRICT_EQUAL (probe r11u123canon arms/t07_nested_struct_dag16
and sv-tests generated/tnoc, the noise of every scan).  "content moved: 7"
is exactly the fresh cases: no row outside them moved, no suite row, no
uhdm2rtlil row.

Object keys (idlist23, kind, name, line:col, parent kind and name) of the
grid A cells, both views: 0 objects that neither golden nor the base has.

No independent verifier has run on this pass yet.

