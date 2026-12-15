# Pass 749, verifier (v11u749repro)

Matrix: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4. Base
79f1628cc. The implementer's record is tools/probe/r11u749repro.

## Verdict

| law | verdict |
|---|---|
| § pureProtoFormalTdCopy749 | ACCEPT. No break on 61 held-out cells (VP) in either mode. One gap closed: a `time` target gets the copy too (§ pureProtoTimeCopy749v, switch R11V749_TIMECOPY_OFF) |
| § ifaceScopedTdModHome749 | ACCEPT-WITH-FIX. Four breaks, all fixed under § ifaceTdReaderFirst749v (switch R11V749_MODHOME_OFF); one of them was a cell that is STRICT_EQUAL on the base |

Both target rows still convert on the verified binary: they read
uhdm-cmp equal and STRICT_EQUAL, at 115 and 132 objects, on each row's own
command line. Our binary and uhdm-dump both exit 0.

## Reproduction (the implementer's binary, its md5 starts 5534178d3f1a)

- The two rows go from NOT_EQUAL on the base to STRICT_EQUAL, at 115 and 132 objects.
- The 71 case directories of r11u749repro, in both modes, match the
  implementer's table cell for cell.
- Switch-off identity holds, byte for byte against the base binary, in both
  modes, on all 71 cells and on both rows. It was checked twice: with
  `R11U749_OFF=1`, and with the two law switches set together.

## Breaks found (the implementer's binary)

The judge is golden against base against patched, by object (idlist) and by reference (uhdm-strictcmp).

1. **The reader listed after the interface class.**
   - Cells: VM/n09b_sort_after, VO/o02, o04, o05, o06, o10, o12 and o20.
   - Golden binds the typedef's object only when the reader's class is listed
     before the interface class, in name order. Our emission follows the same
     order, so that is exactly the case where the typedef's object does not
     exist yet and the law defers.
   - A reader listed after the interface class gets an unnamed use-site copy
     of the target in golden, spanned at the written `ic::T`. For a vector the
     copy carries its range.
   - The implementer's immediate path bound the typedef itself, a reference
     neither golden nor the base writes.
   - Pairs: VO/o01_ic_Zc (reader `Zc`, bound) against VO/o02_ic_jc (reader
     `jc`, copy). VO/o03_ic_ib against VO/o04_ic_id. VO/o11 against VO/o10
     for a return.
   - The same holds in a package home (VO/o08_pkg_aa_zz against
     VO/o09_pkg_zz_aa). That is pass 595's ground, and there the base already
     binds; it is not touched here.
2. **An inherited typedef through the extending class's name**
   (VM/n19_extends_ic_typedef, `i2::T` with `T` declared in `i1`).
   - Golden and the base keep 414's `unsupported_typespec 'i2::T'`, and the
     base reads STRICT_EQUAL.
   - The law took the typedef's parent scope (`i1`) for the qualifier and
     bound it: CMP_FAIL in both modes, a right-to-wrong cell.
   - Pair: VO/o15_inherited_own_qual (`i1::T`, bound) against VM/n19.
   - The package home has the same issue on the base (VO/o16_pkg_inherited,
     595's ground, not touched).
3. **The same interface class name in another scope.**
   - Cells: VM/n03_same_ic_two_mods, VO/o14_two_mods_swapped,
     VO/o19_mod_and_pkg_same_name and VM/n07_genif_else.
   - Golden resolves the deferred `ic::T` BY NAME across the whole design. It
     binds the reader of module `mb` to module `ma`'s typedef (n03, and o14
     with the source order swapped). It binds a module's reader to a PACKAGE
     `p::ic`'s typedef (o19), and the else arm's reader to the if arm's
     typedef (n07).
   - The law bound each reader to its own scope's typedef: a reference
     pointing elsewhere than golden's.
4. **A typedef that is never listed** (VM/t_string, VM/t_real).
   - Ours writes no class typedef object for a string or a real target, so
     the deferred reference was never bound.
   - The formal kept an unnamed `string_typespec`, and the return got a named
     copy with an alias. Both are objects neither golden nor the base has
     (idnew=4 in both modes).

## Fix: § ifaceTdReaderFirst749v (R11V749_MODHOME_OFF)

- **Code:**
  - src/TaskFuncEmit.cpp: `ifaceTdModFix749v`, `ifaceTdOwnQual749v`, the 414
    formal site, the 595 formal site and the return site.
  - src/UhdmExporter.cpp: final287.
- **What it does:** in a module or program home, 414's `unsupported_typespec`
  is written first, which is the base's bytes. Only a reader whose typedef
  object does not exist yet when it is emitted (the reader listed first) is
  recorded, and only when the written qualifier names the typedef's own class.
- **At the end of the export** the reference is rebound to the typedef's
  object, unless another class of the design (in classDefnMap or
  genericDefnMap) has the interface class's name with another declaration.
  In that case 414's object stays.
- **Never-listed typedefs:** a typedef that is never listed keeps 414's
  object, which is the base's bytes (t_string and t_real are now pn=SAME).
- **The list is cleared** after the binding: the state lives for one export.
  `exportDesign` runs once per process (uhdm_main.cpp), and the clear covers
  any exporter that exports again.

## Extension: § pureProtoTimeCopy749v (R11V749_TIMECOPY_OFF)

A `time` target reaches the law's switch, because `time` is an integer-type
keyword to slang, but the switch had no case for it. Golden writes the
copy, `time_typespec (T)` at the formal with an alias (VP/q_time). Pass
414's in-body twin writes the same object (VS/s11_time_body, equal on the
base). Pair: VP/q_time (copy) against VP/q_spk (packed struct, golden binds
the typedef).

## Clause audit

### § pureProtoFormalTdCopy749

Every word of the predicate was checked on golden:

- **"own" class:**
  - against a class the class extends: VP/p03b against VP/p03, two levels in
    VP/p04.
  - against an interface class it extends: the implementer's c01 against c02.
  - with the same name declared in both: VP/p05 and p05b, VP/p06 (own wins,
    golden copies).
  - against an enclosing class's typedef: VP/r06, which binds the typedef
    (residue: a `vpiVirtual` on the nested class, an older cause).
- **"bare":** a scoped name is the implementer's abstention A/a15 and M/m13.
- **"typedef of the class" against other homes:**
  - a package typedef binds: VP/p07 against VP/p07b.
  - a `$unit` typedef binds: VP/p08, equal on both binaries.
  - an imported package typedef binds: VS/s10.
  - the typedef of the enclosing MODULE, generate block or program is
    copied by golden: VS/s01, s01b, s02, s03, s05. A body method's formal
    is copied as well (VS/s06), and the base misses both. This is a gap
    outside the law's own-class clause and another cause than this pass's:
    named abstention, residues VS/s01 and VS/s06.
- **"pure prototype":**
  - an extern prototype is not the law's arm: VP/p02 reads pn=SAME (the
    implementer's residue c17 has the same cause).
  - an interface-class method and a virtual class's pure method are both
    copied.
- **Function and task, every direction** (`input`, `output`, `inout`,
  `ref`, `const ref`; VP/p09a..e, 10 cells), a default value (VP/p10 and
  p10b): equal.
- **Return type:** VP/p11, pn=SAME (the implementer's residue a09).
- **Targets claimed and equal (the copy's name, span, range and alias are
  golden's):** int, integer, byte, shortint, longint, bit, bit signed,
  logic signed [7:0], int unsigned, integer unsigned, reg, reg [3:0],
  logic [0:3], logic [2*2-1:0], bit [3:0][1:0], and now time.
- **Targets abstained (pn=SAME, golden named):**
  - enum: golden moves the enum typedef.
  - string, real, shortreal, realtime, chandle, event: no class typedef
    object of ours.
  - an unpacked dimension, `logic [3:0] T [2]` and `int T [2]`: golden an
    array_typespec copy.
  - a typedef of a typedef: the implementer's K/k_tdtd_pure.
  - a class handle: the implementer's k_cls_pure, equal.
  - a packed struct: VP/q_spk, equal on both binaries.
- **Homes:** module, package (two importers, two instances), program,
  interface, `$unit`, a generate-for of three, a generate if/else declaring
  the same class twice, a module instantiated twice, a parameterized
  interface class and its specialization. All are equal, except a class
  parameterized by a width (VP/r02, r02b): STRICT_NOTEQUAL fullname, the
  implementer's residue c15.
- **Coverage:**
  - 40 of the 61 VP cells move from not equal to STRICT_EQUAL in the default
    mode (43 VP cells read STRICT_EQUAL in the elaborated mode).
  - The abstentions above are pn=SAME.
  - In the elaborated mode, VP/r07 and r08 read STRICT_NOTEQUAL fullname at
    `work@top::u0::C`. That is an older cause: the base writes the same
    instance-path class names (15 occurrences in both dumps).

### § ifaceScopedTdModHome749 (with the fix)

- **Module, program and generate homes:** VM/n01, n05 (nested generate),
  n06 (generate-for of three), n15 and n16 (a reader in a generate block
  reading the module's interface class, n16 under two instances), n18
  (four directions), n20 (an instantiated program), n21 (a default) and n02
  (two interface classes declaring the same `T`). All STRICT_EQUAL in the
  default mode.
- **Elaborated mode:** the instance cells read STRICT_NOTEQUAL fullname
  only, at `work@top::u0::C` against golden's `work@m::C`. The comparator
  with `--canon-fullname 2` reads fullname differences only: every
  reference binds golden's object. The base writes the same instance-path
  names (an older cause). This covers k03 and m09.
- **Readers the law does not reach** (pn=SAME, golden binds the typedef):
  a module variable `ic::T v` (VM/n10), a cast (n11), a parameter's type
  (n12), a method local (n14). A class property (n13) is equal on both
  binaries.
- **An interface class declared after its reader** (VM/n08) and **a
  typedef that does not exist** (VX `ic::U`): slang rejects both ("unknown
  class or package 'ic'", "no member named 'U' in class 'ic'", exit 3).
  Neither is a cell.
- **Coverage:**
  - Of the module-home cells where golden binds the typedef (the reader
    listed first, the qualifier its own class, the name unique), the
    verified law binds all of them: VM 11 and VO 7, STRICT_EQUAL with
    pn=DIFF.
  - The implementer's MH set is equal as before (19 cells).

## Grid and invariants

- **Grids:** VP (61), VM (42), VO (20), VS (12), the implementer's 71, and
  the master's four lc749 cells. That is 209 usable cells, run in both modes.
- **Exit status:** 418 runs of the verified binary and uhdm-dump all exit
  0, and the comparators gave a verdict on every cell.
- **lcobjects** over both modes: no flag on the verified binary.
  - Every not-equal cell that moved is nearer to golden by objects (VM/t_reg,
    t_struct, t_time, t_unp, n22, VO/o20, the master's k02 and k04). The
    remaining differences are other sites: a method local `ic::T r` (414's
    object), the per-use copies of a bodied formal (k02).
  - Dump line counts read higher on some elaborated cells. That is the
    order of the weakly-referenced listing; the object totals equal
    golden's.
- **What all cells share, and the cell that flips it:**
  - one file: every cell.
  - the reader is a class: VM/n10..n12 read at module level instead.
  - `T` as the typedef name: VM/n02 has two `T`s.
  - one reader: MH/m08, VO/o20.
  - a single instance: VM/n04, n04b, n16, VP/r08.
  - the reader listed first: VO.
  - the interface class unique by name: VM/n03, VO/o14, o18, o19.
- **The master's held-out cells on the verified binary:**
  - k01: STRICT_EQUAL in both modes.
  - k03: STRICT_EQUAL in the default mode, STRICT_NOTEQUAL fullname in the
    elaborated mode (the older cause above).
  - k02: CMP_FAIL, nearer than the base (169 to 138 dump lines). Its
    `impl` reader is listed after `a_if` and `b_if`, so golden writes per-use
    copies: the fix keeps 414's object there instead of the implementer's
    binding.
  - k04: CMP_FAIL, nearer (51 to 8).
- **Neighbour passes** (414 and 595, both repro trees, 439 cells, default
  mode):
  - 429 are pn=SAME.
  - The movers are r11u414 IT/it01 and IT/it02 and v11u414 VA/va24 (to
    STRICT_EQUAL); r11u595 S/s03_mod, S/s06_mod_noimpl, P/f01_int_ic,
    P/f01_int_vc and P/f02_logic_ic (to STRICT_EQUAL); and
    v11u595 landing/i13 (nearer).
  - No cell equal on the base left equal. One cell is SURELOG_FAIL, a
    syntax error of Surelog on an existing residue: v11u595 landing/i18, a
    nested interface class.

## Switch-off identity (209 cells, both modes, the verified binary)

| switches | compared with | same / diff |
|---|---|---|
| `R11U749_OFF=1` | base binary | 209 / 0 in each mode |
| `R11U749_PUREFORMALTD_OFF=1 R11U749_IFACETDMOD_OFF=1` | base binary | 209 / 0 in each mode |
| `R11V749_OFF=1` | the implementer's binary | 209 / 0 in each mode |
| `R11V749_MODHOME_OFF=1 R11V749_TIMECOPY_OFF=1` | the implementer's binary | 209 / 0 in each mode |

## Residues (tools/probe/v11u749repro/cases)

1. **The reader listed after the interface class:** golden writes an unnamed
   use-site copy; ours keeps 414's object. Cells: VO/o02, o04, o05, o06,
   o10, o12, o20 and VM/n09b.
2. **The same name in another scope:** golden binds by name. Cells: VM/n03,
   VM/n07, VO/o14 and o19. o18 is narrower: golden binds the reader's own
   typedef there.
3. **A typedef of a module, generate block or program in a formal:** golden
   copies, in a pure prototype and in a bodied method alike. Cells: VS/s01,
   s01b, s02, s03, s05 and s06.
4. **Readers the law does not reach:** a variable, a cast, a parameter's
   type, a method local. Cells: VM/n10, n11, n12, n14, and the local in
   t_reg, t_struct and t_time.
5. **Target kinds:**
   - an enum: VP/q_enm, VM/t_enm.
   - string, real and the other non-integer kinds: VP/q_str, q_rl, q_srl,
     q_rlt, q_chd, q_evt; VM/t_string, t_real.
   - an unpacked dimension: VP/q_lunp, q_iunp; VM/t_unp.
   - a class handle and `type(...)`: VM/t_cls, t_typeof.
6. **An extern prototype:** VP/p02. **The return of a pure prototype:** VP/p11.
7. **An out-of-body definition of a method with a scoped formal:** VM/n22
   (nearer).
8. **A width-parameterized class:** VP/r02 and r02b (fullname).
   **Nested classes:** VP/r06 and r06b (`vpiVirtual`).
9. **Pass 595's own ground** (package home): VO/o08 (reader listed after),
   VO/o16 (an inherited qualifier), and the VM/u_* kinds.

## Surelog bugs

- **The design-wide by-name binding of item 3 (VM/n03).**
  - Source: two modules each declare `interface class ic; typedef ...
    T; endclass` with different targets, and a class in each writes
    `function void f(ic::T a)`.
  - Golden binds `mb`'s formal to `ma`'s `int_typespec (T)` at 3:13.
  - IEEE 1800-2017 8.23 and 23.9 (class scope resolution and the scope of a
    class declared in a module) make `ic` the module's own interface class.
  - This is recorded here as a Surelog quirk that the law abstains on; it
    was not filed.
- **The order dependence of item 1 (VO/o01 against o02).** The same source,
  with the reader class renamed, gets a reference to the typedef or an
  unnamed copy. It is LRM-neutral (both are the same type) and is not
  recorded as a bug.

## p737

- Golden makes `work@M` a top. `T2` is a `type_parameter` with no
  typespec, and `p2` is UINT 4 typed by an unnamed `int_typespec` at 4:10.
- slang makes no top of a module whose type parameter has no default. That
  is a choice about tops between the two tools; no exporter law can state
  it. Confirmed; nothing to fix.

## Merge neighbours

- **Pass 746 (verified patch):**
  - src/law/LawState.h: both passes append at the end of the file. This
    is a textual conflict; keep both.
  - src/UhdmExporter.cpp: pass 746 edits the head of `exportDesign`. This
    pass edits `final287`, far from it.
  - Neither touches src/TaskFuncEmit.cpp.
- **Pass 747 (round one):**
  - src/law/LawState.h: appends after `recvArgTookBase744`, the same anchor
    as this pass, so the two conflict; keep both.
  - src/TaskFuncEmit.cpp: hunks at lines 2372 and 2653 (queue and associative array vars), far
    from this pass's at 26, 85-150, 4600, 6830 and 8600.
  - src/UhdmExporter.cpp: hunks in `buildMacroExpansions`, far from this
    pass.
- **Cells that would show a wrong merge:** tests/probe/r11u749repro/cases/MH/t02_type_access_implements
  (the deferred binding) and tests/probe/v11u749repro/cases/VP/p10b_default_vec
  (a pure prototype formal with a default, the class-formal ground of
  pass 747).

## Gate

Prediction, written before the gate:

- **probe:** `regressions=0`. Conversions: tests/probe/r11u414repro/cases/IT/it01,
  IT/it02 and tests/probe/v11u414repro/cases/VA/va24. Only-fresh: the 50
  cases of r11u749repro and the 77 of v11u749repro.
- **surelog:** `regressions=0 conversions=0`.
- **uhdm2rtlil:** `regressions=0 conversions=0`.
- **svtests:** `regressions=0`. Conversions: chapter-8/8.26.3--type_access_extends
  and 8.26.3--type_access_implements. None of the 156 UVM rows moves.
- **Content scan against control/79f1628cc:** the probe conversions and the
  fresh cases, and the two sv-tests targets. No open row.

Result: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary (md5 16d6038870f99093e2e6b35a93e714a1), exit 0:

- probe: `regressions=0 conversions=3 changes=0 only-fresh=127
  only-committed=0`. The conversions are r11u414repro IT/it01 and IT/it02,
  and v11u414repro VA/va24, each NOT_EQUAL -> EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`. The one TIMEOUT
  (`Google`, testflags) is the baseline's status. Earlgrey_0_1 reads
  CMP_NOTEQUAL in both modes, as its baseline does.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=2 changes=0`.
  chapter-8/8.26.3--type_access_extends and 8.26.3--type_access_implements
  both go DIFFERENT -> EQUAL.
- The movers are exactly the prediction.

The content scan against control/79f1628cc reports `content moved: 130`:
the 127 fresh probe cases (ONLY_SWEEP) and the three probe conversions.
The two converted sv-tests rows keep no database in the gate, so the scan
does not list them. Two pairs read RAW_STRICT_EQUAL:

- r11u123canon arms/t07_nested_struct_dag16: byte-identical between the
  base binary and the verified one when rerun.
- sv-tests generated/tnoc: byte-identical between the base binary and the
  verified one, rerun on the row's own command line.

No open row moved, and no UVM row is listed.

## Landing check (master, land-change 1a)

The verified patch on the head (passes 743, 740, 746 and 747 landed
since the pass's base; the state header merged by keeping every
section, src/TaskFuncEmit.cpp and src/UhdmExporter.cpp without a
conflict), built, against the control binary of the head. Four
held-out cells of the master (`landing/z01` to `z04`), two pair cells
of every law and four cells for the merge with pass 747, in both
modes; every run of ours, of `uhdm-dump` and of both comparators
exits 0.

| cell | default | `-elabuhdm` | distance to golden, control to landing (default; elaborated) |
|---|---|---|---|
| z01 pure prototypes, own typedefs, many formals | STRICT_EQUAL | STRICT_EQUAL | 196 to 0; 206 to 1 |
| z02 scoped typedef of an interface class in module homes | not equal | not equal | 157 to 118; 180 to 136 |
| z03 two instances and generate homes | STRICT_EQUAL | STRICT_NOTEQUAL fullname | 47 to 0; 104 to 49 |
| z04 package home and importer | not equal | not equal | 47 to 8; 88 to 49 |

No cell holds fewer of golden's objects than the control, no reached
key stands above golden's and the control's count, no flag of the key
lists. z02 keeps the verifier's residue (a reader listed after the
interface class: golden's use-site copy), z03's elaborated full name
is the base's (`work@top::u0::C` against golden's `work@m::C`).

The merge with pass 747 (both passes write in the loop over a pure
virtual prototype's formals): the verifier's cell of pass 747 that
needs both laws (`tools/probe/v11u747repro/cases/M/m01`: a pure
virtual formal typed by its own class's typedef with a default naming
a package parameter) reads STRICT_EQUAL in both modes on the landing
binary (not equal on the control: only pass 749's copy was missing),
its twin with a body (`M/m02`) stays STRICT_EQUAL, and this pass's
`MH/t02_type_access_implements` and `VP/p10b_default_vec` read
STRICT_EQUAL in both modes.

The pass's own cases against the verifier's binary: 205 of 205 give
the same bytes in both modes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. The movers are the verifier's, line for
line: the two rows of the sv-tests stage,
`chapter-8/8.26.3--type_access_extends` and
`chapter-8/8.26.3--type_access_implements`, DIFFERENT to EQUAL
(strictly equal); three older probe cases to EQUAL (r11u414repro
IT/it01 and IT/it02, v11u414repro VA/va24); the 127 new probe cases
read EQUAL. No Surelog, uhdm2rtlil or downstream verdict moved, and
none of the 156 open UVM rows moved. Content scan against the control
sweep of the head: the three probe conversions and nothing else.
