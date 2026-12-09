# r11u637repro: an elaborated type parameter's struct / union clone is a deep copy

Implementer pass 637 (base 9d4dfd461, Surelog/UHDM v1.95 goldens). No
independent verifier had run when this README was written. The verifier
(tools/probe/v11u637repro/README.md, v1.96 goldens) added an interface
abstention (§ tpAggCloneIfaceAbstains637v) and replaced the clause pairs
that varied more than one property; CLAUSES holds the verified table.

## Census by cause (the 13 brief tests, both modes)

Census on the pristine binary, each row on its own command line from the
control sweep 9d4dfd461. The rows were read against golden by the first
object uhdm-cmp names, then by every object (strictcmp, idlist, parent
chains).

| cause | tests (rows) | first difference, golden against ours | taken |
|---|---|---|---|
| C1 an overridden type parameter bound to a module-local struct typedef: golden's clone deep-copies every typedef its members reach (unhomed, references named through the copy); a relay `.T(T)` holds its own copy | typeparam_default_twin_inst, typeparam_struct_member_width, typeparam_relay_member_range (u, 6 rows) | `module_inst work@intf` / `work@mid` named first: a typespec's vpiInstance, golden none, ours the definition module | **yes**, § tpAggCloneDeepCopy637, § tpAggCloneCaUnparented637 |
| C2 `comp_t k;` in a generate block of a type-parameter module: golden a struct_net, ours a struct_var | typeparam_genscope_struct (u, 2) | gen_scope named first | no |
| C3 top-module ports `p::data_t [0:0]`: golden packed_array_var, ours logic_net (long tail) | foreach_typeparam_packed_array_elems (u, 2) | module_inst under the design | no |
| C4 a block-level `import p::cfg`: golden lists an import_typespec under the module's typedefs and p::f as the module's task_func | BlockPackageImport (s, 2) | module_inst under the design | no |
| C5 a package typedef's vpiInstance (the package) where ours has none | hex_literal_wildcard_digits, paramod_struct_default_array_fill (u, 4) | package under the design | no |
| C6 ref_obj `b` in an out-of-class method's queue-slice bound: golden bound to `C::grant.b` (int_var), ours unbound | QueueSliceVarBound (s default; the testflags row is equal) | int_var under an assignment | no |
| C7 interface array member nested element field: many objects (bit_select names, interface variable) | iface_array_member_nested_elem_field (u, 2) | int_var under an assignment | no |
| C8 ref_obj `CR_Count` bound to an enum_const | varsel_flat_alias_elem_write (u, 2); ibex_top, ibex_top_tracing (large) | enum_const under an enum_typespec | no |

C1 is the only cause behind three tests and the five type-parameter tests
of the brief share no other cause (C2 and C3 are separate). Pass 628's
patch (package parameter phantoms in the elaborated listing) is a different
rule from C5's (a typespec's vpiInstance in a package); neither is the C1
rule.

## The laws

### § tpAggCloneDeepCopy637 (R11U637_TPAGGCOPY_OFF), src/ParamEmit.cpp

Surelog's `ElaborationStep::elabTypeParameter_` (ElaborationStep.cpp, the
override's `compileTypespec` in the parent instance and
`spec->VpiParent(uparam)`) hands the elaborated listing the typedef's
object. The elaborated listing copies it with UHDM's `clone_tree`, which
uniquifies typespecs (`ref_typespec::DeepCopy` clones the actual). So:

- a member typed by another typedef of the module (`n_t a;`, a struct
  typedef; `w_t a;`, a vector typedef reached through the member clone's
  Typedef_alias) holds its OWN copy of that typedef. The copy is unhomed
  (vpiInstance unset: UhdmWriter homes the definition objects after the
  copy). Its references store no full name and are named through the copy
  (`work@dut.h.u.T.s_t.a.n_t.a.W`). Ours pointed the member at the
  definition's object, homed at the module.
- every typespec a reference of the clone reaches is parented at that
  reference, the member's own inline typespec included (`logic [1:0] b;`:
  parent ref_typespec, not typespec_member). This holds for a flat
  struct too (ta01: the parent field, 9 records on the base, 0 now).
- a relay `.T(T)` of an overridden source parameter holds its own copy of
  the source's clone (twin_inst: `u_mbox.u0.req_t` and `u_mbox.u1.req_t`
  are two objects).
- under --elabuhdm, the elaborator's evaluation of every bound reference of
  a typespec it reaches leaves an unparented constant that nothing
  reaches. Golden has none (Surelog saves with garbage collection on).
  The copies would add one per reference, so a sweep before the save
  (aggCopyOrphans637, uhdm_main.cpp) erases the unreached, unparented
  constants that start at a copied reference. The base's own orphan at
  the same span leaves too, which moves toward golden.

Abstains:

- a package's typedef (ta12: golden's copy keeps vpiInstance pk and the
  bare name `w_t`);
- an interface's typedef (ta32);
- an ordered override (ta19: golden applies none, as with
  tpCloneAbstainsOrdered617v);
- a member of a kind the base's clone builds wrongly (ta08 enum member,
  ta09 packed array of a named type);
- a relay whose source kept its default (ta35: golden copies there too,
  but the base's source object is not golden's).

### § tpAggCloneCaUnparented637 (R11U637_TPAGGCA_OFF), src/ParamEmit.cpp

A continuous assignment of the module instance that writes WHOLE a body
variable or a port net typed T, or typed by a packed array of T, leaves
golden's struct/union clone unparented. The source is UhdmWriter.cpp:2306,
`tps->VpiParent(nullptr)` on the bound variable's typespec; the scan is
tpEnumCaBindsInstVar184v's. A part-select target (ta41) and an
interface instance (ta38) keep the parent. The references below an
unparented clone store no full name (aggUnparent637): the reader names
them through the clone alone (`my_t.x`). Without that, a name stored
through the type parameter (`work@tb.d.T.my_t.x`) survived where the
holder's own assignment to the typedef unparents it as well
(contAssignLhsTsUnparented134 renames only the names that read the chain
it saw). The first gate found this: r11u152repro PS/p10_port_and_dims_var
and v11u611repro VD/f02, f05 went EQUAL -> STRICT_NOTEQUAL fullname.

## Grid (tools/probe/r11u637repro/cases/TA; the cases that read EQUAL moved to tests/probe/r11u637repro/cases/TA)

| case | default: base -> law | --elabuhdm: base -> law | where |
|---|---|---|---|
| ta01_flat | EQ 154 -> EQ 154 | EQ 152 -> EQ 152 | tests |
| ta02_nested | CMP_FAIL -> EQ 183 | CMP_FAIL -> EQ 181 | tests |
| ta03_nestedparam_ca | CMP_FAIL -> EQ 266 | CMP_FAIL -> EQ 270 | tests |
| ta04_nestedparam_noca | CMP_FAIL -> EQ 258 | CMP_FAIL -> EQ 262 | tests |
| ta05_nestedparam_nonleaf | CMP_FAIL -> EQ 314 | CMP_FAIL -> EQ 318 | tests |
| ta06_vectd_member | CMP_FAIL -> EQ 187 | CMP_FAIL -> EQ 185 | tests |
| ta07_vectd_param_relay | CMP_FAIL -> EQ 382 | CMP_FAIL -> EQ 389 | tests |
| ta08_enum_member | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta09_packedarr_member | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta10_union | CMP_FAIL -> SNE endcol | CMP_FAIL -> SNE endcol | tools (residue) |
| ta11_alias_member | CMP_FAIL -> EQ 239 | CMP_FAIL -> EQ 237 | tests |
| ta12_pkg_member | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta13_localparam_type | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta14_twin | CMP_FAIL -> EQ 269 | CMP_FAIL -> EQ 270 | tests |
| ta15_nontop | CMP_FAIL -> EQ 234 | CMP_FAIL -> EQ 232 | tests |
| ta16_iface_child | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta17_genblock_inst | CMP_FAIL -> EQ 265 | CMP_FAIL -> EQ 269 | tests |
| ta18_genblock_typedef | CMP_FAIL -> SNE endcol | CMP_FAIL -> SNE endcol | tools (residue) |
| ta19_ordered | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta20_nested_relay | CMP_FAIL -> EQ 267 | CMP_FAIL -> EQ 265 | tests |
| ta21_flat_relay_twin | EQ 354 -> EQ 354 | EQ 355 -> EQ 355 | tests |
| ta22_relay_ca | CMP_FAIL -> EQ 340 | CMP_FAIL -> EQ 344 | tests |
| ta23_nested2 | CMP_FAIL -> EQ 362 | CMP_FAIL -> EQ 381 | tests |
| ta24_relay_nonoverridden_src | EQ 170 -> EQ 170 | EQ 168 -> EQ 168 | tests |
| ta25_relay3 | CMP_FAIL -> EQ 422 | CMP_FAIL -> EQ 426 | tests |
| ta26_pkg_struct_override | EQ 287 -> EQ 287 | EQ 285 -> EQ 285 | tests |
| ta27_twin_relay_nested | CMP_FAIL -> EQ 359 | CMP_FAIL -> EQ 360 | tests |
| ta28_unit_default | EQ 199 -> EQ 199 | EQ 197 -> EQ 197 | tests |
| ta29_unit_override | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta30_mod_default_override_same | CMP_FAIL -> EQ 186 | CMP_FAIL -> EQ 184 | tests |
| ta31_mod_no_override | EQ 223 -> EQ 223 | EQ 202 -> EQ 202 | tests |
| ta32_iface_holder | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta33_vectd_override | EQ 190 -> EQ 190 | EQ 191 -> EQ 191 | tests |
| ta34_named | CMP_FAIL -> EQ 258 | CMP_FAIL -> EQ 262 | tests |
| ta35_relay_src_default | EQ 246 -> EQ 246 | EQ 244 -> EQ 244 | tests |
| ta36_relay_src_override | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta37_relay_default_vec_twin | SNE fullname -> SNE fullname | SNE fullname -> SNE fullname | tools (residue) |
| ta38_iface_ca | CMP_FAIL -> CMP_FAIL | CMP_FAIL -> CMP_FAIL | tools (residue) |
| ta39_mod_ca | CMP_FAIL -> EQ 149 | CMP_FAIL -> EQ 145 | tests |
| ta40_mod_ca_arr | CMP_FAIL -> EQ 180 | CMP_FAIL -> EQ 171 | tests |
| ta41_mod_ca_partsel | CMP_FAIL -> EQ 150 | CMP_FAIL -> EQ 149 | tests |
| ta42_nested_relay_noca | CMP_FAIL -> EQ 255 | CMP_FAIL -> EQ 253 | tests |

Coverage (both modes alike; 42 cells). Golden differs from the base on 40
cells: 33 CMP_FAIL, 1 STRICT_NOTEQUAL (ta37), and the parent field on 6
strictly equal cells (ta01, ta21, ta24, ta26, ta28, ta35). The law's
predicate reaches 25 of them. It brings 21 CMP_FAIL cells to STRICT_EQUAL
and takes the parent records of ta01 and ta21 from 9 and 20 to 0; ta10 and
ta18 move to STRICT_NOTEQUAL endcol. ta24, ta26, ta28 and ta35 are
outside the predicate (a vector, a package, a default, a kept relay
default), and their parent records are unchanged.
ta10 (union) and ta18 (a typedef in a generate block) move from CMP_FAIL to
STRICT_NOTEQUAL endcol: the end column of the base's union clone and of a
gen-scope typedef's clone, a separate deficiency. Cells with an object
neither golden nor the base has: 0, except ta36. There the new key
`struct_typespec s_t ^type_parameter` is golden's (golden 2, base 2,
ours 3); the excess is the base's definition object, which the base parents
at the type parameter where golden parents it at the design. The
R11U637_OFF output is byte-identical to the pristine binary on all 84 cells
(42 cells, both modes).

Residues (tools/probe/r11u637repro/cases/TA):

- ta08 enum member, ta09 packed array of a typedef member: the base builds
  the member's kind wrongly; abstained.
- ta10 union: endcol of the clone.
- ta12 package member typedef: abstained (golden's copy keeps pk and the
  bare name).
- ta13 a `localparam type`: another cause (struct_net/var kind).
- ta16 interface child, ta32 interface holder, ta38 interface CA: the
  interface's variable kind and the members' inline parents (other
  causes; ta32 abstains).
- ta18 genblock typedef: endcol.
- ta19 ordered override: abstained.
- ta29 `$unit` override: other first differences (port net/var kind).
- ta36 relay of a `$unit` struct override: the base's definition object's
  parent.
- ta37 the relay of a relayed vector default (twin instances): the
  fullname residue of typeparam_default_twin_inst. Base and law alike.


## Targets

| test | default | testflags | after the law |
|---|---|---|---|
| typeparam_struct_member_width | CMP_FAIL -> STRICT_EQUAL 716 | CMP_FAIL -> STRICT_EQUAL 626 | **converted** |
| typeparam_default_twin_inst | CMP_FAIL -> STRICT_NOTEQUAL fullname | same | moved nearer: 10 ref_obj full names. The relay of mbox's non-overridden vector default `addr_t = logic [AxiAddrWidth-1:0]` into u0/u1 needs its own copy (another rule; residue case ta37) |
| typeparam_relay_member_range | CMP_FAIL -> CMP_FAIL | same | moved nearer (the C1 objects agree); next is port `pop`'s hier_path decompile: golden `r_i.b.id[2 - 1:0]`, ours `[IdxWidth - 1:0]` (a port actual's part-select bound fold) |
| the other 10 tests | unchanged | unchanged | not taken (census causes C2 to C8) |


## Predicted movers

Written before the gate. The law fires (R11U637_TRACE, final binary) on
these 21 rows of the Surelog and uhdm2rtlil suites, default mode; the
testflags rows of the same tests are the same. Each was rerun on its own
command line against golden, pristine against law:

- Conversions: uhdm2rtlil typeparam_struct_member_width (default,
  testflags).
- Not equal, status moved: uhdm2rtlil typeparam_default_twin_inst
  (CMP_FAIL to STRICT_NOTEQUAL fullname, both modes).
- Content only, status unchanged:
  - not equal: typeparam_relay_member_range, typeparam_genscope_struct,
    typeparam_port_bits_localparam, typedef_bits_child_port_actual
    (uhdm2rtlil); TypeParamMemberAccess, TypeParamPortBits (Surelog).
  - STRICT_EQUAL before and after, with fewer parent records:
    TypeParamBitsBoundType, TypeParamElab, TypeParamRelayBitsScope,
    TypeParamRelayNameCapture (Surelog); gen_scope_typaram,
    packed_2d_row_single_index, packed_array_struct_port_sel,
    struct_member_cfg_width, typaram_bits_declaring_scope,
    typaram_internal_struct_binding, typeparam_bits_ancestor_member,
    typeparam_relay_name_capture, typeparam_struct_sibling_member_offset
    (uhdm2rtlil).
- Probe stage: only this pass's 29 new cases; no earlier case moves.
- Not run here: sv-tests (the law reaches type-parameter rows there too).
  Predicted: content only, toward golden.


## Gate

Gate 1, on the binary before aggUnparent637: probe regressions=3 (p10,
f02, f05: fullname, see above), only-fresh 29; surelog regressions=0
conversions=0; uhdm2rtlil regressions=0, conversions=2
(typeparam_struct_member_width default and testflags), changes 2
(typeparam_default_twin_inst CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname, both
modes). That is the prediction above. The fix: p10, f02 and f05 read
STRICT_EQUAL; the grid's verdicts, parent counts and idnew are unchanged;
the 42 firing rows' verdicts are unchanged; the all-off output matches the
pristine bytes on 90 cells.

Gate 2, on the final binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil"`, exit 0):

- probe: regressions=0, conversions=1, only-fresh 29 (this pass's cases).
  The conversion, r11u170verify/cases/gw/z10 (STRICT_NOTEQUAL fullname(6)
  to EQUAL), was not predicted. It is toward golden. Both laws fire on it:
  a module-local struct is given through `.T` to a leaf whose generate
  block assigns the port whole.
- surelog: regressions=0, conversions=0, changes=0.
- uhdm2rtlil: regressions=0. The two conversions were predicted:
  typeparam_struct_member_width, default and testflags, CMP_NOTEQUAL to
  CMP_EQUAL. The two changes were also predicted and are toward golden:
  typeparam_default_twin_inst, default and testflags, CMP_NOTEQUAL to
  STRICT_NOTEQUAL fullname(10). The residue is ta37.

Content scan of gate 2 against the base's control sweep. 95 pairs moved:
29 are only in the sweep (the new cases), and 66 moved content. The
analysis covers them all:

- The pristine binary, run in this worktree on the row's command line,
  writes gate 2's bytes for 24 ibex/prim uhdm2rtlil pairs and 11 UVM
  pairs (MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave). These pairs
  are path noise of the control machine.
- Five probe cases moved content: p14_nested_pass, gw/z06, gw/z10,
  t06_relay_struct and GT/z07. All five read EQUAL in gate 2.
- Firing rows whose content moved:
  - Surelog: TypeParamElab, TypeParamMemberAccess and Tnoc.
  - uhdm2rtlil: packed_2d_row_single_index, typedef_bits_child_port_actual,
    typeparam_default_twin_inst, typeparam_relay_member_range and
    typeparam_struct_member_width.
  - All rows are in both modes, and their gate verdicts are as above.
  - Tnoc, CMP_NOTEQUAL decompile before and after, fires 149 times per law.
    Its walk exceeds the strict comparator's canon limit, so it was not
    judged object by object.
- Rows whose only change is fewer parent records do not show, because the
  scan's comparator does not read parents.

Not run: sv-tests, downstream. No independent verifier has run yet.
