# r11u523: downstream (uhdm2rtlil netlist) census and three object families (Surelog v1.88)

Base 182147173 (the v1.88 matrix, passes 494 to 520 and 518). Target: the downstream stage
(uhdm2rtlil's Yosys plugin synthesizes Surelog's and our database). At the base: DIVERGENT 35,
STATUS_DIFF 21, EQUIVALENT 80. The per-test census is [census.md](census.md): for every
DIVERGENT and STATUS_DIFF row the netlist symptom, the first UHDM object the plugin reads
differently, golden against ours, and the cluster. Six switched laws in three families (K1, K2,
K3 of the census); the larger clusters (K4 constant values, K5 hierarchical paths, K6 type
parameter typespecs) belong to passes 518, 521 and 522 or are one object per test.

No independent verifier has run on this pass; no full tests/sweep.sh run (the master gates at
landing). `R11U523_OFF=1` reproduces the pristine bytes: 32 of 32 grid databases dump identical
to the pristine 182147173 binary's.

Direction everywhere: LHS / `-` / golden = Surelog v1.88, RHS / `+` = ours.

## Laws

### § arrElemPackedAggWrap523 (switches R11U523_ARRELEMPKAGG_OFF, R11U523_ARRELEMPKVEC_OFF)

ElaborationStep::makeVar_ (third_party/Surelog/src/DesignCompile/ElaborationStep.cpp:2206-2217):
a signal with packed dimensions whose variable is not a logic_var, bit_var or packed_array_var
(the enum_var / struct_var of a typedef) is wrapped in a packed_array_var carrying the written
packed dims, and an unpacked signal then hands that wrapper to the array_var (:2219 on). So the
array_var's vpiReg of `sp2v_e [7:0] we_o [2]` / `s_t [1:0] a [2]` is a packed_array_var (no name,
no visibility, no typespec; its ranges parented at the array_var; vpiElement the enum_var /
struct_var on the shared typedef typespec), and a vector-typedef element (`w_t [1:0] a [2]`) is
the module body's emitVectorTypedefArrayVar shape (the typedef's per-var clone as typespec, a
logic_var element). Ours was a logic_var on a logic_typespec. Site: src/TypeEmit.cpp,
emitArrayVar (the reg selection), reusing emitPackedStructArrayVar / emitVectorTypedefArrayVar
with the element type (`pkElem523`). Abstains: a typedef that itself holds the dims (ga05), an
element that is not a written packed array, the class-property and type-parameter arms.

### § arrElemPackedEnumIsVar523 (switch R11U523_ARRPKENUMVAR_OFF)

The same element as a PORT (`output p::e_t [1:0] o [2]`) is a variable in golden (array_var with
the wrapper), like the bare enum element unpackedArrayLeafIsNet already sends to array_var; we
wrote an array_net of logic_nets. Site: src/TypeEmit.cpp, unpackedArrayLeafIsNet. Enum leaf only
(the struct leaf keeps the member-composition rule).

### § ifcVarPackedAggWrap523 (switch R11U523_IFCPKAGG_OFF)

An interface variable `flit_t [CH-1:0] flit;` in the interface's elaborated home view is the
packed_array_var of the module body (same makeVar_ arm); the interface road asked makeVar and
wrote a struct_var on a packed_array_typespec. Site: src/ModuleEmit.cpp, the interface instance
variable loop before makeVar. Port views and header ports keep the old road.

### § genVecTypedefPackedVar523 (switch R11U523_GENVECTD_OFF)

A generate-block `be_t [W-1:0] be;` (be_t a vector typedef) is the module body's
packed_array_var (typedef clone typespec, ranges, logic_var element); the generate road knew only
the struct/enum leaf and wrote a logic_var on a flat logic_typespec. Site: src/ModuleEmit.cpp,
the gen-scope variable loop.

### § genCaConstVarIntKind523 (switch R11U523_GENCAVARKIND_OFF)

The gen-scope cont_assign fold of a never-written const-initialised variable substitutes the
initializer only for the variable kinds CompileHelper::getValue substitutes: int_var,
integer_var, real_var, short_int_var, long_int_var
(third_party/Surelog/src/DesignCompile/CompileExpression.cpp:1276-1289), the module-level twin's
gate. A `reg q_reg = 1'b0` read by `assign q = q_reg` is a logic_var/net: golden keeps the
`ref_obj`, ours folded to `BIN:0` and the plugin lost the register. Site: src/ModuleEmit.cpp,
genCaConstVarNotIntKind523, called from the gen-scope "NEVER-WRITTEN const-init" fold.

### § pkgPatParamSubst523 (switch R11U523_PKGPATSUBST_OFF)

CompileExpression.cpp:4677-4697: a keyed assignment-pattern item whose value compiles to a
ref_obj is handed to getValue(name, Reduce::Yes) (the component's own parameter is spared only
when the component takes port parameters); getValue's `pkg::name` arm returns the package's
complex value, attaches the parameter's typespec and flattens the pattern
(CompileExpression.cpp:1067-1114). So `'{default: p::D}` with a packed-struct package parameter
`D = '{a: 2'b10, t: 1'b1, b: 2'b01}` holds an operation 75 at D's initializer span, parented at
the package param_assign, typed by a ref_typespec named `p` on the struct typespec, with the
member literals as operands. Ours kept `ref_obj p::D`, which the plugin filled bitwise with 1s.
Site: src/ExprEmit.cpp, pkgPatParamSubst523, called from the `default:` setter. Abstains: a
non-literal member value, a default/type/index key in D's pattern, a non-struct parameter, an
unscoped name, the module's own parameter (gt03), the keyed member setters (no case measured).

## Grid (cases/, run through scripts/converge.sh plus the plugin on both databases)

NET = the gate-level netlists of golden's and our database byte-compared.

| case | law | pristine 182147173 | this pass | note |
|---|---|---|---|---|
| GA/ga01_pkg_enum_pk_unp | § arrElemPackedAggWrap523 | NOT_EQUAL 90, NET_DIFF | NOT_EQUAL 48, NET_SAME | residue: def-view logic_net typespec (packed_array_typespec) |
| GA/ga02_local_struct_pk_unp | § arrElemPackedAggWrap523 | NOT_EQUAL 108, NET_DIFF | NOT_EQUAL 66, NET_SAME | same residue |
| GA/ga03_enum_unp_nodims | § arrElemPackedAggWrap523 | CMP_EQUAL, STRICT_EQUAL | same | control |
| GA/ga04_vector_typedef_pk_unp | § arrElemPackedAggWrap523 | NOT_EQUAL 150, NET_DIFF | NOT_EQUAL 94, NET_SAME | same residue |
| GA/ga05_typedef_holds_dims | § arrElemPackedAggWrap523 | NOT_EQUAL 180, NET_DIFF | same | abstains (typedef holds the dims) |
| GA/ga06_child_port_pk_unp | § arrElemPackedAggWrap523, § arrElemPackedEnumIsVar523 | NOT_EQUAL 262, NET_DIFF | NOT_EQUAL 129, NET_SAME | |
| GA/ga07_pkg_struct_pk_unp_var | § arrElemPackedAggWrap523 | NOT_EQUAL 170, NET_DIFF | NOT_EQUAL 154, NET_DIFF | residue: a package-qualified struct element is an array_net in golden |
| GC/gc01_genif_reg_init | § genCaConstVarIntKind523 | NOT_EQUAL 10, NET_DIFF | NOT_EQUAL 2, NET_SAME | residue: golden leaves the gen-local reg ref unbound (as gc02) |
| GC/gc02_genif_reg_noinit | § genCaConstVarIntKind523 | NOT_EQUAL 2 | same | the same unbound-ref residue, no fold |
| GC/gc03_module_reg_init, GC/gc04_genfor_reg_init, GC/gc09_genif_logic_var_plain_ref, GC/gc10_genif_wire_plain_ref | § genCaConstVarIntKind523 | CMP_EQUAL, STRICT_EQUAL | same | controls |
| GC/gc05_genblk_wide_init_expr | § genCaConstVarIntKind523 | NOT_EQUAL 2 | same | residue: constant size 8 / -1 |
| GC/gc06_genif_reg_init_unwritten | § genCaConstVarIntKind523 | NOT_EQUAL 14 | CMP_EQUAL, STRICT_EQUAL | |
| GC/gc07_module_var_written_in_gen | § genCaConstVarIntKind523 | NOT_EQUAL 10, NET_DIFF | CMP_EQUAL, STRICT_EQUAL | |
| GC/gc08_genif_reg_init_mixed_expr | § genCaConstVarIntKind523 | NOT_EQUAL 33, NET_DIFF | CMP_EQUAL, STRICT_EQUAL | |
| GC/gc11_genif_int_var_init_unwritten | § genCaConstVarIntKind523 | NOT_EQUAL 8 | same | the int kind keeps the fold (law abstains); residue |
| GG/gg01_genif_vec_typedef_pk, GG/gg02_genfor_vec_typedef_pk | § genVecTypedefPackedVar523 | NOT_EQUAL 97 / 145, NET_DIFF | NOT_EQUAL 21 / 23, NET_SAME | residue: def-view named_begin local statement |
| GG/gg03_genif_struct_pk_control | § genVecTypedefPackedVar523 | NOT_EQUAL 4 | same | control (struct leaf, unchanged) |
| GG/gg04_genif_vec_typedef_pkg | § genVecTypedefPackedVar523 | NOT_EQUAL 70, NET_DIFF | CMP_EQUAL, STRICT `file` | |
| GI/gi01_iface_local_struct_pk, GI/gi02_iface_pkg_enum_pk | § ifcVarPackedAggWrap523 | NOT_EQUAL 71 | CMP_EQUAL, STRICT_EQUAL | |
| GI/gi03_iface_array_struct_pk | § ifcVarPackedAggWrap523 | NOT_EQUAL 161, NET_DIFF | CMP_EQUAL, STRICT_EQUAL | |
| GI/gi04_iface_vector_pk_control | § ifcVarPackedAggWrap523 | CMP_EQUAL, STRICT_EQUAL | same | control |
| GT/gt01_pkg_struct_default_always, GT/gt02_pkg_struct_default_begin | § pkgPatParamSubst523 | NOT_EQUAL 178, NET_DIFF | NOT_EQUAL 139, NET_SAME | residue: def-view net vpiNetType, weakly-referenced tail |
| GT/gt03_module_struct_default | § pkgPatParamSubst523 | NOT_EQUAL 220 | same | abstains (module parameter) |
| GT/gt04_pkg_int_default | § pkgPatParamSubst523 | CMP_EQUAL, STRICT_EQUAL | same | control |
| GT/gt05_pkg_struct_rhs_plain | § pkgPatParamSubst523 | NOT_EQUAL 97 | same | not a keyed pattern (golden flattens `x = p::D` otherwise) |
| GT/gt06_pkg_struct_default_contassign | § pkgPatParamSubst523 | NOT_EQUAL 201, NET_DIFF | NOT_EQUAL 162, NET_DIFF | residue: the cont_assign home |

Cases that read EQUAL (or STRICT) on this pass's binary moved to tests/probe/r11u523repro/cases
with a LAW file; the rest stay here as residues.

## Predicted and observed movers

Predicted (from the census): downstream array2d_row_default_elem_write,
array_default_struct_pattern (K3); genscope_two_procs_same_reg, genscope_memory_byte_enable_write
(K2); enum_array_unpacked_elem_write, unpacked_array_typedef_packed_elem,
iface_array_elem_struct_member_elem_field, genscope_packed_be (K1). Observed (final binary, every row against the master's 182147173 control /tmp/int518):

- downstream, the 136 target tests: DIVERGENT 35 -> 29, STATUS_DIFF 21 -> 18, EQUIVALENT 80 -> 77,
  IDENTICAL 0 -> 12. Movers, all to IDENTICAL: array2d_row_default_elem_write,
  array_default_struct_pattern, enum_array_unpacked_elem_write, genscope_packed_be,
  iface_array_elem_member_elem_write, iface_array_elem_struct_member_elem_field (DIVERGENT);
  genscope_memory_byte_enable_write, genscope_two_procs_same_reg,
  unpacked_array_typedef_packed_elem (STATUS_DIFF); ff_whole_array_reset_varselect_elem_write,
  genscope_memory_pipe_shift_sync, genscope_reg_decl_init (EQUIVALENT). Every predicted mover
  moved; iface_array_elem_member_elem_write and the three EQUIVALENT rows were not predicted by
  name (same objects: an interface packed-struct-array member, gen-scope reg reads). None away.
- uhdm2rtlil database rows, the 136 targets + 60 random CMP_EQUAL rows, both modes:
  regressions 0, conversions 2 (iface_array_elem_struct_member_elem_field d/t CMP_NOTEQUAL ->
  CMP_EQUAL), changes 2 (iface_array_elem_member_elem_write d/t CMP_NOTEQUAL ->
  STRICT_NOTEQUAL endcol(16)).
- downstream, the 60 random CMP_EQUAL rows: 60 IDENTICAL before and after.
- probe, 300 random cases: regressions 0, conversions 0, changes 0.
- sv-tests, 40 random rows: regressions 0, conversions 0, changes 0.
- the 14 cases moved to tests/probe/r11u523repro (scripts/check_probe.py, this binary): EQUAL 13,
  STRICT_NOTEQUAL 1 (GG/gg04_genif_vec_typedef_pkg, differ:file(1)).

## Residues

block_local_packed_struct_array_dyn_write (block-local packed_array_var lacks its vpiRange,
golden's bound is the unreduced `N-1` with a typed constant), genscope_fifo_dyn_write (gen-scope
type-parameter element: golden logic_var with vpiRange and no typespec), and every K4/K5/K6/K7 row
of the census.
