# Pass 816, verifier (v11u816repro): ACCEPT-WITH-FIX

Base: fc807a3129 (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil
v0.71.5; passes 811 and 813 are in this base and were not in the
implementer's).  The implementer's patch was moved onto it with
`git apply -3`.  Direction in every diff: LHS, `<`, golden = Surelog;
RHS, `>` = ours.  Views: parse (`d`) and `--elabuhdm` (`e`); every run
`--nobuiltin`, with and without `--single-unit` where the table says so.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § flattenKeyTsOwnedByRef816 (implementer) | `R11U816_KEYTSREF_OFF` | ACCEPT: no stale parent is left at this erase; no reached object changes |
| § siteRefNameBeforeErase816v (verifier's fix) | `R11V816_RONAME_OFF` | new: the same function read the default site's `ref_obj` three times after `s.Erase(ro)`, on every cell the clone of defaultParamPatternClone624 runs on |

`R11U816_KEYTSREF_OFF` (or `R11U816_OFF`) gives back the base's erase
and its crash.  It is the only way back to the earlier bytes: there is
no other switch for the crash cells.  `R11V816_RONAME_OFF` gives back
the base's reads after the erase.  The bytes are the same either way.

## What shows that no freed object is read

An exit status is not a measure here.  Reading freed memory is
undefined.  The release binaries die or survive depending on what the
allocator did with the block:

- c07 (elaborated view) survives on the base.
- c05 (elaborated view) survives on the implementer's binary.
- With only a trace variable set (`R11U816_TRACE`), the implementer's
  binary dies of signal 11 on c05 three times out of three.  Its frame
  is `ref_obj::VpiName` in defaultParamPatternClone624, which is the
  verifier's fix below.
- Pass 811's g15 cell (`import p::D;`) exits 0 on the base in the parse
  view and 139 in the elaborated view.

### Measure 1: an address-sanitizer build with a live-set check

Two binaries built in scratch: base.asan and pass.asan.

- Build flags: `-O1 -g -fsanitize=address -fsanitize-recover=address`,
  for the seven exporter sources and the command line.  They are linked
  against the tree's uninstrumented slang and UHDM libraries.  The base
  and the pass differ only in src/ModuleEmit.cpp.
- The command line carries a scratch-only check, called after
  exportDesign and again before Save.  It asserts that every live
  object's parent, every live ref_typespec's actual and every live
  ref_obj's actual is in the Serializer's live set.  It compares
  pointers only.
- Options: `ASAN_OPTIONS=detect_leaks=0:halt_on_error=0`.

Results:

- Base, on the crash cells and the attack grid (47 cells, 2 views):
  - 49 heap-use-after-free reports.  All 49 were freed by
    `FactoryT<ref_typespec>::Erase`, called from
    defaultParamPatternClone624.
  - 48 of them are read at `typedefParentModel134` (UhdmExporter.cpp:1612
    and :2410).
  - 1 is read at `elabCloneFullNameUnstored137` (uhdm_main.cpp:274), on
    g15 in the elaborated view.
  - One run reports no use-after-free but 2 stale parents at save: g15,
    parse view, exit 0.  The defect is there, and no reader met it.
- Pass, on the same cells: 0 reports and 0 stale objects in 94 runs.
- Pass, on 1385 more cells (the `default:` corpus below, both views):
  0 reports, 0 stale objects.

### Measure 2: the same builds, with freed memory filled

`max_free_fill_size=1000000:free_fill_byte=255`.  A read of a freed
object then sees garbage in any code, also inside UHDM's library, which
Measure 1 does not instrument.

- Base: every cell the clone of 624 runs on dies or hangs (61 runs of
  the 101 above).
  - 49 are symbolized at ModuleEmit.cpp:102157: the `"clone"` trace that
    reads `ro->VpiName()` after `s.Erase(ro)`.  The read happens in
    `ref_obj::VpiName` / `SymbolFactory::GetSymbol`.
  - 7 show the same fault address, but their stacks are unsymbolized
    (nested fault).
  - 5 loop on garbage (killed after 60 s).
  - This includes gate cases EQUAL on the release base:
    tests/probe/r11u816repro/cases/C/c06_own_localparam and
    c15_own_parameter_named.
- Pass with the verifier's fix (pass2.asan): 101 of 101 runs exit 0,
  with 0 reports, 0 stale objects, and the release bytes.
- Pass with the verifier's fix, on 2635 `default:` cells plus 600
  random gate cells, both views: see "Free-fill corpus run" below.

## The other erase sites (item 3)

The exporter has 77 Erase call sites (`s.Erase`, `serializer.Erase`,
`z.Erase`) in about 45 laws.

- Read of a local pointer after its own erase: 1 site, this one
  (`ro`, ModuleEmit.cpp).  Fixed: § siteRefNameBeforeErase816v.
- A ref_typespec erased with no test for an actual parented at it (the
  shape of this pass): 13 sites.
  - ParamEmit.cpp 19526, 19752, 61706
  - TaskFuncEmit.cpp 19315
  - TypeEmit.cpp 14018, 14187, 14218, 14263, 32225, 32234
  - UhdmExporter.cpp 47722 (it tests the actual's parent against the
    holder, not against the reference)
  - ExprEmit.cpp 78453, 78527 (a shared actual is kept with its freed
    parent)

  An actual is parented at its reference only in a deep clone, such as
  an import copy.  The live-set check reads 0 stale objects on every run
  of the fixed binary (above and below), so none of the 13 leaves a
  stale object on a measured cell.  They stay unmeasured on cells I did
  not run; I changed none of them.
- The sweeps with a reach proof (641v, 645v, 648v, 649v, 657v, 662,
  664v, 665v, 729, 622v) test that no kept object names a dropped one
  before they erase.

## The erased object against golden (item 4)

The law erases a key's string_typespec.  Golden and ours (`--parent 1`,
idlist23 keys) on every cell the law fires on:

- Equal string_typespec keys in 38 of the 50 firing cell-views.
- The other 12 are y01, y02, c04, g10, g12 and g16 (both views).  Their
  differences are the 694 parent (g10: the key of `q`'s import copy is
  parented at the tagged_pattern in ours, at the reference in golden),
  the `$unit` copy (below), g12's type key, and the cells' other
  residues.
- In d view, the base with `R11U134_TDPARENT_OFF=1` survives and is
  byte-identical to the pass on every firing cell except y02.  So the
  pass removes nothing reached.
- c04 and g16 (`import p::*;` at `$unit`): golden holds two
  string_typespecs `a` and `t` parented at a ref_typespec that ours
  lacks.  Golden keeps an unflattened tagged copy of `D`; the base's
  flatten (law 624) erases it in ours.  The base lacks them in the same
  way (byte-identical in d view), so this is law 624's residue, not this
  law's.
- With `--nogc` the base dies on every firing cell, even with
  `R11U134_TDPARENT_OFF`, because the save reads the stale parent.  The
  pass writes them all.

Objects, names, parents or fields that the pass writes or removes where
golden holds otherwise: 0.  The pass's bytes are the base's wherever the
base writes a database.

## Residue (item 5): the crashing cells, now uhdm-cmp equal

40 firing cell-views read STRICT_NOTEQUAL.  The first field that differs:

| cells | first differing object | golden | ours |
|---|---|---|---|
| 32 (c01 c02 c03 c07 c09 c10 c11 c14 m1 m5 vt04 g10 g15 g18 g20 g21, both views) | ref_typespec on the top instance's `D` param_assign Rhs operation | parent the operation, full name `work@top` | no parent, no full name |
| 2 (g22, two parameters) | the same reference on `D` and on `F` | as above | as above |
| 4 (c04, g16; `$unit` import) | the same, plus two tagged_pattern refs | `work@top`; no name on the refs | none; `p` on the refs |
| 2 (c05 `assign`, both views) | the same, then at 8:25 | a tagged_pattern | the site's ref_obj `D` (the walk diverges; 262 against 246 objects) |

Decoded so far:

- Ours holds golden's reference too: a ref_typespec `work@top` parented
  at the 3:23 operation, reached (keys equal golden's at `^operation`).
  The operation's `vpiTypespec` points at a second, unparented
  ref_typespec instead.  c01 parse view has one ref_typespec more than
  golden, and it is the `^-` one.
- The flatten's own minted reference (ModuleEmit.cpp, `dop->Typespec(rt)`)
  is never parented.  A gdb watch on its parent field in c06 saw no
  write; in c06 that reference is unreached and collected.
- The writer of the one the operation reaches in c01 is a later step,
  as the implementer found.
- Minimal pair (the implementer's): tests/probe/r11u816repro/cases/R/r01
  against tools/probe/r11u816repro/cases/C/c01.

Not written as a law: it is not at this site and not decoded to its
writer.  It is the next pass's brief.  g11 (index key beside
`default:`), g12 (type key) and g13 (struct member keys) read NOT_EQUAL.
In d view the base under `R11U134_TDPARENT_OFF` writes the same bytes,
so those are older causes.

## Item 1: merge, own cases, crash sources

Cells: 4 crash816 sources, the master's y01 and y02, the 16 cells of
r11u816repro, and v11u523repro VT/vt04.  Each runs in 2 views, with and
without `--single-unit`.

| binary | rc=0 | rc=139 |
|---|---|---|
| base | 36 | 56 |
| rebased (implementer) | 92 | 0 |
| rebased `R11U816_OFF=1` | 36 | 56 |
| rebased `R11U816_KEYTSREF_OFF=1` | 36 | 56 |

- Every rc=0 run of the switched binary has the base's md5.
- The implementer's 6 gate cases read STRICT_EQUAL in both views.
- c01 c02 c03 c04 c05 c07 c09 c10 c11 c14, m1, m5 and vt04 read
  STRICT_NOTEQUAL fullname.
- `--single-unit` changes no byte on the pass.

## Item 2: switch identity (verified binary, 51 cells, 2 views, with and without `--single-unit`, 204 runs)

- Verified against the implementer's binary: 204 of 204 identical.
- Verified with `R11V816_RONAME_OFF` against the implementer's binary:
  204 of 204 identical.
- Verified with `R11U816_OFF R11V816_OFF`, and with
  `R11U816_KEYTSREF_OFF R11V816_RONAME_OFF`, against the base: 110
  identical, 94 where both die of 139.

## Item 3: attack grid (cases G, 24 cells, 2 views)

The axes:

- Owner of the key:
  - own parameter (g01, g19)
  - wildcard import (most cells)
  - named import (g15)
  - `$unit` (g16)
  - two packages (g10)
  - interface (g05)
  - program (g06)
  - generate-for (g07)
  - generate-if (g08)
  - child in two instances (g09)
  - child in a generate (g23)
  - class (g14)
  - overridden parameter (g24)
- Key forms:
  - index key (g11)
  - type key (g12)
  - member keys of an outer struct (g13)
  - nested struct (g17)
  - typed literal `4'sd2` (g18)
  - `default:` inside the value (g20)
- Sites:
  - variable initializer (g02)
  - function body (g03)
  - port actual (g04)
  - always_comb (g15)
  - always_ff (g16)
  - 2-D array (g21)
  - two parameters (g22)

Results:

- The base dies on g10 g11 g12 g13 g16 g18 g20 g21 g22 in both views,
  and on g15 in the elaborated view.  These crash shapes were not in the
  implementer's grid.
- The patched binary exits 0 on all 48 cell-views.
- Where the base writes, the patched binary has the base's md5.
- The law fires on exactly those 10 cells (2 or 4 keys each).
- STRICT_EQUAL in both views: g01, g07, g19.  These became gate cases.
  The law does not fire on them, and they are the boundary on the
  owner axis.
- Every firing cell is kept as a residue case under cases/G.

What all cells share: one package `p` with `st_t` and `D`, one top, a
packed struct.  The firing cells have no generate scope because 624
leaves a generated site (c08, g07).

## Item 6: neighbours, byte for byte

Every dut.sv under tests/probe and tools/probe that holds a `default`
key and a `'{` pattern, together with every case of passes 523, 624,
694, 721, 806 and 811 and their verifiers: 2633 cells, both views,
`--single-unit`.

- Base against the implementer's binary: 5226 identical runs; 18 runs
  where both slang-reject (rc 3).
- 20 runs where the base dies and the pass writes: c01 c02 c03 c04
  c05(d) c07(d) c09 c10 c11 c14 and vt04.
- 1 run where both die: c05 in the elaborated view, with the trace
  variable set.  The verifier's fix removes it.
- The cases of passes 523 to 811 alone: 1102 cells and 2204 runs, all
  identical except vt04.

## Item 7: the master's y01 and y02

Exit statuses (base / pass):

| cell | d | d `--single-unit` | e | e `--single-unit` |
|---|---|---|---|---|
| y01 | 139 / 0 | 139 / 0 | 0 / 0 | 0 / 0 |
| y02 | 139 / 0 | 139 / 0 | 139 / 0 | 139 / 0 |

Instrumented runs:

- Base: a use-after-free at typedefParentModel134 (y01 d, y02 d and e),
  or the free-fill fault in defaultParamPatternClone624.
- Pass: 0 reports, 0 stale objects.

Against golden, both views read NOT_EQUAL stage 1:

- y01: 35 / 31 keys above golden.
- y02: 58 / 52 keys above golden.

Attribution:

- y01: the pass is byte-identical to the base where the base writes (e
  view; d view under `R11U134_TDPARENT_OFF`).  None of its keys above
  golden is the pass's.
- y02: no base database exists in any setting.  The pass's change is the
  erase of the two unreached keys `d` and `p` of `Z`.  Its keys above
  golden are the struct_typespec spans of `pc::w_t` at a function
  argument, `default` at the variable initializer (624 abstains there,
  `abstain init F`), and the 694 parents.  They are older residues.

## Free-fill corpus run (fixed binary)

pass2.asan with freed memory filled, against the release verified
binary.  The cells: the 2635 `default:` cells of item 6, plus 600 gate
cases drawn at random from tests/probe.  Both views, `--single-unit`,
6470 runs:

- 6415 exit 0, with 0 reports, 0 stale objects and the release bytes.
- 18 are slang rejects on both binaries (rc 3).
- 35 exit 0, with 0 reports and 0 stale objects, but with other bytes
  than the release.  All of them are r11u730repro and v11u730repro
  cases.  The ASAN build without the free fill gives the same bytes, so
  the cause is the build's memory layout: the order of those cases'
  typespec copies follows it, as the master noted.  da1 read
  STRICT_EQUAL against the release, with equal sorted dump lines.
- 2 (tests/probe/r10vrgg9repro/cells/v_deep31, both views) stop with an
  ASAN stack overflow in the emitExpr recursion.  ASAN frames are
  larger; the release exits 0.  This is not a freed read.

Counts (heap-use-after-free reports / stale objects):

| | base | pass |
|---|---|---|
| plain ASAN | 49 / 1 latent | 0 / 0 in 2864 runs |
| free fill | 61 faulting runs | 0 / 0 in 6571 runs |

## Prediction of the gate (written before it runs)

- Probe: `regressions=0 conversions=0 changes=0`, with 10 fresh cases,
  all EQUAL: the implementer's 6 and v11u816repro G/g01, g07, g19, g26.
- Surelog, uhdm2rtlil, sv-tests: no mover.
- Content scan: the 10 fresh cases, plus the known noise (t07, tnoc,
  and possibly v11u730repro A a03, R pc7, X m01).

## Gate and content scan

The gate ran on the verified binary, frozen.  Stages: probe, surelog,
uhdm2rtlil, svtests.  Exit 0.

    probe      regressions=0 conversions=0 changes=0 only-fresh=10 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0
    sv-tests: BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)

The 10 fresh probe rows are the implementer's 6 cases and the
verifier's 4.  All are EQUAL, as predicted.  No other mover.

Content scan against control/base813, with the v2.3 strict comparator
(exit 1, because "content moved" is not 0):

- 71497 pairs differ in bytes.
- 71485 read STRICT_EQUAL.
- 10 are ONLY_SWEEP: the 10 fresh cases.
- 2 read RAW_STRICT_EQUAL: r11u123canon arms/t07_nested_struct_dag16
  and sv-tests generated/tnoc.  Both are the known noise of every scan.
- "content moved: 10" is exactly the fresh cases.  No row outside the
  pass's own cases moved.
- No suite row moved; no uhdm2rtlil row's bytes moved.
- None of the v11u730repro layout cases appeared.

## Paths of the evidence

The scratch files are not committed: the cell runners, the ASAN build
script, the live-set check in a scratch copy of uhdm_main.cpp, the
per-run tables and the ASAN logs of every failing run.  The README
holds their numbers.

## Surelog bugs

None found.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 814 and 815 landed
(the merged sources hold exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 30 single-file cells (the 10 gate cases of both
  directories and 20 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 10 gate cases
  STRICT_EQUAL in every view, with the base's bytes. On 19 residue cells
  (20 in the elaborated view) the base's binary writes no database, it
  dies, and the landing binary writes one: 16 (17) read STRICT_NOTEQUAL
  at the one field named above and 3 read not equal from older causes
  (G g11, g12, g13). The one residue cell the base survives in the parse
  view keeps its bytes.
- 170 held-out cells of earlier landings and of this one, parse and
  elaborated view: 168 keep the base's bytes. On `landing/z01` (default
  patterns of imported struct parameters in an always_ff and in an
  interface, with a named import beside a wildcard one) and `landing/z02`
  (default patterns with an index key in a child of two instances, and a
  variable initializer) the base's binary dies in both views and the
  landing binary exits 0. Both stay not equal at the older residues the
  verifier names (keys of the flatten of pass 624 above golden's count).
  Two older held-out cells have no golden in the elaborated view
  (Surelog v2.3 dies of a segmentation fault on them).
- By object keys: no cell where the base writes a database differs from
  it, so no object is lost or gained there.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=10 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 10 fresh probe cases read EQUAL. No row of any stage moves.

Content scan against the head's control sweep: content moved in 10
pairs, the 10 new cases. Eight sv-tests rows whose databases hold a path
of the sweep's own work directory differ in those bytes and read
STRICT_EQUAL (seven) and RAW_STRICT_EQUAL (tnoc): the two work
directories' names differ in length this time, so the scan's path mask
did not apply to them.
