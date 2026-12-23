# Pass 689 (r11u689repro): parameters valued by patterns

Base a92cdfca9 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
This is the implementer pass. An independent verifier follows (v11u689repro).
Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## 1. Table by cause

The twelve target tests were each read in both modes on the base (pristine
binary, the row's own command line). Two views were used:
- the object lists (`idlist195`), golden against ours;
- the uhdm-dump of the reached part, ids stripped, golden against ours.

Key distance is the number of object keys golden and ours do not share
(`go + oo`). It is given below as default / testflags, base -> this pass.

| test (suite) | distance before | distance after | what differs (reached part), cause | taken |
|---|---|---|---|---|
| GenForStructParamBound (s) | 87 / 85 | 82 / 80, STRICT_EQUAL both modes | See (G1)-(G3) below. | yes: § ifaceBoundLeafGenCond689 |
| StructParamPatternChildOverride (s) | 109 / 109 | unchanged | Four objects, all at the child's type parameter `it_t` and its value parameter `INT`. (a) Golden types `INT` (definition and instance) by the type parameter's DEFAULT `logic` typespec; ours by the override's struct. (b) The struct typespec of the overridden type parameter spans `11:26-11:32` in golden, the whole struct in ours. | no: pass 686's ground (the struct of a type parameter) |
| StructParamPatternInitCast (s) | 79 / 79 | unchanged | The cast `Cfg.XLEN'(1)` in a pattern. Golden keeps a cast operation typed `logic [63:0]`, with a folded range. Ours writes a constant of size 1000000. Behind it: golden's typespec clones of the localparam type `it_t`, and the elaborated `parameter INT`. | no: the cast's width is read off a function-valued struct parameter (`build_config(...)`) whose value golden's evaluator assembles; several causes |
| ParamUnpacked2DDefault (s), param_2d_unpacked_default_map (u) | 79 / 93, 128 / 128 | unchanged | (a) The function-local `map_t ret`, a packed array of the named type `ent_t`: golden a `ref_var`, ours a `packed_array_var` with a `logic_var` element. (b) Golden's `return ret` binds an implicit net `work@dut.ret`. (c) Golden folds `IdTable = build_map()` to a constant; ours keeps the func_call. (d) The 2-D `'{default: {..}}` is an `array_expr` in golden. | no: (a) and (b) are pass 687's ground (packed arrays of named types); (c) is a constant-function fold of golden's evaluator; (d) is pass 680's ground |
| ParamSubstituteComplex (s) | 95 / 95 | unchanged | (a) Golden folds `{XFVEC && XF8, ...}` in a pattern to a constant. (b) There are 18 clones of the member typespec `fmt_logic_t`, one under each ref_typespec. | no: (a) is an evaluator fold whose rule contradicts the older law r9psc, and no pairs were found within the pass; (b) is the struct-copy family |
| PackedEnumArrayPattern (s) | 142 / 142 | unchanged | A packed array of an enum typedef: golden's `packed_array_typespec` clones and enum typespec clones. | no: pass 687's ground |
| pkg_struct_param_default_const_function (u) | 159 / 159 | unchanged | Two reached objects. Golden's elaborated top `dut` has its own cont_assigns `w_o = Cfg.DataWidth` and `au_o = Cfg.Opt.AUserWidth`, each with an unlocated BIN slice of the 130-bit parameter constant, typed by the member, with the reference named after the instance. Ours shares the definition's cont_assign. The rest is tail clones. | no (cause K, named): this is law caAsmMemberSliceFold's boundary, and two clauses of it would have to move. Its "nested-struct fence" declines any struct with a packed-struct member (`Opt`), and its family predicate accepts member-by-member builders only. Golden folds also for a builder that assigns a whole pattern (grid `g4` d05, `mk = '{..}`) and for a literal-valued parameter (d03). Lifting the fence needs the assemble/bail rule of the d13 grid (law 16's residue), which was not found within the pass. |
| struct_param_member_bit_select (u) | 151 / 151 | unchanged | The package parameter `CFG_FN = build(CFG)`. Golden expands the call's argument `CFG` into its pattern (an op75 with BIN constants); ours keeps the func_call / ref_obj. Then the tagged-pattern copies. | no: the evaluator's argument substitution; long tail |
| struct_alias_array_pattern (u), pattern_index_key_struct_array (u) | 196 / 196, 222 / 222 | unchanged | First difference: golden lists the module's struct typespec (`rule_t`, `pair_t`) where ours lists an int or logic typespec. Behind it: about 20 tagged-pattern parents and typespec clones. | no: long tail (typedef listing order and the struct-copy family) |
| func_unpacked_table_param (u) | 198 / 198 | unchanged | 22 elaborated cont_assigns: golden folds an element select of a function-built unpacked table to a typed constant; ours writes a 4-bit UINT. The first difference is the definition's `PERM` parameter. | no: the evaluator's function fold of an unpacked table |

The GenForStructParamBound row in detail:
- **(G1) What decides the verdict.** It is the elaborated interface array `logic dly [0:CFG.HSK.DLY]`. Golden's bound is the pattern's leaf constant `1` (10:39), typed by the member's int typespec, with the reference UNNAMED. Ours wrote the same leaf with no typespec.
- **(G2) The rule behind it.** The same member path is read by the generate-for's stop condition `i <= CFG.HSK.DLY`. Golden's leaf is owned by Surelog's evaluated copy of that condition: an operation no walk reaches, with operands the genvar's exit value `2` and the leaf. That is why the uhdm-dump and the strict comparator derive an empty full name for the leaf's reference.
- **(G3) What remains, neither comparator reads it.** These are tail clones of the package struct typespecs, and the parents of the nested-pattern copies in the interface definition and the module's import copy (inner operation and leaf constants).

Rows other passes hold, and rows left: see the brief. StructPatternCompare and struct_param_compare_genif (pass 684's residue, a nameless reference under a generate condition) are 1240 to 1456 keys away. They differ first at a `CurAddr` pattern copy in a generate block, not at a member leaf. The mechanism found here explains how golden's member constant becomes a condition operand (an evaluated condition copy that owns it), but it was proven for interface array bounds only and was not applied there.

## 2. Law

### § ifaceBoundLeafGenCond689

- Switch: `R11U689_GENCONDLEAF_OFF` (also `R11U689_OFF`).
- Site: src/TypeEmit.cpp, buildUnpackedRanges, the bound arm of law structParamLeaf168 / ifaceBoundLeafTs624. Helpers are genCondRead689 and genCondCmpOp689. No new state: it reuses the 624 drain that binds the member typespec.

Golden's rule, as a property of the source:
- **The setting.** An interface array's unpacked bound is a bare member select of a struct parameter, and the law ifaceBoundLeafTs624 types that bound when the path is read once in the interface. When the only other read of that member path is a generate condition, golden still gives the bound the pattern's leaf constant with a reference to the member's typespec, but the reference is unnamed. The condition is a generate-for's stop expression or a generate-if's condition.
- **Why it is unnamed.** The leaf's parent is Surelog's evaluated copy of the condition. That copy is an operation with no parent, carrying the comparison's type and span. Its operands are the leaf and the other side, written as follows:
  - a genvar: its value at the loop's exit, UINT at 64 bits at the genvar's token;
  - an unsized literal: UINT at 64 bits.

  Surelog's DesignElaboration reduces the condition before NetlistElaboration builds the variables. The hier_path walk (UHDM ExprEval hierarchicalSelector) hands the leaf to the condition first, and the array range takes the same object.
- **How the law writes it.** It writes the leaf's reference unnamed and mints that operation as the leaf's parent. Our save keeps the operation as golden's does: it is weakly referenced through the parent pointer, and is unreached.
- **Where the law abstains** (ifaceBoundLeafTs624's abstention then stands):
  - a non-comparison operator;
  - the read not a whole operand;
  - another operand form (a parameter);
  - a loop step other than `++`;
  - a loop with no iteration, or not a direct item of the interface;
  - two condition reads, or any read besides the condition and this bound (a second array, a continuous assignment, a loop initialization).

Clauses and pairs: CLAUSES.

## 3. Grid

The grid is GC: 14 law cases in tests/probe/r11u689repro/cases/GC and 10 residues in tools/probe/r11u689repro/cases/GC. It also includes law 624's R grid (13 cells) and the cell grids g1 and g4 of this pass's reading (module bounds, function-valued parameters). It was measured on the final binary in both modes (default and `--elabuhdm`), golden against the base (P) and ours (N).

The axes covered:
- the condition after or before the array;
- a left bound;
- generate-if, and generate-if with else;
- `<`, `<=` and `>=` with the member on the left;
- `++i`;
- a nested member, and an import with an override;
- one iteration and three;
- one, two and three instances, and three instances with different overrides;
- three instances inside a top generate-for.

| | default | --elabuhdm |
|---|---|---|
| cells where golden shows the unnamed condition-owned leaf (law side, plus residues A) | 20 | 20 |
| of these, the law reproduces it (STRICT_EQUAL) | 14 | 14 |
| touched but not equal for another cause (c10: a bit select in the top generate; c27: law 168's size of a leaf from a literal override pattern, 64 in golden) | 2 | 2 |
| abstentions (c04, c18, c19, c20, c21, c22: base bytes) | 6 | 6 |
| boundary cells on the other side (c23c, c12, R r01, r12, r11: base bytes) | yes | yes |

The object check (lcobjects.sh, idnew):
- **Lost objects.** No cell loses one of golden's objects (`go_n <= go_p` everywhere), and no cell has more objects beyond golden (`oo_n <= oo_p`).
- **New unreached objects.** None.
- **idnew.** It reads 0 everywhere except c27 (1, both modes): `ref_typespec ^constant`. Golden holds 4 of these keys, the base 2 and ours 5. Our three leaf references match golden's three. The surplus one is the base's own second reference on the `'0` default constant (5:45), which golden holds once. It is not written by this law.

Switch-off identity: the final binary with `R11U689_GENCONDLEAF_OFF=1` against the pristine binary over 49 cells in 2 modes is byte-identical in 98 of 98. (c23b, a cell slang rejects, was dropped.)

## 4. Predicted movers (written before the gate)

- surelog: GenForStructParamBound, default and testflags: CONVERSION to EQUAL.
- uhdm2rtlil: none.
- probe: the 14 new cases (only-fresh). No earlier case moves: law 624's R cases r02 and r10 move toward golden but stay in tools/probe (r10 now reads STRICT_EQUAL; it is 624's residue cell).
- sv-tests (stage not run by the implementer): none expected. The law needs an interface array bound reading a struct-parameter member that a generate condition also reads.

## 5. Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, one run, exit 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=14` (the 14 new
  cases).
- surelog: `regressions=0 conversions=2 changes=0`: GenForStructParamBound
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL (STRICT_EQUAL), as
  predicted.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`, as predicted.
- sv-tests and downstream: not run by the implementer (no sv-tests row
  predicted to move).

Content scan of the gate against the control sweep of the base: 61 rows
moved.
- 14 ONLY_SWEEP: the new cases.
- 2 NOT_EQUAL: GenForStructParamBound, both modes, the predicted mover.
- The other 45 differ from the control but not from the base binary. Each
  one, rerun with the pristine and the final binary on the row's own
  command line, gives the same bytes from both, and the same bytes as the
  gate. These rows are:
  - 36 ibex/prim rows of uhdm2rtlil;
  - the Surelog rows SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard
    and Tnoc;
  - one probe row read RAW_STRICT_EQUAL (bytes only).

  So the control sweep was not written by the base binary as built here.
  This pass moved none of them.

## 6. Residues

- Cause K, named above: a top cont_assign reading a member of a function-built struct parameter with a packed-struct member.
- The grid residues in CLAUSES (A lines).
- c27: law 168's leaf size from a literal override pattern.
- c10: an elaborated bit-select index under a generate-for in an interface in a top generate block.

No independent verifier has run yet; the verifier of pass 689 follows.
