# v11u554: verification of pass 554 (four laws: relayed struct parameters, ranged package size casts, package-parameter select names, enum-array bounds)

Verdict: **ACCEPT-WITH-FIX**. No pristine-right -> patched-wrong cell was found on the case verdicts, and no row moved
away in any stage. The fix is for § pkgParamSelIdxComputedName554. That law renamed an index reference that golden keeps
dotted, in five object-level cells (the case verdict did not change, it was STRICT_NOTEQUAL before and after). The
verifier fixed it under its own switch.

The patch is delivered on **e82c87d50** (pass 553 landed). The implementer measured on 6b3ca26c2. Every grid cell was
measured again here on both bases with the same verdicts. The full gate ran on e82c87d50 against the control
/tmp/int553. Direction in every note: golden = Surelog v1.88, ours = slang-uhdm.

## Citations checked

| law | citation | found |
|---|---|---|
| § structOvRefChain554 | DesignElaboration.cpp:2163 | `compileExpression(parentDefinition, .., parentInstance ..)`, the actual compiled in the parent instance |
| | CompileExpression.cpp:1189, ModuleInstance.cpp:74 | `instance->getComplexValue(name)`, which walks up the parent instances |
| | NetlistElaboration.cpp:593-610 | the `getComplexValue` fallback: `reduceExpr` then `inst_assign->Rhs(exp)`. The "Don't reduce" comment (`vpiAssignmentPatternOp` cloned unreduced) is at NetlistElaboration.cpp:271-280, not in 593-610. This is a citation nit only. |
| § pkgRangedCastSize554 | CompileHelper.cpp:4376-4400 | `adjustSize`: `Bits(ts, ..)` re-sizes a non-decimal constant |
| § pkgParamSelIdxComputedName554 | UHDM templates/BaseClass.cpp:100-150 | `ComputeFullName`: `::` joins once a package is in the chain; the name is skipped under a bit_select or indexed_part_select over a direct ref_obj |
| § enumArrVarSymBound554 | (definition view, no source line) | measured on the grid |

## Fix (verifier)

| fix | switch | what was wrong | cells |
|---|---|---|---|
| § pkgParamSelIdxComputedName554 holder roles | R11V554_SELHOLDER_OFF | Ours parents every package-parameter select at the parameter. The law used that parent as a stand-in for golden's. Golden names the index `p::T::i` only for these holders: the right side of a cont_assign or assignment, an if or case condition, a return value, and a function or task argument. It keeps `work@dut.K` for a param_assign right side (p17 `localparam V = tbl::LUT[K]`, p24 a parameter default). It keeps `work@dut.u.i` for the elaborated port actual (p21). The law now reads a select only when it is held in one of the measured roles. | p17, p24: fullname regressions undone (strict 1 -> 2 objects before the fix, 1 after). p21: back to pristine. p07, p20, p22, p23, p25 keep the law. |

`R11V554_OFF` drops the fix. `R11U554_OFF` drops the pass and the fix.

## Reproduction (6b3ca26c2 and e82c87d50, pristine -> patched, cmp/strict)

- The implementer's 18 moved cases read EQUAL on both bases.
- Residues sr02, ca01-ca04, ca06, ca08, md01-md04, tb01-tb03 and tb05 are NE on both binaries, as claimed.
- Rows claimed, against the e82c87d50 control:
  - func_packed_enum_array_reverse d/t, partsel_param_bound d/t and typaram_enum_port_two_statetypes d/t: CMP_NOTEQUAL -> CMP_EQUAL.
  - pkg_param_elem_select d/t: STRICT_NOTEQUAL -> CMP_EQUAL (strict equal).
  - Reproduced.

## Attack grid (tools/probe/v11u554repro/cases, e82c87d50 pristine -> final binary)

| group | axis | cases | wrong -> right | right -> right (controls) | wrong -> wrong (moved, closer) | wrong -> wrong (untouched) | right -> wrong |
|---|---|---|---|---|---|---|---|
| sr | 1-4 hops, positional/named, generate for/if, package constant source, package default, localparam alias, two instances, unpacked struct, packed array, function-built constant | 15 | a02 a04 a11 a15 | a12 | a01 a05 a06 a08 a09 a10 a13 a14 | a03 a07 | 0 |
| ca | widths 1/4/8/10/12/16/64, signed, narrower/wider range, nested cast, ascending, two packed dims, expression, parameter width, typed, module scope | 15 | c01 c05 c08 c09 c15 | c06 c12 | c02 c03 c04 c07 c10 c13 c14 | c11 | 0 |
| ps | genvar, parameter, loop variable, expression, operation, 2-D, part select, function, return, nonblocking, ternary, nested select, unpacked array, package-internal, param_assign, port, call argument, if/case condition, net decl | 25 | p02 p04 p08 p11 p15 p20 p23 p25 | p06 p09 p10 p12 | p01 p03 p07 p13 p14 p19 p22 | p05 p16 p17 p18 p21 p24 | 0 (after the fix; p17 p24 p21 before) |
| fe | task, package function, N*2-1, bare localparam bound, struct array, module var, $clog2, ascending, 2-D, interface function, package enum, N+M-1, two instances | 13 | e01 e08 e10 e13 | e06 | e02 e09 e11 | e03 e04 e05 e07 e12 | 0 |

- "Closer" means the normalized dump diff against golden shrank (ids stripped), for example sr a01 278 -> 82 and fe e11 112 -> 58.
- ps p01 stays even at 184 -> 184. The elaborated gen-scope selects get renamed, but golden folds them to constants.

The 29 cases that read EQUAL on the final binary (22 converters and 7 controls) moved to
`tests/probe/v11u554repro/cases/{sr,ca,ps,fe}` with LAW files. The 47 new probe cases (r11u554 18 and v11u554 29) read
EQUAL in the gate.

## Residues (first differing object, golden / ours)

1. sr a05 a06 (relay into a generate block) and a03: `ref_typespec (work@dut.m)` under the pattern's operand constant /
   null. This is sr02's shape.
2. ca c02 c03 c04 c14: the size is now right, but the value is wrong in the package listing. 12'(-5): UINT 4091 / INT
   -5. A [3:0] range of 8'('hff): 15 / 255. 4'(9): UINT 9 / INT -7. 1'(1): 1 / -1. These values are pristine; golden
   holds the parameter's range-width unsigned value. c11 `7'(A+B)`: the law does not fire (size 32 / 7). c10 two packed
   dims: the int_typespec. c07 c13: the module's read of the parameter.
3. fe e09: two packed enum dimensions, the end column of packed_array_var/typespec (38 / 33). fe e11: a package enum in a
   module function, the packed_array_var has no location. Both are pristine span residues, and cmp is now equal. e03 e12
   (`N*2-1`, `N+M-1`) and e07 ($clog2): the first difference is the packed_array_typespec range operation. The law
   does not touch these cells.
4. ps p13: a nested select index. Golden `tbl::LUT::tbl::LUT::idx` / ours `work@dut.LUT.idx` on the inner bit_select.
   ps p21: the port actual's definition-view index.
5. sr a01 a10: an INT / UINT constant in a folded struct-member sum. sr a14: a `hier_path(C.c)` cont_assign right side,
   which golden folds.

## Switch-off identity

- Every grid case (105 on the final binary): `R11U554_OFF=1` gives the pristine bytes.
- Each law switch alone reverts exactly its own group's cases and leaves the other groups at the patched bytes.
- 20 random probe cases and 24 uhdm2rtlil tests in both modes (20 random plus the 4 targets), with `R11U554_OFF=1 R11V554_OFF=1`: 68 of 68
  databases byte-identical to the pristine e82c87d50 binary.

## Full gate (final binary, base e82c87d50, control /tmp/int553)

| stage | rows | moved toward golden | moved away |
|---|---|---|---|
| probe | 36885 (36838 + 47 new) | 3: v11u242 y08_struct strict fullname(3) -> fullname(1); v11u260 vx05_inner_psel_in_index and v11u528 a16_two_instances STRICT_NOTEQUAL -> EQUAL | 0 |
| uhdm2rtlil (both modes) | 3066 | 8: the claimed rows | 0 |
| Surelog suite minus the fenced tests (both modes) | 1758 | 0 | 0 |
| sv-tests | 2346 | 0 | 0 |
| downstream | 1533 | 5 EQUIVALENT -> IDENTICAL: ff_reset_loop_named_pattern_cfg_index, func_packed_enum_array_reverse, iface_member_packed_elem_select, partsel_param_bound, typaram_enum_port_two_statetypes | 0 |
