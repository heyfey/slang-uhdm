# Pass 821 (verifier): a use of freed memory left by § typedParamRetLitSize646

Base: d1744b020b (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes 817, 818 and 819 landed after the implementer's base 5066fd0323).  The
implementer's patch was moved onto it by the master (`git apply -3`).
Direction in every diff: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Verdict: ACCEPT (no change to the implementer's code)

§ litRefLeavesShareDrain821 (`R11U821_LITREFDRAIN_OFF`) is at the owner of
the fault.  The erase of § typedParamRetLitSize646 (stampEvalFuncLocals497,
src/TaskFuncEmit.cpp) frees the elaborated param_assign Rhs reference that
§ shareDefParamTs had parked in `pendingShareDefParamTs`.  With the fix, the
entries that name that reference leave the list with it.  I reproduced the
fix on this base.  Three corrections to the implementer's account:

1. **The release-binary death depends on the layout, also on this base.**
   a05 (two instances) exits 0 on the base's release binary here: in both
   views, with and without `--single-unit`, and under six output paths.
   The death depends on the source path and the output path, which are
   strings in the database:
   - the scratch copy of `H/h08_pkg_import_two` dies (rc 139) in every run;
   - the same source at its gate path does not.
   Measure 1 is the deterministic measure: the sanitizer reports a
   use-after-free on the base in every run of every cell where the law fires
   on a `module` definition.
2. **The base holds freed pointers that the sanitizer does not report.**
   In these cells the definition is not a `module_inst`, so the drain skips
   the stale entry before it dereferences it: no report, but the list still
   names freed memory.
   - an interface: a07, h07;
   - the master's held-out y02, twice.

   A scratch check counts them (STALEPARK, below). The fix removes those
   entries too.
3. **"Driven" in the implementer's table of the 13 sites means the law's
   trace fired, not that the erase ran.**
   - Exact per-line erase probes find that the `ref_typespec` erase itself
     never runs at sites 1, 2, 5, 6, 7, 8, 9, 10 and 13. This holds in
     every run of this verifier: grid, erase-law cells, both suites in both
     modes, sv-tests, the new cells of passes 817 to 819, and a 12% sample
     of the rest.
   - Each of those sites has a sibling erase, of the constant or the
     operation, that does run.
   - See "The 13 erase sites".

## Builds

All sanitizer binaries are built from THIS tree's sources (`-O1 -g
-fsanitize=address -fsanitize-recover=address`, linked to the tree's
uninstrumented slang and UHDM). They were built one compiler at a time
under the build lock. After the master's message the lock was taken per
source file (scratch `asan/persrc.sh`).

- `base.chk`: HEAD's sources (TaskFuncEmit.cpp from `git show HEAD:`);
- `pass.chk`: the same with the patch's TaskFuncEmit.cpp.

Both binaries carry the following scratch instrumentation. None of it is
in the patch.

- **Live-set check** (STALECHK): pass 816's verifier's check, in
  uhdm_main.cpp.
- **Erase-site probe** (ERASESITE): in scratch copies of ParamEmit.cpp,
  UhdmExporter.cpp, ExprEmit.cpp and TypeEmit.cpp, which the pass does not
  change. Every `s.Erase(` reports its source line once per run.
- **Parked-pointer check** (STALEPARK): in the same scratch copies, three
  parked lists are checked for freed (poisoned) entries before they are
  read, with `__asan_address_is_poisoned`:
  - `pendingShareDefParamTs`, at the head of drainShareDefParamTs;
  - `phFoldTs750v()`, at the head of phantomFoldTs750v;
  - `caCallTs651()`, before § caCallTsEraseOwned651v.
- **Law traces**: the 646 and 821 traces, on stderr.

On every run of both binaries the erase sites each run drives are the same
(per-run lists compared: 0 differences in the grid, the erase-law cells,
both suites and sv-tests).

The two measures:

- **Measure 1**: `ASAN_OPTIONS=detect_leaks=0:halt_on_error=0:hard_rss_limit_mb=6000`,
  a 600 s timeout.
- **Measure 2**: measure 1 plus `max_free_fill_size=1000000:free_fill_byte=255`.
  The database is compared byte for byte with the release binary's
  (rebased.bin) on the same arguments.

The release binaries:

- base = pristine.bin (d1744b020b);
- pass = rebased.bin (the tree's build, md5 fb286a4dc95f4ce3ec1505fea047e865).

## Item 1: the merge, both views, with and without `--single-unit`

The 7 own cases, the implementer's grids A (10) and S (7), my grids H (15),
I (4) and D (7, the deaths), and the master's y01 and y02. Each runs on the
release binaries base, pass, pass with `R11U821_LITREFDRAIN_OFF=1` and pass
with `R11U821_OFF=1`.

- **Byte identity**: 104 of 104 runs (cases, A, S, Y) are byte-identical in
  all four settings, a05 included (it does not die here).
- **Grid H**: 56 of 60 runs are identical.
  - The other 4 are h08 (the scratch path): the base dies with 139 in both
    views and both unit modes, and so do both switch settings. The pass
    writes golden's database there (STRICT_EQUAL in both views; parse view
    gn=0).
  - Grid I's i03 and i04 die the same way in some runs and not in others
    (the layout).
- **Verdicts against golden** (prun, `--single-unit`, both views): the same
  on both binaries wherever both write a database. Every A cell and every
  case is STRICT_EQUAL except a06; a06, s617, s647, y01 and y02 are
  CMP_FAIL on both binaries, with the same bytes.
- **Measure 1** (grid, 244 runs a binary):

  | binary | runs with a use-after-free | runs with STALEPARK | other reports |
  |---|---|---|---|
  | base | 104 | 120 | 8 (the 4 deaths, both unit modes) |
  | pass | 0 | 0 | the same 8 |

  - Base, use-after-free runs: every cell where the law fires on a module:
    a01 a04 a05 a08 a09, h01 h05 h08 h10 h12 h14, i01 i03 i04 and the 7 own
    cases. Read at drainShareDefParamTs (ParamEmit.cpp:65898), freed at
    exportDesign:27739 (stampEvalFuncLocals497).
  - Base, STALEPARK runs: the same cells, plus 16 runs without a report
    (a07, h07, y02).
- **Measure 1 over the erase-law cells** (15148 cell-views, the
  implementer's list):
  - base: 10 use-after-free runs and 10 STALEPARK runs (r11u646 RL rl03
    rl07 rl09 rl21 and v11u646 R pt_logic_15_0, both views);
  - pass: 0 and 0;
  - 0 stale objects on both.

## Item 2: the fix and the containers

**The fix.** In stampEvalFuncLocals497 the only erase that can free a parked
`pendingShareDefParamTs` reference is the 646 erase, and the fix covers it.
I checked the other erases of the function.

- `r514`, at 19127: it is § constFuncFoldReturnTs514's fresh reference
  (ParamEmit:52245), made only when the constant had no typespec. So it is
  never an `rhsRt` or a `noDefOvTsRef` reference, the only references
  `shareDefParamTs` parks (ParamEmit 63036, 63224). The 163 site (39142)
  parks a BIN override fold, which is not in funcFold514.
- `r0` and `a0`, at 19197 and 19198: a cont_assign copy's reference and its
  typespec, never parked.
- 19742 (664v): runs from uhdm_main and erases unreached io_decl references
  and minted typespecs.

The function has no early return between the push and the erase that skips
the removal, and the removal compares pointers only. STALEPARK at the head
of the drain checks every entry, not only the ones the drain dereferences.
It reads 0 on pass.chk in every run of this verifier: about 51,000 runs,
listed under item 3.

**The table of containers that park a pointer across an Erase.** It comes
from reading every Erase site of the exporter against every list or map read
after it; the three pointer-holding lists flagged open or nearest were
checked at run time.

| container | parks | read at | an Erase that runs before the read | can it hold an erased object? | run |
|---|---|---|---|---|---|
| `pendingShareDefParamTs` | elaborated Rhs `ref_typespec*` | ParamEmit 65849 | TaskFuncEmit 19341 (646), 19127, 19197/8; UX 27839; ModuleEmit 1026xx | yes at 19341 (this pass's fault, fixed); no at the others: see above | STALEPARK: base 130 runs, pass 0 |
| `phFoldTs750v()` | `pc`, `pkgRef`, `pkgTs`, `prevPar` | ParamEmit 10589 (uhdm_main 3484) | ParamEmit 19969 (§ impLeftoverGc649v, unreached objects in a 649 window) | by reading only if a 750 self-read phantom's reference falls in a 649 window: not decided by reading | STALEPARK 0 in every run of both binaries; site 19969 runs in 387 cell-views and Earlgrey_0_1 |
| `caCallTs651()` | `rt`, `made` | UX 27762 | TaskFuncEmit 19197/19198 (just before) | no: the 514 shape takes the clone drain's `implicitMP` branch, which `continue`s before the 651 push (ModuleEmit 60487-60562) | STALEPARK 0 everywhere |
| `castFoldTsFix9` | import-copy cast fold refs | UX 28255 | 19341, 27839, 1026xx | no: 519 needs an actual, this ref has none until the read | corpus 0 use-after-free |
| `dimBoundEncFix74`, `enumBaseTdClone114`, `pkgScopedElem635()` | bound constants, enum base clones, typedef Elem refs | UX 28292, 28380, 28250 | 27839, 1025xx-1026xx | no: other object kinds than those erased | corpus 0 |
| `pendingEnumRefs`, `funcRetRefs`, `funcRetSelRefs171` | ref_objs | UX 26703, TaskFuncEmit 13042-13633 | StmtEmit 12238, 12312, 12536 | no: the push branch and the erase branch exclude each other | corpus 0 |
| `memberBoundCopy655()` | kept bound constants | TypeEmit 14014-14183 | 14026-14271 | no: only the fresh `c` is erased | corpus 0 |
| `pendingIoTs`, `pendingCallArgTs` | new stamp refs | deferred | ExprEmit 60963 | no: the erased `old639` is never pushed | corpus 0 |
| `foldLocalTd718()`, `stampFollowRec691()`, `relayCopies691()`, `relayAnonStruct709()`, `tdElemRefNames525()`, `genVecTdOwner700()`, `tpRelayRefs577()`, `modTdDecls650()`, `phHdrRec782()` | various | uhdm_main 3389-3491 | uhdm_main sweeps, UX 47716-47867 | no: the sweeps erase unreached objects of other kinds or owners; the parked objects are reached | corpus 0, STALECHK 0 |
| `unszRefs722()` | ref_objs | uhdm_main 3473 | 78593, 1035xx-1036xx | only with `R11V722_UNSZSITE_OFF` set: by default it is cleared unread (ModuleEmit 103423), as its comment says | not driven |
| the 637, 647, 645v, 665v, 619, 650v sweep lists | records of their sweeps | inside the sweeps | earlier sweeps | each checks membership in the serializer's live set before it dereferences | corpus 0 |

One residue of the reading is not a defect seen in any run. A live-set
membership guard passes for a freed address that a newer allocation reused.
The worst case is hpOpIdxOrphans647's `bit_select` cast, which cannot be
judged by reading.

## Item 3: what was not measured

**Table of runs (measure 1).** "reports" are sanitizer reports; "stale" are
the live-set check's objects (STALECHK); "park" are freed parked entries
(STALEPARK). Runs: d = parse view, e = elaborated view (the suites' views
are the row's own flags).

| corpus | mode, view | runs | reports, base | reports, pass | stale | park, base / pass |
|---|---|---|---|---|---|---|
| grid (cases, A, S, H, I, D, Y; with and without `--single-unit`) | d / e | 122 / 122 | 112 (104 use-after-free, 8 the deaths) | 8 (the deaths) | 0 | 120 / 0 |
| erase-law cells (implementer's list) | d / e | 7574 / 7574 | 10 use-after-free | 0 | 0 | 10 / 0 |
| Surelog suite | default d | 630 | 3 stack overflows | 3 stack overflows | 0 | 0 / 0 |
| Surelog suite | testflags d / e | 624 (incl. e rows) | 3 stack overflows | 3 (YosysOldOr then the 600 s timeout) | 0 | 0 / 0 |
| uhdm2rtlil suite | default d | 1610 | 0 | 0 | 0 | 0 / 0 |
| uhdm2rtlil suite | testflags d | 1613 | 3 SEGV in slang (the recorded rows) | the same 3 | 0 | 0 / 0 |
| sv-tests, rows without UVM | d | 2166 | 4 stack overflows | 4 stack overflows | 0 | 0 / 0 |
| sv-tests, UVM rows (every 17th) | d | 11 (pass only) | - | 0 | 0 | - / 0 |
| tests/probe and tools/probe cells of passes 817-819 + 4 site drivers (grid T) | d / e | 616 / 616 | - | 0 | 0 | - / 0 |
| tests/probe, the first 3140 cells in order (parse view) | d | 3140 | - | 7 stack overflows (r10vrgg8/9, as the implementer's) | 0 | - / 0 |
| a 12% random sample of every other tests/probe and tools/probe cell-view | d / e | 12186 / 12304 | - | 3 (2 stack overflows, 1 the vf04 death) | 0 | - / 0 |

The Surelog suite's 1254 runs are 690 parse-view and 564 elaborated-view
row runs; testflags holds 624 of them. The Surelog suite's own excluded rows
are BlackBePipeInt, BlackParrotComplex, BlackParrotSkipParam and
Earlgrey_f49474bc, in both modes. sv-tests: the 7 rows without a run of
ours (SURELOG_CRASH, among them the black-parrot rows) are not in the list.
I ran 11 of the 173 UVM rows (every 17th; about 17 s each under the
sanitizer); the other 162 are left out, by name in scratch `list.svtests`
minus `list.svtuvm`.

**The testflags mode of both suites.** The implementer's lists already held
both modes (list.surelog: 630 default and 624 testflags; list.uhdm2rtlil:
1610 and 1610), so the master's reading "one mode only" is not right for
the lists. They did not hold the three uhdm2rtlil testflags rows that crash.
Those three run here:

- `rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top` and
  `rp32_soc_vfriendly`, testflags, die with SEGV on address 0 in
  `slang::ast::InstanceSymbol::resolvePortConnections` (from
  `InterfacePortSymbol::getConnection`, lookupDownward), reached from the
  exporter's `exportDesign` definition visitor `Bad404`.
- This is a null dereference inside slang during our walk, not freed memory.
  It is pass 824's.
- base.chk spun after the report on `rp32_r5p_mouse_soc_top`. I stopped the
  process by its PID after 7 minutes (rc 143).

**The sv-tests stage.** 0 use-after-free, 0 stale, 0 park on both binaries.
The 4 basejump stack overflows (bsg_8b10b_decode_comb,
bsg_array_concentrate_static, bsg_concentrate_static,
bsg_unconcentrate_static) are the sanitizer's larger frames: see the next
paragraph.

**The larger stack.** The 42 implementer stack-overflow runs and the 4 new
sv-tests rows ran under `ulimit -s 4000000`:

- measure 1, pass.chk and base.chk: 46 runs each. Every one exits 0 with 0
  reports, 0 stale and 0 park, except the 4 deaths.
- measure 2, pass.chk against the release binary: 42 SAME bytes, among them
  Earlgrey_0_1 (both modes), Compl1001, YosysOldOr (both modes) and the 4
  basejump rows; the 4 deaths are the rest.

**Measure 2 (freed memory filled), pass.chk:**

- grid: 244 runs, 236 the release's bytes, 8 the deaths (the release dies
  too);
- erase-law cells: 15148 runs, 15136 the release's bytes, 12 rc 3 or 4 with
  the release's status.

**The two order cells** (v11u730 A/a03 e, r11u698 RH/h02_two_mid_ac d):
under measure 2 both binaries write other bytes than the release (base.chk
and pass.chk alike), with 0 reports, 0 stale and 0 park.  The filled run's
database is byte-identical to the same sanitizer binary's run WITHOUT the
fill, so no freed byte is read.  Against the release: a03, 96 dump lines
in another order, the sorted dump lines identical, STRICT_EQUAL (1949
objects); h02, the dumps identical line for line (only the serialized
object order differs), STRICT_EQUAL (384 objects).  Layout order, as the
implementer said, now shown.

**The 13 erase sites.** Exact per-line erase probes over every run above
(pass.chk; base.chk the same on every run). Site lines are this base's.

| # | site | the erase | runs that execute it | the sibling erase |
|---|---|---|---|---|
| 1 | ParamEmit 19526 (637 orphan sweep) | the orphan constant's `rt` | 0 | 19528 (the constant): 17 |
| 2 | ParamEmit 19752 (647 orphan sweep) | `rt` | 0 (needs `fx647v` false, i.e. `R11V647_SWEEP_OFF`/`R11V647_OFF`: no source drives it with default switches) | 19753: 90 |
| 3 | ParamEmit 62016 (487) | `pc.rt` | 202 cell-views + suite rows | - |
| 4 | TaskFuncEmit 19341 (646) | `rt` | the 646 trace: 5 corpus cells, my grids | - (this pass) |
| 5 | TypeEmit 14026 (655v port sel) | `ort655` | 0 | 14028: 6 |
| 6 | TypeEmit 14195 (655v share) | `ort655` | 0 | 14197: 112 |
| 7 | TypeEmit 14226 (655 copy, shared) | `ort655` | 0 | 14228: 60 |
| 8 | TypeEmit 14271 (655 copy) | `ort655` | 0 | - |
| 9, 10 | TypeEmit 32270, 32279 (eraseExprTree617) | a bound constant's or operation's own `rt` | 0 | 32289 (the node): 362 |
| 11 | UhdmExporter 47716 (781) | `ph` | 38 | - |
| 12 | ExprEmit 78538 (622v first loop) | `rt` | 10 | - |
| 13 | ExprEmit 78612, 78624 (622v second mint loop) | `rt`, `its` | 0 with default switches (with `R11V622_UNREACHDROP_OFF=1`: t13_hp_child, r11u622 GC g01, clean) | 78593: 288 |

- **Sites 5 to 10**: the `rt` erase runs only when the constant (or
  operation) carries a typespec whose parent is that node. The range-bound
  constants these laws replace carry none in any run. The node itself is
  erased (the sibling column), with 0 stale objects and 0 reports.
- **Site 2 with default switches**: the 647 orphans leave by the closure at
  19753; 19752 is dead code unless a switch is set.
- **Site 13**: the second loop takes a minted constant of
  connIpsMinted622() that the first loop did not take. Its unreached holder
  is none of operation, bit_select, indexed or plain part_select (for
  example a `var_select`), or it has no holder. The minted constants exist
  only on the left side of a loop-generate assign, so the candidates are the
  `--elabuhdm` leftovers. My four driver cells (grid T: t2_hp647, the
  shape of 647 HP h02; t13_varsel `q[b][K]`; t13_varsel2 `q[b][b*BW +: BW]`;
  t13_hp_child, two children) drive site 12 (t13_hp_child, elaborated view) but not site 13, with default
switches.  With `R11V622_UNREACHDROP_OFF=1` (the first loop off) site 13 runs
(78612 and 78624) on t13_hp_child and on r11u622 GC g01, elaborated view:
0 reports, 0 stale, 0 park.  So with default switches no measured source
drives it: the first loop takes every minted constant the measured runs
leave unreached.  Site 2 with `R11V647_SWEEP_OFF=1` on the four r11u647 HP
cells (elaborated view): still not driven (19753 only), 0 reports.

## Item 4: the four release-binary deaths (not fixed here)

All four were confirmed on pristine.bin and rebased.bin: rc 139 in the
elaborated view, rc 0 in the parse view, the same on both. They are reduced
to the minimal sources in scratch grid D, and I checked whether a suite row
or gate case has the shape. Golden's object is the one at the place we leave
null, from golden's parse-view dump.

| cell | minimal source | legal | Surelog | golden's object at the place | ours | a suite row or gate case with the shape |
|---|---|---|---|---|---|---|
| r11u254 F/f04_class | `class c; int k; function int run(); int n = 0; for (this.k = 0; this.k < 2; this.k++) n++; return n; endfunction endclass` in a module, `c h = new; o = h.run();` | yes | accepts with `ERR:UH0705 Unsupported data type` on `this.k` | for-init assignment Lhs: an `int_var` (name `work@top::c::run`, 4:41-4:47) with a ref_typespec | no Lhs; UHDM's ElaboratorListener::enterFor_stmt dereferences it | none in either suite or sv-tests (grep of a dotted for-init target); the plain member `for (k = 0; ...)` is STRICT_EQUAL (d1b_member) |
| v11u254 F/vf02_iface | `interface ifc; int cnt; endinterface` / `module top(ifc ip, output int o); initial begin o = 0; for (ip.cnt = 0; ip.cnt < 3; ip.cnt++) o++; end endmodule` + a wrapper instantiating both | yes | accepts, no error | Lhs `ref_var` `ip` (full name `work@top.ip`, span of the first name only, 3:29-3:31) | no Lhs | none |
| v11u254 F/vf04_hier | `module sub; int x; endmodule` / `module top(output int o); sub u(); initial begin o = 0; for (u.x = 0; u.x < 2; u.x++) o++; end endmodule` | yes | accepts, no error | Lhs `ref_var` `u` (`work@top.u`, 4:29-4:30) | no Lhs | none; the generate-variable form `y[g]` of the original cell is STRICT_EQUAL (d3b_genvar) |
| v11u604 residue B/b_size_type | `localparam p = $size(logic [5:0]);` in a module, `assign o = p;` | yes | accepts with two `ERR:UH0700 Unsupported expression` | the `$size` sys_func_call has two arguments, both `unsupported_expr` (2:24-2:29 the type, 2:31-2:34 the range) | the call with no argument; UHDM's ExprEval::reduceExpr dereferences it | `$size` of a vector TYPE: tools/probe v11u548 KV k04/k24, r11u548 BK b10/b11, v11u602 vt48 (they do not die); `$size(v)` of a variable is not a death (d4b) |

Golden writes an object at every place we leave null. In f04 and
b_size_type it writes it with Surelog's own error. A fix writes an object
there and so changes the parse-view bytes the base writes. It needs a pass
of its own, which this pass is not.

**Does the release binary die on any source of the gate?** The gate's csvs
answer it for every stage.  SLANG_CRASH lines in my gate: probe.csv 0,
surelog.csv 0, uhdm2rtlil.csv 3 (the three recorded testflags rows
rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top, rp32_soc_vfriendly: signal 11,
slang's null dereference above), svtests.csv 0.  No other source of the gate
kills the release binary.  (The four deaths are tools/probe residue cells in
the elaborated view, which the gate does not run.)

## Item 5: the master's y01 and y02

| cell | 646 erase fires | parked entries freed (base) | measure 1 base / pass | measure 2 pass | release bytes, 4 settings | golden |
|---|---|---|---|---|---|---|
| y01 | no (0 in both views: its calls take an argument or are typed `int`/`bit`) | 0 | 0 reports / 0 reports, 0 stale | the release's bytes (4 runs) | identical (2 views x 2 unit modes x 4 settings) | CMP_FAIL on both, the same bytes |
| y02 | yes, twice a view: `ifc`'s `localparam logic [7:0] P = f()` in its two instances (leaf's calls take an argument) | 2 a run, NO sanitizer report (an interface definition: the drain skips the entry before reading it) | 0 reports / 0 reports, 0 stale; STALEPARK 2 / 0 | the release's bytes (4 runs) | identical | CMP_FAIL on both, the same bytes |

Both cells: 0 reports and 0 stale objects on both binaries, and the base's
bytes, as the master expected. y02 shows what the reports do not show: the
base parks freed pointers there, and the pass removes them.

## Cases of this verifier

`tests/probe/v11u821repro/cases/H` (LAW `litRefLeavesShareDrain821`), all
STRICT_EQUAL against golden in the parse view (the gate's view) and in the
elaborated view, with the base's bytes wherever the base writes a database.
The first eight differ from the implementer's grid in one property each.

- h01_genfor3: the module in a generate-for, 3 instances; the law fires
  3 times.
- h05_two_lp: two such localparams in one module.
- h06_assign_two_inst: `assign o = P` with two instances; the 646
  shared-assignment abstention, so no erase and no firing.
- h07_iface_two: an interface in two instances. A freed entry the drain
  skips without a report.
- h08_pkg_import_two: a wildcard-imported package function, two instances.
  The base's release binary dies at the scratch path.
- h10_three_level: two mid instances over one leaf.
- h12_typedef: `typedef logic [7:0] byte_t; localparam byte_t P = f();`.
- h14_param_body: a body `parameter`, overridden in one of two instances.
- h16_two_pkgq_call: `pk::f()` with two instances. The release binary dies
  in some layouts.

## Prediction (written before the gate)

The pass changes no byte of a database the base writes.  Probe stage: 16
fresh rows, all EQUAL: the implementer's 7 (r11u821repro A a01 a02 a03 a04
a05 a08 a09) and my 9 (v11u821repro H h01 h05 h06 h07 h08 h10 h12 h14
h16); no conversion, no change, no regression.  Surelog, uhdm2rtlil,
sv-tests: no mover.  SLANG_CRASH lines: exactly the three recorded
uhdm2rtlil testflags rows (rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top,
rp32_soc_vfriendly).  Content scan against control/base819: the 16 fresh
cases and the known noise rows (probe t07, sv-tests tnoc) only.

## Gate (verified.bin = rebased.bin, md5 fb286a4dc95f4ce3ec1505fea047e865; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe      regressions=0 conversions=0 changes=0 only-fresh=16 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0
    sv-tests: BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)

The 16 ONLY-FRESH rows are exactly the predicted cases, all EQUAL.  No
CONVERSION, CHANGE, IMPROVED or REGRESSION line.  Earlgrey_f49474bc read
CMP_NOTEQUAL in both modes, as in the baseline (no signal 9).  The sv-tests
TIMEOUT row is generated/uvm-examples/uvm_tb_build_ss_tb, TIMEOUT in the
baseline and in control/base819 too.  As predicted.  The downstream stage
was not run (the master's landing gate runs it).

## Content scan (scripts/content_scan.sh, gate against control/base819)

    pairs with different bytes: 72223
         16 ONLY_SWEEP
          2 RAW_STRICT_EQUAL
      72205 STRICT_EQUAL
    content moved: 16

- ONLY_SWEEP, 16: exactly the 16 fresh cases (r11u821repro A a01 a02 a03 a04
  a05 a08 a09; v11u821repro H h01 h05 h06 h07 h08 h10 h12 h14 h16).
- RAW_STRICT_EQUAL, 2: probe r11u123canon arms/t07_nested_struct_dag16 (the
  canonical walk overflows at 4,000,000 objects, also under the
  brief's strictcmp.bin) and sv-tests generated/tnoc: the
  noise rows of every scan, not this pass's.
- No other row is listed: no open row, no suite row, no uhdm2rtlil row moved.
  No byte of any database the base writes moved (the 72205 STRICT_EQUAL pairs
  differ in bytes only by the checkout path and ids).

## Residues and Surelog

- The four deaths, above: they are owed to a pass of their own.
- The three rp32 testflags rows: pass 824.
- Surelog bugs: none confirmed. The two error lines above (UH0705, UH0700)
  are Surelog's own "unsupported" diagnostics on legal sources. I filed no
  record.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 820 and 823 landed
(the merged source holds exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 16 gate cases, each in four views (parse and elaborated,
  with and without `--single-unit`): 14 keep the base's bytes and read
  STRICT_EQUAL before and after. On the other two the base binary dies
  and writes no database in every view (H `h08_pkg_import_two` and H
  `h16_two_pkgq_call`: the death depends on the layout of memory, and
  from these paths it shows);
  the landing binary exits 0 on both and they read STRICT_EQUAL.
- 182 held-out cells of earlier landings and of this one, parse and
  elaborated view: every one keeps the base's bytes, `landing/z01` (typed
  localparams initialized by functions with locals in a package and a
  module, in instances) and `landing/z02` (the same in an interface and a
  leaf module) included. Two older held-out cells have no golden in the
  elaborated view (Surelog v2.3 dies of a segmentation fault on them).
- By object keys: no cell-view holds a key above golden's count and the
  base's, and none loses a key golden holds.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=16 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 16 fresh cases are the pass's own (7 of the implementer, 9 of the
verifier) and read EQUAL. The three rows of uhdm2rtlil recorded as
SLANG_CRASH read so, unchanged.

The content scan against the sweep of the head before the pass: the 16
fresh cases and nothing else. No database the base writes changed a
byte.
