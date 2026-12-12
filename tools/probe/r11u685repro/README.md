# Pass 685 (r11u685repro): interface-local vector typedef clones, header interface ports in generate scopes, module typedef casts in a second specialization

Implementer pass. No independent verifier has run on this pass yet (the
campaign's verifier follows). Base 9ed2348a1 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `<` / golden = Surelog;
RHS / `>` = ours.

## Table by cause

Every target was read in both modes on the base (the control sweep of
9ed2348a1): golden dumped against ours with ids stripped, the reached part
diffed, the strict comparator and `uhdm-cmp` on the pair, and the object
keys (kind, name, line, parent kind) compared. Key distance = keys in one
database and not the other. The two modes have the same causes in every
row.

| Test | Key distance base -> pass (default / testflags) | What differs | Cause | Golden pairs? | Taken |
|---|---|---|---|---|---|
| iface_actual_named_like_child_port (u) | 16/16 -> 12/12, CMP_NOTEQUAL -> **STRICT_EQUAL** | (1) the nested view of the interface-typed header port of an interface instantiated inside a generate block takes the module item's line (golden: the generate scope's line, column 0); (2) the LowConn full name lacks the generate-scope prefix; (3) the HighConn of an actual written with the port's own name (`fif x(t)` where `t` is the port of `fif`) binds the module's instance (golden: the instance's own nested view, full name under the generate scope) | (1)(2)(3) Surelog elaborates an interface's header interface port as a nested view under the generate scope; it resolves an actual of the port's own name inside the generate scope to the view it is minting | yes, N | **yes**, § ifaceHdrViewGenScopeLine685, § ifaceHdrLowConnGenScope685, § ifaceHdrSameNameGenBindsView685 |
| iface_port_flat_wrapper (u) | 48/48 -> 16/16, CMP_NOTEQUAL -> **STRICT_EQUAL** | a variable of an interface-local vector typedef (`typedef logic [W-1:0] a_t; a_t a;`) binds, in each elaborated view, a per-view folded clone (no vpiInstance, bare constant bound, no alias) in golden; ours shared the definition's typedef (vpiInstance = the definition): uhdm-cmp `LHS: <null>` | Surelog clones a vector typedef per elaborated interface for a variable | yes, T | **yes**, § ifaceLocalVecTdVarClone685 |
| iface_actual_child_port_name_outer_genscope (u) | 51/51 -> 38/38, CMP_NOTEQUAL stays | (1)-(3) as iface_actual_named_like_child_port; in addition a second instance in the same generate scope binds the FIRST instance's nested view (`src_if.types` for `receiver_if`) — taken; (4) `localparam bit L = is_local(i)` folded by golden to `1'b0` BIN with the func_call parented at the param_assign, ours UINT 0 (a constant-function value fold: not this pass's ground); (5) port-view parameters W, LOCAL: ours parents them at the view, golden's Lhs is the definition's | (4) a constant function folded into a bit localparam; (5) pass 678's abstention (invisible to both comparators) | (4) no; (5) not taken | partly, residues (4)(5) |
| InterfaceTypedefAlias (s) | 22/22 -> 21/21, CMP_NOTEQUAL stays | (1) the SECOND `mid`'s cast `hdr_t'(d)` (`typedef types.hdr_t hdr_t;` in module `des`) bound a `logic_typespec (hdr_t)` at the typedef's type token where golden binds the definition's struct typedef; (2) golden's des listing clones the enum member type (`enum_typespec pt_e` parented at a ref_typespec, no instance) of a struct reached through an interface alias-of-alias; ours points at the interface's enum | (1) a second slang specialization of des misses typedefTs; (2) not decoded | (1) yes, C; (2) no (residue case C c10, already CMP_NOTEQUAL on the base with one instance) | (1) **yes**, § modTdCastSiteTs685; (2) no |
| iface_array_port_elem_member_elem_read (u) | 26/26 stays | the header interface port `t` of each array-element view (golden lists its nested `interface_inst work@types (work@top.dut.t)` and its port), the array-element port views' parameters, hier_path / bit_select and net order | interface ARRAY element views: header ports not written per element | no (long tail, several causes) | no |
| iface_array_member_logic_elem (u) | 58/58 stays | the package typedef element `logic_typespec (iamlp::T)` endline per use (golden 10:42 ... 13:10, ours 9:35), the definition module_inst vs the elaborated one as a parent, hier_path vs bit_select | package typedef element spans per use; not decoded | no | no |
| GenForIfaceLocalparamNestedGen (s) | 76/74 stays | a `tagged_pattern` in a struct localparam and the localparam BYT's operations | struct / pattern parameter values: passes 680-684's ground | no | no (not mine) |
| iface_port_elab_array_count (u) | 136/136 stays | the struct typedef `req_t` listings and their ranges per view | struct parameters / typedef ranges, passes 680-684's ground | no | no (not mine) |
| iface_member_packed_elem_select (u) | 199/199 stays (strict only) | a ref_typespec full name: golden `work@dut.iccm.iccm_mem_export`, ours empty, under the operation 16:28 | not decoded | no | no (read last, as the brief asks) |

Measures (must not move away): ibex_pmp 1242/1242 -> 1242/1242 (bytes
moved only in the checkout path); Earlgrey_0_1: see "Measures" below.

Causes shared between tests: the header-port nested view in a generate
scope (iface_actual_named_like_child_port, iface_actual_child_port_name_outer_genscope);
the port-view parameter parents (every converted row's remaining keys: the
12 of iface_actual_named_like_child_port and the 16 of
iface_port_flat_wrapper are exactly these, invisible to both comparators).

## Laws

### § ifaceLocalVecTdVarClone685 (R11U685_IFTDCLONE_OFF)

Site: `src/ModuleEmit.cpp`, the variable path of `emitInterfaceInstance`
(after the `$unit`/package typedef clone arm), with the syntax predicate
`ifaceTdKwVec685`. Rule: a VARIABLE of an elaborated interface whose type is
a typedef declared IN that interface over a `logic` or `bit` keyword with
packed dimensions (and no unpacked dimension) binds a per-view clone of the
typedef made from its syntax with computed bounds folded (bare constant,
constType 7, no vpiInstance, no parent) and the typedef's name. A net of the
typedef, a struct / enum / predefined-integer / scalar typedef, an alias of
an alias, an unpacked typedef, a `reg` typedef and a `var` declaration stay
outside (golden shares the typedef in the first four; the last four are base
residues, see CLAUSES). Grid T (28 cells; the instance axis: one instance,
two with different and with equal parameters t06 / t24, an array t07, a
generate-for t08, a generate-if t19; the view axis: t02, t12, t16).

### § ifaceHdrViewGenScopeLine685 (R11U685_HDRVIEWGENLINE_OFF)

Site: `src/ModuleEmit.cpp`, `emitInterfaceInstance`, the location block of
the nested header-port view (`nestedIfaceView`). Rule: when the interface
instance stands in a generate scope, the nested view of its interface-typed
header port takes the generate scope's line and column 0 (golden N n02: the
`for` line; n03: the `if` line), as it takes the module's line at module
level (n05).

### § ifaceHdrLowConnGenScope685 (R11U685_HDRLOWGEN_OFF)

Same site, the LowConn of the header port: its full name is
`<generate scope path>.<port name>` (the HighConn's prefix) when the
instance stands in a generate scope (n04 against n05).

### § ifaceHdrPassthroughHc685 (R11U685_HDRPASSHC_OFF)

Same site, the HighConn: an actual that names an interface PORT of the
enclosing module (`module rt (tys types); fif x(types);`), found by name
from the instance's scope up through generate blocks, binds that port's
view in the instance (`ifacePortViewMap`), named by the port and full-named
under the instance's generate prefix (n01 against n19: the same actual as a
local interface instance keeps the base binding).

### § ifaceHdrSameNameGenBindsView685 (R11U685_HDRSAMENAME_OFF)

Same site, the HighConn, independent of the passthrough switch: inside a
generate scope, an actual written with the header port's OWN name binds the
nested view of the FIRST interface instance of that scope minted for that
port name (state `hdrSameNameView685` in `src/law/LawState.h`, keyed by
`<generate scope path>.<port name>`), full name
`<generate scope path>.<port name>` (n14 against n04: the other name;
n14 against n11: module level; n16 against n14: the second instance binds
the first's view; n18: three iterations).

### § modTdCastSiteTs685 (R11U685_MODTDCASTSITE_OFF)

Site: `src/ExprEmit.cpp`, the cast-target chain, before the tnoc
logic_typespec arm (pass 405's ifacePortTdCastLogicTs405). Rule: a cast to a
MODULE's own typedef (declared in the module, over a local type or written
through an interface port) binds the typedef object the definition listed
(`typedefTsSite62`) in every elaborated instance, when a second slang
specialization of the module missed `typedefTs` (golden C c02, c03, c09,
c11, c13: the second instance's cast reads `struct_typespec (hdr_t)` like
the first's; ours had a `logic_typespec` placeholder for the port form and
a size-cast `integer_typespec` for the local form; c01, c12, c15 one
instance, unchanged).

## Grid coverage

Grids C (module typedef casts, 15 cells), N (interface header ports, 19
cells), T (interface typedefs, 28 cells), A (port-view parameter parents, 4
cells, equal on the base, evidence of the untaken cause). 66 cells, both
modes, judged by all objects (`lcobjects.sh`):

- default mode: 46 cells where golden differs from the base; 35 the pass
  gets right; 11 residues (C c04, c05, c07, c08, c10, c14; T t10, t13,
  t18, t20, t23); 0 cells broken.
- `--elabuhdm`: 48 cells where golden differs from the base; 32 the pass
  gets right; 16 residues (the 11 above plus C c01, c02, c03, c06, c09: the
  module-cast cells read CMP_NOTEQUAL on the base in this mode at other
  objects, c01 and c06 with one instance); 0 cells broken.
- No cell has a new unreached object (`unr_new=0` everywhere) and no T or N
  cell has an object key neither golden nor the base has (`idnew=0`).
- The six two-instance module-cast cells (C c02, c03, c08, c09, c11, c13)
  read `idnew=1` at `struct_typespec 'hdr_t' ^-`: golden writes three such
  struct objects, one parentless and two parented at a ref_typespec; ours
  writes three, all parentless (the base wrote two plus the placeholder).
  The parent of the definition's typedef object is the base's form already
  in the one-instance cells c01 and c12 (equal on the base, same parent
  record under `--parent 3`); the object count is golden's. In
  `--elabuhdm` these cells read `go_n = go_p + 1` (five keys of one chain:
  `cont_assign 7:10 ^module_inst u1`, its operation, two ref_obj and a
  ref_typespec): the base held a second copy of the second instance's
  cast assignment only through the parent chain of its wrong placeholder
  typespec; the first instance has no such copy in the base or the pass,
  and golden writes one per instance. Nothing the pass writes is outside
  golden.

## Residues

| Case | First differing object | Cause |
|---|---|---|
| T t10_alias_chain | the clone keeps the alias chain | alias of an alias: not decoded |
| T t13_unpacked_td | unpacked typedef clone shape | not decoded |
| T t18_var_init | variable endcol (golden 3:8, ours 3:13) with an initializer | the variable span with an initializer: pass-independent, STRICT only after the law |
| T t20_logic_kw_var | `var a_t a`: golden's clone keeps the operation, an alias and the variable as its parent | a `var` declaration: other clone form |
| T t23_reg_td | golden writes a `logic_net` bound to the shared typedef for `reg` typedefs | reg typedef variable as net |
| C c04, c05 | interface typedef casts (golden equal to ours at the cast); other objects | the tnoc face, not this pass |
| C c07, c08 | strict fullname of the alias-of-alias member | base residue (one instance c07) |
| C c10 | enum member clone under an alias-of-alias struct (as InterfaceTypedefAlias (2)) | not decoded |
| C c14 | the second instance's per-use clone of a parameter-dependent vector typedef | base residue; the cast itself now binds golden's object |

## Measures

Earlgrey_0_1 and ibex_pmp, both modes, pristine against the pass binary:
see the measured lines below.

- Earlgrey_0_1 default: 32984 keys on the base and with the pass; the
  pass's database is byte-identical to the base binary's (same worktree).
- Earlgrey_0_1 testflags: 40998 keys on the base and with the pass; byte-identical too.
- ibex_pmp: 1242 / 1242 keys in both modes, unchanged (the content scan
  reads it STRICT_EQUAL to the base after the checkout path).

## Predicted movers of the gate

- uhdm2rtlil, both modes: iface_actual_named_like_child_port and
  iface_port_flat_wrapper -> EQUAL (CONVERSION, 4 rows).
- surelog: none (InterfaceTypedefAlias moves toward golden, stays open).
- probe: the new cases under tests/probe/r11u685repro (new rows, all EQUAL);
  no existing case moves.
- Not run: downstream (the master's landing gate), svtests (the verifier's).
  Predicted there: no mover.

## Gate (measured)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: `regressions=0 conversions=1 changes=1 only-fresh=51`: the 51 new
  cases of this pass (EQUAL); CONVERSION v11u309repro/cases/VG/vg05_gen_iface_child
  (STRICT_NOTEQUAL line -> EQUAL: the view line of § ifaceHdrViewGenScopeLine685);
  CHANGE r11u313repro/cases/GQ/q13_iface_port_iface_gen (line(3) ->
  fullname(1): the view line and LowConn now golden's; the fullname of the
  `clk` HighConn inside the nested view, `work@top.g.i.clk` golden against
  `work@top.g.h.i.clk`, was there on the base already). Neither was predicted;
  both move toward golden (key distance 24 -> 10, 35 -> 23).
- surelog: `regressions=0 conversions=0 changes=0`, as predicted.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`: the four predicted rows.

Content scan against the control of 9ed2348a1: 108 pairs moved in content:
51 new probe cases, the 2 probe movers, the 4 converted rows, the targets
InterfaceTypedefAlias and iface_actual_child_port_name_outer_genscope
(both modes, toward golden, see the table), Tnoc (both modes) and 45 path
rows. The 45 (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave, the
ibex rows, prim_lfsr_perm) read STRICT_EQUAL under `--canon-fullname 2`
between the base binary run on their own command lines in this worktree
and the gate's databases: not touched. Tnoc (RAW, `actual`): the first
moved object is the HighConn of `receiver_if`'s header port `types` in
`u_router.g_input_block[i]`: ours now binds
`interface_inst work@tnoc_types (...g_input_block[0].receiver_if.types)` at
tnoc_router.sv:53:0 with full name `...g_input_block[0].types`, which is
golden's object, name and line (the base bound the top's `types` at
tnoc.sv:27); the shape is the cell N n13 (a port passed through under its
own name into a generate scope). The raw walk stops at the first moved
object.
