# Pass 807 (r11u807repro): two uhdm2rtlil tests of the v2.3 matrix

Implementer's record. Direction everywhere: LHS, `<`, `-`, golden = Surelog
v2.3; RHS, `>`, `+` = ours.

## Step 0 (written before any source edit)

Measured on the base binary (the build of 6439672172) against the cached
goldens of the harness, both modes of the uhdm2rtlil stage (default:
`--single-unit`; testflags: `--single-unit --nobuiltin`). Dump line counts
after the checkout path in `file:` is reduced to its base name (golden /
ours); the two modes read the same counts and the same first difference.

| Test | Mode | Verdict | -golden / +ours |
|---|---|---|---|
| yosys_issue_6406_sv_casts | default, testflags | CMP NOT_EQUAL | 444 / 192 |
| param_unpacked_struct_array_default | default, testflags | CMP NOT_EQUAL | 627 / 82 |

1. **yosys_issue_6406_sv_casts.** First difference: the ELABORATED
   continuous assignment `assign add_cast_parameters = W'(5) + W'(P);`
   (dut.sv:45, `localparam int unsigned W = 8`, `localparam int P = 255`,
   8-bit target): golden keeps the add operation (op 24) with its two cast
   operations; ours folds it to `UINT:4` at 8 bits. The second and last
   reached difference is the same at dut.sv:46,
   `assign subtract_mixed_widths = 8'(3) - W'(5);` (golden the sub
   operation, ours `INT:-2`). Every other difference is in the
   weaklyReferenced tail (typespecs the kept casts leave there). Shape: an
   add or a subtraction of two size casts of constants whose exact result
   does not fit the operands' width (5 + 255 = 260 on 8 bits; 3 - 5 < 0).
   Moved by **Surelog v2.3**: Surelog v1.96 folds both (the release
   exporter reads uhdm-cmp EQUAL against v1.96 on the test, and v1.96's
   elaborated Rhs at dut.sv:45 is `UINT:4` at 8 bits). The change is UHDM
   fbe32cc (#1272, "do not fold a sized unsigned +, - or * whose result
   overflows its width"), `sizedUnsignedFoldOverflows` in
   third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:4734 and its
   three calls in the vpiAddOp, vpiSubOp and vpiMultOp arms of `reduceExpr`
   (:5052, :5275, :5315). slang v12.3 is not involved. The law of ours that
   reproduces v1.96's fold is the module-scope elaborated continuous
   assignment fold of src/ModuleEmit.cpp (`tryFoldConst(ae.right())` when
   no keep clause set `paramConcat`), with the value written by
   § caCastLeafFold629; the new keep clause stands beside § caRealCondKeeps631
   and § unvaluedTableSelKeeps733 at that site.
2. **param_unpacked_struct_array_default.** A test uhdm2rtlil v0.71.5
   added; not equal on the released matrix either (release exporter against
   Surelog v1.96: uhdm-cmp NOT_EQUAL, 972 dump lines). First difference:
   the definition view's `param_assign` of `localparam s_t DEF = '{a: 8'hA5,
   b: 4'h3};` (dut.sv:9): golden's Rhs operation carries a vpiTypespec
   (a ref_typespec to `s_t`) and its operands are the member VALUES as bare
   constants (the keys dropped); ours keeps the two tagged_patterns with
   their string_typespec keys and no typespec on the operation. Next:
   golden's `'{default: DEF}` (TBL, dut.sv:10) holds a tagged_pattern whose
   pattern is DEF's reduced operation (golden shares the struct value as
   ONE element, UHDM fe378b7 #1263 "the default of an array pattern is an
   element, not a member", Surelog v2.0+), ours a ref_obj `DEF`; the
   elaborated view follows (golden's TBL is the default operation, ours an
   array_expr). Shape: a struct-typed localparam initialised by a keyed
   pattern and read as the `default:` of an unpacked-array-of-struct
   parameter pattern. Nearest laws: the struct-parameter pattern folds of
   pass 522 (§ structPatParamCastFolds522, ModuleEmit.cpp) and the
   pattern-operand reduce of pass 730 (§ pkgPosPatOperandReduce730,
   § pkgDefaultEnumReduce730), whose boundary is a package / enum-array
   operand: neither reaches a module localparam's struct pattern read by an
   array `default:`.

Order of work as the brief sets it: 1, then 2; stop after three laws.

## Verdict

One law, `§ sizedFoldOverflowKeeps807`; yosys_issue_6406_sv_casts reads
EQUAL in both modes on the patched binary (uhdm-cmp equal, STRICT_EQUAL
1086 objects default, 996 testflags; no object key above golden's and the
base's count). param_unpacked_struct_array_default is not taken (decode
below). No independent verifier has run yet.

## § sizedFoldOverflowKeeps807 (R11U807_OVFKEEP_OFF, or R11U807_OFF)

Site: `emitContAssigns` (src/ModuleEmit.cpp), the elaborated module-scope
continuous assignment, a keep clause beside § caRealCondKeeps631 and
§ unvaluedTableSelKeeps733 that stops the general fold (`tryFoldConst`).

Surelog v2.3 (UHDM fbe32cc, #1272): the vpiAddOp, vpiSubOp and vpiMultOp
arms of `ExprEval::reduceExpr` (templates/ExprEval.cpp:5052, :5275, :5315)
call `sizedUnsignedFoldOverflows` (:4734): when both REDUCED operands are
constants of type vpiBinaryConst, vpiHexConst, vpiOctConst or
vpiUIntConst, of size 1..63, without an x / z digit, and the exact result
is negative or at least 2^max(size0, size1), no constant is minted; the
reduce fails up the tree and writeCont_assign keeps the operation. The x / z
test is `VpiValue().find_first_of("xXzZ")` on the whole value string, and a
hex constant's string is `HEX:<digits>`: the `X` of `HEX` makes every hex
constant read as unknown, so a hex operand never keeps (golden folds
`8'hff + 8'h01` to UINT:0, o03). v1.96 folded every such operation.

What the law reads: each `+`, `-`, `*` node of the right side, walking
through binary and unary operators, explicit casts and concatenations;
both operands' encodings are § caFoldEnc27's (a based literal its written
base and size, a parameter its initializer literal's type at the declared
width, a size cast § caCastLeafFold629's UINT at the cast width or INT for
a literal-width cast of a signed parameter, a concatenation BIN at its
width, `~` UINT at the operand's size, an add UINT or INT at the larger
size, a subtraction or product INT); the values are the int64 machine's
(`genTernInt64Eval22`, the cast leaf on), and a `~x` operand is the
vpiBitNegOp arm's `~v` masked to the operand's size. A node whose two
operands are BIN, OCT or UINT of size 1..63 and whose exact result is
negative or does not fit keeps the whole right side.

Clauses (tools/probe/r11u807repro/CLAUSES has the same lines):

| Clause | Kind | Evidence (golden: kept / folded) |
|---|---|---|
| the exact result does not fit the wider operand's size | B | O o01_bin_add_ovf / o02_bin_add_fit |
| a negative difference keeps | B | O o07_bin_sub_neg / o08_bin_sub_fit |
| a product is read the same way | B | O o09_bin_mul_ovf / o10_bin_mul_fit |
| the width is the wider operand's | B | O o14_narrow_add_ovf (`4'b1111 + 4'b0001`) / o13_mixw_add_fit (`4'b1111 + 8'b00000001`) |
| the operator is `+`, `-`, `*` | B | O o01 / o47_bin_shl (`<<` folds) |
| binary and octal qualify, hex does not | B | O o01 / o03_hex_add_ovf |
| a DEC operand does not qualify | B | O o04_oct_add_ovf / o05_dec_add_ovf |
| both operands qualify | B | O o01 / o35_hex_bin |
| size below 64 | B | O o45_oct63_ovf / o46_oct64_ovf |
| a size cast is UINT at its width | B | C c01_wcast_wcastp (`W'(5) + W'(P)`) / c05_wcast_wcast (`W'(5) + W'(3)`) |
| a literal-width cast of a signed parameter is INT | B | C c09_uparam_cast (`int unsigned P`) / c08_sgnparam_cast (`int P`) |
| a parameter takes its initializer literal's type | B | O o16_param_add_ovf (`A = 8'b11111111`) / o49_param_hex (`A = 8'hff`) |
| an overridden parameter is read at the instance's value | B | O o41_param_default / o42_param_override_fit (`#(.A(8'b00000000))`) |
| an override takes its own literal's type | B | O o41_param_default / o43_param_override_dec (`#(.A(8'd1))`, same value) |
| a concatenation operand is BIN at its width | B | O o15_concat_add_ovf / o53_concat_add_fit |
| a `~` operand is negated and masked | B | O o17_bneg_add_ovf / o38_bneg_add_fit |
| a node under another operator keeps the whole side | B | O o18_nested_or / o52_nested_or_fit |
| a node under an explicit cast keeps the whole side | B | O o31_cast_of_ovf / o51_cast_of_fit |
| a node inside a concatenation keeps the whole side | B | O o33_concat_operand / o50_concat_operand_fit |
| an overflow inside a `?:` operand | A | O o32_tern_arm (golden installs the selected arm's kept add; fit twin o56_tern_arm_fit equal) |
| a generate scope's continuous assignment | A | O o20_genif, o21_genfor (golden keeps; fit twin o55_genif_fit equal) |
| a parameter initializer | A | O o22_param_init (golden keeps the add in the param_assign; its fit twin o57 is not equal on the base either) |

Cases: tests/probe/r11u807repro/cases/O (47) and cases/C (9), each EQUAL
(uhdm-cmp equal, STRICT_EQUAL) on the final binary in the parse view and
the elaborated view (`-elabuhdm` / `--elabuhdm`). 23 convert (c01 c04 c09,
o01 o04 o07 o09 o11 o14 o15 o16 o17 o18 o23 o26 o29 o31 o33 o34 o40 o41
o44 o45: among them a 16-bit target, a one-bit sum, signed binary
literals, a three-operand chain, a child module in a generate-for of three
instances, an overridden parameter); the other 33 are equal on both
binaries and byte-identical (the folded side of each pair, and o24
always_comb, o25 a port actual, o30 a select Lhs, o36 an INT operand, o37
a product that fits, o39 an interface, o55 / o56 the fit twins of the
abstentions). Residues
(tools/probe/r11u807repro/cases/O, byte-identical to the base): o20 o21 o22
o32 (abstentions above), o54_xz_digit (`8'b1111111x + 8'b00000001`: golden
UINT:128, the base keeps the operation; older, the helper skips an x digit
and the law does not fire), o57_param_init_fit (an older parameter
typespec difference).

Coverage: of the 27 cells where golden keeps an overflowing operation, the
law reproduces 23; it abstains on o20, o21, o22 and o32.

Every cell in both views: exit 0, Surelog log free of `ERR:` / `SNT:`.
Objects (idlist23, key = type, name, parent type and name): no cell has a
key above both golden's and the base's count, except O o29_signed_bin, both
views: two parentless `int_typespec` (the ref_typespecs of the two kept
`8'sb` constants), 4 against golden's 2 and the base's 2; they stand in the
weaklyReferenced tail (unreached; the reached objects are STRICT_EQUAL).
With `R11U807_OFF` and with `R11U807_OVFKEEP_OFF` the binary writes the
base's bytes on all 50 cells of the first grid in both views.

Held-out neighbours, both views (1922 runs, the probe directories of the
laws at the site: r11u629repro v11u629repro r11u630repro v11u630repro
r11u631repro r11u578repro v11u578repro r11u733repro r11u27repro
r11u25repro r11u785repro v11u785repro): 954 of 961 byte-identical to the
base in each view; the 7 others convert toward golden (NOT_EQUAL on the
base, STRICT_EQUAL patched, both views): tests/probe/r11u629repro/cases/CF
add_wp_o7, add_wp_o15, child_sub, sub_nn_o7, sub_nw_o7, sub_ww_o7 (the
629 grid's `W'(5) + W'(P)` and `8'(3) - W'(5)` shapes, left equal by the
pin move) and tests/probe/r11u27repro/grid/Pp06_bin_Mp.

No older law is edited: the base's fold is the module-scope general fold
(and § caCastLeafFold629's value); v1.96's behaviour stays under the switch.

## Predicted movers (written before the gate)

- uhdm2rtlil: yosys_issue_6406_sv_casts converts in default and testflags;
  no other row moves.
- probe: the 56 cases of tests/probe/r11u807repro enter EQUAL (only-fresh);
  conversions: the 7 neighbours above; no regression.
- surelog and svtests: no conversion and no regression expected; a row can
  move only where a module-scope continuous assignment's whole right side
  is a constant `+` / `-` / `*` of binary, octal or unsigned-decimal-cast
  operands narrower than 64 bits whose result overflows.

## Gate (stages probe, surelog, uhdm2rtlil, svtests on the final binary)

Exit 0. probe `regressions=0 conversions=7 changes=0 only-fresh=56`
(r11u27repro/grid/Pp06_bin_Mp and the six r11u629repro/cases/CF cases
named above, NOT_EQUAL -> EQUAL); surelog `regressions=0 conversions=0
changes=0`; uhdm2rtlil `regressions=0 conversions=2 changes=0`
(yosys_issue_6406_sv_casts default and testflags, CMP_NOTEQUAL ->
CMP_EQUAL); svtests `regressions=0 conversions=0 changes=0`. As predicted.
The downstream stage was not run.

Content scan against the base's control sweep: 65 rows moved, the 56 new
cases (ONLY_SWEEP), the 7 probe conversions and the two converted
uhdm2rtlil rows; no open row moved. Two pairs read RAW_STRICT_EQUAL (the
same two pass 805 recorded: r11u123canon arms/t07_nested_struct_dag16 and
sv-tests generated/tnoc).

## Not taken: param_unpacked_struct_array_default

Decoded on cells tools/probe/r11u807repro/cases/D (residues, not equal on
both binaries): d01_def_only (`localparam s_t DEF = '{a: 8'hA5, b: 4'h3};`
alone) is EQUAL on the base; d02_tbl_default adds
`localparam s_t TBL [3] = '{default: DEF};` and golden then (a) rewrites
DEF's definition-view param_assign Rhs into the positional form (operands
the member values, the keys dropped) with a vpiTypespec ref_typespec to
`s_t` that has no parent and no full name, (b) gives TBL's `default:`
tagged_pattern a pattern that is a second copy of DEF's reduced operation,
parented at DEF's param_assign, whose ref_typespec has a parent, and (c)
keeps TBL's elaborated Rhs as the assignment-pattern operation with that
copy where ours writes an array_expr of three constants. Surelog v1.96 does
otherwise (release exporter against v1.96 on d02: NOT_EQUAL, 720 lines):
the `default:` of an unpacked-array pattern is an element since UHDM
fe378b7 (#1263, `flattenPatternAssignments`, ExprEval.cpp:1046-1135). At
least three laws (a), (b), (c), plus TBL2's index key; next hypothesis: (a)
and (b) are one side effect of the flatten of TBL's pattern, which reduces
the DEF operand in place (pair d01 / d02).
