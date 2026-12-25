# Pass 831, verifier (v11u831repro)

Verdict on elabPropCycleAnyStart831: **ACCEPT-WITH-FIX**. The delivered
law left our binary dying (SIGSEGV, the same recursion of UHDM's
`propagateParamAssign`) on 18 legal sources of the attack grid, and it
changed the elaborated database of 2 legal sources where the base did not
die, both of them STRICT_EQUAL to Surelog's elaborated golden on the base.
Two fixes of the verifier, under `R11V831_OFF` and each under its own
switch:

| law | switch | what |
|---|---|---|
| § elabCycleModScope831v | `R11V831_MODSCOPE_OFF` | a class_var is a start when its own parent chain reaches a module, interface or program before a package or the design (class_defns, subroutines and blocks between): the members of a class declared in a module (walked by `VpiListener::listenInstance_`), and the locals of a task, function, begin, named begin, fork or always of a definition (cloned into each instance and walked there). A ref_obj inside a method of such a class counts for the name match too. |
| § elabCycleMemberPath831v | `R11V831_MEMBERPATH_OFF` | the name match takes only a ref_obj that is a LATER element of a hier_path (`dut.w`, `q[0].w`, `dut.w.v`, `dut.m_imp`); a plain read of a net or local of the same name (`me`, `w`) is no start. |

Mechanism or site: still a start set (now two families, stated once:
"a class_var in a module's scope, or a class member named as a later
element of a module's hier_path"); no exporter-side guard can be stated
without one while `ElaboratorListener` is `final` and
`propagateParamAssign` is a static function (section 3).

Base: the pushed head dada99edf1 (passes up to 830 and the nested
corpora). The master moved the implementer's patch onto it; the last line
of prep831.log was `rc=0` and the tree's build equalled rebased.bin
(md5 44c99c14...). No merge repair. Verified binary md5
5214ea2812554602d0c0139821cb426d.

## 1. The merge (item 1)

The pass's 8 gate cases, its 3 evidence cells and t29, four views each
(parse and elaborated, with and without `--single-unit`), pristine.bin,
rebased.bin and rebased.bin with `R11U831_ELABCYCLEANY_OFF=1`: every
number of the implementer reproduces.

- Parse views: one md5 per cell across all three binaries (48 of 48).
- Elaborated views: s06 s07 s09 s12 s13 s15 s16 die on the base (rc -11)
  and exit 0 with the pass; s10 s11 s14 s08 t29 keep the base's md5.
  With the switch off, every cell is the base's md5 or the base's death.
- Verified binary: the same table; with `R11V831_MODSCOPE_OFF=1
  R11V831_MEMBERPATH_OFF=1` it gives rebased.bin's md5 on every cell
  (s09 included: with the verifier's fixes on, s09 is a start by its scope
  instead of its name, same bytes).
- Scoreboard, default mode, elaborated view (the row's own command line,
  12 GB address-space cap, one run at a time): base rc -11; verified rc 0
  (md5 f35bed96...); `R11U831_ELABCYCLEANY_OFF=1` rc -11; the verifier's
  two switches set: rc 0, the same md5.

## 2. The match by name (item 2): false negatives and false positives

Grid: tools/probe/v11u831repro/cases/{A,C,F} and the cells moved to
tests/probe/v11u831repro/cases/{A,C,F}; 67 cells, four views each, every
cell run on pristine.bin, rebased.bin, the verified binary and the
verified binary with each switch (`cmp3.py`, scratch). The template is a
list node `D` (`D next`), a parameterized `W #(type T = int)` holding a
`D`, and a holder; the axes are where the cyclic object is declared and
how it is read, and the form of the cycle (C: mutual pair, `extends`,
type argument, typedef'd class, queue / dynamic / associative array of
the node, a class holding its own specialization, a value parameter).

False negatives of the delivered law (base dies, rebased.bin still dies,
the verified binary exits 0); every one is legal SystemVerilog
that slang accepts:

| cell | where the class_var stands |
|---|---|
| a01 a41 | a task's local, automatic and static, never read |
| a30 | a function's local |
| a03 a25 a26 | a local of an initial begin, a named begin, an always |
| a18 | a local of a fork's begin |
| a27 | a task's local in an interface |
| a28 | an initial's local in a child instance |
| a37 | an initial's local in a module bound with `bind` |
| a05 a32 a35 | a member of a class declared in a module (read in its method, never read, read through a hierarchical name in a module class's method) |
| a42 a43 | a local of a method of a class declared in a module (plain, in a begin); measured after the gate, STRICT_EQUAL parse views, kept under tools/probe |
| c01_tl c04_tl c08_tl | a task local with a mutual pair, a typedef'd node, a class holding its own specialization |

18 sources, 36 elaborated runs (rebased.bin on a35, a37, a41, a42, a43 measured as
the verified binary with both verifier switches set, which is
rebased.bin's md5 on every other cell).

Surelog `-elabuhdm` on these: on a01 a03 c01_tl Surelog exits 0 and writes
a database (our parse view there is CMP_FAIL for an older cause: the
class-typed local of a subroutine or block); on a32 Surelog dies
(rc 139) like ours did.

False positives of the delivered law (base exits 0, rebased.bin changes
the elaborated bytes), 2 cells, 4 views:

| cell | the twin | base vs golden (elaborated) | rebased.bin vs golden | verified |
|---|---|---|---|---|
| F/f01_t29_net_me | t29's registry and a net `int me` in the module | STRICT_EQUAL (164 objects) | CMP_FAIL (the clones of `this_type` lose their param_assign) | base's md5, STRICT_EQUAL |
| F/f02_t29_tasklocal_me | t29's registry and a task's `int me` | STRICT_EQUAL (173 objects) | CMP_FAIL | base's md5, STRICT_EQUAL |

Name-matched starts that hide a vector without changing a byte (base exits
0, nothing cloned): a13 (virtual interface), a14 (interface instance), a15
(generate block), s14 (the implementer's interface case), y01, y02;
modscope-only starts of that kind: a20 (program), a29 (generate-if),
a38 (generate-for). Each keeps the base's md5 in both elaborated views.

Not reached by the listener (base and every binary exit 0, the same
bytes, no start): a02 (function argument), a04 (return type), a09
(package variable), a16 (`this.`), a19 (task in a generate-for), a21
(`randomize() with`), a22 (`find_first_index with`), a23 (method call on
the member), a31 (class in an interface), a33 (package task's local),
a34 (static member `S::w`), a36 ($unit function), a44 (a local of a
parameterized class's static function called from a module), a45 (a
`$unit` class's method local, inherited by a module class), c02 c03 c05
c06 c07 c09.

### The verified binary on the grid

Every cell in every view exits 0 or is rejected by slang exactly where
the base is; every cell where the base wrote a database keeps the base's
md5 (both elaborated views); the parse views keep the base's md5 on all
67 cells (pn=SAME on every prun line).

### Switch-off identity (verified binary, 71 cells of section 1 and 2 plus
the pairs, elaborated views)

- `R11U831_ELABCYCLEANY_OFF=1`: the base's md5 or the base's death, every
  cell.
- `R11V831_MODSCOPE_OFF=1 R11V831_MEMBERPATH_OFF=1`: rebased.bin's md5 or
  rebased.bin's death, every cell.
- `R11V831_MODSCOPE_OFF=1` alone: the modscope cells die again;
  `R11V831_MEMBERPATH_OFF=1` alone: f01 f02 take rebased.bin's bytes.

## 3. Mechanism or site (item 3)

The recursion is UHDM's: `enterVariables` hands every param_assign of an
entered class_var's class_typespec to `propagateParamAssign`, which has no
visited set. `ElaboratorListener` is declared `final` and is a member
object of `ElaboratorContext`; `propagateParamAssign` is `static`. The
exporter cannot intercept the entry, so it can only change what the walk
reads, before `listenDesigns`:

- the class_typespec's `Param_assigns` (what 793 and 831 hide): read also
  by `class_typespec::DeepCopy` (generated class_typespec.cpp:158), so a
  vector hidden on a typespec the listener clones but never propagates
  changes the clones. That is why the plain form ("every class_var")
  changed t29: hiding is too coarse there, t29 does not need the vector
  hidden (the base exits 0) and golden wants it shown: on f01 and f02 the
  base's elaborated database is STRICT_EQUAL to Surelog's, and the
  hidden vector makes it CMP_FAIL.
- the revisited node instead (cut the cycle where the walk would come
  back): in s06 the revisited node is the non-parameterized `D`
  (`D::next`, a class_typespec without param_assigns). Its `Typespec`, its
  class_defn's `Variables` and its typespec's `Class_defn` are all read by
  the listener as well (enterVariables deep-clones the class_var's
  ref_typespec; method and member binding reads `Class_defn` and
  `Variables`), so cutting any of them changes bytes where the class is
  read and the base does not die (`dut.d.next`). No single node is read
  by the recursion alone.

So the guard stays a start set. The verified form states it once: a
class_var the listener can enter is one in a module's scope (§
elabCycleModScope831v) or a class member named as a later element of a
hier_path in a module's scope (§ elabCycleMemberPath831v and the
implementer's match). Within that set only what 793 hides is hidden.
The residue: a class member reached by the listener in a way that is not a
hier_path element of its name would still die; no such form was found
(section 2: hier_path, select of an array and a queue of objects, method
prefix, `$unit` variable, port connection, always_comb, `super.`, an
assignment's left side, generate-for, three instances, a module class's
method). An exact guard needs the
listener's own reachability: only a run of the unguarded elaboration can
tell (for example a forked dry run of `listenDesigns`, re-run with the
guard when the child dies); that costs a second elaboration and is not
landed here.

On the implementer's 82 firing runs (section 5) the verified form keeps
the base's bytes on all 77 probe cells (both elaborated views) and on the
suite rows.

## 4. The runs that were not made (item 4)

(i) The 924 nested tests of uhdm2rtlil, both modes, both views (the
gate's command line from control/base830, `--elabuhdm` added for the
elaborated view): 3696 runs on pristine.bin and on the verified binary.

| view | runs | rc 0 | rc 3 (slang rejects) | rc 4 | rc -11 |
|---|---|---|---|---|---|
| parse | 1848 | 1748 | 96 | 4 | 0 |
| elaborated | 1848 | 1746 | 98 | 2 | 2 |

Every run gives the base's exit status and md5. The two deaths are one
source in both modes, slang_issues/issue_1126_request_for_sign_compare_and_useless_v1
(`--elabuhdm`), on the base and on the pass alike: a DIFFERENT crash, not
this recursion: `UHDM::ExprEval::reduceExpr` <-
`UhdmAdjuster::updateParentWithReducedExpression` <-
`listenSys_func_call` <- `listenInteger_typespec` <- `listenRef_typespec`
<- `listenOperation` <- `listenAssignment` (the UhdmAdjuster pass after
elaboration). Minimal source (scratch i1126/r2.sv):

    module top(output logic [63:0] o);
      logic [1:0][31:0] a;
      for (genvar i = 0; i < 2; i++) begin
        always_comb a[i] = $bits(a[i])'(i);
      end
      assign o = a;
    endmodule

Without the generate loop (`a[0] = $bits(a[0])'(1)`) and with a plain
vector it exits 0. Surelog `-elabuhdm` writes a database there (rc 0).
It is left to its own pass (it is not the guard's walk).

The sanitizer build was not rebuilt on this base (the time went to the
grid; the implementer's sanitizer binary is of the older base).

(ii) The UVM rows of sv-tests in the elaborated view: see the table
section "UVM rows" below.

## 5. Byte identity (item 5)

The implementer's 82 firing runs: 77 probe cells (tests/probe/r11u271repro
t29 and tools/probe r11u760 r11u770 r11u771 r11u783 v11u760 v11u769
v11u770 v11u771 v11u793), each in both elaborated views (154 runs), on
pristine.bin, the verified binary, the verified binary with
`R11U831_ELABCYCLEANY_OFF=1` and with the verifier's two switches:
154 of 154 keep the base's md5 on every binary. The five suite rows:
Scoreboard (above); MiniAmiq default: rc 3 on every binary at the 12 GB
cap (a memory refusal, as the implementer's). SeqDriver and the testflags
rows: see "UVM rows".

The probe cells added since the implementer's base (passes 826, 828, 830:
465 cells, both elaborated views, 930 runs): the base's exit status and md5
on every run (924 rc 0, 6 rc 3 the uninstantiated cells u01 u02 u03).

## 6. The master's held-out cells (item 6)

y01, y02, y03, four views each, pristine.bin and the verified binary:
every run rc 0; parse and elaborated md5 equal to the base's on all 12
runs. The trace fires on y01 (`q`) and y02 (`s`), the implementer's name
match; nothing is cloned there, so the bytes stay the base's.

## 7. Gate

Prediction (written before the gate): probe `regressions=0`,
`conversions=0`, `changes=0`, `only-fresh=28` (the 8 r11u831 cases and the
20 cases under tests/probe/v11u831repro, all EQUAL); surelog,
uhdm2rtlil, svtests `regressions=0 conversions=0 changes=0`. Content scan
against control/base830: the 28 new cases (ONLY_SWEEP) and nothing else.

Gate on verified.bin (md5 5214ea28...), every stage but downstream,
exit 0:

| stage | line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=28 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` (BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1) |

No SLANG_CRASH row. The movers match the prediction.

Content scan against control/base830 (strict comparator strictcmp.bin):
72713 pairs; 72683 STRICT_EQUAL, 28 ONLY_SWEEP (the 8 r11u831 cases and
the 20 v11u831 cases), 2 RAW_STRICT_EQUAL (probe t07 and sv-tests tnoc,
the known pair); nothing else. No uhdm2rtlil row moved bytes.

## UVM rows (item 4 ii)

The verified binary, `--elabuhdm`, one run at a time, a 12 GB
address-space cap, the 136 rows the implementer did not run first
(generated and testbenches before chapter-18): 25 rows in the time the
gate's queue left.

| result | rows |
|---|---|
| rc 0 | 1 (uvm-examples/apb_protocol_monitor, 689 MB) |
| rc 3 at the cap (about 9 or 11 GB resident, a memory refusal; not measured) | 16 |
| rc 3 / rc 2, slang rejects (BOTH_REJECT or SURELOG_ONLY in the control) | 8 |
| a death by signal | 0 |

The trace fired on one row: uvm-examples/uvm_ac_config_db
(§ elabCycleModScope831v, `__tmp_rsrc__`, the local of UVM's
`uvm_resource_read` macro, here in methods of `sfr_master_concrete`, a
class declared in the module `sfr_master_bfm`). Its elaborated view is
not measurable here: at a 22 GB cap pristine.bin and the verified binary
both end rc 3 (memory), and the third run (switch off) was killed by
signal 9 (the machine's memory); no further run was made. The other
148 UVM rows were not run.

## Residues

- The locals family (a01 a03 a18 a25 a26 a27 a28 a30 a37 a41 c01_tl
  c04_tl c08_tl): our parse view is CMP_FAIL against golden for an older
  cause (a class-typed local), and Surelog writes an elaborated database
  there while ours died; with the pass ours exits 0 and stays CMP_FAIL in
  the elaborated view. Kept under tools/probe/v11u831repro/cases/A and C.
  The first difference (a01, both views): our local's class_typespec `W`
  carries a `type_parameter W.T` and a `param_assign` that golden's does
  not write; golden's walk has no param_assign to propagate, which is why
  Surelog does not recurse there and ours did.
- issue_1126 (section 4): a second crash of the elaborated view, its own
  pass.

## Slips

- One `rm -f` of a file I had just written was chained in a compound
  command (my own case directory, literal relative path); no other file
  was touched.
- c01_mutual_hm/tl were edited with `sed -i` (a `typedef class B;` line
  added) instead of the Edit tool.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which holds passes 835 and 836
since the verifier's base (the pass edits uhdm_main.cpp only, the merge
was clean, the lines it adds are exactly the verifier's). The tree's
build is the landing binary. Base binary: the build of the head before
the pass.

- Exit status in the elaborated view, the pass's own 86 single-file
  cells (28 gate cases and 58 evidence cells), with and without
  `--single-unit`: the base binary dies on 39 of them (SIGSEGV), the
  landing binary on none. All 172 runs exit 0.
- Parse view, the same cells: every one keeps the base's bytes.
- Elaborated view, the 55 cells Surelog writes an elaborated database
  for (it dies itself on the other 31): 41 keep the base's bytes. 14
  had no database on the base and have one now. They are not equal to
  golden's elaborated database, for the older cause the verifier names
  (the class typespec of a local writes a type parameter and a
  parameter assignment golden does not).
- 202 held-out cells of earlier landings (200 with a database in the
  elaborated view, as on the base): every one keeps the base's bytes in
  both views.
- The three cells written for this pass before the verifier's report
  (`landing/z01` to `z03`: class cycles read through the hierarchy, in
  three shapes) exit 0 on the base and on the landing binary in both
  views and keep the base's bytes. They did not reach the deaths the
  verifier's grid found.
- Cells right before and wrong after: 0.

### The landing gate

The full gate on the landing binary exits 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=28
  only-committed=0`: the pass's 28 cases, all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`.
- downstream: `regressions=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The csvs of the four suite stages are byte-equal to the baselines. The
content scan against the sweep of the base lists the 28 fresh cases and
no other row: no database of the gate's views moves. The pass acts in
the elaborated view, which the gate does not run. Its measure there is
the exit status of the cells above.
