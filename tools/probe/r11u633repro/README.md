# Pass 633 (r11u633repro): a typedef taken through an interface port shares the interface's typespec

Implementer pass of the v1.95 convergence campaign (slot C, base 516fd4853).
Brief: the eleven Surelog-suite and uhdm2rtlil tests whose first difference
is the NAME golden gives a typespec or a net (census heads 8, 18, 33, 41).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Census of the eleven tests, by cause

Read on the control sweep of the base (both modes; object census = keys
`kind name line parent-kind` that golden has and ours lacks / ours has and
golden lacks).

| test | suite | head | cause of the first difference | object census g-only / ours-only (default) | taken? |
|---|---|---|---|---|---|
| iface_port_typedef_alias_chain | u | 18 | **A**: `typedef t.hdr_t hdr_t;` through an interface port: golden shares (renames, reparents) the interface's struct; ours a module copy and the interface's own | 2 / 21 | taken: converts (see results) |
| InterfaceTypedefAlias | s | 18 | **A**, the same shape; behind it: an enum member type copy (`enum_typespec pt_e` under a ref_typespec), the elaborated interface's parameter `W` (four extra copies of ours), a cast in a generate-block function (ifacePortTdCastLogicTs405's orphan) | 10 / 26 | taken: first difference gone, rest remains |
| iface_array_port_elem_member_elem_read | u | 33 | an interface-array port net order; **A** inside it (`typedef t.flit_t flit_t;` in an interface), then packed_array_var vs struct_var, interface port `t` of an interface, a hier_path element | 33 / 36 | A part taken; not convertible here |
| ansi_grouped_typedef_port_dims | u | 33 | a grouped ANSI typedef port with a packed dimension: golden packed_array_var with struct_var elements, ours struct_net (the net order mismatch is the consequence) | 20 / 27 | not taken (another cause, no name) |
| LocalParamShadowsImport, local_param_shadows_import | s, u | 41 | a parameter typed by a type parameter whose name an imported package also uses: golden's element binds the package struct `p::copro_t`, ours a nameless logic_typespec; behind it hundreds of pattern / member-copy objects | 455 / 105 | not taken (one cause opens, ~550 objects remain) |
| func_nested_case_no_default | u | 8 | a package vector typedef read in a function: golden one copy per reference named `cause_t` (unqualified), ours the shared `p::cause_t` | 117 / 33 | not taken (large) |
| stamped_gen_param | u | 8 | same family (`row_t` vs `q2::row_t`, copies under ref_typespecs) | 216 / 28 | not taken |
| struct_param_indexed_member_read | u | 8 | same family (`grp_fmt_alias_t`), plus folds | 568 / 194 | not taken |
| struct_port_array_elem_member_partsel | u | 8 | same family (`reps_t` vs `p::reps_t`), plus a hier_path decompile and select folds | 69 / 17 | not taken |
| iface_port_elab_array_count | u | 18 | a struct parameter of an interface: golden per-instance copies of `p::hsk_t` (22) | 118 / 15 | not taken |

Cause A (this pass) is the only cause that brings a test to EQUAL alone;
head 8's family (an unqualified per-reference copy of a package vector
typedef) is four tests with 17 to 568 differing objects behind it each.

## The laws

### § ifacePortTdSharesIfaceTs633 (R11U633_IFPORTTD_OFF)

Site: `UhdmExporter::emitTypedefs` (src/TypeEmit.cpp), the early interface
emission in `exportDesign`'s definition loop (src/UhdmExporter.cpp), the cast
clones of ExprEmit (src/ExprEmit.cpp).

Surelog: a module typedef written `typedef t.hdr_t hdr_t;` with `t` an ANSI
interface port is compiled by compileDatastructureTypespec's interface-port
branch (third_party/Surelog/src/DesignCompile/CompileType.cpp:846-890 and the
interface arm :1080-1110): it returns the interface DEFINITION's typespec of
the end of the alias chain, uncopied; the typedef compile names it after the
module's typedef and (for a module) parents it at the module.  So:

- one object: the interface definition lists it (under the new name, golden
  iface_port_typedef_alias_chain `work@types` lists `struct_typespec (hdr_t)`
  7:11 parented at work@child, no `hdr_fields_t`), the module lists it, every
  reference and the elaborated listings bind it;
- location and instance stay the interface's;
- a MODULE takes the parent, an INTERFACE (`interface fi (types t); typedef
  t.flit_t flit_t;`) takes the instance and leaves the parent;
- a cast to the typedef binds the object (no clone), in a process and in a
  subroutine.

Ours: the interface's definition is emitted first when the name-sorted
definition loop has not reached it (a module `child` before an interface
`types`), then the module's typedef takes that object.

### § ifacePortTdNetNoRebind633 (R11U633_IFPORTTDNET_OFF)

Site: `aliasBind67` (src/EmitHelpers.h).  A typedef over an interface-port
name is never rebound by bindTypedefs_ (bindTypeDef_ finds no data type named
`t.nib_t`), so its TypeDef keeps the DummyType and a net declared with it
prints no net type (golden iface_port_typedef_alias_chain `logic_net
(work@child.n)`; the rebound walk stamped 36).

### § refVarNoMemberLeak633 (R11U633_REFVARLEAK_OFF)

Site: the memberActualLeak stamp of an assignment in src/ExprEmit.cpp.  A
function local whose type is taken through an interface port is written as
a ref_var (subLocalRefVarImplicitNet549); Surelog's evaluator, folding the
continuous assignment's call, does not reach a typespec member through a
ref_var, so `h.a = v[2:0]` stamps nothing (golden LK/k01: no member
expression; the struct_var twin LK/k02: both members stamped).  Before this
pass the stamp landed on our module copy of the struct; with the object now
shared it landed on the interface's struct (probe v11u549repro B/b10 read
NOT_EQUAL on the first gate of this pass, the reason for this law).

## Clauses

See `CLAUSES`.

## Grid

Cells: tests/probe/r11u633repro/cases (40, strictly EQUAL on the final
binary in both modes) and tools/probe/r11u633repro/cases (7 residues).
Grids: LK (member leak, 2 cells), IT (the typedef's form and place), PA (the parent golden gives the
shared object: a continuous assignment to a variable of the type unparents
it, contAssignLhsTsUnparented134 does that to ours), CA (casts), NT (net
type).

| cell set | default mode | elaborated mode (`-elabuhdm`) |
|---|---|---|
| base (pristine) strictly EQUAL | 7 of 47 (the controls) | 7 of 47 |
| final strictly EQUAL | 40 of 47 | 40 of 47 |
| cells golden differs from the base in | 40 | 40 |
| of those, the final binary gets right | 33 | 33 |
| cells with an object (kind, name, parent kind) neither golden nor the base has | 1 (PA/p07, see below) | 1 |

PA/p07 (`assign m = hdr_t'(in1);`): golden's cast copy of the struct is
parented at its ref_typespec, ours is unparented by
contAssignLhsTsUnparented134's key (kind, name, location), the same thing
the base does to the module-local twin PA/p11 (strictly EQUAL on both; the
strict comparator reads no parent).  Same count of objects as golden; the key
is new only because the shared object now carries the interface's location.

Parent records (`strictcmp --parent 3`) still differing in cells that were
not equal on the base: CA/c01 (golden clones the typedef for the elaborated
continuous assignment's cast, ours binds the shared object and a later writer
parents it at the cast's ref_typespec), IT/a06 (enum copy parents), IT/a10
(the parameter `W`'s int_typespec), PA/p03, PA/p07.  No cell equal on the base
gained a parent record.

Switch identity: `R11U633_OFF=1` on the final binary reproduces the pristine
binary's database byte for byte on all 47 cells.  The v11u549repro and
r11u549repro cases (interface-port typedef locals) read strictly EQUAL on
the final binary in both modes (42 cells).

Residues (tools/probe/r11u633repro/cases), first differing object:

- IT/a12 `typedef p::s_t hdr_t;` in the interface: golden gives the module an
  unresolved `logic_typespec (hdr_t)` at the module's typedef; ours a struct
  copy (base bytes, the law abstains).
- IT/a13 a packed-dimension alias step: golden gives the module the struct
  `e_t` renamed `arr_t` (dimensions dropped); base bytes.
- IT/a17 an unpacked-dimension end: golden shares the array_typespec; the
  law fired here first and added array copies our listing keeps, so it
  abstains (base bytes).
- IT/a21 a non-ANSI interface port: golden `unsupported_typespec (hdr_t)`;
  base bytes (the boundary of the ANSI clause).
- IT/a25 a typedef in a generate block: golden `unsupported_typespec (t)`;
  base bytes.
- NT/n04 `typedef t.nib_t n1_t; typedef n1_t n2_t;`: golden shares the
  interface object once more under `n2_t`; ours a module copy (moved toward
  golden: dump distance 60 -> 38).
- NT/n05 a `reg` vector typedef through the port: golden's elaborated view
  lists a variable, ours a net (distance 59 -> 32).

## Target rows on the final binary

| test | default | testflags |
|---|---|---|
| iface_port_typedef_alias_chain (u) | STRICT_EQUAL (converts) | STRICT_EQUAL (converts) |
| InterfaceTypedefAlias (s) | not equal; object census 36 -> 22 | 84 -> 70 |
| iface_array_port_elem_member_elem_read (u) | not equal; 69 -> 56 | 69 -> 56 |

What stands between InterfaceTypedefAlias and EQUAL now: an enum member
type golden copies under the member's ref_typespec (`enum_typespec pt_e`),
four copies of the elaborated interface parameter `W` ours lists, and the
cast in the generate-block function (ifacePortTdCastLogicTs405 mints an
unreached `logic_typespec (hdr_t)`).

## Predicted movers (written before the gate)

Sources with `typedef <port>.<name> <name>;` in the corpora (fenced list):
uhdm2rtlil iface_port_typedef_alias_chain (CONVERSION, both modes),
InterfaceTypedefAlias (Surelog, content moves, stays not equal),
iface_array_port_elem_member_elem_read, iface_port_void_method_member_write,
iface_port_typedef_func_local_member, iface_array_elem_member_named_pattern,
func_zero_arg_reads_signal (uhdm2rtlil, content may move, stay not equal),
Tnoc (Surelog; content moves, stays not equal), the sv-tests tnoc rows
(not run by the implementer).  No EQUAL row holds the form; the probe stage
moves only this pass's cases.

## Gate (probe, surelog, uhdm2rtlil; the final binary)

regressions=0 in every stage.  Movers, against the prediction:

- probe: the 40 new cases of this pass (only-fresh); conversions of earlier
  passes' cases that hold the same form: r11u405repro TN/tn01, v11u405repro
  VC/vc02 (the interface-port typedef cast), r11u549repro G/g01 g03 g04 g05
  g07 and v11u549repro B/b02 b04 b05 b07 b08 b09 b10 b12 b14 (interface-port
  typedef locals), all STRICT_NOTEQUAL -> EQUAL.  Not predicted by name (the
  prediction listed suite rows); all hold `typedef t.<name> <name>;`.
- surelog: no status change (InterfaceTypedefAlias, Tnoc stay open, as
  predicted).
- uhdm2rtlil: iface_port_typedef_alias_chain CMP_NOTEQUAL -> CMP_EQUAL (both
  modes; strictly EQUAL by the strict comparator, predicted);
  iface_port_typedef_func_local_member CMP_NOTEQUAL -> CMP_EQUAL and
  func_zero_arg_reads_signal STRICT_NOTEQUAL -> CMP_EQUAL (both modes;
  predicted as movers, not as conversions).

The first gate of this pass (without § refVarNoMemberLeak633) read one
regression, v11u549repro B/b10 STRICT_NOTEQUAL -> NOT_EQUAL: the member
leak landing on the shared interface struct.  The third law closes it; the
second gate is the one recorded here.

## Content scan (against the control sweep of 516fd4853)

117 rows moved: the 40 new cases; the 16 probe conversions and the 6
uhdm2rtlil rows above; InterfaceTypedefAlias, Tnoc,
iface_array_port_elem_member_elem_read, iface_port_void_method_member_write,
iface_array_elem_member_named_pattern (open, predicted).  The other moved
rows (the ibex_* and prim_lfsr_perm uhdm2rtlil rows, and ApbSlave, MiniAmiq,
Scoreboard, SeqDriver, SimpleUVM from the Surelog suite) differ only in
`__FILE__` string sizes and the columns after them: the control was swept
from a checkout path of another length.  With columns and constant values
masked, each of them is identical to the control.
