# r11u586repro — census head "both sides write a constant and its vpiSize differs"

Implementer of pass 586. Matrix slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71. Base: the
pushed head 66e14838e plus the verified patches of passes 585 and 583. Direction in every diff:
LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours. EQUAL = uhdm-cmp equal and STRICT_EQUAL;
STRICT_NE = uhdm-cmp equal, strict differs; NOT_EQUAL = uhdm-cmp differs.

No independent verifier ran on this pass when this README was written.

## The five target tests: constant, producer, size, cluster

| test | constant (first divergence) | producer, golden | producer, ours | golden / ours size | cluster |
|---|---|---|---|---|---|
| ParamDefaultRefsComplexOverride | `child #(.AW($clog2(...)))`: the overridden AW's param_assign Rhs | the override actual reduced by ExprEval (`$clog2` -> UINT size 64), then adjustSize to the default literal's int_typespec | the unsized INT arm of the untyped-override encoder (a call is not a "bare decimal" actual) | UINT:13 32 / INT:13 -1 | C, law 1 |
| struct_array_param_pattern | `key_sel: key_sel_e'('0)` in a package struct-array pattern | ExprEval's vpiCastOp enum_typespec arm: the operand's value, unmasked, size 64 | § patMemberSizeCastDef: UINT at the cast's own width | 64 / 3 | D, law 3 |
| CastStructMemberSize | range bound `pt.LO` (a member of a struct parameter) | the struct pattern's member constant itself (line 7:49), sized to the member type `int` with its int_typespec | a folded constant, size 64, no typespec | 32 / 64 | A' (not taken) |
| ibex_cs_registers | `parameter logic [PMP_ADDR_MSB:0] PMPRstAddr[...]`, bound reading a wildcard-imported package `int unsigned` parameter | the package parameter's value sized to its type with a copy of its int_typespec (vpiInstance package) | a folded constant, size 64, no typespec (the non-array twin writes a ref_obj) | 32 / 64 | A (not taken) |
| CompoundAssignRhsAlias | `b = 2` in a constant function `f_*_b` (returns b) | the literal object is the function's return VALUE; evaluating the call in a localparam initializer sizes it IN PLACE to 32 and gives it the variable's typespec | the literal as written, 64 | 32 / 64 | B (not taken) |

## Law 1 — § ovSysCallSimpleValue586 (R11U586_OVSYSCALL_OFF), src/ParamEmit.cpp

The rule of golden. Surelog reduces a parameter override actual with `compileExpression(Reduce::Yes)`
and keeps the reduced constant's value (DesignElaboration.cpp:2317-2344, `fromVpiValue`); the
param_assign Rhs is then sized by adjustSize with the parameter's own typespec (the int_typespec
of a plain literal default; none for an expression or a decimal-based default). A system call
reduces in UHDM's ExprEval (templates/ExprEval.cpp:6336-6488) to: `$clog2` `$bits` `$size` `$high`
`$low` `$left` `$right` a fresh UINT size 64; `$unsigned(x)` x's own constant (a UINT for a bare
decimal operand); `$signed(x)` of a UINT an INT of x's size (64). A UINT takes the path a bare
decimal actual already takes (the default literal's width, value masked; 64 without a typespec);
an INT is sized the same way and never masked. Our encoder (§ castOvSimpleValue532's host, the
`bareDecOv8` classifier) knew literals, operators and casts; every call fell to the unsized INT.

| clause (code) | class | evidence (case paths; tests = tests/probe/r11u586repro/cases, tools = tools/probe/r11u586repro/cases) |
|---|---|---|
| the actual is a call to `$clog2 $bits $size $high $low $left $right` -> UINT | B | tests OV/v02_clog2 (`$clog2(8192)`, golden UINT:13 32) vs tools OV/v06_countones (`$countones(13)`, golden keeps the sys_func_call); tools OV/v59_increment (`$increment`) alike |
| `$unsigned(x)` with x a bare-decimal literal / operator / UINT call -> UINT | B | tests OV/v03_unsigned (`$unsigned(13)`, UINT) vs tools OV/v08_unsigned_based (`$unsigned(4'd13)`, golden INT: the operand's encoding) |
| `$signed(x)`, same x -> INT | B | tests OV/v03_unsigned (UINT:13) vs tests OV/v04_signed (INT:13), one token |
| the INT is not masked | B | tests OV/v35_unsigned_def1 (`$unsigned(13)` over `1'b1`: UINT:1 size 1) vs tests OV/v31_signed_def1 (`$signed(13)`: INT:13 size 1) |
| the INT without a typespec is size 64 | B | tests OV/v32_signed_defexpr (default `16*2`: INT 64) vs tests OV/v04_signed (default `32`: INT 32) |
| the INT needs a default initializer | not measured | no cell; without one the code keeps the pristine unsized INT |
| x a based literal: abstain | A | tools OV/v08 v33 v34 (`$unsigned(4'd13)`: golden INT at the default's width, 4 without a typespec), tools OV/v45_signed_based (`$signed(4'd13)`: golden INT:13, slang's value is -3) |
| x a parameter: abstain | A | tools OV/v50_unsigned_par (golden UINT:8192 32), OV/v51_signed_par (golden INT:8192 32): the law would be right there; the reduce of a parameter's value is not modelled |
| unchanged host clauses (named and ordered actuals; a defparam is not this path) | B | tests OV/v55_clog2_ordered (ordered, acts); tools OV/v56_clog2_defparam (defparam: bytes identical on both binaries) |

Grid OV (71 cells, generator mkgrid_ov.py: calls, operands, default widths 0/1/8/31/32/33/63/64/65/100/128,
signed and decimal-based defaults, expression defaults, typed and ranged parameters, ordered,
defparam) and CL (10 cells, the target's shape). Judged on the overridden row itself:

| pristine -> patched | cells |
|---|---|
| wrong -> right (the law acts; 53 by law 1, v29 v64 by law 2 alone) | 55 |
| right -> right (untouched controls: literals, operators, casts, typed parameters) | 17 |
| wrong -> wrong, untouched (abstentions v08 v33 v34 v45 v50 v51; not folded by golden v06 v59) | 8 |
| wrong -> wrong, acted | 1: OV/v28_clog2_wide_val `$clog2(1 << 40)` — encoding and size are golden's (UINT, 4), the VALUE differs (golden 40 masked to 8 from 64-bit arithmetic, slang's `1 << 40` is 32-bit: 0) |
| right -> wrong | 0 |

Coverage: of the 60 cells where golden writes a reduced system-call value through adjustSize, the law
reproduces 53 (v28 the value; v50 v51 v45 v08 v33 v34 the abstentions). Cells where the law acts and
golden writes another encoding or size: 0.

## Law 2 — § ovDefaultWideWidth586 (R11U586_OVDEFWIDE_OFF), src/ParamEmit.cpp

Moves a boundary of the same host (the bare-decimal override path, whose width test stopped at 64
bits): adjustSize sizes the override to the default literal's width at any width.

| clause | class | evidence |
|---|---|---|
| the default literal is wider than 64 bits | B | tests OV/v49_lit_def64 (`64'h1`, UINT:13 64, right on both) vs tests OV/v29_lit_def65 (`65'h1`, golden 65, pristine 64) |

Cells: v29 (65), v64 (128) with a literal actual, v21 (65), v65 (100) with `$clog2`, v62 (`$signed`, 65):
5 of 5 reproduced.

## Law 3 — § patMemberCastEvalTable586 (R11U586_PATCASTEVAL_OFF), src/ExprEmit.cpp

The rule of golden. A struct-pattern member written as a cast, in a package parameter's definition
listing, is the constant UHDM's ExprEval vpiCastOp arm writes for the cast's TARGET typespec
(templates/ExprEval.cpp:5713-5951): int / longint UINT size 64, integer UINT 32, shortint UINT 16,
bit BIN of bit 0 size 1, logic UINT size 1, an enum UINT of the operand's value unmasked at size
64; a size cast or a vector typedef the cast's own width (already ours, § patMemberSizeCastDef);
byte has no arm (the cast survives). Ours wrote the keyword casts as BIN at the MEMBER width (§ the
type-cast arm, right only where the widths agree) and an enum cast at the enum's width, masked.

| clause (code) | class | evidence |
|---|---|---|
| a named cast to an enum -> UINT 64, operand value unmasked | B | tests EC/e21_m4_logictd (`t3'('0)`, logic typedef: size 3) vs tests EC/e22_m4_enum (`key_sel_e'('0)`: 64); values: tests EC/e27 (`'(9)` UINT:9), e34 (`'1` UINT:1), e38 (`-1` UINT:18446744073709551615) |
| keyword `int'` / `longint'` -> 64, `integer'` -> 32, `shortint'` -> 16, `logic'` -> UINT 1 | B | tests EC/e25_m4_int (64) vs EC/e28_m4_shortint (16) vs EC/e32_m4_integer (32) vs EC/e31_m4_longint (64) vs EC/e33_m4_logic (1), one keyword apart, member `logic [3:0]` |
| `bit'` -> BIN size 1 | B (def listing) | tools EC/e29_m4_bit: the package listings now golden's; stays NOT_EQUAL on the top module's copy (golden BIN, ours UINT: another site) |
| `byte'` abstains | A | tools EC/e30_m4_byte (golden keeps the cast operation) |
| a signed negative cast value abstains | not measured | no cell; pristine bytes |
| the member width does not matter | B | tests EC/e22_m4_enum (member 4 bits) and EC/e23_menum_enum (member typed key_sel_e, 3 bits): both 64 |

An unbased unsized operand is one bit to ExprEval (`key_sel_e'('1)` UINT:1, where slang fills `'1`
to the cast's width): tests EC/e34_m4_enum_fill1, EC/e06_enum_fill1.

Grid EC (30 cells): pristine -> patched: wrong -> EQUAL 10, wrong -> STRICT_NE 5 (e06 e27 e34 e38 e39:
the package listings right; the top module's elaborated copy keeps the member-width value where
golden keeps the cast's unmasked value at the member's size: another site, ParamEmit's member
fold), wrong -> wrong 6 (e24 positional pattern: golden folds, ours keeps the operation; e29 `bit'`:
the top module's copy is UINT where golden is BIN; e30 the `byte'` abstention; e36 an enum-name
operand: the topPackages copy at 4; e37 a parameter operand: other views; e13 an unrelated typespec
name), right -> right 9, right -> wrong 0. Coverage in the package definition listing (the site of
the law): of the 19 cells where golden writes the table's constant there, the law writes it in 19;
e30 (`byte'`) is the abstention; cells where the law acts and golden writes another constant: 0.

## Where the laws fire (on/off scan, onoff.py)

The patched binary run twice per row (as is and with `R11U586_OFF=1`) and once more with the
pristine base binary, over the whole probe set (before this pass's cases were added) and both
suites in both modes, fence-filtered: 44357 rows, 44353 identical, 4 DIFF, 0 OFFDIFF (the
switched-off bytes equal the pristine bytes on every row). The DIFF rows:
ParamDefaultRefsComplexOverride default and testflags (§ ovSysCallSimpleValue586; CMP_EQUAL),
struct_array_param_pattern default and testflags (§ patMemberCastEvalTable586, `key_sel_e'('0)`;
stays CMP_NOTEQUAL, the first divergence moves to the topPackages array pattern). No probe case
and no other suite row changes bytes. sv-tests: the gate's stage five ran with `R11U586_TRACE`
set (see the report). The scan ran the binary before the `'1` operand refinement of law 3; the
refinement only touches an enum cast of an unbased unsized operand, which the scan found nowhere
(the only firing row casts `'0`).

Predicted movers: ParamDefaultRefsComplexOverride default and testflags CMP_NOTEQUAL -> CMP_EQUAL;
struct_array_param_pattern default and testflags: bytes change, status stays CMP_NOTEQUAL; the
fresh cases of tests/probe/r11u586repro (93: 88 EQUAL, 5 STRICT_NE); nothing else.

## Clusters not taken (residues; the next pass starts here)

- A (ibex_cs_registers): a range bound in a PARAMETER's type (`parameter logic [W:0] P`) that reads a
  wildcard-imported package parameter. Grid tools RB: r02 (scalar parameter: golden a constant
  UINT:33 size 32 with a ref to a copy of the package int_typespec, ours a ref_obj `work@dut.P.W`),
  r03 (the ibex shape, an unpacked-array parameter: ours folds at 64 without typespec), r06 (untyped
  package parameter), r07 (a body localparam), r08 (`int`); right already: r01 (a module-local W),
  r04 (`pk::W` qualified), r05 (a net's range). The producer is the parameter-type range under a
  wildcard import; the law would be: the bound folds to the package parameter's value at its type's
  width with a typespec copy carrying vpiInstance = the package.
- A' (CastStructMemberSize): a range bound that is a member of a struct-typed parameter (`pt.LO`):
  golden uses the pattern element's own constant (span line 7, size 32, member int_typespec).
  Neighbour of § patElemMemberReadTs583. Other layers in the test: the string_typespec parents of
  the tagged pattern (tagged_pattern vs ref_typespec), the typespec order of the elaborated nets.
- B (CompoundAssignRhsAlias): constant-function evaluation aliases the returned variable's value
  object. Grid tools FN: f01 (`int b; b = 2; return b;` called by a localparam: golden sizes the body
  literal to 32 and points its typespec at b's typespec), f04 (`logic [7:0] b`, return int: size 32,
  typespec b's logic_typespec), f05 (return type `logic [7:0]`: no in-place change), f06 (`return
  b + 0`: no change), f03 / f07 (not called in a constant context: no change), f10 (`return 2`),
  f11 (`f = b`), f13 (`int b = 2`), f14 (a based literal: the localparam's cont_assign sharing
  changes). Every cell also differs in the order and parent of the int_typespecs and in which
  typespec the localparam's folded Rhs references (golden the function's, ours the parameter's):
  several layers, one producer (UHDM evalFunc).
- D, after law 3: struct_array_param_pattern's next divergence is the package's ELABORATED listing of
  an array-of-struct pattern (golden folds `key_sel_e'('0)` to UINT:0 64, ours keeps the cast
  operation); EC/e24 (a positional pattern) is the same in a smaller shape.
- C, after law 1: ParamDefaultRefsComplexOverride converts. CL/c06 (`integer'(13)` actual: golden 32,
  ours 64) is a cast actual's own residue (§ castOvSimpleValue532).

## Files

- mkgrid_ov.py: writes grid OV (all 71 cells; the cells that judge EQUAL or STRICT_NE live under
  tests/probe/r11u586repro/cases/OV, the rest here under cases/OV).
- onoff.py: the on/off scan (from tools/probe/r11u577repro/onoff.py, switches of this pass).
- cases/: the residues (CL, EC, OV, FN, RB).
