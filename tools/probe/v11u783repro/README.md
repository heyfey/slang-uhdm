# Verifier of pass 783 (v11u783repro)

Base: the pushed head ef1cee9da2 (passes 769, 771 to 782 and 784 landed; binary `land782`). The
implementer's patch, moved onto that base by the master (three-way merge, one conflict in
src/law/LawState.h, both blocks kept), built in this tree as `rebased`. Final binary: this tree's
build with the verifier's two fixes (`verified`). Both views (parse, `--elabuhdm`) everywhere.
Equality is the gate's chain: uhdm-cmp, then the strict comparator, with collection on. "Keys" are
the object-key multisets (kind, name, line:col, parent kind). "New" is a key whose count is above
both golden's and the base's (idnew.py). Surelog was never run on a UVM row: the goldens are cached.

## Verdicts

| law | verdict | what changed |
|---|---|---|
| § impCopyArgLateWire783 | ACCEPT-WITH-FIX | § impCopyArgPkgImported783v (`R11V783_ARGPKGIMPORT_OFF`) and § impCopyArgSubrOnly783v (`R11V783_ARGPKGVAR_OFF`): two places where the law wrote a wire golden does not write, eleven of them base-EQUAL cells it broke |
| § hoistPoolAnyImport783 | ACCEPT | nothing; residues named (interface and program holders, task-body import) |
| § thisHeldByImport783 | ACCEPT | nothing; one gap named (t07: a routine whose only late name is `this`) |
| § hoistHomeIsBodyPkg783 | ACCEPT | nothing |

## 1. The merge and the 12 rows

`rebased` against `land782` on the 12 open UVM rows of sv-tests (cached goldens, our binary two
rows at a time, every exit status 0). The base reads them as the implementer's base did (the five
passes between the two bases move none of the 12 rows).

| row | base | rebased | verified | moved keys (verified) |
|---|---|---|---|---|
| uvm_ef_vif_config_db | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL | 4, all toward golden |
| uvm_id_register | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL | 2 toward |
| uvm_use_models_bidir_get_put | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL | 2 toward |
| uvm_use_models_bidir_item_done | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL | 2 toward |
| uvm_use_models_unidirectional | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL | 2 toward |
| uvm_slave_agent | CMP_FAIL | CMP_FAIL | CMP_FAIL | 6 toward |
| uvm_slave_agent_multi_seq_item | CMP_FAIL | CMP_FAIL, **2 new keys** | CMP_FAIL | 4 toward, 0 new |
| uvm_wait_for_signal | CMP_FAIL | CMP_FAIL | CMP_FAIL | 2 toward |
| uvm_param_vif_config_db | CMP_FAIL | CMP_FAIL | CMP_FAIL | 4 toward |
| uvm_ac_config_db | STRICT_NOTEQUAL actual | same bytes | same bytes | 0 |
| uvm_many_to_one | STRICT_NOTEQUAL type | same bytes | same bytes | 0 |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type | same bytes | same bytes | 0 |

The whole-database key counts differ from golden by about 35 000 on every UVM row, the EQUAL ones
included, the same on the base: that difference is not reached by the comparators and is not this
pass's. The reading that decides is the keys the pass moves: on `verified` every moved key of every
row moves to golden's count, none away, none new.

`rebased` on uvm_slave_agent_multi_seq_item minted `logic_net uvm_bitstream_t` and
`uvm_integral_t` (53:17) on the interface instance `APB_slv_mon_bfm`, which golden does not write:
that interface holds `import uvm_pkg::uvm_sequence_item;` beside `import apb_slave_agent_pkg::*;`,
the master's y01 shape in a suite row. § impCopyArgPkgImported783v removes them; golden's two wires
on `APB_slv_drv_bfm` stay.

The 28 implementer cases read STRICT_EQUAL in both views on `rebased` and on `verified`, with no
new key; the residues read as the implementer's README says (n35 and n38 have no elaborated golden).
The master's y02 reads STRICT_EQUAL in both views on both binaries; y01 reads STRICT_EQUAL in both
views on `verified` only (it is under `tests/probe/v11u783repro/cases/Y` with y02).

## 2. Law 1 (the argument wire): what golden binds

The master's y01 (`sub`: `import cp::*; import up::bt_t;`): golden writes no wire on `sub` for
either argument; `rebased` minted `it_t`. Grid A (one template, `sub` varied by one line each):

| cell | sub's extra item | golden wires on sub | rebased | verified |
|---|---|---|---|---|
| a00 | none | it_t, bt_t | it_t, bt_t | it_t, bt_t |
| a01 | `import up::bt_t;` (an argument) | none | it_t (new) | none |
| a02 | `import up::it_t;` (the other) | none | bt_t (new) | none |
| a03 | `import up::ot_t;` (a typedef no argument names) | none | both (new) | none |
| a04, a05, a06 | `import up::uv;` / `up::comp;` / `up::res;` | none | both (new) | none |
| a07 | `import up::bt_t;` BEFORE `import cp::*;` | none | it_t (new) | none |
| a08, a14 | the import in an `initial begin` block | none | new | none |
| a15 | the import in a function body | none | new | none (residue: the function's import listing) |
| a09, a13 | `import zz::zv;` / `import zz::*;` (another package) | it_t, bt_t | it_t, bt_t | it_t, bt_t |
| a10 | `import up::*;` | none | none | none |
| a11, a12 | `typedef int it_t;` / `localparam int it_t` | bt_t | bt_t | bt_t |

So neither "an argument name" nor the order: ANY import item of the package. Grids B, D, G separate
the package: the typedef's OWN package (b01 `import tp::ot_t` drops `it_t` of tp; b02
`import up::uo_t`, the declaration's home, keeps it), per name (d01 drops `it_t` and keeps `xt_t`,
d02 the converse, d03 both), a typedef local to the package routine's body binds like a package
typedef (g02), a typedef of the class does not (g01). A CLASS name never binds: golden mints `tc`
even under `import tp::ot_t` (d05), under `import tp::tc` (d08) and under `import tp::*` (d09);
the law mints none where the class is visible (a gap, d08/d09 are residues; slang's lookup decides
there, as before). Where the import stands (grid C): an `always` block (c04), a task body (c02), an
interface importer (c07) count; a generate-if or generate-for block does not (c01, c08: golden
keeps the wire, so does `verified`); a block-level `import up::*` (c03) gives none in golden and in
ours.

§ impCopyArgPkgImported783v (src/ModuleEmit.cpp, impArgTdPkg783 and impArgHeldPkgs783): a type
argument that resolves, from the declaration's scope, to a typedef declared at a package's scope or
in the body of one of its routines is not minted when the importer holds an import item of that
package outside a generate block (module scope, a statement block of a process, a subroutine body).

The second break, grid E: e04 (`res#(it_t) pv;`, a PACKAGE VARIABLE reached through `cp::*`) reads
STRICT_EQUAL on the base; `rebased` mints `work@sub.it_t`, golden has none. Grid W and the 769
landing cell z02 decide the boundary: a package variable WITH a `new` initializer carries the wire
(w01 `= new` 7:8, w06 `= new()`), with `= null` (w02) or without an initializer (e04) none, and a
`new`-initialized variable ahead of the constructor gives the wire its span (w03 5:8 against z01's
10:10, the local's; the 769 landing cell z02 `q#(cnt_t) qc = new;` 7:6, which a first version of
the fix missed). § impCopyArgSubrOnly783v: a declaration outside every package routine is admitted
only when its initializer is a `new` expression. f01 to f03, e03, e05 to e08 (in-body constructor,
package function and task, class properties static or not, out-of-body methods other than the
constructor): golden and ours write no wire.

The other axes of the master's list, all STRICT_EQUAL in both views on `verified` with the wire
where golden has it: two copiers (e09), a module never instantiated (e11), instantiated under a
generate-if (e12) and a generate-for of three (e13), `default_nettype none` (e14, no wire in either),
a module type parameter of the name (e15); the interface's first elaborated instance: an instance
array (i01, on `b[0]`), a generate-for (i02), two parents (i03, on the first in elaboration order,
`b2` of the first instantiated parent), source order of two instances (i06, `bz`), never
instantiated (i05, none). A chain through a second copier (e10) and an interface inside an
interface (i04) write the wire as golden and differ earlier (residues of the base).

## 3. Law 2 (holders), grid K

Holders by an explicit import of a function (k01), a typedef (k02), an enum name (k04), in the
module header (k05 against k16, no import), in an `always` block (k06); the holder as a child of the
wildcard importer, first or second in the source (k08, k09); three holders (k12); a module that
instantiates the holder and is never instantiated (k13); two packages with two holders (k14) or one
(k15): all STRICT_EQUAL in both views, base CMP_FAIL. Residues, the wire where golden has it:
k03 (an imported parameter: the package variable copy golden lists), k07 (a task-body import: the
task's import listing). An interface (k10) or a program (k11) with the block import is no holder:
golden keeps `work@hvl_top.v`, so does the law (bytes unchanged; the cells differ in the block's
import listing). The landed law 418's two-wildcard cells: byte for byte (section 6).

## 4. Law 3 (`this`), grid T

Out-of-body function, task and constructor (t00, t01, t02) and a holder listing a routine of its
own (t06): STRICT_EQUAL, base CMP_FAIL. A static method (t03), a routine reading no member (t04)
and `this.v` (t05): unchanged and equal. Gap, named: t07, a routine whose only late name is `this`
(`keep(this)`, no property read): golden mints `work@hdl_top.this` in the block-import holder; the
law gives the base's `work@hvl_top.this` (heldPkgs783 is filled only where the module has a
hoisted property reference). The four landed places (laws 38, 418, 452, 243v): their probe
directories and their verifiers', both views, byte for byte (section 6).

## 5. Law 4 (the body's package), grid H

A plain inherited read (h10), a static property (h12), two levels over three packages (h16) and the
body's package imported by no module (h18: golden mints no wire, the base minted
`work@hdl_top.v`): STRICT_EQUAL, base CMP_FAIL. A shadowing derived property (h11), `this.v` (h13),
`super.v` (h14), a method call (h15) and the body in the declaring class's own package (h17):
unchanged and equal. Pass 784's directories (law oobClsPropActualShares784) byte for byte;
v11u240 P/p02 converts in the elaborated view (STRICT_EQUAL; the parse view was and stays EQUAL).

## 6. Neighbours (passes 38, 75, 77, 240, 243, 418, 424, 452, 456, 608, 769, 771, 774, 777, 781,
782, 784 with their verifiers: 1701 cells, both views)

`verified` against `land782`: 3346 of the 3402 cell-views give the base's bytes. 28 cells move
(56 cell-views), every one with no new key and every exit status 0:

- convert: r11u771 C/c03, c04, c09 (both views); v11u452 VH/vh02 (both); v11u769 D/d01 (parse);
  v11u240 P/p02 (elaborated);
- toward golden, still not equal (gn below gp in both views): r11u771 C/c01, c02, c07, c08, c11;
  r11u781 F/f01, f02; v11u771 E/e09, H/h10, h11, h12, landing z01, z02 (no elaborated golden);
  v11u781 F/vf01 to vf06, vf08, vf09, vf11; v11u769 landing z02 (the `new`-initialized package
  variable's span, as golden after the second fix).
- Passes 774, 777, 782 and 784: no cell moves.

## 7. The Surelog crash of n35, n38

`-elabuhdm` on n35 dies in "Elaborating UHDM" (exit 139); the parse view gives exit 0. Controls on
the pinned build: the same source without the `$unit` `import cp::*;` and with the import moved
into the module both give exit 0 in both views. This is the recorded
`surelog-elabuhdm-segfault-unit-import-of-package-variable-of-specialized-class` (its variant
`variant_hoisted_constructor_local.sv`): a hoisted out-of-body constructor local of a
specialization, entered through a `$unit` wildcard import. The one new element: the `$unit` import
names a package that wildcard-imports the home (`cp`), not the home: a third source for the same
record, not a new bug.

## 8. Switch-off identity

Over the 166 cells (implementer's cases, y01, y02, every verifier cell), both views:
`R11U783_OFF=1 R11V783_OFF=1` and the implementer's four switches set together give `land782`'s
bytes; `R11V783_OFF=1` and the two verifier switches set together give `rebased`'s bytes; on the
12 rows `R11U783_OFF=1 R11V783_OFF=1` gives `land782`'s bytes (numbers in the gate section).

## Residues

- Law 1: the class-name gap (D2 d08, d09; D d04, d05; golden mints a visible class name); B, D, G
  (the three-package chain: the base's copies differ first); a11, a12, a15, c01, c02, c03, c08,
  e01, e02, e10, i04, W (w01 to w06: the package variable's copy differs first), R (769 z02
  reduced; r3 equal), Z z02.
- Law 2: k03, k07, k10, k11 (block-import and task-import listings, pass 670's neighbour).
- Law 3: t07 (gap above).
- The implementer's residues stand as its README says.

## Gate (prediction written before the run)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on `verified`:

- probe: regressions=0, conversions=0 (v11u240 P/p02 is EQUAL in the parse-view baseline already),
  only-fresh 106 (the implementer's 28, my 78), all EQUAL.
- surelog, uhdm2rtlil: regressions=0, conversions=0, no change.
- svtests: regressions=0, conversions=5: uvm_ef_vif_config_db, uvm_id_register,
  uvm_use_models_bidir_get_put, uvm_use_models_bidir_item_done, uvm_use_models_unidirectional;
  no other row changes status.
- content scan against the control of the base: the four open rows uvm_param_vif_config_db,
  uvm_slave_agent, uvm_slave_agent_multi_seq_item, uvm_wait_for_signal (toward golden, as in section 1),
  the fresh probe cases, and the known noise (r11u123 t07, tnoc).

Results (`verified`, md5 aea1dd6787db891a408b4fd4b1b19be7), exit status 0, as predicted:

- probe: regressions=0 conversions=0 changes=0 only-fresh=106 only-committed=0 (the 106 all
  EQUAL: 28 implementer cases, 78 verifier cases).
- surelog: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0.
- uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0.
- svtests: regressions=0 conversions=5 changes=0; CONVERSION DIFFERENT -> EQUAL:
  uvm_ef_vif_config_db, uvm_id_register, uvm_use_models_bidir_get_put,
  uvm_use_models_bidir_item_done, uvm_use_models_unidirectional. The seven other UVM rows keep
  their status (ac_config_db STRICT_NOTEQUAL actual; many_to_one and pipelined_get_put
  STRICT_NOTEQUAL type; param_vif_config_db, slave_agent, slave_agent_multi_seq_item and
  wait_for_signal DIFFERENT).
- `--parent 3`: on the 86 cell-views of my grids where uhdm-cmp reads the base equal, the strict
  comparator's count against golden never rises.

Content scan of the gate against the base's control sweep (strict comparator strictcmp.bin,
`--canon-fullname 2`): 61351 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the known r11u123 t07 and the
sv-tests tnoc row), 106 ONLY_SWEEP (the fresh cases of this pass, 28 and 78) and 4 NOT_EQUAL,
all open rows this pass names, each read against its own golden by keys in section 1:

| row | scan | moved keys against golden (verified) |
|---|---|---|
| uvm_param_vif_config_db | NOT_EQUAL stage1 | 4, all toward golden; 0 new |
| uvm_slave_agent | NOT_EQUAL stage1 | 6 toward (m_sequencer 67:5, this 54:46, the two argument wires on APB_slv_drv_bfm and APB_slv_mon_bfm); 0 new |
| uvm_slave_agent_multi_seq_item | NOT_EQUAL stage1 | 4 toward (APB_slv_drv_bfm's wires only: the monitor holds `import uvm_pkg::uvm_sequence_item`); 0 new |
| uvm_wait_for_signal | NOT_EQUAL stage1 | 2 toward (bus_driver_bfm's two argument wires); 0 new |

The five conversions keep no database in the sweep and are named from the gate. No uhdm2rtlil
row's bytes moved, so no downstream verdict can move.

## Landing check (master, land-change 1a)

The verifier's base was the head before pass 785 landed; the
verified patch applies on the pushed head without conflict (pass
785 changed other functions of src/ModuleEmit.cpp) and the diff
of that file is the verifier's line for line. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0:

- The 106 equal cases of this pass (implementer's and
  verifier's): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02): both go from failing `uhdm-cmp` to
  STRICT_EQUAL in both modes, with no key above golden's and the
  head's count and none of golden's objects lost: z01 (wires for
  two type arguments under a copier's wildcard import and an
  explicit import of the typedefs' package, in two modules and an
  interface; the cell on which the delivered law minted a wire
  golden lacks), z02 (a block's explicit import and a wildcard
  importer with out-of-body bodies in two packages reading
  inherited properties).
- Three held-out cells of earlier passes on this chain (package
  variables of specializations copied into an importing package
  and two modules; two hoisted locals reached through three
  import paths; two enums written by a task, a parameterized
  class and a third package with a program) move toward golden by
  7, 7 and 9 keys in both modes and still fail `uhdm-cmp`, with
  no key above golden's and the head's count and none lost.
- 98 further held-out cells of passes 745 to 785 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 783 and 786 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: five UVM rows of
sv-tests from DIFFERENT to EQUAL (uvm_ef_vif_config_db,
uvm_id_register, uvm_use_models_bidir_get_put,
uvm_use_models_bidir_item_done, uvm_use_models_unidirectional)
and its 106 cases fresh and EQUAL; no row of the Surelog,
uhdm2rtlil and downstream stages moves and no probe case changes
status by this pass (the gate's 19 probe conversions are pass
786's). Content scan against the head's sweep: beside both
passes' cases and conversions, this pass moved content in four
open UVM rows (uvm_param_vif_config_db, uvm_slave_agent,
uvm_slave_agent_multi_seq_item, uvm_wait_for_signal: the
verifier's readings, nearer golden by keys) and in one open probe
case the verifier names (v11u240repro P/p02: the order of the
importing module's nets, golden's in the elaborated view);
nowhere else.
