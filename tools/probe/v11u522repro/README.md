# v11u522 — adversarial verification of r11u522 (eight laws on keyword / typedef cast folds and wide patterns): ACCEPT-WITH-FIX

Base 182147173 (v1.88 matrix, passes 494-520 and 518 landed); r11u522's patch (made against cf86e76e6) applied
cleanly. Pristine = the master's 182147173 binary; this tree's binary built in-tree (Release). Verdict = uhdm-cmp,
then uhdm-strictcmp. Direction: LHS / `<` = golden (Surelog v1.88), RHS / `>` = ours.

## Verdict

ACCEPT-WITH-FIX. Every number of tools/probe/r11u522repro/README.md reproduced at the new base. One break class
found and fixed (§ noArmCastOperand522); two residues the implementer named taken (§ structCastKeeps522,
§ bitTypedefCastArm522, which converts the package-typedef form; the module-typedef form moves to a typespec face).

## Fixes (all three under fixOn(522, ...); R11V522_OFF gives the unfixed pass back, md5 on 458 cells)

| law | switch | site | rule | break / residue it answers |
|---|---|---|---|---|
| § noArmCastOperand522 | R11V522_NOARMCAST_OFF | src/ExprEmit.cpp topTypeCastLitFolds522 and the `bit'` arm of § keywordCastArms522 | ExprEval reduces the cast operand first (ExprEval.cpp:5620-5621); a nested cast to byte / time / real / shortreal / realtime has no arm (:5715-5935), stays an operation, get_value() is invalid and the OUTER cast is kept | BREAK (pristine right, unfixed pass wrong) in a top module: `bit'(byte'(3))`, `bit'(real'(3))`, `bit'(time'(3))`, `int'(time'(3))`, `int'(shortreal'(3))`, `shortint'(real'(3))`, `integer'(real'(3))`, `logic'(real'(3))` (9 cells: K a16_nested_top__06 and N n01 n02 n03 n08 n09 n13 n30 n31; the unfixed pass folded them to a constant), and `int'(real'(3))` (K a15_real_top__03, wrong on another face in both, but the unfixed pass also lost the cast) |
| § structCastKeeps522 | R11V522_STRUCTCAST_OFF | src/ExprEmit.cpp tryFoldConst; src/ModuleEmit.cpp emitContAssigns (param / nested-cast road) | a struct_typespec / union_typespec target has no ExprEval arm: the operation stays, in a top module and a child instance, over a literal, an expression or a parameter | residue c12 (`s_t'(8'h5a)`): 12 cells wrong -> right (S s01 s02 s03 s05 s07 top/child, c12) |
| § bitTypedefCastArm522 | R11V522_BITTYPEDEF_OFF | src/ExprEmit.cpp (the `bit'` arm of § keywordCastArms522) | a named typedef of `bit` or a one-range `bit` vector is a bit_typespec: BIN:<operand&1>, size 1 (ExprEval.cpp:5728-5733) | residue c17 (`bv_t'(21)`): the package-typedef form converts (B b06 top/child); a module-local typedef keeps a typespec face (golden lists a dangling bit_typespec copy of the typedef) |

## Switch-off identity

- R11U522_OFF=1 on the fixed binary = the pristine 182147173 binary, md5, on all 458 grid cells (implementer's 36 +
  attack 422), 20 random probe cases and 20 random uhdm2rtlil rows both modes (38 databases, same work-directory
  path, old output deleted first; csv identical).
- Each implementer switch alone changes exactly the cells the implementer's README lists (TOPCAST c01 c03 c07 c09
  c14 c15 c16 c20; CASTLOGICARM c01 c07 c09 c14 c15 c16 c20; KWCASTARM c03 c11; STRUCTPATCAST c08; SIZECASTXZ c07;
  PATWIDEBIN w01 w02 w04 w05 w06 w08; OVREFWIDEBIN w08; REUSEORIG t01 t03 t06 t07 t08).
- R11V522_OFF=1 = the unfixed pass binary, md5, on all 458 cells.

## Attack grid (cells: pristine / unfixed pass / verified; R = STRICT_EQUAL, W = not)

| group | axis | cells | RRR | WRR | RWR (break, fixed) | WWR (residue taken) | WWW |
|---|---|---|---|---|---|---|---|
| implementer C/T/W | the pass's own cases | 36 | 9 | 15 | 0 | 1 (c12) | 11 |
| K | one assign each, split from 41 cases: every keyword cast (byte shortint int longint integer time bit logic reg signed unsigned real shortreal) on literals, parameters, expressions, signals; top and child; localparams, procedural code, generate if/for, packages, interfaces, parameter overrides, ANSI parameter defaults, net-decl assigns, typed LHS (time byte shortint bit int longint), signed / x / wide literals, logic / reg / typedef forms, size casts of 'x / 'z / '1, wide patterns, packed-table reuse, struct patterns | 304 | 103 | 57 | 1 | 0 | 143 |
| N | nested and mixed casts (42 expressions, top and child) | 84 | 19 | 21 | 8 | 0 | 36 |
| B | bit typedef casts (10 expressions, top and child) | 20 | 0 | 0 | 0 | 2 | 18 |
| S | struct / union / enum typedef casts (7 expressions, top and child) | 14 | 2 | 0 | 0 | 10 | 2 |

§ keywordCastArms522's behaviour change in child instances holds: `byte'(3)`, `time'(3)`, `byte'(2+5)`,
`time'(2+5)`, `byte'(8'hff)`, `time'(64'd10)`, `byte'(int'(3))` and the typed-LHS forms `time'(10)` / `byte'(3)`
are wrong -> right (the operation stays), and no child cell went right -> wrong. 99 cells that the law or the
fixes touch and that read STRICT_EQUAL moved to tests/probe/v11u522repro/cases/{K,N,B,S} with LAW files, plus a
copy of the implementer's c12 (S/c12_struct_target); check_probe on the verified binary: EQUAL 100 of 100, strict
equal 100. The not-equal N / B / S cells are kept in tools/probe/v11u522repro/cases.

## Residues (first differing object, golden first)

1. A signed based literal under an integral keyword (`int'(4'sb1010)`, `integer'(4'sb1010)`): golden UINT:10
   (get_value reads the raw bits), ours UINT:65530 (sign-extended). Child instances had it before this pass; the
   pass extends it to the top (the cell was CMP_FAIL before, the operation instead of the constant).
2. Nested casts that both binaries miss: `int'(byte'(3))`, `logic'(byte'(3))`, `int'(f(3))`, `bit'(f(3))`
   (top), `int'(P+1)` / `bit'(P)` / `bit'(3+4)` in a top module (the operation road), `bit'(1.0)`, `int'(2.7)`.
3. A module-local bit typedef cast (`bv_t'(21)`): the value is now right; golden also lists an orphan
   bit_typespec copy of the typedef (vpiTypedefAlias to itself).
4. A union typedef cast (`u_t'(8'h33)`): the operation now stays, as golden does; the next face is the union
   typespec's member listing.
5. Whole-case K cells (WWW 143) are faces this pass does not touch: localparam typespecs, real-port nets,
   parameter-port listings, interface instances, package parameters.

## Gate on the verified binary at 182147173, against the master's control rows at 182147173

| stage | rows | regressions | moved |
|---|---|---|---|
| probe | 34448 (34325 control + 24 r11u522 + 99 v11u522; the c12 copy run apart, EQUAL) | 0 | 0 of 34325; new 123 EQUAL strict equal |
| uhdm2rtlil, both modes | 3066 | 0 | 10, all predicted: CastLogic, StructParameterInitializedWithPatternAndReferenced, unbased_unsized, unbased_unsized_param d/t -> CMP_EQUAL; pattern_field_param_default d/t -> STRICT_NOTEQUAL (name) |
| surelog minus the fenced tests, both modes | 1758 | 0 | 4, all predicted: PatternAssignWide d/t -> CMP_EQUAL; PatternFieldParamDefault d/t -> STRICT_NOTEQUAL (name) |
| sv-tests | 2346 | 0 | 0 (generated/rsd/rsd.sv read TIMEOUT under load in the full run; alone it reads SURELOG_CRASH, as the control does) |
| downstream (uhdm2rtlil plugin) | 1533 | 0 | 1: StructParameterInitializedWithPatternAndReferenced EQUIVALENT -> IDENTICAL |
