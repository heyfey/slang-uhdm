# Pass 680 (r11u680repro): what golden keeps and folds in patterns and packed bounds

Implementer pass. No independent verifier has run on this pass yet (the
campaign's verifier follows). Base bc693d8d9 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `-` / golden = Surelog;
RHS / `+` = ours. "d" is the default mode (`--single-unit`), "t" the
testflags mode (`--single-unit --nobuiltin`); every row had the same cause
in both.

## Table by cause

| Test (u = uhdm2rtlil) | What differs | Where, view | Cause | Taken |
|---|---|---|---|---|
| func_param_table_wrapper_override (u) | the element range `W-1` of the instance's unpacked-array parameter: golden keeps the operation, ours a folded constant | elaborated parameter's Rhs pattern array_typespec | Surelog compiles a module's parameter declaration with Reduce::No; the elaborated copies are clones of it, so every listing keeps the bound as written. Law 431 covered a module-parameter read outside the Rhs listing only | **yes**, § modParamArrElemBoundAsWritten680 |
| yosys_issue_6120_default_assignment_pattern (u) | (1) `assign m = '{default: ...}` onto an unpacked array: golden keeps the tagged_pattern, ours the bare value; (2) `logic [1:0][7:0] ini = '{default: 8'hA5}`: golden's elaborated variable has the pattern as vpiExpr, ours none | elaborated cont_assign; elaborated variable | (1) the writer's `flattenPatternAssignments` flattens only against a packed target, and `defaultPatternAssignment` resizes a first `default:` constant to 32 bits; (2) the elaborated variable keeps a keyed pattern as it keeps a positional one | **yes**, § unpackedCaPatternKeepsTags680 and § packedVarKeyedPatInit680 |
| yosys_issue_4318_package_param_cross_ref (u) | three folds: a package function body's `my_const::MY_CONST` becomes an unparented constant; cont_assign `a`'s constant is typed by the function's return int_typespec; `b` reads INT:5 const type 7 | package function body, elaborated cont_assigns | Surelog's evaluator folds through the package function call; not decoded to a rule | no |
| packed_param_ascending_inner_select (u) | `P[1]` folded by golden to 1'b1 with a logic_typespec of range [1:65535] | elaborated select | a Surelog evaluator quirk on an ascending inner select; not decoded | no |
| port_default_pattern_unpacked_array (u) | golden folds the elaborated high conn of an unpacked port given a `default:` pattern to one constant `<w>'d<v>` (v = all-ones when the value is nonzero, else 0) at the pattern's span; also a generate-scope ref_obj named by the pattern's text | elaborated port high conn | measured on grid PD (p01-p10, p13, p15-p17 fold; int elements p11 kept; a packed port p18 already equal; a positional pattern gives 8'd108, rule unknown; struct, byte, integer and scalar elements p21-p24 differ again; p19/p20 Surelog segfaults). The positional and per-type rules are not found | no (named, grid kept as residues PD) |
| func_const_table_packed_elem_select (u) | package typedef `rand_perm_t` copies per use (`logic_typespec 'rand_perm_t'` under the parameter, ranges, ref_typespecs) against ours shared; folded int_typespecs | package typedef clones | the package-typedef clone laws (111, 215) do not reach a packed parameter's 2-D typedef; not decoded | no |
| enum_funcsized_member_replication (u) | enum typespec and its constants missing in the replication operands; the `{N{X}}` replication constants parented to the operation (golden) against the param_assign (ours) | replication of an enum in an always_comb | the enum sized by a package function's result; not decoded | no |
| unpacked_elem_packed_row_select, packed_func_formal_elem_width, elem_copy_field_write_alias (u) | long tails: parents of part selects in a generate block, typedef copies, folded parameter values | several | not decoded in this pass | no |

## Laws

### § modParamArrElemBoundAsWritten680 (R11U680_ELEMBOUNDWRITTEN_OFF)

Site: `src/ParamEmit.cpp`, `makeUnpackedArrayParamTs` (the element bound
builder `mkb9`), after law 431. Rule: an unpacked-array parameter declared
in a module keeps its element's packed bound as written in every listing
(the definition, the elaborated parameter, the elaborated Rhs pattern's
array_typespec), whatever the bound reads (`8-1`, `2*4-1`, `(8-1)`,
`$clog2(256)-1`, `3'd7`, a ternary, a `$unit` parameter, a module
parameter). Abstains on a bound that reads a package parameter (golden
substitutes its value typed by its typespec) and on a `$bits` operand.

### § unpackedCaPatternKeepsTags680 (R11U680_UNPCAPATTAGS_OFF)

Site: `src/ModuleEmit.cpp`, the top-view cont_assign emission (before the
Rhs `emitExpr`, using law 639's keep-tags flag). Rule: the elaborated
module-scope cont_assign of a keyed pattern onto an unpacked-array variable
keeps its tagged_patterns as the definition writes them (the value's parent
is the tagged_pattern, the key's typespec the ref_typespec); a constant
`default:` value standing first in the pattern is resized to 32 bits by the
writer's `defaultPatternAssignment` (CompileHelper.cpp 3553-3725): an
unsized value takes size 32 (`'1` becomes UINT 4294967295), a value wider
than 32 is cut to 32, a narrower sized one is kept; a default after an index
key is left as written. Abstains on an enum value (golden folds it), a struct
element, and an array net or unpacked output port target (golden shares the
definition's cell there).

### § packedVarKeyedPatInit680 (R11U680_PKVARKEYPAT_OFF)

Site: `src/ModuleEmit.cpp`, the elaborated variable-init chain, beside the
positional-pattern arm. Rule: an elaborated packed-array variable
initialised by a keyed pattern whose values are all literals keeps the
pattern (op75 with its tagged_patterns) as vpiExpr, every constant
unparented. Abstains on a parameter value (golden folds it).

## Grid coverage (both modes, 284 cells on the frozen final binary)

Grids under tests/probe/r11u680repro/cases (equal) and
tools/probe/r11u680repro/cases (residues): UP, UB, UH, UI, UE (bounds of
unpacked-array parameters: forms, homes, inits, element types), DQ (pattern
cont_assigns), DI (keyed variable inits), DP (the 670 grid's pattern cells),
PD (port defaults), HI (header imports). Generate-for of three iterations,
generate-if, child instances once and twice, sized and unsized literals are
in every grid.

- cells where golden differs from the base: 238
- cells the final binary reads STRICT_EQUAL that the base did not: 118
- cells STRICT_EQUAL on the base that are not on the final binary: 0
- cells with an object neither golden nor the base has (idnew): 0
- switch-off identity: `R11U680_OFF=1` reproduces the pristine binary's
  bytes on all 284 cells.

## Residues

| Cause | Cells |
|---|---|
| bound reads a package parameter (abstention) | UB b12, b13; UH h09, h14, h15 |
| `$bits` in the bound (abstention) | UB b17 |
| generate-block localparam (another site) | UH h06, h07 |
| `$unit` home listing | UH h10 |
| bound kept, cell differs elsewhere: element constants not resized to an overridden width, vpiSigned of a signed element, the port typespec listing's order, a user function's fold typespecs, an interface instance | UH h03, h08; UB b05, b11, b14, b16; UE e02 |
| the element's second packed dimension not built | UE e03 |
| unpacked init forms (concatenation, default, replication, another parameter, keyed) | UI i01-i05 |
| non-pattern unpacked parameter | UP u09 |
| enum value in a kept tag (abstention) | DQ q35 |
| struct element (abstention) | DQ q06, q31; DI v07 |
| array net / output port target (abstention) | DQ q14, q18 |
| positional, nested, typed, ternary, element-of-2-D pattern; unpacked struct target | DQ q02, q16, q17, q19, q22, q24 |
| parameter value in a keyed init (abstention); int variable | DI v15, v08 |
| port default folds (rule not found) | PD p01, p11, p12, p14, p18 |

## Predicted movers (written before the gate)

- uhdm2rtlil: func_param_table_wrapper_override (d, t) and
  yosys_issue_6120_default_assignment_pattern (d, t) to EQUAL.
- surelog: none predicted.
- probe: the new cases under tests/probe/r11u680repro.

## Gate (probe surelog uhdm2rtlil, frozen final binary)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=66` (the 66 new
  cases, every one EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=4`: func_param_table_wrapper_override
  d/t and yosys_issue_6120_default_assignment_pattern d/t, CMP_NOTEQUAL to
  CMP_EQUAL (both STRICT_EQUAL), as predicted. No other mover.

## Content scan (against the control sweep of bc693d8d9)

115 pairs moved in content: 66 are the new probe cases, 4 the conversions.
The other 45 (ibex_* and prim_lfsr_perm in uhdm2rtlil, MiniAmiq, Scoreboard,
SeqDriver, SimpleUVM, ApbSlave and Tnoc in surelog, both modes, and one
probe row read RAW_STRICT_EQUAL) were rerun with the pristine binary on the
row's own command line in this checkout: every one reads STRICT_EQUAL to
this pass's database (Tnoc byte-identical; too large for the re-expanded
walk). The control's difference is its checkout path, not content: this pass
moved no open row.
