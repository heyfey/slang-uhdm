# Pass 690 (r11u690repro): an interface alias's member type copies, interface-port typedef range references, comparison folds of generate parameters

Implementer pass. No independent verifier has run on this pass yet (the
campaign's verifier follows). Base c64dae2b7 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `<` / golden = Surelog;
RHS / `>` = ours.

## Table by cause

Every target was read in both modes on the base (the base binary on the
row's own command line): golden dumped against ours with ids stripped, the
strict comparator and `uhdm-cmp` on the pair, and the object keys (kind,
name, line, parent kind) compared. Key distance = keys in one database and
not the other. The two modes have the same causes in every row.

| Test | Key distance base -> pass (default / testflags) | What differs | Cause | Golden pairs? | Taken |
|---|---|---|---|---|---|
| InterfaceTypedefAlias (s) | 21/21 -> 12/12, CMP_NOTEQUAL -> **STRICT_EQUAL** | (A) des's alias clone of the interface struct (`typedef types.hdr_t hdr_t;` reaching `typedef hdr_fields hdr_t;`): the member `dest`'s `enum_typespec pt_e` points at the interface's enum (vpiInstance = the interface) where golden binds a COPY with no instance, parented at the member's ref_typespec (9 keys, the CMP failure); (E) the ref_obj `W` in the member's range `logic [W-1:0]` named `work@typ.hdr_fields.d.W`, golden `hdr_t.d.W` (strict fullname); (P) the port views' parameter Lhs: golden uses the definition's parameter, ours one per view (12 keys, invisible to both comparators) | (A) Surelog's alias clone deep-clones the member types (UHDM clone_tree, uniquified typespec) at compile time, so the copy has no instance; (E) ComputeFullName reads the reference through the renamed struct; (P) pass 678's abstention | (A) yes, A and E grids; (E) yes, E grid; (P) every P cell already reads STRICT_EQUAL | (A) **yes**, § aliasCloneMemberTdClone690; (E) **yes**, § ifacePortTdRenamedRangeRef690; (P) no |
| iface_actual_child_port_name_outer_genscope (u) | 38/38 -> 36/36, CMP_NOTEQUAL -> **STRICT_EQUAL** | (F1) `localparam bit L = is_local(i)` (`return n == 2;`) in a generate block: golden `1'b0`/`1'b1` BIN size 1 binary const on the parameter and its param_assign, ours UINT; (F3) the overrides `bus_if #(.LOCAL(L))` copy that form in golden; the reference-style port view keeps the interface's default UINT:1; (F2) the definition listing's `is_local(i)` func_call: golden at the callee name, parented at the param_assign, ours the whole call, unparented; (P) 36 keys as above | (F1) Surelog's evaluator gives a comparison's result as a one-bit binary value, through a constant function's stores as well; (F2) the generate parameter's initializer is compiled as a constant expression (as constCallNameSpan137 found for an if-generate condition); (F3) an override copies the referenced parameter's elaborated constant | (F1)(F2)(F3) yes, F grid | **yes**, § genLpCmpFoldBin690, § defGenLpConstCall690, § ovGenLpCmpBinCopy690; (P) no |
| iface_array_port_elem_member_elem_read (u) | 26/26 stays | the port-view parameters (P), the order of logic_net entries, a hier_path index as a bit_select with an index (golden) against a ref_obj (ours), the header port `t` listed in an interface-array element's view, a constant's parent | interface ARRAY element views, several causes | no (long tail) | no |
| iface_array_member_logic_elem (u) | 58/58 stays | the package typedef element `logic_typespec (iamlp::T)` per use and its end lines, definition against elaborated parent, hier_path against bit_select | package typedef element copies per use | no | no |
| GenForIfaceLocalparamNestedGen (s) | 76/74 stays | a struct- and pattern-valued package/interface parameter: golden has a parameter parented at a param_assign (tagged_pattern, BYT's operations) | passes 684 and 689's ground | no | no (not mine) |
| iface_port_elab_array_count (u) | 136/136 stays | struct typedef `req_t` listings and their ranges per view, struct parameters | passes 684 and 689's ground | no | no (not mine) |
| iface_member_packed_elem_select (u) | 199/199 stays (strict only) | a ref_typespec full name (golden `work@dut.iccm.iccm_mem_export`, ours empty) behind struct/pattern parameter differences | struct parameters (684/689's ground) first | no | no |

Measure (not a target): Tnoc (s, default mode) key distance 1098326 ->
1098242 (golden's objects missing 758263 -> 758180, ours beyond golden
340063 -> 340062): it moved toward golden only.

Causes shared between tests: (P) the port-view parameter Lhs objects stand
in InterfaceTypedefAlias (12), outer_genscope (36) and elem_read; every P
cell (grid P, p01-p15: plain, modport, generic, no override, two, three,
mid, generate-for, element actual, port array, localparam, two parameters,
generate-if, interface port, untyped) already reads STRICT_EQUAL on the
base in the default mode with the extra per-view parameter, so the cause is
invisible to both comparators and was not taken (pass 419's note on Rggen
is the risk of moving it).

## Laws

### § aliasCloneMemberTdClone690 (R11U690_ALIASMEMBERCLONE_OFF)

Site: src/TypeEmit.cpp, the member loop of modAliasTdAtBaseClone484
(helper `aliasCloneMemberTd690`). Golden's rule: an alias typedef of a
struct (`typedef f_t h_t;`, or a module's `typedef types.hdr_t hdr_t;`
reaching it) whose member is of a NAMED type of a module or interface binds
that member's ref_typespec to a copy of the type with no instance, its
inner references named under the alias member (`h_t.k.pt_e`); the base
shared the owner's own type object. Grids A (a01-a19) and E (e01-e09),
both modes; module and interface owners, enum and struct members, a union,
one, two and three instances, generate-for. Clauses and pairs: CLAUSES.

### § ifacePortTdRenamedRangeRef690 (R11U690_IFPORTTDRANGEREF_OFF)

Site: src/UhdmExporter.cpp, the design-final rename of member references.
Golden's rule: in a struct reached through an interface port typedef
(the object ifacePortTdSharesIfaceTs633 renames after the module's
typedef), a reference inside a member's type (`W` in `logic [W-1:0] d`)
is named through the renamed struct (`hdr_t.d.W`), like the member
reference itself. Grid E (e03, e09 against e08).

### § genLpCmpFoldBin690 (R11U690_GENLPCMPBIN_OFF)

Site: src/ModuleEmit.cpp, the generate-scope parameter fold (selBits9).
Golden's rule: a TYPED generate parameter whose initializer is an equality
or relational operator (`==`, `!=`, `<`, `<=`, `>`, `>=`), written directly
or as every value a called function stores in its result (`return <e>;`,
`<f> = <e>;`), takes a one-bit binary constant (`1'b0`/`1'b1`, BIN, size 1,
binary const type) on the parameter and its param_assign, whatever the
declared width; `&&`, `!` and arithmetic keep the decimal. Grid F (f01-f37,
f40), both modes; directly and through automatic, static and package
functions, `return` and the function's name, generate-for and generate-if,
two instances.

### § defGenLpConstCall690 (R11U690_DEFGENLPCALL_OFF)

Site: src/ModuleEmit.cpp, the definition listing's generate parameter
param_assign. Golden's rule: a user call that is a generate parameter's
initializer is located at its callee name (a call in its arguments keeps
its whole span), and a call (user or system) that is the whole right side
keeps the param_assign as parent. Grid F (f40 against f18; f17, f25).

### § ovGenLpCmpBinCopy690 (R11U690_OVGENLPBIN_OFF)

Sites: src/ParamEmit.cpp (the override arms, before elabOvRefIntConst),
src/ModuleEmit.cpp (the registration of genLpPaBySym11),
src/law/LawState.h (`portViewParams690`). Golden's rule: an override actual
or a port actual that is a bare reference to a generate parameter folded by
§ genLpCmpFoldBin690 copies its one-bit BIN form; a reference-style port
view keeps the interface's default (outer_genscope's `u_connector`
views). Grid F (f33, f36; f34). A formal wider than one bit is not
measured and keeps the base arms.

## Grid coverage

Grids under tools/probe/r11u690repro/cases (residues) and
tests/probe/r11u690repro/cases (equal in both modes): A 19 cells, E 9,
F 38, P 15, each in both modes (162 cell-modes). Cells where golden
differs from the base: A 16/16 (default/elaborated), E 8/9, F 36/36,
P 1/3. Cells this pass's binary reads STRICT_EQUAL: A 5/5, E 9/4, F 7/7,
P 14/12 (P unchanged). Cells with an object neither golden nor the base
holds (idnew): 0 of 162. lcobjects flags: F f35 in both modes only
(go 15 -> 18): the base's duplicated override constant carried three
`ref_typespec ^constant` keys that coincided with three of golden's
unparented leftovers; the pass removes the duplicate (golden has it once),
so the three golden keys now read missing as they always were.

Equal cases (tests/probe/r11u690repro/cases): A a05, a07, a10, a11, a19;
E e03, e05, e08, e09; F f06, f12, f13, f18, f33, f36, f40.

## Residues

- the alias ref's name in a MODULE owner (`h_t` against `work@top.h_t`):
  A a01, a02, a08, a09, a14, a15 (STRICT_NOTEQUAL fullname).
- a vector typedef member, a package member type, an alias in a generate
  scope: A a03, a06, a04, a16 (the law does not fire).
- interface instances whose variable is assigned hierarchically (struct_var
  against struct_net) and enum constant references: A a12, a13, a17, a18.
- the elaborated mode of the port typedef cells with a cast or more
  instances: E e01, e04, e06, e07 (CMP_NOTEQUAL on the base as well).
- the folded constant of a call binds the FUNCTION's return typespec in
  golden: F f01-f03, f05, f07, f16, f19, f22, f23, f25, f30-f32, f34
  (STRICT_NOTEQUAL line or type, or CMP on the typespec kind); module
  level f08, f09 the same on the base.
- a parenthesized initializer's constant span (golden over the
  parentheses): F f10, f11, f26, f27, f35, f37 (f37 on the base too).
- not modelled: untyped parameter f04, `===` f28, literal return f20,
  mixed returns f29, a call inside an operation f24, `int` arithmetic f21,
  `i + 1` f14, `$clog2` f17, f15 (typespec residue).
- targets: the four rows above that stay (other causes and passes).

## Predicted movers (written before the gate)

- surelog InterfaceTypedefAlias, both modes: CMP_NOTEQUAL -> EQUAL.
- uhdm2rtlil iface_actual_child_port_name_outer_genscope, both modes:
  CMP_NOTEQUAL -> EQUAL.
- probe: the new cases of this pass; no row leaves EQUAL.
- possible further movers: rows with a typed generate parameter folded
  from a comparison or a constant function returning one, and module
  aliases of struct typedefs with an enum member.

## Gate (frozen final binary, stages probe surelog uhdm2rtlil)

Exit 0; probe `regressions=0 conversions=1 changes=1 only-fresh=16`,
surelog `regressions=0 conversions=2`, uhdm2rtlil `regressions=0
conversions=2`. Movers against the prediction:

- surelog InterfaceTypedefAlias default and testflags: CMP_NOTEQUAL ->
  CMP_EQUAL (predicted).
- uhdm2rtlil iface_actual_child_port_name_outer_genscope default and
  testflags: CMP_NOTEQUAL -> CMP_EQUAL (predicted).
- probe r11u575repro/cases/A/a12_genblk: STRICT_NOTEQUAL endcol -> EQUAL,
  and r11u167repro/cases/pc/c07: endcol(3) -> endcol(2) (not named in the
  prediction; both a call as a generate parameter's initializer in the
  definition listing, placed at its callee name by § defGenLpConstCall690,
  c07 package-qualified).
- the 16 new cases read EQUAL.

## Content scan (gate against the control sweep of c64dae2b7)

56570 pairs with different bytes: 56500 STRICT_EQUAL, 1 RAW_STRICT_EQUAL,
16 ONLY_SWEEP (the new cases), 6 STRICT_NOTEQUAL and 47 NOT_EQUAL. Of
these, the gate movers (InterfaceTypedefAlias and outer_genscope in both
modes, probe c07 and a12_genblk) aside, every pair was rerun with the base
binary on the row's own command line and compared with the gate's file:
SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (both modes), the
ibex rows and prim_lfsr_perm (both modes) read STRICT_EQUAL (checkout
path only). One open row moved: Tnoc (both modes). Default mode, against
golden: 37 keys moved, 36 toward golden and 1 away; key distance of the
moved keys 88 -> 4; the whole row 1098326 -> 1098242. The 36: a struct
alias's copies of `tnoc_id_x`/`tnoc_id_y` and `tnoc_location_id` with
their ranges, calls and constants, three more `tnoc_packet_type` enum
constants, and `get_port_type` calls parented at their param_assign. The
one away: the alias's copy of the package enum `tnoc_pkg::tnoc_packet_type`
at its declaration line (174:3, parented at a ref_typespec), which is
where golden puts its copy of a package enum in a04; Tnoc's golden holds
its one such copy at 115:80 instead (not decoded).
