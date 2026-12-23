# Pass 696, verifier (v11u696repro)

Verifier of pass 696 on base 4988b614e (slang v12.2, Surelog / UHDM v1.96,
uhdm2rtlil v0.71.4), in the implementer's worktree with its patch applied
(implementer binary md5 8a129f6b3769ac0743616d3dfe3c0e9a, base binary md5
ab66e8460d7f977b88559a22ba233b9a). Direction everywhere: golden = Surelog
(LHS, `<`), ours = RHS.

## Verdict per law

| law | verdict | note |
|---|---|---|
| § hpIdentIdxElemBitSel696 | ACCEPT-WITH-FIX | a written space (`r [P]`) gave a bit_select named `r ` (a name golden does not write): fix § hpIdxSpace696v |
| § connNetSourceOrder696 | ACCEPT-WITH-FIX | the sort by line and column put an `include`d instantiation's nets before the main file's (further from golden than the base): fix § connNetCompUnitOrder696v |
| § pvTdThroughPortFoldsDefault696 | ACCEPT | no crash in 9 new shapes nor in the 180 cases of pass 402 (both modes, exit status and uhdm-dump status equal to the base's); every folded value is golden's |
| § pvPackedAggDimsFoldDefault696 | ACCEPT | every folded dimension is golden's value; the views it does not reach are named residues |
| § pvArrElemIfacePortNestedView696 | ACCEPT | four new shapes STRICT_EQUAL; the modport-typed header port is a named residue |

## Fixes (both under `lawFixOn(696, ...)`: `R11U696_OFF` and `R11V696_OFF` drop them)

- **§ hpIdxSpace696v** (`R11V696_HPIDXSPACE_OFF`, src/ExprEmit.cpp, in the
  arm of § hpIdentIdxElemBitSel696). The component text is raw source:
  `r [P].v[1]` made the base `r ` (bit_select named `r `, full name
  `r [P]`) and `r[ P ].v[0]` an index ` P ` that failed the identifier test
  (abstention, the base's ref_obj `r[ P ]` kept). Golden writes bit_select
  `r` (full name `r[P]`) with index ref_obj `P` at the token for both. The
  fix trims white space around the base and the index when the index is an
  identifier, and places the ref_obj at the token. Pair: H/h09_spaced_idx
  against H/h18_unspaced_idx (golden identical objects on both sides).
  Cell h09: base CMP_FAIL, implementer CMP_FAIL with idnew 1 (`bit_select 'r '`),
  verified STRICT_EQUAL both modes.
- **§ connNetCompUnitOrder696v** (`R11V696_CONNNETCU_OFF`,
  src/ModuleEmit.cpp, at § connNetSourceOrder696). The law sorted the
  connection-site nets by line and column; a net carries no file
  (§ implicitNetNoFile119), and an instantiation written in an `include`d
  file has the include's line numbers. Golden (M/m06_include_inst): sc0,
  arr0 (main file line 10), sc1, arr1 (the included file, line 1). Base: sc0,
  sc1, arr0, arr1; implementer: sc1, arr1, sc0, arr0 (further). The fix
  records each net's connection location and orders by slang's
  compilation-unit order (`SourceManager::isBeforeInCompilationUnit`:
  includes and macro expansions flattened); the line sort stays as the
  fallback when a location is unknown. Pair: M/m06_include_inst against
  M/m12_inline_inst (the same instantiation written in place). Both STRICT_EQUAL
  both modes.

## The master's seven items

1. **hp index law, every context.** Held-out grid H (17 cells, both modes):
   continuous assignment and process, generate-for, generate-if inside
   generate-for, module level, a function body; index a genvar, a parameter,
   a localparam, an enum constant, a package parameter, sized and unsized
   literals, spaced spellings; root an interface array instance, an
   interface-array port (child in a generate-for), a module instance array
   (`u[P].o[0]`, `u[i].o[0]`), a generate block array (`g[P].s[0]`,
   `g[k].s[1]` in a process); two indexed components (`o[i].in[j].v[0]`);
   left side (`assign r[P].v[0] =`, `always_comb r[P].v[1] =`) and right side;
   a struct member trailing (`r[P].s.f[0]`). Cells the law reaches: 16 (with
   the fix); all 16 hold golden's object (bit_select named by the base, index
   ref_obj by name, the same parent and full name); 13 of them STRICT_EQUAL
   both modes, h03 (left side: the trailing element's full name and the
   hier_path's end column, the base's), h06 (nested interface instances,
   another cause) and h07 (the enum index's actual, A) stay open with the
   law's objects equal to golden's. Not reached: h08 (package scope) and h15
   (based literals), both A. Golden keeps the
   PARAMETER's name (ref_obj `P`, full name `work@top.P`, no actual), it
   does not fold it; for an ENUM index it binds the actual to the enum_const
   (A, h07). i01 (master): golden's objects missing 38 -> 10 (default),
   69 -> 13 (elaborated), every one of them missing on the base too; of the
   10: 5 are the expression index `r[P+1]` (A b03: bit_select, operation,
   ref_obj `P`, the operand constant; golden writes the bit_select with an
   operation index), 2 are the trailing index constants of `r[i].flit[1]`
   and `a[i].flit[0]` with a parent in golden and none in ours (one instance
   each, the base's), 3 (and the 4th in the elaborated view) are parentless
   `0:0` constants of the module-level assignments (the base's). None is
   this law's ground except b03. Keys above golden in i01: 36 -> 22, none new
   (idnew 0).
2. **connection-site net order.** Held-out grid M (12 cells): which nets
   (interface actuals: scalar and whole array; an implicit net of a plain
   port is ordered by golden too: A, m09), order across instances
   (instantiation order, then the written order: m10 two instantiations on
   one line, written arr-then-sc in the second), an actual shared by two
   instances (listed once at its first use: m02, golden and ours alike), a
   macro-expanded connection list (m05, converts), an `include`d
   instantiation (m06, the break above), an instance in a generate block
   against module-level nets (m08: the generate block's connections mint no
   net in golden or ours), an instance array (m03: golden mints the array
   actual's net, ours does not, on the base too: another cause), `.*` and
   `.a(arr), .*` (m01, m11: golden mints no net for the wildcard; first
   difference elsewhere, unchanged), an interface declared after the
   instantiation (m04: slang rejects it). The implementer's pairs: n01/n02
   proves "within one instantiation, the written order of the connections,
   not array before or after scalar"; n03/n10 "across instantiations, the
   order of the instantiations"; n06/n11 "two scalar ports: the written
   order, not the formal port order". i02 (master) STRICT_EQUAL both modes.
3. **the removed pass-402 guard.** The 180 cases of r11u402repro and
   v11u402repro, both modes: exit status equal to the base's in 360 of 360
   runs (358 exit 0, 2 exit 4 on both), uhdm-dump exit 0 on every database.
   Only tn01, vt01, vt02 type a typedef through an interface port and none
   of them builds a port view (the original crash was Tnoc's, a suite row of
   the gate). New shapes (T, both modes, exit 0 and uhdm-dump 0): interface
   with a port instantiated in a generate block (u01), nested two levels
   (`types (base_if b)`, u02), a parameterized `types` interface with W=8
   (u03), the typedef re-declared in the consumer (u04), an interface never
   instantiated with its default (u05: CH 1 and CH 3 only), a plain port
   (u06), a `$bits` width through the typedef (u07), an array port of a
   child in a generate block (u08), the header port connected from an
   interface array element (u09); u10 (an uninstantiated consumer) slang
   rejects (exit 3 on base and patched alike). Values: in every view of
   i03 (CH 1 connected, CH 3 connected, the default connected) golden writes
   CH 2 and flit [1:0]; ours the same in every view in both modes (the base
   wrote the connected 1 and 3 in 12 views). In u02, u03, u07, u09 the one
   change is CH 1 -> 2 (and flit [0:0] -> [1:0] in u09): golden's value; the
   cells stay open on the base's typedef-copy causes. i03: golden's objects
   missing 69 -> 9 and 93 -> 13; the 9 are the trailing `r[i].flit[0][0]`
   element (golden var_select with two constants, ours a bit_select: the
   base's, 5 keys), the parameter CH's parent (golden param_assign, ours
   the view: cause P of pass 690) and three parentless `0:0` constants
   (the base's).
4. **packed-aggregate dims and nested views.** i04 per view (default
   mode; elaborated alike): golden folds CH 2 and flit [1:0] in all ten
   views. Patched: m*.r (mid's plain port, the law fires), m*.ra[0], ra[1]
   (array elements), m*.l1.r (leaf fed by an array element): golden's
   value; m0.l0.r and m1.l0.r (leaf fed by mid's plain port r): CH and flit
   keep the connected 1 / 3 (golden 2, [1:0]) on the base and patched: the
   view's fold decision, not this law (A, R/r01). `un` (a packed union
   array, two-dimensional): golden packed_array_var of union_var with
   [1:0][1:0] in every view, ours a logic_var on the base and patched (A,
   R/r02): the bulk of the 182 missing objects (10 views x the union
   array's packed_array_var, union_var, typespecs and ranges). Nested
   views: held-out grid K: two interface-typed header ports (k01), an
   array of one (k02), a generate-for of three receivers (k04), two array
   ports of the same interface over two header instances (k05): STRICT_EQUAL
   both modes; a header port typed through a modport (`types.m t`, k03)
   is not reached by § pvIfacePortNestedView678 nor this law (A).
5. **the converted row** (uhdm2rtlil iface_array_port_elem_member_elem_read,
   the gate's flags): STRICT_EQUAL 908 objects (default), 818 (testflags)
   on the verified binary. Objects (both modes): golden's missing 16 -> 4,
   ours beyond golden 10 -> 9, idnew 0. The 13 keys left: parameter `CH`
   with parent param_assign in golden, the view (3) in ours; three `0:0`
   constants parentless in golden, under an operation in ours; one
   int_typespec and two ref_typespecs under the parameter (the
   weakly-referenced typespec order); the comparators read none of them.
6. **switch-off identity.** On all 106 case directories (the implementer's
   54, mine 47, the master's 4, the converted row) in both modes:
   `R11U696_OFF=1` = the base binary's bytes 212 / 212; `R11V696_OFF=1` and
   both fix switches together = the implementer's binary's bytes 212 / 212.
   On the implementer's cases each of its five switches alone moves only the
   cells of the other laws (switch-off of the full set: 108 / 108 pristine).
   Every case under tests/probe/r11u696repro (44) and tests/probe/v11u696repro
   (28) reads STRICT_EQUAL in both modes; lcobjects: no FLAG in any cell of
   the implementer's grid, the master's cells or mine after the fixes.
7. **the gate**: below.

## Residues (tools/probe/v11u696repro/cases)

| case | first difference | ground |
|---|---|---|
| H/h07_enum_idx | index ref_obj `E1` without the actual enum_const | A of the hp law |
| H/h08_pkg_param_idx | `r[pk::Q]`: golden folds to a bit_select with constant 1 | A of the hp law |
| H/h15_lit_forms | `r[2'd1]`, `r['d2]`: golden bit_select with a constant | 518's digits-only test |
| H/h03_iface_arr_lhs_ca_param | left-side trailing bit_select full name, hier_path end column | base |
| H/h06_nested_iface_two_idx | interfaces instantiated inside an interface | another cause |
| M/m09_implicit_net_between | implicit net of a plain actual not in source order | A of the order law |
| M/m03_inst_array_reversed | instance array: no connection-site net for the array actual | 309's |
| M/m01_wildcard, m11 | `.*` connections: ref_obj of the wildcard | another cause |
| M/m04_iface_declared_after, T/u10_uninst_consumer | slang rejects | out of scope |
| K/k03_modport_typed_header_port | no nested view for a modport-typed header port | A of 678 / 696 |
| R/r01_view_through_mid_plain_port | view through a middle plain port keeps the connected CH | fold decision |
| R/r02_union_arr_member_view | packed union array member a logic_var | another cause |
| T/u02, u03, u07, u09 | typedef-through-port typespec copies | the base's (L of the implementer) |
| T/u08_child_in_genblk_array_port | five hier_path end columns `r[i].flit[0].d[0]` | the base's |

## Grid invariants (what every cell shares, and the cell that flips it)

- one source file: m06 (an include); a macro: m05.
- named connections: positional n05 (implementer), i02 u1, `.*` m01, m11.
- index spelled without spaces: h09.
- one instance of the consumer: a09, k04, p09, u05, m02.
- the interface defaulted CH 2 and connected lower: i03 CH 3, u06 CH 3.
- index an identifier of the module: enum h07, package h08.

## Gate (prediction written before the run)

Prediction: probe only-fresh 72 (44 of the implementer, 28 of mine), no
conversion, no regression; surelog no verdict change (Tnoc bytes move:
the hp index law); uhdm2rtlil CONVERSION iface_array_port_elem_member_elem_read
default and testflags, nothing else; sv-tests no verdict change (tnoc bytes
move by the hp index law; other designs with interface arrays indexed by
identifiers may move bytes).

Gate (verified binary md5 e686b033de07248c5af176a92f108d3a, stages probe
surelog uhdm2rtlil svtests, exit 0):

    probe       regressions=0 conversions=0 changes=0 only-fresh=72 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    CONVERSION iface_array_port_elem_member_elem_read default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION iface_array_port_elem_member_elem_read testflags CMP_NOTEQUAL -> CMP_EQUAL
    svtests     regressions=0 conversions=0 changes=0

The movers are the predicted ones (the 72 fresh probe rows are this pass's
cases).

Content scan against the base's control sweep: 207 pairs not STRICT_EQUAL
(204 NOT_EQUAL, 2 STRICT_NOTEQUAL, 1 RAW_STRICT_EQUAL).

| rows | reading |
|---|---|
| 201: ibex x 17, prim_lfsr_perm (uhdm2rtlil, both modes), SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (surelog), 154 sv-tests UVM and chapter-18 rows | the base binary rerun on each row's command line in this worktree reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database in 201 of 201: the checkout path only |
| probe r11u123canon arms/t07 (RAW_STRICT_EQUAL) | base and verified binary byte-identical on the case |
| uhdm2rtlil iface_array_port_elem_member_elem_read (2) | the conversion |
| surelog Tnoc default, testflags; sv-tests generated/tnoc | the one open design moved: 1 object removed (`ref_obj receiver_if[i]`), 2 added (`bit_select receiver_if`, its index `ref_obj i`), both in golden; golden's objects missing 758191 -> 758189 (default), 758178 -> 758176 (testflags), 757946 -> 757944 (sv-tests): toward golden, by § hpIdentIdxElemBitSel696 alone |

No uhdm2rtlil row moved its bytes with its verdict left not equal (the
ibex and prim rows are path noise, shown above): no downstream verdict can
move but the conversion's.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 692, 693 and 695,
built in the main tree, against the binary of that head. Four
held-out cells (`landing/`) and the fourteen cases of the seven
clause pairs, default and `-elabuhdm`: every run exits 0, no object
neither golden nor the base has, no key of golden lost, no key above
golden's and the base's count. Order-free distance of the dumps to
golden (base to patched; golden's objects missing, base to patched),
default / elaborated:

| cell | default | elaborated |
|---|---|---|
| i01 an interface array of three: genvar, parameter, localparam, literal and expression indices, nested generate-for writes, two children reading the array port | 222 to 108 (38 to 10) | 524 to 190 (69 to 13) |
| i02 one child instantiated three times: named in reverse order, positional, mixed with `.name` | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |
| i03 the typedef-through-port interface in arrays with CH 1 and CH 3 through a modport-qualified array port, two scalar ports | 430 to 128 (69 to 9) | 632 to 176 (93 to 13) |
| i04 a local struct and a packed union as members; a plain port, an array port, a leaf below a middle module | 1195 to 1187 (182 to 182) | 1251 to 1243 (190 to 190) |

The clause pairs read as the laws state: the first case of each pair
converts (both cases of the two verifier pairs), the second keeps
the base's bytes.

### The landing gate

Full gate on the landing binary (this pass and pass 694 together,
one gate): exit 0, regressions=0 on all five stages. Movers:
uhdm2rtlil iface_array_port_elem_member_elem_read converts (default
and testflags); its downstream verdict moves from DIVERGENT to
IDENTICAL; 72 new probe cases of this pass, all EQUAL; the Surelog
suite and sv-tests: no mover. Content scan against the sweep of the
previous head: the converted row and Tnoc (Surelog suite, both
modes, and its sv-tests twin: still not equal, golden's objects
missing fall by two in each); every other database is identical.
