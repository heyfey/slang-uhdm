# Pass 699, verifier (v11u699repro)

Adversarial verification of pass 699 (tools/probe/r11u699repro): five laws
about a struct or union member that is an unpacked array of an ANONYMOUS
struct or union.  Base d0896cfa3.  The verified binary is the
implementer's patch plus three switched fixes; both modes (default and
`-elabuhdm` testflags), equality judged with collection on.

## Verdicts

| Law | Switch | Verdict |
|---|---|---|
| § anonStructElemMemberTs699 | R11U699_ANONSTRUCTELEM_OFF | ACCEPT-WITH-FIX (§ anonUnionElemTs699v, § pkgViewSwapElemFollows699v) |
| § anonMemberArrayListingShape699 | R11U699_ANONMEMBERARRAYMAIN_OFF | ACCEPT-WITH-FIX (§ paramCopyCloneShape699v) |
| § anonElemMemberRefChain699 | R11U699_ANONELEMREFS_OFF | ACCEPT |
| § pkgNestedElemInst699 | R11U699_PKGELEMINST_OFF | ACCEPT |
| § anonChainPkgSep699 | R11U699_ANONCHAINSEP_OFF | ACCEPT |

The target row struct_unpacked_array_member_genvar is STRICT_EQUAL in both
modes on the verified binary (cell copy: 825 / 1004 objects; golden's
objects missing 58 -> 0, ours beyond golden 2 -> 0).

## The fixes

### § anonUnionElemTs699v (R11V699_UNIONELEM_OFF), src/TypeEmit.cpp

The element of `union {..} m[2]` (packed or unpacked) is a union_typespec
at the `union` keyword parented at the member, its members below it:
§ anonStructElemMemberTs699's element for a union.  The law never fired
for unions: makeTypespec's union arm reads the DECLARED type (the array),
so the unpacked form stayed bare and the packed one took
anonAggregateElemTs's logic_typespec.  Both builders (buildStructTs,
buildUnionTs).  Order-free distance: vu01 115 -> 0, vu09 (packed, the
implementer's A line sa21) 85 -> 0, the master's u01 151 -> 40 (it held 19
of the 24 missing objects there).

### § paramCopyCloneShape699v (R11V699_PARAMCOPY_OFF), src/TypeEmit.cpp, ParamEmit.cpp, LawState.h

A PARAMETER's copies of a struct typespec keep the clone shape (array at
the member's ref, range at the array, element at the Elem ref).  Golden
(parent chains, copy by copy): the typedef's own listing is listing-shaped,
every copy a parameter makes of a typedef is clone-shaped (vp03, sa39),
and for a parameter of an ANONYMOUS struct type the declaration's typespec
at the parameter is listing-shaped while the elaborated copies
(patchParamTypespecs) are clone-shaped (vp01, the master's z12 twin).  The
law's clauses "below a dotted alias" and "no named struct on the stack"
took them all into the listing shape.  State: `paramTsCtx699v` (set by
makeParamTs), `paramPatchCtx699v` (set by patchParamTypespecs).  The
remaining difference in those cells is the base's copy count (golden one
clone more than ours: vp03 array ^ref_typespec 3 / base 3 / ours 2 plus
our listing 1 = golden's 1 listing + 3 clones less one).

### § pkgViewSwapElemFollows699v (R11V699_SWAPELEM_OFF), src/ParamEmit.cpp

emitPackage's def/top listing swap moves the member arrays between the two
package listings; the element stayed parented at the old member, so
typedefParentModel134 (the last-writer renamer) named the elements of the
package listing and of an importer's copy crosswise (golden
`p::p::t_t::top::g` against `work@top.p::t_t.top.g`).  The element now
follows its array.  vu05 (wildcard import) CMP_FAIL -> STRICT_EQUAL, vu07,
vu08 likewise; vu06 (scoped `p::t_t`, no importer copy) is the control.

## The master's items (golden / base / patched; distances base -> verified)

1. **u04, struct parameters.** Golden writes the anonymous element with its
   members in EVERY copy of `t_t`: 10 of 10 (2 listing copies parented at
   `typespec_member 'm'`, 8 clones at `ref_typespec`).  Ours makes 7
   copies of t_t (the base's copy count) and the patch writes the element
   in all 7: `struct_typespec '' 3:5` 10 / 0 / 7, `typespec_member x`
   10 / 0 / 7.  The eight keys above golden's and the base's count are
   parent-only: golden's clones parent the element's leaves at
   `ref_typespec`, ours at `typespec_member` -- the base's parameter-copy
   model for EVERY member.  Named on twins: the logic twin W/w02 shows
   `logic_typespec ^typespec_member` 2 / 7 / 7 on the base already, the
   no-dimension twin w03 the same (both pn SAME).  w04 (package only)
   counts equal; w05 (default only) and w06 (override only) golden adds
   three clones each.  No copy golden lacks the element: the law writes
   exactly golden's copies among the ones the base writes.  Distance 1443
   -> 812, golden's missing 255 -> 171, ours beyond 33 -> 61 (the leaves
   counted once per copy at the other parent).  Residue, named.
2. **u01 (24 missing).** 19 were the unpacked union element `un[2]`
   (fixed: § anonUnionElemTs699v); u01 now 490 -> 40, missing 82 -> 5.
   The 5 are base == patched: the `t_t` span of the function formal (12:45
   against 2:11), hier_path index constants parented at the bit_select
   (golden none), and the bit_select `m` of `arr[1].m[0].y = s` named
   `work@top.arr[1].m[0].y.m` with 9:12-9:16 (golden `arr[1].m[0]`,
   9:12-9:13; base the same, VB/vb02).  sa21 packed union: a gap, now
   fixed (B pair vu09/vu01).  sa20 enum element: a gap (golden writes an
   unlocated enum_typespec, its logic base and the constants; A line).
   sa11 two dimensions: gap, base == patched (A line).  sa04, sa15 range
   keys: the same keys on the logic twins (Y/y07 pn SAME; sa04/sa15 logic
   versions sa02-style), shared range code, A line kept.
3. **Predicate** (anonMemberArrayListing699): no frame of the struct build
   stack is a clone build, the top frame is the struct being built, and
   the nearest non-empty alias on the stack contains `.` or `:` OR no
   frame has an alias; plus (verifier) not a parameter's copy.  Module,
   package, interface listings and module / interface / class / generate
   variables of an anonymous struct type: golden listing-shaped (y03, z05,
   z06, z08, z09, vh cases).  u03: 316 -> 51, missing 55 -> 7; the 7 are
   base == patched: the array parented at `typespec_member 'm'` in the
   package listing (the base's def/top swap; golden none), index
   constants' parents, a cont_assign hier_path duplicate.  `$unit`
   (sa26, sa09): a gap, golden writes the listing shape (A line kept).
   Port, formal and procedural-local anonymous structs (VR vr01-vr06):
   golden parents the outermost range at the port / io_decl / begin; the
   law leaves it parent-free (base: at the array).  Named residue; the
   distance still falls (vr04 port logic twin: ours beyond 16 -> 3,
   missing 18 -> 5).  Function-local typedef sa19: implementer's residue,
   base == patched keys.
4. **u02.** 582 -> 26; STRICT_NOTEQUAL fullname in both modes from one
   cause after the swap fix: the ref of a typedef'd member in a nested
   anonymous struct is named `c.n_t` where golden writes
   `p::p::t_t::r::c::n_t` (VB/vb01 without any array: base == patched).
   The cross-named elements of the import copy were the second cause
   (fixed, § pkgViewSwapElemFollows699v).  The `constant 0:0` without a
   parent above in default mode (9 / 3 / 11 before; key idnew=1 now) is
   the base's: the logic twin VB/vb04 shows 3 / 4 / 4 default, 3 / 3 / 3
   elab.  Separator joins: `::` while a package is on the chain (sa34,
   un21, un26), `.` on a module chain (sa40); a class property's chain
   (VH/vh16, vh17) is NOT joined by this law: golden `zp::C::pk::slot`,
   ours `slot` on base and patched alike (logic twin vh17 pn DIFF only by
   other laws, verdict STRICT_NOTEQUAL on base too).  Equal names: the
   probe stage of the gate (no regression) and the sv-tests stage say no
   equal case changed name.
5. **Reference names.** `v.m[1].x`, `arr[1].m[0].y`, `a.in[0].e[1]` (u01)
   and the u02 chains: expression names base == patched (the laws touch
   typespec member refs only); the typespec member refs through the
   array now carry golden's names (u01 fullname differences 0).
6. **Identity and switches.** The target row: object keys equal in both
   modes.  The 20 implementer cases and my 16 equal cases: STRICT_EQUAL
   both modes.  Switch-off identity on 101 cells x 2 modes (the
   implementer's 40, my 61): `R11U699_OFF=1` and the five R11U699 switches
   together give the pristine bytes 202 / 202; `R11V699_OFF=1` and the
   three R11V699 switches together give the implementer's bytes 202 / 202.
7. **Gate**: below.
8. **For the next pass** (from the implementer's table and its first
   divergences; not re-measured here):
   - packed_struct_array_member_read: a rule (net kind of a packed-array
     port read in a generate-for; scratch pair pn04/pn01) -- takeable.
   - param_dyn_elem_select: a rule (packed_array clone of a package
     enum-array typedef, the shape of passes 108/111/695) -- takeable.
   - const_func_case_chain: the return-constant typespec is a rule; the
     parameter value format is a fold.
   - param_default_pattern_packed_words: the typespec of a folded element
     select is a rule; the unreached copies per iteration go with it.
   - func_const_table / struct_array_elem_pattern_assign / typedef seed:
     evaluator folds; func_struct_array_member_cond_write is pass 687's.

## Attack grid

Held-out equal cases: tests/probe/v11u699repro/cases (VU unions and the
swap, VP the parameter pair partner and a nested typedef, VH variables,
classes, generate scopes, imports).  Residues:
tools/probe/v11u699repro/cases (VP parameter copies, W the u04 family,
VR ports / formals / locals, VB base causes, VH other homes, LC the
master's four cells).

| Axis | Cells | Verified binary |
|---|---|---|
| union element, unpacked / packed / no dim / in package / unused | vu01 vu09 vu10 vu02 vu04 | all STRICT_EQUAL |
| union element in an anonymous variable | vu03 | default EQUAL, elab fullname (base member-ref names) |
| package import (wildcard / scoped / one child / two) | vu05 vu06 vu08 vu07 vh04 | STRICT_EQUAL |
| class typedef, generate-for users, element in generate, procedural var | vh01 vh03 vh05 vh06 | STRICT_EQUAL |
| union holder with struct element | vh02 | STRICT_EQUAL |
| parameter of a typedef / of an anonymous type | vp03 vp04 vp01 vp07 vp08 | closer; copy count (base) |
| port / formal / local anonymous struct | vr01-vr06 | closer; range parent residue |
| interface typedef, `$unit` port type, desc range, param size | vh07-vh11 | base causes, named |
| class property chain, genblk typedef, func formal | vh12-vh21 | base causes |

## Predicted movers (written before the gate)

- uhdm2rtlil struct_unpacked_array_member_genvar, default and testflags:
  CMP_NOTEQUAL -> EQUAL (as the implementer).
- probe: the implementer's 20 cases and my 16 (only-fresh=36, all EQUAL);
  conversions r11u461 un21, un26, v11u461 vc08, vn03 (anonChainPkgSep699).
- surelog: none.
- sv-tests: no verdict change predicted; byte changes in rows with an
  anonymous struct or union array member (chapter 7 struct / union
  tests), with a union element or a struct parameter of such a type.

## Gate and content scan

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary, exit 0, golden cache 7673 of 7675 served.

- probe: regressions=0 conversions=4 changes=0 only-fresh=36
  only-committed=0.  Conversions r11u461repro UN/un21, un26, v11u461repro
  VC/vc08, VN/vn03 (STRICT_NOTEQUAL fullname -> EQUAL), as predicted; the 36
  fresh cases are the implementer's 20 and mine 16, all EQUAL.
- surelog: regressions=0 conversions=0 changes=0, as predicted.
- uhdm2rtlil: regressions=0 conversions=2: struct_unpacked_array_member_genvar
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL, as predicted.
- svtests: regressions=0 conversions=0 changes=0 (EQUAL=1791 of 2346), as
  predicted: no verdict change.

Content scan against the control sweep of d0896cfa3: 243 pairs moved in
content.  36 ONLY_SWEEP (the new probe cases), the four probe conversions
(STRICT_NOTEQUAL fullname against the control, EQUAL against golden), the
target row in both modes, and 202 rows of open or path-carrying rows: the
UVM rows of surelog (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard), ApbSlave
(col), the ibex and prim_lfsr_perm rows of uhdm2rtlil, Tnoc (RAW), and the
UVM-including sv-tests rows (chapter 16 `-uvm`, chapter 18, generated UVM
classes and examples, testbenches, uvm_files, tnoc).  Every one of those
was rerun with the PRISTINE binary on its own command line in this
worktree and compared (`uhdm-strictcmp --canon-fullname 2`) with the
gate's database: 201 STRICT_EQUAL, and the three Tnoc databases (too
large for the re-expanded walk) STRICT_EQUAL by the raw walk (`--no-canon`).
The pass moved none of them: every open row whose content the scan lists
is moved by the checkout path alone.  (These results were written into
this README after the gate; nothing else changed after it.)  The probe pair r11u123canon
t07_nested_struct_dag16 reads RAW_STRICT_EQUAL and stays EQUAL against
golden in the gate.

## Residues, ranked by golden's keys left

1. Parameter copy count and leaf parents (u04 family, vp03, vp04, sa39):
   base's parameter-copy model.
2. Outermost range parent of port / formal / local anonymous structs (VR).
3. Typedef'd member ref names in nested anonymous structs (vb01, u02).
4. Enum element (sa20), two dimensions (sa11), `$unit` listing (sa26).

## Slips

One: an `rm -f` of two files of my own scratch copy of the target row
(its checkrtl.expected and test_slang_equiv.ys, copied a moment earlier
under the scratch cell directory) ran inside a compound command with a
variable path, against the removal rule (literal absolute paths, a call of
their own).  Nothing outside my scratch was touched.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 692 to 698, built
in the main tree, against the binary of that head. Four held-out
cells (`landing/`) and the sixteen cases of the eight clause pairs,
default and `-elabuhdm`: every run exits 0 and no cell is further
from golden than the base by order-free distance. Distance of the
dumps to golden (base to patched; golden's objects missing, base to
patched), default mode (the elaborated mode reads the same within
a few lines):

| cell | distance | verdict |
|---|---|---|
| u01 a struct, a packed struct, a union and a struct with an inner array as anonymous elements; a variable, an array and a function formal | 490 to 40 (82 to 5) | CMP_FAIL to STRICT_NOTEQUAL |
| u02 three levels in a package, a typedef'd member, two children and the top | 582 to 26 (106 to 4) | CMP_FAIL to STRICT_NOTEQUAL |
| u03 an interface typedef and a package typedef as port types, through modports | 316 to 51 (55 to 7) | CMP_FAIL |
| u04 a package localparam and a module parameter of the struct type, default and overridden | 1443 to 812 (255 to 171) | CMP_FAIL |

Named, as the verifier names them above: u04 holds more objects
beyond golden than the base (33 to 61: the element stands in all
seven of our parameter copies, golden has ten, and its leaves hang
at the typespec_member as every member of a parameter copy does on
the base); the first case of the parameter pair (vp03) holds one
fewer of four keys than the base (3 / 3 / 2: the base's third
clone-shaped array was the typedef's own listing, which golden
writes listing-shaped, and golden has one parameter copy more than
ours) while its missing objects fall from 41 to 40; u02 and the
swap pair's first case hold constants without a parent above
golden's count (9 / 3 / 11 and 3 / 2 / 4), which the logic twin
vb04 shows on the base. The clause pairs read as the laws state.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil struct_unpacked_array_member_genvar
converts (default and testflags); its downstream verdict moves from
STATUS_DIFF to IDENTICAL (64 gates on both sides); four older probe
cases convert through the separator law (r11u461repro UN/un21,
UN/un26; v11u461repro VC/vc08, VN/vn03, strict only before); 36 new
probe cases, all EQUAL; the Surelog suite and sv-tests: no mover.
Content scan against the sweep of the previous head: these rows and
cases; every other database is identical.
