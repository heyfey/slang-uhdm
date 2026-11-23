# v11u517 — adversarial verification of r11u517 (§ modTdArrDimSymbolic517) and its extension (v1.88)

Base 0543368e9 (the v1.88 matrix with passes 494 to 515). The implementer's patch was written
against 74db0c453 and was reproduced there first. It and this pass's additions were then moved
onto 0543368e9; that move had one conflict, the appended LawState.h section, resolved by keeping
both. Every number below the reproduction section was measured on 0543368e9.
Direction everywhere: LHS = golden = Surelog v1.88, RHS = ours.

## Verdict: ACCEPT, with four extension laws

- The implementer's claim reproduces: grid tdpk 6 of 12 STRICT_EQUAL (c01 c02 c05 c06 c08 c11),
  the other 6 CMP_FAIL as listed in tools/probe/r11u517repro/README.md.
- No attack cell is pristine-right and patched-wrong (27 attack cases, table below), so no
  verifier fix was needed.
- The pass is extended with the two sub-clusters the implementer had measured but not landed
  (tdel and sp). This adds four switched laws, all under `lawOn(517, ...)`:

| law | switch | site | Surelog |
|---|---|---|---|
| § structNoDefOvPat517 | R11U517_STRUCTNODEF_OFF | src/ParamEmit.cpp (the struct-override arm and the generic Rhs tail) | DesignElaboration.cpp:2203-2229, NetlistElaboration.cpp:254-272 |
| § modTdElemElabCopy517 | R11U517_TDELEMELAB_OFF | src/TypeEmit.cpp makeTypespec (array-element typedef arm) and emitArrayVar | NetlistElaboration::elabSignal -> CompileType.cpp:2395-2420 (elabTypespec) |
| § modTdElemDefClone517 | R11U517_TDELEMDEF_OFF | src/ModuleEmit.cpp materializeDefNetTs | CompileType.cpp:910-923, UhdmWriter.cpp:876-888 |
| § utdVarFoldAtomElem517 | R11U517_UTDATOMFOLD_OFF | src/EmitHelpers.h utdVarFold106 | CompileType.cpp:2395-2450 (elabTypespec reduces any array_typespec's own ranges) |

`R11U517_OFF=1` drops the implementer's law and all four of these together.

## The extensions

### sp: a struct parameter with no default, bound on the instance (§ structNoDefOvPat517)

The implementer wrote that golden folds when the parameter has a default. Golden does not fold
in either case:
`s03_def_named_lp` and `s01_nodef_named_lp` both list the instance param_assign Rhs as the op75
pattern at the override span. The default changes only OUR side. isOverriddenParam
(src/EmitHelpers.h:3023) needs the default's syntax to compare against, so it reads a
no-default binding as not overridden. That keeps the struct-override arm in emitParameters,
which is gated on `overridden`, from running, and the fold arm then wrote one packed constant.
Surelog makes no such distinction:
- DesignElaboration.cpp:2203-2229 stores a non-constant override as the instance's complex value.
- NetlistElaboration.cpp:261 takes `(!isOverriden) || complexVal`, and :271-272 ("Don't
  reduce these operations") keeps an assignment-pattern complex value, with or without a default.

The law has three parts:
- It admits a no-default, bound parameter (topView, not in a package, not in a function) to the
  struct-override arm.
- It feeds the substituted pattern to the generic Rhs tail, which before this read no
  initializer for a no-default parameter.
- It keeps that row out of the noDefOvPa cont-assign backpatch.

Abstains (residues, cases tools/probe/v11u517repro/cases/sp):
- an inline pattern actual (`#('{..})`, s04; `#(cfg_t'{..})`, v01);
- an actual that is itself a no-default parameter relayed down (v09, whose initializer is the
  relay reference, not a pattern);
- a generate-block instance (v08);
- a type-parameter-typed struct (v12).

v10 (a packed union) is rejected by slang.

### tdel: an unpacked array declared over a module vector typedef

Two Surelog roads, both decoded:

1. `typedef logic [W-1:0] s_t; s_t v [2];` (e01, e02, uhdm2rtlil unpacked_elem_packed_row_select,
   comb_case_whole_unpacked_array_write).
   - **Definition net (§ modTdElemDefClone517).** writeNets compiles the net's type with
     Reduce::No (UhdmWriter.cpp:876-883). For a SimpleType typedef, compileDatastructureTypespec
     returns a CLONE with a Typedef_alias to the listing (CompileType.cpp:910-923).
     UhdmWriter.cpp:887 then moves only the END to the first unpacked dimension
     (golden 2:11-3:12).
     Our clone (tdVecNamedClone42) had the elaborated folded bounds and the typedef's own end.
     The law re-emits each non-literal bound from syntax, its references named through the
     typedef (`s_t.W`), as § defNetModTdCloneBoundSyntax440 does for the scalar net, and moves
     the end.
   - **Elaborated element (§ modTdElemElabCopy517).** elabSignal hands the element type to
     elabTypespec (CompileType.cpp:2395-2420). That clones the typedef's logic_typespec with no
     alias, no Instance and no parent, and reduces each bound: a written expression becomes an
     unlocated, unparented INT constant, and a literal keeps its located UINT.
     Before this law, ours handed the elaborated element the alias clone and the definition
     net shared it, so one object carried the wrong shape in both views.
2. `typedef int unsigned s_t [W]; s_t v;` (e07, uhdm2rtlil typedef_unpacked_array_elem_select,
   typedef_2d_unpacked_elem_select). § typedefArrayVarElabFold106 already folds the
   elaborated variable's copy, but only for a `logic` element.
   § utdVarFoldAtomElem517 admits the keyword atoms (`int`, `int unsigned`, `byte`, `shortint`,
   `longint`, `integer`) and `bit` scalars and vectors (cases i01 to i08, i10, i11, i13). The
   producer never reads the element kind.

Residues (cases tools/probe/v11u517repro/cases/tdel, tools/probe/r11u517repro/cases/tdel):
- f03: a second instance with another W. Its element is an unnamed logic_typespec at the
  declaration, a separate road.
- f04: a `bit` vector typedef. Golden's definition net has no alias there; the definition law
  admits `logic` only.
- i12: `typedef int s_t [W-1:0]`. Golden keeps the elaborated range as the operation.
- e04, e05: a `'{default:}` pattern first.

## Attack grid on § modTdArrDimSymbolic517 (pristine 74db0c453 -> r11u517 patch, cases/atk)

| case | shape | pristine | r517 |
|---|---|---|---|
| a01 | packed union element | CMP_FAIL | CMP_FAIL |
| a02 | named logic-vector element `w_t [N-1:0]` | CMP_FAIL | CMP_FAIL |
| a03 | anonymous enum with dims | SURELOG_FAIL | - |
| a04 | ascending `[0:N-1]` | CMP_FAIL | STRICT_EQUAL |
| a05 | sized literal `[4'd3:0]` | CMP_FAIL | STRICT_EQUAL |
| a06 | parenthesized literal `[(3):0]` | STRICT_NOTEQUAL | STRICT_EQUAL |
| a07 | `$clog2(N)-1` | CMP_FAIL | STRICT_EQUAL |
| a08 | localparam bound | CMP_FAIL | STRICT_EQUAL |
| a09 | package-param bound `p::K-1` | CMP_FAIL | CMP_FAIL |
| a10 | generate-block typedef | CMP_FAIL | CMP_FAIL |
| a11 | element is a typedef chain | CMP_FAIL | STRICT_EQUAL |
| a12 | alias of the array typedef | CMP_FAIL | CMP_FAIL |
| a13 | interface typedef, used hierarchically | CMP_FAIL | CMP_FAIL |
| a14 | uninstantiated top | CMP_FAIL | STRICT_EQUAL |
| a15 | unused typedef | CMP_FAIL | CMP_FAIL |
| a16 | mixed literal / symbolic dims | CMP_FAIL | CMP_FAIL |
| a17 | function argument / return of the type | CMP_FAIL | CMP_FAIL |
| a18 | two parameters `[N+M-1:M]`, enum element | CMP_FAIL | STRICT_EQUAL |
| a19 | program | CMP_FAIL | STRICT_EQUAL |
| a20 | struct member of the array type | CMP_FAIL | STRICT_EQUAL |
| a21 | $unit parameter bound | CMP_FAIL | STRICT_EQUAL |
| a22 | packed and unpacked dims | CMP_FAIL | CMP_FAIL |
| a23 | imported package struct element | CMP_FAIL | STRICT_EQUAL |
| a24 | three instances, two N | CMP_FAIL | CMP_FAIL |
| a25 | localparam of the type | CMP_FAIL | CMP_FAIL |
| a26 | cast to the type | CMP_FAIL | STRICT_EQUAL |
| a27 | anonymous struct with a parameterized member | CMP_FAIL | STRICT_NOTEQUAL |

The same cells read the same on 0543368e9 with the final binary. 13 moved to tests/probe. The
12 CMP_FAIL residues, a03, and a27 (STRICT_NOTEQUAL, differ:col; the gate counts a new
not-EQUAL row as a regression) stay in tools/probe/v11u517repro/cases/atk.
The CMP_FAIL residues were already failing at the same or an earlier object on the pristine binary.

## Final case grid (pristine 0543368e9 -> final binary; 83 cases: tdpk, atk, tdel, sp)

| pristine | final | cases |
|---|---|---|
| CMP_FAIL | STRICT_EQUAL | 46 |
| STRICT_NOTEQUAL | STRICT_EQUAL | 1 (a06) |
| CMP_FAIL | STRICT_NOTEQUAL | 1 (a27) |
| STRICT_EQUAL | STRICT_EQUAL | 5 (controls c05, s03, e03, i09, v11) |
| CMP_FAIL | CMP_FAIL | 28 (residues above and the 6 tdpk residues) |
| SLANG_FAIL | SLANG_FAIL | 1 (v10) |
| SURELOG_FAIL | - | 1 (a03) |
| right | wrong | **0** |

## Switch-off identity

Switch `R11U517_OFF=1` on the final binary against pristine 0543368e9: the output is
byte-identical (md5, same work-directory path, old output deleted first) on:
- all 83 grid cases: 83 of 83;
- 20 random tests/probe cases: 20 of 20;
- 20 random CMP_EQUAL uhdm2rtlil rows (each row's own cmds.txt command): 20 of 20.

Each law's own switch, against the final binary with every law on, changes only the cases that
law reaches:

| switch | grid cases changed (of 83) |
|---|---|
| R11U517_TDDIMSYM_OFF | 32 |
| R11U517_STRUCTNODEF_OFF | 13 |
| R11U517_TDELEMELAB_OFF | 8 |
| R11U517_TDELEMDEF_OFF | 8 |
| R11U517_UTDATOMFOLD_OFF | 13 |

This includes the implementer's tdpk cases: with the switch set, c01 and c02 are byte-identical
to pristine, where they read CMP_FAIL.

## Gate on the final binary, against the control rows of /tmp/int515 (0543368e9)

| stage | rows | moved toward golden | moved away |
|---|---|---|---|
| probe (tests/probe, the whole stage) | 33938 measured: 33885 control rows and 53 new cases (47 of this pass, 6 of r11u517). a27 has since gone back to tools/probe, which leaves 52 new rows | 0 control rows changed; all 52 remaining new rows EQUAL in that run (same binary, same case text) | 0 |
| uhdm2rtlil, both modes | 3066 | 8 CONVERSION: comb_case_whole_unpacked_array_write, dyn_packed_row_write_ff, for_bound_struct_param, typedef_dir_param_range, each in default and testflags (CMP_NOTEQUAL -> CMP_EQUAL, strict equal) | 0 |
| Surelog suite minus the four fenced tests, both modes | 1758 (879 tests) | 0 | 0 |
| sv-tests | 2346 | 0 | 0 (row for row identical to the control) |
| downstream (uhdm2rtlil plugin, EQUIV_MEM_GB=6, --jobs 2) | 1533 | 3 EQUIVALENT -> IDENTICAL: dyn_packed_row_write_ff, for_bound_struct_param, param_struct_field_partsel | 0 |

Sub-cluster rows that did not convert, and where each stops now:
- unpacked_elem_packed_row_select (tdel). It stops at a generate-for named_begin's cont_assign
  (`phase2_in` bit_select). The typedef element objects now compare equal.
- typedef_unpacked_array_elem_select and typedef_2d_unpacked_elem_select (tdel). Each stops at
  a parameter-initializer operation (`Seed` arithmetic; an op75 pattern), past the folded
  array bound.
- typaram_enum_port_two_statetypes (sp). This is the relay shape of case v09: a no-default
  parameter passed down as `#(P)`.
- partsel_param_bound, param_genscope_localparam_elem_override,
  genvar_param_slice_by_struct_array_member, and OverriddenTableSelect (Surelog suite). These
  have a default or an indexed actual, so they are not this law's shape.
- pkg_class_only, struct_member_elem_writes_update_range, typeparam_relay_member_range,
  func_packed_enum_array_reverse. These were in the implementer's 5A list and are untouched
  (package, $unit, interface and function scopes).

## Cases moved into the gate

tests/probe/v11u517repro/cases/{atk,tdel,sp}: 46 cases, each with a LAW file.
- atk: 13 cases under § modTdArrDimSymbolic517.
- tdel r_e01, r_e02, r_e06, f01, f02, f05, f06: § modTdElemElabCopy517 and
  § modTdElemDefClone517. r_e03 is the scalar control.
- tdel r_e07, i01 to i11 and i13: § utdVarFoldAtomElem517. i09 is the `logic` control.
- sp r_s01, r_s02, r_s05, r_s06, v02 to v07: § structNoDefOvPat517. r_s03 and v11 are the
  defaulted controls.

The r_ cases are the implementer's tools/probe/r11u517repro tdel and sp cases, moved here
because this pass lands their laws. All 46 read EQUAL on the final binary.
