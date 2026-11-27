# v11u551: verification of pass 551 (four laws on names and spans)

Verdict: **ACCEPT-WITH-FIX**. No break (pristine right -> patched wrong) was found on any cell. Two attack cells were
still wrong after the pass (wrong -> wrong, on shapes the laws are meant to cover), and the verifier fixed both, each under
its own switch. The patch is delivered on **c93bdea9f** (pass 550). The full gate ran at 99c2d1ae9 (pass 549) against
the /tmp/int549 control. On c93bdea9f, the grid, the switch-off check, the 19 probe converters and the 7 claimed tests
were run again, with the same verdicts. The implementer measured on 04310a0c7, and every grid number was measured again
here on each base. Direction in every note: golden = Surelog v1.88, ours = slang-uhdm.

## Citations checked

| law | citation | found |
|---|---|---|
| § connCastTsTypeParamName551 | CompileExpression.cpp:3440-3447 | the paCast arm, `isTypeParameterName(tpname, ..)` -> `operation->Typespec()->VpiName(tpname)` |
| § pkgVarSelParamSpan551 | CompileExpression.cpp:3477-3520 | `case paPackage_scope`, elab mode, `fC->populateCoreMembers(child, child, result)` at :3505 |
| § lhsIfaceElemHpSpan551 | :7096-7108, :7362-7375 | the leading `bit_select` (`select->VpiFullName(the_name)`), the trailing `ref->VpiFullName(the_name)` |
| § genProcTrailSelName551 | UHDM templates/BaseClass.cpp:100 | `BaseClass::ComputeFullName` |

The rule is `<inst>.<formal>.<param>` (`work@dut.m.uu[0].d.tt`), as the implementer's README states. A brief that said
"named after the parameter, not `<inst>.<formal>.<param>`" had this backwards.

## Fixes (verifier)

| fix | switch | what was wrong | case |
|---|---|---|---|
| § pkgVarSelParamSpan551 fix | R11V551_VSWS_OFF | qb41 is rebuilt without whitespace, so with `tp :: T[1][0]` the span ended at `tp :` (7:31-7:35). Golden spans `tp ::` (7:31-7:36). The offset now comes from the WRITTEN `::` in the base's raw text. | VS/b06_spaced_scope STRICT_NOTEQUAL -> EQUAL |
| § lhsIfaceElemHpSpan551 fix | R11V551_LHSSTRUCT_OFF | `f[0].s.a = ..`, a struct member of an interface-array element's member, is the same compileComplexFuncCall path. Golden spans the hier_path on `f` alone (8:15-8:16) and names the trailing ref_obj `f[0].s.a`. The law stopped at the MemberAccess. MemberAccess levels are now stripped when there is no trailing select. | HL/c07_struct_in_iface STRICT_NOTEQUAL -> EQUAL |

`R11V551_OFF` drops both fixes.

## Attack grid (49 cases: pristine 99c2d1ae9 -> verified binary)

| group | cases | pristine -> verified |
|---|---|---|
| CT | a01 two instances, different type params; a05 top-module type param; a07 struct type param; a08 type-param and typedef cast in one concat; a09 package typedef as the type param; a10 cast into a type-parameterized port | STRICT_NOTEQUAL -> EQUAL x6 |
| CT | a02 positional, a03 generate-for, a06 instance array (`4'(tt'(i))`) | NOT_EQUAL -> NOT_EQUAL (residue; dump diff to golden 84->80, 0 change, 174->166) |
| CT | a04 `localparam type` | STRICT_NOTEQUAL -> same (residue, first diff is a typespec type and is not this law) |
| VS | b02 localparam indices, b09 header default with two instances, b13 two selects in one expression, b15 base from a macro, b16 select over two lines, b06 spaced `::` (fix) | STRICT_NOTEQUAL -> EQUAL x6 |
| VS | b05 module-local table, b12 procedural | EQUAL -> EQUAL (controls) |
| VS | b10 three levels plus a bit | STRICT_NOTEQUAL endcol(3) -> STRICT_NOTEQUAL file(2) (the law's var_select is now right; the rest is a logic_typespec with no file, also on pristine) |
| VS | b08 generate-if condition | STRICT_NOTEQUAL -> same. Golden spans `tp::` here too (7:7-7:11); the law is gated on `inParamInit` (residue, an extension) |
| VS | b01 part select, b03 override value, b04 net decl, b07 packed dim, b11 unpacked table, b14 header port + localparam | NOT_EQUAL -> NOT_EQUAL (b11 dump diff 21->15, b14 37->25, others byte-identical) |
| HL | c01 initial, c02 function+task, c08 compound `+=`/`|=`, c10 `[1:2]` and a long name, c11 array in a generate block, c12 array port in two instances, c13 if/case, c07 struct member (fix) | STRICT_NOTEQUAL -> EQUAL x8 |
| HL | c09 read side | EQUAL -> EQUAL (control) |
| HL | c03 nested interface, c04 2-D interface array, c05 part / two-level select, c06 array port in a generate always_ff | NOT_EQUAL -> NOT_EQUAL (dump diff 186->175, 597->576, c05 byte-identical, 350->277) |
| GP | d03 generate-case, d04 always_ff, d06 two instances, d07 interface-array element bit in a generate process, d10 named begin block | STRICT_NOTEQUAL -> EQUAL x5 |
| GP | d02 unnamed generate-if | EQUAL -> EQUAL |
| GP | d08 composite index, d09 interface instance local to the generate block | STRICT_NOTEQUAL fullname(6/4) -> fullname(2/2). Left: the elab-view index ref_obj `i` inside a composite index (`v[i + 2]`, `v[1 - i]`), golden `work@dut.u.g[0].p.v[i + 2].v.i`, ours `work@dut.u.g[0].i`; on pristine too |
| GP | d01 nested generate blocks | STRICT_NOTEQUAL fullname(16) -> same (the same index-ref residue, `v[i * 2 + j]`) |
| GP | d05 indexed part / two-level select | NOT_EQUAL -> NOT_EQUAL (dump diff 232->226) |

No cell went pristine-right -> patched-wrong. Every NOT_EQUAL cell the binary changed moved its uhdm-dump diff toward
golden. The 29 EQUAL cases are under tests/probe/v11u551repro/cases with LAW files. The 20 residues are under
tools/probe/v11u551repro/cases.

The implementer's 29 cases on 99c2d1ae9: pristine 13 EQUAL + 16 STRICT_NOTEQUAL, verified 29 EQUAL. The implementer's
grid reproduced (on 04310a0c7 too).

## Residues ranked

1. Composite genvar index in a generate process, elab view (d01, d08, d09): index ref_obj named `<scope>.i`, golden `<scope>.<path>.<member>.i`.
2. § pkgVarSelParamSpan551 outside a parameter value: generate-if condition (b08); NOT_EQUAL shapes b01/b03/b04/b07/b11/b14.
3. Interface-array Lhs with a nested interface (c03), a 2-D array (c04), and an array port under a generate always_ff (c06): NOT_EQUAL, moved toward golden.
4. Type-parameter cast actual, positional (a02), in a generate-for (a03) and on an instance array (a06): NOT_EQUAL for another reason, and the cast's name moved toward golden.
5. `localparam type` cast (a04): typespec type.

## Switch-off check

On c93bdea9f: the grid (58 cases) + 20 random tests/probe cases, `R11U551_OFF=1`, byte-identical to pristine c93bdea9f,
78 of 78. The checks below ran at 99c2d1ae9.

- Grid (78 cases) + 20 random tests/probe cases: `R11U551_OFF=1` byte-identical to pristine 99c2d1ae9, 98 of 98. All four law switches set together: 98 of 98. `R11V551_OFF=1` byte-identical to the implementer's binary (04310a0c7 + r11u551): 98 of 98.
- 20 random uhdm2rtlil tests x 2 modes: `R11U551_OFF=1` and all four switches set: 40 of 40 byte-identical to pristine.
- Each output was deleted before its run.

## Full gate (verified binary, base 99c2d1ae9, control /tmp/int549 rows)

| stage | rows | moved |
|---|---|---|
| probe | 36752 (36674 control + 78 new) | 19 STRICT_NOTEQUAL -> EQUAL (below), 0 away; new: 29 r11u551 EQUAL, 29 v11u551 EQUAL (the 20 v11u551 residues were moved out of tests/probe after the stage) |
| uhdm2rtlil, both modes | 3066 | 10 STRICT_NOTEQUAL -> CMP_EQUAL: iface_array_elem_member_elem_write, iface_array_of_one_port_passthrough, iface_member_select_shadowed_by_local, pkg_table_flat_multi_index, typeparam_cast_port_actual (x2 modes) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 STRICT_NOTEQUAL -> CMP_EQUAL: PackedTableFlatSelect, TypeParamCastBoundType (x2 modes) |
| sv-tests | 2346 | 0 (EQUAL 1936, DIFFERENT 5, as control) |
| downstream | 1533 | 0 (IDENTICAL 1381, not identical and not excused 0) |

Probe conversions, all toward golden: r11u147repro/tsi/a5_gen_proc, r11u210repro/cases/IA/i05,
r11u308repro/cases/CA/ca07_comb, r11u528repro/cases/TS/ts01_int, ts02_integer, ts03_bit_range, ts05_two_readers,
v11u210repro/cases/IA/va10, v11u298repro/cases/VN/vn16_portconn_outer, v11u308repro/cases/VA/va06_ff, va08_initial,
v11u528repro/cases/B/b02_shortint, b03_longint, b04_integer, b07_int_signed, b08_typedef_int, b13_module_param,
b16_four_dims, b18_two_instances. The implementer predicted b18_two_instances only.
