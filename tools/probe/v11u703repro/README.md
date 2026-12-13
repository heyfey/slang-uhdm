# Pass 703, verifier (v11u703repro): ACCEPT-WITH-FIX

Adversarial verification of r11u703repro on the base ea042cfe5 (Surelog and
UHDM v1.96, uhdm2rtlil v0.71.4), in the implementer's worktree (patch applied,
no rebase). Direction everywhere: LHS / `<` / golden = Surelog; RHS / `>` = ours.
Judged by object identity (idlist keys: kind, name, line, parent kind; `idnew`
= keys the database holds more often than golden and the base both) and by
the order-free distance (`of`: the multiset of dump lines, indentation and
`id:N` stripped), golden / base / patched, both modes.

## Verdict per law

| law | verdict | note |
|---|---|---|
| § tpPkgAggCopyEvery703 | ACCEPT-WITH-FIX | the copy per NET broke `T v, w;` (one declaration): base STRICT_EQUAL, patched STRICT_NOTEQUAL fullname, 7 objects golden lacks; and a top `pk::s_t s; assign s = ..;` unparented every copy (typedefParentModel134 keys by kind, name, location). Fixed by § pkgAggCopyPerDecl703v and § pkgAggCopyKeepsParent703v |
| § pkgAggCopyNameByChain703 | ACCEPT | every copy's reference names read golden's chain on all cells (two levels deep: N n12_nested_renamed, STRICT_EQUAL both modes) |
| § ifcTpNetOwnCopy703 | ACCEPT-WITH-FIX | `T v, w;` in an interface: one copy at `w` in golden (fixed by § pkgAggCopyPerDecl703v) |
| § tpAggDfltDimDefPort703 | ACCEPT | 10 held-out cells, 9 converted to STRICT_EQUAL, none further |
| § tpMemberDimWrapsDefault703 | ACCEPT-WITH-FIX | a typedef inside a generate block: golden `unsupported_typespec (DT)`, the law wrote the wrapper with a range and element golden lacks (of 71 -> 86, 89 -> 144). Fixed by § tpMemberDimGenAbstains703v |

## Fixes (all three switched; `R11U703_OFF=1` turns them off with the pass)

| fix | switch | site | rule (golden) | pair |
|---|---|---|---|---|
| § pkgAggCopyPerDecl703v | `R11V703_DECLSHARE_OFF` (lawFixOn) | ModuleEmit: the module net loop of tpPkgAggCopyBare647, the port site, emitInterfaceInstance | the nets (ports, interface signals) of ONE declaration share one copy, parented at the last declarator; unparented when any of them is written whole by a continuous assignment | K k01 / N n13_twonets; k08, k07 / k01; k09 / k35; k06 / k31 |
| § pkgAggCopyKeepsParent703v | `R11V703_COPYKEEP_OFF` | UhdmExporter typedefParentModel134 (the caUnparent key match) | a net's or interface signal's own copy is unparented only by its own whole assignment, never by another signal's of the same package struct | K k24 / k34 (k22, k25: a top `pk::s_t` written whole) |
| § tpMemberDimGenAbstains703v | `R11V703_GENMEM_OFF` | TypeEmit buildStructTs / buildUnionTs | a struct or union declared in a generate block keeps the base's member typing (golden `unsupported_typespec (DT)`) | M m01_named / m07_genif |

The base already wrote the per-net copy and the unparenting for RENAMED
structs (pass 647): K k02, k14, k16, k18 were wrong on the base the same way
and read STRICT_EQUAL, at golden's objects, after the fixes (k02 oo 9 -> 0,
k14 19 -> 0, k16 2 -> 0, k18 1 -> 0).

## Reproduced numbers (implementer's binary = rebased.bin, md5 ad59ed0b...)

- 69 implementer cells, both modes: every verdict of the report reproduced;
  `R11U703_OFF=1` gives the pristine bytes on 398 runs (199 cells x 2 modes,
  the implementer's, mine and the master's four).
- Master's cells, default mode, order-free distance base -> patched (golden
  objects missing): t01 1340 -> 496 (196 -> 76), t02 1417 -> 669 (200 -> 94),
  t03 276 -> 12 (44 -> 2, STRICT_EQUAL both modes), t04 2857 -> 218 (400 -> 33):
  exactly the master's numbers; the verified binary writes the same.
  Elaborated: t01 1534 -> 690, t02 1435 -> 679, t03 319 -> 47, t04 2865 -> 226;
  Surelog reports ERR UH0725 (unresolved hierarchical reference) in t01, t02,
  t04 elaborated: those cells are not legal for golden in that mode.
- Rows (golden / base / patched object keys missing; idnew):
  TypeParamOverride testflags STRICT_NOTEQUAL fullname -> STRICT_EQUAL (go 7 -> 0),
  default STRICT_EQUAL kept (go 7 -> 0, 129 = golden's 129 objects);
  TypeParamSignalOverride testflags -> STRICT_EQUAL (go 67 -> 3), default
  STRICT_EQUAL kept (go 67 -> 3, oo 7 -> 7); TypeParamMemberAccess d 20 -> 12,
  e 26 -> 18 (oo 35 -> 31); relayed_typeparam_dependent_default 26 -> 12
  (oo 7 -> 5); typeparam_cast_in_genblock 146 -> 108 (oo 5 -> 5). No key lost.
- TypeParamMemberAccess `logic_typespec 37:43 ^typespec_member sbe` x2 (golden
  1 there + 1 `^ref_typespec`): the base held the second object as a
  `packed_array_typespec` at the same parent; the pass corrects its kind to
  golden's, the parent is the base's (the override's clone of `fwd_t`). Base
  cause, named.
- The eight equal uhdm2rtlil rows (TypeParameterAsPortTypeWithStruct,
  typaram_struct_array_elem_read, typaram_struct_array_pattern_write,
  struct_port_array_elem_member_partsel, iface_typeparam_struct_member_bind,
  typeparam_nested_member_port_actual, hierpath_elem_nested_field_partsel,
  type_param_unpacked_port), both modes: oo never rises, golden's missing
  objects fall (e.g. TypeParameterAsPortTypeWithStruct 26 -> 0,
  typeparam_nested_member_port_actual 45 -> 1, type_param_unpacked_port
  81 -> 49), idnew 0: every copy added is golden's object (same kind, name,
  line, parent kind).

## Attack grid (tools: prun.sh cells, both modes; 126 cells of mine)

Axes: where the T-typed signal stands (net, variable, `wire`, input / output
port, two ports in one declaration, function formal, task formal, function
return, procedural local, generate-for local, unpacked array, packed array,
localparam of T, interface signal, interface array, modport port, bare
interface port, interface in a generate-for / generate-if); declarators per
declaration (one, two, three, mixed groups); which signal a continuous
assignment writes whole (none, the first, the last, another signal of the
same package type in the module, in the top); the bound type (struct, union,
enum, typedef alias, nested struct, renamed members, two packages, a
module-local typedef, an import); override form (named, positional, default
not overridden, default overridden with itself, relayed); instances (one,
two, three, in generate-for / generate-if). Member wrap: named typedef,
anonymous variable, anonymous type-parameter default (instance and top),
nested anonymous struct, union, interface typedef, generate-if / generate-for
typedef, function-local typedef, unpacked struct, packed+unpacked member;
default logic, bit, vector, int, byte, package struct, anonymous struct;
one and two dimensions, `[0:1]`, parameter-dependent and overridden bound;
overridden T (vector, struct), two instances. Definition port: port / var,
N default / overridden, one / two instances / generate-for, output, union /
enum / nested anonymous default, T overridden too, literal range, two
dimensions, parameter order, `2*N-1`.

Coverage on the verified binary (default mode): of my 126 cells, 99 read
STRICT_EQUAL (they go to tests/probe/v11u703repro); 27 are residues
(tools/probe/v11u703repro), each base == verified or nearer. No cell reads
further than the base in order-free distance, none holds a key above golden's
and the base's count (idnew 0 on all 199 cells, both modes), none holds fewer
of golden's objects than the base.

Item answers (golden / base / verified):

1. Member wrap names: named typedef `rec_t.fld` / unstored / `rec_t.fld`;
   anonymous variable `fld` (unstored) / - / unstored; anonymous type-param
   default (instance and top) unstored = 686's `work@dut.bundle_t.arr` chain;
   nested anonymous struct in a named typedef `rec_t.inner.fld`; union
   `rec_t.fld`; interface typedef `work@mi.rec_t.fld`; unpacked struct
   `work@mm.rec_t.fld`: all STRICT_EQUAL on the verified binary. So the
   clause is the typedef's name, not the 15 cases' shape (pair m01 / m02).
   Generate block typedef: golden `unsupported_typespec (DT)`: the law
   abstains now (m07, m08). Pass 699's laws act on UNPACKED members whose
   element is an anonymous aggregate; 703 requires a packed member
   (`DT [1:0] fld [2]` abstains, m22): no shape is claimed by both.
   `T [d] f` against `T f`: m01 / m09 (bare equal on base already).
   Overridden: m10 (vector) 31 -> 4, m10b (struct) 19 -> 2, m19 (two
   instances) 36 -> 9 of; the wrapper itself reads right, the `'0` fill size
   is the next cause. int and byte: abstain, a gap (golden writes another
   shape, CMP_FAIL unchanged). logic, bit, vector, package struct,
   anonymous struct, two dimensions, `[W-1:0]` default and overridden:
   STRICT_EQUAL.
2. Copies by object identity: net, variable, input / output port, two ports,
   generate-for local (no copy in golden either), interface, nested struct
   (inner struct copied: n11 13 -> 0), renamed two levels deep (n12 -> 0, both
   modes): every added key is golden's. Union: golden makes no copy, nor do
   we. Enum: not an aggregate, golden and we share. Typedef alias, unpacked
   array: golden copies, the law abstains (A lines). Two nets of one
   declaration: ONE copy at the last (fixed); two declarations: two. Three
   instances: three copies (n14 21 -> 0). Default not overridden: no copy in
   golden or ours (n15); overridden with the default: copy (n15b). Positional
   override: Surelog applies none (v stays `logic_var`). Naming: the copy's
   references store nothing and read the copy's chain
   (`work@dut.u.v.pk::s_t.a`); the base's `work@m.p::data_req_t.we` was the
   module import copy's stored name.
3. Interface: signal, two signals, modport port, bare port, nested struct,
   generate-for, generate-if, two instances, whole assignment (value and
   `'0`): STRICT_EQUAL both modes (i08b `'0` too: n17's CMP_FAIL is its own
   cause). Array of the type (i02): not reached. Default `logic`: nothing to
   copy (equal). t02's 94 missing objects: about 60 belong to the unpacked
   array signal `REQ hist [D]` (its copies, array_var / logic_var elements,
   ranges), 4 `array_var c` port views, 4 `logic_typespec clk`, 4
   `int_typespec` / `parameter ^param_assign`, 2 `gl[g]` select constants.
4. Definition port: p22 / p24 reproduced; the variable of the same form
   (d02) is equal on base and verified (the law is the port's); N default
   (d03), overridden (d01), two instances (d04), generate-for (d11), output
   (d05), two dimensions (d10), parameter order (d12), nested anonymous
   default (d14): all CMP_FAIL -> STRICT_EQUAL. Union / enum defaults (d06,
   d07): the law does not fire (a gap, A lines).
5. Rows: above.
7. For the next pass (law D, Q cells): one rule in all five cells (golden
   types `parameter T X` by a COPY of T's default at the default's span,
   parented at X, in the definition and every instance: q02 `logic_typespec
   4:31 ^parameter X`, q04 with its range, q05 the package struct), plus two
   other causes in the same cells (q04 / q05: the override's typespec parent
   is the type_parameter in golden, unparented in ours; q01: `^X` keeps its
   operation). By the implementers' chains none of the four rows finishes
   with law D alone: TypeParamMemberAccess then has the `'0` size,
   StructParamPatternChildOverride the instance struct span,
   LocalParamShadowsImport the instance views.

## Residues (ranked by rows they stand in)

- the unpacked array of T (N n06, I i02; t02's `hist`): golden copies, no law reaches it.
- typedef alias of the bound struct (N n10, I i12).
- the `'0` fill size of an overridden instance (M m10, m10b, m19; TypeParamMemberAccess).
- a generate-block typedef with a `T [d]` member (M m07, m08: unsupported_typespec in golden).
- relay through a middle module (N n21: 7 objects left).
- `wire T v` vpiNetType (N n01_net, K k05); procedural local / task / function formal / return line and type fields (N n17_proclocal, n27, n04, n28), localparam of T (n07): base causes, unchanged.

## Switch-off identity (v2 = verified binary, 199 cells x 2 modes = 398 runs)

- `R11U703_OFF=1`: 398 / 398 byte-identical to pristine.bin.
- `R11V703_OFF=1`, and the three verifier switches together: 398 / 398
  byte-identical to the implementer's rebased.bin.
- Cells each switch moves (of 398): PKGAGGALL 154, COPYFN 168, IFCNETCOPY 48,
  AGGDFLTDIMPORT 28, TPMEMDIM 68, DECLSHARE 34, COPYKEEP 28, GENMEM 4.

## Predicted movers (written before the gate)

- surelog: TypeParamOverride and TypeParamSignalOverride testflags
  STRICT_NOTEQUAL fullname -> EQUAL (conversions); nothing else.
- uhdm2rtlil: no verdict change; content moves in relayed_typeparam_dependent_default,
  typeparam_cast_in_genblock and the eight equal rows above.
- probe: r10v149repro/arms/paramtype fullname(2) -> fullname(1) (a change);
  the new cases of r11u703repro and v11u703repro only-fresh; no regression.
- svtests: no verdict change expected; content may move in generated designs
  that override a type parameter by name with a package struct.

## Gate (verified binary frozen, md5 615d6475...; probe surelog uhdm2rtlil svtests)

Exit status 0. `df` 167 GB free before.

- probe `regressions=0 conversions=0 changes=1 only-fresh=151`: the change is
  r10v149repro/arms/paramtype fullname(2) -> fullname(1), as predicted; 151
  new cases (51 of r11u703repro, 100 of v11u703repro).
- surelog `regressions=0 conversions=2 changes=0`: TypeParamOverride and
  TypeParamSignalOverride testflags STRICT_NOTEQUAL fullname(1) -> CMP_EQUAL,
  as predicted.
- uhdm2rtlil `regressions=0 conversions=0 changes=0`.
- svtests `regressions=0 conversions=0 changes=0`.

Movers = the prediction, no other.

## Content scan (gate against the control sweep of ea042cfe5)

`content moved: 514` = 151 ONLY_SWEEP (the new cases) + 363 pairs
(203 NOT_EQUAL, 156 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL).

- 26 suite pairs are the pass's (pristine differs from verified): the two
  conversions, TypeParamMemberAccess, relayed_typeparam_dependent_default,
  typeparam_cast_in_genblock, and the eight equal uhdm2rtlil rows, both
  modes; each read by object identity against golden above (no key above
  golden's and the base's except the named TypeParamMemberAccess one, golden's
  missing objects fall in every row). uhdm2rtlil rows whose bytes moved with
  the verdict not equal: relayed_typeparam_dependent_default and
  typeparam_cast_in_genblock (both nearer).
- 47 suite pairs are not the pass's (ApbSlave, MiniAmiq, Scoreboard,
  SeqDriver, SimpleUVM, Tnoc, 17 ibex rows, prim_lfsr_perm): the pristine
  binary rerun in this worktree writes the gate's content on all 47
  (`uhdm-strictcmp --canon-fullname 2` STRICT_EQUAL on 45, Tnoc's two
  byte-identical): checkout-path noise of the control.
- 157 sv-tests pairs (UVM rows, chapter-18 constraint rows, chapter-16 UVM
  rows, tnoc): a spread sample of 11 rerun with the pristine binary reads
  STRICT_EQUAL against the gate on 11 of 11: checkout-path noise.
- 137 probe pairs: 134 EQUAL rows stay EQUAL by the gate; three open rows:
  r10v149repro/arms/paramtype nearer (of 77 -> 4, golden's missing 15 -> 3),
  v11u547repro TR/r4_relay_parent_default_same nearer (of 554 -> 372, 78 -> 52,
  no key above), r11u123canon arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL)
  byte-identical between pristine and verified in this worktree (noise).

No open row moved away from golden.

## Slips

- One grid call took a RELATIVE output directory: the cell runner changes
  into the worktree, so the directory was created there; removed at once by
  its literal path, nothing else touched.

No independent second verifier; this README is the verifier's record.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 699 to 701, built
in the main tree, against the binary of that head (the patch met
pass 699's code at two places, in TypeEmit.cpp and LawState.h:
both sides add a block at the same line and both blocks stand).
Four held-out cells (`landing/`) and the sixteen cases of the
eight clause pairs, default and `-elabuhdm`: every run exits 0, no
cell is further from golden than the base by order-free distance,
none holds fewer of golden's objects or more objects beyond
golden, no key stands above golden's and the base's count and the
object lists flag nothing. Distance of the dumps to golden (base
to patched; golden's objects missing, base to patched), default
mode:

| cell | distance | verdict |
|---|---|---|
| t01 a leaf with two type parameters: variables, an unpacked array, a net, a generate-for local; overridden by a qualified struct, an imported one, a same-named struct of a second package, a module-local typedef and through a relaying middle module | 1340 to 496 (196 to 76) | CMP_FAIL |
| t02 an interface with two type parameters: signals, an array of the type, modports; four instances, one in a generate-for | 1417 to 669 (200 to 94) | CMP_FAIL |
| t03 members and ports `T [d]` over a logic, an anonymous struct, a package struct and a vector default; a union, two dimensions; three instances | 276 to 12 (44 to 2) | CMP_FAIL to STRICT_EQUAL |
| t04 a type parameter relayed over two levels with a dependent default | 2857 to 218 (400 to 33) | CMP_FAIL |

In the elaborated mode Surelog reports an unresolved hierarchical
reference for t01, t02 and t04 (the verifier's note), so those
three count in default mode only; t03 reads STRICT_EQUAL in both.
The clause pairs read as the laws state.

### The landing gate

Full gate on the binary that holds this pass and pass 705 (one
gate for the two; each is its own commit): exit 0, regressions=0
on all five stages. Movers of this pass: Surelog TypeParamOverride
and TypeParamSignalOverride convert under their own flags
(STRICT_NOTEQUAL fullname to EQUAL; equal in default mode before
and after); the downstream verdict of
relayed_typeparam_dependent_default moves from EQUIVALENT to
IDENTICAL (the row itself stays not equal, nearer); one probe case
changes (r10v149repro arms/paramtype, fullname 2 to 1); 151 new
probe cases, all EQUAL; uhdm2rtlil and sv-tests: no mover. Content
scan against the sweep of the previous head: these rows, the open
rows TypeParamMemberAccess, relayed_typeparam_dependent_default
and typeparam_cast_in_genblock (nearer, as the verifier shows) and
eight equal uhdm2rtlil rows that take the declaration's own copy
and stay equal; every other database outside the two passes is
identical.
