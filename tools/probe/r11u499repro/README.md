# r11u499 — § untypedOvLitSize499, § baselessEnumInt32_499: an untyped parameter's sized override keeps the literal's size; a base-less enum is 32 bits

Base 83a9790fa (v1.88 matrix, passes 494 to 497 landed). Target: the v1.88 cluster "a constant
whose golden carries a vpiSize or a vpiDecompile ours lacks, or a different folded value".
No independent verifier has run on this pass yet.

## Census (control sweep /tmp/int497, first uhdm-cmp difference)

All 2215 NOT_EQUAL probe cases and every CMP_NOTEQUAL surelog / uhdm2rtlil row (fenced tests
excluded by word boundary). Rows whose head is a `constant` and whose first differing line is
`vpiDecompile`, `vpiSize` or the value: 425 probe, 50 surelog (25 tests x 2 modes), 112
uhdm2rtlil (56 tests x 2 modes). Added to the probe cluster: the 36 other NOT_EQUAL probe cases
that declare a base-less enum (`enum {`), 461 probe cases in all.

The heads split into many Surelog rules (shape = golden vs ours on the head constant):

| shape | rows | Surelog / UHDM source | this pass |
|---|---|---|---|
| vpiSize literal width vs default width (58>31, 8>32) on an override row | 8 | ae342a3504 | § untypedOvLitSize499 |
| base-less enum width (vpiSize 32 missing, `$bits` 40 vs 8, 32 vs 0) | 37 | 38c8083796 / UHDM 81a92ac | § baselessEnumInt32_499 |
| `$bits(<type param>)` under an override folds (`DEPTH = 1 << $bits(id_t)`: golden UINT:4 size 32, ours the operation or UINT:1) | 55 | 84bc612985, 50948bba62, c9e457ab0c (not decoded) | residue |
| function / constant-function folds (`UINT` vs `HEX`, xor, loop, local unpacked array) | ~40 | UHDM 3a17780, 7c42de4, ea28f45, 3e54aa9 (not decoded) | residue |
| unbased unsized `'0` / `'X` read (golden `64'b0...` or `32'b0...`, ours `'0` size -1) | ~40 | UHDM 15463e0 / f680f99 family (not decoded) | residue |
| wildcard digits (`8'b00001x10` vs `4'b1x10`, 4>1) | ~20 | UHDM 81a92ac items 1-3 (not decoded) | residue |
| signed literal (`1'b1` vs `-1`, `4'b1010` vs `-6`) | ~20 | f5b4881cad (not decoded) | residue |
| others (wdims range constant, size casts, struct pattern members) | rest | several | residue |

## Law 1 — § untypedOvLitSize499 (switch R11U499_UNTYPEDOV_OFF)

Surelog ae342a3504 "NetlistElaboration: an untyped parameter's sized override keeps the
literal's size". `NetlistElaboration::elab_parameters_`, the last step over every instance row
(third_party/Surelog/src/DesignCompile/NetlistElaboration.cpp:716-752): when the row is
`VpiOverriden`, its lhs parameter has a typespec, its Rhs is a constant, the module's
`Parameter` has no node type (`:728`, `getNodeType()` = the child of `Data_type_or_implicit`,
CompileHelper.cpp:3946: no data type, no packed dimension, no signing) and the constant's
decompile reads `<digits>'...` with digits > 0, `c->VpiSize(litSize)` (`:747`); otherwise the
v1.87 `adjustSize` to the default's typespec.

Implementation: emitParameters (src/ParamEmit.cpp, beside the `VpiOverriden(true)` write)
records each elaborated row of an untyped parameter (not package, function, or import copy);
`drainUnsizedBasedRhs106` (after the § 427 drains, the last writer of param_assign Rhs sizes)
applies the rule. Ours already wrote the literal's size where the override was the literal
itself (`.P(8'h12)`); the law fixes the paths that re-ran the v1.87 adjustSize: a source
localparam typed packed-2D (`logic [1:0][3:0] M = 8'h12`), a parameter read in the child body
(`localparam Q = P`, `~A`), a generate reader, an interface instance. Abstains: the
constant shared with another owner (parent not the row).

## Law 2 — § baselessEnumInt32_499 (switch R11U499_ENUM32_OFF)

Surelog 38c8083796 bumps UHDM to 81a92ac: `ExprEval::size` of an `enum_typespec` with no
`Base_typespec` is 32 (IEEE 1800-2017 6.19),
third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:1576-1585; v1.87 left it 0. Every
model of that zero now reads one helper, `srlgBaselessEnumBits499()` (src/EmitHelpers.h):
§ r10fsv3 S5 `slPackedWidth`, § pkgBitsTypeEnumZero459 `srlgZeroEnumBits459`,
§ enumNoBaseTypespecZeroBits28 `srlgEnumZeroBits28` (src/ExprEmit.cpp), and through
`slPackedWidth` § impEnumParamRefNoSize409, which no longer fires (the enum's 32 is the type's
width). Switched off, the v1.87 zero returns.

## Grid (cases/US, cases/EN; LHS golden v1.88, pristine 83a9790fa vs final)

| case | shape | pristine | final |
|---|---|---|---|
| us01_lit, us02_lp, us09_wide, us11-us16, us18-us22 | direct sized literal / unsized / typed / signed / unbased / ordered / body param / 2-bit default | EQUAL | EQUAL |
| us03_unsized, us04_ranged, us05_signed, us06_int, us07_unbased | controls (law abstains) | EQUAL | EQUAL |
| us10_derived | `localparam Q = P` reads the overridden P | NOT_EQUAL (P size 32, golden 8) | EQUAL |
| us17_genread | generate reader of `P` (the commit's own shape) | NOT_EQUAL (size 4, golden 12) | EQUAL |
| us08_expr | override `4'h1 + 4'h2` | NOT_EQUAL | NOT_EQUAL (residue) |
| en01_bits_mod, en07_bits_var, en08_unpacked_struct, en11_packed_var, en13_unpacked_var | `$bits` of a base-less enum (type, var, unpacked struct, packed and unpacked arrays) | NOT_EQUAL | EQUAL |
| en03_pkg_enum_param | imported package `parameter e_t P` (vpiSize 32) | NOT_EQUAL | EQUAL |
| en09_param_chain | `N = $bits(s_t)`, `M = (N+7)/8` | NOT_EQUAL | EQUAL |
| en05_based_ctl, en10_mod_enum_param | controls | EQUAL | EQUAL |
| en02, en04, en06, en12, en14 | residues (below) | NOT_EQUAL | NOT_EQUAL |

Moved cases: tests/probe/r11u499repro/cases/US (21), tests/probe/r11u499repro/cases/EN (9);
the residues stay in tools/probe/r11u499repro/cases. `R11U499_OFF=1` on the final binary is
byte-identical to the pristine binary on all 36 grid cases.

## Movers (final binary /tmp/r499s/b1.bin vs control /tmp/int497)

Predicted before building: law 1 a01_untyped_from2d, v4_shape80, nn04, vn18, surelog
UntypedParamOverrideSize, uhdm2rtlil untyped_param_override_width; law 2 the r11u409 EN rows,
pe08_baseless, vj04, vs02, vs05, the 13 r11u459 BE rows, r11u461 pb05 pb06 rx05, r11u462 sb_be14
sb_be20 sb_be21, v11u459 vb08 vb17 vb23, r10uvm95 g95_a0_head, surelog BitsOfBaselessEnum.

Measured:

- probe cluster (461): 42 NOT_EQUAL -> EQUAL (all strict equal), 0 away, 419 stay. Law 1:
  r11v131repro/ovr/a01_untyped_from2d, r10v80repro/v4_shape80, r11u491repro/cases/NN/nn04,
  v11u489repro/cases/VN/vn18, r11u427repro/cases/XO/xo25 (not predicted: an INTERFACE
  instance's untyped `P = 1'b0` overridden by `4'b1x01`; same rule). Law 2: r11u409 EN en01 en02
  en03 en05 en06 en07 en10 en12, pe08_baseless, vj04, vs02, vs05, r11u459 BE be01 be03 be05 be06
  be09-be14 be17 be20 be21 be24, r11u461 pb05 pb06 rx05, r11u462 sb_be14 sb_be20 sb_be21,
  v11u459 vb08 vb17 vb23, r10buvm28repro/g28_a0_head and v11u487repro/cases/VV/vv01 (not
  predicted by name; both base-less enum `$bits` rows). Predicted but not moved:
  r10uvm95repro/g95_a0_head (still NOT_EQUAL, next head elsewhere).
- surelog (25 tests x 2 modes): BitsOfBaselessEnum, UntypedParamOverrideSize CMP_NOTEQUAL ->
  CMP_EQUAL both modes; 46 rows unchanged. Every other surelog test that declares a
  base-less enum (AnonEnumRanged, FuncStructVal, InterfaceModPort, ParamCast,
  SimpleConstraint, SVSwitch, both modes): status unchanged; FuncStructVal's first divergence
  unchanged.
- uhdm2rtlil (56 x 2): untyped_param_override_width CMP_NOTEQUAL -> CMP_EQUAL both modes; 110
  unchanged. The 7 other base-less enum tests (EnumFirst, EnumFirstInInitial, enum_values,
  genscope_enum_const, jeras_union, simple_enum, typedef_packed_enum_array): CMP_EQUAL, unchanged.
- boundary: 300 random probe cases outside the cluster, 0 moved, 300 of 300 databases
  byte-identical ON vs `R11U499_OFF=1` on the same binary.

The v1.87 baselines (results/) have no row for the moved v1.88-only tests; the moved probe cases
are back at their v1.87 baseline status.

## Residues (first differing object, LHS golden)

- en02_pkg_struct_zero, en06_bits_struct, en14_struct_packed_arr: the package parameter read in a
  module (`assign o = p::P`): golden substitutes a constant parented at the cont_assign with no
  ref_typespec, ours keeps `ref_obj (p::P)` (en02) or adds a ref_typespec to the int typespec
  (en06, en14). Seen with the enum width right; not decoded.
- en04_packed_arr: `$bits(e_t [3:0])` as a DATA TYPE argument: golden UINT:4 (each element
  counted 1 bit), ours 128 (pristine 0). The `$bits(v)` of a variable of the same type is 128 in
  golden (en11), so the data-type argument's typespec drops the enum; not decoded.
- en12_packed_td: `$bits(a_t)`, `typedef e_t [3:0] a_t`: golden keeps the `sys_func_call`
  unfolded, ours folds (pristine 0, final 128).
- us08_expr: override `4'h1 + 4'h2`: golden `UINT:3` size 32, ours `INT:3` size -1; the law
  abstains (decompile `3`), the face is the folded expression's encoding.
- The other 419 probe rows of the cluster and 46 + 110 corpus rows: the families in the census
  table above. The largest single family is the `$bits(<type parameter>)` fold under an
  override (55 probe rows, r11u107 / r11u110 / v11u110 / v11u93b107 grids, uhdm2rtlil
  type_param_override_elem_sel): golden folds `DEPTH = (1 << $bits(id_t))` to `UINT:4` on the
  elaborated row; ours keeps the operation (tpElemRebind laws), with the typespec parents of the
  rebound type moving too.
