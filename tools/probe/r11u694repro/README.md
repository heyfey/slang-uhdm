# Pass 694 (r11u694repro), implementer: thirteen suite rows 740 to 1400 keys from golden

Base bffa3861f (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours. No
independent verifier has run on this pass yet (implementer only).

Grid `cases/A` (residues here, the strictly EQUAL cells under
`tests/probe/r11u694repro/cases/A`): a package struct parameter valued by a
named assignment pattern, varied over the import form (wildcard in the
header and in the body, explicit, qualified with no import, none), the key
(member, `default:`, type), the shape (one struct, an unpacked array of
struct patterns, two dimensions, a struct in a struct), the value form
(sized, unsized, `'1`, a parameter, a cast), the owner (package parameter,
package localparam, the module's own localparam and port parameter, a
generate-block localparam, a parent's override), the instances (one, two,
three in a generate-for, a child) and both modes. 38 cells, 76 runs.

## 1. Table by cause

Key distance = object keys (kind, name, line, parent kind; `idlist`) golden
and ours do not share, default / testflags, on the base -> this pass, each
row run on its own command line in this worktree (the prim and ibex rows
read 24 keys more than `near686/rank.txt` because their `__FILE__` strings
hold another checkout path). No verdict moves: every row stays
CMP_NOTEQUAL in both modes.

| row | before (d / t) | after (d / t) | C1 tags | C2 values | what is left, by cause |
|---|---|---|---|---|---|
| struct_array_param_pattern (u) | 820 / 820 | 398 / 398 | 224 | 198 | C3 344 (four deep clones of `part_info_t` under the array clones, 14 members each); the cast `key_sel_e'('0)` golden folds; the `lc_phase: DecLcStDev` member constant golden hangs at that parameter's param_assign; golden writes no elaborated `pi = PartInfo[idx]` / `p0` cont_assign objects we write |
| ibex_pmp (u) | 1242 / 1242 | 556 / 556 | 398 | 288 | C3 449; C4 (13 Lhs parameters of the elaborated copies, their refs and clones; ours an op75 ref) |
| ibex_dummy_instr (u) | 1355 / 1355 | 669 / 669 | 398 | 288 | C3 485; C4; `$clog2` sys_func_call constants |
| prim_lfsr_perm (u) | 1048 / 1048 | 362 / 362 | 398 | 288 | C3 186; C4; 24 sys_func_call constants (golden's parent kind differs) |
| ff_reset_loop_named_pattern_cfg_index (u) | 786 / 786 | 722 / 722 | 64 | 0 | C3 674 (integer / packed-array-of-enum member clones under every struct clone) |
| genvar_param_slice_by_struct_array_member (u) | 746 / 746 | 730 / 730 | 12 | 4 | C3 418; golden's import copies in the child instances under the generate (45 tags) that we do not write |
| struct_param_compare_genif (u) | 1240 / 1240 | 1204 / 1204 | 28 | 8 | C3 766; the generate-condition copies (pass 684v's ground: the op75 of the condition operand) |
| StructPatternCompare (s) | 1400 / 1456 | 1356 / 1412 | 28 | 16 | C3 868; the same generate-condition copies; the module's own localparams' elaborated tagged copies golden does not write |
| FuncStructVal (s) | 861 / 861 | 861 / 861 | 0 | 0 | a package's copy of an imported package struct parameter (58 tags, its values) we do not write; C3 392; folded signedness casts |
| struct_param_indexed_member_read (u) | 750 / 750 | 750 / 750 | 0 | 0 | C3 326; 192 rootless constants golden writes (not read to their source) |
| genscope_packed3d_indexed_partsel (u) | 890 / 890 | 890 / 890 | 0 | 0 | C5: golden's weakly-referenced evaluation copies of the generate-scope localparams `Offset` / `ShiftAmt` (100 param_assigns, 100 parameters, their int_typespecs and 25 operations, no full name): "stamped generate parameters", pass 693's ground; left |
| param_genscope_localparam_elem_override (u) | 910 / 910 | 910 / 910 | 0 | 0 | C6: the generate-scope localparam `bit [3:0][3:0][1:0] INITIAL_VALUE = {...}` golden keeps as the reordered op33 concatenation (16 rootless constants per copy, 512 keys) where we fold it: "folded generate parameters and their overrides", pass 690's ground; left |
| param_packed_3d_elem_override (u) | 1029 / 1029 | 1029 / 1029 | 0 | 0 | C6 as above (the same rggen shape) |

The causes:

- **C1** (taken, § impCopyTagTsAtRef694): the string_typespec of a member or
  `default:` key in an import copy hangs at the key's ref_typespec in golden,
  at the tagged_pattern in ours. 2 keys per key per copy; 10 rows.
- **C2** (taken, § topPatValueParent694): the literal member values of a
  tagged tree that survives the elaborated view (an unpacked array of struct
  patterns): golden leaves them unparented in the package's listing and
  hangs them at the tagged_pattern in every module copy; ours hung both at
  the element's operation. 7 rows.
- **C3** (not taken): typespec uniquification. Wherever Surelog clones a
  parameter (an import copy, an elaborated instance) with UHDM's clone_tree
  and `uniquifyTypespec`, `ref_typespec::DeepCopy` (generated
  ref_typespec.cpp:106-107) deep-clones the ACTUAL of every ref, with the
  cloned ref as parent: a struct's member typespecs, their enum and
  packed-array typespecs and ranges all get their own copy per reference.
  Ours shares or clones one level (laws 272, 274, 469, 637 hold pieces of
  it). It is the largest remaining cause in eleven of the thirteen rows
  (144 to 868 keys) and the next pass's natural target; it needs one law
  that owns the clone of a cloned parameter's typespec closure, measured
  against those four laws' cells.
- **C4** (not taken): the elaborated copy's param_assign Lhs is its own
  parameter object (with its own ref and typespec clone) in golden; ours
  points the Lhs at the instance's parameter and types the op75 Rhs
  instead. Small per copy (4 keys), invisible to both comparators.
- **C5**, **C6**: other passes' ground (above).

No golden value read here contradicts IEEE 1800-2017; no Surelog bug record.

## 2. Laws

### § impCopyTagTsAtRef694

- Switch `R11U694_IMPCOPYTAGREF_OFF` (also `R11U694_OFF`).
- Site: src/ParamEmit.cpp, helper `impCopyTagTsAtRef694` and its call at the
  end of a parameter's init emission (beside `importedParamClone = false`).
- Golden's rule, as a property of the source: in the copy a module holds of a
  package parameter it imports (wildcard in the header or the body, explicit;
  definition listing and every elaborated instance, also in a generate block
  or a child), the string_typespec of each member or `default:` key of the
  parameter's assignment pattern hangs at the key's ref_typespec. The
  package's own listings, and a parameter the module declares itself, keep it
  at the tagged_pattern. Why: Surelog makes the copy with UHDM clone_tree
  under `uniquifyTypespec`; `tagged_pattern::DeepCopy` clones the key's ref,
  and `ref_typespec::DeepCopy` DeepClones its actual with the cloned ref as
  parent (generated ref_typespec.cpp:106-107).
- The law walks the copy's operand tree once the init is emitted and moves a
  key string_typespec that hangs at its own tagged_pattern to the tag's ref.
  Objects are not created or removed; parents only.
- Clauses and pairs: CLAUSES.

### § topPatValueParent694

- Switch `R11U694_TOPPATVALPARENT_OFF` (also `R11U694_OFF`).
- Sites: src/ExprEmit.cpp, the member setters' tagged arm (package half: the
  literal value's parent suppressed as the definition listing does; module
  half: the value constant reparented from the element's operation to the
  tagged_pattern) and the `default:` setter (module half).
- Golden's rule: an unpacked array of struct patterns keeps its tagged tree
  in the elaborated view. There, in the PACKAGE's listing a literal member
  value has no parent (the definition listing's rule, CompileExpression
  never back-links a literal); in every MODULE copy (an import copy or the
  module's own parameter, each instance, generate blocks and overrides
  included: a15, a20, a26, a31 to a34) the value hangs at its
  tagged_pattern, as clone_tree's `tagged_pattern::DeepCopy` parents the
  cloned pattern. A single struct's elaborated view is flattened (op75), so
  the law does not reach it.
- Abstains: a non-constant value (a cast, a28: golden folds it); a value
  that reads a parameter in the package listing (a19: golden's constant
  hangs at that parameter's param_assign); a package's listing of a
  parameter it imports from another package (a10).

## 3. Grid coverage and the object check

38 cells, both modes (the campaign's cell runner; `lcobjects.sh`):
- cells where the base differs from golden at a key tag's or a member
  value's parent: 33 per mode; cells the laws move: the same 33 per mode,
  each toward golden (fewer of golden's objects missing and fewer of ours
  beyond it); the 5 cells the laws leave untouched (a02 a04 a18 a22 a29)
  hold no such object.
- cells with an object neither golden nor the base has (idnew): 0; cells
  with `go` or `oo` above the base: 0; new unreached objects: 0.
- verdicts: no cell's verdict changed in either mode.
- switch-off identity: `R11U694_OFF=1` gives the pristine binary's bytes in
  all 76 cell runs and all 26 target-row runs.
- cases under tests/probe/r11u694repro/cases/A read STRICT_EQUAL in both
  modes (a01 a03 a05 a06 a09 a12 a29 a38).

Unreached objects (one table, base against this pass): no change in any
cell.

## 4. Predicted movers (written before the gate)

- probe: the eight new cases of tests/probe/r11u694repro appear as new
  rows, STRICT_EQUAL both modes; no other probe row changes its verdict.
- surelog, uhdm2rtlil: no verdict changes (both laws change parents only;
  no grid cell changed its verdict). Database bytes move in open and equal
  rows that hold an import copy of a named struct pattern or an elaborated
  array of struct patterns (the ibex / prim / OpenTitan-shaped rows,
  StructPatternCompare, FuncStructVal is unaffected). regressions=0.
- svtests: not run by the implementer; no sv-tests row is expected to move
  in verdict (same reasoning); bytes may move in rows with struct pattern
  parameters.
