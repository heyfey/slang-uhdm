# Pass 701, verifier (v11u701repro): ACCEPT-WITH-FIX

Verifier of pass 701 (tools/probe/r11u701repro) on its own base d33621410
(Surelog / UHDM v1.96, uhdm2rtlil v0.71.4), in the implementer's tree as it
left it (no rebase). Four fixes of the verifier, each switched
(`R11V701_OFF` drops all four and gives the implementer's bytes):

- § pvPlainChainAbstain701v (`R11V701_PVPLAINCHAIN_OFF`, ModuleEmit.cpp at
  the module port view, ParamEmit.cpp in § pvImpPatCopyRefNamed701's guard,
  `pvPlainChain701v` in LawState.h)
- § tdElemPortAbstain701v (`R11V701_PORTELEM_OFF`, TypeEmit.cpp in
  § tdElemElabCopyOtherScope701)
- § tdElemDynNoParent701v (`R11V701_DYNELEMPARENT_OFF`, TypeEmit.cpp
  emitDynArrayVar)
- § tdElemDefQueueAssoc701v (`R11V701_QADEFNET_OFF`, ModuleEmit.cpp in
  § pkgTdElemDefCloneOwnRange701)

## Verdict per law

| law | verdict | what broke | fix |
|---|---|---|---|
| § tdElemElabCopyOtherScope701 | ACCEPT-WITH-FIX | (1) it fired on the internal variable of an unpacked-array OUTPUT port (master cell m01 `output nib_t q [N]`; grid f14, f19, f20, f32): ours bound the clone `nib_t` where golden's port net binds the package's `pk::nib_t`; two ranges above golden's and the base's count (`range 2:17 ^logic_typespec 'nib_t'` 20 / 19 / 22). (2) A dynamic, queue or associative array's clone was parented at the element variable by emitDynArrayVar (m04 `dyn`, `que`; f07, f08, f28, f35-f37); golden's is unparented | § tdElemPortAbstain701v, § tdElemDynNoParent701v |
| § pkgTdElemDefCloneOwnRange701 | ACCEPT-WITH-FIX | a queue or associative array was not reached (the element strip stopped at Fixed / Dynamic) while the elaborated side was detached: the declaration's clone stayed beside LAW S's re-qualified copy with a second range (f08, f28: `range 2:17 ^logic_typespec 'w_t'` 1 / 1 / 2) | § tdElemDefQueueAssoc701v (golden 5:12, 5:14) |
| § pvImpPatCopyRefNamed701 | ACCEPT-WITH-FIX | it named every import copy in a view reached through a port declared WITHOUT a modport (master cell m03 `work@top.w0.l.p`, the leaf's modport port fed from `wrap(ifc p)`): golden names DEF there (the parameter the interface text reads) and leaves ALT unnamed and unparented | § pvPlainChainAbstain701v |

## The master's seven items (golden / base / patched; patched = the verified binary unless named)

1. **m03.** Per view, the reference of the import copies DEF (4:18) and ALT (5:18)
   (`viewrefs`: name and parent of the rhs operation's typespec):

   | view | port chain | golden | base | implementer | verified |
   |---|---|---|---|---|---|
   | l0.p l1.p l2.p s0.p s1.p s2.p | modport ports (`.p(iX.m)`, `.p(i2)`) | both named, ^operation | both unnamed, no parent | both as golden | both as golden |
   | w0.p | `wrap(ifc p)` | DEF named, ALT unnamed | both unnamed | both unnamed (fired, no visible effect) | both unnamed (abstains) |
   | w0.l.p | leaf `ifc.m p` fed from `wrap(ifc p)` | DEF named, ALT unnamed | both unnamed | **both named: ALT wrong** | both unnamed (abstains) |

   The rule (grid Q, 16 cells): golden names every copy only in a view reached
   through modport-typed ports alone; one port of the chain declared without a
   modport (`ifc p`, `interface p`, a plain wrapper port passed on, a modport
   actual on a plain port) makes golden name only the copies of parameters the
   interface's own text reads (q02 DEF only; q04 both, the body reads ALT; q08
   DEF only although P is overridden by ALT). The nested struct, the array of
   structs, the overridden instances: not the cause (NDEF's and ARR's copies
   are untouched by the law; i1 / i2's views read as i0's).
   Numbers, default (elab): order-free distance 13139 / 13181 implementer /
   13175 verified (13179 / 13221 / 13215); golden's objects missing 1891 /
   1898 / 1896 (1899 / 1906 / 1904); key `ref_typespec '' 0:0 ^-` 38 / 45 / 31
   implementer / 33 verified. By object identity the verified binary changes
   12 references, each into golden's form at the same place (the six modport
   views' DEF and ALT); it removes the 12 unparented duplicates law 131 wrote
   (`\_ref_typespec:` with only a vpiActual) and moves the views' own named
   references from the dump's loose section into the tree. The +36 dump lines
   and the 5 "lost" keys are those 12 unparented duplicates (3 lines each)
   matching by key golden's unparented references at OTHER places that ours
   writes parented in base and patched alike (NDEF's nested pattern operations
   6:25 / 10:72, the home views' 6:31 / 6:56 operations, i2's inline P 33:12,
   the definition's 4:24; `orphref.py` table in scratch). No object of golden
   at a place the law touches is lost. The bulk of m03 (1891 objects) is the
   struct parameter copies of the home views and port views (typespec_member
   refs `a`/`b` 190 / 65, tagged_pattern refs 99 / 87, `hi`/`lo`/`w` 39 / 36):
   golden copies the struct typespec per parameter per view, ours shares;
   that is the pattern-parameter copy ground of passes 689 / 694, not this pass.
2. **m01, m04, the typedef-element laws.** m01: the two ranges above count
   were the port `q`'s clones (u0, u1); with § tdElemPortAbstain701v
   `range 2:17 ^'nib_t'` 20 / 19 / 20, no key above (idnew 0), distance 649 /
   442 implementer / 484 verified (760 / 553 / 595 elab), golden's objects
   missing 84 / 51 / 61 (the 10 the port clones matched by key were not
   golden's objects at that place: golden's `u0.q.q` binds `pk::nib_t`
   2:11-14:21). m04: the three references (`ref_typespec ^logic_typespec
   'u_t'` 23 / 24 / 20): the law's elaborated clones (t, init, dyn, que, loc:
   9) carry no alias, as golden's 9 do (tsfull: golden 9 unparented no-alias
   no-Instance, verified 9); the base's 24 counted 11 alias clones parented at
   the element variables that golden does not write. Golden's alias clones
   ours lacks are outside the law: `tw` (an explicit `wire`, golden stretches
   its definition clone 19:18 and leaves the elaborated ones unparented; ours
   parents them at the logic_net, base alike) and the `tv` (`var`) / other
   alias clones whose Instance differs (base alike). With
   § tdElemDynNoParent701v the `dyn`/`que` clones lose the element parent
   (`u_t ^logic_var` 2 / 11 / 6 implementer / 2 verified = golden).
   Distance 514 / 378 / 378; missing 91 / 69 / 65.
   Edges, each a pair of grid E (golden's form of the element):
   logic f01 clone / `bit` f02 clone (gap, A) / `reg` f03 none (boundary);
   imported f01 / qualified f04 clone (gap outside a generate block; in a
   gen-if f23 fires); `var` f05 alias clone parented (boundary); `wire` f06
   (net, not reached); dynamic f35, queue f36, associative f37 clone (fires,
   fixed); signed f09, typedef of typedef f10 (abstains, endline residue as
   e16), packed 2-D f11, 2 and 3 unpacked dims f12 f13, parameter in the
   range f15, `[0:1]` f18, unsized literal f16: all fire as golden; variable
   f31 against port f32 (boundary, fixed); one instance f01 against three in
   a generate-for f21 (one clone each).
3. **m02, the interface side.** Distance 960 / 446 / 446, missing 165 / 74
   / 74, no key lost or above. The 74 by construct: 36 = 9 interface-local
   `loc_t` clones with range and constants (golden 13, base 0, patched 4: the
   law fires in i0 and its views; in i1, arr[0], arr[1] and their views ours
   binds an anonymous typespec 9:3, base alike, A line l05 / l04); 16
   `int_typespec` of parameter D in the views; 8 `clk` logic_typespecs at the
   view nets; 4 D parameters and 4 refs; 5 objects of one `byte_t`
   definition-side clone; 1 import_typespec. Package typedefs fire in all 12
   views (byte_t 24 / 12 / 24, tag_t 12 / 0 / 12, Instance the package in
   golden and ours); interface-local ones carry no Instance in both (l01). Pairs (grid L, golden
   and patched clone counts equal): modport actual l01 / bare actual l02 /
   overridden l03 / same value written l06 all 2 / 2; interface array l04
   3 / 2 and two instances l05 4 / 2 (the gap above).
4. **typedef_packed_alias_elem_dyn_row_select**: InsnPath typespecs by form
   (tsfull), golden / base / verified: stretched definition clone 9:9-24:29
   1 / 0 / 1; elaborated no-alias no-Instance 1 / 0 / 1; alias no-Instance
   unparented 2 / 4 / 4; alias + Instance 2 / 2 / 2; parented at logic_var
   0 / 1 / 0. Nothing of golden's lost (missing 8 / 3); the key above
   (`InsnPath ^-` 7 / 7 / 9) is the base's two alias clones without Instance
   (under `LineT`), unchanged objects: named, not this pass.
5. **The converted rows.** iface_array_member_logic_elem and
   iface_member_packed_elem_select: STRICT_EQUAL in default and testflags on
   the verified binary (892 / 802 and 2856 / 2766 objects). The vis +1 of
   iface_member_packed_elem_select is not an unreached object (the unreached
   lists of golden, base and patched are empty): it is the dropped duplicate
   reference (unnamed refs 259 / 234 / 233 by idlist), whose key matched one of golden's
   at another parent. Probe vi13_modport_iface_pkg converts because it is the
   law's construct: `import pk::*` in the interface body, the package pattern
   parameter K, the port view `work@dut.s.i` of a modport port `ifc.mp i`
   with a bare actual (trace: `§ pvImpPatCopyRefNamed701 work@dut.s.i K`);
   still EQUAL on the verified binary. p10 (52 -> 53): golden's d.p names DEF
   at the operation, as the law writes; golden's unparented refs are in the
   home view `i` (the inline P operation 13:12 and DEF), where ours writes a
   constant for P: the base's unparented duplicate in d.p matched it by key.
   The implementer's "p02, p03, p05, p06, p10 move one object" reads, by
   dump and object list, as p02 p03 p06 p10 moving (the named ref) and p05
   (plain port) with identical dumps and object lists; on the verified binary
   p05 is byte-identical to the base (the plain-chain abstention).
6. **Gate and content scan**: below.
7. **The nine rows not taken** (uhdm-cmp's first divergence and the strict
   comparator's path, on the implementer's gate databases; the same in both
   modes): the shortest chain is Surelog GenForIfaceLocalparamNestedGen. Its
   uhdm-cmp report is 17 lines: one object, the `ref_typespec
   (work@top.c.sub)` under the param_assign operation 14:45, bound to
   `p::cfg_t`, which ours lacks (RHS null); the strict comparator stops at the
   same place. That is the pattern-reference naming of this pass, applied to an
   interface instance's home param_assign in a nested generate block. Next by
   length: func_unpacked_table_param (62 lines; parameter PERM binds the
   anonymous array_typespec 40:14 where golden binds `perm_lists_t`) and
   pkg_struct_param_default_const_function (66 lines; a cont_assign constant).
   The other six report 82 to 152 lines, and each starts at a struct or packed
   array typespec.

## Grid (held-out, both modes; base -> verified)

Axes: element keyword (logic, bit, reg), signing, typedef of typedef, packed
2-D, unpacked dims 1/2/3, `[0:1]`, dims fixed / dynamic / queue / associative,
range by literal / package localparam, declaration kind (plain, `var`,
`wire`, two declarators), place (module body, ANSI and non-ANSI output port,
generate-for 3 iterations, gen-if with a qualified name, class member,
struct member, interface member through a modport and a plain port), scope of
the typedef (package wildcard, qualified, `$unit`, interface-local), instances
1 / 3 / in a generate-for, interface instance default / overridden / array /
second instance; for the port-view law: port `ifc.m p` / `ifc p` / `interface
p` / `interface.m p`, actual modport / bare, wrapper modport / plain, pass-on
`.p(p)` / `.p(p.m)`, parameter read by the body or not, overridden parameter.
What every cell shares: one package `pk`/`pq`, one typedef width (4 or 8),
continuous assigns as the users, no function or task argument (e14 of the
implementer covers a function local).

E (30 + 6 cells): STRICT_EQUAL both modes on the verified binary: f01 f09 f11
f12 f13 f15 f16 f17 f18 f21 f22 f24 f25 f29 f30 f31 f34 (CMP_FAIL in the base);
f05, f23, f26 (-elabuhdm) STRICT_NOTEQUAL as the base or closer; f02 f03 f04
f06 f10 f27 unchanged (abstentions); f07 f08 f28 f35-f37 CMP_FAIL with one
older difference each (missing 6 -> 2); f14 f19 f20 f32 byte-identical to the
base. Q (16 cells): q01 q03 q07 q14 q16 STRICT_EQUAL (STRICT_NOTEQUAL fullname
in the base); q06 q11 q15 closer; q02 q04 q05 q08 q09 q10 q12 q13 byte-identical
to the base. Q2: interface-array ports q17 (`ifc.m p [2]`) and q18 (`ifc p
[2]`): golden names DEF only in the element views; the law does not reach
them (object lists equal to the base's; residue); q19, three generate
iterations with a package-parameter override in two: the three views fire as
golden (other differences stay). L (6 cells): all closer (missing 13 -> 3; l04 19 -> 8, l05 28 ->
13). No cell flagged by lcobjects (no key above golden's and the base's, no
golden object lost, no new unreached object) on the verified binary, both
modes; the implementer's binary flags f08 f14 f19 f20 f28 f32 f36 q09 m01 m03.

## Switch-off identity

105 cells (the implementer's 50, grids Q E L, the master's four) x 2 modes:
`R11U701_OFF=1` gives the pristine binary's bytes in 210 / 210;
`R11V701_OFF=1` gives the implementer's final binary's bytes in 210 / 210.
Each fix switch alone gives the implementer's bytes on the cells only that fix
moves (m01 f14 f19 f20 PORTELEM; m03 q02 q09 PVPLAINCHAIN; f07 DYNELEMPARENT).

## Cases

tests/probe/v11u701repro/cases/Q (5) and E (17), STRICT_EQUAL in both modes;
residues tools/probe/v11u701repro/cases/{Q,E,L,M} (M: the master's four cells).
Clauses: `CLAUSES` (the verifier's); tools/probe/r11u701repro/CLAUSES keeps
the implementer's, its e28 line corrected (the law fires on a dynamic array).

## Predicted movers (written before the gate)

probe: conversions v11u289repro VI/vi13_modport_iface_pkg (as the
implementer's gate); only-fresh = the implementer's 28 and the verifier's 22
new cases, all EQUAL; regressions 0. surelog: 0 conversions, 0 regressions.
uhdm2rtlil: conversions iface_array_member_logic_elem and
iface_member_packed_elem_select, both modes (4); byte movers that stay open:
typedef_packed_alias_elem_dyn_row_select (both modes). sv-tests: 0
conversions, 0 regressions; byte movers that stay open: rows with a package or
`$unit` `logic` vector typedef as the element of a module unpacked array
variable, and rows with a queue / dynamic / associative array of such a
typedef (the fixed form appears in the chapter-7 array tests); none named in
advance.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`): exit 0

    probe       regressions=0 conversions=1 changes=0 only-fresh=50 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    sv-tests    regressions=0 conversions=0 changes=0

The conversions are v11u289repro VI/vi13_modport_iface_pkg, and
iface_array_member_logic_elem and iface_member_packed_elem_select in both
modes, all as predicted. The 50 only-fresh cases are the implementer's 28
and the verifier's 22, all EQUAL.

## Content scan (our databases against the control sweep of d33621410)

The scan reports 264 rows as moved. Most of them are the control's
environment, not this change. The control was measured in another checkout
with another binary path. To separate the two, each stage's movers were rerun
with the pristine binary on the gate's own command lines and compared with
the verified database:

- MiniAmiq and SeqDriver, both modes, plus ApbSlave and Scoreboard: byte-identical.
- All 17 ibex rows and prim_lfsr_perm, both modes: byte-identical.
- The remaining UVM rows (surelog SimpleUVM; sv-tests UVM testbenches,
  chapter 16 `-uvm`, chapter 18, generated uvm classes and examples) are
  the same environment pattern. They were not rerun one by one.

The real movers are these:

| row | mode | status | movement |
|---|---|---|---|
| iface_array_member_logic_elem, iface_member_packed_elem_select | both | conversions | as predicted |
| typedef_packed_alias_elem_dyn_row_select | both | stays open | STRICT_NOTEQUAL endline against the control, as predicted |
| probe r10uvm224 a15_associndex, r10uvm225 a6_headerforms, a8_multidim | — | EQUAL before and after | see below |
| probe r11u123canon t07_nested_struct_dag16 | — | — | RAW_STRICT_EQUAL, bytes only |
| surelog Tnoc and sv-tests generated/tnoc | both | stays open | see below |

**The three probe cases.** Each is an uninstantiated interface or module
with associative or multi-dimensional arrays of a typedef. Before, their
definition clones kept the typedef's end. Now each carries golden's
per-declaration end, so every endline count equals golden's. The movement
comes from § tdElemDefQueueAssoc701v. It was not predicted. The probe gate
read them EQUAL before only through the comparator's excuse for typespec
copies.

**Tnoc.** RAW_STRICT_NOTEQUAL fullname, 200 objects. The objects are the
`ref_typespec` of the port views, for example `...u_vc_mux.sender_if`,
which is a `tnoc_flit_if.sender` port with a bare local actual. That is the
q03 form, where § pvImpPatCopyRefNamed701 names the reference as golden
does. Its golden could not be dumped within 600 s, so this was not checked
against golden's objects. The move was not predicted.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 697 to 700, built
in the main tree, against the binary of that head. Four held-out
cells (`landing/`) and the fourteen cases of the seven clause
pairs, default and `-elabuhdm`: every run exits 0 and no key
stands above golden's and the base's count. Distance of the dumps
to golden (base to patched; golden's objects missing, base to
patched), default mode (the elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| m01 vector, signed, alias, two-dimensional and scalar package typedefs as elements; ports, a two-dimensional array, a qualified name, a generate-for local; two instances | 649 to 484 (84 to 61) | CMP_FAIL |
| m02 an interface with array members of package and local typedefs, modports, an interface array, three instances | 960 to 446 (165 to 74) | CMP_FAIL |
| m03 an interface with imported pattern parameters (nested, array of structs), three instances, modport, bare and passed-on ports | 13139 to 13175 (1891 to 1896) | CMP_FAIL |
| m04 `$unit` typedefs of logic, bit, reg, int, enum and struct as elements; var, wire, queue, dynamic array | 514 to 378 (91 to 65) | CMP_FAIL |

Named. m03 reads 36 lines and five objects further by keys: the
view law drops twelve duplicate references without a parent that
the base wrote beside the reference it now names (unparented
`ref_typespec`: golden 38, base 45, patched 33); a key of an
unnamed, unlocated, parentless reference cannot tell which object
it matches, and the base's surplus copies matched golden's
unparented references of other places. The first cases of the two
view pairs show the same count (121 to 122, 242 to 244) while they
move from STRICT_NOTEQUAL to STRICT_EQUAL, so the comparators read
the dropped copies as the difference to golden, not as golden's
objects. m04 holds fewer `ref_typespec` under the named `u_t`
than the base (23 / 24 / 20): the nine elaborated clones lose
their alias as golden's nine do (the verifier's item 2). Tnoc
(Surelog suite and its sv-tests twin), whose bytes move with the
view law: by reached object keys its distance to golden is the
base's (1097881 before and after; 200 references move from no
parent to an operation, and golden holds more of both kinds than
ours); the verifier could not dump its golden in time, so their
names are not checked against golden. The clause pairs read as
the laws state.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil iface_array_member_logic_elem
(CMP_NOTEQUAL) and iface_member_packed_elem_select
(STRICT_NOTEQUAL fullname) convert in default and testflags mode;
the downstream stage has no mover; one older probe case converts
(v11u289repro VI/vi13_modport_iface_pkg, strict only before); 50
new probe cases, all EQUAL; the Surelog suite and sv-tests: no
mover. Content scan against the sweep of the previous head: these
rows and cases, three equal probe cases that take golden's end
lines through the queue and associative fix (r10uvm224repro
a15_associndex, r10uvm225repro a6_headerforms and a8_multidim), the
open row typedef_packed_alias_elem_dyn_row_select (nearer, as the
verifier shows) and Tnoc with its sv-tests twin (named in the
landing check); every other database is identical.
