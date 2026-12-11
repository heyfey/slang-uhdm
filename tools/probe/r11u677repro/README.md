# Pass 677 (r11u677repro) — implementer

Base 46fcbb4ef. Grids: `cases/P` (ports), `cases/T` (a module parameter read
off a package parameter), `cases/W` (multi-dimensional untyped parameters and
wildcard concatenation overrides). The strictly EQUAL cells are under
`tests/probe/r11u677repro/cases/` (each with a `LAW` file); the residues stay
here. Clauses: `CLAUSES`. Grid runner: `grid.sh OUT PRISTINE PATCHED CASE...`.
LHS / golden = Surelog v1.96; RHS = ours. No independent verifier has run on
this pass yet.

## Table by cause

Key distance = object keys golden and ours do not share (idlist, as
`near673/rank.txt`); verdicts with collection on.

| cause | law (switch) | target | before (default / testflags) | after (default / testflags) |
|---|---|---|---|---|
| an empty slot of a non-ANSI port list is a nameless port | `§ nullPortSlot677` (`R11U677_NULLPORT_OFF`) | PortRepeatedEmpty | CMP_NOTEQUAL 9 keys / CMP_NOTEQUAL 9 keys | STRICT_EQUAL 0 / STRICT_EQUAL 0 |
| a name listed twice: one net, a second port with the carried direction | `§ repeatedPortSecond677` (`R11U677_REPEATPORT_OFF`) | PortRepeatedEmpty | (same row) | (same row) |
| an untyped parameter read off a package parameter whose value is a size cast carries the int_typespec | `§ pkgRefCastReferentTyped677` (`R11U677_PKGREFCASTTS_OFF`) | ParamTypespec | CMP_NOTEQUAL 16 keys / CMP_NOTEQUAL 14 keys | STRICT_EQUAL (10 / 8 keys, all in objects collection drops) |
| its elaborated decimal value is sized 32 | `§ pkgRefUntypedElabInt677` (`R11U677_PKGREFELABSZ_OFF`) | ParamTypespec | (same row) | (same row) |
| its int_typespec ranges [w-1:0] when the referent's value is a based literal | `§ pkgRefUntypedBasedRange677` (`R11U677_PKGREFRANGE_OFF`) | none of the nine (grid T) | | |
| a multi-dimensional untyped parameter: one range per dimension, span of the first | `§ untypedMultiDimRanges677` (`R11U677_MULTIDIMRANGES_OFF`) | WildcardConcatExtend | CMP_NOTEQUAL 15 keys / CMP_NOTEQUAL 15 keys | STRICT_EQUAL 0 / STRICT_EQUAL 0 |
| a concatenation override with x / z / ? digits folds to its binary image | `§ wildConcatOvImage677` (`R11U677_WILDCONCATOV_OFF`) | WildcardConcatExtend | (same row) | (same row) |

Not taken (unchanged by this pass; causes as passes 672 / 673 named them):
ClassScopedClassTypedef (10 keys), ClassScopedTypedefMember (18):
golden renames the target object of `typedef CLS::T alias` in three forms
by kind (pass 672's grid ca), not decoded here. struct_member_typeparam_array
(18), typeparam_relay_member_range (22), MultiDimParamFuncCall (23: a
function-call parameter's bit_typespec location and the elaborated
constants of a generate arm), instance_array_port_slice (25: golden's
spurious `NUMWAYS` net, pass 662's ground): not reached in this pass.

## The laws

**§ nullPortSlot677** (ModuleEmit.cpp, the definition, top and child port
writers; helpers `emptyPortSlot677`, `carriedPortDir677` in EmitHelpers.h).
slang gives an empty non-ANSI slot a null PortSymbol (EmptyNonAnsiPort).
Golden lists it in a MODULE as a nameless port located at the token ending
the slot (zero width), with no LowConn, typedef or HighConn; its direction is
the one carried from the port before it (inout for a first slot). A child
instance lists it only when connected by position. An interface lists none.
Abstains on `.*` (golden BAD_SYMBOL), `.x()` and an interface port before
the slot (`carriedPortDir677` answers 0).

**§ repeatedPortSecond677** (EmitHelpers.h `repeatedPort677`,
`collectNetOrder`; ModuleEmit.cpp port writers and the ref_module stub).
`module m(a, a)`: golden has one net at the first listing; the second port
carries the direction of the port before it (q03 input against q11 inout),
in the definition with no LowConn and no typedef, in the top and child views
with its LowConn on the one net and no typedef. A child connected by name
lists the first port object again in its place (q14); a ref_module stub
connected by name does not list it.

**§ pkgRefCastReferentTyped677** (ParamEmit.cpp `modPkgRefIntTs9`). The
base excepted a referent whose initializer is a CastExpression from the
untyped parameter's int_typespec (a v1.9x rule); on v1.96 golden types it as
it does a plain referent (t32 against t29, t33 nested casts).

**§ pkgRefUntypedElabInt677** (ParamEmit.cpp, after modPkgRefIntTsRhs9).
The folded Rhs constant of that param_assign in the ELABORATED view, when its
value is decimal (UINT / INT), is sized 32 whatever the referent's width
(t29 `logic [7:0] A = 1`, t19 40 bits, t34 an operation, t32 / t33 casts;
t30: a 16-bit reader does not resize it). A based value keeps its size (t27).
Abstains when the referent is a sized decimal literal (`3'd5`): golden keeps
3 with no reader (t25) and takes the reader's width with one (t21, t31), as
the base does.

**§ pkgRefUntypedBasedRange677** (ParamEmit.cpp makeParamTs, beside
wildCastTsImpliedRange659). When the referent's initializer is a sized
binary / octal / hex literal, the untyped parameter's int_typespec carries
the implied [w-1:0], w the parameter's width (t27 [2:0], t23 [7:0] for
`logic [7:0] A = 3'h1`, t26 binary), as a based-literal default does; none
for decimal (t29, t25). Abstains on a concatenation referent (t17 / t24:
golden ranges it, but the package constant differs for another cause).

**§ untypedMultiDimRanges677** (ParamEmit.cpp makeParamTs). An untyped
parameter `parameter [A:B][C:D] P` carries one range per packed dimension,
each built as the first (its own span and bounds, the element type's fixed
range), and its int_typespec spans the first dimension only (golden w09,
w32 three dimensions, w05 symbolic bounds, w06 in a package). The base wrote
the first range alone and spanned every dimension.

**§ wildConcatOvImage677** (ParamEmit.cpp, the override writer before the
constant is attached; helper `wildConcatImage677`). An override actual that
is a concatenation / replication of sized literals carrying x / z / ? digits
folds to BIN:<image>, vpiBinaryConst. Each literal's digits as written
(x, z, ? kept apart: w18), hex four bits a digit with its leading zeros
stripped, fitted to the literal's size (padded with an unknown msb digit,
else 0: w15, w13), concatenated (w23 replication), then zero-padded to the
parameter's width when shorter, never trimmed (w24 keeps 000000001??? into
[7:0]). Decompile `<len>'b<image>`; size the parameter's width unless the
image's significant digits are more (w24 8, w26 12). A concatenation with no
unknown digit keeps the base output (w20). slang carries the unknown bits
and the plain arms rendered "z" / UINT:0.

## Residues

- P e12 (interface with an empty slot), e19 (`.*`), e20 (`.x()`), e21
  (interface port before the slot): unchanged from the base or moved toward
  golden (e19); not equal for other causes.
- T t01, t02, t05, t08, t13, t15, t20, t22, t31 (a reading `assign o = P`
  off a typed referent: golden binds the reading constant to a fresh
  unlocated logic_typespec of the referent's type, ours to P's
  int_typespec); t17, t24, t28 (concatenation referent: golden types the
  package constant with an unlocated logic_typespec); t18, t21, t25 (sized
  decimal referent, another cause). Every one of them is no further from
  golden than on the base.
- W w01, w03, w04, w07, w08, w33 (a based default of a multi-dimensional
  parameter: golden types its constant with an unlocated logic_typespec of
  the first dimension), w28-w31 (`'0` default fill). Each moved toward golden
  (the ranges); the remainder is that other cause.
- ParamTypespec: 10 / 8 keys remain in objects collection drops (two
  integer_typespec copies' order, the `$bits` argument constant's parent);
  strictcmp reads the row equal.

## Predicted movers

PortRepeatedEmpty, ParamTypespec and WildcardConcatExtend reach STRICT_EQUAL
in both modes. Content may move (toward golden) in open rows with an
untyped multi-dimensional parameter, a wildcard concatenation override, an
empty or repeated non-ANSI port, or an untyped parameter defaulted to a
package parameter.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary,
exit 0:

- probe: EQUAL=47873 NOT_EQUAL=623 SLANG_FAIL=1 STRICT_NOTEQUAL=2314;
  regressions=0 conversions=0 changes=0 only-fresh=73 (this pass's 73
  cases, all EQUAL).
- surelog: regressions=0 conversions=6 changes=0: PortRepeatedEmpty,
  ParamTypespec, WildcardConcatExtend, both modes, CMP_NOTEQUAL ->
  CMP_EQUAL (strict: equal), as predicted.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.

Content scan against the base's control sweep: 51 NOT_EQUAL and 2
STRICT_NOTEQUAL pairs besides the 73 new cases. Six are the converted rows.
Rerun with the base binary on each row's own command line, every other pair
but one reads STRICT_EQUAL (the checkout path in a `__FILE__` string: the
UVM rows, ApbSlave, the ibex rows, prim_lfsr_perm). The one open row this
pass moved: uhdm2rtlil param_packed_2d_elem_select_int_typespec (both
modes, `parameter [els_p-1:0][19:0] base_addr_p = '0`), by
§ untypedMultiDimRanges677: span of the first dimension and the second
range, as golden; 16 -> 10 keys from golden, no object neither golden nor
the base has; the remainder is the `'0` fill (W w28-w31's cause).
