# Pass 735 (implementer): a package struct parameter read as an element of an unpacked-array parameter's pattern

Base: 7cdca07cd.  Target rows (uhdm2rtlil suite): `pkg_param_cast_width` (the
pass), `struct_array_param_pattern`, `genvar_param_slice_by_struct_array_member`.
No independent verifier has run yet (the campaign's verify-pass follows).

## Rows

| row | mode | base | this pass | converts |
|---|---|---|---|---|
| pkg_param_cast_width | default | CMP_NOTEQUAL (stage 1; order-free keys 282, without parents 212) | STRICT_EQUAL (933 objects) | yes |
| pkg_param_cast_width | test flags | CMP_NOTEQUAL (282 / 212) | STRICT_EQUAL (843 objects) | yes |
| struct_array_param_pattern | both | CMP_NOTEQUAL (398 / 378) | CMP_NOTEQUAL (398 / 378, unchanged) | no |
| genvar_param_slice_by_struct_array_member | both | CMP_NOTEQUAL (599 / 581) | CMP_NOTEQUAL (599 / 581, unchanged) | no |

The two modes read the same on every row (the row's sources give the same
database with and without the test's flags, apart from the builtin package).

## pkg_param_cast_width: the chain by cause

The row's shape: a package `p` holds wide parameters and a struct parameter
`AppCfgLcCtrl = '{.., x: 256'({A, B}), ..}`; a module's parameter
`p::s_t L [N] = '{p::AppCfgLcCtrl}` and `assign o = L[0]`.

| # | divergence (golden against the base) | cause | scratch build that removed it | law |
|---|---|---|---|---|
| 1 | topPackages listing of `AppCfgLcCtrl`: the cast `256'({A, B})` has vpiSize 256 in golden, none in ours | Surelog elaborates the module's array default over the package's elaborated listing of the parameter and sizes each member operation there (CompileHelper::adjustOpSize through expandPatternAssignment) | b1 | § uarPkgElemOpSized735 |
| 2 | definition listing of the module: golden keeps `ref_obj p::AppCfgLcCtrl` (bound to the package parameter, qualifier span) inside `'{..}`; ours substitutes the pattern | Surelog substitutes a parameter default that IS a package parameter, not an element of a pattern | b1 | § uarPatElemPkgRefKept735 |
| 3 | elaborated param_assign of `L`: golden's Rhs is one assignment-pattern operation over the members of the package parameter in field order, tags stripped (ExprEval::flattenPatternAssignments descends into the substituted value; NetlistElaboration hands its operands to the Rhs); ours a pattern of the pattern | as stated | b1 | § uarPkgElemFlatten735 |
| 4 | elaborated module: golden shares the definition's `assign o = L[0]` (bit_select), ours folds it to a constant | UHDM's reduceExpr does not reduce an element written as an assignment pattern (or a parameter whose value is one), so writeCont_assign keeps the definition's cell | b1 | § uarSelPatLeafKeepsCell735 |

After b1 the row reads STRICT_EQUAL in both modes.  What stays in the
order-free key distance (184, 166 without parents) is parent-only (golden
reparents the topPackages listing's leaves to an unreached clone operation)
and golden's elaborated copies of the struct typespec, which the comparators
do not reach; the base lacks them too.

Later builds (b2 to b7, b7 is the final binary) only narrowed
§ uarPkgElemFlatten735 on grid cells (below); the row reads the same on each.

## struct_array_param_pattern: the chain (not removed by this pass)

Read on b2 (unchanged by the pass):

| # | divergence | cause (as read) |
|---|---|---|
| 1 | topPackages listing of `PartInfo` (element 0): member `key_sel: key_sel_e'('0)` is a constant (UINT 0, size 64) in golden, the cast operation in ours | Surelog folds a cast of an unsized fill to an enum type in the package listing |
| 2 | both listings: `lc_phase: DecLcStDev` substituted constant carries a ref_typespec to the parameter's logic typespec in golden, none in ours (four elements) | the typespec of a substituted package parameter in a pattern member |
| 3 | module `dut`: ours writes `assign pi = PartInfo[idx]` and `assign p0 = PartInfo[3]` (struct-typed output ports) and an import_typespec; golden writes neither | not decoded |
| 4 | bulk (most keys): golden's elaborated copies of `part_info_t` (4 copies with every member, range and logic typespec) | known ground of other passes |

No scratch build of this pass removed any of them; the pass spent its
budget on the first row's chain and the grid it needed.

## genvar_param_slice_by_struct_array_member: the chain (not removed by this pass)

| # | divergence | cause (as read) |
|---|---|---|
| 1 | first divergence (uhdm-cmp): a package parameter's value `{32'(..), 32'(..), ..}` is a concatenation of casts in golden, a folded constant in ours (six such constants at 19:54) | the base folds the concatenation in the package listing |
| 2 | ours writes var_select `data_o` / `data_i` and ref_obj `PartInfo[k..` at 63-64 that golden does not | the generate loop's slice by a struct-array member |
| 3 | ours writes import_typespec objects golden does not; golden's elaborated struct typespec copies (96 ref_typespecs) | as in the row above |

No scratch build of this pass removed any of them.

## Laws

| law | switch | site |
|---|---|---|
| § uarPkgElemOpSized735 | R11U735_PKGOPSIZE_OFF | src/ParamEmit.cpp (before the fold of an unpacked struct-array pattern) |
| § uarPatElemPkgRefKept735 | R11U735_UARPATREF_OFF | src/ExprEmit.cpp (NamedValue arm), element marker in the SimpleAssignmentPattern arm, state in src/law/LawState.h |
| § uarPkgElemFlatten735 | R11U735_PKGFLAT_OFF | src/ParamEmit.cpp (foldUnpackedStructArrayPattern) |
| § uarSelPatLeafKeepsCell735 | R11U735_UARSELPAT_OFF | src/ModuleEmit.cpp (element select of an unpacked-array parameter) |

`R11U735_OFF` switches the pass off.  Clauses, pairs and abstentions: `CLAUSES`.

## Grid

Cells under `cases/` (residues, here) and `tests/probe/r11u735repro/cases/`
(STRICT_EQUAL in the default and the elaborated mode):

- A: the row's shape, array against scalar default, child against top.
- B: a width parameter `W'(..)`.
- C: an inline struct pattern element (no package parameter).
- D: element selects: vector and struct literals, struct and 2-D patterns,
  a package parameter valued by a pattern against one valued by a literal.
- E: the reference: qualified, through an import, two elements, two
  dimensions, a struct member, top, two and three instances, a generate loop
  of three and a generate-if of two.
- F: the member forms: concatenation, cast, sum of casts, cast in a nested
  pattern, cast at a scalar member, both, cast at a struct member, a sum and
  a nested cast over values of at most 64 bits.
- G: positional and default package patterns, an override, a module
  parameter element, a slice on the left side, a variable index.

On the final binary 24 cells read STRICT_EQUAL in both modes (now under
tests/), 20 of them converted by the pass (c05, d01, d02, g06 were equal and
stay equal); the 23 residues stay here.  Every residue is no further from
golden: the order-free distance to golden falls or stays on every cell in
both modes, lcobjects reads idnew=0 on every cell in both modes, and go_n
stays at or below go_p except the named count of f03 below.  Two and three
instances (e08, e13), a generate loop of three (e09) and a generate-if of two
(e14) read equal.  With `R11U735_OFF=1` the final binary writes the base's
bytes on all 47 cells in both modes and on the three rows in both modes
(100 runs).  The probe cases of passes 731, 730, 728 and 10 read the same on
the base and the final binary.

### Narrowing of § uarPkgElemFlatten735 on the grid

- b1 cloned every leaf of the package's elaborated listing.  Where the base's
  listing folds a member golden keeps as an operation (a cast or a sum over a
  parameter wider than 64 bits: f03 `256'(A)+256'd1`, f04 a cast in a nested
  pattern, f07, f09) the clone carried the wrong constant into the
  elaborated view (lcobjects idnew=1 on f03 and f04).
- b2 abstained there; b3 kept a concatenation as a cloned constant (golden
  folds it, f01).  The abstention left the elaborated view at the reference
  § uarPatElemPkgRefKept735 keeps (go_n rose on f03, f04).
- b4 takes the member's source expression as the leaf instead (b5, b6 tried
  to parent it).  On f05 `4'(B)` that wrote a cast where golden folds (B is
  16 bits) and, in the elaborated mode, an unparented constant (idnew=1).
- b7: the source expression only when a value in the member's operation is
  wider than 64 bits (Surelog's reduceExpr folds the rest); otherwise the
  listing's constant is cloned at the operation's own width (f05 4 in an
  8-bit member).  f10 (a narrow sum) and f11 (a narrow cast in a nested
  pattern) were added for it; f11 reads equal.

Named count, f03: golden's two package listings hold the sum and its cast as
operations, the base's listing folds them (a ground of its own, not this
pass's).  In the base the module's definition listing substituted the
pattern there and so matched two of those keys by objects at a place where
golden writes `ref_obj p::C`; with the pass the reference is golden's and the
key count of golden objects not matched reads one more (go 141 to 142) while
the order-free distance falls from 1444 to 1098.

## Predicted movers

pkg_param_cast_width in both modes (CMP_NOTEQUAL to EQUAL).  The probe stage
gains the pass's 24 cases (only-fresh).  No other row was predicted.  An early
sweep of the same three stages on b3 (before the leaf narrowing, which no
suite row reaches) read exactly that: surelog no mover, uhdm2rtlil
conversions=2 (the row in both modes), probe regressions=0 (it exited 1 only
because CLAUSES was not written yet).

## Gate and content scan

Filled in by the final report.
