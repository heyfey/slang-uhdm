# Pass 641, verifier (v11u641repro)

Verdict: **ACCEPT-WITH-FIX** (round 2 after the landing check; all four laws
kept; four breaks fixed by abstentions, the elab leftovers collected; first round:
three breaks fixed by
abstentions, one gap closed by an extension, each under its own switch).
Base 1c94cb2ca (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch rebased onto it. Direction: LHS / `-` / golden =
Surelog v1.96; RHS / `+` = ours.

## 1. Reproduction (implementer's binary on the new base)

- Eight suite rows, `tests/sweep.sh --filter` both modes: Surelog
  BitsIfaceTypeParamMember d/t, uhdm2rtlil bits_iface_typeparam_member,
  iface_typeparam_struct_var_member, iface_typeparam_struct_member_bind d/t:
  CMP_NOTEQUAL -> CMP_EQUAL (strict equal), regressions=0. Reproduced.
- Probe stage over `r11u641repro`: 52 of 52 EQUAL. Reproduced.
- The implementer's grid, 74 cells x 2 modes: 18 / 14 cells equal before and
  after (d / t); every other cell nearer golden or at the base's bytes
  (gn <= gp in every cell); no object neither golden nor the base has
  (`idnew.py`) in the default mode. Reproduced.
- Switch-off identity: `R11U641_OFF=1` = pristine bytes on 148 of 148 cells
  (74 x 2 modes) and on 420 of 420 earlier probe cells (210 cases with an
  interface and a type parameter, x 2 modes, `--single-unit`); the four
  implementer switches set together = pristine on 148 of 148. Of those 210
  earlier cases the patch moves only the two the implementer predicted
  (r11u153verify tn/j11_iface_via_port, v11u281repro VI/vi35_pkg_struct_default).

Round 2 verified binary, on every case of both pass directories (156 cases
x 2 modes = 312 cells): `R11U641_OFF=1` = pristine bytes 312 of 312,
`R11V641_OFF=1` = the implementer's binary's bytes 312 of 312; on the 210
earlier interface type-parameter cases `R11U641_OFF=1` = pristine 420 of 420.
Round 1 binary, on every case of both pass directories (149 cases x 2
modes = 298 cells): `R11U641_OFF=1` writes the pristine binary's bytes in 298
of 298; `R11V641_OFF=1` writes the implementer's binary's bytes in 298 of 298.

## 2. Attack grid (held out: `chan #(parameter type DT = ...)`, member `data`, child `sink`)

Axes: the default's form (bit, byte, shortint, longint, integer, int, int
unsigned, logic signed, logic [0:3], reg, bit [3:0], a package / $unit typedef
of a vector or of int, an enum, a union, structs whose members are bit, int,
enum, a nested logic struct, a packed logic array, a typedef of a typedef, a
chained `type DT = ET`, a default over a value parameter `logic [W-1:0]`, no
default); override none / int / struct; the port form (interface port,
modport, generic `interface`, grandchild, two children, array element,
generate loop, interface port of an interface, module with a parameter,
procedural read, home and port read, two instances with two overrides into
one child, virtual interface); the home view's override form (parent's
typedef, typedef of typedef, two instances, the parent's own type parameter
named / anonymous, generate block, interface array, unpacked struct, struct
of bit / int / nested, an interface inside an interface, body-declared
`parameter type`, mixed with a value parameter, default bit / byte / enum,
`var` keyword, two declarators, $unit struct); the parameter list (two type
parameters, one overridden, no default, a value parameter overridden, a
`localparam type`, body-declared parameter, modport, two children).
96 cells x 2 modes.

What all cells share, and the cell that flips it: one interface definition
(b_twoovr_onesink, c_two_inst_diff: two instances); `data` read by a
continuous assign (b_taskread: always_comb); one member (d_two_decl,
c_two_members); no modport (B/b_modport_ovint, D/d_modport_*); the instance in
the module body (b_genloop, c_gen_block, c_in_interface); no package
(A cells with pk); a plain port (b_generic, b_paramport).

### Breaks found (pristine wrong, patched adding an object golden lacks)

| cell | law | patched wrote | golden | fix |
|---|---|---|---|---|
| C/c_var_kw (`var DT data;`, `#(.DT(pay_t))`) | ifcTpStructMemberVar641 | struct_var over pay_t | logic_var over the default | § ifcTpVarKwAbstain641v (R11V641_VARKW_OFF): abstain on `var` |
| C/c_ptp_anon, c_parent_tp (`#(.DT(P))`, P defaulted to an anonymous struct) | ifcTpStructMemberVar641 | struct_var over the base's orphan anonymous struct_typespec, then parented at the struct_var | struct_var over a clone parented at the instance's type_parameter | § ifcTpAnonOvrAbstain641v (R11V641_ANONOVR_OFF): abstain on an anonymous override |
| A/a_pkw_noov, a_unitw_noov (`type DT = pk::w_t`, a vector typedef) | ifcPortViewTpDefault641 | logic_var over an unparented `w_t` copy | logic_var over the package's own `pk::w_t` | § pvTpNamedLogicDefault641v (R11V641_PVNAMEDLOGIC_OFF): abstain on a named logic default |

All three are back at the base's bytes (pn = pristine for that member).

### Gap closed

| cells | golden | implementer | fix |
|---|---|---|---|
| A/a_{bit,byte,shortint,longint,integer,bitvec}_{noov,ovint}, D/d_modport_*, d_port_*_ovstruct, d_home_and_port_bit | the port view's variable is the default's kind (bit_var, byte_var, ...) over the definition's default object | base: the override's kind (int_var) or the default's kind over a stand-in at the `T` token | § pvTpDefaultAtoms641v (R11V641_PVATOM_OFF): the same rule over the integer-atom and bit-vector defaults |

Not taken (residues, at the base's bytes or nearer): enum default (golden
enum_var, a_enum_noov), union default (union_var), `var` in the home view,
anonymous override, named vector default, body-declared `parameter type`
(l_bodytp: our default map holds no object for it), no default (l_nodefault),
member in a generate block of the interface (d_gen_member, untouched),
unpacked struct, typedef of a typedef and an override through another type
parameter (pn SAME), interface instance inside an interface
(c_in_interface), virtual interface (b_virtual: an interface_typespec end
column, the base's), $unit struct (endcol, as the implementer's k22).

### Restating "net-like" and "the member scan demotes" (golden, port view, no override)

| default struct members | golden port-view member | cell |
|---|---|---|
| all logic | none (io_decl struct_net under a modport) | Q q17, A a_anons_noov |
| a nested struct of logic | none | h-grid a_pksn_noov |
| a packed array of logic | none | h-grid a_pksa_noov |
| a bit member | struct_var | h-grid a_pksb_noov |
| an int member | struct_var | h-grid a_pksi_noov |
| an enum member | struct_var | Q q19, h-grid a_pkse2_noov, a_unitse_noov |

The law's `structTsIsNetLike` matches golden on every row.

### Coverage

Verifier grid as kept (the A cells rewritten without the shared package,
whose typedef-of-enum `se2_t` carried an unrelated ref fullname difference):
75 cells x 2 modes, golden differs from the base in all 75; STRICT_EQUAL on
the verified binary in 58 of 75 in both modes (the cases under
tests/probe/v11u641repro), 17 residues under tools/probe/v11u641repro (each
at the base's bytes or nearer, gn <= gp; six of them the law does not touch,
pn = SAME). The first grid (96 cells with the package) is the same reading
plus the package's difference. No cell has an
object neither golden nor the base has in the default mode. The elab-mode leftovers the first round named (b_genloop,
qp15) are collected in round 2 (§ pvTpListGc641v, below).

### Implementer's pairs

Every pair diffed: kp*/k01-k17/q02-q11/q02-q08/qp04-qp12 differ in the one
property (1 or 2 lines). qp16/qp04 and qp01/qp02 differ in the reader alone (a
child module through a port against a direct read). q19/q17 differ in the
enum member and an unused second typedef in the package (not minimal by one
unused line; the enum boundary is confirmed by the h-grid rows above).
k23/k25: a local typedef against a package one.

## 2b. Round 2: the landing check's send-back (the member's declarator)

What fired: `interface bif #(parameter type T = int) (); T u [2];` read through
an interface port (tools/probe/v11u641repro/cases/N n07). `portTypeParam` reads
only the declaration's TYPE syntax (`T`), not the declarator's unpacked
dimensions, so § ifcPortViewTpDefault641 took `T u [2]` for `T u;` and wrote a
scalar `int_var 'u'` where golden and the base hold an array_var (range,
array_typespec, element int_var): ten golden objects gone, dump diff 18 -> 62.

Fix: § ifcTpPlainDeclarator641v (R11V641_DECL_OFF): every site of the pass
(the port-view default, the home-view struct_var, both struct_net typespec
sites) acts only on a declarator without unpacked dimensions. n07 is now
nearer golden than the base (16 / 20 dump lines against 18 / 22, d / t; no
golden object missing), the home twin n06 at the base's bytes.

Elab leftover: § pvTpListGc641v (R11V641_TPLISTGC_OFF). The port view lists
the DEFINITION's type_parameter; when that view is under a generate scope
(the interface or the child), the elaborator's clone re-points the shared
object's vpiTypespec to a fresh ref_typespec per copy, and the earlier ones,
the exporter's own first reference among them, stay below the object
unreached. Surelog saves with garbage collection on, golden has none. After
the elaborator, the ref_typespecs below an object this law listed that the
design no longer reaches leave the serializer; nothing else is touched. n11
(child under `if` generate), b_genloop and qp15 (elaborated) now hold no object
beyond golden and the base (idnew empty); the default mode is untouched (the
collector runs only around the elaborator).

Declarator grid (`tools/probe/v11u641repro` E residues; generator in the
verifier's scratch): 7 defaults (logic, int, bit, byte, integer, logic [3:0],
a demoted struct) x 18 declarator forms (`T u;`, `[2]`, `[0:1]`, `[2][3]`,
`[N]`, `[]`, `[$]`, `[string]`, `[int]`, `T [1:0] u [2]`, `T u, v [2];`,
`T v [2], u;`, `T u [2] = '{...}`, `const T u = '0;`, a generate block of
the interface, a function local of type T, a function argument of type T, a
modport listing the array) x override none / struct x port and home view: 492
cells x 2 modes, 2 rejected by slang. In every cell: no object beyond golden
and the base, no object golden and the base hold that ours lacks (idmiss),
dump diff never larger than the base's. The plain declarator: STRICT_EQUAL in
13 of 14 cells in each view (the 14th, a demoted struct default without
override, is the base's home-view road); every other declarator is the base's
kind of object (pn SAME in the home view; in the port view only the type
parameter list of § ifcPortViewTypeParamList641 differs, and `[N]` with its
localparam lists nothing). Gap named: golden's port view of `T u [2]` under a
struct override is an array_var whose element is the DEFAULT's kind (the law's
rule), where the base writes none (E port_int_u2_ovs).

## 3. Prediction of the gate's movers (written before the gate)

- probe: only-fresh = the 52 implementer cases and the 61 verifier cases (round 2: 58 + n08, n11, n12);
  conversion v11u281repro VI/vi35_pkg_struct_default; no other row.
- surelog: BitsIfaceTypeParamMember d/t CMP_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil: bits_iface_typeparam_member, iface_typeparam_struct_var_member,
  iface_typeparam_struct_member_bind d/t.
- svtests: no conversion (the target rows have an interface type parameter
  read through a port view, and an sv-tests row needs every other object
  equal too); content may move in open rows with such interfaces.

## 4. Gate and content scan (round 2, frozen binary of this tree)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

- probe: regressions=0 conversions=1 (v11u281repro VI/vi35_pkg_struct_default
  STRICT_NOTEQUAL -> EQUAL) only-fresh=113 (52 implementer + 61 verifier
  cases, all EQUAL)
- surelog: regressions=0 conversions=2 (BitsIfaceTypeParamMember d/t)
- uhdm2rtlil: regressions=0 conversions=6 (bits_iface_typeparam_member,
  iface_typeparam_struct_member_bind, iface_typeparam_struct_var_member d/t)
- svtests: regressions=0 conversions=0 changes=0 (EQUAL=1786 of 2346)

Every mover predicted, none other (round 1's gate read the same).

Content scan against the control sweep of 1c94cb2ca (run in the main
checkout): 323 pairs with moved content = 113 ONLY_SWEEP (the new cases), the
9 gate movers, and the same 201 open rows as round 1 (UVM rows of the Surelog
suite and sv-tests, ApbSlave a column, the ibex rows and prim_lfsr_perm, 156
sv-tests rows). The 45 suite rows and every third sv-tests row (52): the
pristine binary on the row's own command line in this worktree against this
gate's database, `uhdm-strictcmp --canon-fullname 2` STRICT_EQUAL in 97 of 97. The pass
moved no open row; the difference against the control is the checkout path.
No uhdm2rtlil row moved bytes while staying not equal.

## Landing check (master, land-change 1a)

First round (on the verifier's first patch): 26 held-out cells on the
axes the grid varied least (n01 to n26: how the interface and the child
are written around the member). One cell was further from golden than
the base, in both modes: n07, a member with an unpacked dimension
(`T u [2]`, T = int) read through an interface port, where golden and
the base hold an array_var and the patch wrote a scalar int_var (ten of
golden's objects gone). A second cell, n11 (the child under a
generate-if, elaborated mode), held two unreachable ref_typespecs under
the listed type_parameter that neither golden nor the base has. The
patch went back for a round on the declarator axis; the verifier's
answer is ifcTpPlainDeclarator641v and pvTpListGc641v above.

Second round, on the landing binary (the patch verified on 1c94cb2ca,
applied on the head after passes 642 and 637; one append conflict in
src/law/LawState.h, both sections kept): the same 26 cells and eight new
ones on how the child USES the member (u01 to u08: read in an
always_ff, passed to a grandchild's port, to a function argument, in a
concatenation, a part-select, `$bits` of it in a localparam, written by
member, two interface ports with two overrides). 34 cells, both modes,
read by the list of all objects and `idnew.py`; the cells are under
`landing/`.

- No cell is further from golden than the base: the count of objects
  beyond golden and of golden's objects missing does not rise in any of
  the 68 readings, and `idnew.py` prints nothing in all of them.
- 28 cells move in both modes. 24 reach STRICT_EQUAL in both: n01, n05,
  n08 to n13, n15 to n20, n22 to n24, u01 to u05, u07, u08. Four move
  nearer: n02 (the interface assigns its own member: STRICT_NOTEQUAL
  fullname), n07 (now STRICT_NOTEQUAL line: the array_var is golden's
  and the base's), n04 (a typedef of T in the port view, dump lines 20
  to 18), u06 (`$bits` of the member in the child's localparam, 112 to
  66).
- Six cells keep the base's bytes, golden differs from both binaries
  (residues): n03 (a typedef of T, home view), n06 (unpacked array
  member, home view), n14 and n26 (a named struct default with bit or
  int members, no override), n21 (an int default overridden by a typedef
  of int), n25 (a `localparam type` of T).

Clause pairs rerun on the landing binary: the first pair of every law
of both clause tables (20 cells). Sources diffed: each pair differs in
its property (the view the member is read in, one localparam, the
member's type, the `var` keyword, the override named or anonymous, the
default named or not, the default's kind, the declarator, the generate
scope). Golden differs across each pair as the clause states: the
variable of the port view is of the default's kind against the home
view's override kind (qp01 / qp02, qp16 / qp04), a logic_var under
`var` against a struct_var (c_var_kw / c_plain), an array_var against a
scalar (n07 / n08); under the generate-if the garbage-collection switch
removes two objects and none without it (n11 / n12, elaborated).

### The landing gate

Full gate on the landing binary at the head after passes 642 and 637:
exit 0, `regressions=0` on all five stages. Surelog 2 conversions
(BitsIfaceTypeParamMember, default and testflags); uhdm2rtlil 6
(bits_iface_typeparam_member, iface_typeparam_struct_member_bind,
iface_typeparam_struct_var_member, both modes); probe 1 conversion
(v11u281repro VI/vi35_pkg_struct_default) and 113 new cases, all EQUAL;
sv-tests no mover; downstream bits_iface_typeparam_member EQUIVALENT to
IDENTICAL. Every mover is one the verifier predicted.

Content scan against the control sweep: the nine gate movers and the 113
new cases; no other pair, no open row moved. Byte comparison of the suite
stages: the converted rows alone.
