# v11u781repro: verifier of pass 781

Base: the pushed head aa9c0e6fc3 (passes 769, 771 to 778 landed), pass 781
moved onto it by the master (a three-way merge without conflict). Binaries:
the base is the master's landing build of the head; the merged tree's build
(the implementer's laws on this base) and the verified build (this README's
fix added) were frozen in the verifier's scratch. Every number below was
measured on this base; direction: golden = Surelog (LHS), ours (RHS).

## Verdicts

| Law | Verdict | What the verifier changed |
|---|---|---|
| § cloneHomeIsListingRefVar781 | ACCEPT | nothing |
| § leftNetClsScopedTdPlaceholder781 | ACCEPT-WITH-FIX | the placeholder's NAME: golden's is the scope's first name and the typedef's name, not the written text (§ leftNetClsTdNameFirstLast781v, switch `R11V781_CLSTDNAME_OFF`); a scope that does not start with a name (`$unit::`) abstains |
| § leftNetArgFoldedRange781 | ACCEPT | nothing (one residue of the base named) |

## Item 1: the merge and the 21 rows

The merge: the first law is called at both ends of
oobPropLoopVarBind753 after cloneHomeLoopVarBind774, on a head where the
shadowed-loop-variable law of 777 was cut; nothing of the cut law is read.
The base, the merged build and the verified build on the 21 open UVM rows of
sv-tests (the gate's chain: uhdm-cmp, then the strict comparator; key
distance = sum over object keys `kind name line ^parent` of the count
difference against golden):

| Row | Base | Merged and verified | Key distance base / verified |
|---|---|---|---|
| uvm_messaging_example | STRICT_NOTEQUAL type | STRICT_EQUAL | 47675 / 47672 |
| uvm_priority_arbitration | STRICT_NOTEQUAL type | STRICT_EQUAL | 47041 / 47038 |
| uvm_priority_grab_lock | STRICT_NOTEQUAL type | STRICT_EQUAL | 48309 / 48306 |
| uvm_generation_seq_persistence | DIFFERENT | STRICT_EQUAL | 145761 / 145736 |
| uvm_generation_seq_poly | DIFFERENT | STRICT_EQUAL | 145761 / 145736 |
| uvm_generation_seq_randomization | DIFFERENT | STRICT_EQUAL | 145761 / 145736 |
| uvm_overriding | DIFFERENT | STRICT_EQUAL | 88580 / 88573 |
| uvm_test_init | DIFFERENT | STRICT_EQUAL | 366658 / 366495 |
| uvm_vif_config_db | DIFFERENT | STRICT_EQUAL | 91647 / 91640 |
| uvm_ac_config_db | DIFFERENT | STRICT_NOTEQUAL actual | 97514 / 97507 |
| uvm_many_to_one | DIFFERENT | STRICT_NOTEQUAL type | 232615 / 232566 |
| uvm_use_models_pipelined_get_put | DIFFERENT | STRICT_NOTEQUAL type | 91204 / 91197 |
| uvm_ef_vif_config_db | DIFFERENT | DIFFERENT | 92509 / 92502 |
| uvm_id_register | DIFFERENT | DIFFERENT | 139128 / 139115 |
| uvm_param_vif_config_db | DIFFERENT | DIFFERENT | 135206 / 135193 |
| uvm_slave_agent | DIFFERENT | DIFFERENT | 91649 / 91642 |
| uvm_slave_agent_multi_seq_item | DIFFERENT | DIFFERENT | 92377 / 92370 |
| uvm_use_models_bidir_get_put | DIFFERENT | DIFFERENT | 46859 / 46856 |
| uvm_use_models_bidir_item_done | DIFFERENT | DIFFERENT | 46859 / 46856 |
| uvm_use_models_unidirectional | DIFFERENT | DIFFERENT | 46856 / 46853 |
| uvm_wait_for_signal | DIFFERENT | DIFFERENT | 46867 / 46864 |

The implementer's table reproduces row by row (its key distances on final.bin
equal these). The key distance of an EQUAL UVM row is not zero (about 29000
golden-only keys on uvm_messaging_example): the lister counts objects the
comparators' walks do not reach; no row of the 21 rises, every one falls.
The merged and the verified builds give the same content on the 21 rows (the
verified fix touches no UVM declaration). Two runs of one binary on a large
row can differ in bytes and not in content (the symbol table's order: the
merged build twice on uvm_wait_for_signal, two md5s, STRICT_EQUAL to each
other under `--canon-fullname 2`; the control sweep's base database and the
verifier's own base run likewise), so row identities below are read by md5
and, where the bytes differ, by content.

Rule (b) of the strict comparator on the nine: under `--canon-fullname 3`
(r11u128's reading, where (b) never fires; it also reads full names
otherwise, so every row reads STRICT_NOTEQUAL fullname there) the span
records are 89 on uvm_messaging_example and 129 on uvm_overriding, all on
copies of uvm_pkg's enum, bit and class typedefs (uvm_core_state,
uvm_door_e, uvm_severity, uvm_reg_addr_t, uvm_seed_map, ...), the records
rule (b) excuses on the UVM rows that are equal already. None is an object
the pass writes: the placeholders and the folded ranges appear only among
full-name records. So (b) carries part of each verdict as on the equal UVM
rows, and no excused record is the pass's.

Switches on the rows: `R11U781_OFF=1` on the verified build gives the base's
content on all 21 rows (STRICT_EQUAL under `--canon-fullname 2` against the
control's base database; byte-identical to the verifier's own base run on
uvm_wait_for_signal). The 12 sampled EQUAL UVM rows and the 8 packet rows
(sv-tests 16.10 property/sequence-local-var-uvm, 18.10, 18.11.1,
uvm_agent_class_0, _1, uvm_component_class_2, _3, apb_protocol_monitor,
uvm_agent_env, uvm_resource_db_read_by_name, uvm_files; easyUVM top,
uvm_agent_active, uvm_agent_passive, uvm_driver_sequencer_env,
uvm_monitor_env, uvm_scoreboard_env, uvm_scoreboard_monitor_agent_env,
uvm_scoreboard_monitor_env): base and verified byte-identical, 20/20,
default view, exit 0. The elaborated view of a UVM row writes about 1 GB a
database, so it was sampled: apb_protocol_monitor byte-identical, exit 0;
easyUVM top was killed (exit 137) on BOTH binaries while the gate's six jobs
ran beside it (memory, not evidence). The 72 cells cover both views in
full. BuildUVMPkg, MiniAmiq and the suite rows: read
from the gate and the content scan (below).

## Item 2: law 1, the erasure

The minted home object is handed out in one place (StmtEmit's
cloneLoopVarHomeObject183 mint, `lv0->Actual_group(sh37)`), and every
body reference binds it through pkgCloneLoopVarBind37's ref_obj; the
deferred lists that hold it (248, 258, 449, 9) are drained before the save,
and the law runs last before the save. So every pointer to the erased object
is a ref_var or ref_obj actual, which the law rebinds; UHDM's `Erase`
deletes the object, so a pointer left would be a use-after-free, written as
a lost reference. Measured: the law's trace (`R11U781_TRACE`) names no
dangling object on any B cell or y02 in both views; on vb03 (the loop
variable as a hier_path's head `succ.x`, a method call's prefix
`succ.get()`, an operand `succ != null`, a bit-select index
`edges[succ] = 0`, a call argument) the only base-to-patched change is the
erased object, and the `vpiActual` count goes 293 to 292, golden's 292.

Grid (tools/probe/v11u781repro/cases/B and the cases moved to
tests/probe/v11u781repro/cases/B), both views, golden / base / verified,
object keys above both golden and the base: none on any cell.

| Cell | Axis | Base | Verified |
|---|---|---|---|
| vb01 | shadowed by a FORMAL | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb02 | shadowed by a method-level local | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb03 | body reference kinds (above) | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb04 | a function | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb05 | a static task | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb06 | a constructor | CMP_FAIL | CMP_FAIL, closer (dump lines 317 to 301) |
| vb07 | a derived class overriding the method | STRICT_NOTEQUAL type | STRICT_EQUAL |
| vb08 | a module importer only | STRICT_EQUAL | unchanged bytes |
| vb09 | a `$unit` import | CMP_FAIL | unchanged bytes |
| vb10 | an import chain | STRICT_NOTEQUAL type | default: STRICT_NOTEQUAL depth (later, cp's copy); elaborated: STRICT_EQUAL |
| vb11 | a method defined in the class body | STRICT_EQUAL | unchanged bytes |
| vb12 | two loop variables, one shadowed (string keys) | STRICT_NOTEQUAL line | STRICT_EQUAL |
| vb13 | a PROPERTY named like the loop variable | STRICT_EQUAL | unchanged bytes (a property does not shadow) |
| vb14 | a string key | STRICT_NOTEQUAL line | STRICT_EQUAL |
| vb15 | the array a property | CMP_FAIL | CMP_FAIL, closer |
| vb16 | the array a formal | CMP_FAIL | CMP_FAIL, closer |

The predicate is wider than the implementer's parenthetical: the code
reads "the class listing lists exactly one unbound ref_var of that name at
that foreach", whatever keeps it listed. Probe case v11u454repro VL/vl10 (a
foreach over a `ref int addr[]` formal, no shadowing local) is the gate's
probe conversion on this base: STRICT_NOTEQUAL type on the base, EQUAL on
the verified build, back to the base's bytes with
`R11U781_HOMELISTINGRV_OFF=1` alone. On the implementer's base (pass 777 as
delivered, its shadowed-loop-variable law still in) the case was equal
already and byte-identical before and after 781, which is why its gate
attributed the conversion to its base; on the pushed head it is 781's.

The abstention b02 (the listing swapped the loop variable for an
array_var): golden's home object is the listing's original ref_var left
unlisted under the listing's foreach; ours the minted one under the first
copy's foreach. Both comparators read the two parents alike (two
foreach_stmt of one span). To be golden's there the law would have to bind
the left-behind ref_var of the listing and erase the minted one as here; it
does nothing (bytes unchanged), as do vb13 and the implementer's b02.
b10 (nested foreach reusing the name): no key above golden and the base;
the first difference stays where the base has it (our copy lists the outer
loop variable in the inner foreach), so whether the law's object is golden's
there cannot be read before that defect is fixed.

## Item 3: law 2

THE BREAK: the law named the placeholder with the written text. Golden
does not (dumps, default and elaborated views):

| Cell | Written | Golden | Merged build |
|---|---|---|---|
| vr02 | `types :: rq_t` | `types::rq_t` 11:5-11:13 | `types :: rq_t` |
| vr01 | `ptypes#(int)::rq_t` | `ptypes::rq_t` 11:5-11:19 | `ptypes#(int)::rq_t` |
| vr03 | `up::types::rq_t` | `up::rq_t` 11:5-11:16 | `up::types::rq_t` |
| vr15 | `$unit::types::rq_t` | `rq_t` 11:19-11:23 | `$unit::types::rq_t` 11:5-11:19 |

Each was two objects of a key neither golden nor the base has. The span was
right in the first three. FIX § leftNetClsTdNameFirstLast781v (inside the
law, src/ParamEmit.cpp, `R11V781_CLSTDNAME_OFF`): the name is the scope's
first name (an identifier, or a parameterized class name without its
parameters) and the typedef's name, as impNetClsScopedTdUnsupported768
names the module's copy; a scope that does not start with a name abstains
(vr15: the base's bytes; golden's rule there, the bare name at the name's
span, is unmeasured further: residue). After the fix: vr02 STRICT_EQUAL,
vr01 and vr03 carry golden's names and spans (both still CMP_FAIL earlier:
pass 768's module copies are not written for a multi-segment or parameterized
scope, and vr03's `up::rq` is a logic_var in golden), vr15 unchanged bytes.
No key above golden and the base on any R cell except r08 and y01 below.

Other axes, both views: a typedef of a typedef of a class (vr04: STRICT_EQUAL),
two importers (vr13: STRICT_EQUAL), an unparameterized scope class named like
vr01's (vr16: STRICT_EQUAL), a macro-written declaration (vr14: golden's
placeholder at the use site 12:5-12:12, ours the same; the module's copies
missing as on the base, pass 768 abstains in a macro), a generate-for user
(vr12: the two placeholders golden's, the cell differs elsewhere), two locals
in one declaration (vr11: closer), a task local (vr08) and a function local
(vr09): no leftover net, unchanged bytes; a formal (vr10): unchanged; typedefs
of an enum, a packed struct, a queue of a class (vr06, vr07, vr05): the
canonical type is not a class, unchanged bytes.

THE NAMED SURPLUS ON r08, by ids: golden's eight `types::rq_t` placeholders
are #31 #39 #46 #56 (the four in-begin class_var copies, parented at their
ref_typespec, 12:7-14) and #110 #113 #117 #120 (four logic_nets, unparented,
12:7-14). The base has the four class_var copies unparented and ending at
12:18, and the module's two net copies; the law adds #24 and #88 on the
leftover nets cp::rq, golden's #110 and #113. So the key surplus is the
base's four unparented copies, unchanged by the pass; the law writes nothing
golden lacks. The master's y01 has the same shape: golden's 18
`types::it_t` placeholders are 12 class_var copies parented at a ref_typespec
and 6 logic_net placeholders; the law adds four (cp and dp, both views of
the package), golden's; the base's six unparented in-method copies make the
key read +4. `types::rq_t` at 22:5 goes from 2 to 6 = golden's 6.

## Item 4: law 3

Golden folds every bound form measured; the law reaches golden's operation
and constant counts at the typedef's line on every cell where it fires:

| Cell | Bound | golden op/const | base | verified |
|---|---|---|---|---|
| f01 | `[W-1:0]` | 3/24 | 6/24 | 3/24 |
| vf01 | `[op::W-1:0]` another package's parameter | 3/24 | 6/24 | 3/24 |
| vf02 | unsigned `[W-1:0]` | 3/24 | 6/24 | 3/24 |
| vf03 | `[1:0][W-1:0]` two dimensions | 3/48 | 6/48 | 3/48 |
| vf06 | `[E3:0]` an enum constant | 0/23 | 0/22 | 0/23 |
| vf07 | two importers | 3/26 | 9/26 | 3/26 |
| vf08 | a bit typedef, a parameter | 3/24 | 6/24 | 3/24 |
| vf09 | `[W-1:W/2]` both bounds | 6/24 | 12/24 | 6/24 |
| vf10 | an import chain | 3/34 | 15/34 | 3/34 |
| vf11 | `[W:0]` a bare parameter | ref_obj 1, const 34 | ref_obj 2, const 22 | ref_obj 1, const 23 |

The range objects are copies, not shared (f01: 36 range objects at the line
in golden and in ours). vf11: the copy takes the clone's constant, whose size
is 64 where golden's is 32 on all eleven constants at that span (a defect of
the base's importer clone, which the copy inherits: residue). Abstentions:
vf04 (a typedef of the ranged typedef: the base spans the copy at its own
line, golden at the inner typedef's line; unchanged), vf05 (an unpacked
range: not a logic or bit range; the base differs earlier; unchanged).

## Items 5 and 6: the master's cells and `--parent`

y01: CMP_FAIL on the base and verified (first difference at
up::comp::new's class_var `it`, a base defect); by ids above, toward golden.
y02: STRICT_NOTEQUAL type on the base, STRICT_EQUAL verified, both views.
Cells with an object neither golden nor the base has: r08 and y01, both
golden's by ids (above). The vr01/vr02/vr03 cells had one each on the merged
build; the fix removed them.

## Switch-off identity (cells)

72 cells (the implementer's 26 and residues, the verifier's 44, y01, y02),
both views, `--nobuiltin`: `R11U781_OFF=1` = the base's bytes 144/144;
`R11V781_CLSTDNAME_OFF=1` = the merged build's bytes 144/144;
`R11U781_HOMELISTINGRV_OFF=1` on the B cells, `R11U781_LEFTNETCLSTD_OFF=1`
on the R cells, `R11U781_LEFTNETARGRANGE_OFF=1` on the F cells = the base's
bytes 56/56, 52/52, 32/32. Every run exit 0.

## Neighbour probe directories

The probe directories of passes 248, 258, 274, 280, 449, 451, 753, 769,
771, 774, 777 (implementers and verifiers; 183 has none): 1486 cells, both
views, base against verified: 2937 cell-views the same bytes, 35 differ.
Of the 35, 4 are cells our binary rejects on both binaries (exit 3: v11u274
vp08, v11u769 e12) and 1 dies on both (exit 139, v11u769 d16 elaborated: a
crash of the BASE, same on the verified binary, not this pass's). The other
30 are 15 residue cells under tools/probe, all of the shadowed-loop-variable
shape law 1 reads: r11u777 B/b01, v11u774 B/b17, v11u777 G/g45, L/l01 l02
l03 l05 l06 l07 l08 l09 l10 l11 l13, landing/z02. Each goes from
STRICT_NOTEQUAL (type, or depth on l05) to STRICT_EQUAL in both views, no
key above golden and the base: the cells of the shadowed loop variable whose
law the verifier of 777 cut are golden's now through this pass's law 1.
Every other exit status equal on both binaries.

## Residues

1. vr15 (`$unit::` scope): golden `rq_t` at the name's span; the law
   abstains.
2. vf11 (a bare parameter bound): the clone's folded constant has size 64,
   golden 32 (the base's clone).
3. vf04, vf05: law 3 abstains; the base differs earlier.
4. vr01, vr03, vr14: pass 768's module copies missing (multi-segment,
   parameterized or macro scope); vr03's `up::rq` a logic_var in golden.
5. r08, y01: the base's unparented in-method placeholder copies (golden
   parents them at a ref_typespec, ends them at `::`).
6. vb10 (default view): cp's chain copy differs at `depth` (a base defect
   after the home object).
7. The implementer's: b08, b10, r02, r03, r05, r06, r10, f01 to f08.

No Surelog bug found.

## Gate

Prediction, written before the run (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`, the verified build):

- probe: `regressions=0 conversions=0 changes=0`, 25 fresh rows, all EQUAL
  (the implementer's 13 cases and the verifier's 12); no baseline row moves
  (the implementer's conversion v11u454 vl10 was its own base's).
- surelog: `regressions=0 conversions=0 changes=0`; no row moves in content.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`; no row moves in content.
- svtests: `regressions=0 conversions=12`: to EQUAL uvm_messaging_example,
  uvm_priority_arbitration, uvm_priority_grab_lock,
  uvm_generation_seq_persistence, uvm_generation_seq_poly,
  uvm_generation_seq_randomization, uvm_overriding, uvm_test_init,
  uvm_vif_config_db; DIFFERENT to STRICT_NOTEQUAL uvm_ac_config_db,
  uvm_many_to_one, uvm_use_models_pipelined_get_put.
- content scan against the control of the head: the 25 fresh probe cases
  (ONLY_SWEEP) and the 9 UVM rows left DIFFERENT and the 3 STRICT_NOTEQUAL
  (moved toward golden, above); nothing else beyond the known noise (probe
  t07 and the tnoc row RAW_STRICT_EQUAL, some sv-tests rows PATH_ONLY).

Result (exit 0):

- probe: `regressions=0 conversions=1 changes=0 only-fresh=25
  only-committed=0`. The 25 fresh rows are the 25 cases, all EQUAL. The
  conversion `v11u454repro/cases/VL/vl10 STRICT_NOTEQUAL differ:type(1) ->
  EQUAL` was NOT predicted: it is this pass's on the pushed head (law 1,
  above), not the base's.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0` (testflags Google TIMEOUT, as in the baseline).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`.
- svtests: `regressions=0 conversions=12 changes=0`, the twelve predicted
  by name (9 to EQUAL, 3 DIFFERENT to STRICT_NOTEQUAL); the one TIMEOUT
  (uvm_tb_build_ss_tb) is TIMEOUT in the baseline. sv-tests: EQUAL=1940
  STRICT_NOTEQUAL=3 DIFFERENT=16 of 2346.

Content scan (`scripts/content_scan.sh` against the control sweep of the
head, the campaign's strict comparator): 61030 pairs with different bytes,
`content moved: 38`:

- 25 ONLY_SWEEP: the 25 fresh probe cases (13 of r11u781repro, 12 of
  v11u781repro).
- 1 STRICT_NOTEQUAL type: probe v11u454repro VL/vl10, the gate's probe
  conversion (law 1, above).
- 12 NOT_EQUAL stage1: the 12 open UVM rows of sv-tests (uvm_ac_config_db,
  uvm_ef_vif_config_db, uvm_id_register, uvm_many_to_one,
  uvm_param_vif_config_db, uvm_slave_agent, uvm_slave_agent_multi_seq_item,
  uvm_use_models_bidir_get_put, uvm_use_models_bidir_item_done,
  uvm_use_models_pipelined_get_put, uvm_use_models_unidirectional,
  uvm_wait_for_signal): each moved toward golden (item 1: the key distance
  falls on every one, and neither its golden-only nor its ours-only count
  rises against the base on any; three reach STRICT_NOTEQUAL).
- 2 RAW_STRICT_EQUAL: probe t07 and the tnoc row (the known noise); 60990
  STRICT_EQUAL (bytes only), among them the one uhdm2rtlil row listed
  (typeparam_default_twin_inst). No row of the Surelog suite differs even in
  bytes: BuildUVMPkg, MiniAmiq, SimpleUVM, SeqDriver, ApbSlave and
  Scoreboard keep the base's bytes. No uhdm2rtlil row moved in content, so
  no downstream verdict can move.
## Landing check (master, land-change 1a)

The verifier's base was the head of pass 778; passes 779 and 780
stand before this one in the landing (779 in src/ParamEmit.cpp at
the reduce harvest, 780 in src/UhdmExporter.cpp at other sites).
The verified patch applies on that tree without conflict; the
merged src/UhdmExporter.cpp is pass 780's file plus the verifier's
change, byte for byte, and src/ParamEmit.cpp's change against the
head equals the verifier's line for line. On the landing binary,
against the landing binary of pass 780, both modes, every run of
our binary exits 0:

- The 25 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02). z02 (loop variables shadowed by locals
  of several types in two methods, two importers): from
  STRICT_NOTEQUAL at `type` to STRICT_EQUAL in both modes. z01
  (locals typed by class-scoped typedefs and ranged type
  arguments in out-of-body methods under an import chain): nearer
  golden in both modes (golden's objects we lack 143 to 139
  parse, 185 to 181 elaborated) and still not equal. Its key
  `unsupported_typespec types::it_t` reads 12 where golden has 6
  and the base 8: the verifier's residue 5, by ids: the four the
  law adds are golden's placeholders on the leftover nets; the
  count above golden is the base's unparented in-method copies,
  which golden writes parented at a ref_typespec with another
  end column (so they stand under another key). Named; no worse
  than the base in objects golden lacks.
- One older held-out cell converts: pass 777's z02 (loop
  variables shadowed by locals, method calls on them) from
  STRICT_NOTEQUAL at `type` to STRICT_EQUAL in both modes: the
  minted home object pass 777's cut law had left, removed by
  § cloneHomeIsListingRefVar781.
- 92 further held-out cells of passes 745 to 780 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 780 and 781 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate read them: in the sv-tests stage
`conversions=12`: nine UVM rows to EQUAL (uvm_messaging_example,
uvm_priority_arbitration, uvm_priority_grab_lock from
STRICT_NOTEQUAL; uvm_generation_seq_persistence,
uvm_generation_seq_poly, uvm_generation_seq_randomization,
uvm_overriding, uvm_test_init, uvm_vif_config_db from DIFFERENT)
and three from DIFFERENT to STRICT_NOTEQUAL (uvm_ac_config_db,
uvm_many_to_one, uvm_use_models_pipelined_get_put); in the probe
stage one conversion, v11u454repro VL vl10 from STRICT_NOTEQUAL
to EQUAL (measured on the landing binaries: pass 780's keeps it,
this pass's converts it), and the 25 cases of this pass fresh and
EQUAL; no row of the Surelog, uhdm2rtlil and downstream stages
moves (the gate's 12 other probe conversions and three status
changes are pass 780's). Content scan against the head's sweep:
beside both passes' cases, pass 780's cases and vl10, content
moved in the 12 UVM rows left open (toward golden by the
verifier's key distances; a row that reads EQUAL keeps no
database, so the nine are named from the gate); nowhere else.
