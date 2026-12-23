# Verifier of pass 698 (v11u698repro)

Base 1b9ce7044 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4),
in place in the implementer's worktree (its patch applied; its final binary
md5 86a764938366d0cc7ed935d598222a44 reproduced).  Direction everywhere:
LHS / `-` / golden = Surelog, RHS / `+` = ours.  Judged by object identity
(every object by kind, name, line, parent kind; reached objects), by the
order-free dump distance (the multiset of dump lines, `id:N` normalised,
indentation stripped) and by the verdict, in both modes.  In the tables
`ms a->b` is that distance golden-base -> golden-verified, `go` golden's
objects we lack, `oo` ours beyond golden, ABOVE the keys above both golden's
and the base's count.

## Verdict: ACCEPT-WITH-FIX

| law | verdict |
|---|---|
| § tpCloneKeepsParentOnOuterCa698 | ACCEPT (no break on 6 held-out cells) |
| § tpRelayFirstParent698 | ACCEPT |
| § tpRelayOvrSrcCopy698 | ACCEPT-WITH-FIX (§ relayOvrSrcNamedOnly698v) |
| § clsSpecTdArgCopy698 | ACCEPT-WITH-FIX (§ clsSpecTdArgNamedTarget698v, § clsSpecTdArgFirstSibling698v) |
| § clsDynTdElemRef698 | ACCEPT-WITH-FIX (§ clsDynTdElemForm698v, § clsDynElemNoLoopVar698v) |
| § clsDynTdUnsizedAtBracket698 | ACCEPT |
| § clsFormalTpNoStoredFullName698 | ACCEPT |

The four rows the implementer's gate converted still convert on the
verified binary, both modes where both apply (each row's own command line,
the pristine binary against the verified one): Surelog
ClassScopedTypedefMember default and testflags (CMP_FAIL -> STRICT_EQUAL),
Surelog StaticTypeIdCall testflags (STRICT_NOTEQUAL fullname ->
STRICT_EQUAL), uhdm2rtlil typeparam_relay_member_range and
typeparam_default_twin_inst default and testflags (STRICT_NOTEQUAL fullname
-> STRICT_EQUAL).

## The fixes (all under `fixOn(698, ...)`; `R11V698_OFF` gives the implementer's bytes)

1. **§ clsSpecTdArgNamedTarget698v** (`R11V698_SPECTDNAMED_OFF`,
   UhdmExporter.cpp).  The copy is golden's only where the argument
   typedef's own type names no other typedef.  `typedef e_t x_t;` and
   `typedef e_t [3:0] x_t;`: golden an unsupported_typespec at the argument;
   `typedef e_t x_t[$]` (and `[]`, `[4]`): golden's T reaches the typedef's
   listing; the law wrote a copy (lv v2: 7 keys above, distance 23 -> 61).
   Also where the base's listing binds a keyword element to a same-typed
   typedef (`typedef int e_t; typedef int x_t[4];`): the copy carried
   `e_t`'s name, golden an unnamed int; the law abstains (residue s06b).
2. **§ clsSpecTdArgFirstSibling698v** (`R11V698_SPECSIBLING_OFF`).
   Golden's rule, measured: all specialization typedefs of ONE generic
   class in one class scope take the content and the location of the
   typedef whose NAME sorts first (s15 `shx_t = shared#(x_t)`,
   `shi_t = shared#(int)`: both T's are shi_t's `int` at shi_t's line, no
   copy of x_t; renamed `shz_t` (s19) golden writes x_t's five copies for
   both; s16/s20 the same with `byte`; across two classes (s17) the copies
   stay).  The law abstains when the first-sorting sibling does not write the
   argument typedef's name.  This is item 1's v4 (and t03's `shi_t`).
3. **§ clsDynTdElemForm698v** (`R11V698_ELEMFORM_OFF`).  The element
   reference is built by the shared $unit/package builder, which (a) folds
   `logic [W-1:0]` / `[N-1:0]` to constants (golden an operation with a
   ref_obj: e16, e17), (b) binds a keyword element to a same-typed typedef in
   scope (`typedef int e_t; typedef int q_t[$];`: a clone named `e_t`,
   golden a fresh unnamed int: e01, e12; the base does the same in a package
   listing, e02), (c) names the clone of a typedef-of-a-typedef element
   after the first link (e05).  The law abstains in the three forms.
4. **§ clsDynElemNoLoopVar698v** (`R11V698_ELEMLOOPVAR_OFF`, StmtEmit.cpp).
   The foreach loop variable drill read the new element reference: over an
   out-of-class method's formal (`function void C::f(output e_t m);
   foreach (m[k])`) the base wrote an int_var, the drill a bit_var of the
   element, golden an unresolved ref_var (UVM's
   `foreach (pred_of_succ[pred])` at uvm_pkg.sv 38843: golden array_var;
   this is the BuildUVMPkg key of item 5).  The drill stops at a class-scope
   dynamic typedef; the base's reading stays.
5. **§ relayOvrSrcNamedOnly698v** (`R11V698_OVRSRCORDERED_OFF`,
   ParamEmit.cpp).  A source that is itself a POSITIONAL relay
   (`mid #(T) u0` holding `leaf #(.T(T)) l`) is no overridden source to
   golden (no positional relay of a type parameter: u0's subtree is typed by
   mid's default); the law copied for u0.l (r12b: four 12:19 objects,
   golden three).  A source overridden positionally by a written type
   (`src #(8, logic [7:0]) s`, r12a) stays overridden: its copies are
   golden's.

## The master's items

1. **§ clsSpecTdArgCopy698 over-fires** (golden / base / implementer /
   verified; `ms` distance, ABOVE):

   | cell | default ms | -elabuhdm ms | ABOVE impl -> verified |
   |---|---|---|---|
   | lv v1 same arg twice | 48 -> 12 -> 12 | 96 -> 54 -> 54 | 1 -> 1 (parent only, below) |
   | lv v2 queue of td arg | 23 -> 61 -> **6 STRICT_EQUAL** | 83 -> 86 -> **48 STRICT_EQUAL** | 7 -> 0 |
   | lv v3 two-param class | 18 -> 6 -> 6 | 72 -> 48 -> 48 | 0 |
   | lv v4 builtin and td | 48 -> 80 -> **48 (base bytes)** | 133 -> 145 -> 127 | 3 -> 0 |
   | lv v5 one spec two uses | 18 -> 6 -> 6 | 66 -> 48 -> 48 | 0 |
   | t03 mixed | 143 -> 236 -> **132** | 298 -> 350 -> **264** | 3 -> 0 (oo 29 -> 47 -> 29; 44 -> 62 -> 44) |

   Golden's rule (pairs above): which specializations get a copy is decided
   by the first-sorting typedef NAME among one class's specializations of a
   generic class (per class scope, not per distinct specialization nor per
   use: s01, s12, s19, s20 copy; s15, s16, s18, v4 do not); how many: five
   objects for two specialization typedefs (one at the type_parameter, four
   at ref_typespecs), one for one; an argument that is a container of a
   typedef, or a typedef of a typedef, gets no copy (v2, s04, s07, s08).
   ClassScopedTypedefMember still converts (both modes).
   Parent-only residue (named): where two specialization typedefs share the
   content, golden's five copies hang 1 at the type_parameter + 4 at
   ref_typespecs, ours 3 + 2 (`int_typespec 'x_t' ^type_parameter 'T'`
   1 / 2 / 3), strictly equal (s01, s02, s03b, s11, s12, s19, s20, v1).
2. **§ clsDynTdElemRef698 / § clsDynTdUnsizedAtBracket698.**  t04 476 ->
   270 (default), 591 -> 336 (elab), golden's missing 86 -> 43, beyond 15 ->
   3, unchanged by the fixes.  Per typedef: `as_t [string]`, `ai_t [int]`,
   `pd_t []`, `sd_t []` (the struct element's two member parents aside) and
   `f_t [4]` are golden's; still missing: `eq_t` and the derived class's
   `deq_t` (an ENUM element: golden writes a clone of e_t with its three
   enum_consts per reference, 3 x 4 enum objects and 5 refs; e03 the same,
   the law writes the reference but not golden's enum clone), `d2_t [][]`
   (2 refs and the int at 17:11: e07, e13 nearer, not equal), the package
   class's `pq_t` over `n_t` (golden's unparented clone of n_t with its
   range: e11, e14).  The two keys above (`logic_typespec ^typespec_member
   'f'`/`'g'` 1 / 1 / 2) are the shared builder's own: the base writes the
   same pair in a $unit listing (e04b, p21: golden `^ref_typespec`), so it
   is named, not the law's; e04 (struct element in a class) is strictly
   equal with them.  Edges: enum element (e03) residue; struct (e04) equal;
   typedef of a typedef (e05) abstains (fix 3); class handle (e06) residue,
   unchanged; type parameter (p15) abstention holds; `[]` vs `[][]` (e07);
   `[string]` e09, `[*]` e08, `[int]` p18 equal; unused (p11) equal;
   derived class (e10) equal; package class (p12) equal: the reference is
   `pk::pc::q_t`, the package name then the class (golden).
3. **§ clsFormalTpNoStoredFullName698.**  Default mode: byte-identical by
   construction (the block is in the -elabuhdm branch; every default-mode
   cell pn=SAME without a class specialization).  -elabuhdm: module type
   parameters (f01), an interface's (f02), a package class's specialization
   (f03), a class with no specialization (f08), extends of a specialization
   (f09), a specialization declared in a module (f06), a nested class (f05):
   the verified database is the base's bytes (golden's names are the
   computed ones there already).  Two formals (f04: 92 -> 80) and a value
   plus type formal (f07: 41 -> 35) move nearer: golden's Lhs clones read
   `work@types::pr_t::A` / `::B`, as ours now.  No getenv, no save-time
   erase step.
   The two testflags-only rows (TypeParamOverride, TypeParamSignalOverride,
   `STRICT_NOTEQUAL differ:fullname(1)`) are another cause, not this law's
   rule: the one object is the ref_typespec of a STRUCT MEMBER reached
   through a variable typed by an overridden module/interface type
   parameter. Golden `work@ariane_testharness.i_gpio_err_slv.err_resp.ariane_axi_soc::resp_slv_t.w_ready`,
   ours `ariane_axi_soc::ariane_axi_soc::resp_slv_t::w_ready`; golden
   `work@dut.dif.req_payload.p::data_req_t.we`, ours `work@m.p::data_req_t.we`
   (golden names the member under the variable that carries the overridden
   type; ours keeps the package's, or the first instance's, copy). Not
   widened; both rows read the base's status on the verified binary (the
   content scan: STRICT_EQUAL to the control in both modes).
4. **The relay and clone-parent laws.**  t01 434 -> 380, t02 3015 -> 2867
   (STRICT_EQUAL), no key lost or above.  Held-out cells: instance order
   reversed (r01), override by a typedef (r02), a struct (r03), the
   parent's own type parameter (r04, third hop), two sources (r05), a
   generate-for of two (r06), `int` (r07: the law abstains, golden's four
   objects missing on base and verified alike), a generate-if (r08), a local
   variable and assignment in the middle module (r09), three mids with an
   unsized based literal (r10), two overridden sources (r11), a positional
   source (r12a): all STRICT_EQUAL both modes, ms to 0.  "First" is the
   first relaying instance in source order (r01: u1 written first).
   Positional relay sibling (r12b): fix 5.  Clone law: an assignment in a
   generate block of the declaring module (cu1), only the child's (cu2),
   two signals (cu3), a package struct (cu4), two holds (cu5), a
   generate-for of three leaves (cu6): STRICT_EQUAL both modes.
5. **Converted rows by identity**: the four rows above STRICT_EQUAL.
   BuildUVMPkg (default): golden's missing objects 5563 -> 5555, beyond
   golden 2658 -> 2658, no key above golden's and the base's; the foreach
   index `pred` is the base's int_var again (golden array_var): fix 4.
6. **Switch-off identity**: 157 cells (the implementer's 65 and my 92) x 2
   modes = 314: `R11U698_OFF=1` gives the pristine bytes 314/314, all
   seven `R11U698_*_OFF` together 314/314, `R11V698_OFF=1` the implementer's
   final binary's bytes 314/314.
7. **Gate**: below.
8. Not written (for the next pass).

## Grid (92 cells, both modes; 48 STRICT_EQUAL in tests/probe/v11u698repro, 44 residues in tools/probe/v11u698repro/cases)

Axes: specialization typedef count, order and names; argument forms
(keyword, vector, typedef, typedef of typedef, queue/dyn/fixed of keyword
and of typedef, struct, byte); scopes (one class, two classes, $unit,
package, package class, nested class, derived class, module); container
kinds (`[$]`, `[]`, `[][]`, `[$][]`, `[*]`, `[string]`, `[int]`,
`[class]`); element forms (keyword, literal vector, parameter-dependent
vector, typedef, typedef chain, enum, struct, class handle, package-scoped
typedef); foreach over a member, a formal, an out-of-class method's formal;
relay order, override forms (literal, typedef, struct, parent type
parameter, int, positional), generate-for / -if, instance counts 1 to 3;
clone law assignment sites (declaring module, generate block, child,
holder), two holds, generate-for of three.  Fixed by every template and
not varied: classes are instantiated by `new` in an initial block; relays
are port-connected with the same port names.

## Residues (ranked by distance; all no further than the base)

- SA s03 (typedef argument written last, sorting first): the base's merge
  writes the first-walked `int` (golden x_t copies).  s04, s05 (queue/dyn of
  a typedef element: nearer, other causes), s06b, s07, s08 (base bytes),
  s09, s13-s16, s18, v4 (base bytes or nearer).
- SP e01, e12, e16, e17, e05 (the builder's element forms: base reading,
  no element reference), e03, e06, e07, e11, e13, e14, e20-e22, e25-e27.
- RH r12, r12b: positional relay (golden: mid's default), parent-only key
  `logic_typespec 12:19 ^-` 1 / 1 / 2 (the source's own object shared by
  the positional subtree is unparented by its leaf's assignment, as on the
  base).
- FN f02-f05, f07 (base causes).
- MC t01, t03, t04 (nearer), t02 equal (master's cells, copied).

## Predicted movers (written before the gate)

- probe: only-fresh = the implementer's 51 cases and my 48; conversions /
  changes as the implementer's (r11u234dec Q/q09 converts; r11u251repro
  RT/r06_tp_dyn nearer); no regression.
- surelog: ClassScopedTypedefMember default and testflags, StaticTypeIdCall
  testflags convert; no regression.
- uhdm2rtlil: typeparam_default_twin_inst and typeparam_relay_member_range,
  both modes, convert; no regression.
- svtests: no conversion, no regression; the UVM rows' contents move
  (class dynamic typedef element references), not to equal.

## Gate (verified binary, md5 82d1040c1d9848fccc5aa86989dca73d)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`: exit 0.
- probe: `regressions=0 conversions=1 changes=1 only-fresh=99 only-committed=0`
  (99 = the implementer's 51 and these 48, all EQUAL; r11u234dec Q/q09
  converts, r11u251repro RT/r06_tp_dyn file 6 -> 2: predicted).
- surelog: `regressions=0 conversions=3 changes=0`: ClassScopedTypedefMember
  default and testflags, StaticTypeIdCall testflags (predicted).
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`:
  typeparam_default_twin_inst and typeparam_relay_member_range, both modes
  (predicted).
- svtests: `regressions=0 conversions=0 changes=0` (predicted).
Every mover is one the prediction named; none other.

## Content scan (verified gate against the control sweep of 1b9ce7044)

57200 pairs with different bytes: 56858 STRICT_EQUAL, 4 RAW_STRICT_EQUAL
(the three Tnoc databases and r11u123canon t07_nested_struct_dag16, the size
fallback of every scan), 99 ONLY_SWEEP (the new probe cases), 239 moved:
- 9 the gate's movers (q09, r06_tp_dyn, ClassScopedTypedefMember x2,
  StaticTypeIdCall testflags, the two uhdm2rtlil rows x2).
- 45 path noise, proven by the pristine binary rerun in this worktree
  against the verified database (strictcmp --canon-fullname 2,
  STRICT_EQUAL): the 18 ibex and prim_lfsr_perm rows x2 modes, and SimpleUVM,
  ApbSlave, MiniAmiq, Scoreboard, SeqDriver (9 rows).
- 11 EQUAL probe rows (r11u152 p02/p06/p12, r11u160 g08, r11u184 t07,
  r11u32 k9/k9b, r11u652 q01-q04): still EQUAL; against golden the
  worktree's pristine reading moves nearer on every one (k9b go 93 -> 89).
- 18 open suite rows, nearer golden, no key above golden's and the base's,
  none lost (golden objects missing, base -> verified):
  TypeParamPortBits 24 -> 23 (both modes), TypeParamMemberAccess 21 -> 20 /
  27 -> 26, TypeParamRelayNameCapture 9 -> 8 / 7 -> 6, BuildUVMPkg 5563 -> 5555
  (beyond golden 2658 -> 2658); uhdm2rtlil typeparam_port_bits_localparam
  24 -> 23, typaram_internal_struct_binding 2 -> 1,
  typaram_enum_port_two_statetypes 69 -> 67, typeparam_relay_name_capture
  9 -> 8, struct_member_cfg_width 9 -> 8 (both modes). Each also drops one
  or two objects beyond golden.
- 156 sv-tests rows, all DIFFERENT before and after, all UVM-based (the
  uvm_pkg share): sampled uvm_files 5732 -> 5724, 18.5.6 implication_1
  9774 -> 9766, 16.2 assert-uvm 10157 -> 10149, uvm_env_class_0 8485 -> 8477;
  beyond golden unchanged; no key above, none lost.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 692 to 697, built
in the main tree, against the binary of that head. Nine held-out
cells (`landing/`: four mixed cells and five one-change variants of
the class-specialization cell) and the twenty-four cases of the
twelve clause pairs, default and `-elabuhdm`: every run exits 0, no
cell further from golden than the base, no key of golden lost.
Order-free distance of the dumps to golden (base to patched;
golden's objects missing, base to patched), default / elaborated:

| cell | default | elaborated |
|---|---|---|
| t01 a struct, a union and an enum type argument in one holder, two widths | 434 to 380 (57 to 54) | 440 to 386 (57 to 54) |
| t02 overridden and default relay sources, a package struct default, a generate-for | 3015 to 2867 (438 to 410), STRICT_EQUAL | 3033 to 2881 (438 to 410), STRICT_EQUAL |
| t03 six specialization typedefs in one class | 143 to 132 (35 to 30) | 298 to 264 (57 to 51) |
| t04 class-scope containers of an enum, a struct, by string and int, two unsized dimensions, a package class, a derived class | 476 to 270 (86 to 43) | 591 to 336 (99 to 51) |
| v1 the same typedef argument in two specialization typedefs | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |
| v2 an argument that is a queue of a typedef | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |
| v3 a class with two type parameters | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |
| v4 a built-in argument beside a typedef argument | 48, the base's bytes | 133 to 127 |
| v5 one specialization typedef used twice | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |

Before the verifier's fixes v2 read 23 to 61, v4 48 to 80 and t03
143 to 236. Keys above golden's and the base's count, each a residue
the verifier names: t04, the two members of the container's struct
element hang at the typespec_member (1 / 1 / 2 each); v1 and the
first case of the sibling pair, one more copy of the argument
typedef at a type_parameter (1 / 2 / 3: golden's five copies hang
one and four, ours three and two, equal to both comparators); the
positional-relay residue r12b, a logic_typespec without a parent
(1 / 1 / 2) in a cell that moves from 49 to 13.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog ClassScopedTypedefMember converts (default
and testflags) and StaticTypeIdCall (testflags, the one full name);
uhdm2rtlil typeparam_relay_member_range and
typeparam_default_twin_inst convert (default and testflags, strict
only before); downstream typeparam_relay_member_range moves from
EQUIVALENT to IDENTICAL; probe r11u234dec Q/q09 converts and
r11u251repro RT/r06_tp_dyn changes its strict detail (file 6 to 2);
99 new probe cases, all EQUAL; sv-tests: no mover. Content scan
against the sweep of the previous head, beside these: eleven probe
cases that stay EQUAL, eighteen open suite rows in both modes
(Surelog and uhdm2rtlil type-parameter rows, each nearer by the
verifier's reading) and 156 UVM rows of sv-tests that stay
DIFFERENT; every other database is identical.
