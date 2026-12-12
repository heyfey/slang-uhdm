# v11u685repro: the verifier of pass 685

Base 9ed2348a1 (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch applied (r11u685repro). Every cell below is judged on
golden against the base binary against the verified binary, in the default
and the `--elabuhdm` mode. A cell is judged by object identity
(`idlist195`, key = kind, name, line, parent kind): the key distance to
golden, golden's objects missing (`go`), our objects beyond golden (`oo`)
and `idnew` (a key above both golden's and the base's count), and by the
order-free distance of the dumps (multiset of lines).

## Verdict per law

| Law | Verdict |
|---|---|
| § ifaceLocalVecTdVarClone685 | ACCEPT-WITH-FIX (§ ifaceTdBareNameBoundAbstain685v) |
| § ifaceHdrViewGenScopeLine685 | ACCEPT |
| § ifaceHdrLowConnGenScope685 | ACCEPT |
| § ifaceHdrPassthroughHc685 | ACCEPT |
| § ifaceHdrSameNameGenBindsView685 | ACCEPT-WITH-FIX (§ ifaceHdrSameNameOwnScopeAbstain685v) |
| § modTdCastSiteTs685 | ACCEPT-WITH-FIX (§ castSiteCopyKeepsRef685v) |

## What broke and the fixes

### 1. § modTdCastSiteTs685 lost golden's objects (the master's finding)

Reproduced on the implementer's binary (master's q05, three instances of
`des`): elaborated mode key distance 219 to 227, go 194 to 208,
order-free 1518 to 1606; `struct_typespec hdr_t / loc_t ^-` golden 1,
base 2, implementer 4 in both modes (`idnew=2`). The same in every
two-instance cell of the implementer's own grid (C c02, c03, c08, c09,
c11, c13: `idnew=1`, and in the elaborated mode go +1), and in C c14
(elab go 23 to 28).

Decoded on golden by object identity: in EVERY instance (the first one
too) golden binds a per-cast COPY of the typedef (struct, union, enum,
logic, int, real ...) whose parent is the cast's ref_typespec (q05
default: `struct_typespec hdr_t ^ref_typespec` 6, `loc_t` 3, `enum en_t` 3,
`logic vec_t` 3). In the elaborated mode that copy's parent is the
ref_typespec of the instance's EARLIER copy of the assignment, which
golden therefore keeps (`\_weaklyReferenced:`: the struct copy, its
ref_typespec, the operation and the cont_assign, `cont_assign 20:10
^module_inst u0/u1/u2` twice each). Ours: pass 260 (§ castStructInstCopy260)
already makes that struct copy, but § contAssignLhsTsUnparented134
unparents every object of the typedef's key (kind, name, location),
the copy included; the implementer's law then bound that copy (now
parentless, `^-`) where the base had bound a logic placeholder whose
parent chain kept the earlier assignment; for an enum or a vector typedef
the law bound the shared listing object and the re-parenting at the cast
moved THAT object.

Fix § castSiteCopyKeepsRef685v (`R11V685_CASTSITECOPY_OFF`,
src/ExprEmit.cpp, src/UhdmExporter.cpp, state `castSiteCopy685v` in
src/law/LawState.h): where § modTdCastSiteTs685 binds in a re-emitted
continuous assignment or process, the bound object is a per-cast copy
parented at the cast's ref_typespec (pass 260's deep copy for a struct,
union or packed array; a shallow copy for logic, bit, enum and the integer
keywords), and § contAssignLhsTsUnparented134 leaves those copies where
they are. A kind the copy does not cover (real, string; a struct whose
member has a default value) makes the law abstain (base bytes).

| cell (default / elab) | base -> implementer | base -> verified |
|---|---|---|
| q05 key distance | 201->179 / 219->227 | 201->167 / 219->185 |
| q05 go | 179->163 / 194->208 | 179->155 / 194->170 |
| q05 idnew | 2 / 2 | 0 / 0 |
| q05 order-free | 1189->1059 / 1518->1606 | 1189->979 / 1518->1288 |
| C c02, c03 key distance | 34->30 / 39->40 | 34->28 / 39->33 |
| C c09 | 44->40 / 49->50 | 44->38 / 49->43 |
| C c11 | 30->26 / 35->36 | 30->24 / 35->29 |
| C c13 | 28->24 / 33->34 | 28->22 / 33->27 |
| C c14 | 24->23 / 24->28 | 24->22 / 24->22 |
| VC ca_local_union_2 (verifier) | 24->23 / 24->28 | 24->18 / 24->18 |
| VC ca_local_int_2 (verifier) | 14->13 / 19->23 | 14->12 / 19->17 |
| VC ca_local_parr_2 (verifier) | 27->26 / 32->36 | 27->21 / 32->26 |

Every cast cell, both modes: `idnew=0`, no key further from golden than
the base, no cell with fewer of golden's objects than the base, no
order-free distance above the base's. The first instance (u0) keeps the
base's binding (golden's copy there is a residue, VC ca_port_struct_1),
and a cast in a generate block's assignment is not re-emitted (VC
gen_port_struct_*, genfor3_port_struct_*: residues at other objects).

InterfaceTypedefAlias moves with this law; narrowed or rejected it would
lose that row's one key (22 to 21, the second instance's `hdr_t'(d)`).

### 2. § ifaceHdrSameNameGenBindsView685 too wide

VN vn01: `tys t(); fif x(t);` both in one generate block. Golden binds the
local `interface_inst t 7:0 ^gen_scope`; the law bound x's view (default
mode: STRICT_NOTEQUAL actual where the law switched off reads STRICT_EQUAL;
key `interface_inst t 7:0 ^gen_scope` golden 1 base 1 law 0). Declared one
generate block further out (vn16, the instance inside `if (1) begin : k`;
vn13) golden binds the view as the law says. Fix
§ ifaceHdrSameNameOwnScopeAbstain685v (`R11V685_SAMENAMEOWN_OFF`,
src/ModuleEmit.cpp): the law abstains when the name is declared in the
instance's own generate block. vn01 now STRICT_EQUAL in both modes.

### 3. § ifaceLocalVecTdVarClone685 minted a constant golden lacks

VT vt10, vt11, vt12, vt13: a packed bound written as a bare name (`[W:0]`,
`[W*L-1:L]`, a localparam `[LP:0]`, `(L)`): golden's clone reuses the
parameter's value constant (located at the parameter's default, 1:56); the
computed bound minted `constant 2:24 ^range` (idnew=1). Fix
§ ifaceTdBareNameBoundAbstain685v (`R11V685_TDBARENAME_OFF`): the law
abstains there (base bytes; residues vt10 to vt13). Pair vt11 / vt14
(`[W:0]` against `[W+0:0]`, vt14 STRICT_EQUAL).

## Held-out attack grid (cases/VC, VN, VT; written before reading the implementer's cells)

Axes varied: instance count 1, 2, 3; the same and different interface
parameters (`_2diff`); cast site (continuous assignment, always_comb,
function, generate-if, generate-for of three); typedef kind (struct
through the port, local struct, union, local vector, port vector, enum,
int, byte, bit vector, two packed dimensions, packed array of struct,
real); the actual declared at module level, in the instance's generate
block, in an enclosing generate block; named and positional connections;
two header ports; generate-if with else; for + if nesting; an interface
array element actual; a modport header port; a pass-through port three
iterations deep with two instances; typedef variables two per declaration,
unpacked variable, signed two-dimension typedef, interface in a
generate-for of three with per-iteration W, interface in a child module
instantiated twice, function locals, always_ff, unsized and hex bounds,
an interface array, bare-name bounds.

| grid | cells | verified STRICT_EQUAL (d/e) | base STRICT_EQUAL (d/e) | breaks |
|---|---|---|---|---|
| VC | 43 | 26 / 16 | 13 / 11 | 0 |
| VN | 15 | 13 / 13 | 0 / 0 | 0 |
| VT | 14 | 9 / 9 | 0 / 0 | 0 |

Coverage, the cells where golden shows the behaviour the laws act on:
VN 13 of 15 reproduced (residues vn08 interface-array actual, vn12
modport header: other objects, unchanged); VT 9 of 14 (residues vt02
unpacked variable, vt10 to vt13 bare-name bounds: abstention); VC: the
second and later instances' casts reproduced in every module-scope
continuous-assignment cell; residues the first instance's copy and the
generate-block casts.

## Implementer's grid and the master's cells, verified binary

All 66 implementer cells and q01 to q05, both modes: no break (no
pristine STRICT_EQUAL cell left), no `idnew`, no `go` or key distance
above the base, no order-free distance above the base. q01 to q04 as the
implementer's binary (q01 go 262->46 / 306->90, q03 23->11 / 40->16, q04
27->4 / 72->24). C c01, c02, c03, c06, c09 (tests/probe/r11u685repro)
read STRICT_EQUAL in the default mode and CMP_FAIL in the elaborated mode
on the base and on the verified binary alike (c01, c06: one instance, the
law does not fire; the probe stage judges the default mode).

## Switch-off identity

141 cells x 2 modes (implementer's, verifier's, master's q01 to q05):
`R11U685_OFF=1` = pristine bytes 282/282; the six law switches together =
pristine bytes 282/282; `R11V685_OFF=1` = the implementer's binary's bytes
282/282; the three fix switches together = the implementer's bytes
282/282.

## Gate prediction (written before the gate ran)

- probe: the implementer's two movers (CONVERSION v11u309repro
  VG/vg05_gen_iface_child, CHANGE r11u313repro GQ/q13_iface_port_iface_gen),
  the 87 new cases of 685 as only-fresh, no regression.
- surelog: no verdict mover; content moves InterfaceTypedefAlias and Tnoc
  (toward golden).
- uhdm2rtlil: CONVERSION iface_actual_named_like_child_port and
  iface_port_flat_wrapper, both modes (4); content moves
  iface_actual_child_port_name_outer_genscope.
- svtests: no verdict mover (content may move the generated tnoc rows).

## Gate (verified binary, `probe surelog uhdm2rtlil svtests`): exit 0

- probe: `regressions=0 conversions=1 changes=1 only-fresh=87`
  (CONVERSION v11u309repro/cases/VG/vg05_gen_iface_child, CHANGE
  r11u313repro/cases/GQ/q13_iface_port_iface_gen line(3) -> fullname(1)),
  as predicted.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`
  (iface_actual_named_like_child_port and iface_port_flat_wrapper, both
  modes), as predicted.
- svtests: `regressions=0 conversions=0 changes=0`.

## Target rows (gate databases against the control sweep of 9ed2348a1, golden's objects by key)

| row (both modes alike) | key distance | go | oo | idnew |
|---|---|---|---|---|
| iface_actual_named_like_child_port | 16->12 | 2->0 | 14->12 | 0 |
| iface_port_flat_wrapper | 48->16 | 44->12 | 4->4 | 0 |
| iface_actual_child_port_name_outer_genscope | 51->38 | 7->1 | 44->37 | 0 |
| InterfaceTypedefAlias | 22->21 | 9->9 | 13->12 | 0 |
| Tnoc default / testflags | 1098500->1098320 / 1098471->1098291 | 758353->758263 / 758340->758250 | 340147->340057 / 340131->340041 | 0 |
| Earlgrey_0_1 default / testflags | 32984 / 40998 unchanged | unchanged | unchanged | 0 |
| ibex_pmp | 1242 unchanged | 842 | 400 | 0 |

No key of any of these rows is further from golden than the base. The
keys left in the two converted rows, by the base's count (none moved by
the pass, `go_n <= go_p`): iface_actual_named_like_child_port, all ours
beyond golden: `int_typespec 9:27 ^ref_typespec` 2/6/6 (golden / base /
pass), `parameter K 9:31 ^interface_inst receiver_if` 1/3/3, `^interface_inst
receiver_if_local` 0/1/1, `^interface_inst sender_if` 0/1/1, `ref_typespec
^parameter K` 5/9/9; iface_port_flat_wrapper: `parameter ADDR_WIDTH /
DATA_WIDTH ^param_assign` 2/0/0 each against `^interface_inst in / out`
0/1/1 each, `int_typespec 16:13 / 17:13 ^ref_typespec` 6/4/4,
`logic_typespec 19:9 ^logic_net clk`, `20:9 ^logic_net rst_n` 4/2/2: the
port-view parameter parents (pass 678's abstention) and the typespecs
under them.

## Content scan (gate against control/9ed2348a1)

56325 pairs differ in bytes: 56023 STRICT_EQUAL, 1 RAW_STRICT_EQUAL, 87
ONLY_SWEEP (the 51 + 36 new probe cases of 685), content moved 214 (after
the fence):

| rows | count | read |
|---|---|---|
| the two probe movers (vg05, q13) | 2 | gate movers, toward golden |
| iface_actual_named_like_child_port, iface_port_flat_wrapper, both modes | 4 | gate conversions |
| iface_actual_child_port_name_outer_genscope, both modes | 2 | toward golden (51->38 keys, go 7->1, idnew 0); its uhdm2rtlil database moved with the verdict not equal: the one place a downstream verdict can move |
| InterfaceTypedefAlias, both modes | 2 | toward golden (22->21, idnew 0, no key worse) |
| Tnoc, both modes (RAW_STRICT_NOTEQUAL actual) | 2 | toward golden (-180 keys, go -90, oo -90, idnew 0, no key worse) |
| sv-tests generated/tnoc (RAW_STRICT_NOTEQUAL actual) | 1 | toward golden: 1098205->1098025 keys, go 758108->758018, oo 340097->340007, idnew 0, no key worse |
| path rows: the ibex rows, prim_lfsr_perm, the UVM rows, ApbSlave, sv-tests chapter / generated / testbenches / uvm rows | 201 | the pristine binary run on each row's own command line in this worktree reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database: 201 of 201 |

## Residues

- First instance of a module cast: golden's per-cast copy (VC
  ca_port_struct_1, every u0).
- Casts in a generate block's continuous assignment (VC gen_*,
  genfor3_*): not re-emitted, other objects.
- Real / string typedef casts (VC ca_local_real_2): the law abstains.
- Bare-name packed bounds of an interface typedef (VT vt10 to vt13).
- An unpacked variable of the typedef (VT vt02), the implementer's t10,
  t13, t18, t20, t23.
- Interface-array element actual (VN vn08), modport header port (VN vn12).

No unreached-object table is needed by the decision rules of 2026-12-11;
unreached objects were not counted.

## Landing check (master, land-change 1a)

The verified patch on the head after passes 682 and 684, landing
binary against the binary of that head: 5 held-out cells
(`landing/`, the cells q01 to q05 of the notes above) and the first
pair of every clause table, 23 cells, both modes. Every run exits
0. Default mode: 12 convert to STRICT_EQUAL, 6 stay equal, 5 stay
open; elaborated mode: 10 convert, 5 stay equal, 8 stay open. No
cell holds fewer of golden's objects than the base (over all cells
golden's objects missing 1470 to 811; `landing/q01` 262 to 46 and
306 to 90, `landing/q05`, the cell the first check sent back, 179
to 155 and 194 to 170), none holds a key above golden's and the
base's count, none a new object without a parent that golden does
not have; reached objects beyond golden over all cells 407 to 254.

Two cells read MORE lines in a plain diff of the dumps than the
base in the default mode (`landing/q05` 1529 to 1557; the first
cell of § castSiteCopyKeepsRef685v's pair, which converts to
STRICT_EQUAL, 275 to 310). Measured without regard to line order
(the multiset of dump lines, object numbers normalised) both are
nearer in both modes: q05 1189 to 979 and 1518 to 1288, the pair
cell 193 to 152 and 224 to 181. The plain diff rises because the
per-cast copies are printed at another place of the dump; the
order-free distance and the object lists are what the check reads.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil 4 conversions
(iface_actual_named_like_child_port and iface_port_flat_wrapper in
both modes). Surelog, sv-tests and downstream: no row changed.
Probe: 87 new cases, all equal; one older case converts
(v11u309repro VG vg05_gen_iface_child) and one changes its strict
detail (r11u313repro GQ q13_iface_port_iface_gen, line(3) to
fullname(1)). Content scan against the control sweep: beside the
movers three open rows and one sv-tests row moved, all nearer:
iface_actual_child_port_name_outer_genscope 51 to 38 keys
(golden's objects missing 7 to 1), InterfaceTypedefAlias 22 to 21,
Tnoc 1098506 to 1098326 (golden's objects missing 758353 to
758263) and the generated tnoc row of sv-tests with it.
