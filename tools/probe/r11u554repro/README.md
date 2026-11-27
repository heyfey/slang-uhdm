# r11u554 — four laws on relayed struct parameters, ranged package size casts, package-parameter select names and enum-array bounds (implementer pass 554)

Base 6b3ca26c2 (v1.88 matrix, pass 551 landed). Census census553 ranks 2-10
(first divergences read on the pristine binary through each row's own
command). No independent verifier ran yet.

LHS = golden (Surelog v1.88), RHS = ours, in every note below.

## Laws

| law | switch | Surelog / UHDM source | rule | abstains |
|---|---|---|---|---|
| `§ structOvRefChain554` | `R11U554_OVREFCHAIN_OFF` | DesignElaboration.cpp:2163 (the actual compiled in the parent instance), CompileExpression.cpp:1189 and ModuleInstance.cpp:74 (the parent's complex value answered), NetlistElaboration.cpp:593-610 (kept under the "Don't reduce" arm) | an override of a struct-typed parameter by a bare reference to a struct parameter whose value is ITSELF a reference to a struct parameter (a relay: `mid #(.C(L))` then `leaf #(.C(C))`; a default `P = DEF` relayed by `#(P)`) lists the op75 the chain ends in, at this hop's reading reference; in a generate-block instance at the span of the referenced parameter's own value (partsel_param_bound `mid_i` 72:14). Site: src/ParamEmit.cpp, the struct-override arm (`structOvPat`) beside § pkgQualOvrPatInitSpan268 | a chain through a non-struct parameter, a chain that ends in anything but a pattern (a function-built constant keeps § elabOvRefAsmBinConst) |
| `§ pkgRangedCastSize554` | `R11U554_PKGRANGEDCAST_OFF` | CompileHelper.cpp:4376-4400 (`adjustSize` re-sizes to `Bits(ts)`) | in the elaborated package listing a RANGED untyped parameter folded from a size cast (`localparam [w-1:0] A = (w)'('h8)`) is sized at the range width (20), not the 32 every other elaborated package cast constant carries. Site: src/ParamEmit.cpp, `pkgElabSizeCast9` | the unranged form (ca10, stays 32), a module's import copy |
| `§ pkgParamSelIdxComputedName554` | `R11U554_PKGSELNAME_OFF` | UHDM templates/BaseClass.cpp:100-150 (`ComputeFullName`, used by the generated `VpiFullName()` getter when no name is stored) | a reference inside the index of a select of a PACKAGE parameter that is parented at the parameter (the whole right side of an assignment: `assign o = p::T[i]`) is named from that parent chain: `p::T::i`, through an operation `p::T::p::T::i` (uhdm2rtlil pkg_param_elem_select `sbox_pkg::SBOX4::idx_dyn`). Site: src/UhdmExporter.cpp, a post-pass after § cloneAliasTopTarget19 | a select that is an operation's operand (ps02, golden parents it at the operation and keeps `work@dut.i`), a select not parented at a package parameter |
| `§ enumArrVarSymBound554` | `R11U554_ENUMARRBOUND_OFF` | the definition view keeps the bound unreduced | a function-local or return packed array of an enum (`e_t [N-1:0] r`) copied its typespec's range bounds as constants; a symbolic bound (`N-1`) was read as a constant and came out as a value-less vpiNullConst (vpiOpType 11 read as vpiConstType). Golden keeps the operation, its references named on the variable (`work@dut.f.r.N`). Site: src/TypeEmit.cpp, `makeEnumArrayVar` | a bound tree holding anything but operations, references and constants |

No per-pass state (src/law/LawState.h unchanged).

## Grid (pristine 6b3ca26c2 -> this binary, cmp/strict)

| grid | cases | moved | unchanged controls | residues (both binaries) |
|---|---|---|---|---|
| sr (struct relay) | 6 | sr01 sr03 sr06 sr07 NE/NE -> EQ/EQ | sr04 (package pattern named by the first actual) EQ/EQ | sr02 NE/NE |
| ca (package size casts) | 11 | ca09 ca11 NE/NE -> EQ/EQ; ca01 ca02 ca06 ca08 head moved past the package listing | ca05 ca07 ca10 EQ/EQ | ca01-ca04 ca06 ca08 NE/NE |
| ps (package-parameter select names) | 6 | ps01 ps03 ps05 EQ/NE -> EQ/EQ | ps02 ps04 ps06 EQ/EQ | - |
| fe (enum packed array in a function) | 4 | fe01 fe03 fe04 NE/NE -> EQ/EQ | fe02 (logic rows) EQ/EQ | - |
| md (multidimensional gen-scope localparam) | 4 | - | - | md01-md04 NE/NE |
| tb (typedef bound under a struct member) | 5 | - | tb04 EQ/EQ | tb01-tb03 tb05 NE/NE |

Moved cases (EQUAL on this binary, worktree check_probe 18 of 18):
tests/probe/r11u554repro/cases/{ca,fe,ps,sr} with LAW files. Residues stay in
tools/probe/r11u554repro/cases. `grid.sh BIN OUT CASE...` reruns any of them.

## Rows

Predicted by name before measuring: typaram_enum_port_two_statetypes d/t,
partsel_param_bound d/t (§ structOvRefChain554), WildcardCastFold d/t and
param_packed_2d_elem_select_int_typespec d/t (§ pkgRangedCastSize554),
pkg_param_elem_select d/t (§ pkgParamSelIdxComputedName554),
func_packed_enum_array_reverse d/t (§ enumArrVarSymBound554).

Measured (harness `--filter`: the targets plus 60 random CMP_EQUAL uhdm2rtlil
tests, 40 random CMP_EQUAL Surelog-suite tests, both modes; 300 random probe
cases; 40 random sv-tests rows; compared with the control /tmp/int551):

| stage | rows | moved |
|---|---|---|
| uhdm2rtlil | 130 | 8 toward golden: func_packed_enum_array_reverse d/t, partsel_param_bound d/t, typaram_enum_port_two_statetypes d/t CMP_NOTEQUAL -> CMP_EQUAL; pkg_param_elem_select d/t STRICT_NOTEQUAL -> CMP_EQUAL (strict equal) |
| Surelog suite | 84 | 0 (WildcardCastFold d/t: head moved from the package listing's size to `top`'s import copy of `UCODE`: golden a BIN `00001000????????????` constant, ours the vpiCastOp) |
| probe | 300 | 0 |
| sv-tests | 40 | 0 |

param_packed_2d_elem_select_int_typespec d/t also stays CMP_NOTEQUAL: the head
moved to the `int_typespec` of `parameter [els_p-1:0][19:0] base_addr_p`
(golden range bound `els_p-1` an operation, ours folded). OverriddenTableSelect
was not addressed. Rows moving away: 0. Downstream was not run (database rows
only, GOLDEN_EQUIVALENCE.md §2.8).

## Residues (first differing object, LHS golden / RHS ours)

- sr02 (the relay's second hop in a generate block): `ref_typespec (work@dut.m)`
  under the pattern operand constant `8` at 16:29 / RHS null — golden types the
  copied operand constants in that hop.
- ca01 ca02 ca06 ca08 (`import p::*`, the module reads `A`): the module's
  definition-view import copy, golden a folded constant / ours the cast
  operation; ca03 the unsized literal's decompile (`'h8` / `20'h8`); ca04 the
  module localparam's elaborated range bound (constant / `ref_obj work@dut.A.w`).
- md02-md04: a multidimensional packed localparam with a concatenation
  initializer in a generate block keeps the reordered concatenation (op 33,
  vpiReordered) in golden's elaborated gen-scope param_assign; ours folds it
  in emitGenScopes' NON-literal-init arm (src/ModuleEmit.cpp, the
  `cv.isInteger()` fold) at a wrong size (8 for 16 bits) with a nameless
  logic_typespec. md01 (module scope): the cont_assign Rhs, golden constant /
  ours `ref_obj work@dut.T`. Census rank 2 param_genscope_localparam_elem_override
  is this shape.
- tb01-tb03 tb05: a typedef used as a struct member's type. Golden's elaborated
  module lists the MEMBER's copy of the typedef (vpiParent the typespec_member)
  and keeps its range bound unreduced (`W-1`, reference `work@dut.e_t.a.t_t.W`;
  `K.w-1` a hier_path for a struct parameter); ours lists a second copy and
  folds both. Census rank 2 bits_cfg_struct, struct_member_elem_writes_update_range
  and struct_member_typeparam_array are this shape.

## Reproduce

    tools/probe/r11u554repro/grid.sh <bin> <out> tools/probe/r11u554repro/cases/*/* tests/probe/r11u554repro/cases/*/*
