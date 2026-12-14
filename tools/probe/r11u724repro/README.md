# r11u724repro — casts in an elaborated generate scope: an overridden type parameter, a package typedef

Implementer pass 724. Base: 47ea8dc78 (dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4).
No independent verifier has run yet (the verify pass follows).

Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## Result

One suite row converts in both modes: **typeparam_cast_in_genblock** (uhdm2rtlil),
CMP_NOTEQUAL to STRICT_EQUAL in default and testflags mode. Its object-key
distance (idlist keys golden and ours do not share) goes 113/109 to 85/85
(all/vis); the 85 left are golden's weakly referenced leftovers of
writeCont_assign (two unparented generate `cont_assign` copies with their own
struct copies, reached only through a parent pointer of a shared operand) and
parents; neither comparator reads them, and none is an object of ours golden
lacks. The other five target rows were read, not taken (table below).

The content scan against the base's control sweep names the rows whose bytes moved (Gate).

## Table by cause

| test | what differs (golden / ours) | view | cause | taken |
|---|---|---|---|---|
| typeparam_cast_in_genblock | `narrow_chan_t'(wide_i[i])` in `gen_prep[i]`: ref named `narrow_chan_t` bound to a per-cast copy of `pk::narrow_t` / bare ref over an unparented `unsupported_typespec` | elaborated gen scope | the instance overrides the type parameter by name; Surelog v1.96 stamps the name (CompileExpression.cpp paCast, `isTypeParameterName`) and binds the instance's type | yes: § genCaOvrTypeParamCastBinds724 |
| typeparam_cast_in_genblock | `pk::narrow_t'(wide_i[0])` in `gen_pkg[0]` (definition view): the package listing / a minted `logic_typespec` at the written name | definition gen scope | the syntax emitter's ScopedName arm kept the historical logic_typespec for a typedef target | yes: § defGenPkgTdCastBindsListing724 |
| typeparam_cast_in_genblock | the same cast, elaborated: a per-cast copy of `pk::narrow_t` / the elaborated package listing | elaborated gen scope | § castStructInstCopy260 copies only where `reemitting` (module scope), a generate scope's continuous assignment is not | yes: § genCaPkgTdCastCopy724 |
| typeparam_cast_in_genblock | the type parameter's default `logic_typespec` 20:42 parented at the type_parameter / at the elaborated flat_o cast's ref; two unparented gen `cont_assign` copies only golden has | parents | parents and weakly referenced objects: no comparator reads them | no (moves no row) |
| ParamUnpacked2DDefault, param_2d_unpacked_default_map | (a) `ret` of `build_map`: `ref_var` plus an implicit module `logic_net ret` (24:12) / `packed_array_var`; (b) the second loop variable shares the first loop's `int_typespec`; (c) `'{default: {32'b0, 32'b0}}` of the 2-D unpacked `IdMap`: nested `array_expr` / operation 75 over a tagged_pattern; (d) `IdTable = build_map()`: a 64-bit BIN constant typed by a `map_t` copy (the LRM value) / the func_call; first divergence default: `ref_typespec` under the elaborated `map_t` copy of `IdTable` (golden none); testflags: `parameter MapEntries` | both | four separate causes, (d) an evaluator fold of a looping function | no (read from object keys; no scratch build) |
| StructParamPatternChildOverride | (1) child `INT` (typed by the overridden `it_t`) binds the type parameter's DEFAULT `logic` 7:38 / the overriding anonymous struct with ranges `Cfg.XLEN-1` (3 copies); (2) `DefaultCfg` copy under an unparented param_assign; (3) the parent of `import_typespec` | elaborated child | (1) is Surelog's typing of a value parameter by an overridden type parameter | no (keys only) |
| func_unpacked_table_param | (1) `PERM`/`IDX` typed by copies of `perm_lists_t` / an anonymous array_typespec at 40:14; (2) the typedef ends 8:47 / 8:57; (3) a loop variable's int_typespec line; (4) extra typespecs on call-argument constants; (5) `PERM[0][i]` kept as `var_select` in the gen scope / folded | both | five causes | no (keys only) |
| pkg_param_cast_width | (1) the size cast `NSPrefixW'(...)` in `AppCfgLcCtrl`'s pattern: an operation with vpiSize 256 typed by a logic_typespec 63:20 / an `integer_typespec`; (2) enum copies under the nested struct members (`app_if_e`, `app_mode_e`, `keccak_strength_e`, three each) / shared; (3) `KmacAppCfg`'s default keeps `ref_obj kmac_pkg::AppCfgLcCtrl` / ours inlines; first divergence `package(kmac_pkg) > param_assign > operation > operation` | both | three causes | no (keys only) |

For the five rows not taken I read the chain from object keys and the
comparators' first divergence on the base; I made no scratch build that
removes a cause there, so the brief's three divergences per row with scratch
builds are not met for them.

## Laws

### § genCaOvrTypeParamCastBinds724 (`R11U724_GENTPCAST_OFF`, src/ExprEmit.cpp)

In an elaborated generate scope, the continuous-assignment cast to a type
parameter that § genCaTypeParamCastUnsupported113 keeps as the placeholder
(the cast is the assignment's right side) takes, when the instance overrides
the parameter BY NAME, the parameter's name on its ref_typespec
(`work@dut.u0.g[0].T`); when the override is a package typedef (read through
a relay of a parent's own type parameter) and the cast's generate block
stands directly in the module, the ref binds a per-cast copy of the bound
type parented at the ref: a struct or union deep copy (members named
`<ref>.<pkg::td>.<member>`), an enum a shallow copy, a vector typedef a
shallow copy named bare (`v_t`). Any other override (a vector, a keyword, a
module-local typedef) or a nested generate block keeps the placeholder,
parented at the ref. Surelog v1.96 (commit 56bd5375, #4222):
CompileExpression.cpp paCast stamps the type parameter's name when
`isTypeParameterName` answers through `ModuleInstance::getTypeParams` (the
overridden ones) and the elaborated reduction binds the instance's type
through `bindTypespec`.

### § defGenPkgTdCastBindsListing724 (`R11U724_DEFGENPKGCAST_OFF`, src/TypeEmit.cpp)

In the definition view of a generate scope (the syntax emitter), a cast to a
package struct, union, enum or vector typedef written qualified
(`pk::s_t'(a)`) binds the package's listed typedef object, as the module
scope does, keeping the listing's span. A bare name (through an import)
keeps the unsupported_typespec the IdentifierName arm writes (golden the
same).

### § genCaPkgTdCastCopy724 (`R11U724_GENPKGCAST_OFF`, src/ExprEmit.cpp)

§ castStructInstCopy260's per-cast copy in an elaborated generate scope's
continuous assignment: a cast to a package typedef there (qualified or bare
through an import, the whole right side or under an operation) binds a copy
parented at the cast's ref: a struct deep (§ 260's copier), an enum or a
vector typedef shallow under the listing's name. The cast may stand under
an operator, a conditional, parentheses, a concatenation or a call argument
(q07, q15 to q17, q19 to q21); an assignment pattern's element binds the
instance's shared object (q14, q18; tests/probe/r11u697repro la14 and the
uhdm2rtlil row genfor_local_unpacked_array_pattern_assign, which the first
gate caught). A process in the scope keeps the listing (golden q08); a union
keeps the base's own union clone. A module with a subroutine that takes the
typedef as an argument type abstains (q22, residue): golden copies the
module's own object of the typedef (span of the argument's package prefix,
`9:30-9:34`) rather than the listing; the base writes that object but this
pass does not reach it. Found by the second gate's content scan on the open
uhdm2rtlil row ibex_cs_registers (`pmp_cfg_t'(1'b0)` in `g_no_pmp_tieoffs`,
the module's `is_mml_m_exec_cfg(ibex_pkg::pmp_cfg_t)`), where the copy wrote
a span golden does not write; with the abstention that row's database is the
base's again.

## Grids (all cells both modes, golden Surelog v1.96)

Grid cases: `tests/probe/r11u724repro/cases/{tp,pc,tg}` (strictly EQUAL on
the final binary), residues `tools/probe/r11u724repro/cases/tp/{p14_always,p15_underop}`.

- tp (type parameter, one template; p02, p09, p18 controls): 23 cells.
- pc (package typedef cast, one template; q02, q08, q09, q14, q18, q24 controls): 23 cells, plus the residue q22.
- tg (the first exploration of the row's shapes): 21 cells.

Shapes covered (each in both modes): generate-for with 1, 2 and 3
iterations, generate-if, a generate block nested in another (p24, q13), two
and three instances with mixed overrides (p10, p11, g15, g16), a relay of a
parent's type parameter (p19 against p20), a body `parameter type` (p21), a
default equal to the override (p23), bit-select targets, the override by a
package struct, union, enum, vector typedef, an anonymous vector, `int`, a
module-local typedef and a bare imported name.

On the final binary: every cell under tests/probe/r11u724repro is
STRICT_EQUAL in both modes (65 cases, 130 runs); the pristine base reads 24 of
the 130 STRICT_EQUAL. The two residues read CMP_FAIL on both binaries. The
landing object check (objects of ours beyond golden, golden objects we lack,
idnew) flags no cell; every switch off (R11U724_OFF, and each of the three
switches alone on its own cells) gives the pristine bytes on all 136 runs,
exit status 0 everywhere.

## Residues

- tp/p14_always: the cast in a generate-scope `always_comb`. Golden names the
  ref `T` and binds an unparented copy of `pk::s_t`; ours binds the type
  parameter's own struct through § genScopeTypeParamCastTs121. CMP_FAIL on
  both binaries (unchanged).
- tp/p15_underop: `assign y = T'(a) ^ 8'h1;` in a generate-for: golden names
  the ref and binds a copy; ours the shared object (§ 121). CMP_FAIL on both
  binaries (unchanged).
- tests/probe/v11u303repro/cases/VE/ve07_cast (open before, open after):
  default mode reads STRICT_NOTEQUAL type(1) on the base and line(2) on ours.
  Golden's per-cast enum copy carries the span 4:36-4:40 (the use of `op_e`
  as the package function's argument type), not the typedef's 3:3-3:58 that
  our copy keeps; testflags mode reads STRICT_EQUAL on ours (STRICT_NOTEQUAL
  type on the base). Not decoded.
- pc/q22_fnarg_mod (tools/probe): testflags STRICT_NOTEQUAL name on ours,
  STRICT_NOTEQUAL type on the base; default STRICT_EQUAL. See the abstention
  of § genCaPkgTdCastCopy724.
- pc/q20_gen_call, testflags mode (STRICT_EQUAL): the landing object check
  counts one key more than golden and the base, `operation 10:33 ^cont_assign`.
  Golden's weakly referenced leftover of writeCont_assign keeps the
  conditional `$bits(a) == 32 ? pk::s_t'(a) : 8'h0` unfolded with the cast
  (and the struct copy the live cast binds) under it; ours writes the leftover
  with the base's fold, the cast straight under the leftover cont_assign.
  Golden objects ours lacks: 28 on the base, 17 here; ours beyond golden: 3
  and 3. No comparator reads the leftover.

## Gate

Predicted before the gate (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil"`): exit 0; regressions=0 in every stage; uhdm2rtlil:
typeparam_cast_in_genblock CMP_NOTEQUAL to STRICT_EQUAL in both modes (the
only mover); surelog: no row moves; probe: the 55 new cases read
STRICT_EQUAL, no other case moves.

Measured on the final binary (third run of the gate, see below):

- probe: regressions=0 conversions=1 changes=1 only-fresh=65. The conversion
  is r11u113repro/grid/c/c12_genif_override (NOT_EQUAL to EQUAL: the
  by-name override of § genCaOvrTypeParamCastBinds724, in a generate-if);
  the change is v11u303repro/cases/VE/ve07_cast (STRICT_NOTEQUAL type(1) to
  line(2), Residues); the 65 new cases read EQUAL.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 (typeparam_cast_in_genblock,
  default and testflags, CMP_NOTEQUAL to CMP_EQUAL; STRICT_EQUAL by the
  strict comparator, 696 and 606 objects).
- exit status 1, from the law index check alone (`law index STALE`: this
  README was edited after the index was written); every stage read
  regressions=0. The index is regenerated and `--check` reads current.

Against the prediction: the c12 conversion and the ve07 change were not
predicted.

The first run (an earlier binary without the pattern clause) read two
regressions, tests/probe/r11u697repro la14 and the uhdm2rtlil row
genfor_local_unpacked_array_pattern_assign (both modes, fullname): a cast in
an assignment pattern, now the pattern clause. The second run read
regressions=0, exit 0; its content scan showed the open row
ibex_cs_registers writing a copy with a span golden does not write, now the
subroutine abstention.

Content scan of the third run against the base's control sweep: 73 moved,
65 of them the new cases (ONLY_SWEEP). The others: the c12 conversion and
the ve07 change above; typeparam_cast_in_genblock (both modes, the
conversion); ff_whole_array_reset_varselect_elem_write and
genscope_enum_array_port (both modes, equal rows before and after; object-key
distance to golden 125 to 117 and 19 to 18, no key beyond golden and the
base); r11u123canon t07_nested_struct_dag16 (RAW_STRICT_EQUAL, the known
exception). The ibex rows of the second run's scan no longer move.
