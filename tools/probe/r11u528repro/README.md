# r11u528: census at 5da6720e2, and the vpiInstance of a package table's element typespec (Surelog v1.88)

Implementer pass. The census was run at 5da6720e2. The laws were then rebased onto c9d570ba6 (passes
525 and 526 landed) and measured there; the pristine binary is /tmp/pris_c9d570ba6.bin and the control
is /tmp/int525. No independent verifier has run on this pass yet, and no full tests/sweep.sh run was
made (the master gates at landing). Direction everywhere: LHS / `-` / golden = Surelog v1.88; RHS /
`+` = ours.

## Census

[census.md](census.md) holds the census. It covers 723 rows and 366 tests (Surelog 146 CMP_NOTEQUAL +
19 STRICT_NOTEQUAL, uhdm2rtlil 498 + 60, fenced names dropped), with 197 heads ranked, a column for the
passes that claimed each head, the rows passes 525 and 526 moved, the rank-1 faces and the rank-6
decode.

The largest head, rank 1 (`ref_typespec <null> under constant`, 51 rows, 27 tests), has six faces that
passes 497-521 left. Its largest uniform face (A, 10 rows) spans four read sites with no shared
predicate yet, so it is written up as the next brief. This pass took rank 6 (`package <null> under
design`, 14 rows, 7 tests), the largest head that no earlier pass had decoded and that passes 525-527
are not working on.

## The rule (rank 6)

uhdm-cmp prints a whole package against `<null>` because typespec::Compare recurses into
`vpiInstance`. In every one of the seven tests, golden's typespec is a CLONE of a package-declared
typespec. UHDM's clone_tree copies the object whole (`*clone = *this`,
build/third_party/Surelog/third_party/UHDM/generated/src/logic_typespec.cpp:101-107), so the clone
keeps the declared typespec's location and its vpiInstance, which is the package. Ours minted the same
objects with no Instance.

## Laws

| law | switch | site | Surelog / UHDM | rule | abstains |
|---|---|---|---|---|---|
| § pkgElemTsCloneInst528 | R11U528_PKGELEMTSINST_OFF | src/ModuleEmit.cpp, § packedTableElemFold516's element typespec | reducePackedElemSelect (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:2714-2806; the clone at :2745-2749) | the element typespec of a PACKAGE table's element select, folded in an elaborated continuous assignment, carries the package (pkgTopMap, else pkgDefMap) as vpiInstance | a module-local table (its typespec has no Instance, PE pe03 / r11u516 P p01), a named or shared typespec, an element typedef's typespec (not minted here) |
| § paramTableSelElemTs528 | R11U528_PARAMTABLESELTS_OFF | src/ParamEmit.cpp, the select fold of a typed parameter read by a continuous assignment | the same reducePackedElemSelect clone, kept because CompileHelper::setRange rewrites the value's typespec only when the declared type has a packed range (third_party/Surelog/src/DesignCompile/CompileHelper.cpp:6243-6254, 6260-6283) | `int unsigned K = pkg::T2[1][0]`: the constant's typespec is the table's declared logic_typespec minus one range per select, located, with the package as vpiInstance for a package table (was an unlocated `logic [31:0]` from the post-pass) | a declared packed range (`logic [15:0] K`, r11u522 T t05; `bit [15:0] K`, TS ts03), a part select, a typedef element table, a one-bit element |

`R11U528_OFF=1` drops both laws. With it set, the law binary writes databases byte-identical to the
pristine c9d570ba6 binary on all 25 grid sources (PE, HX, TS, r11u522 T): 25 of 25 md5-identical.
LawState.h is unchanged, because the pass keeps no per-pass state.

## Grid (scripts/converge.sh + uhdm-strictcmp; pristine c9d570ba6 -> law binary)

| case | shape | pristine | law | home |
|---|---|---|---|---|
| PE pe01 | `p::T[2]` in an assign | NOT_EQUAL | EQUAL | tests/probe/r11u528repro/cases/PE |
| PE pe02 | wildcard import, `T[1]` | NOT_EQUAL | EQUAL | tests/probe |
| PE pe03 | module-local table (control) | EQUAL | EQUAL | tests/probe |
| PE pe04 | 3-D table, one and two selects | NOT_EQUAL | EQUAL | tests/probe |
| PE pe07 | named import + a second package | NOT_EQUAL | EQUAL | tests/probe |
| PE pe08 | ascending range | NOT_EQUAL | EQUAL | tests/probe |
| PE pe05 | `nib_t [3:0] T` (typedef element) | NOT_EQUAL | NOT_EQUAL | residue: golden's element typespec is the table's own (elem nib_t) |
| PE pe06 | the select inside `if (1) begin : g` | NOT_EQUAL | NOT_EQUAL | residue: golden keeps the def-view bit_select unfolded in the generate scope, ours folds to ref_obj `p::T[3]` |
| TS ts01 / ts02 / ts05 | `int` / `integer` / two `int unsigned` readers | NOT_EQUAL | STRICT endcol | tests/probe/r11u528repro/cases/TS |
| TS ts04 | module-local table, `longint unsigned` | NOT_EQUAL | EQUAL | tests/probe |
| TS ts03 | `bit [15:0] K` (control: declared range) | STRICT endcol | STRICT endcol | tests/probe |
| r11u522 T t01 / t06 / t07 | pass 522's residues | NOT_EQUAL | STRICT endcol / col / endcol | tools/probe/r11u522repro (left in place) |
| r11u522 T t03 | module table | NOT_EQUAL | EQUAL | tools/probe/r11u522repro (left in place) |
| r11u522 T t05 | `logic [15:0] K` | STRICT endcol | STRICT endcol | unchanged |
| r11u522 T t02 / t04 | no reader / untyped K | NOT_EQUAL | NOT_EQUAL | residues |
| HX hx01-hx03, hx05 | RANGED UNTYPED package localparam imported into a module | NOT_EQUAL | NOT_EQUAL | residue F4 (below) |
| HX hx04 | typed (control) | EQUAL | EQUAL | tools/probe/r11u528repro/cases/HX |

check_probe on the law binary judges the 11 moved cases as 7 EQUAL and 4 STRICT_NOTEQUAL (endcol).

## Movers (corpus rows, both modes, law binary at c9d570ba6)

Predicted by name: PkgParamElemSelect, pkg_param_elem_select, pkg_packed2d_localparam_elem_addr_decode
(F1); PackedTableFlatSelect, pkg_table_flat_multi_index (F2); hex_literal_wildcard_digits and
paramod_struct_default_array_fill were expected not to move.

| row | pristine | law |
|---|---|---|
| PkgParamElemSelect d / t (Surelog) | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| pkg_packed2d_localparam_elem_addr_decode d / t | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| PackedTableFlatSelect d / t (Surelog) | CMP_NOTEQUAL | STRICT_NOTEQUAL endcol(3) |
| pkg_table_flat_multi_index d / t | CMP_NOTEQUAL | STRICT_NOTEQUAL endcol(3) |
| pkg_param_elem_select d / t | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname(2) |
| hex_literal_wildcard_digits d / t, paramod_struct_default_array_fill d / t | CMP_NOTEQUAL | CMP_NOTEQUAL (residues F4, F5) |

That makes 10 rows leave CMP_NOTEQUAL (Surelog 4, uhdm2rtlil 6). Four of them reach full equality and
six reach STRICT_NOTEQUAL.

## Boundary (law binary against the c9d570ba6 control /tmp/int525)

| set | size | moved |
|---|---|---|
| probe: 300 random (seed 528) + 377 cases declaring a multi-range packed parameter (675 distinct) | 675 | 1, toward golden: v11u254repro/cases/P/vp07_otherpkg_idx NOT_EQUAL -> EQUAL (`cp::R3[q::IDX][W-1]`, a package table's two-select element in an assign, § pkgElemTsCloneInst528; not predicted by name) |
| uhdm2rtlil: 60 random CMP_EQUAL names, both modes (seed 528) | 120 rows | 0 |
| downstream (uhdm2rtlil plugin) on the same 60 | 60 | 0 (60 IDENTICAL) |
| sv-tests: 40 random EQUAL / STRICT_NOTEQUAL rows (seed 528) | 40 | 0 |

## Residues (first differing object, golden vs ours)

- F3 is gone: pkg_packed2d_localparam_elem_addr_decode reads fully equal.
- F4 hex_literal_wildcard_digits (grid HX): the module import copy of a RANGED UNTYPED package localparam
  (`localparam [19:0] X`). Its int_typespec, parented at `ref_typespec(work@top.X)`, carries the
  package in golden and nothing in ours. The per-reference clones beside it have the Instance, but
  their span is the whole declaration (2:3-2:40) where golden has the range (2:14-2:20). The deferred
  arm in src/ParamEmit.cpp (§ elabImportTsInstUntypedExceptions) already admits isRangedUntypedParam,
  so the Instance is set and then lost, or this is the definition-view copy. Next step: trace which
  view's copy lacks it.
- F5 paramod_struct_default_array_fill: enum_typespec(p::sel_e) cloned into the module struct typedef's
  member. Golden has the package as vpiInstance and no vpiBaseTypespec; ours has a vpiBaseTypespec and
  no Instance. The struct_typespec(dyn_t) span is also different (golden 32:11-56:16, ours 32:11-40:4).
- PE pe05 and pe06 and r11u522 T t02 and t04, as tabled above.
- Rank 1 face A (census.md) is decoded to its producer, but no law has been written for it.

## Files

census.md, census_rows.json, census510.py (pass 510's script, pass 506's exclusions removed),
census_table.py, claims.py; cases/HX and cases/PE pe05 / pe06 (residues); tests/probe/r11u528repro/cases/PE
and TS (moved, with LAW files).
