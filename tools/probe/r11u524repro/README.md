# r11u524 — § ordTypeParamBinds524, § tpMemberBindsDefDefault524: type parameters bound by position, struct members typed by a type parameter

Implementer pass. Base 182147173, rebased onto 020eec0c1 (pass 522 landed) and measured there.
LHS / `-` = golden (Surelog v1.88, 51a0770979), RHS / `+` = ours. No independent verifier has run yet.
Target: cluster K6 of pass 523's downstream census (type-parameter and typedef typespecs), in
particular the four strict-only rows dyn_elem_field_ff_override, positional_type_param,
typeparam_nested_member_port_actual, typeparam_struct_sibling_member_offset, where uhdm2rtlil's plugin
reads the object a ref_typespec points at and uhdm-cmp only compares its kind.

## The laws

| law | switch | site | rule |
|---|---|---|---|
| § ordTypeParamBinds524 | R11U524_ORDTP_OFF | src/UhdmExporter.cpp, the override census `ovr110` (read by § tpElemRebindElabPort110, § tpElemRebindDefView107, § tpUseBindsDefDefault160, § tpCastUseBindsDefDefault206, § ifaceTpUseBindsDefDefault281, § instTypeParamSharesDef120) | a POSITIONAL override of a type parameter whose actual is a data type (`inner #(logic [31:0]) i1`) registers the instance's own type parameter, as the named form does |
| § tpMemberBindsDefDefault524 | R11U524_TPMEMBER_OFF | src/TypeEmit.cpp, buildStructTs and the union builder, the member typespec | a struct / union member written as a module or interface type parameter with no dimensions binds the definition's DEFAULT typespec object (the one `typeParamDefaultTs` holds), in every view, without re-parenting it |

`R11U524_OFF` drops the pass. With `R11U524_OFF=1`, or with both switches set, the output is
byte-identical to the pristine 020eec0c1 binary (checked on m01, m11, p01, p05).

## Decode (Surelog v1.88)

- § ordTypeParamBinds524: third_party/Surelog/src/DesignCompile/DesignElaboration.cpp:2346-2366
  (commit 54bd7feb10, #4247). The ordered-override arm now pushes a type `Parameter` on
  `instance->getTypeParams()` when the parameter at that position is a type parameter
  (`moduleParams`, the definition's parameter declarators in source order, :2085-2093) and the actual
  parses as a `data_type`. A bare or scoped type name parses as an expression and takes the value path,
  which binds nothing (p02 `#(byte_t)`, p03 `#(p::w_t)`, p14 `#(T)`: golden still lists the
  definition's `work@inner.T`). The census before this pass read named overrides only (the v1.87
  rule, grid e31 of pass 110). Our predicate: the ordered actual's syntax is a DataTypeSyntax that is
  not a NamedType or a TypeReference, and the declarator at its index names a TypeParameter.
- § tpMemberBindsDefDefault524: CompileType.cpp:2194-2206. compileTypespec of a member's type name
  finds no data type and falls back to the component's parameter list; the type_parameter's
  `Typespec()->Actual_typespec()` is the object its default compiled to. The struct typedef is
  compiled once and read by both views, so an overridden instance's member also points at the
  default (golden typeparam_struct_sibling_member_offset `ar` -> logic_typespec 10:27-10:32 under
  `.meta_t(ar_t)`; dyn_elem_field_ff_override `sbe` -> struct_typespec sbp::sbe_t 8:11-13:4). Ours
  minted a fresh logic_typespec at the member's type token, a logic_typespec even over a struct
  default. uhdm2rtlil maps the default object back to the instance's binding; it reads a fresh object
  at its own width (1 bit).

## Grid (cases P, M, T; pristine 020eec0c1 -> law; converge.sh + uhdm-strictcmp; downstream verdict)

| case | shape | pristine | law | downstream pristine -> law |
|---|---|---|---|---|
| P/p01_vec | `#(logic [31:0])` | STRICT fullname | STRICT_EQUAL | IDENTICAL -> IDENTICAL |
| P/p04_int | `#(int)` | STRICT fullname | STRICT_EQUAL | EQUIVALENT -> IDENTICAL |
| P/p05_valfirst | `#(5, logic [3:0])` | STRICT fullname | STRICT_EQUAL | IDENTICAL |
| P/p06_typefirst | `#(logic [3:0], 6)` | STRICT fullname | STRICT_EQUAL | IDENTICAL |
| P/p07_two | two type parameters | STRICT fullname | STRICT_EQUAL | IDENTICAL |
| P/p10_member | ordered + struct member over T | CMP_FAIL | STRICT_EQUAL (both laws) | IDENTICAL |
| P/p11_two_inst | ordered, named, default instances | STRICT fullname | STRICT_EQUAL | IDENTICAL |
| P/p12_localtp | value-only override (control) | STRICT_EQUAL | STRICT_EQUAL | IDENTICAL |
| P/p13_bit | `#(bit [9:0])` | STRICT fullname | STRICT_EQUAL | IDENTICAL |
| P/p02_typedef, p03_pkgtype | `#(byte_t)`, `#(p::w_t)` (abstains) | STRICT name | unchanged (residue: golden types the ports by the default) | EQUIVALENT, unchanged |
| P/p09_bodyuse | `T r;` body var + `$bits(T)` | STRICT fullname | STRICT fullname later (residue below) | IDENTICAL |
| P/p14_nested | `leaf #(T)` inside the bound instance | STRICT fullname | STRICT line later (residue) | EQUIVALENT, unchanged |
| M/m01_named, m06_twoinst | member `T a`, named override(s) | STRICT line | STRICT_EQUAL | IDENTICAL |
| M/m02_default | default instance | STRICT line | STRICT_EQUAL | IDENTICAL |
| M/m04_portactual | member read as a child port actual | STRICT line | STRICT_EQUAL | DIVERGENT -> IDENTICAL |
| M/m07_pkgstruct | bound to a package struct, nested member read | STRICT line | STRICT_EQUAL | STATUS_DIFF -> IDENTICAL |
| M/m08_anon, m09_union | anonymous struct var, union typedef | STRICT line | STRICT_EQUAL | IDENTICAL |
| M/m11_topstructdef, m13_childstructdef | struct default, top / child | STRICT type | STRICT_EQUAL (dump match) | DIVERGENT -> IDENTICAL |
| M/m12_topvecdef | vector default, top | STRICT line | STRICT_EQUAL | DIVERGENT -> IDENTICAL |
| M/m03_structbound | `$bits(s_t)` over the bound struct | CMP_FAIL | CMP_FAIL (constant fold, other face) | DIVERGENT, unchanged |
| M/m05_dims | member `T [1:0] a` (abstains) | CMP_FAIL | unchanged (pass 510's b12 member path) | DIVERGENT, unchanged |
| M/m10_typedeftp | member over `typedef T alias_t` (abstains) | CMP_FAIL | unchanged | IDENTICAL |
| T/t01-t05 | module typedef chains over a type parameter | STRICT / CMP_FAIL | unchanged (not taken) | unchanged |

EQUAL cases moved to tests/probe/r11u524repro/cases/ (LAW files); residues stay here.

## Movers (law binary 020eec0c1+patch against the master's control /tmp/int522, pristine 020eec0c1)

Predicted by name before measuring: positional_type_param, typeparam_nested_member_port_actual,
typeparam_struct_sibling_member_offset, dyn_elem_field_ff_override (rows and downstream); the probe
cases with a positional data-type override of a module type parameter (r11u281repro TR/r07,
r11v120repro T/t07, v11u160repro TV/w06, v11u487repro VB/VD); no sv-tests row.

- downstream, 131 rows (cluster K6, every uhdm2rtlil test with a type parameter, 60 random CMP_EQUAL
  rows): 8 movers, all to IDENTICAL, 0 breaks. dyn_elem_field_ff_override STATUS_DIFF -> IDENTICAL;
  positional_type_param, typeparam_genscope_struct, typeparam_nested_member_port_actual,
  typeparam_struct_sibling_member_offset DIVERGENT -> IDENTICAL; typeparam_bits_ancestor_member,
  typeparam_default_twin_inst, typeparam_relay_name_capture EQUIVALENT -> IDENTICAL. Totals:
  IDENTICAL 103, EQUIVALENT 12, DIVERGENT 12, STATUS_DIFF 4.
- uhdm2rtlil rows (the same 131 tests, both modes, 262 rows): STRICT_NOTEQUAL -> CMP_EQUAL (strict
  equal) 6 (dyn_elem_field_ff_override, typeparam_nested_member_port_actual,
  typeparam_struct_sibling_member_offset, x2 modes); CMP_NOTEQUAL -> STRICT_NOTEQUAL 2
  (typeparam_relay_name_capture, now `differ:fullname(15)`); 0 regressions.
  positional_type_param stays STRICT_NOTEQUAL one object later (residue below).
- probe, 482 cases (37 of r11u510repro + v11u510repro, 300 random, 145 type-parameter shapes):
  11 conversions to EQUAL (r11u281repro TR/r07_ordered_same_ctl, r11v120repro T/t07, v11u160repro
  TV/w06, v11u487repro VB/vb01 vb09 vb13 vb14 vb15, VD/vd01 vd23, v11u111repro
  brk/f6/y62_vec_dims_local_typedef_in_child), 0 regressions.
- sv-tests, 40 random rows: 0 changes.
- this pass's 19 cases: EQUAL 19 of 19 (scripts/check_probe.py --filter r11u524repro).

## Residues

- positional_type_param (and P/p09): the elaborated `assign w = $bits(T)` is the DEFINITION's
  cont_assign object in golden (shared, `ref_obj work@inner.T`, `work@inner.w`), for the named
  instance i2 too; ours copies it per instance (`work@dut.i1.T`). Strict first difference #206
  fullname. Downstream reads IDENTICAL.
- typaram_typedef_2d, typaram_pav_dims and grid T: a module typedef chain over a type parameter
  (`typedef word_t [1:0] pair_t; typedef pair_t [1:0] entry_t;`): golden names the Elem refs
  `work@<module>.<typedef>` when the module holds a typedef chain (t01, t04, t05) and bare otherwise
  (t02, pass 510's b7); the net typed by the chain has no vpiNetType; ours lists an extra
  Typedef_alias clone. Three layers, not taken.
- The remaining K6 rows (struct_member_typeparam_array, packed_typedef_elem_leaf_width,
  iface_array_port_elem_member_elem_read, the function-local typedef rows, struct_alias_array_pattern,
  lrm_type_operator, lrm_unit_scope, param_2d_unpacked_default_map) are not moved by this pass.
