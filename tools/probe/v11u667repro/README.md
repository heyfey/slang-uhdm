# v11u667repro: verification of pass 667 (r11u667repro)

Verifier of pass 667 on base 1bea6bcdb (Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4), the implementer's patch applied with `git apply -3` (it was written
on 8ad517f19; pass 662 landed in between). Clause table: `CLAUSES` here (the
implementer's `tools/probe/r11u667repro/CLAUSES` stands whole). Direction in
every diff: golden = Surelog first, ours second.

## Verdict per law

| law | verdict | what changed |
|---|---|---|
| § ifaceArrWholeActualBindsElemDup667 | ACCEPT | none |
| § ifaceMemberVarIdxBound667 | ACCEPT WITH FIX | § ifaceMemberEnumIdxBound667v (gap: an enum-constant index is bound in golden) |
| § pvVarPackedAggWrap667 | ACCEPT WITH FIX | § pvVarQualEnumWrap667v (gap: the qualified-type abstention is golden's for a struct only) |
| § ifcStructMemberScanVar667 | ACCEPT WITH FIX | § ifcStructArrVarTsParentKept667v (break: a shared typedef typespec reparented) |
| ifcStructVarLeftoverErased667 | REJECT | removed with its code, its LAW lines and its clause line (user's decision of 2026-12-11, below) |

ifcStructVarLeftoverErased667 is rejected under the user's decision relayed
by the master: equality counts with the garbage collection on (the default
from pass 669), so unreached objects no longer decide a landing, and a
save-time erase that only removes them buys nothing and carries the crash
risk. Measured before removal: over 106 elaborated cells (VK, VS, VH, the
master's 21) the reached-object lists with and without the erase
(`R11U667_IFSTRUCTVARGC_OFF=1`) are identical; the erase removed 224
unreached unparented constants and nothing else. The ten target rows read
STRICT_EQUAL in both modes with it switched off. My fix of it
(ifcStructVarLeftoverRefProof667v, a listener proof) left with it.

The three remaining fixes, each under its own switch (`R11V667_OFF=1` turns
all off and gives the implementer's bytes minus the rejected law):

- **§ ifcStructArrVarTsParentKept667v** (`R11V667_TSPARENT_OFF`,
  src/ModuleEmit.cpp at the law's emitArrayVar call). A break of
  § ifcStructMemberScanVar667: emitArrayVar parents an element typespec it is
  handed at the element struct_var; the law hands it the SHARED typedef
  typespec, so a compilation-unit UNPACKED struct typedef (`typedef struct {
  logic [3:0] sub [2]; logic f; } O; ... O arr [2];`, no aggregate clone)
  lost its design parent: `struct_typespec 'O' ^struct_var`, a key neither
  golden (^design) nor the base holds (master's cell c03; VU u01, u06). The
  typedef's own parent is kept. A package typedef reached by import has its
  own clone and never moved (VU u04).
- (removed with the rejected law) ifcStructVarLeftoverRefProof667v, a
  listener proof I had added to the save-time erase: it never abstained in
  any cell; it left the patch with the erase.
- **§ pvVarQualEnumWrap667v** (`R11V667_PVQUALENUM_OFF`, src/ModuleEmit.cpp
  emitInterfaceInstance). The clause "an explicitly package-qualified type
  abstains" is narrower than golden: for `pk::e_t [1:0] v` golden writes the
  port-view packed_array_var over enum_vars (master's p02; VP q04), for
  `pk::s_t [1:0] v` it writes nets and no port-view variable (VP q01). The
  abstention now holds for a qualified element that is not an enum.
- **§ ifaceMemberEnumIdxBound667v** (`R11V667_ENUMIDX_OFF`, src/ExprEmit.cpp
  buildDottedHierPath). `p.arr[K2].a`: golden binds the index ref_obj to the
  enum_const; a parameter index stays unbound (pair VI i10e / i10p, the same
  module).

## Rebase check (note 1)

- Pass 662 meets this pass at the whole-array connection branch: in the
  ordered cells (master w01 `ca a (u, p[k])`, VW x07, x15) the 667 branch
  runs (the 610 view is absent, 613's duplicate exists) and the HighConn binds
  golden's `work@top.u[0]` at line:N:0; the 662 ordered-connection law only
  routes the connection there.
- Ten suite rows, their own control command lines, implementer's binary on
  this base and verified binary: iface_array_member_dyn_field,
  iface_modport_omits_iface_port, iface_port_member_elem_write,
  iface_array_actual_in_genscope, iface_array_member_nested_elem_field, both
  modes: STRICT_EQUAL, exit 0 (base: CMP_FAIL or STRICT_NOTEQUAL actual).
- Master's 21 cells (lc667), implementer's binary on this base: exactly the
  master's reading (exit 0 everywhere; m01, p01, p03 STRICT_EQUAL per mode;
  c01, c04, c05, c06, m03, p04 CMP_FAIL to STRICT_NOTEQUAL; w03, m04, w04
  unchanged; keys above golden and base in c03 1, m03 2, p02 2; no unreached
  rise). On the verified binary c03 has no new key (fix 1) and p02's `ev`
  objects equal golden's (fix 3). m03's two keys: the base's duplicate
  array_typespec of top's port (22:34, 22:83, also in the base) summed with
  the law's correct 7:11 ranges (1 array_net, 16 array_var: golden's).
  p02's two keys: golden's two ifb objects summed with the base's own
  home-view `v` of the qualified struct (golden packed_array_net).
- What is left in the 15 nearer cells (verified binary):

| cell | left |
|---|---|
| c01, c04, c05, c06 | the multi-line `$unit` typedef end line (implementer's named residue) only |
| c02 | end line; an operation index `p.arr[s + 2'd1]` and a hierarchical index `p.arr[p.idx]`: the index law's named abstention |
| c03 | end line; the write target `p.arr[s].sub[t].b = d` (named abstention EX e8) |
| m02 | end line; the initializer member (named abstention AV m10); unused `$unit` typedefs without their design parent (the base's, nobody's cause yet); golden's second default-mode copy of an index under the bit_select (count as the base's) |
| m03 | end line; unused `$unit` typedefs without a design parent (the base's) |
| m05 | end line; `i.ma[s].two[1]`: a second select after the indexed member (named abstention) |
| p02 | the explicitly qualified struct's HOME view: the base's packed_array_var where golden writes packed_array_net (pass 523's road; nobody's cause yet) |
| p04 | the write through a modport (implementer's named abstention PV q16) |
| p05 | a typedef that is itself a packed array of structs (`sa_t v`): logic_typespec where golden packed_array_typespec (nobody's cause yet; VP q12) |
| w01, w02, w05 | an interface-array port without a modport (`ifc i [2]`): array_typespec / interface_array of the port (pass 662's and 610's ground; implementer's WA w7) |

## Held-out grid (both modes, every cell exit 0 on all three binaries)

Built from the construct's axes before reading the implementer's cases.
Cell counts are per mode; "equal" = STRICT_EQUAL in both modes on the
verified binary.

| grid | law | cells | what varies | result |
|---|---|---|---|---|
| VK | ifcStructMemberScanVar667 | 48 | 16 member kinds (enum, packed enum array, int, integer, bit, bit vector, bit typedef, bit enum, packed union, packed struct array, struct of struct, logic-vector typedef, real, string, byte, signed logic) x first / last / only | 39 convert, 9 net-like controls equal and untouched |
| VS | same | 24 | scalar, array, 2-D array, `var`, initializer, packed array, parameterized interface, interface array of three, generate-if, module twice, generate-for of three, chain of three, module control, unpacked struct, `$unit`, interface-local, descending ranges, write through a modport, type parameter, interface array in a generate-for, plain port, no port, qualified | no key added, every firing cell nearer (template's unused unpacked typedef keeps them CMP_FAIL); module control and type parameter untouched (s19 a named gap) |
| VU | same + fix 1 | 9 | unpacked struct typedef at `$unit` / interface-local / package import / package qualified, scalar, twice, packed, net-like, module control | u01, u06 had the reparent break; fixed |
| VP | pvVarPackedAggWrap667 + fix 3 | 29 | wildcard, explicit import, qualified, `$unit`, interface-local, type parameter; struct, enum, union; one and two dims; typedef of a packed array; modport and plain port, interface array in a generate-for, chain, twice, instance array, written; qualified enum: write, 2-D, chain twice, plain port into an instance array, `var`, scalar | 18 equal; qualified struct, union, typedef-of-array, `var`: abstain (named) |
| VI | ifaceMemberVarIdxBound667 + fix 4 | 31 | index: variable, net, function / task argument, genvar, parameter, localparam, literal, loop variable, enum constant, struct member, whole element, packed select, function local; place: assign, always_comb, always_ff, function, task, generate-if; path: interface instance, interface-array element, modport, two indices, chain, twice, generate-for of three, interface-array port element; write | no key, no unreached change; every moved cell nearer; residual `endline` = `$unit` typedef quirk; enum constant gap fixed |
| VW | ifaceArrWholeActualBindsElemDup667 | 17 | array of one / three, `[0:1]`, `[1:0]`, `[2:0]`, parameterized interface (default and override), named / ordered / `.*`, generate-if, generate-for of three, nested, case-generate, body, parent twice, no modport | 15 STRICT_NOTEQUAL actual -> STRICT_EQUAL; `.*` abstains; body unchanged; no modport nearer |
| VH | all | 13 | module instance arrays, an instance array at the end of a chain, generate-for of three in a module instantiated twice, chain of three | no rise; see below |

Coverage (cells where golden shows the behaviour and the law reproduces it):
§ ifcStructMemberScanVar667 every member kind and shape except the type
parameter (s19); § pvVarPackedAggWrap667 with fix 3 every struct/enum cell
except the `var` keyword (523's fence) and a typedef of a packed array;
§ ifaceMemberVarIdxBound667 with fix 4 every single-identifier read; W every
cell but `.*`.

Objects on the final binary (604 cell-modes: both passes' cases and the
master's 21). REACHED objects: no reached key above golden's and the base's
count except p02's two (golden's two ifb port-view objects summed with the
base's own home-view `v` of the qualified struct), no new reached object
without a parent, reached objects beyond golden and golden's objects missing
never above the base. UNREACHED objects (reported, no longer deciding, user's
decision of 2026-12-11): 77 elaborated cell-modes hold more than the base,
175 objects in all, every one an unparented dimension constant the elaborator
leaves at an array_var of § ifcStructMemberScanVar667; no default-mode cell
and no other law adds one.

| cell (elaborated) | law | reached beyond golden base/verified | unreached base/verified |
|---|---|---|---|
| VH c_twice_genfor (genfor 3 x module twice) | C4 | 67 / 7 | 236 / 260 |
| VH c_instarr | C4 | 15 / 3 | 73 / 75 |
| VS s10_twice / s11_genfor3 / s08_ifarr3 / s12_chain3 | C4 | 21/5, 36/6, 33/9, 20/4 | 52/54, 116/128, 48/51, 39/42 |
| master m03 | C4 | 42 / 10 | 286 / 310 |
| VH p_twice / p_genfor3 / p_instarr, VP q15 / q16 | P | 11/1, 31/4, 11/1, 31/4, 11/1 | 36, 92, 49, 93, 22 (equal) |
| VI i21 / i22 / i25, VH x_instarr / x_genfor3_twice | index | 1/1, 4/4, 1/1, 1/1, 7/7 | 53, 134, 32, 71, 283 (equal) |
| VW x12 / x09, VH w_instarr / w_chain3 / w_genfor3_twice | W | 4/4, 5/5, 4/4, 3/3, 14/14 | 72, 95, 60, 40, 208 (equal) |

## The save-time erase (note 2): rejected

- What it did: recorded `file:line:col` of each range of an array_var
  § ifcStructMemberScanVar667 writes; after the elaborator (uhdm_main.cpp,
  after anonEnumLeftovers661v, before every save-time sweep) it erased each
  `constant` with no parent, not reached from the design, starting at one of
  those ranges (AV m6: base 1 such constant, the law without the erase 2,
  with it 0).
- Before removal I added a listener proof (no unreached object that stays
  may reach a dropped constant); it never abstained; exit 0, uhdm-dump and
  both comparators on every cell it fired in.
- Rejected under the user's decision: over 106 elaborated cells its only
  effect was 224 unreached constants, reached objects identical; the ten
  target rows STRICT_EQUAL in both modes without it. Code, switch, LAW lines
  and the implementer's clause line removed (uhdm_main.cpp and
  src/law/LawState.h are back to the base).

## Open rows the implementer moved (note 7)

- iface_array_port_elem_member_elem_read (both modes): 11 keys move, all to
  golden's count (port-view `flit` packed_array_vars and their struct_vars),
  none away; key distance 56 -> 35. Same bytes as the implementer's.
- Tnoc: the verified binary writes the implementer's bytes in both modes;
  132 keys move, all toward golden, none away; key distance 1189362 ->
  1139228 (default), 1189315 -> 1139181 (testflags).

## Switch-off identity (final binary)

`R11U667_OFF=1` gives the base's bytes and exit status; `R11V667_OFF=1`
gives the implementer's binary's bytes run with the rejected erase switched
off (`R11U667_IFSTRUCTVARGC_OFF=1`).
- Elaborated mode, 302 cells (all cases of both passes, the master's 21): identical, every cell.
- Default mode, the whole probe set (49513 cases): identical bytes and exit status, every case.

## Gate prediction (written before the gate)

- probe: regressions=0, conversions=0, only-fresh = 77 (r11u667repro) + 94
  (v11u667repro), all EQUAL.
- surelog: regressions=0, conversions=0, no CHANGE; Tnoc's content moves
  (stays CMP_NOTEQUAL).
- uhdm2rtlil: regressions=0, conversions=10: iface_array_member_dyn_field,
  iface_modport_omits_iface_port, iface_port_member_elem_write,
  iface_array_actual_in_genscope, iface_array_member_nested_elem_field, both
  modes; iface_array_port_elem_member_elem_read's bytes move, verdict stays.
- svtests: regressions=0, conversions=0, no mover: the 45 sv-tests rows whose
  source declares an interface (the only rows any law can reach) were run on
  base and verified binaries: content STRICT_EQUAL under
  `uhdm-strictcmp --canon-fullname 2` in every one.

## Gate (frozen verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

- probe: EQUAL=46540 NOT_EQUAL=651 SLANG_FAIL=1 STRICT_NOTEQUAL=2321 of
  49513; regressions=0 conversions=0 changes=0 only-fresh=171 (77 + 94, all
  EQUAL). As predicted.
- surelog: regressions=0 conversions=0 changes=0. As predicted.
- uhdm2rtlil: regressions=0 conversions=10, the five targets in both modes.
  As predicted.
- svtests: regressions=0 conversions=0 changes=0. As predicted.

Content scan against the control sweep of 1bea6bcdb: 387 rows moved = 171
fresh probe rows + 216 others. Each of the 216 was rerun with the base
binary in this tree on the gate row's own command line:
- 45 (ibex and prim rows of uhdm2rtlil, ApbSlave, SimpleUVM, MiniAmiq,
  SeqDriver, Scoreboard): the base writes the verified binary's bytes. The
  control was measured in another checkout; the path is in the database.
- 156 sv-tests rows (UVM, chapter 16 and 18): STRICT_EQUAL base against
  verified. Their bytes differ only in `__FILE__` string constants that
  hold the checkout path.
- 1 probe row (r11u123canon arms t07, compared raw because canon
  overflows): the base writes the same bytes.
- Real movers: the five targets and iface_array_port_elem_member_elem_read
  (both modes, as predicted); Tnoc (both modes; the implementer's bytes,
  132 keys toward golden, none away); and the sv-tests row
  `generated/tnoc/tnoc`, the same design. That row stays DIFFERENT; 132 keys
  move toward golden and none away; its key distance goes from 1189013 to
  1138879. My sv-tests prediction (no mover) missed this row's content. Its
  status was predicted correctly.

## Residues by cause

- `$unit` multi-line typedef end line (implementer's): VI most cells, VU u01 u03 u06 u07 u09, master c01-c06 m02 m03 m05.
- Write-target member path (implementer's EX e8 / PV q16): VI i17, VP e1, master c03 p04.
- Index not one identifier: VI i11, master c02 m05.
- Type parameter element of the scan law: VS s19.
- Explicitly qualified struct home view (523's road): VP q01 q11, master p02.
- Typedef of a packed array of structs: VP q12 q13, master p05.
- Packed union element (523's road): VP q06 q07 q19.
- `var` keyword fence of 523: VP e5.
- No-modport interface-array port (662 / 610 ground): VW x13, master w01 w02 w05.
- Template residue of VS (an unused unpacked typedef in the package): every VS cell.

## Slips of my own

- My first grids were rejected by slang (a typedef named `B` clashing with an
  enum literal; an `inout` modport on a variable; a missing cast in q18, whose illegal source left the cases): rerun
  under new names.
- One batch of cells was generated in the wrong directory and moved.
- The first placement counted cells measured in two grids twice and put q04
  and q20 (equal) under tools; moved to tests.
- The sv-tests prediction named no content mover; `generated/tnoc` (Tnoc's
  design) moved, toward golden. My interface preselection read the 45 rows
  that have a database, and this row was not among the ones I compared.
- The erase law and my proof of it cost a fix round before the user's
  decision on unreached objects; both are gone from the patch.
- No independent second verifier: this is the verify pass.

## Landing check (master, land-change 1a)

On the landing binary (the verified patch on the head after pass 669,
where the save collects what no walk reaches): the 21 held-out cells
of `landing/` and the first pair of every law's clause table, 35
cells, in both modes. Every run exits 0. Per mode: 10 cells convert to
STRICT_EQUAL, 7 go from a structural difference to a strict-only one,
5 were and stay equal, 13 stay open and none is further from golden
(dump lines nearer in 26 cells, the same in 9). Reached objects beyond
golden over all cells: 1307 before, 987 after; no cell holds more than
the base, no new object without a parent, no unreached object. One
cell is flagged by the per-key count: `landing/p02` holds two keys
above golden's and the base's count: golden's two port-view objects
summed with the base's own surplus of the same key (the named residue
"explicitly qualified struct home view"); the cell's reached objects
beyond golden fall from 25 to 12.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: 10 conversions, the five targets in both modes.
Downstream: iface_array_member_nested_elem_field EQUIVALENT to
IDENTICAL. Probe: 171 new cases, all equal. sv-tests: no row changed.
Surelog: no conversion; one open row, Earlgrey_0_1 with the test's
flags, read TIMEOUT (our exporter, 180 s) while builds ran beside the
sweep; run again alone on the same binary it reads CMP_NOTEQUAL as in
the baseline, which keeps its row. Content scan against the control
sweep: 15 pairs moved besides the 171 new cases: the ten converted
rows, iface_array_port_elem_member_elem_read in both modes and Tnoc
(the suite test in both modes, the sv-tests copy), all toward golden
by the verifier's reading (Tnoc 132 keys), all still open.
