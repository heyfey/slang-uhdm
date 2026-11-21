# v11u498 — verification of pass 498 (§ patMemberReadTs498, § patMemberReadInPlaceTs498)

Base 83a9790fa (v1.88 matrix, passes 494 to 497). Implementer's patch: r11u498 (tools/probe/r11u498repro/README.md).
Binaries: pristine 80888bcc (the base), implementer's f5 1f1698ec, patched + verifier fix built in this worktree
(`cmake --build build -j 2`) 640666c3.

## Verdict: ACCEPT-WITH-FIX

§ patMemberReadInPlaceTs498 (the definition-syntax scan) stamped operands Surelog leaves bare. Three
pristine-right cells broke or got worse (grid B below):

| case | shape | pristine | r11u498 | verified |
|---|---|---|---|---|
| B b28_all_overridden | `parameter int W = HCF.dep + 1` overridden `.W(7)`/`.W(9)` in every instance | EQUAL | NOT_EQUAL | EQUAL |
| B b27_inactive_branch_only | the read only in an `if (0)` generate branch | STRICT_NOTEQUAL | NOT_EQUAL | STRICT_NOTEQUAL |
| B b05 / b11 / b29 / b32 / b34 / b40 | overridden port parameter, inactive branch, block-local shadow `HCF`, `if (K > 1)` branches, case-generate | NOT_EQUAL | NOT_EQUAL plus a typed operand golden leaves bare | NOT_EQUAL, no stray stamp |

The fix, under `fixOn(498, "R11V498_ELABPARAMS_OFF")` in `stampInPlace498` (src/ModuleEmit.cpp), walks the
instance's ELABORATED parameters instead of the definition's syntax. It skips an overridden parameter
(`ParameterSymbol::isOverridden`), skips an uninstantiated generate block, enters a generate if-branch only when
its condition is a literal (`if (1)` r11u498 ip07 still typed, `if (K > 1)` b34 not), skips case-generate
(b40), walks every loop iteration (r11u294 ps10, b36, b37, b38: golden types the read there), and resolves the
bare name from the parameter's own scope, so it must name the instance's own parameter (b29).
`R11V498_ELABPARAMS_OFF=1` gives the implementer's f5 bytes.

An intermediate version that skipped generate loops (or skipped loop initializers with a bare genvar operand)
lost r11u294 PS ps10 (STRICT_NOTEQUAL -> NOT_EQUAL) and b37. The reason: in a loop, golden types the gen scope's own
clone of the operand, and ours shares that object with the instance's param_assign operand, so stamping it is
what makes uhdm-cmp read equal. The final version walks loops as r11u498 did.

## Reproduction (the implementer's numbers)

- Grid: 25 cells in tests/probe/r11u498repro/cases and 7 residues in tools/probe/r11u498repro/cases. Every
  verdict matches the README table on f5 and on the verified binary.
- Probe: the 1882 cases of the implementer's list, f5 in this worktree: EQUAL 1327, STRICT_NOTEQUAL 221,
  NOT_EQUAL 334. The implementer's /tmp/r498/probe_f5.csv differs on 0 rows (status and strict field).
  Control /tmp/int497 on the same rows: 1102 / 155 / 625. Regressions: 0.
- Corpus: PackStructField default and testflags; struct_param_pattern_packing default and testflags;
  StructLocalParam default; StructParameter default. All six go CMP_NOTEQUAL -> CMP_EQUAL, strict equal, and
  reproduce.

## Gate measurements (verified binary 640666c3)

Probe stage, filtered: 5087 cases = every tests/probe case whose source has `struct` together with either an
assignment pattern or a dotted member read (4796), plus the implementer's 1882 list. Fenced names excluded.
Run in this worktree with `--jobs 2` and compared with /tmp/int497 on the 5062 rows it holds:

| | EQUAL | STRICT_NOTEQUAL | NOT_EQUAL |
|---|---|---|---|
| control int497 | 3928 | 429 | 705 |
| verified | 4153 | 495 | 414 |

- Rows that move away: 0.
- STRICT_NOTEQUAL rows whose first field changes: 0.
- Rows that improve: 291 (225 NOT_EQUAL -> EQUAL, 66 NOT_EQUAL -> STRICT_NOTEQUAL). All of them are in the
  implementer's 1882.
- Verified vs f5 on the 1882: 0 rows differ.
- The 25 new case directories under tests/probe (r11u498repro): 22 EQUAL, 3 STRICT_NOTEQUAL.

Corpus (scripts/verify_golden.py, both modes, main-checkout harness, SLANG_UHDM = verified binary). Names:
every CMP_NOTEQUAL or STRICT_NOTEQUAL name of /tmp/int497 minus the FENCED= names, plus 30 random CMP_EQUAL
names (seed 4980).

| corpus | names | rows | moved | regressions |
|---|---|---|---|---|
| surelog | 163 | 326 | PackStructField default and testflags -> CMP_EQUAL strict equal | 0 |
| uhdm2rtlil | 405 | 810 | struct_param_pattern_packing default and testflags; StructLocalParam default; StructParameter default; struct_param_field_wide default; yosys_issue_5533_import_in_package default and testflags. All -> CMP_EQUAL strict equal. f5 converts the same three extra rows | 0 |

Earlgrey_0_1 testflags hit the 180 s TIMEOUT under the run's load. Re-run alone with `--timeout 3600` it reads
CMP_NOTEQUAL, the same as the control. sv-tests were not measured.

## Switch-off identity (md5 of the database; same work directory per case, old output deleted first)

| set | R11U498_OFF=1 vs pristine | both law switches vs pristine | R11V498_ELABPARAMS_OFF=1 vs f5 |
|---|---|---|---|
| grid: 108 cases (implementer 32, verifier 75, r11u294 ps10) | 108/108 | — | 108/108 |
| 20 random cases from the 5087 (seed 498) | 20/20 | 20/20 | 20/20 |
| 20 uhdm2rtlil rows, default mode (the 5 converted names + 15 random) | 20/20 | — | — |

`R11V498_OFF=1` equals f5 on all 108 grid cases. Each switch alone changes bytes (law 1 alone: 26 of 108 differ
from pristine; law 2 alone: 37 of 108).

## Attack grid (75 cases, classified pristine -> verified)

| class | cells |
|---|---|
| wrong -> right (the law works) | 20: A a05 enum member, a18 import in the body, a19 explicit import, a21 `'{default: 0}`, a24 widening, a26 three instances with three patterns, a27 typedef'd member, a30 module localparam override + default; B b02 replication `{HCF.dep{1'b1}}`, b03 `?:`, b04 concat, b06 two instances, b15 unpacked struct, b21 bit/part selects, b36 b37 b38 b41 loops and the literal else branch; C c02 package function + read, c04 size casts |
| right -> right | 5: a12 unary/binary operators (STRICT_NOTEQUAL both), a22 typed pattern `T'{..}` (STRICT_NOTEQUAL both: golden keeps the hier_path, ours folds and now also types that fold), c01 package concatenation value (the § pkgPackedConcatFolds496 shape; law abstains); b27 and b28, broken by r11u498 and repaired by the fix |
| wrong -> wrong (residues, below) | 49 |
| slang rejects | 1: a02 packed union pattern `'{raw: ..}` |
| right -> wrong | 0 on the verified binary (2 on r11u498: b27, b28) |

The 25 right cells are in tests/probe/v11u498repro/cases (A/C: LAW patMemberReadTs498; B: LAW
patMemberReadInPlaceTs498). The 49 residues stay in tools/probe/v11u498repro/cases.

## Residues (verified binary, first uhdm-cmp difference), ranked

1. 26 cells: a folded constant (its value, span or typespec), not this law's stamp. Cells: a04 `ARR[1].fa`,
   a06 real, a07 array member, a09 function, a11 concat/replication, a13 constant `?:`, a15 `'0` override,
   a16 function override, a23 net declaration assignment, a25 `-5` span; b05, b08 nested, b09, b10 chain, b16
   positional, b18, b20 child override actual, b22 interface localparam, b23, b24 unary, b26, b30, b31, b33,
   b35, b39. These are the localparam fold families (passes 431-433, 294).
2. 13 cells: a ref_typespec on another object. Cells: a01 `OP.in.lo` nested, a14 non-constant `?:`, a17
   module-local typedef (no package typespec_member, law abstains), a28 case item, b01 `$bits`, b07, b11, b12
   type parameter, b14 enum member, b25 wildcard-imported package parameter, b32, b34, b40 (generate
   conditions: golden types a clone of the gen scope).
3. 8 cells: structure, not typespec. a08 hier_path in a loop, a20 three-step reference chain operation, a29
   interface literal override (the ca06 face), b13 package localparam ref_obj, b17 function-call argument, b19
   b29 block-local shadow parameter, c03 dimension ref_obj.
4. 2 cells: typespec_member listing. a03 unpacked struct (the ca20 face), a10 port actual.

## Cross-pass

- § paramInitMemberSelLvShape294 (r11u294 ps10): kept at STRICT_NOTEQUAL.
- 495 and 496 (c01, c04, a22): no verdict change from law 1 on a non-pattern value (c01 abstains).
- 497 (c02, function locals): EQUAL.
- 289 (the cont_assign identity model): the one-object stamp matches on ca13 and a30.

No results/*.csv edits. No commit. Verified patch: /tmp/r11u498.verified.patch = `git diff 83a9790fa` of this
tree.
