# v11u510 — verification of pass 510 (§ tpDimVecWraps510, § modTdNamedElemWraps510)

Verifier pass for tools/probe/r11u510repro/README.md. Verified first at 74db0c453 (passes 494 to 513),
and finally at 0543368e9 (+ passes 514, 515) with the implementer's patch rebased onto it. LHS / golden = Surelog v1.88 (51a0770979).
Pristine = the base binary; "orig" = the implementer's patch as delivered; "verified" = orig plus the two
fixes below.

## Verdict: ACCEPT-WITH-FIX

Three shapes the law should reach were still wrong on the implementer's binary, and the master's
landing gate at 236e5b3c5 (base + pass 514) found one downstream break (below). All four are fixed here
under switches of their own:

| fix | law | switch | site | what |
|---|---|---|---|---|
| typedef bound fold | § modTdNamedElemWraps510 | R11V510_MODTDFOLD_OFF | src/TypeEmit.cpp emitTypedefs | a module `typedef T [N-1:0] arr_t;` over a TYPE PARAMETER: golden reduces the non-literal bound (INT:1 at the bound's first token, from the definition's default N). The law wrote the unreduced operation. The fold abstains in a body whose value parameter is overridden: golden keeps the DEFAULT's value there (v22 under `#(.N(3))` keeps INT:1), and the body only has the override's value. |
| foreach loop variable | § tpDimVecWraps510 | R11V510_FELOOPVAR_OFF | src/StmtEmit.cpp foreach loop variables | `foreach (d[i])` over `T [W-1:0] d` (T a type parameter with a logic default): the loop variable's typespec is the array's typespec, and v1.88 compiles that as the wrapper (Elem -> default, ranges unreduced). Ours kept a bare logic_typespec at the written type. The bare object is now filled in place by the same builder (`into`). |
| aggregate override | § tpDimVecWraps510 | R11V510_AGGOVR_OFF | src/ModuleEmit.cpp, the § tpDimPortTsIsDefault41 port sites (child road, def road) | `sub #(.T(my_t))` over `parameter type T = logic` with a port `T [1:0] arr_i`: the instance's leaf is a struct, so § tpDimPortTsIsDefault41 binds the default with no wrapper. Golden compiles the port against the vector default and gives the wrapper (5:12-5:19, Elem -> `logic`). The builder now runs there too; it returns null for an aggregate default, so b2, b4, v05 and v06 are untouched. |
| aggregate written default | § tpDimVecWraps510 | R11V510_AGGDFLT_OFF | src/ModuleEmit.cpp `tpDimVecWrap510` | the landing gate's break: downstream uhdm2rtlil relayed_typeparam_dependent_default went EQUIVALENT -> DIVERGENT (the uhdm2rtlil row is CMP_NOTEQUAL before and after). `parameter type rule_t = struct packed { idx_t idx; addr_t start_addr; }` reaches the builder through the aggregate-override road, with OUR default object a logic_typespec (the stand-in for a struct whose members name type parameters). The builder minted a logic_typespec wrapper (Elem -> that default, range INT:1..0) at `rule_t [NoRules-1:0] map_i` 67:10-67:30, and the plugin sized map_i as a 4-bit logic vector (pristine 2, Surelog 72): the netlists diverged. Golden writes a packed_array_typespec there, Elem -> the default's struct_typespec. When the type parameter's WRITTEN default is a struct, union or enum, the builder now mints the packed_array_typespec kind, and the `into` arms abstain. |

`R11V510_OFF` drops all four fixes, and the output is then byte-identical to the implementer's binary.

## Final measurement at 0543368e9 (verified binary against the master's control /tmp/int515)

| stage | rows | back | away | note |
|---|---|---|---|---|
| probe (full stage) | 33885 control + 37 new | 90 (83 EQUAL, 7 STRICT_NOTEQUAL) | 0 | every pass-510 case (11 r11u510, 26 v11u510) reads EQUAL (27) or its claimed STRICT_NOTEQUAL (10: a3, b7, v08, v20, v31, v37, v40, v42, v48, v49) |
| uhdm2rtlil, both modes | 3066 | 16 -> CMP_EQUAL strict equal | 0 | arb_idx_cast, gen_scope_numports, packed_array_reset_loop, packed_typeparam_elem_three_levels, param_name_collision_typeparam, typeparam_packed_array_outer_dims (the claimed 12), packed_array_struct_port_sel, hierpath_elem_nested_field_partsel (aggregate-override fix); default + testflags |
| downstream (uhdm2rtlil plugin), full stage | 1533 | 4 EQUIVALENT -> IDENTICAL | 0 | gen_scope_numports, hierpath_elem_nested_field_partsel, packed_array_struct_port_sel, param_name_collision_typeparam; relayed_typeparam_dependent_default stays EQUIVALENT |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 | 0 | |
| sv-tests | 2346 | 0 | 0 | |

The landing gate's break at 236e5b3c5 (relayed_typeparam_dependent_default EQUIVALENT -> DIVERGENT) is
the R11V510_AGGDFLT_OFF cell: with that switch alone set, the 70 downstream tests that declare a type
parameter read exactly the gate's verdicts (relayed DIVERGENT); with R11U510_OFF they read exactly the
HEAD control's. relayed_typeparam_dependent_default distance to golden (dump diff lines): pristine 463,
the gated binary 435, verified 419; its uhdm-cmp first divergence (the pristine struct default object)
is unchanged.

Earlier measurement at 74db0c453, implementer's binary alone: probe 85 back / 0 away, uhdm2rtlil 12 back / 0
away, Surelog 0 changed (the claim reproduced).

## Switch-off identity (same work-directory path, old output deleted first)

| set | R11U510_OFF = pristine | R11V510_OFF = orig |
|---|---|---|
| grid: 23 implementer cases (A, B) + 52 attack cases (v01-v52), at 0543368e9 | 75 / 75 | 75 / 75 (at 74db0c453) |
| 20 random probe cases, at 74db0c453 | 20 / 20 | 20 / 20 |
| the whole uhdm2rtlil corpus, both modes, at 0543368e9 (2922 databases) | 2921 / 2922 | - |
| downstream, the 70 tests with a type parameter, at 236e5b3c5 | 70 / 70 verdicts | - |

The one database that differs is lrm_nested_module (default mode). It has no type parameter, typedef or
foreach. uhdm-cmp reads the two databases equal, uhdm-strictcmp reads them STRICT_EQUAL (338 objects),
and their dumps are identical. Only the order of three strings in the serialized string table differs
(`work@dut`, `work@dut::adder`, `.s.s`). That order depends on the binary AND on the work path: in one
directory the pristine, OFF and law-on outputs are byte-identical; in two others they differ. Heap
tunables, an LD_PRELOAD allocation and a 64 KiB static pad in uhdm_main.cpp do not move it, and the
74db0c453 pristine writes the OFF bytes. It is a string-table ordering instability of the nested-module
path, not a law effect.

Each switch alone attributes cleanly: R11U510_TPDIMWRAP_OFF leaves exactly the module-typedef cells
(a1 a2 a4 a5 v21-v23 v25 v26 v37 v39-v43) and R11U510_MODTDWRAP_OFF exactly the wrapper cells. b7 needs both.
R11V510_MODTDFOLD_OFF moves only v40, v42. R11V510_FELOOPVAR_OFF moves only v48, v49. R11V510_AGGOVR_OFF
moves only v51, v52. R11V510_AGGDFLT_OFF moves no grid cell (only the corpus shape above).

## Attack grid (cases v01-v52; pristine -> verified; uhdm-cmp / strict)

EQ = CMP_EQUAL. SE = strict equal. SN = STRICT_NOTEQUAL. FAIL = uhdm-cmp not equal. "closer" = the
dump distance to golden falls (diff lines, path lines excluded). Every changed wrong/wrong cell is closer;
none is further.

| case | shape | pristine | verified |
|---|---|---|---|
| v01 | child `.T(bit [3:0])` over a logic default | FAIL | EQ/SE |
| v02 | `logic signed [3:0]` default | FAIL | EQ/SE |
| v03 | `bit signed [7:0]` default | FAIL | EQ/SE |
| v04 | default a $unit typedef `nib_t` | FAIL | FAIL closer (golden Elem ref under the typedef's own logic_typespec) |
| v05 v06 | packed struct / enum default (aggregate, out of scope) | FAIL | FAIL unchanged |
| v07 | `int` default, `T [1:0]` | FAIL | FAIL unchanged (int default, the law abstains) |
| v08 | `real` default, unpacked dims only | EQ/SN | EQ/SN unchanged (abstain boundary) |
| v09 | non-ANSI ports `input T [1:0] d;` | FAIL | EQ/SE |
| v10 | `inout wire T [1:0]` | FAIL | FAIL closer (logic_net head) |
| v11 | `output var T [1:0]` + always_ff | FAIL | EQ/SE |
| v12 | function formal, return and local `T [1:0]` | FAIL | FAIL unchanged (subroutine sites not reached) |
| v13 | `localparam T [1:0] LP` | FAIL | FAIL unchanged (parameter site not reached) |
| v14 | nested `parameter type U = T [1:0]`, `U [2:0]` | FAIL | FAIL unchanged |
| v15 | interface port `input T [1:0] d` | FAIL | FAIL closer (elab packed_array_var head, as b14) |
| v16 | package `parameter type T`, `typedef T [1:0] arr_t` | FAIL | FAIL unchanged |
| v17 | two instances, two overrides | FAIL | EQ/SE |
| v18 | three dims `T [1:0][2:0][1:0]` | FAIL | EQ/SE |
| v19 | ascending `logic [0:3]` default, `T [0:1]` | FAIL | EQ/SE |
| v20 | `T [N*2-1:0]`, W overridden | FAIL | EQ/SN |
| v21 v26 | module typedef chain three deep / two dims | FAIL | FAIL closer (Typedef_alias clone layer, a1's residue) |
| v22 | module `typedef T [N-1:0]` under `#(.N(3))` | FAIL | FAIL closer (bound fold under an override; residue) |
| v23 | interface `typedef T [1:0] arr_t` | FAIL | FAIL closer (elab logic_net head) |
| v24 | module `typedef p::nib_t [1:0]` (package element) | FAIL | FAIL unchanged (the law abstains: the element is not same-scope) |
| v25 | module `typedef nib_t [1:0]`, nib_t in $unit | FAIL | FAIL closer (Typedef_alias layer) |
| v27 | generate-block typedef chain | FAIL | FAIL unchanged |
| v28 | always_comb block local `T [1:0] v` | FAIL | FAIL unchanged (block-local site not reached) |
| v29 | body `parameter type T` (no header) | FAIL | EQ/SE |
| v30 | body `localparam type T` | FAIL | EQ/SE |
| v31 | `T [$clog2(W)-1:0]` | FAIL | EQ/SN |
| v32 | class `#(type T)` member `T [1:0] x` | FAIL | FAIL unchanged (class site not reached) |
| v33 | override with a package typedef `.T(p::tri_t)` | FAIL | EQ/SE |
| v34 | `wire T [3:0]` over a scalar `logic` default | FAIL | FAIL closer (logic_net head, as b6) |
| v35 | two instances, no override | FAIL | EQ/SE |
| v36 | `T q1` beside `T [1:0] d` (selects) | FAIL | EQ/SE |
| v37 | `typedef T [1:0] arr_t; typedef arr_t [1:0] arr2_t;` | FAIL | EQ/SN |
| v38 | always_ff register `T [1:0] r` | FAIL | EQ/SE |
| v39 v41 | module `typedef a_t [N-1:0]` (vector typedef element, symbolic bound) | FAIL | FAIL closer (the law abstains: the typedef already carries its ranges; golden's Typedef_alias layer) |
| v40 v42 | module `typedef T [N-1:0]` over a type parameter, no override | FAIL | **EQ/SN with the fold fix** (orig: FAIL) |
| v43 | module `typedef T [N:1]` (bare parameter bound) | FAIL | FAIL closer (golden's folded UINT:2 carries a vpiTypespec ref to N's int_typespec) |
| v44 | header localparam in the port list + `element_t [Width-1:0]` | FAIL | FAIL closer (head moves to the `logic [Log2Width:0]` port's constant typespec, not this law) |
| v45 v46 v47 | `element_t [Width-1:0]` ports, signed / int Width, either order | FAIL | EQ/SE (v45 strict SN) |
| v48 v49 | `foreach` over `T [W-1:0]` port / body var | FAIL | **EQ/SN with the foreach fix** (orig: FAIL) |
| v50 | `foreach` over a `bit` default | FAIL | FAIL closer (golden leaves the loop variable an unresolved ref_var) |
| v51 | `#(.T(my_t))` struct override of a `logic` default, port `T [1:0]` | FAIL | **EQ/SE with the aggregate-override fix** (orig: FAIL) |
| v52 | the same with a body net `T [1:0] x` | FAIL | FAIL closer (later module_inst head: the elab net under the struct override) |

Implementer's grid (A, B) on the verified binary: identical to the implementer's README (b1 b3 b5 b8 b9
b10 b11 b16 EQ, b7 EQ/SN; the aggregate and residue cells unchanged or closer).

## Residues (ranked by corpus rows)

1. The port-site head `ref_typespec <null> under logic_typespec`, 18 uhdm2rtlil rows (9 tests x 2 modes)
   on the implementer's binary. On the verified binary 4 rows convert (packed_array_struct_port_sel,
   hierpath_elem_nested_field_partsel). 4 rows leave the head for unrelated heads
   (foreach_index_signed_shift: the `logic [Log2Width:0]` port's constant typespec, v44;
   foreach_typeparam_packed_array_elems: a module_inst head). 10 rows keep it:
   iface_method_call_type_param_inst, packed_2d_row_single_index, packed_typedef_elem_leaf_width,
   typedef_bits_child_port_actual, typeparam_default_twin_inst (type parameters relayed through a parent
   instance's own type parameter, or an `$bits`-dependent port).
2. Module typedef chains over a vector typedef (a1 a2 a4 a5, v21 v25 v26 v39 v41; uhdm2rtlil
   typedef_chain_dims, typaram_pav_dims, typaram_typedef_2d): golden's elab net binds a Typedef_alias clone
   of the element typedef.
3. Elab net / var kind under the wrapper (b6 v34 `wire T [d]`, b14 v15 v23 interface): golden logic_net /
   logic_var where ours is packed_array_var.
4. Sites the law does not reach: struct member (b12, TypeParamBitsBoundType), function formal/return/local
   (v12), block local (v28), localparam (v13), class member (v32), generate typedef (v27), nested type
   parameter (v14), package (v16).
5. Bound fold under an override (v22) and the bare-parameter bound's typespec ref (v43).
6. Aggregate defaults (b2 b4 v05 v06), int / bit-foreach defaults (v07, v50): left on purpose.
7. A struct override with a body net (v52): the elab net under the override.

Cases: judge-equal attack cases are in tests/probe/v11u510repro/cases (LAW files), and the residue cases stay
in tools/probe/v11u510repro/cases.
