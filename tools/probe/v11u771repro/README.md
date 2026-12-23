# Verifier of pass 771 (v11u771)

Base: local commit f875583fef, the pushed head cae201e5d plus pass 769 as
verified (since landed as df6061609e with these sources). base.bin is the
master's landing build of it (land769.bin). rebased.bin is this tree with
pass 771 moved onto it WITHOUT its fourth law's hunk (the site holds pass
769's verified impCopyVarSpecShared769v). verified.bin is this tree with
my changes. No Surelog run on a UVM row or a large row; every golden of a
row comes from the cache. An earlier round of this verification ran on a
base with pass 769 as delivered (wt/B); its findings are carried here and
re-measured on this base where they are named.

## Verdict per law

| Law | Verdict | What the verifier changed |
|---|---|---|
| § impPkgCopySpecShared771 | ACCEPT | nothing in the code; minimal pairs and equal cases (Q/q01 against q02) |
| § leftNetSpecPair771 | ACCEPT WITH FIX | the type argument of the net's pair: § leftNetArgInImporter771v |
| § clsImpCopyThroughPkg771 | ACCEPT | nothing in the code; equal case Q/q05 against q06 |
| impCopySpecShared771 | CUT | its site holds pass 769's verified law, which shares the same copies (keyed by the written type node and the instance); the chain branch of that law is lifted by § chainCopyShared771v; its unused state left src/law/LawState.h and its clauses left tools/probe/r11u771repro/CLAUSES |

## Item 0: the collision with pass 769's verifier at the module copies

Pass 771 claimed on C/c02 that a module reaching a declaration through a
package chain shares its copies; pass 769's verifier claimed on its E/e16
(the same import shape) that the chain's copy stays apart, and its law
holds a chain branch for it.

By object identity in golden (the UhdmId of the class_typespec each
module class_var's ref_typespec binds), both views:

| Cell | Module copies | Golden typespecs | base (769v) | verified |
|---|---|---|---|---|
| 771's C/c02 | 2 | 1 | 2 | 1 |
| 769v's E/e16 (top imports tp only, tp imports up and ap, ap imports up) | 2 | 1 | 2 | 1 |
| 769v's E/e13 (e16 plus `import up::*`) | 3 | 1 | 2 | 1 |
| 769v's E/e18 (e13 beside a BFM child) | 3 | 1 | 2 | 1 |

So golden shares every copy of the written type in the instance, chain or
not, in both views; the two cells never disagreed. None of the
candidates (argument kind, the class the module names, the constructor,
the parameter count, the view) separates them. Pass 769's verifier read
the pair COUNT in the parse view (golden 12, no share 12, share
everywhere 11): the share variant was one pair short at the importing
package's leftover net, which had no pair on its base and gets one from
§ leftNetSpecPair771. The surplus at the module masked the deficit at
the net.

On verified.bin E/e13, e16 and e18 read STRICT_EQUAL in both views (326 /
358, 300 / 331, 379 / 432 objects); with `R11V771_CHAINSHARE_OFF=1` all
three, C/c06 and Q/q03 read STRICT_NOTEQUAL depth (the chain copy apart).
They are copied as equal cases to tests/probe/v11u771repro/cases/V (the
landed directories stay).

Landed lines changed: tools/probe/v11u769repro/CLAUSES, the three clause
lines of impCopyVarSpecShared769v that named the chain as a boundary
(flat against chain, one importing package against one reached through a
second, the BFM line) now state that the chain shares alike and name the
V cases; the comment at the VARCHAIN branch in src/ParamEmit.cpp says the
branch runs only with § chainCopyShared771v off (or § leftNetSpecPair771
off).

## The fixes

### § leftNetArgInImporter771v (`R11V771_LEFTNETARG_OFF`)

Site: src/ParamEmit.cpp, inside § leftNetSpecPair771, after the pair's
instance is set. Golden gives the argument typespec of the leftover net's
pair the importing package as its instance, and a typedef copy's alias
binds the importing package's shared clone of the typedef, in both
package views. The implementer's law left the keyword's typespec without
an instance (E/e06: golden `int` at cp, ours at none) and, in the first
package view, cloned the home's own typedef (E/e07: golden `up::it_t` at
cp aliasing cp's clone, ours at up aliasing up's typedef).

| Cell | golden-reference distance base / rebased / verified (parse) | new lines rebased / verified |
|---|---|---|
| E/e06_kw_noinst | 16 / 16 / 8, verified STRICT_EQUAL both views | 4 / 0 |
| E/e07_td_noinst | 32 / 26 / 20 | 3 / 0 |
| Q/q01_kw_two_paths_pkg | CMP_FAIL / CMP_FAIL / STRICT_EQUAL both views | - |
| C/c06_chain_keyword_arg | CMP_FAIL / CMP_FAIL / STRICT_EQUAL both views (213 / 226) | - |

### § chainCopyShared771v (`R11V771_CHAINSHARE_OFF`)

Site: src/ParamEmit.cpp emitPackageVar, in impCopyVarSpecShared769v:
the chain branch (`R11V769_VARCHAIN_OFF`) does not run while this law is
on and § leftNetSpecPair771 is on. Item 0 above is its evidence.

### Switch identity (cells: r11u771repro, v11u771repro in both trees,
v11u769repro and r11u769repro in both trees, r11u760, v11u760, r11u762,
v11u762, lc771 w01 and w02; 390 cells, both views)

- `R11U771_OFF=1` alone: land769.bin's bytes, 777 runs SAME rc 0/0 (the
  chain branch returns through `R11U771_LEFTNETPAIR_OFF`).
- `R11V771_OFF=1`: rebased.bin's bytes, 777 SAME.
- The other three runs differ in both comparisons alike: v11u769repro
  E/e12 (two files; the cell harness passes one, rc 3 on both sides) and
  v11u769repro D/d16 elaborated (signal 11 on base.bin and on ours alike:
  the base's).

## Equal cases (tests/probe/v11u771repro/cases)

| Case | base | verified (parse / elaborated objects) | Laws |
|---|---|---|---|
| Q/q01_kw_two_paths_pkg | CMP_FAIL | STRICT_EQUAL 147 / 147 | impPkgCopySpecShared771, leftNetSpecPair771, leftNetArgInImporter771v |
| Q/q02_kw_one_path_pkg | STRICT_EQUAL | the same bytes | (the one-path side) |
| Q/q03_kw_two_paths_mod | CMP_FAIL | STRICT_EQUAL 213 / 226 | the three above and chainCopyShared771v |
| Q/q04_kw_one_path_mod | STRICT_EQUAL | the same bytes | (the one-path side) |
| Q/q05_cls_through_user_pkg | CMP_FAIL | STRICT_EQUAL 144 / 154 | clsImpCopyThroughPkg771 |
| Q/q06_cls_from_home | STRICT_EQUAL | the same bytes | (the home side) |
| V/e13, e16, e18 (copies of v11u769repro E) | CMP_FAIL | STRICT_EQUAL | chainCopyShared771v and every 771 law |

## The master's items

1. Tables and switch identity: above and below. Each 771 switch alone is
   not base-like (the laws are links of one chain; measured on w01 in the
   first round).
2. Equal cells: the cases above.
3. Sharing identity: golden shares one class_typespec per (package or
   module object, written type) across every path (H/h01 three paths: one;
   C/c02 two: one); never across declarations (H/h07: tmp and tmq of one
   specialization keep one each); a re-exporting package and a plain one
   alike (H/h02, H/h03); an explicit import of one name of the copying
   package gives one path (H/h04, equal and unchanged); a method local
   (H/h05) is outside the law (equal and unchanged); each package's
   leftover net has its own typespec. Through generate-for module copies,
   an interface importer, two modules and two arguments (H/h10 to h13)
   every cell moves toward golden.
4. The 760/762/769 switches: each 771 law fires only with its parent on;
   no half pair (first round, by trace). The neighbour directories in the
   identity runs above.
5. The elaborated keys left on C: golden's elaborated `comp::new` copies in
   the importing packages (function, begin, class_var tmp and its
   ref_typespec), the class_typespec 10:7 under a ref_typespec,
   import_typespec and logic_typespec parents of `up::it_t`, and the
   logic_net `it_t`; the same on cells where the laws fire and where none
   fires; no 771 law writes any of them.
6. The hunks against the README: they do what it says, but for the fourth
   law (cut). The implementer's pair C/c02 against c04 is not minimal (c04
   changes bp's class, cp's import of bp and top's handle type at once);
   Q/q01 against q02 and q03 against q04 replace it.
7. `--parent 3`: on the 16 grid cells cmp-equal on the base (first round,
   both views) 76 objects differing on the base and 76 verified.
8. Gate and scan: below.

## w01 and w02 (lc771)

w01 (this base): reference distance 241 to 170 (parse), 293 to 214
(elaborated). Its "elaborated keys lost" (`ref_typespec ^class_var a/b`:
golden 52, base 51, verified 47) is key aggregation, not the collision:
the base had 4 surplus class_var a and b in classes cc and dc (3 and 7
against golden's 2 and 4) whose ref_typespecs masked 4 missing class_var
under `begin` (17 against golden's 21, the base's, unchanged); verified
gives cc 2 and dc 4.

w02 (parse; Surelog dies on its elaborated view): distance 494 to 514,
and idnew lists 8 pair keys. rebased.bin writes the same (my switches off
give its bytes), so it is not my fix. The cause is the module: golden
binds the `work@top` copies of each written type to one typespec (tmp: 2
written types, 2 typespecs; other: 1), the base and every 771 binary to
one each (8 and 4). The base's impCopyVarSpecShared769v abstains there
(a `$unit` wildcard import in the declaration's own file and a top
instance). So golden shares in w02, where the module reaches the copies
through a `$unit` class and does not import. That clause of pass 769's
law is open on this shape: for the master. The class-copy pairs 771 adds
equal golden's per object; the module surplus is the base's.

## Residues

- The argument typespec of a shared pair (762 and 760 construction, and
  the new pairs of § clsImpCopyThroughPkg771): ours keeps the first copy's
  instance (@bp in cp, @cp in dp, @ep in w02), golden gives the home (@up)
  to a typedef copy and none to a keyword. The base writes the same in
  every pair of 760 and 762.
- § leftNetSpecPair771 abstains on a class-name argument (H/h08:
  impCopySpecPair769 builds no pair; the net stays bare where golden has
  a pair). Distance 36 to 34.
- w02's module copies (above).
- The chain cells' own base differences (the implementer's list).

## Surelog

A compilation-unit `import cp::*;` before the module, with an
out-of-body constructor's local reached through it: Surelog dies (signal
11) in both views (two cells, not kept; the master's w02 dies the same in
the elaborated view).

## The 156 UVM rows

Each row on its own slang line (control/base769's), against its cached
golden, two at a time.

| First divergence | base | verified |
|---|---|---|
| STRICT_EQUAL (the eight uvm_classes_2 rows, apb_protocol_monitor, uvm_files) | 10 | 10 |
| strict `file`: `enum_typespec uvm_pkg::uvm_door_e` (golden uvm_reg_block.svh 2293:47-57, ours uvm_reg_model.svh 181:4-186:17) | 117 | 117 |
| `class_typespec (uvm_resource)` 53:3, the chain of user packages | 10 | 0 |
| `ref_typespec (<pkg>::uvm_re_match::retval)` (pass 772's) | 10 | 20 |
| `ref_typespec (work@packet_out)` / `(work@packet_in)` | 5 + 3 | 5 + 3 |
| `package uvm_pkg` | 1 | 1 |

The ten chain rows (uvm-examples uvm_ac_config_db, uvm_ef_vif_config_db,
uvm_generation_seq_persistence, uvm_generation_seq_poly,
uvm_generation_seq_randomization, uvm_many_to_one, uvm_overriding,
uvm_test_init, uvm_use_models_pipelined_get_put, uvm_vif_config_db) move
to pass 772's head. No other row's first divergence moves; on
16.12--property-uvm the two databases are byte-identical (12 objects
differing, all `uvm_door_e`). With the cut hunk in (the first round,
on 769 as delivered) the verified table was the same row for row: the
fourth law is not needed on any of the 156 rows.

## Gate (every stage but downstream, verified.bin)

Prediction, written before the gate. The committed baselines are
cae201e5d's, so pass 769's moves are the base's: its probe cases
(r11u769repro, v11u769repro) as fresh rows and 117 sv-tests UVM rows
DIFFERENT to STRICT_NOTEQUAL. Mine: the nine cases of
tests/probe/v11u771repro as fresh rows reading EQUAL; nothing else in
probe, surelog or uhdm2rtlil; in svtests no status beyond the base's
(the ten chain rows stay DIFFERENT). `regressions=0` in every stage.

Result: exit 0.

| Stage | Line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=76 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=117 changes=0` |

As predicted. The 76 fresh probe rows are pass 769's 67 and my nine, all
EQUAL. The 117 sv-tests conversions (DIFFERENT to STRICT_NOTEQUAL) are,
row for row, the 117 rows control/base769 reads STRICT_NOTEQUAL: the
base's. The suite rows (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave,
Scoreboard, BuildUVMPkg) hold their baselines.

The converted cells read by object keys as well as by the verdict: Q/q01,
q03 and q05 reach the same key residue as their unchanged equal partners
q02, q04 and q06 (both views). On V/e13, e16 and e18 the elaborated
`ref_typespec ^class_var` key reads one lower than the base's (e16: 28
golden, 26 base, 25 verified). That is aggregation: ours drops a surplus
class_var in class `test` (golden 2, base 3, verified 2) whose
ref_typespec had masked the base's deficit under `begin` (golden 15, base
12, verified 12).

Packet rows (pass 772's verifier asked): on testbenches/uvm_agent_passive
the verified binary writes base.bin's bytes. By identity, every instance's
two copies of `__tmp_rsrc__` 53:34 (work@top, d, in, out, d.in, d.out)
bind one typespec in golden and one in ours. So the strict `depth` at
that object behind 772 is not a sharing difference of the chain copies,
and this pass does not move it.

## Content scan (against control/base769, the sweep of this base)

The scan was run against control/base769, the master's landing sweep of
exactly this base (not base768 or base770), with the strict comparator
the brief names. Of 60649 pairs with different bytes, 60624 read
STRICT_EQUAL and 2 RAW_STRICT_EQUAL (bytes only, including the sweep
directory's name). 9 are ONLY_SWEEP, my nine new cases. 14 are
NOT_EQUAL, all sv-tests UVM rows that are open on both sides:
- the ten chain rows;
- uvm_slave_agent, uvm_slave_agent_multi_seq_item, uvm_param_vif_config_db
  and uvm_id_register, whose first divergence stays pass 772's.

Each was read against golden by keys (every reached object, kind, name,
line and parent kind). On all 14 the key distance to golden falls (e.g.
uvm_many_to_one 234181 to 233061, uvm_test_init 368752 to 367390). Every
`uvm_resource` 53:3 key now equals golden's on every one of them: the
pair objects (type_parameter, param_assign) at the unparented
class_typespec, the class_typespec under `__tmp_rsrc__`, and 0 orphans
under a ref_typespec (uvm_many_to_one: 324 / 48 / 0 against the base's
188 / 112 / 136).

Keys that move away: the typedef arguments `uvm_bitstream_t` and
`uvm_integral_t` of the new pair copies. They carry the written range
`[UVM_STREAMBITS-1:0]` as an operation (`operation 61:23 ^range` and
`ref_obj UVM_STREAMBITS`: golden 9, base 9, verified 10 to 36). Golden
folds that range to constants in its copies (`constant 61:23 ^range`:
golden 124, base 94, verified 95 on uvm_slave_agent_multi_seq_item).
- On uvm_ac_config_db rebased.bin writes the same surplus (10, against
  verified 10). My fix brings rebased's surplus down: unparented
  `uvm_resource` goes from rebased's 136 to golden's 132, and the
  `uvm_integral_t` ref_typespec from 60 to 59 (golden 58).
- It is the unfolded range of the cloned typedef: the folded-constant
  cause pass 774 has. A residue, not a new shape.
- On uvm_test_init, uvm_overriding and uvm_use_models_pipelined_get_put,
  the unnamed `uvm_bitstream_t` and `uvm_integral_t` ranges and refs also
  read 1 to 24 further from golden, while the package-named copies
  (`uvm_pkg::uvm_bitstream_t`) read nearer. That is the same clones,
  named with their package by § leftNetSpecPair771.

On this base the ten chain rows reach `ref_typespec
(<pkg>::uvm_re_match::retval)`, pass 772's head. Past 772 and 773 (now
landed) the master's own reading puts the open UVM rows at pass 774's
folded enum constant. These rows read by keys show no `uvm_resource`
difference left, and the remaining moved keys are that folded-constant
cause.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds passes 772
and 773 (landed after the verifier's base was made; neither
touches this pass's sources); no conflict, the line counts of
src/ModuleEmit.cpp, src/ParamEmit.cpp and of the three rewritten
clause lines of tools/probe/v11u769repro/CLAUSES equal the
patch's, and each file's change equals the verifier's tree line
for line. On the landing binary, against the landing binary of the
head, both modes, every run of our binary exits 0:

- The 9 equal cases of this pass: the landing binary gives the
  verified binary's bytes on every one and all read STRICT_EQUAL
  in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`.
  z01 (two hoisted locals reached through three import paths by a
  package, a module and an interface) stays not equal and moves
  much nearer golden (order-free distance 638 to 69 parse, 860 to
  269 elaborated). In the elaborated view two keys (the
  ref_typespec under `class_var a` and `b`) fall below the head's
  count (golden 52, head 51, now 47): the verifier read them
  (above, "w01"): the head's surplus copies in two classes had
  masked four copies golden holds under `begin`, which neither
  binary writes; the pass removes the surplus. A named residue.
  z02 (two classes with hoisted locals copied through sibling
  packages, reached by a module through a class of `$unit`) moves
  much nearer in the parse view (1938 to 490; golden's objects
  missing 380 to 46) and eight keys of the pair of `res #(cnt_t)`
  stand above golden's count by two pairs (for example the
  param_assign at 3:20: golden 34, head 14, now 36): golden shares
  the module's copies there and the landed law
  § impCopyVarSpecShared769v keeps them apart by its clause for a
  top instance under a `$unit` wildcard import in the
  declaration's file, which this shape (the module imports
  nothing and reaches the copies through a `$unit` class) shows to
  be too wide. A named residue, for the next pass at that site. In
  the elaborated view Surelog dies on this cell (the record of the
  `$unit` import crash): not evidence.
- 76 further held-out cells of passes 745 to 773 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

The full gate on the landing binary exits 0 with no regression and
no mover in any stage but the 9 cases of this pass as fresh probe
rows, all EQUAL: probe, surelog, uhdm2rtlil, downstream, svtests.
Content scan against the head's sweep: beside the 9 fresh cases,
content moved in 14 open UVM rows of sv-tests and nowhere else:
the 10 package-chain rows (they leave the `uvm_resource` head and
stand at the next cause, a folded enum constant in an importer's
copy of a method) and uvm_slave_agent,
uvm_slave_agent_multi_seq_item, uvm_param_vif_config_db and
uvm_id_register; the verifier read all 14 by keys: the distance to
golden falls and the `uvm_resource` keys reach golden's counts. 15
open sv-tests rows are byte-identical but for the sweep's
work-directory path.
