# r11u510 — § tpDimVecWraps510, § modTdNamedElemWraps510: v1.88 wraps a type parameter written with packed dimensions

Base 8eefa3727 (v1.88 matrix, passes 494 to 505, 507, 508 landed). Census control /tmp/ctl507. LHS / `-`
= golden (Surelog v1.88, 51a0770979), RHS / `+` = ours. Implementer pass; no independent verifier has
run yet. Measured on the law binary against the base binary (pristine 8eefa3727).

## Census (census.md, census510.py, census_rows.json)

911 not-equal rows of /tmp/ctl507 (uhdm2rtlil 614 CMP_NOTEQUAL + 68 STRICT, surelog 215 + 14), fenced
names and pass 506's 18 rows excluded. Top heads: `ref_typespec <null> under constant` 76,
`constant |vpiDecompile` 62, **`ref_typespec <null> under logic_typespec` 42 (21 tests: uhdm2rtlil 40,
Surelog TypeParamBitsBoundType 2)**, `constant |vpiSize` 40, `operation->constant |vpiOpType` 28. The full
ranked table and the likely Surelog commit per head are in census.md. This pass takes head 3: it is the
largest head with one mechanism, and no other pass is working it. A HEAD check at c90079028 with that
pristine read all 42 rows still CMP_NOTEQUAL.

## The rule (Surelog v1.88)

- third_party/Surelog/src/DesignCompile/CompileType.cpp:2108-2133 (commit 04938d916e "Keep the packed
  dimension on a type-parameter-typed member"): when packed `ranges` are written on a named type,
  compileTypespec first looks the name up in the component's own parameter list. For a `type_parameter`
  it takes the parameter's typespec (its default object).
- CompileType.cpp:2135-2183: the existing wrap then applies. For a logic default it builds a fresh
  `logic_typespec` (a `packed_array_typespec` for a bit, struct, enum or union default). Its
  `Elem_typespec` is a ref to the default and its `Ranges` are the written dimensions. It is located
  from the type name to the LAST written dimension.
- v1.87 answered the name with the default object itself, dropped the dimensions, and moved the
  default's end (§ tpDimVecPortTsIsDefault120, § defNetTypeParamPackedVec160).
- A body net's typespec end is moved by writeNets' end-only populate to its first unpacked dimension,
  else to its first packed dimension (grid b8 `T [1:0][2:0] x` 2:3-2:10, b15). A port keeps the whole
  span (b8 1:53-1:65).
- The definition compiles the bounds unreduced: a literal is a constant, anything else the written
  tree (b16 `N-1` is an operation over ref_obj N). The elaborated port's typespec is a separate object
  with folded bounds: INT for an arithmetic bound, at the bound's first token (b16 INT:2 at 2:13-2:14).
- Module typedefs: ElaborationStep.cpp:158-194 (23be5c3ab9) now binds a same-scope typedef chain
  base-first, and :232-245 (6ed19d8064) compiles a module-scope typedef's dimension with Reduce::No. So
  `typedef E [d] name;` in a module (E a vector typedef, or a type parameter with a vector default) is
  the named logic_typespec with Elem -> E's object (ref full name = the bare typedef name) and the ranges.

## The laws

| law | switch | site | what |
|---|---|---|---|
| § tpDimVecWraps510 | R11U510_TPDIMWRAP_OFF | src/ModuleEmit.cpp `tpDimVecWrap510`; the def-net site of § defNetTypeParamPackedDim144 / 160, and the three § tpDimVecPortTsIsDefault120 port sites (child, top, def roads) | wrapper logic_typespec (packed_array_typespec over a bit default), Elem -> default, one range per written dim; the default's own span is no longer moved |
| § modTdNamedElemWraps510 | R11U510_MODTDWRAP_OFF | src/TypeEmit.cpp emitTypedefs, the vector-typedef arm | fills the module typedef's bare logic_typespec with the Elem ref and ranges (same builder) |

`R11U510_OFF` drops the pass. With either switch set the output is byte-identical to the base binary
(checked on b1, b7, b16, a1 and a5). The aggregate defaults (struct, enum: § tpDimPortTsIsDefault41 and
§ defNetTypeParamPackedDim144's struct face) are not touched. v1.88 wraps them too, but their elaborated
net/var kind also moves (grid b2, b4), and that is not decoded here.

## Grid (cases A, B; pristine -> law, uhdm-cmp / strict)

| case | shape | pristine | law |
|---|---|---|---|
| b1 | `addr_t [1:0]` port + net, `logic [W-1:0]` default | CMP_FAIL | STRICT_EQUAL |
| b3 | bit default | CMP_FAIL | STRICT_EQUAL |
| b5 | override `.addr_t(logic [3:0])`, child instance | CMP_FAIL | STRICT_EQUAL |
| b8 | two dims `[1:0][2:0]` | CMP_FAIL | STRICT_EQUAL |
| b9 | scalar `logic` default | CMP_FAIL | STRICT_EQUAL |
| b10 | body var only | CMP_FAIL | STRICT_EQUAL (dump match) |
| b11 | `localparam type U = T; U [1:0] x` | CMP_FAIL | STRICT_EQUAL |
| b16 | `T [N-1:0]` with N overridden | CMP_FAIL | STRICT_EQUAL |
| b7 | `typedef T [1:0] arr_t` | CMP_FAIL | CMP_EQUAL, strict `name` (elab var binds T's default; residue) |
| a3 | package typedef of typedef (control) | PASS | PASS (unchanged) |
| c16 | module typedef element `T [N-1:0]`, T a typedef (control) | PASS | PASS (unchanged) |
| a1 a2 a4 a5 | module `typedef word_p [0:0] data_t` chains | CMP_FAIL (def typedef bare) | CMP_FAIL one layer later: the elab net of `data_t x` binds a Typedef_alias clone of word_p in golden |
| a6 | the same chain over a `bit` vector | CMP_FAIL | unchanged (packed_array_typespec typedef, not modelled) |
| b2 b4 | struct / enum default | CMP_FAIL | unchanged (aggregate, not in scope) |
| b6 | `wire T [1:0] x` | CMP_FAIL | CMP_FAIL later: elab x is a logic_net in golden, packed_array_var in ours |
| b12 | struct member `T [1:0] m` | CMP_FAIL | unchanged (member path not modelled) |
| b13 | generate-block var | CMP_FAIL | unchanged (golden unsupported_typespec in the gen scope) |
| b14 | interface var | CMP_FAIL | CMP_FAIL later: elab packed_array_var vs logic_var |
| b15 | `T [1:0] x [2]` | CMP_FAIL | CMP_FAIL later: elab array_var element |

EQUAL / STRICT cases moved to tests/probe/r11u510repro/cases/ (LAW files). Residue cases stay here.

## Movers (law binary against pristine 8eefa3727)

Predicted: the head-3 rows whose shape is a module port or body net written `T [d]` with a vector
default, the old v1.87 grid cases of passes 120/144/160/170 (and their verifiers), and nothing else.

- uhdm2rtlil (69 tests whose sources declare a type parameter, plus 60 random CMP_EQUAL tests from the
  control, both modes, 258 rows): **12 back** to CMP_EQUAL / strict equal (arb_idx_cast,
  gen_scope_numports, packed_array_reset_loop, packed_typeparam_elem_three_levels,
  param_name_collision_typeparam, typeparam_packed_array_outer_dims, default and testflags). 0 away;
  the 120 random-EQUAL rows are unchanged.
- Surelog suite (17 tests with a type parameter, 34 rows, fenced names excluded): 0 changed;
  TypeParamBitsBoundType stays CMP_NOTEQUAL.
- probe (the 1393 cases with a type parameter plus 300 random others, 1693): **85 back** (78 to EQUAL,
  7 to STRICT_NOTEQUAL; grids of passes 108, 112, 120, 146, 152, 160, 163, 170, 196, 202, 204, 205,
  206, 213, v120, v32, v111, v152, v160, v196, v206, v267, v291, v466). 0 away.
- Not run: the full gate and sv-tests.

## Residues (head-3 rows still not equal on the law binary, first divergence)

- ref_typespec <null> under logic_typespec (same head, a port site the law does not reach):
  foreach_index_signed_shift (port `element_t [Width-1:0]` 15:10, a header localparam in the port
  list), foreach_typeparam_packed_array_elems, hierpath_elem_nested_field_partsel,
  iface_method_call_type_param_inst, packed_2d_row_single_index, packed_array_struct_port_sel,
  typedef_bits_child_port_actual, typeparam_default_twin_inst, packed_typedef_elem_leaf_width (both
  modes each).
- logic_net |vpiNetType ours-only: typaram_pav_dims, typaram_typedef_2d (the module-typedef face, one
  layer later).
- typedef_chain_dims: ref_typespec (word_p) under the elab Typedef_alias clone (grid a1's next layer).
- named_begin |vpiFullName: genscope_fifo_dyn_write.
- typeparam_bits_ancestor_member: logic_typespec vs packed_array_typespec (struct-member face).
- Surelog TypeParamBitsBoundType: unchanged head (struct-member face, grid b12).
