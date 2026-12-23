# v11u791repro: verifier of pass 791 (the vpiInstance of a typedef copy's own objects)

Base: the pushed head (passes 769, 771 to 788 and 790 landed). The
implementer's patch was moved onto it by the master (three-way merge, no
conflict). Base binary: the master's landing build of the base. Moved
binary: the tree's build of the moved patch. Verified binary: the moved
patch plus the one fix below.

## Verdict

| law | verdict |
|---|---|
| § clsPropCopyHomeTop791 | ACCEPT |
| § ownAliasTargetInstOfHead791 | ACCEPT-WITH-FIX (§ ownAliasHeadNotElem791v; the same-typedef clause carries a named gap) |

Target row sv-tests uvm-examples/uvm_param_vif_config_db: base NOT_EQUAL
(uhdm-cmp fails), moved patch CMP_EQUAL and STRICT_EQUAL 1185937 objects,
verified binary the same bytes as the moved patch on the row's command
line. Law 2 alone converts the row (with `R11U791_PROPHOMETOP_OFF` the
row still reads CMP_EQUAL); law 1 alone does not (`R11U791_CHAININST_OFF`:
CMP_FAIL). Law 1 converts probe cells of its own (46 views of grids A to D
and G).

## The per-object instance measure (item 2)

`vpiInstance` is read by `uhdm-cmp` only. A count per row can stay while
single objects trade places, so the measure is per object:

- `tsobj <db>` lists every typespec (not ref_typespec) with its kind,
  name, span, its whole ancestor chain (kind, name, span of each parent,
  the package's view) and its instance (`<pkg>#TOP`, `<pkg>#DEF`, a
  module or interface by full name).
- `objmeasure.py g base patched` pairs base and patched objects by
  (kind, id) (the pass mints no object; the script fails when the two
  listings differ in any object or key) and judges each object whose
  instance moved against golden's instances at the deepest ancestor
  prefix golden also has: LEAVE (the base's instance is golden's, the
  patched one is not), TOWARD, OTHER (ambiguous key), NOKEY; and, per
  key, the multiset agreement with golden, base against patched (a drop
  is KEYDROP). The requirement is LEAVE=0 and KEYDROP=0.

Both tools are in the verifier's scratch (not part of the patch: the
implementer's `bin/` holds the replay tools of the pass).

Results, moved patch against the base (both views where a cell):

| set | cells / rows | LEAVE | KEYDROP | moves |
|---|---|---|---|---|
| implementer's 32 cells (27 cases, 5 residues) | 64 | 0 | 0 | all TOWARD or OTHER, agreement up or equal |
| master's y01, y02 | 4 | 0 | 0 | y01: the two property copies `s_lv`, `m_own` move z#DEF -> up#TOP; all 31 typespecs then agree with golden; y02: 63/55 moves, 30/22 TOWARD |
| verifier's grids G (42), L (24), M (12), H (4), N (2) | 168 | 0 | 0 | |
| neighbour probe cells whose bytes moved (26 of 1079, below) | 52 | 0 | 0 | |
| 300 probe cases with package typedefs (grep, fenced) | 600 views, 18 moved | **2 cells** (r11u708 A/a15, v11u737 V/v11_bodylp, both views) | 2 | fixed, below |
| every probe case whose source holds a typedef, first gate's databases against the control's (parse view) | 22443 cases, 416 moved | **4 more cells** (r11u708 A/a08, r11u737 A/a17, v11u708 S/s05, v11u279 VB/vb07) | 6 | fixed, below |
| the target row | 1 | 0 | 0 | 3567 moved, 3065 TOWARD, 502 OTHER; agreement 44420 -> 47819 |
| 20 further EQUAL UVM rows and uvm_wait_for_signal | 21 | 0 | 0 | e.g. uvm_test_init 8641 moved, 6343 TOWARD |
| SimpleUVM, SeqDriver, MiniAmiq, ApbSlave, Scoreboard, BuildUVMPkg, default and testflags | 11 (+ Scoreboard testflags: SLANG_REJECT in the baseline, both binaries exit 3) | 0 | 0 | SeqDriver, MiniAmiq: 1 TOWARD each; the rest none |

Every row kept its verdict; `R11U791_OFF=1` gave the base's bytes on every
row and every cell, both views.

## The finding and the fix: § ownAliasHeadNotElem791v

`R11V791_HEADELEM_OFF`, in law 2's loop. The 300-case sample found
r11u708 A/a15 and v11u737 V/v11_bodylp (both views); the per-object scan
over the probe databases of the verifier's first gate (all 22443 probe
cases whose source holds a typedef, gate against the control) found four
more: r11u708 A/a08, r11u737 A/a17, v11u708 S/s05, v11u279
VB/vb07_imported_struct_in_module. In all six the moved target's head is
the ELEMENT type of another typespec (`typedef ut_e [0:2] row_t`,
`typedef f_t [0:1] a_t`: the head's reference is parented at the packed
array's typespec, which does not hold it as its alias). Golden gives the
target the head's instance there too, but ours' head carries an instance
from another writer that disagrees with golden's (DEF where golden has
TOP in a15 and v11_bodylp, TOP where golden has DEF in a08, a17, s05,
vb07), and law 2 copied it onto targets that were right: 10 objects left
golden's instance, all still STRICT_EQUAL rows (uhdm-cmp does not reach
them). The same shape holds 64 element-headed targets in 46 probe cases
where ours' head happens to be right (r11u737 A/a03 against A/a17: the
same `typedef f_t [0:1] a_t`; golden TOP in a03, DEF in a17 where a
struct also uses a_t). The law cannot tell the two apart without the
head's own instance being right, so it abstains on every element head
(base bytes there) and the 64 moves are left to the pass that fixes the
element head's instance (r11u112/284/695/737 territory). A first fix
(abstain on a TOP target under a DEF head of the same package) covered
a15 and v11_bodylp only; it was replaced before delivery.

With the fix: LEAVE=0 and KEYDROP=0 on every cell of the final battery
(103 cells, 206 databases, the six included: moved=0 there);
`R11V791_HEADELEM_OFF=1` gives the moved patch's bytes on all 206 and on
the row; the row's bytes equal the moved patch's (the row's moves have no
element head: 0 of 3567). The fix only removes moves of the moved patch,
so on the rows measured with the moved patch (LEAVE=0) it can add none.

## Law 1: § clsPropCopyHomeTop791 (item 3)

Held-out grid G (42 cells, one template varied one axis at a time; both
views). Golden puts the property's own copy at the TOP view of the
typedef's home in every cell where golden writes one.

| axis | cells | base -> verified |
|---|---|---|
| typedef kind | byte, int unsigned, string, packed 2-D, logic scalar, integer, shortint (k01, k02, k08, k10-k13) | CMP_FAIL -> STRICT_EQUAL |
| | packed union, class typedef, enum, packed struct (k03, k04, k14, k15) | STRICT_EQUAL, same bytes (no property copy in golden or ours) |
| | typedef of a typedef, unpacked array, array typedef, real (k05-k07, k09) | CMP_FAIL, same bytes, other causes (real: golden has the copy, the 243 site mints none) |
| property | rand, local, const, protected, two variables, static rand, initialised (p01-p07) | CMP_FAIL -> STRICT_EQUAL |
| | queue (p08) | CMP_FAIL, same bytes |
| against | method formal, method return, formal and property (a01, a04, a05) | STRICT_EQUAL, same bytes |
| | method local, class localparam (a02, a03) | CMP_FAIL, same bytes, other causes |
| class | derived class in another package with its own property (q01), parameterized class (q02), derived class in the home (q04), class handle in a class of a second package (q05) | CMP_FAIL -> STRICT_EQUAL |
| | type parameter default (q03) | CMP_FAIL, same bytes (golden's copy, ours none) |
| importer | three importers, interface, explicit items, module variable only, generate-for variable, task formal, class in the importer (i01-i03, i05, i06, i08, i09) | CMP_FAIL -> STRICT_EQUAL |
| | scoped `up::P` without import (i04) | STRICT_EQUAL, same bytes |
| | program (i07) | CMP_FAIL both, moves TOWARD |

"Only scalar typedefs": the law reads no kind; it moves only the copies
the 243 site mints (lawSCopyHome36). Pair k11_logic_scalar against
k03_packed_union (one line apart). "TOP of the declaring package": q04
(derived class in the home) against q01 (derived class in a second
package: its own property's copy goes to up#TOP, not mid), with the
implementer's a02 / c01. Coverage: the law moves a copy in 27 of the 42
cells, every move TOWARD golden's instance; where it moves nothing either
golden and ours have no property copy (k03, k04, k14, k15), the copy was
already right (a01, a04, a05, i04), or ours writes no copy at all while
golden does (k09, q03: another site).

## Law 2: § ownAliasTargetInstOfHead791 (item 4)

(a) `goldlinks.py` (the implementer's) lists, per probe golden, the own
links whose head is at a package and whose target has another instance,
split by same / other name. Extended (verifier's `golinks`) over the
cached goldens of every row of the control sweep: 1875 Surelog-suite,
3398 uhdm2rtlil, 2007 sv-tests rows (7273 distinct goldens, 31 of them
UVM rows, none unreadable): 460119 own links, 445997 in the law's domain
(head at a package, same name), **0** with another instance; 13340 with
another name, 374 of those differ (left alone by the law). The target
row's golden: 6952 in the domain, 0 differing; ours base 4526 in the
domain, 3566 differing, verified 0.

(b) Boundaries on minimal golden pairs (verifier's):
- head at a package or none: H/h03_param_pkg_td against
  H/h04_param_mod_td (the typedef in the package or in the module; golden
  package/eq against none/ne), and h01 / h02 (a function return: there
  ours writes the none-headed link and the law leaves it).
- the same typedef: L/l24_same_decl_p1_unused against
  L/l04_same_name_other_pkg (`typedef p1::ff_t ff_t`): golden keeps all
  14 targets at p1 in the head's view although the names agree (M/m03:
  45). The code tests the NAME. Ours writes no own link in l04 or m03
  (base and verified: 0 links; a typedef of a typedef has no copies in
  ours), so the name test is not reached wrongly there; named as an
  abstention line in CLAUSES. A pass that writes those copies must key
  the clause on the target's declaring package, not on the name (the
  span is no key: golden gives head and target the span of p1's
  declaration). v11u478 VF/vf11 and the verifier's N/n01 (the same with
  `typedef e::mode_e mode_e`): ours' links there carry different names on
  both sides of the pair; the law leaves both (same bytes).
- grid L (24) and M (12): enum and struct typedefs (no chain, same
  bytes), localparam, two parameters, sized and unsized based literals,
  int typedef, a typedef never imported, a module localparam, an
  anonymous type, another typedef of the same package, an interface
  importer, a class parameter default, an importer function, a module
  use, a generate use; specializations read from a class property, a
  package variable, a module, an interface, a generate block, two
  specializations, a parameter argument: LEAVE=0 everywhere. l11 (an
  `export` chain) and m10 (an enum parameter given an int) are rejected
  by slang (exit 3 on both binaries): not cells.
- chains: depth one in every cell where ours writes the chain; depth
  two and three (l02, l03, m02) have no copies in ours (the residue
  below), so the fixed point's depth is not exercised beyond one link
  outside the row.

(c) The site: the walk visits every object of the serializer once
(AllObjects) and then at most six passes over the own links. Wall time
of our binary, base against moved patch (one run each, machine at load
10 to 13, so a spread of 20% is noise): uvm_test_init 143 s / 124 s,
uvm_many_to_one 72 s / 68 s, BuildUVMPkg default 9 s / 7 s, testflags
5 s / 5 s, the target row 26 s / 25 s. No rise. The collection runs at
save, after the walk; the walk only writes the instance of objects it
reads, and unreached objects are erased later as before (no object is
created).

## Item 7: the counts

The row, alias targets `uvm_field_flag_t` under the param_assigns of
class_typespec SFR_cfg_t: golden 292 heads and 292 targets, all at
uvm_pkg#TOP; base 292 heads at uvm_pkg#TOP, 292 targets at
sfr_test_pkg#DEF; verified all 584 at uvm_pkg#TOP. Over all param_assigns
of the row: golden 2710 heads (294 DEF, 2416 TOP) and as many targets,
each with its head's view; ours writes 1666 heads and 1840 targets (the
missing copies are the typedef-of-typedef residue). Over the whole row,
own links in the law's domain: ours 4526, 3566 differing in the base, 0
verified. Neither the master's 443 / 390 / 10 nor the implementer's 740 /
740 is what these keys count; the implementer's description (heads right,
targets at the last importer's DEF view, golden both at the head's view)
is what the objects show.

## Neighbours (item 5)

Passes 243, 402, 408, 467 (unitCopyOwnTsEveryPath467 calls impTsChain402),
478, 587, 112, 787, 788, 790 and their verifiers: 1079 cases, both views,
base against moved patch: 1049 the same bytes, 26 differ (the 243 site's
and the 402/408/467 import copies' cells: TOWARD only, every verdict
kept), 4 rejected by slang on both binaries (exit 3 or 4, as before).

## Residues

- L/l02_td_of_td_depth2 (the master's y02 cause): a parameter typed by a
  typedef of a typedef; golden writes 50 typespecs (39 copies of f0_t /
  ff_t under the parameter, its param_assign and the importer), ours 11
  (in y02: golden 475, ours 246). Not this pass's.
- L/l04, M/m03: `typedef p1::ff_t ff_t` (the gap of the name clause; ours
  writes no chain).
- G/k09_real, G/q03_type_param_default: golden writes the property copy,
  the 243 site mints none.
- H/h01, H/h02: CMP_FAIL on other causes (golden's links of a function
  return copy that ours does not write).
- The implementer's residues stand as it measured them (c03, c04, c05,
  e02, e03, f01-f03 elab, r03).

Surelog bugs: none found.

## Switch-off identity

Final battery (103 cells: the implementer's 32, the verifier's 29, the
26 moved neighbours, the 9 moved grep cells, y01, y02, and a08, a17, s05,
vb07, a03, e02_lptype, q01_var; both views, 206 databases):
`R11U791_OFF` = the base's bytes 206/206; `R11V791_HEADELEM_OFF` = the
moved patch's bytes 206/206; each law switch
alone = the binary without that law (law 1 off: no property copy moves;
law 2 off: no alias target moves). Rows: `R11U791_OFF` = the base's bytes
on all 33 rows run.

## Gate

Prediction (written before the gate): probe: regressions=0,
conversions=0, the fresh rows of this pass (27 of the implementer, 22 of
the verifier) EQUAL; surelog: regressions=0, conversions=0;
uhdm2rtlil: regressions=0, conversions=0; svtests: regressions=0,
conversions=1 (uvm-examples/uvm_param_vif_config_db DIFFERENT -> EQUAL).

First gate (the binary with the replaced first fix), exit 0, exactly
as predicted; its probe databases gave the four further LEAVE cells
above, so the binary changed and the gate was run again. The first
gate's lines:
- probe: `regressions=0 conversions=0 changes=0 only-fresh=49
  only-committed=0` (the 27 + 22 cases of the pass, EQUAL).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0`.
- svtests: `regressions=0 conversions=1 changes=0`: CONVERSION
  generated/uvm-examples/uvm_param_vif_config_db.sv DIFFERENT -> EQUAL.

Gate on the verified binary (the same stages, the same prediction):

exit 0, exactly as predicted:
- probe: `regressions=0 conversions=0 changes=0 only-fresh=49
  only-committed=0`.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0`.
- svtests: `regressions=0 conversions=1 changes=0`: CONVERSION
  generated/uvm-examples/uvm_param_vif_config_db.sv DIFFERENT -> EQUAL.

Per-object measure over the gate's probe databases against the
control's (every probe case whose source holds a typedef, 22443, parse
view): 22023 typespec listings identical, 49 new cases of the pass, 371
moved: LEAVE=0, KEYDROP=0, 1741 TOWARD, 222 OTHER, 1 NOKEY; agreement
with golden 11662 -> 13497 objects over the moved cases. (The first gate
moved 416 with 10 LEAVE: the six element-head cells; the 45 cases and
64 TOWARD moves fewer are the element heads the fix abstains on.)

Content scan (`scripts/content_scan.sh`, the verified gate against the
control of the base): 62012 pairs, 61961 STRICT_EQUAL, 2 RAW_STRICT_EQUAL
(r11u123canon arms/t07_nested_struct_dag16 and sv-tests tnoc: the raw
walk; both have the same typespec listing, instances included, on both
binaries), 49 ONLY_SWEEP (the new cases of the pass); content moved: the
49 new cases only. The strict comparator does not read `vpiInstance`, so
the rows' instance moves were measured per object: of the 4434 row
databases the gate keeps (surelog, uhdm2rtlil, the sv-tests rows that
are not equal), 55 moved, all LEAVE=0 and KEYDROP=0 against their
cached goldens (1755 moved objects: 1394 TOWARD, 361 OTHER; agreement
243098 -> 244835): uvm_wait_for_signal; the Surelog rows
LargeValue2Struct, MiniAmiq, ParamOverload2, SeqDriver, StructUnsizedVal
(both flag sets); the uhdm2rtlil rows 2DParameterOfInstance,
func_const_table_packed_elem_select, func_nested_case_no_default, 16
ibex_* rows, lrm_package_export, prim_lfsr_perm,
struct_param_indexed_member_read (both flag sets). None changes its
verdict (the gate). The verifier ran no Surelog on any of them (cached
goldens only).

## Landing check (master, land-change 1a)

Landed under one gate with pass 792, on top of it. The verifier's
base was the pushed head; the verified patch applies on the head
plus pass 792 without conflict (pass 792 touches other files) and
src/UhdmExporter.cpp is the verifier's byte for byte. On the
landing binary, against the landing binary of pass 792, both
modes, every run of our binary exits 0:

- The 49 equal cases of this pass: the landing binary gives the
  verified binary's bytes on every one; all read STRICT_EQUAL in
  the default mode; in the elaborated mode 46 do and three
  (r11u791repro F f01, f02, f03) read STRICT_NOTEQUAL on the
  verified and the landing binary alike (the implementer's named
  residue of that view).
- Two held-out cells of the master, `landing/z01` and `z02` (the
  y01 and y02 of the verifier's item 6). z01 (class properties and
  formals of scalar package typedefs, a parameterized class's
  typedef'd parameter, three importers): STRICT_EQUAL before and
  after; two typespecs move to golden's instance and all 31 then
  agree with golden. z02 (parameters typed by a typedef of a
  typedef through an import chain, class properties): fails
  `uhdm-cmp` before and after on the missing copies of a typedef
  of a typedef (golden 475 typespecs, ours 246, the first
  residue); 63 typespecs move in the default mode, 30 to golden's
  instance and 33 where the pairing cannot tell, none away;
  agreement with golden 127 to 161 (elaborated: 55 move, 22 and
  33, none away; 127 to 153).
- Four older held-out cells change bytes and keep their verdict
  (passes 761, 764, 768 and 772: parameters typed by package
  typedefs): measured per object with the verifier's tools, 15,
  24, 41 and 24 typespecs move in each mode, every one to
  golden's instance, none away, no key drops.
- 110 further held-out cells of passes 745 to 792 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view, as before).
- No reached key above golden's and the control's count, none of
  golden's objects lost.

### The landing gate

One full gate for passes 792 and 791 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: uvm_param_vif_config_db
of sv-tests from DIFFERENT to EQUAL, and its 49 cases fresh and
EQUAL; no row of the probe, Surelog, uhdm2rtlil and downstream
stages changes status (the gate's other sv-tests conversion is
pass 792's).

Content scan against the head's sweep: beside both passes' cases
and conversions, 425 databases change bytes and read equal by the
scan's comparators, which do not read `vpiInstance`: 371 probe
cases and 54 suite databases (27 rows in two flag sets: 16 ibex
rows, 2DParameterOfInstance, func_const_table_packed_elem_select,
func_nested_case_no_default, lrm_package_export, prim_lfsr_perm,
struct_param_indexed_member_read; LargeValue2Struct, MiniAmiq,
ParamOverload2, SeqDriver, StructUnsizedVal). They are the sets
the verifier measured per object on its own gate (371 probe cases
and 55 row databases, the 55th being uvm_wait_for_signal, which is
equal in this gate and keeps no database): no typespec leaves
golden's instance in any of them. The downstream stage reads the
moved uhdm2rtlil databases with no verdict changed.
