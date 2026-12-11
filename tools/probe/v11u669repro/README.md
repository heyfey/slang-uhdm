# Verifier of pass 669 (v11u669repro): the save collects what no walk from the designs reaches

Base 66ff7d707 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4),
the implementer's patch (tools/probe/r11u669repro) applied.

## Verdict

saveCollectsUnreached669: **ACCEPT**. Nothing broke; no fix of mine.
At the user's request (through the master) the verified patch adds the
command-line flag `--nogc` (Surelog's `-nogc`: the collection off) and
`--gc` (accepted, the default, no effect). It is not a new law: it is
the same § saveCollectsUnreached669, the call reads
`lawOn(669, "R11U669_SAVEGC_OFF") && noGc != true`.
The harness does not map the flag (scripts/verify_golden.py drops
`-gc`/`-nogc` from a test's command line, and no corpus test passes
either); that moves no verdict, because no comparator reads an unreached
object, and under `-nogc` Surelog's unreached objects and ours differ in
number anyway (case gc/c01 elaborated: 190 against 144).

## 1. Nothing kept refers to an erased object: UHDM's generated code

Read in the generated sources this tree links
(build/third_party/Surelog/third_party/UHDM/generated: src/Serializer.cpp
GarbageCollect, src/UhdmListener.cpp, src/Serializer_save.cpp,
uhdm/BaseClass.h EraseIfNotIn; generator scripts/serializer.py).

- GarbageCollect walks `listenDesign` over every design, then erases from
  each factory every object not in the listener's visited set
  (`EraseIfNotIn` `delete`s it). It runs first in BuildMessage, before
  the id map and the write.
- The save writes a reference as `GetId(obj->X(), idMap)` (unknown
  pointer: kBadIndex), and for a single field or an `any` list it also
  reads `obj->X()->UhdmType()`: a reference to an erased object would be a
  read of freed memory.
- Field by field, by a script over the two generated files
  (scratch script `fields.py`: every `GetId(obj->X()` / `GetId((*obj->X())[i]`
  in the save adapter of a class against every `object->X()` in
  `listenX_` of the same class, and the base-class call of each):

| | count |
|---|---|
| classes with a save adapter | 232 (net_drivers, net_loads: no reference field) |
| reference fields written (single or list, VpiParent included) | 542 of the file's 543 `GetId(` (the 543rd is GetId's definition) |
| written and not walked by the listener | **0** |
| base-class chain differing between save and listener | 0 |
| classes in the save without a case in listenAny | 0 (208 factories, 208 cases) |

  So every object a visited object references, its parent included, is
  visited, and kept.
- Two holes the table does not show, both closed:
  - `package` is never erased (serializer.py: `if classname != 'package'`):
    an UNREACHED package would stay with its unreached content erased, and
    its fields would dangle. Our exporter makes packages only in
    emitPackage and emitBuiltinPackage, and every one goes into
    `design->AllPackages` / `TopPackages` (UhdmExporter.cpp, the two
    `push_back(emitPackage(...))` and the builtin `insert`), so every
    package is reached. Measured: the unreached objects of every base
    database of the control sweep 66ff7d707 (4597 suite and sv-tests
    files, 2,786,285 unreached objects in 1616 of them; 49,499 probe
    files, 111,964 unreached in 15,656) hold **no** package, and every one
    of those files restores and walks with exit 0.
  - the listener walks a list element without a null check (`listenAny`
    reads `UhdmType()`), while the save writes a null element of a typed
    list as kBadIndex without a read. A null element would crash the
    collection. The same element makes the base's file unreadable (restore
    indexes `objects_[kBadIndex - 1]`), and all 54,096 control files
    restore and walk cleanly: no such element exists.
- After the save the exporter reads only `unsupported()` strings: no
  UHDM object is touched after the collection.

## 2. The save-time steps of passes 622 to 664

`connIpsReplacedSweep622`, `genPselKeptSweep632v`, `aggCopyOrphans637`,
`hpOpIdxOrphans647`, `impLeftoverGc649v`, `lawLeftoverSweep648v`,
`arrConnWholeSweep662`, `paramTsStretchDrain650`,
`tfSigningLeftoverSweep664v`, `aliasBitsLeftoverGc657v` all run in
uhdm_main.cpp BEFORE `serializer.Save`; the collection runs inside Save.
So no step walks after the collection deleted anything. A step erases
through `Serializer::Erase` (`Factory::Erase`: `delete` and removal from
`objects_`), so the collection never sees, walks or deletes an object a
step erased: no double erase. A step that left a reached object
referring to an object it erased would already break the base's save
(the base reads `UhdmType()` of every referenced object of every
object, reached or not); with the collection the unreached referrers
are gone before the write, so the save reads strictly fewer pointers
than the base's. Measured: all runs below exit 0. The steps stay; each
now erases a subset of what the collection would erase.

## 3. What else reads our file

- scripts/verify_golden.py, scripts/check_probe.py,
  scripts/downstream_uhdm2rtlil.py: file size only as `== 0` (a missing
  database); no object count. uhdm-cmp, tools/uhdm-strictcmp (Restore,
  then `listenDesigns`) and uhdm-dump walk from the designs.
  scripts/content_scan.sh compares bytes first (every changed file is
  read by the strict comparator, as predicted below).
- uhdm2rtlil (the downstream stage) is the one reader that iterates the
  factories: `Serializer::ForEachObject` over func_call / task_call
  (default-argument fill), union_typespec (tagged unions, looked up by
  member name), tagged_pattern, case_stmt, assignment, cont_assign,
  return_stmt, operation (frontends/uhdm/functions.cpp, tagged.cpp). An
  unreached object there is filled or rewritten but never imported,
  except an unreached TAGGED union typespec, which its member lookup
  could have found. Golden holds no unreached object, so a downstream
  verdict can only move toward golden's behaviour; the downstream stage
  runs in the master's landing gate.

## 4. Large rows (base = pristine.bin, law = the pass's binary)

Each row run alone; the machine carried other agents' sweeps (load 8 to
32), so CPU times move by about 20 % between identical runs (Earlgrey's
law run was the faster one). Harness timeout: 180 s per run.

| Row | | exit | user s | wall | peak RSS MB | file MB | vs golden | base vs law |
|---|---|---|---|---|---|---|---|---|
| Tnoc testflags | base | 0 | 63.8 | 1:07 | 1848 | 294 | NOT_EQUAL | uhdm-cmp equal; raw strict STRICT_EQUAL 3,222,855 objects (canon walk overflows at 4M) |
| | law | 0 | 77.0 | 1:24 | 1958 | 290 | NOT_EQUAL | |
| Earlgrey_0_1 testflags | base | 0 | 190.4 | 3:14 | 1074 | 96 | NOT_EQUAL | STRICT_EQUAL 1,343,200 |
| | law | 0 | 157.9 | 2:41 | 982 | 69 | NOT_EQUAL | |
| Rggen testflags | base | 0 | 13.9 | 0:15 | 544 | 62 | NOT_EQUAL | STRICT_EQUAL 580,972 |
| | law | 0 | 13.8 | 0:15 | 431 | 33 | NOT_EQUAL | |
| func_upto (uhdm2rtlil) | base | 0 | 5.2 | 0:06 | 261 | 17.2 | STRICT_EQUAL | STRICT_EQUAL 291,738 |
| | law | 0 | 5.2 | 0:06 | 255 | 17.1 | STRICT_EQUAL | |
| ibex_top_tracing | base | 0 | 4.2 | 0:05 | 238 | 11.0 | NOT_EQUAL | STRICT_EQUAL 260,473 |
| | law | 0 | 4.4 | 0:05 | 241 | 11.0 | NOT_EQUAL | |
| ibex_top | base | 0 | 3.6 | 0:04 | 199 | 8.9 | NOT_EQUAL | STRICT_EQUAL 213,891 |
| | law | 0 | 3.6 | 0:04 | 203 | 8.9 | NOT_EQUAL | |

The collection's own cost, Tnoc testflags on one binary, switch
`R11U669_SAVEGC_OFF` off/on interleaved twice: user 45.2 / 48.3 and
44.6 / 55.5 s, wall 0:50 / 0:51 and 0:47 / 0:58, peak RSS 1987 / 1963 and
1981 / 1965 MB. The collection costs a few seconds on the largest row
and lowers the peak; Earlgrey testflags runs near the 180 s timeout
under load with or without the law (the base's run took 194 s wall
here); the gate below is the measurement of record.

The `-top`, several-top and `--elabuhdm` rows (UVM and class rows among
them) are every row of the gate below.

## 5. Held-out cells

`cases/H` (tools/probe/v11u669repro): a generate-for of three with
unsized literals (h01), a module instantiated twice in a chain of three
levels (h02), an instance array (h03: Surelog rejects it, no golden),
packages qualified, imported and importing (h04), a parameterized class
and a subclass (h05), interfaces with modports, ordered and named (h06),
instance arrays in a generate-for under a parent instantiated twice
(h07), generate-if with a case (h08), function and task default
arguments (h09), a tagged union with `case matches` (h10), a struct
parameter with patterns in a generate-if inside a generate-for (h11),
`let`, a property and assertions (h12), two tops (h13), a virtual
interface in a class (h14), an interface array in a generate-for (h15),
a package function called by two instances in a port width (h16), and
the master's cell with the most leftovers
(lc662.k02_array_in_loop3_parent_twice_element_actuals). Objects in the
file / of them unreached (idlist195, unreach):

| Cell | View | golden | base | law | verdict before = after | `--parent 1` before = after |
|---|---|---|---|---|---|---|
| k02 | folded | 528/0 | 528/0 | 528/0 | STRICT_NOTEQUAL fullname | yes |
| h01 | folded | 303/0 | 292/13 | 279/0 | CMP_FAIL | yes |
| h02 | folded | 364/0 | 364/0 | 364/0 | STRICT_EQUAL | yes |
| h04 | folded | 188/0 | 194/9 | 185/0 | CMP_FAIL | yes |
| h05 | folded | 60/0 | 63/3 | 60/0 | STRICT_EQUAL | yes |
| h06 | folded | 395/0 | 399/0 | 399/0 | STRICT_EQUAL | yes |
| h07 | folded | 722/0 | 717/0 | 717/0 | CMP_FAIL | yes |
| h08 | folded | 137/0 | 137/0 | 137/0 | STRICT_EQUAL | yes |
| h09 | folded | 111/0 | 111/0 | 111/0 | STRICT_EQUAL | yes |
| h10 | folded | 102/0 | 102/0 | 102/0 | STRICT_EQUAL | yes |
| h11 | folded | 293/0 | 277/0 | 277/0 | CMP_FAIL | yes |
| h12 | folded | 83/0 | 87/4 | 83/0 | STRICT_EQUAL | yes |
| h13 | folded | 108/0 | 108/0 | 108/0 | STRICT_EQUAL | yes |
| h14 | folded | 59/0 | 59/0 | 59/0 | STRICT_EQUAL | yes |
| h15 | folded | 303/0 | 303/0 | 303/0 | STRICT_EQUAL | yes |
| h16 | folded | 171/0 | 167/0 | 167/0 | CMP_FAIL | yes |
| k02 | elab | 696/0 | 1016/320 | 696/0 | STRICT_EQUAL | yes |
| h01 | elab | 366/0 | 458/113 | 345/0 | CMP_FAIL | yes |
| h02 | elab | 384/0 | 473/89 | 384/0 | STRICT_EQUAL | yes |
| h04 | elab | 228/0 | 240/17 | 223/0 | CMP_FAIL | yes |
| h05 | elab | 86/0 | 101/17 | 84/0 | STRICT_EQUAL | yes |
| h06 | elab | 454/0 | 504/46 | 458/0 | STRICT_EQUAL | yes |
| h07 | elab | 890/0 | 1204/319 | 885/0 | CMP_FAIL | yes |
| h08 | elab | 156/0 | 165/9 | 156/0 | STRICT_EQUAL | yes |
| h09 | elab | 142/0 | 151/9 | 142/0 | STRICT_EQUAL | yes |
| h10 | elab | 119/0 | 128/9 | 119/0 | STRICT_EQUAL | yes |
| h11 | elab | 308/0 | 366/69 | 297/0 | CMP_FAIL | yes |
| h12 | elab | 108/0 | 129/21 | 108/0 | STRICT_EQUAL | yes |
| h13 | elab | 115/0 | 135/20 | 115/0 | STRICT_EQUAL | yes |
| h14 | elab | 74/0 | 84/10 | 74/0 | STRICT_EQUAL | yes |
| h15 | elab | 396/0 | 496/100 | 396/0 | STRICT_EQUAL | yes |
| h16 | elab | 215/0 | 225/14 | 211/0 | CMP_FAIL | yes |

Every run of both binaries exits 0. In every cell the law's total is the
base's total less the base's unreached objects, and the law's
(kind, name, parent kind) list is a sub-multiset of the base's (32 of 32
runs): the law adds nothing anywhere. The implementer's grid (grid.sh on
c01 to c12) reproduces line for line.

The cells stay under tools/probe/v11u669repro/cases/H: they test no
boundary (the law has none), and several are not equal before and after.

## 6. The gate

Predicted before the run: regressions=0, conversions=0, changes=0 in
every stage, only-fresh=11 in the probe stage (the pass's eleven
cases); the content scan reads every pair STRICT_EQUAL except
checkout-path noise.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (the flag included), exit 0:

| Stage | Line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=11 only-committed=0 (EQUAL=46555 STRICT_NOTEQUAL=2321 NOT_EQUAL=634 SLANG_FAIL=1 of 49511) |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1789 of 2346) |

As predicted. Every row's status equals the control sweep 66ff7d707's
in all four stages (the two TIMEOUT rows, a Surelog timeout and an
sv-tests UVM row, are TIMEOUT in the control too; sv-tests details
differ only in the reject message text of BOTH_REJECT rows).

Content scan against the control (`scripts/content_scan.sh`, strict
comparator built against UHDM v1.96): 54,106 pairs differ in bytes;
53,890 STRICT_EQUAL, 4 RAW_STRICT_EQUAL (Tnoc in three places, one probe
case read by the raw walk), 11 ONLY_SWEEP (the pass's new cases), 199
NOT_EQUAL at stage1 (7 surelog UVM rows, 36 uhdm2rtlil ibex and prim rows,
156 sv-tests UVM and core rows), 2 STRICT_NOTEQUAL col (ApbSlave, both
modes). These are the checkout-path noise COMMON.md names: the pristine
binary rerun in this tree on each row's own command line (absolute
output paths) reads STRICT_EQUAL (`--canon-fullname 2`) against the
gate's database in all 77 rows read: the 43 suite rows, both ApbSlave
rows, and every fifth of the 156 sv-tests rows (32). The law moved no
content.

uhdm2rtlil rows whose database bytes the collection changes while their
verdict stays not equal (the base's file held unreached objects): 152
(130 CMP_NOTEQUAL, 22 STRICT_NOTEQUAL), listed in
`uhdm2rtlil_open_rows_bytes_moved.txt`; a downstream verdict can move
only there (point 3: only toward golden's behaviour). 638 equal rows
change bytes the same way.

## 7. Switch-off identity and the flag

- Whole probe set (49,511 cases, folded, `--single-unit --nobuiltin`):
  `R11U669_OFF=1` on the verified binary writes the base binary's bytes
  with the base's exit status in every case (0 differences; a verbose
  rerun of 300 random cases: 300 identical, non-empty files).
- The flag (`flag.sh` beside this file), on the pass's 12 cases, the 16
  held-out cells and k02, both views (58 runs, every variant SAME):
  the verified binary without a flag writes the bytes of the pass's
  binary before the flag; `--gc` writes the same bytes as no flag;
  `--nogc` writes the base's bytes and exit status; `R11U669_OFF=1`
  with or without `--gc` writes the base's bytes.
- The implementer's 474-run switch-off measurement was not rerun cell by
  cell; the probe-set run above holds its 11 cases.

## Residues

- None of the law's. The implementer's (reached objects beyond golden in
  c05 folded and c08 elaborated, c12) stand as it wrote them.

## Landing check (master, land-change 1a)

On the landing binary (head after pass 666): the 258 held-out cells of
the landing checks of passes 662 to 668 and this pass's twelve cases
(the `landing/` directories of the verifier directories of passes 662
to 666, the cells of 667 and 668 that land with those passes, and
`tests/probe/r11u669repro/cases/gc`), in both modes; 249 have a
golden. Every run exits 0 and no verdict line differs from the base's
(122 STRICT_EQUAL in default mode, 123 elaborated, before and after).
Unreached objects, golden / base / law: 0 / 899 / 0 in default mode,
0 / 12098 / 0 elaborated; objects in all, 51491 / 51948 / 51049 and
60481 / 72001 / 59903; reached objects beyond golden rise nowhere.
`--nogc` and `R11U669_OFF=1` write the base's bytes and `--gc` the
default's on the pass's cases and the verifier's cells, both modes.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages: no row of the probe, Surelog, uhdm2rtlil or sv-tests stage
changed its status, and no downstream verdict moved. Probe: 11 new
cases, all equal. Content scan against the control sweep (the same
checkout, so no path noise): 17380 databases changed bytes; 17377 read
STRICT_EQUAL against the control's, three RAW_STRICT_EQUAL (the rows
too large for the canonical walk), none NOT_EQUAL.
