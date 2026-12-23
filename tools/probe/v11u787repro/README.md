# Pass 787, verifier (v11u787repro)

Verifier of tools/probe/r11u787repro on the v1.96 matrix (slang v12.2,
Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). Base: the pushed head with
passes 769, 771 to 786 and 788 (pass 783 as verified). The implementer
wrote the pass on an older base; the master moved it onto this base (one
conflict in src/law/LawState.h, two appended blocks, both kept).

## Verdict

| law | verdict |
|---|---|
| explicitImportClassKeyOnly787 | ACCEPT-WITH-FIX (§ subrWildcardLifts787v) |
| ifcItemImportOwnTdOnly787 | ACCEPT-WITH-FIX (§ ifcItemKeyKeepsModuleParent787v, § subrWildcardLifts787v) |
| caSelLhsTickBinKeepsSize787v (new, the rows' next head) | verifier law |

With the three verifier laws both slave-agent rows (uvm_slave_agent,
uvm_slave_agent_multi_seq_item) read STRICT_EQUAL against their cached
goldens; uvm_wait_for_signal stays NOT_EQUAL at the order of an implicit
net (cell R/w08).

## The merge (item 1)

The moved patch builds; its 27 own cases read STRICT_EQUAL in both views on
the moved patch's binary and on the verified one. Rows on the base binary:
all three NOT_EQUAL stage 1 at hdl_top's vpiTypedef listing (golden's
class_typespec `uvm_pkg::m_uvm_config_obj_misc`). On the moved patch's
binary: the slave-agent rows at the constant `'b1` of
`assign PSEL[15:1] = 'b1;` (golden no vpiSize, ours -1), uvm_wait_for_signal
at hdl_top's vpiNet list (golden `BUS`, ours `p`): the implementer's
readings hold on this base.

## Breaks found and fixed

1. A wildcard import in a task or function body lifts golden's item filter
   (K/c02 function, c07 task, c10 begin block in a function, c09 a function
   wildcard of q that imports p; I/g16 for an interface): the moved patch
   dropped class keys there that golden and the base list (listing entries
   `p::base_t`, `p::cfg_int` 2 golden / 2 base / 0 patched in c02; ten
   entries in g16). § subrWildcardLifts787v (R11V787_SUBRWILD_OFF) adds
   those packages to both laws' lift. A wildcard in a generate block does
   not lift (c01: golden's module listing is the item's alone; the law
   reads it right).
2. The class-key re-parent of § ifcItemImportOwnTdOnly787 moved a shared
   class_typespec from the module that lists it to the interface: golden and
   the base parent `p::der_t` at module_inst work@top when the module lists
   it through `import p::*;` (g18), `import p::der_t;` (g17), a file-scope
   `import p::*;` (g01, g02) or, in the master's y02, `import p::other_t;`;
   the moved patch wrote it under interface_inst (golden 0 / base 0 /
   patched 1, the master's finding 2). § ifcItemKeyKeepsModuleParent787v
   (R11V787_MODPARENT_OFF) keeps a module_inst parent. Residue g13 (module
   item `import p::der;`): golden module, base and patched interface.

## The rows' next head (item 7a, the master's correction)

`assign PSEL[15:1] = 'b1;`: golden writes no vpiSize on `'b1` and shares
the definition's constant into the instance; ours wrote -1 (an old,
unswitched rule in ModuleEmit: "an unsized based literal keeps -1 on a
dotted/select Lhs") and the -1 sent the cell down the unsized clone legs,
which folded `'b1` to 32767 (15 bits of ones) in the instance. There is no
Surelog bug: the fold was ours. Golden grid (cells L, both views):

| cell | literal, Lhs | golden size | base | verified |
|---|---|---|---|---|
| l01 | `'b1`, part-select | none | -1, fold 32767 | EQUAL |
| l02 | `'b0`, part-select | none | -1 | EQUAL |
| l16 | `'B1`, part-select | none | -1, fold | EQUAL |
| l11 | `'b1`, bit-select | none | -1, fold 1 | EQUAL |
| l17 | `'b1`, `u.PSEL` (interface member) | none | -1 | EQUAL |
| l18 | `'b1`, struct member | none | -1, fold 255 | EQUAL |
| l19 | `'b1`, concatenation | none | -1, clone | EQUAL |
| l21 | `'b1`, part-select, two instances | none | -1, folds | EQUAL |
| l03 l04 l05 l07 l08 l09 l15 | `'b10 'h1 'd1 'bx '1 1'b1 15'b1` | -1 or sized | equal | equal, same bytes |
| l10 l12 l13 l23 | whole Lhs, procedural, declaration, generate loop | none | equal | equal, same bytes |
| l06 | `'sb1` | -1, shared | fold | residue (law does not fire) |
| l14 | `~'b1` | folded UINT:0 | operation | residue |
| l22 | part-select in an interface body | none | -1 | size right, instance cell residue |

§ caSelLhsTickBinKeepsSize787v (R11V787_TICKBINSIZE_OFF): the four Tickb
literals keep size 0 on every Lhs. One rule.

## Item 7b

uvm_wait_for_signal: hdl_top's implicit net `BUS` (an instance actual)
against the logic_nets the block import of uvm_pkg makes for names in the
package's function bodies (`p` of `uvm_process_report_message`, 190 of
them): golden lists BUS first, ours last. Smallest cell R/w08 (a package
function `process q; q = process::self();`, `child u(.a(BUS));`, an
`initial begin import p::cfg; ... end`): golden BUS, q; ours q, BUS. With
`wire BUS;` declared (R/w09) both are equal. Measured, not fixed.

## Grid (held out; cells K, I, L, W under the scratch, both views)

Axes: the item's kind (class, parameterized class, derived class, base
class, class with no typedef, enum type, enum constant, parameter, variable,
function, typedef of a specialization, typedef of a plain class), where the
item stands (header, body, begin block, task body, generate block, program),
what lifts (generate block, function body, task body, begin block, nested
module, `$unit` before and after, two packages), views (parameter override
twice, generate loop of three, siblings with item and wildcard, two tops),
name order (case, underscore, length, leading underscore), interfaces
(header, task body, modport, array, uninstantiated, parameterized twice,
shared key with a module item, a module typedef item, a module wildcard,
file-scope wildcard, function-body wildcard), literals (above).

86 cells of the first grid plus 6 lift/parent cells, both views: after the
fixes no cell has a key above golden's and the base's count, no listing
entry moves away from golden (scope-aware), and every moved key is toward
golden. Coverage (scope-aware listing distance, both views alike): of the
34 module cells whose base listing differs from golden's, 24 reach golden's
listing; the other 10 are outside both laws and keep the base's bytes or
move toward golden (a task-body item b03, a generate-block item b05, a
program b07 b08, the lift cells c02 c07 c09 c10 where golden lists the
package's other typedefs too, a package's item import f03, the generate
scope listing of c01). Interfaces: 13 of 14 (g05, a task-body item, keeps
the base's bytes). The master's y01: every moved (scope,
entry) pair is toward golden in both views (parse 12 to 6, elaborated 16
to 10); its total-count reading mixed in the generate-scope listings golden
writes and neither binary does. y02: listing distance 28 to 0, the key
`p::other_t` under interface_inst gone (fix 2).

Residues: R/c01 c02 c07 c09 c10 g16 (base residues of the module listing:
golden also lists the non-class typedefs), R/g01 (base residue), R/g13,
R/l06, R/l14, R/l22, R/w08 (item 7b), R/w09 (its control).

## Switch-off identity

115 cells, both views: `R11U787_OFF=1 R11V787_OFF=1` gives the base
binary's bytes (230 of 230); `R11V787_OFF=1` the moved patch's binary's
(230 of 230); `R11V787_TICKBINSIZE_OFF=1` the binary before the literal law
(230 of 230). No nonzero exit.

## Neighbours (items 4, 5)

3182 probe cells of passes 45, 466, 186, 418, 670, 769 to 783, 193, 529,
438, 303, 305 and their verifiers (landing cells z01, z02 included), both
views: byte-identical to the base except tools/probe/v11u783repro/cases/K/
k10_ifc_holder, which reads STRICT_EQUAL on the verified binary (base:
NOT_EQUAL; listing 4 to 0). Cells slang rejects exit 3 on both binaries.
tools/probe/v11u769repro/cases/D/d16_selfref_module_var crashes (signal 11)
under --elabuhdm on the base binary and on the verified one alike: a crash
of the base, not of this pass.

## Gate

Prediction (written before the gate): probe regressions=0 conversions=0,
the 27 implementer cases and these 25 only-fresh; surelog and uhdm2rtlil
regressions=0, conversions only rows whose difference was a `'b0`/`'b1`
on a select Lhs (none known); svtests regressions=0, conversions
uvm_slave_agent and uvm_slave_agent_multi_seq_item.

The gate on the verified binary (stages probe, surelog, uhdm2rtlil,
svtests), exit 0, as predicted:

- probe: regressions=0 conversions=0 changes=0 only-fresh=52 (27 + 25);
- surelog: regressions=0 conversions=0 changes=0;
- uhdm2rtlil: regressions=0 conversions=0 changes=0;
- svtests: regressions=0 conversions=2 (uvm_slave_agent,
  uvm_slave_agent_multi_seq_item: DIFFERENT -> EQUAL).

Content scan against the control sweep of the base (strictcmp of the
campaign, --canon-fullname 2): 61885 pairs, content moved 53: the 52 new
probe cases of this pass (ONLY_SWEEP) and one open row,
uvm_wait_for_signal (NOT_EQUAL stage 1): its first difference moves from
hdl_top's vpiTypedef listing (base: 57 class_typespecs, golden 2) to the
later net order (item 7b); object keys golden / base / verified: distance
45212 / 45212, no key moved, no key above golden's and the base's. The two
converted rows keep no database. RAW_STRICT_EQUAL: the known pair (probe
t07, sv-tests tnoc). No Surelog-suite or uhdm2rtlil row moved: no
downstream verdict can move.

No Surelog run on a UVM or large row; every golden of a row came from the
cache.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head; the verified patch applies
on it without conflict and src/ModuleEmit.cpp and
src/law/LawState.h are the verifier's byte for byte. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0:

- The 52 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  y01 and y02 of the verifier's item 6), both failing `uhdm-cmp`
  before and after on other causes (the listings golden writes in
  a generate scope and for non-class typedefs). z01 (items of
  classes beside a wildcard in a generate block, in a function
  body, of a second package): six typedef listing entries the
  head wrote under modules where golden has none are gone (the
  listing distance per owning object goes 12 to 6 in the parse
  view and 16 to 10 in the elaborated view); no entry golden has
  is lost. The count of dump lines that differ from golden's rises
  (39 to 43, 78 to 88) because golden holds lines of the same text
  in the generate scope's listing, which neither binary writes.
  z02 (interfaces and a module importing class items and typedefs
  of two packages): the listings reach golden's counts (dump
  distance 73 to 9), and the class typedef the delivered law had
  moved under an interface stays at the module, as golden's and
  the head's. No reached key above golden's and the head's count,
  none of golden's objects lost.
- 108 further held-out cells of passes 745 to 788 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view: Surelog dies
  there, as before).

### The landing gate

One full gate for passes 787 and 790 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: uvm_slave_agent and
uvm_slave_agent_multi_seq_item of sv-tests from DIFFERENT to
EQUAL, and its 52 cases fresh and EQUAL; no row of the probe,
Surelog, uhdm2rtlil and downstream stages changes status (the
gate's three other sv-tests conversions are pass 790's).

Content scan against the head's sweep: beside both passes' cases
and conversions, the open row uvm_wait_for_signal moves toward
golden (its first divergence goes from the typedef listing to the
order of an implicit net, cell R/w08), and one equal probe case,
v11u730repro R/pc7 (a package struct parameter read under three
instances of a module with a header wildcard import), changes
bytes: its dump holds the control's lines in another order (among
the copies of one packed-array typedef the copy of the second
instance's parameter is created before the first instance's);
the comparators read no difference and neither order is golden's.
The binary of this pass alone gives those bytes. Nowhere else.
