# Pass 770, verifier (v11u770repro)

Base: the local commit a9994a4018 (= the pushed head f4658db2f in sources:
passes 767 and 768 landed), Surelog and UHDM v1.96. The implementer's patch,
moved onto this base by the master, applied uncommitted. Binaries: the base's
landing build (base), the moved patch's build (rebased), the verified build
(verified: rebased plus the four fixes below). Every cell was run in both
views (`-parse` / `-elabuhdm` for Surelog, default / `--elabuhdm` for ours);
exit status 0 for our binary on every cell and row; Surelog logs free of
`ERR`/`SNT` except where a cell is named SURELOG_FAIL below. Surelog was never
run on a suite row: every row golden came from the cache.

## Verdict per law

| law | verdict | what the verifier changed |
|---|---|---|
| § lvCaptureBodyUnboundParse770 | ACCEPT | the code comment no longer rests on a Surelog version |
| § delayBodyCutsEagerBind770 | ACCEPT | nothing |
| § respanArgFileFollows770 | ACCEPT-WITH-FIX | extended to the class-name argument arm (§ respanClassArgFileFollows770v), the abstention h03 named |
| § pkgTopTdVarDimEnd770 | ACCEPT-WITH-FIX | three fixes: the typedef kind (§ pkgTopTdVarDimSharedKind770v), the writer (§ pkgTopTdVarDimWriter770v), the end's column and file (§ pkgTopTdVarDimEndAsSetLoc770v) |

## Reproduction (item 1)

- The eight uvm_classes_2 rows against their cached goldens: base
  STRICT_NOTEQUAL `file` (2 objects each), rebased STRICT_EQUAL (317283 to
  317322 objects), both comparators; `--parent 3` counts equal on base and
  rebased (5274 to 5280 per row).
- The 156 UVM rows by first divergence (rows' own command lines from the
  control sweep, cached goldens), reproduced exactly:

| first divergence | base | rebased |
|---|---|---|
| `class_typespec (uvm_resource)` 53:3-53:32 (pass 769) | 115 | 117 |
| `class_typespec (uvm_resource)` 53:3-53:15 (pass 769) | 10 | 10 |
| uhdm-cmp equal, STRICT_NOTEQUAL `file` | 8 | 0 |
| STRICT_EQUAL | 2 | 10 |
| `ref_typespec` packet_out / packet_in | 8 | 8 |
| `decompile` | 3 | 0 |
| `package` of a user package | 9 | 10 |
| `package uvm_pkg` | 1 | 1 |

  Movers: the eight uvm_classes_2 rows (to STRICT_EQUAL); chapter-16
  16.2--assert-uvm and 16.2--assume-uvm (`decompile` to pass 769's head);
  generated/uvm-examples/uvm_priority_grab_lock (`decompile` to
  `package seq_arb_priorities_pkg`). No other row's head moved.
- The implementer's grid (E, F, G, H, I, J, tests and tools) on the verified
  binary: every verdict of its README in both views.

## Law 4: § pkgTopTdVarDimEnd770 (item 2)

It is Surelog's write-time end stretch of a typedef's typespec (the rule of
pass 766's tdEndStretchKeepsFile766) at another holder: writePackage calls
writeNets on the package's signals (UhdmWriter.cpp:1304-1311), and for a
signal with a dimension writeNets runs `populateCoreMembers(InvalidNodeId,
dims, ts)` on the typespec compileTypespec hands back (UhdmWriter.cpp:882-893):
the end and the FILE of the dimension's end node. Golden shows it only on the
object an importer lists, and only when that object is the typedef's shared
one. Held-out grid K (48 cells, both views) and the master's t01:

- (a) WHICH object: the shared object an importer's compile re-parents (a
  module instance: k01, k23b, k27, k28, k45; a compilation-unit class: j01,
  k46). The package's own listing keeps the typedef's span. No importer
  (k23: the module does not import p) moves nothing reached in golden; the
  implementer's law stretched the package-listed object there (base
  STRICT_EQUAL, rebased STRICT_NOTEQUAL `endline`): a break, fixed by
  § pkgTopTdVarDimWriter770v. A program or an interface as the importer: golden
  stretches its listing (k22, k35, k21); ours keeps the shared object at the
  package, so the fixed law abstains there (base bytes; it stretched the
  package listing before: k22, k35 broke the same way).
- (b) WHICH variable: a package variable; the later of two in source order
  wins (k13, k14; j05). A class property (k17) and a subroutine local (k18)
  move nothing, in golden and ours. A variable of ANOTHER package of the
  typedef (k19 imported, k20 scoped) stretches in golden: a gap, untouched.
- (c) WHICH dimension: queue, fixed, dynamic, associative, bounded queue
  (k01, k12, k10, k11, k29); two dimensions (k15, j07): the law does not fire
  (the element is an array) and the base already gives golden's listing end
  6:12 (end of the FIRST dimension); a packed dimension on the typedef (k16)
  moves nothing in golden.
- (d) WHICH typedef: enum, unpacked struct, packed struct, packed union (k01,
  k06, k05, k07) stretch the listed object. A typedef of a simple type (a
  vector, an int) does NOT: compileTypespec hands writeNets a fresh clone
  with a typedef alias (CompileType.cpp:943-957), so golden's stretched object
  is unlisted and the listing keeps the typedef's span. The implementer's law
  stretched the listing there whenever the shared and the definition object
  differed (the master's t01 `byte_t mem[string]`, `cnt_t cnts[]`; k39): a
  break, fixed by § pkgTopTdVarDimSharedKind770v (pair k39 / k43). A typedef of
  a typedef (k08) and a class typedef (k09) stretch in golden: gaps, untouched.
- (e) The END: the end of the first unpacked dimension (k24: 6:12, not the
  declaration's 6:24, which the base wrote; the UVM line 714
  `uvm_core_state m_uvm_core_state[$];` ends its `[$]` at 714:35). The column
  is the preprocessed one: with a macro before the end golden reads 7:12
  where the implementer wrote 7:10 (k33, `` `T m[3]; ``) or 7:13 (k26,
  `` m[`N] ``); and the FILE is the end's (k41, k42: the typedef and the
  variable in different files). Fixed by § pkgTopTdVarDimEndAsSetLoc770v
  (setLoc's end arithmetic, the end's file). A dimension ending inside a
  macro body (k44) abstains (base bytes; golden 7:12).
- (f) Views: every cell alike in both.
- The master's t01 on the verified binary: st_e (19:17, the later `later
  [3]`) and q's lvl_e (32:14) at the module listings as golden; byte_t and
  cnt_t listings at the typedef's span as golden (their stretched unlisted
  clones are the base's residue); pair_t as the base.
- The UVM rows (no 769 in this base: judged by object): on
  chapter-18/18.13.1--urandom_1 and chapter-16/16.12--property-uvm the
  `uvm_core_state` object listed by `work@env`, `work@a`, `work@top`, the
  design and the module instance reads golden's 693:1-714:35 on the verified
  binary, the package's own listing 693:1-704:18 as golden. The parameter
  `UVM_CORE_POST_INIT`'s typespec references read the stretched object where
  golden's read a pre-stretch copy (704:18); the strict comparator's mode 4
  excuses a referenced span golden also has for that object (the same split
  in j01, k47, k48, which read STRICT_EQUAL), so no strict difference stays.
  BuildUVMPkg (no module) is untouched.

## Law 3: § respanArgFileFollows770 (item 3)

Probe directories of passes 202 and 291 (the only other READMEs naming
`respanSpecArgs202`): byte-identical base against rebased in both views
(r11u202 84, v11u202 51, r11u291 89, v11u291 64 cells). The master's t04:
every moved `file` field (10 records parse, 15 elaborated: the `int`,
`shortint` arguments of `G#(int)`, `H#(int, shortint)` in both modules) moves
from t04_pkg.svh to golden's dut.sv; the typedef argument `G#(byte_t)` keeps
the base's own difference (its span). Held-out grid N: n04 (first spelling in
an include), n03 (first spelling in the main file, re-spelled in an include),
n05 (the argument inside a macro body of a defines file: golden's file is the
defines file) all move to golden's file. The class-name arm: pass 771's cell
copied as N/n01: golden `item` at dut.sv 13:8-13:15, ours spec.svh; with
§ respanClassArgFileFollows770v dut.sv (pair n01 / n02); n08 (a
compilation-unit class's function local) alike. h03 (the module variable,
Surelog's net reading: golden has no class_typespec there) moves the file of
an object golden lacks and the base has: neutral, kept as the residue it was.
The N cells with an out-of-body constructor crash Surelog in the elaborated
view (SURELOG_FAIL: n01 to n05; not evidence there).

## Law 1: § lvCaptureBodyUnboundParse770 (item 4)

Probe directories of passes 420, 454, 753, 755, 762 and 767 and their
verifiers, both views (1593 cells, multi-file cells with their files.lst):
byte-identical except r11u420 FN fn06, fn13, fn14 and v11u420 VF vf12 (to
STRICT_EQUAL), v11u454 VL vl10 (NOT_EQUAL to STRICT_NOTEQUAL `type`: the
removed bind of the body's `i` to the module's `logic_net i` is golden's
reading; the left `type` difference is the loop variable's typespec, golden's
logic_typespec from the module's `i`, a residue of the base), and the tools
cell v11u420 VF vf06 (the same removed bind; nearer), all in the parse view
only. The master's t03 converts in the parse view; its elaborated first
difference (work@leaf's vpiTaskFunc listing of `p::sum`) is the base's own
(bytes identical). Held-out L: l01 (two loop variables), l03 (the package
imported in the module) convert in the parse view; l02 (a task, a generate
net of the name) nearer; elaborated untouched.

## Law 2: § delayBodyCutsEagerBind770 (item 5)

The master's t02 converts in the parse view, elaborated the base's bytes.
Held-out M (both views): a fork join_none (m02), a class function's fork
join_none (m04), a parameterized class (m05), a static task (m06), a virtual
override (m07), a disable after a delayed fork branch (m08), a case item
under the delay (m09), a class in a module (m10) convert in the parse view; a
`for` under the delay (m01) and an intra-assignment delay (m03) are equal
before and after; elaborated all equal with the base's bytes.

## Slips (item 6)

The two hunks of src/UhdmExporter.cpp that a script wrote (law 1 in
pkgLateTsLoopVarCapture420's capture, law 4 at the end of exportDesign)
match the README; CLAUSES of the implementer: every named case exists and the
law index's `--check` reads it.

## `--parent 3` (item 7)

On 189 cells where uhdm-cmp reads the base equal (K, J, the implementer's
grid, the verifier's tests, N, L, M, both views) the `--parent 3` count
against golden is the same on base and verified: no rise.

## Fixes

| fix | switch | pair |
|---|---|---|
| § pkgTopTdVarDimSharedKind770v | R11V770_TDKIND_OFF | K k39 / k43 |
| § pkgTopTdVarDimWriter770v | R11V770_TDWRITER_OFF | K k23 / k23b |
| § pkgTopTdVarDimEndAsSetLoc770v | R11V770_TDENDLOC_OFF | K k33, k26 / k12; k41, k42 / k01 |
| § respanClassArgFileFollows770v | R11V770_CLASSARGFILE_OFF | N n01 / n02 |

Switch-off identity (127 cells, both views = 254): `R11U770_OFF=1` on the
verified binary = base bytes 254 of 254; `R11V770_OFF=1` = rebased bytes 254
of 254. Each switch alone moves only its cells: TDKIND t01, k39; TDWRITER k22,
k23, k35; TDENDLOC k26, k33, k41, k42; CLASSARGFILE n01, n08, h03.

## Residues

1. A variable of another package of the typedef (k19, k20): golden stretches.
2. A typedef of a typedef, a class typedef (k08, k09): golden stretches.
3. A program or interface importer (k21, k22, k35): our shared object stays
   at the package.
4. A dimension ending in a macro body (k44).
5. The stretched unlisted clone golden makes for a simple-type typedef
   (k03, k39, t01 byte_t/cnt_t): ours has none (the base's).
6. vl10 `type` (the loop variable's typespec), h03, the implementer's I and
   J residues.

## Surelog bugs

None confirmed. Surelog segfaults in the elaborated view on the N cells with
an out-of-body constructor (`function comp::new(); res#(...) x;
endfunction` in a package, a module that instantiates a class): the
implementer's F f01, f02 show the same; not reduced further here.

## Gate prediction (written before the gate)

Against the committed baselines (the pushed head 8bfe7ef4d3, one landing
behind): probe regressions=0; fresh rows: r11u768repro and v11u768repro (118,
the base's), r11u770repro (36), v11u770repro (32); conversions r11u420 FN
fn06, fn13, fn14 and v11u420 VF vf12; change v11u454 VL vl10. surelog,
uhdm2rtlil: no mover. svtests: the eight uvm_classes_2 rows convert (the
base moved them from DIFFERENT to STRICT_NOTEQUAL, this pass to EQUAL);
generated/tnoc/tnoc a CHANGE (the base's, as in the landing gate of 768).
Content scan: the UVM rows, the pass's cases and law 1's probe rows.

## Gate

One gate on the verified binary (every stage but downstream), exit 0:

- probe: regressions=0 conversions=6 changes=3 only-fresh=186
  only-committed=0. Fresh: 118 (r11u768repro, v11u768repro, the base's), 36
  (r11u770repro), 32 (v11u770repro). Conversions: r11u420repro FN fn06,
  fn13, fn14, v11u420repro VF vf12 (law 1, predicted); r11v77repro grid
  vh_arrelem and v11u293repro VH vh04_enum_elem, STRICT_NOTEQUAL `endline`
  to EQUAL (law 4, NOT predicted: a package array of an enum element read by
  an importer). Changes: v11u454repro VL vl10 NOT_EQUAL to STRICT_NOTEQUAL
  `type` (law 1, predicted); r11u226verify V v01_assoc_struct_unitcls
  (endline 5 objects + fullname 4 to fullname 4) and v11u219repro V
  v01_fixed_enum_arr (endline 18 + fullname 4 to fullname 4), law 4, NOT
  predicted: every `endline`/`endcol` difference gone, the base's four
  `fullname` differences unchanged, both views (base.bin against the
  verified binary, cell by cell).
- surelog: regressions=0 conversions=0 changes=0 (SimpleUVM, SeqDriver,
  MiniAmiq, ApbSlave, Scoreboard, BuildUVMPkg EQUAL in every mode they are
  gated in).
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=8 changes=0: the eight uvm_classes_2
  rows DIFFERENT to EQUAL (predicted; DIFFERENT to STRICT_NOTEQUAL is the
  base's pass 768). The predicted tnoc CHANGE did not show.

Content scan against the control sweep of the base (its own pass's rows that
read equal keep no database and are judged by the gate): 60573 pairs with
different bytes, 60348 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (r11u123canon t07,
generated/tnoc/tnoc), 68 ONLY_SWEEP (the pass's new cases), content moved 155:

- probe (9): exactly the nine gate movers above, each judged against golden
  above (all to golden or nearer).
- svtests (146), all UVM rows (the 156-row table; the ten rows not listed
  are the eight converted ones and the two equal before and after):
  123 STRICT_NOTEQUAL `endline`: `uvm_pkg::uvm_core_state` 693:1-704:18 to
  693:1-714:35 at the listings an importer reaches (law 4, golden's span
  there; on urandom_1 the moved records also carry law 3's file moves);
  20 STRICT_NOTEQUAL `file` (generated/uvm-examples): the `int` argument of
  `uvm_resource#(int)` at 53:17-53:20 from uvm_resource_specializations.svh
  to uvm_resource_defines.svh (law 3; golden: uvm_overriding has 42 records
  there, all uvm_resource_defines.svh; control 15 + 15, verified 30
  defines.svh; the count is the base's own); 3 NOT_EQUAL (16.2--assert-uvm,
  16.2--assume-uvm, uvm_priority_grab_lock): the `decompile` heads left, the
  first difference now pass 769's and a user package's (the table's movers).

## Landing check (master, land-change 1a)

The verified patch stands on the head it was verified on (the
verifier's base had the head's sources); the two sources equal the
verifier's tree byte for byte. On the landing binary, against the
landing binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 68 equal cases of this pass (implementer's 36, verifier's
  32; six of them with an include file beside `dut.sv`): the
  landing binary gives the verified binary's bytes on every one in
  both modes; all read STRICT_EQUAL in the parse view (the view the
  gate reads) and 67 elaborated; E e10 fails uhdm-cmp elaborated
  with the head's bytes (law 1 abstains in that view).
- Four held-out cells of the master, `landing/z01` to `z04`. z02
  (an in-body class task with calls and conditions under `#`,
  `wait`, an event control, `repeat`, `while`, `case` and a fork)
  and z03 (package loops whose variables are named like ports, nets
  and variables of the design) read STRICT_EQUAL in the parse view
  (uhdm-cmp failed on the head); elaborated they keep the head's
  bytes (z02 STRICT_EQUAL, z03 not equal). z01 (package typedefs of
  four kinds with dimensioned package variables, two packages)
  stays not equal and moves nearer golden in both views (order-free
  distance 129 to 71). z04 (specializations first spelled in an
  included file and used in two modules; `t04_pkg.svh` beside it)
  moves only `file` fields the dump does not print; the verifier
  read them: every moved record goes from the include to golden's
  file. No cell holds a key above golden's and the control's count,
  none loses a golden object.
- 65 further held-out cells of passes 745 to 768 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary: exit 0, `regressions=0` on all
five stages. sv-tests: the eight uvm_classes_2 rows convert from
STRICT_NOTEQUAL to EQUAL (eight baseline lines promoted; 1806 of
1959 rows both tools compile). Probe: six conversions (r11u420repro
FN fn06, fn13, fn14 and v11u420repro VF vf12 by law 1; r11v77repro
vh_arrelem and v11u293repro VH vh04_enum_elem, STRICT_NOTEQUAL
`endline`, by law 4) and three changes toward golden (v11u454repro
VL vl10 from failing uhdm-cmp to STRICT_NOTEQUAL `type`;
r11u226verify V v01_assoc_struct_unitcls and v11u219repro V
v01_fixed_enum_arr lose every `endline` difference and keep the
head's four `fullname` ones); the 68 new cases read EQUAL. No suite
row changes its status. The sv-tests tnoc row read TIMEOUT beside
three builds; run alone on the same binary it takes 82 s and writes
a database of the control's size, so its baseline row stays.
Content scan against the control sweep of the head: outside the
new cases, the nine probe movers above and 146 UVM rows of
sv-tests, as the verifier read them (123 move the end of
`uvm_core_state` to golden's 714:35, 20 move the file of a
re-located type argument to golden's, 3 leave a `decompile` head);
seven sv-tests rows differ in one byte, a digit of the sweep's work
directory in a stored path. No equal row's content moved away from
golden.
