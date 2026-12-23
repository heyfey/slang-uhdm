# r11u530 — member-read typespecs at four more read sites, and the typed import copy of a bailed or nested struct pattern (v1.88)

Base 65303aebf (the v1.88 matrix with passes 494-528 and 527). Targets, from pass 528's census
(census rank 1 face A and rank 7): the golden has a `ref_typespec` ours lacks under a struct
parameter's elaborated pattern constant (face A: UHDM's `hierarchicalSelector` types the walked
operand in place, at read sites pass 498 never measured) and under the import copy's pattern
operation (rank 7). Ranks 12 and 16-18 were not worked. No independent verifier has run on this
pass yet.

Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Verdict

Five switched laws (`R11U530_OFF=1` drops the pass). Corpus: NoReducTypespec default/testflags
CMP_NOTEQUAL -> CMP_EQUAL (strict equal); six more rows CMP_NOTEQUAL -> STRICT_NOTEQUAL
(GenerateElseBlockNestedIf col, AssignmentPatternInAssignmentPattern fullname,
ImportedDoubleCastedParameter fullname, cond_pattern_packed_struct_array_elem fullname, both
modes); no corpus, probe, sv-tests or downstream row moves away from golden. Probe: one row moves
toward golden (v11u137repro/brk/cases/k06_nested_genif_in_genfor NOT_EQUAL -> STRICT_NOTEQUAL).
27 grid cases move to tests/probe/r11u530repro/cases/ (18 EQUAL, 9 STRICT_NOTEQUAL on the
harness, scripts/check_probe.py --filter '^r11u530repro/' from the worktree).

## The laws

Face A's producer is UHDM `ExprEval::hierarchicalSelector`
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:3947-3971 named operand, :4021-4033
positional constant): reducing `P.m` against an instance types the instance's own pattern
operand for `m` in place with the member's typespec. Pass 498's § patMemberReadInPlaceTs498 stamps
that operand for reads in parameter initializers; three laws below extend its walk
(src/ModuleEmit.cpp, `stampInPlace498`) to the read sites the grid shows are reduced the same way.

1. **§ patMemberReadDimTs530** (`R11U530_DIMMEMBERTS_OFF`). A non-overridden parameter's own
   declared PACKED dimensions (`parameter bit [Cfg.A-1:0][Cfg.B-1:0] P`) are reduced against the
   instance when its typespec is elaborated, so `Cfg`'s operand for `B` is typed. Grid PD: pd01
   (default), pd02 (struct overridden), pd03 (two dimensions), pd04 (localparam), pd06 (module
   localparam struct) typed; pd05 (the dimensioned parameter overridden) bare. An unpacked
   dimension (pd07: golden keeps the `hier_path` in the range) is not scanned.
2. **§ patMemberReadGenCondTs530** (`R11U530_GENCONDMEMBERTS_OFF`). The condition of a
   generate-if NESTED inside a generate block (an unnamed or named else block, a taken true
   block, a case item block, a generate-for body, two blocks deep) types the operand; a
   condition at the module's own level, an else-if chain included, stays bare (gi02 gi03, r11u137
   hb04). Surelog evaluates both through CompileHelper::getValue
   (src/DesignCompile/DesignElaboration.cpp:1200, the else-if chain at :1385/:1403); the nested
   one is reached when the enclosing block is elaborated as its own scope. The distinction below
   that line was measured, not decoded. The predicate is syntactic: a `GenerateBlock` between the
   `IfGenerate` and the module. The walk now enters every instantiated generate block for
   conditions only; parameters inside a block with a non-literal condition stay unscanned (pass
   498's v11u498 b34 rule).
3. **§ patMemberReadValueTs530** (`R11U530_VALMEMBERTS_OFF`). A non-overridden parameter whose
   initializer is exactly `P.m` takes the member value hierarchicalSelector hands back, already
   typed: the instance's param_assign Rhs constant carries the MEMBER's typespec, typed or untyped
   parameter alike (pv02 `parameter int D = Cfg.A`: the member's `int unsigned`, not the declared
   `int`), and so does an instance continuous assignment's constant folded from it (same span and
   value; an untyped one gets the stamp, one typed by the declared type is re-pointed).
   NoReducTypespec's `DEBUG`. Abstains: `P.m[k]`, a nested read, an overridden parameter, a
   param_assign constant that already has a typespec.

Rank 7 is the import copy of a package struct parameter (src/ParamEmit.cpp, `emitParameters`):
v1.88's CompileHelper::getValue hands back a parameter's complex value, and
attachDeclParamTypespec now gives that pattern operation the declaring parameter's typespec,
parented at the operation (src/DesignCompile/CompileExpression.cpp:1040-1052, called at :1201 and
:1269). The two v1.87 rules that left the copy untyped no longer hold:

4. **§ importBailPatTs530** (`R11U530_BAILPATTS_OFF`). A copy whose flatten walk BAILS (a member
   wider than 64 bits) is typed: im01 im03 im05 (96-bit cast member), im08 (read in the child
   only: only the child's copy is typed). ImportedDoubleCastedParameter.
5. **§ importNestedPatTs530** (`R11U530_NESTPATTS_OFF`). A copy whose pattern has a NESTED struct
   member is typed: im06 (a port actual). AssignmentPatternInAssignmentPattern.

Both import laws fire only in a scope whose own source reads the parameter outside a parameter
declaration and outside a parameter override list (`readInBody530`): an override actual
(`#(.R(NEST))`, probe r10vearl108repro/m_nest108, grid im09) and a parameter initializer
(`parameter target_cfg_t TargetCfg = DefaultTargetCfg`, Surelog suite HierPathOverride and
uhdm2rtlil BitSelectOfParameterPassedToSubmodule) leave golden's copy bare; a first version
without that predicate regressed those three rows. The complete (flat, all members <= 64 bits)
walk keeps its bare ref (im07, unchanged).

`R11U530_TRACE=1` prints one line per firing and a `stamped N` summary for law 3.

## Grid (tools/probe/r11u530repro/run_grid.sh; golden = Surelog v1.88; uhdm-cmp / strict, pristine -> law)

| case | pristine 65303aebf | this pass | harness (tests/probe) |
|---|---|---|---|
| GI/gi01_else_nested | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:line(2)) |
| GI/gi02_outer_only | cmp-equal / strict equal | cmp-equal / strict equal | EQUAL |
| GI/gi03_else_if | cmp-equal / strict equal | cmp-equal / strict equal | EQUAL |
| GI/gi04_true_nested | NOT equal | cmp-equal / strict equal | EQUAL |
| GI/gi05_named_else | NOT equal | NOT equal | residue (tools/probe) |
| GI/gi06_else_nested_untaken | NOT equal | cmp-equal / strict equal | EQUAL |
| GI/gi07_direct_pkg | NOT equal | NOT equal | residue (tools/probe) |
| GI/gi08_case_nested | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(5)) |
| GI/gi09_loop_nested | NOT equal | cmp-equal / strict equal | EQUAL |
| GI/gi10_two_deep | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:line(2)) |
| GI/gi11_override | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:line(2)) |
| IM/im01_cast_member_import | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(1)) |
| IM/im02_const_member_import_cast | NOT equal | NOT equal | residue (tools/probe) |
| IM/im03_cast_member_bare_read | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(2)) |
| IM/im04_cast_member_qualified | NOT equal | NOT equal | residue (tools/probe) |
| IM/im05_whole_param_read | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(1)) |
| IM/im06_nested_pattern_port | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(1)) |
| IM/im07_flat_pattern_port | cmp-equal / strict equal | cmp-equal / strict equal | EQUAL |
| IM/im08_bail_read_in_child | NOT equal | cmp-equal / strict differ | STRICT_NOTEQUAL (differ:fullname(1)) |
| IM/im09_nested_override_bit | cmp-equal / strict equal | cmp-equal / strict equal | EQUAL |
| IM/im10_nested_override_struct | NOT equal | NOT equal | residue (tools/probe) |
| PD/pd01_pardim_default | NOT equal | cmp-equal / strict equal | EQUAL |
| PD/pd02_pardim_override | NOT equal | cmp-equal / strict equal | EQUAL |
| PD/pd03_pardim_2d | NOT equal | cmp-equal / strict equal | EQUAL |
| PD/pd04_localparam_dim | NOT equal | cmp-equal / strict equal | EQUAL |
| PD/pd05_pardim_overridden_param | cmp-equal / strict equal | cmp-equal / strict equal | EQUAL |
| PD/pd06_pardim_modlocal | NOT equal | cmp-equal / strict equal | EQUAL |
| PD/pd07_pardim_unpacked | NOT equal | NOT equal | residue (tools/probe) |
| PD/pd08_pardim_select_read | NOT equal | NOT equal | residue (tools/probe) |
| PV/pv01_untyped_param | NOT equal | cmp-equal / strict equal | EQUAL |
| PV/pv02_typed_param | NOT equal | cmp-equal / strict equal | EQUAL |
| PV/pv03_untyped_localparam | NOT equal | cmp-equal / strict equal | EQUAL |
| PV/pv04_untyped_override | NOT equal | cmp-equal / strict equal | EQUAL |
| PV/pv05_noreduc_copy | NOT equal | cmp-equal / strict equal | EQUAL |

Cases marked moved live in tests/probe/r11u530repro/cases/<grid>/<case>/ with a LAW file; the
residues stay in tools/probe/r11u530repro/cases/.

## Residues (first differing object, golden vs ours, on this pass)

- **gi05_named_else** (§ patMemberReadGenCondTs530): `else begin : e if (..)` — golden names the gen_scope_array `e` (the named
  else block) where ours names it `yes`; gen-scope naming, not this law.
- **gi07_direct_pkg** (§ patMemberReadGenCondTs530): a nested condition reading the IMPORTED package parameter `CFG` directly:
  golden types the module's import copy operands for the outer AND the nested condition
  (`work@dut.CFG`, vpiImported p); the in-place walk only ever looks at the instance's own
  parameters.
- **gi01, gi10, gi11** (STRICT_NOTEQUAL line): the taken `begin : yes` block nested in an unnamed
  else block spans `begin`..`end` in golden (10:15-12:8), its single item in ours (11:7-11:21).
  GenerateElseBlockNestedIf's `col(2)` is the same face. gi08 (fullname): a case item's
  `named_begin` named `.yes` in ours.
- **im01 im03 im05 im06 im08, ImportedDoubleCastedParameter, AssignmentPatternInAssignmentPattern,
  cond_pattern_packed_struct_array_elem** (STRICT_NOTEQUAL fullname): the stamped ref_typespec
  comes out with no vpiParent and no vpiFullName (golden `work@top`); the law sets both, and a
  later stage that re-emits the import copy's ref drops them. Not located.
- **im02_const_member_import_cast** (§ importBailPatTs530): `32'(A.Prefix)` on a 96-bit constant member: golden also types the import copy's
  operand (hierarchicalSelector, the member's logic_typespec); face A at an import copy.
- **im04_cast_member_qualified** (§ importBailPatTs530): `kp::A.Prefix` without import: the package operation's `vpiSize:96` (an earlier
  object, unrelated).
- **im10_nested_override_struct** (§ importNestedPatTs530): a nested pattern override into a struct formal: the child's elaborated
  `assign o = R.t[0]` folds to `1'b1` in golden, ours keeps the def-view select (shared object).
- **pd07_pardim_unpacked** (§ patMemberReadDimTs530): unpacked dimension `int P [Cfg.B]`: golden keeps a `hier_path` in the range, ours a
  constant.
- **pd08_pardim_select_read** (§ patMemberReadDimTs530): pd02 read `assign o = P[0]`: the elaborated select of the dimensioned parameter folds
  to a constant in golden, ours shares the def-view `bit_select`.
- Corpus rows of face A still CMP_NOTEQUAL: GenForIfaceLocalparamNestedGen (a nested read
  `CFG.BUS.DAT` in an interface localparam: the tagged_pattern / operation parenting of the
  interface's pattern), StructParamPatternInitCast (the package localparam read as a FUNCTION
  ARGUMENT `build_config(cfg_pkg::Base)`, then cast-size folds), genloop_inst_no_override_pkg_param_child
  (an import copy operand typed by a select `PKG_DEFAULT.accum_cnt[0][1:0]` under a concat).
  Rank 7 rows not moved: CastAssignmentPattern (a cast pattern `ent_t'{..}`), NestedFuncSameFormal
  (an operation's typespec in a nested call), iface_struct_field_param_width (the qualified
  `tif #(p::CFG_PER)` override copy), NoParamSubs / ParamNoSubst testflags, Tnoc.

## Predicted and measured movers

Prediction (tools/probe/r11u530repro/predict.py, predict_corpus.py; fenced names dropped by word
boundary inside the scripts): probe cases and corpus tests whose source has a struct, an
assignment pattern and one of the four shapes (PD a parameter dimension reading `X.y`, GI an
`if (X.y`, PV a parameter initialised by `X.y`, IM a package parameter with a pattern). Predicted
by name: NoReducTypespec (PD, PV), GenerateElseBlockNestedIf (GI), AssignmentPatternInAssignmentPattern
and ImportedDoubleCastedParameter (IM), the probe GI candidates (13, among them
v11u137repro/brk/cases/k06_nested_genif_in_genfor).

Measured on the final binary against the control sweep /tmp/int527 (HEAD 65303aebf), main-checkout
harness scripts with SLANG_UHDM set:

| stage | rows measured | moved | regressions |
|---|---|---|---|
| probe: 280 shape candidates + 300 random (seed 530) + the 50 r11u498repro / v11u498repro cases (629) | 629 | 1: v11u137repro/brk/cases/k06_nested_genif_in_genfor NOT_EQUAL -> STRICT_NOTEQUAL fullname(1) (a GI candidate) | 0 |
| Surelog suite: 35 shape candidates + the census rows + 60 random CMP_EQUAL (104 names, both modes) | 208 | NoReducTypespec d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal); GenerateElseBlockNestedIf d/t -> STRICT_NOTEQUAL col(2); AssignmentPatternInAssignmentPattern d/t -> STRICT_NOTEQUAL fullname(1) | 0 |
| uhdm2rtlil: 40 shape candidates + the census rows + 60 random CMP_EQUAL (112 names, both modes) | 224 | ImportedDoubleCastedParameter d/t -> STRICT_NOTEQUAL fullname(1); cond_pattern_packed_struct_array_elem d/t -> STRICT_NOTEQUAL fullname(2) | 0 |
| downstream (uhdm2rtlil plugin), 60 random CMP_EQUAL rows (seed 5300) | 60 | 0 (60 IDENTICAL, as the control) | 0 |
| sv-tests, 40 random EQUAL/DIFFERENT rows (seed 5301) | 40 | 0 (40 EQUAL) | 0 |

Every mover is a predicted name. cond_pattern_packed_struct_array_elem was not named before
measuring; it is an IM-shape corpus test (predict_corpus.py lists it). Before the
`readInBody530` override / parameter-declaration exclusions, the same measurement read three
regressions (probe r10vearl108repro/m_nest108, Surelog HierPathOverride d/t, uhdm2rtlil
BitSelectOfParameterPassedToSubmodule d/t), all import copies read only by an override actual
or a parameter initializer; the final binary reads them unchanged.

## Byte identity of the switch

`R11U530_OFF=1` on the final binary against the pristine /tmp/pris_65303aebf.bin: 74 of 74
databases byte-identical (every grid case in both trees and the first 40 probe candidates).
