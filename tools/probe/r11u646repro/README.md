# Pass 646 (r11u646repro): constants whose size differs from golden's, and packages that stand where golden has another object

Base 553e908d0, pins slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4.
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Implementer only: no independent verifier ran on this pass.

## Table by cause

| test (census head) | what differs first | where | view | cause | taken |
|---|---|---|---|---|---|
| s:CompoundAssignRhsAlias (8) | `vpiSize` of the literal `2` in `b=2` (golden 32, ours 64) | the function's definition listing, `f_add_b` & co. | both | a typed parameter's fold resizes the body literal its call returned uncopied | yes, § typedParamRetLitSize646 |
| s:CompoundAssignRhsAlias (8, next) | `INT:` / `UINT:` of `A_SUB`, `A_MUL`, `A_DIV` | the parameters' values | elaborated | `a -= b; return a;` hands back the copy `-=` labels INT (`+=` UINT) | yes, § seqCompoundRetKind646 |
| s:CompoundAssignRhsAlias (8, next) | `INT:28` / `UINT:28` | the folded sum of the ten parameters | elaborated | an `+` reading a parameter folded from a call to INT mints INT | yes, § callIntParamRead646 |
| s:PackedEnumArrayPattern (11) | the package's typedef list: golden's first object is the packed_array_typespec of `fmt_unit_types_t`, ours an empty `logic_typespec` | package `fp_pkg` | both | a package typedef of a packed array of an ENUM typedef is written as the struct/union one | yes, § pkgEnumArrayTdAgg646 |
| u:param_dyn_elem_select (11) | the same, `pdes_pkg::fmt_ut_t` | package | both | the same | yes, § pkgEnumArrayTdAgg646 |
| u:enum_funcsized_member_replication (11) | the same, `efm_pkg::ext_dec_lc_state_t` | package | both | the same | yes, § pkgEnumArrayTdAgg646 |
| s:PackedEnumArrayPattern, u:param_dyn_elem_select (next) | a range bound `NUM_FMT-1`: golden INT at the leading operand's span, ours UINT over the whole bound | the typedef's range | both | the operation-bound encoding of the aggregate-array range (struct elements too: EA/ea06, g2 struct cell) | no: struct and enum alike, no case converts with it alone |
| s:PackedEnumArrayPattern, u:param_dyn_elem_select (next) | the parameter typed by the typedef: golden a packed_array_typespec clone with its Typedef_alias, ours a logic clone | module parameters | both | a parameter typed by a package array-of-aggregate typedef (struct elements too: EA/ea17) | no: the parameter's VALUE (pattern) differs behind it too |
| u:default_pattern_enum_elem_rows (found by the content scan of the first gate) | a struct member typed `fmt_unit_types_t`: golden binds the typedef's packed_array listing, ours a fresh unnamed packed_array at the member | package `pack` | both | a struct member typed by a package array-of-aggregate typedef (struct elements too: EA/ea21) | yes, § pkgAggArrMemberListing646 |
| u:enum_funcsized_member_replication (next) | `INT:5` / `UINT:5` | a function-sized enum member | both | the fold kind of a ternary-bodied function (`vbits`) | no |
| s:CastStructMemberSize (8) | `vpiSize` of a range bound reading a struct parameter member `pt.LO` (golden 32 with the member's int typespec, ours 64) | elaborated range | elaborated | golden reuses the pattern member's own constant, deep-clones the elaborated pattern and a struct_typespec clone: three coupled effects | no |
| u:ibex_cs_registers (8) | `vpiSize` of a bound of `parameter logic [PMP_ADDR_MSB:0] PMPRstAddr[...]` (golden 32 with the package parameter's int typespec, ours 64 / a ref_obj) | ibex_cs_registers.sv:25 | elaborated | a packed bound reading a package parameter in an unpacked-array parameter; long tail ('{default} patterns) | no |

## Laws

### § pkgEnumArrayTdAgg646 (ParamEmit emitPackage; R11U646_PKGENUMARR_OFF)

Golden's rule: Surelog's compileTypespec named-type arm wraps a NAMED element
(struct, union or ENUM) of a packed array in a packed_array_typespec carrying
the packed range (CompileType.cpp:2303-2313). A package `typedef e_t [0:2]
arr_t;` with `e_t` an enum typedef is therefore listed like the struct one:
packed_array_typespec in the TOP package view only, the Typedef_alias twin,
the Elem ref to the shared enum typedef; every use (port, variable) binds that
listing. Ours wrote an empty logic_typespec in both views.

Clauses (CLAUSES): the element is an enum typedef (EA/ea01 against
EA/ea05_logicvec_port, a logic-vector element the law leaves); the element is
written bare (EA/ea01 against EA/ea18_self_qualified: the qualified spelling
gives golden an unlocated listing with its own enum clone, abstained; ea09,
ea19 too). A parameter typed by the typedef keeps the base's clone (residue
EA/ea03: golden's is a packed_array clone).

### § pkgAggArrMemberListing646 (ParamEmit emitPackage, after the typedef loop; R11U646_AGGMEMBER_OFF)

Golden's rule: a packed struct or union member typed by a package typedef
of a packed array of a named aggregate (struct, union or enum) is compiled
through the datatype map and binds the one packed_array_typespec the typedef
is, the listing of the TOP package view; the member's ref reads `(p::arr_t)`
at the typedef in the definition and in the elaborated struct alike. Ours
built a fresh unnamed packed_array at the member (the definition view
compiles the struct before the top view lists the array); the law rebinds
the member and erases the fresh tree. A qualified typedef of an earlier
package binds that package's listing (EA/ea25).

Clauses: an aggregate element (EA/ea20 enum, ea21 struct) against a
logic-vector element (residue ea23: the integral listing, other differences
on the base). Abstention: a multi-dimensional array (ea22: golden's listing
itself differs, the cause of ea07). Residue ea24 (a port of the struct type:
the base's `vpiNetType` on the port net, before this law's object).

### § typedParamRetLitSize646 (TaskFuncEmit Emu497 driver; R11U646_RETLITSIZE_OFF)

Golden's rule: evalFunc hands back the constant the return variable holds
without a copy for a non-logic return type (ExprEval.cpp:9109-9206), and for
`return 2;` or `b = 2; ... return b;` that constant is the body literal
itself; DesignElaboration sizes the parameter's value in place
(DesignElaboration.cpp:2891-2896, adjustSize without uniquify): a UINT
literal takes the declared type's width, its value masked. So the function's
definition listing shows the literal at the TYPED parameter's width; under a
logic-vector parameter the value keeps the typespec its store stamped.
Parameters of one scope resize it in declaration order: the last wins.

Clauses: typed parameter (RL/rl01 against rl02 untyped); the literal reaches
the return uncopied (rl01 against rl06 `b += 0` and rl04 `b + 0`); a parameter
fold, not a continuous assignment's (rl01 against rl15); a non-logic return
type (rl01 against rl19, evalFunc clones a logic return); the typespec under
a logic parameter (rl03 against r11u519's t04, a computed value); last
declared wins (rl09 against rl21). Abstentions: a package parameter (rl11,
golden moves the literal under the param_assign), a sized literal (rl08),
parameters of different scopes that disagree.

### § seqCompoundRetKind646 (ParamEmit constCallEncoding, constCallProducer63, SrlgFold; R11U646_SEQCOMPOUND_OFF)

Golden's rule: setValueInInstance copies the stored constant for `+= -= *=
/=` and labels the copy `+=` UINT, `-= *= /=` INT (ExprEval.cpp:8211-8235);
evalFunc hands that copy back. A straight-line body whose return reads what a
compound store left folds to that kind, typed or untyped parameter.

Clauses: the operator (SQ/sq_sub INT against sq_add UINT); straight-line code
(sq_sub against residue sq_sub_if: a store under `if` abstains). `|=` and
`%=` store the right operand itself (Surelog: the value is `b`): residue
SQ/sq_or, sk_mod (value differs).

### § callIntParamRead646 (ParamEmit analyzeParamEnc, ExprEmit isIntEncoded; R11U646_CALLINTREAD_OFF)

Golden's rule: ExprEval's vpiAddOp reads the operand constants' const type;
a module parameter folded from a user call to an INT constant makes an `+`
over it mint INT.

Clauses: the call folds to INT (CI/ci01 against ci02); the reader is an `+`
(ci01 against ci07 `|`, ci08 `<<`). Abstentions: overridden parameter (ci10),
package parameter (ci09), a negative value (ci12: the base prints the digits
unsigned), a range bound reading it (ci03, ci13: golden INT at the
parameter's width with an unlocated int_typespec).

## Grid coverage

The case tree (tests/probe/r11u646repro and tools/probe/r11u646repro/cases),
71 cells, both binaries against golden: golden differs from the base on 59,
this pass's binary reads STRICT_EQUAL on 35 of them; the 12 cells equal on
the base stay equal; 0 cells hold an object neither golden nor the base has
(idnew over every cell, the targets included), and no record that was equal
on the base differs in parent (`--parent 3`). Every case under
tests/probe/r11u646repro reads STRICT_EQUAL.

## Predicted movers (written before the gate)

- s:CompoundAssignRhsAlias /d and /t: CMP_NOTEQUAL to EQUAL.
- s:PackedEnumArrayPattern, u:param_dyn_elem_select,
  u:enum_funcsized_member_replication: stay open (content moves closer).
- u:default_pattern_enum_elem_rows /d and /t: stay open, content moves
  closer (the first gate's content scan found it; § pkgAggArrMemberListing646
  takes its first difference).
- no other suite row is predicted to move; any other mover is a row with an
  enum-array package typedef, a typed parameter folded from a body literal,
  a compound store in a folded function, or a sum over such a parameter.

## Residues

- EA: ea03 (parameter typed by the typedef), ea05 (logic-vector element,
  base), ea06 (operation bound), ea07 (2-D), ea09/ea18/ea19 (qualified
  element), ea11 (alias chain), ea17 (struct element parameter, base).
- EA (members): ea22 (2-D), ea23 (logic-vector element, base), ea24
  (struct port net type, base).
- RL: rl08 (sized literal), rl11 (package parameter), rl13 (generate-scope
  parameter: the base's func_call/typespec differences), rl20 (`|=`).
- SQ: sq_sub_if (non straight-line), sq_or, sk_mod (Surelog's value),
  sk_sub_shared_assign (`assign y = P` shares the value: r11u519's
  abstention leaves the parameter's typespec; sk_add on the base shows the
  same).
- CI: ci03, ci13 (bound), ci09 (package), ci12 (negative).

## Gate and content scan (final binary)

Stages probe, surelog, uhdm2rtlil: regressions=0 in each; conversions: the
two predicted rows (s:CompoundAssignRhsAlias /d and /t, CMP_NOTEQUAL to
CMP_EQUAL); 47 fresh probe rows of this pass, all EQUAL.

Content scan against the base's control sweep: 55 row pairs not
byte-equal. 45 are the checkout path (the pristine binary rerun on the
row's own command line reads STRICT_EQUAL to ours): 9 UVM rows of the
Surelog suite, 36 ibex/prim rows of uhdm2rtlil. The open rows this pass
moved, golden-vs-ours dump lines base then ours:
s:PackedEnumArrayPattern 1116 to 1096; u:param_dyn_elem_select 352 to 327;
u:enum_funcsized_member_replication 348 to 264;
u:default_pattern_enum_elem_rows (/d, /t) 2369 to 2319, its next
difference the ranges of its 2-D typedef listing (`[0:4][0:1]`, the cause of
residues EA ea07, ea22).
