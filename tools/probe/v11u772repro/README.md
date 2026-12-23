# Pass 772, verifier (v11u772): verdicts per law

Base: the local commit dcec06b252 (the pushed head f4658db2f plus pass 770
as verified, since landed, plus pass 769 as delivered). The implementer's
patch was moved onto it by the master and built (rebased binary); the base
binary was built from exactly the base commit. Cells run with both binaries
against golden in both views (default and `-elabuhdm` / `--elabuhdm`), both
comparators, and judged by object identity: every reached object by kind,
name, line and parent kind, golden / base / patched, and the objects each
law writes.

| Law | Switch | Verdict | What the verifier changed |
|---|---|---|---|
| § importCloneEvalLocalArgTs772 | `R11U772_CLONEEVALLOCAL_OFF` | ACCEPT | nothing in code; a minimal importer pair (q01/q02) and a held-out grid J |
| § caseItemLateAnyInit772 | `R11U772_CILATEANYINIT_OFF` | ACCEPT | nothing in code; held-out grid L |
| § clsArrTdLocalCloneUnsupported772 | `R11U772_CLSARRTDLOCAL_OFF` | ACCEPT-WITH-FIX | its switch now covers the bare spelling only (it also turned the scoped law off); two clauses corrected: a formal is not a boundary of golden |
| § clsScopedArrTdLocalCloneUnsupported772 | `R11U772_CLSSCOPEDARRTDLOCAL_OFF` | ACCEPT | nothing in code (its placeholders no longer vanish with law 3's switch) |

## The fix (src/TaskFuncEmit.cpp, `clsArrTdLocalCloneUnsup772`)

The implementer's function read `lawOn(772, "R11U772_CLSARRTDLOCAL_OFF")`
after both spellings, so setting law 3's switch also took law 4's
placeholders away (measured: rebased binary with that switch alone gives the
base's bytes on all 9 S cells, both views). The read moved into the
bare-name branch. With no switch the bytes are the rebased binary's on all
112 cells of the implementer's and the verifier's grids, both views (224 of
224 byte-identical); with law 3's switch alone the scoped placeholders stay
(6 S cells, 12 runs, move against the base); with law 4's switch alone the S
cells give the base's bytes; with all four switches, and with
`R11U772_OFF=1`, every cell gives the base's bytes (224 of 224).

## The master's held-out y02 (item 4's first case): no break

The four keys below golden's count (`range` 4:24, its two `constant`s and
the element `ref_typespec` under `array_typespec list_t`, and `int_typespec`
4:13 under a ref_typespec) are the children of ONE golden object neither the
base nor the patched binary writes: a parentless `array_typespec list_t`
whose `vpiTypedefAlias` is a ref_typespec (`list_t`) to itself, which golden
writes for the in-body method's `list_t here;`. Cells, one declaration
removed at a time (tools/probe/v11u772repro/cases/Y):

| cell | golden / base / patched: `array_typespec list_t` ^- | ^ref_typespec | `range` under it | the element ref_typespec |
|---|---|---|---|---|
| y02_full | 1 / 0 / 0 | 0 / 2 / 0 | 2 / 3 / 1 | 3 / 3 / 1 |
| y02_nohere (no `list_t here`) | 0 / 0 / 0 | 0 / 2 / 0 | 1 / 3 / 1 | 1 / 3 / 1 |
| y02_nolq (no `list_t lq` in `ph::g`) | 1 / 0 / 0 | 0 / 0 / 0 | 2 / 1 / 1 | 3 / 1 / 1 |

(default view; the elaborated view reads the same with one more of each
under the class.) Without the in-body local golden's keys equal the
patched binary's exactly; without the out-of-body local the base's surplus
is gone. So the base's surplus (two `array_typespec list_t` copies under the
ref_typespecs of the importer's copies of `lq`, where golden writes the
placeholders the law now writes: `unsupported_typespec list_t` 20:5, 4 / 0
/ 4) happened to share keys with the children of golden's alias object. The
law removes no object golden has: the alias object is missing in the base
too (a base residue of the in-body local, not this pass's ground). The
placeholder counts per copy and per local equal golden's on every key of the
cell (`edges_t` 19:5, `list_t` 20:5, `fix_t` 29:7, `ph::list_t` 30:7,
`ph::edges_t` 36:5, `ph::fix_t` 37:5: 4/0/4 or 2/0/2). The formal
`ph::list_t formal` of `hop::g` stays the base's residue (golden
`unsupported_typespec ph::list_t` 35:23-35:27 under a ref_typespec, ours
`list_t` 35:23-35:33 parentless, before and after).

## The master's y01 (law 1) and y03 (law 2)

y01: `retval` (the DPI output of `rm`, called by `im` in a top-level return)
carries golden's stamps in every copy: 5 / 1 / 5 default, 11 / 4 / 11
elaborated. Still bare: `q` and `w` (golden 5 and 11 each), the output and
ref of the plain function `px`, called in an `if` of `rp`, which `ip`
reaches nested in `&&` in its return: the home's own listing is bare too,
so this is § 614's fence, not the copy law's (residue J/j05 shows the plain
function's output where § 614's predicate does hold: stamped). `other` (the
inout of `cv`, called in a statement) and the class method's `loc`: golden
writes no stamp, nor do we. `e`: 10 / 15 / 15, the base's surplus.

y03: nearer in both views (missing 909 to 898, 741 to 730), nothing above
golden: the stamped items are A, B, C of the package class and the module
function; the cell stops at the base's head (a `constant` 16:9 under the
param_assign of A).

## Grids (scratch, both views)

The implementer's 57 cells: 38 STRICT_EQUAL in both views as claimed; no
cell with an object above golden's and the base's count; every moved
residue cell (a11, a13, a14, i10, k10, k11, r01, s08) has fewer objects
beyond golden and fewer of golden's missing.

Held-out grid H (laws 3, 4: 20 cells), J (law 1: 9), L (law 2: 14 with
y03), Q (minimal pairs: 6), Y (y02 decomposition: 6). Axes and what each
cell flips: a function-local typedef (h01), a package-scoped typedef
(h02), an inherited typedef written bare (h03), a parameterized owner bare
(h04) and scoped `ph#(int)::td` (h05), a nested class scope (h06), a
return type (h07), a property (h08), a static local (h09), struct, enum,
class-handle and packed-vector targets (h10 to h13), a re-exporting
importer (h15), an interface importer (h16), two declarations and a list
(h17), an initializer (h18), a block local in a loop (h19), an explicit
import item (h20), a `$unit` import (h22); law 1: `$unit`, interface and
program importers (j01 to j03), an inout DPI formal (j04), a plain
function's output (j05), an initialized local (j07), automatic functions
(j08), a class method of the home as caller (j10), a module's class as
caller (j11); law 2: casex, case inside, an expression item, another
package's typedef, a packed struct typedef, a localparam, a module
parameter overridden at an instance, a task, $bits, a cast, an unsized
fill, a negative signed value, a package function call.

| law | cells where golden shows the behaviour | reproduced | converted to STRICT_EQUAL (both views) |
|---|---|---|---|
| 1 | j04, j05, j08, j11, q01, y01 | 6 (j05 stops at § 614's fence elsewhere) | j04, j08, j11, q01 |
| 2 | l01, l04, l06, l08, l11, l12, l13, l14, l16, y03 | 10 (l04, l12, l16, y03 stop at base heads) | l01, l06, l08, l11, l13, l14 |
| 3 | h03, h04, h09, h15, h17, h18, h19, q03, q05, y02 | 10 | h03, h04, h09, h15, h17, h18, h19, q03 |
| 4 | h05, h06 (golden writes `ph::edges_t`, `ou::edges_t`) | 0: abstains, base residues | none |

Also: law 2 converts two residues of § 619's verifier,
tools/probe/v11u619repro/cases/K/k37_class_method_case and k38_typedef_typed_ref
(STRICT_EQUAL in both views, nothing above golden).

h08 (a property) is not evidence in the elaborated view (Surelog
`ERR:UH0725` on `m.num`); its default view is equal before and after.

No cell of any grid has an object (kind, name, parent kind) above both
golden's and the base's count; no new unreached object; every binary's exit
status 0 on every cell. `--parent 3` (item 7): on the 59 cells whose base
database passes uhdm-cmp the patched count equals the base's on every one;
on the converted cells the remaining parent differences are base constants
(an assignment's right side), not an object a law writes.

Neighbour probe directories byte for byte, base against rebased, both views
(item 3; 1616 cells: r11u/v11u 116, 166mac, 198, 241, 423, 614, 619, 747,
768 under tests/probe and tools/probe): 3220 runs identical; 4 cells exit 3
in both binaries (slang rejects them: no database); the only movers are the
two § 619 residues above, toward golden.

## Item 5: the next cause (cells r11u772repro N n01 to n03)

None of the four laws writes an object that differs there: n01 and n02 are
byte-identical between base and patched in both views.

## Item 6: slips and the clause tables

The verifier ran the UVM rows through the harness under the sweep lock
(the harness reads the main checkout's corpus as every sweep does); a
worktree-source run of uvm_ac_config_db put the head at a `__FILE__`
string constant (the path differs from golden's), so rows are only
comparable on the main checkout's sources. CLAUSES of the implementer:
every case it names exists; 16 of its 28 B pairs differ in more than the
named property (2 to 23 diff lines); the verifier's minimal pairs for the
importer clauses are q01/q02 (law 1) and q03/q04 (law 3); the two clauses
"a formal of an array typedef keeps it" were wrong (golden writes the
placeholder for the formal as well: a10, two under a ref_typespec; the
base writes both parentless) and are corrected in place.

## Residues (tools/probe/v11u772repro/cases)

Ranked by reach: § 614's fence (y01 q, w; j05); a formal typed by a scoped
class array typedef (y02 formal: name and span); scoped spellings with a
parameterized owner or a nested scope (h05, h06: golden writes the
placeholder, the base writes another shape, the law abstains); a
function-local array typedef (h01) and an enum typedef (h11) in a copy:
golden's placeholder under a ref_typespec, the base half parentless; the
package-scoped typedef (h02); the array-typed return (h07, elaborated
type); the scalar class typedef's parentless half (q06, § 198's); l04, l12,
l16 (base heads before the stamped item); l05, l07 (not the law's path);
h22 and j03 (base heads, no copy).

No Surelog bug found.

## Prediction of the gate's movers (written before the gate)

Base movers (passes 770 and 769, not this pass): probe: the cases of
r11u770repro, v11u770repro and r11u769repro fresh; r11u420repro FN fn06,
fn13, fn14, v11u420repro VF vf12, r11v77repro vh_arrelem, v11u293repro
vh04_enum_elem converting; v11u454repro VL vl10, r11u226verify
v01_assoc_struct_unitcls, v11u219repro v01_fixed_enum_arr changing;
svtests: the eight uvm_classes_2 rows to EQUAL, about 117 rows DIFFERENT
to STRICT_NOTEQUAL.
This pass: probe: the 38 r11u772repro cases and the 31 v11u772repro cases
fresh and EQUAL; svtests: the 8 packet rows (generated/easyUVM/top and the
seven testbenches/uvm_* rows) DIFFERENT to STRICT_NOTEQUAL; surelog and
uhdm2rtlil: no mover.

## Gate and content scan

Gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, through the sweep lock), exit status 0:

- probe: `regressions=0 conversions=6 changes=3 only-fresh=162` (the six
  conversions and three changes are pass 770's nine, as predicted; fresh:
  38 r11u772repro and 31 v11u772repro, all EQUAL, beside the base's
  r11u769repro 25, r11u770repro 36, v11u770repro 32, all EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`; SimpleUVM, SeqDriver,
  MiniAmiq, ApbSlave and BuildUVMPkg in both modes and Scoreboard default
  read strict equal (Scoreboard testflags is slang's reject, as committed).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=133 changes=0`: against the committed
  baseline 125 DIFFERENT to STRICT_NOTEQUAL and the eight uvm_classes_2
  rows STRICT_NOTEQUAL to EQUAL (pass 770). Against a sweep of the base
  binary over the 156 UVM rows with a golden (the same harness, the same
  corpus) the only movers are this pass's 8 packet rows
  (generated/easyUVM/top and testbenches uvm_agent_active,
  uvm_agent_passive, uvm_driver_sequencer_env, uvm_monitor_env,
  uvm_scoreboard_env, uvm_scoreboard_monitor_agent_env,
  uvm_scoreboard_monitor_env), DIFFERENT to STRICT_NOTEQUAL. Movers =
  prediction.

Content scan of the gate against control/base770 (the head with 770 and
without 769; the brief's control/base768 was replaced by the master's
newer one), strict comparator strictcmp.bin: 60667 pairs with different
bytes, 60425 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (probe t07 and the tnoc row,
read so in every scan), 94 ONLY_SWEEP (the fresh rows of 772 and 769), 146
NOT_EQUAL, all UVM rows of sv-tests:
- 117 are pass 769's: base binary's database against the gate's, strict
  comparator `--canon-fullname 2`: STRICT_EQUAL on all 117.
- 8 are this pass's packet rows (gate conversions).
- 21 are open rows (DIFFERENT before and after) whose content this pass
  moved: the 10 retval rows (head moves from `ref_typespec
  (<pkg>::uvm_re_match::retval)` to the next cause, `constant` at
  uvm_component.svh 3426:48) and 11 rows whose head stands (10 at
  `class_typespec (uvm_resource)` 53:3, pass 771's ground, and
  uvm_param_vif_config_db at its `package uvm_pkg` head). Direction, all
  objects by key golden / base / patched: every one of the 21 moves toward
  golden (order-free key distance, e.g. uvm_ac_config_db 241 to 87,
  uvm_test_init 1091 to 457, uvm_many_to_one 625 to 231) with no key above
  both golden's and the base's count. On each, 19 of the 21 moved keys move
  toward; the two others (`constant` 0:0 under an operation and under a
  range) fall because the pass removes exactly the subtrees of the base's
  `array_typespec` copies under ref_typespecs (uvm_ac_config_db: 20
  `edges_t` and 4 `optional_keys` copies, golden 0: 24 ranges, 24 range
  constants, 20 operations with their 20 operand constants and 20 `ref_obj
  uvm_phase`), whose keys had masked the base's deficit in the 9
  `edges_t` array_typespecs golden and we both keep (the same mechanism as
  y02). The packet rows: law 2's stamps of the `uvm_field_flag_t` case
  items, 6 keys, all toward (easyUVM/top 16696 to 16646).
- No suite row (surelog, uhdm2rtlil) and no committed probe row moved.

The uhdm2rtlil rows: none moved in bytes of content, so no downstream
verdict can move.

The 17 target rows (first divergence, base / verified): 9 retval rows of the
brief plus uvm_priority_grab_lock (10 on this base): `ref_typespec
(<pkg>::uvm_re_match::retval)` / `constant` 3426:48 (cause 5, not this
pass's); 8 packet rows: `ref_typespec (work@packet_out / packet_in)` /
uhdm-cmp equal, strict `depth` at `class_var __tmp_rsrc__`
uvm_resource_defines.svh 53:34 (pass 771's).

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds pass 769 as
verified (the verifier's base held it as delivered); no conflict,
the line counts of the four sources equal the patch's and each
source's change equals the verifier's tree line for line. On the
landing binary, against the landing binary of the head, both
modes, every run of our binary exits 0 and no Surelog log of a
cell holds an error:

- The 69 equal cases of this pass (implementer's 38, verifier's
  31): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Three held-out cells of the master, `landing/z01` to `z03`. z01
  (two DPI imports and a plain function with output, inout and ref
  formals, two importing packages in a chain) stays not equal and
  moves a little nearer golden (order-free distance 599 to 571
  parse, 729 to 680 elaborated). z03 (case items of package
  parameters typed by package typedefs) moves a little nearer
  (5667 to 5597, 4635 to 4565). z02 (array-typedef locals of
  out-of-body methods, bare and scoped, with an importing package)
  moves much nearer (516 to 142, 612 to 190; objects beyond golden
  86 to 31) and four keys of the queue typedef `list_t` (line 4)
  fall below golden's count where the head stood above it: the
  verifier read them (above, "y02"): they are the children of ONE
  golden object neither binary writes (a parentless
  `array_typespec list_t` for the in-body method's local); the
  head's surplus copies at the importer's locals shared its keys,
  and the pass replaces exactly those copies by the placeholders
  golden has there. A named residue: no object of golden's is
  removed.
- 71 further held-out cells of passes 745 to 770 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

The full gate on the landing binary exits 0 with no regression in
any stage: probe (the 69 cases of this pass as fresh rows, all
EQUAL), surelog, uhdm2rtlil, downstream, svtests. In the sv-tests
stage the 8 packet rows move from DIFFERENT to STRICT_NOTEQUAL
(they pass `uhdm-cmp`); the `tnoc` row read TIMEOUT beside builds
(machine noise; its baseline row stays). Content scan against the
head's sweep: beside the 69 fresh cases, content moved in 29 open
UVM rows of sv-tests and nowhere else: the 8 packet rows and the
21 rows the verifier read by keys (toward golden; they stay
DIFFERENT at the next cause, a folded enum constant in an
importer's copy of a method). 124 sv-tests rows read STRICT_EQUAL
without being byte-identical: every one is byte-identical once the
sweep's work-directory path inside the database is masked (the
harness noise of every scan; it now shows on the 117 UVM rows
because their content no longer moves).
