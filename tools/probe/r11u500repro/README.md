# r11u500 — § bitsTypeParamElabFolds500, § bitsTypeParamSigDefKeeps500, § bitsKeptArgBindsNet500, § defParamKeptSysCallArgBare500: `$bits` of a type parameter folds in the instance, `$bits` of a signal over one keeps in the definition

Base cc7a03478 (v1.88 matrix, passes 494 to 499 landed). Target: the family pass 499's README
named its largest open one, the elaborated fold of `$bits(<type parameter>)`
(`DEPTH = (1 << $bits(id_t))` golden `UINT:4`, ours the operation). No independent verifier has
run on this pass yet.

## Census (control sweep /tmp/int498, first uhdm-cmp difference, fenced tests excluded)

All NOT_EQUAL probe cases and every CMP_NOTEQUAL surelog / uhdm2rtlil row: 2743 rows censused.
Rows whose first divergence carries a `$bits` call on ours and none on golden: 65 probe,
6 uhdm2rtlil (bits_of_type_param, eval_module_stale_wire, type_param_override_elem_sel, both
modes). The opposite polarity (golden keeps a `$bits` call ours folds): surelog
TypeParamPortBits, uhdm2rtlil typeparam_port_bits_localparam (the signal form, below) and
bits_cfg_struct (a struct over a struct parameter's members, not this family).

## The Surelog rule

Surelog 50948bba62 and 84bc612985 (v1.88) give `CompileHelper::getTypespec` the lambda
`boundTypeParamTypespec` (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:5533-5583):
under an elaborated ModuleInstance a bare type-parameter name resolves to the instance's
binding (`getTypeParams()`, the overrides only, DesignElaboration.cpp:2323 and :2363), and
otherwise (:5858-5884) to the parameter's written DEFAULT type node compiled against the
instance. `compileBits` then folds. A signal declared over a type parameter is sized through the
same binding (:5767). In the DEFINITION compile there is no instance: `compileBits` marks a
signal argument whose type name is one of the component's `type_parameter`s
`unbound_type_param_arg` and keeps the call (:6043-6089, 8e35500ede); a member chain
(`$bits(r.a)`) finds no member through the definition's default type (`decodeHierPath`,
:5635-5663) and keeps the call too.

## Law 1 — § bitsTypeParamElabFolds500 (switch R11U500_ELABFOLD_OFF)

src/ParamEmit.cpp:17943. v1.88 reverses the ELABORATED half of § bitsTypeParamArgNeverFolds53 /
§ bitsOfTypeParamInExpr57 for a module or interface instance: the elaborated param_assign Rhs
reading `$bits(<type parameter>)`, whole or buried, overridden or default, is the folded
constant (the parameter emitter's own fold, `UINT:<n>` sized by the holder, size 64 untyped).
Abstains: an elaborated package (no instance), a function scope, and an initializer whose
reachable `$bits(T)` names a type parameter that is NOT overridden and whose written default
names another type parameter (`tpDefaultNamesTypeParam500`, src/EmitHelpers.h:523): golden
keeps the call for `rid_t = id_t` (tb22, tb23 u1/u2) and folds `rt_t = id_t [1:0]` to a width
of 32 that only Surelog computes (tb24, residue). A package-qualified default of the same name
(`req_t = pk::req_t`, tb25, uhdm2rtlil bits_of_type_param) is not a type-parameter reference.

## Law 2 — § bitsTypeParamSigDefKeeps500 (switch R11U500_SIGDEFKEEP_OFF)

src/ExprEmit.cpp:12661, in `srlgBitsFoldArg`. In the DEFINITION view (`!elabView`), `$bits` of
a port or signal whose declared type is a type parameter's alias (`typeParamAliasType53`), bare
or under a member/select chain, keeps the `sys_func_call`. The elaborated copies (param_assign
and the elaborated cont_assign, `contAssignView == 2`) fold, overridden or default (tb10 u2,
tb19 u2: `UINT:1`). A module typedef over the type parameter (`typedef T loc_t; loc_t v;`) is
not claimed (tb21, residue).

## Law 3 — § bitsKeptArgBindsNet500 (switch R11U500_KEPTARGBIND_OFF)

src/ExprEmit.cpp:51397 records, src/UhdmExporter.cpp:24882 binds. The bare signal argument of a
`$bits` the definition view keeps is bound to the definition's net (golden `ref_obj
(work@child.r)` -> `logic_net (work@child.r)`, `UhdmWriter::lateBinding`,
src/DesignCompile/UhdmWriter.cpp:3374), where this emitter writes the definition's parameters
before its nets exist. Never overwrites a bound reference. State: `bitsKeptArgs500()` in
src/law/LawState.h.

## Law 4 — § defParamKeptSysCallArgBare500 (switch R11U500_KEPTSYSARG_OFF)

src/ExprEmit.cpp:47901. A `sys_func_call` actual of a function call in a DEFINITION-view
parameter initializer carries no formal-typespec stamp, exactly as the literal actual beside it
(`paramInitLit9`): nothing evaluates the call there (golden TypeParamPortBits
`default_cfg($bits(apb_req_i.paddr), 32)` 31:28, both actuals bare; tb26).

## Grid (cases/TB; LHS golden v1.88, pristine cc7a03478 vs final)

| case | shape | pristine | final | laws |
|---|---|---|---|---|
| tb01_top_shift, tb02_top_whole | top module, `(1 << $bits(TP))` / `$bits(TP)`, default | NOT_EQUAL | EQUAL | 1 |
| tb03_child_ovr, tb04_child_default | parameter-port-list localparam, overridden / default | NOT_EQUAL | EQUAL | 1 |
| tb05_untyped | untyped `W = $bits(T)`, `V = $bits(T) + 1` (size 64) | NOT_EQUAL | EQUAL | 1 |
| tb06_localparam_type | `localparam type TL`, signed `2 * $bits(TL)` (INT) | NOT_EQUAL | EQUAL | 1 |
| tb07_dep_default | default `logic [W-1:0]`, W overridden | NOT_EQUAL | EQUAL | 1 |
| tb09_iface | interface body localparam | NOT_EQUAL | EQUAL | 1 |
| tb16_pkg_struct_ovr | override by a package struct, `$bits(T) * 2 - 1` | NOT_EQUAL | EQUAL | 1 |
| tb17_param_body | body `parameter`, `Q = P + 1` | NOT_EQUAL | EQUAL | 1 |
| tb22_chain_top, tb23_chain_child | default names another type parameter (abstains; overridden u3 folds) | NOT_EQUAL | EQUAL | 1 |
| tb25_pkg_default_samename | `req_t = pk::req_t` | NOT_EQUAL | EQUAL | 1 |
| tb18_reduce | conditional / sum with `$bits(logic [3:0])` | NOT_EQUAL | STRICT_NOTEQUAL (endcol of `$bits(logic [3:0])`, 932c2c1c7e) | 1 |
| tb08_genblock | generate-block localparam (control) | STRICT_NOTEQUAL | STRICT_NOTEQUAL (value) | 1 |
| tb12_ovr_actual, tb13_genfor | override actual, generate-for bound (controls) | EQUAL | EQUAL | 1 |
| tb15_contassign | `assign y = $bits(TP)` (golden shares the cont_assign) | STRICT_NOTEQUAL | STRICT_NOTEQUAL (fullname) | 1 |
| tb10_sig, tb20_sig_var | `$bits(r)` / `$bits(v) + 1`, signal over a type parameter | NOT_EQUAL | EQUAL | 2, 3 |
| tb11_sig_member | `$bits(r.a)` | NOT_EQUAL | EQUAL | 2 |
| tb19_sig_contassign | `assign y = $bits(r)` | NOT_EQUAL | STRICT_NOTEQUAL (golden's elaborated constant is loc-less) | 2 |
| tb26_sig_funcarg | `pk::plus($bits(r.a), 32)` | NOT_EQUAL | STRICT_NOTEQUAL (int_typespec line) | 2, 4 |
| tb14_struct_member, tb21_sig_typedef_ctl, tb24_chain_ranged | residues (below) | NOT_EQUAL | NOT_EQUAL | |

Moved: tests/probe/r11u500repro/cases/TB (23 cases, LAW files). The three residues stay in
tools/probe/r11u500repro/cases/TB. Each switch alone reverts exactly its own cases (ELABFOLD 14,
SIGDEFKEEP 5, KEPTARGBIND 2, KEPTSYSARG 1); `R11U500_OFF=1` on the final binary is
byte-identical to the pristine binary on all 26 grid cases.

## Movers (final binary vs control /tmp/int498)

Predicted from the census: the 65 probe heads and uhdm2rtlil bits_of_type_param,
eval_module_stale_wire, type_param_override_elem_sel; for law 2 surelog TypeParamPortBits and
uhdm2rtlil typeparam_port_bits_localparam (head moves, row stays); plus the 20 EQUAL probe cases
that declare a type parameter and read `$bits`, which must not move.

Measured, 87 probe cases (the 65 heads, 2 more NOT_EQUAL cases with `$bits` and a type
parameter, the 20 EQUAL ones):

- 59 NOT_EQUAL -> EQUAL (strict equal): the r11u107 grid o01-o04 o06 o07, r11u108 f5a05,
  r11u110 e1 (19), r11u120 t01, r11u163 n01 n06, r11u259 t01 t02, r11u275 tn07, r11u281 r01,
  r11u421 bf03, r11u51 va1_bits_signal, r11v163 g07, v11u108 b15, v11u110 v1 (7) v3 (3) v4 (2),
  v11u275 vn11, v11u459 vb21, v11u93b107 r02-r04 r06-r08 r10 r12.
- 3 NOT_EQUAL -> STRICT_NOTEQUAL: r11v167 ts/t08 (fullname), v11u110 a03_genfor_instarray
  (fullname), v11u93b107 r05_rt_ovr_samename (line).
- 0 away. The first build moved r11u107 o05_top_chain, r11u152 t07_corpus_shape and r11v45 v8
  EQUAL -> NOT_EQUAL (not predicted: `resp_id_t = id_t`, golden keeps the call); the
  chained-default abstention was added from that distinguisher and all three are back at EQUAL.
- 5 stay NOT_EQUAL (residues below).

Corpus rows (surelog: the 6 tests whose sources declare a type parameter and read `$bits`;
uhdm2rtlil: the 16 such tests; both modes):

- uhdm2rtlil bits_of_type_param, eval_module_stale_wire, type_param_override_elem_sel:
  CMP_NOTEQUAL -> CMP_EQUAL (strict equal), both modes. The v1.87 baseline has
  bits_of_type_param and type_param_override_elem_sel at CMP_EQUAL; both are back there.
- surelog TypeParamPortBits, uhdm2rtlil typeparam_port_bits_localparam: CMP_NOTEQUAL, head moved
  from the `$bits` fold to the elaborated `Cfg` struct constant's encoding (golden
  `64'b...` BIN, ours UINT), the constant-function encoding family of pass 499's census.
- Every other row: status unchanged (GenForBitsTypeParamNested, TypeParamBitsOverride CMP_EQUAL;
  PositionalTypeParam STRICT_NOTEQUAL; TypeParamBitsBoundType CMP_NOTEQUAL, head a ref_typespec
  under a ranged logic_typespec, not this family; 11 uhdm2rtlil rows).
- Boundary: 300 random probe cases outside the cluster, 0 status moved, 300 of 300 databases
  byte-identical to the pristine binary and to `R11U500_OFF=1`.

## Residues (first differing object, LHS golden)

- tb14_struct_member, uhdm2rtlil bits_type_param: a module typedef struct whose member is typed by
  a type parameter (c9e457ab0c): the DEFINITION view's `$bits(entry_t)` is golden's default width
  (`UINT:2`, 3), ours the first instance's (6, 50).
- tb21_sig_typedef_ctl: `typedef T loc_t; loc_t v; $bits(v)`: golden keeps the call in the
  definition view and names the typedef's logic_typespec `loc_t`; law 2 does not claim it.
- tb24_chain_ranged: `rt_t = id_t [1:0]`: golden folds `$bits(rt_t)` to 32 in both instances.
- r11v120 t08_elem_sel_row_two_levels: `x[4*$bits(X)-1:0]` in an elaborated port connection:
  golden folds `$bits(X)` to `UINT:3` size 64 inside the operation; ours keeps it (the expression
  emitter's elaborated arm is not covered by law 1).
- r10uvm59 c05_cast: a ref_typespec `p59c05::gen59::x2::T` on a cast operation (cast to a type
  parameter, 56bd537501 family).
- r11u21 t6: an extra ref_typespec on ours under the folded `NB = $bits(sel_t)` constant 18:32.
- v11u111 x64_two_dims_positional: ref_typespec `work@dut.u.T` -> `logic_typespec (pk::w_t)`
  (positional type override), not this fold.
- v11u433 vw43: `$bits(s.a)` of a struct member sized by a value parameter in a generate
  cont_assign; no type parameter (included by the census filter only).
