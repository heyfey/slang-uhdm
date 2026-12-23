# r11u509 — § genRegionEveryItem509 and § genCaseCallNameSpan509: Surelog v1.88 compiles every item of a `generate ... endgenerate` region

Base f5f8b80fa (v1.88 matrix, passes 494 to 508 landed, pass 506 included). The pass started on b06becba0
and was rebased onto f5f8b80fa when pass 506 landed; every number below is from the rebased law binary
against the HEAD pristine binary /tmp/pris_f5f8b80fa.bin. LHS is always golden (Surelog v1.88), RHS ours.
No independent verifier has run on this pass yet.

## The brief's two heads

- **26 generated/basejump rows** (`width_p'(reset_val_p)` at bsg_dff_reset.sv:17; ours gave the untyped
  parameter a ref_typespec to the cast's int_typespec). Pass 506 covers all of them: § paramSizeCastLogicTs506
  writes the cast's logic_typespec `[P-1:0]` and § paramSizeCastNoParamTs506 stops the cast from stamping the
  parameter (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:3254-3326: a bare value-parameter
  name as the casting type is a size cast, and compileTypespec() of the parameter is never called). This pass
  adds no cast law. Measured: on b06becba0 + the 506 patch alone, the 26 rows go DIFFERENT -> EQUAL. On HEAD
  pristine the basejump family reads 354 EQUAL, 1 DIFFERENT (bsg_imod_range), 5 SURELOG_ONLY. Grid cases/W:
  - with `--top top` (the sv-tests shape), w03-w12 are EQUAL with 506 and NOT_EQUAL without it (w10, a
    gen-if, is EQUAL on both);
  - in the gate shape (no top), w04, w05, w06 and w12 are EQUAL. They moved to tests/probe with the 506 law
    names in their LAW files;
  - w03 and w07-w11 are residue R6.
- **bsg_imod_range** (a golden-only cont_assign in the region's begin). This is the rule below.

## The rule (Surelog 3112f1ffc6, in the v1.88 pin 51a077097)

- third_party/Surelog/src/DesignCompile/CompileGenStmt.cpp:66-114, the `paGenerate_region` branch of
  compileGenStmt:
  - :85-92 walk the region's item sibling chain up to ENDGENERATE and concatenate what `compileStmt` returns
    for EACH item. Up to v1.87 only `fC->Child(id)`, the first item, was compiled; § uninstDefGenRegionCaUnlisted428
    and the comment at the def-view generate loop in src/ModuleEmit.cpp describe that v1.87 rule.
  - :95-114 wrap the statements in ONE begin, or in a named_begin when `fC->Child(fC->Child(first item))` is
    a label, i.e. the first item is a named block.
- What compileStmt returns per item, measured on golden grid cases/G:
  - a cont_assign per continuous assign (CompileStmt.cpp:990);
  - the gen_if / gen_if_else / gen_case of an if-generate or case-generate;
  - the always / initial of a process;
  - a ref_module per instance;
  - a param_assign per localparam;
  - an `assignment` per variable declaration;
  - the statements of a bare block, flattened. A block that is the first item also names the begin (r10).
    A later named block does not (r12).
- A genvar declaration, a loop-generate and a net declaration return nothing. This is why bsg_imod_range's
  begin holds only `assign o = remainder[iters_p][...]` (bsg_imod_range.sv:56) after `genvar i;` and the loop.
- A case-generate's condition and item expressions go through compileExpression (CompileGenStmt.cpp:239-262).
  That is the call the if-generate condition makes at :133, so a function call there is located at its
  callee name. § constCallNameSpan137 places the if-condition the same way. v1.87 never wrote these: a
  region's case-generate was never its first item in const_func and StringRange.

## The laws

| law | switch | site | what |
|---|---|---|---|
| § genRegionEveryItem509 | R11U509_GENREGIONITEMS_OFF | src/ModuleEmit.cpp emitDefGenStmts: `regionTakes509` and the hook at the top of the members loop; the `GenerateRegion` arm at the top of `emitBranch` | a module definition's explicit region becomes ONE gen_region whose begin is emitBranch over every region item (bare blocks flattened, first-item label names the begin), emitted at the region's first member; the region's other members are skipped by the old per-member arms |
| § genCaseCallNameSpan509 | R11U509_CASECALLSPAN_OFF | src/ModuleEmit.cpp emitCaseItem's item expressions, the top-level case-generate condition, the nested case-generate condition in emitBranch | `boundCallNameSpan` set while they are emitted (func_call at the callee name / package scope, the § constCallNameSpan137 arm) |

- `R11U509_OFF` drops the pass. `R11U509_TRACE=<dir|1>` lists each region the law takes
  (`§ genRegionEveryItem509 <prefix> <line>`). There is no LawState.h section: the pass has no state.
- When § genRegionEveryItem509 takes a region: only when some item the v1.87 path drops contributes.
  - That is any contributing item after the first, or a first item that is a continuous assign, a process,
    an instance, a declaration, a localparam, or an unnamed block with contributing members.
  - A region whose only contribution is a first if/case/named block keeps the old path and its bytes. So
    does a region of genvars and loops only (i04).
- What § genRegionEveryItem509 abstains on:
  - interfaces (CompileInterface's own path; r21 is the same on both binaries);
  - programs;
  - the elaborated view, which has no gen_region.
- emitBranch already skips loop-generates as CompileStmt does, and its process, CA, instance, localparam and
  declaration arms are the generate-block body emitters. Its `astBlock` for a region is the module body,
  where slang hoists the region's members.
- Bytes: with `R11U509_OFF=1`, the law binary is byte-identical to /tmp/pris_f5f8b80fa.bin on all 48 grid
  cases, in tests/probe and here. With the law on, the not-taken cases i01, i04, r21 and w03-w12 are
  byte-identical too.

## Grid (grid.sh; golden Surelog v1.88 `-parse -nobuiltin -nocache -sv`, ours `--single-unit --nobuiltin`, the check_probe shape; `TOP=top` adds `--top-module top` / `--top top`)

Gate shape (no top), HEAD pristine -> law:

| cases | HEAD | law | lives in |
|---|---|---|---|
| G i02, i03, i05, i06, r03-r12, r14-r18, r20, r22 (regions: CA after genvar/loop, CA only, CA+CA, if+CA, CA+if, genvar+if, CA+always, decl+CA, loop+if, named block+CA, case+CA, CA+named block, CA+initial+always_comb, CA+decls, if/else+CA, two regions, bare ifs around a region, instantiated, loop+CA) | NOT_EQUAL | EQUAL | tests/probe |
| G i04 (genvar + loop region, CA outside) | EQUAL | EQUAL | tests/probe (abstention control) |
| P p01-p04 (processes in a region, either order, after `integer i`) | NOT_EQUAL | EQUAL | tests/probe |
| G r23, r25 (region with a case-generate over a function call, plus a CA) | NOT_EQUAL | EQUAL | tests/probe (both laws) |
| G r26 (region whose only item is that case-generate) | STRICT_NOTEQUAL endcol(2) | EQUAL | tests/probe (§ genCaseCallNameSpan509) |
| W w04, w05, w06, w12 | EQUAL | EQUAL | tests/probe (pass 506's laws) |
| G r13, r19, r21, r24, i01; C c01-c04; W w03, w07-w11 | NOT_EQUAL | NOT_EQUAL | tools/probe (residues) |

With `TOP=top` (the sv-tests shape), r08 and r15 read NOT_EQUAL (R2), i01 reads EQUAL, and the rest of G is as above.

## Predicted and measured movers (law vs HEAD pristine, main-checkout harness, --jobs 2)

Predictions came from the textual scanners regscan.py and casescan.py over tests/probe, the Surelog and
uhdm2rtlil test trees and every sv-tests row's file list. Fenced paths are dropped by word boundary before
any file is opened.

| set | rows | predicted | HEAD | law | moved |
|---|---|---|---|---|---|
| sv-tests basejump family (whole) | 360 | bsg_imod_range only | 354 EQUAL, 1 DIFFERENT, 5 SURELOG_ONLY | **355 EQUAL**, 5 SURELOG_ONLY | bsg_imod_range DIFFERENT -> EQUAL |
| sv-tests, 40 random non-basejump (seed 5091) | 40 | none | 27 EQUAL, 3 DIFFERENT, 7 BOTH_REJECT, 3 SURELOG_ONLY | same | 0 |
| probe: region scan hits (r10vearl108repro/m_gen108, r11u428repro GR gr05 gr06 gr10 gr12, v11u428repro VG vg01 vg03 vg04 vg07 vg08 vg10) | 11 | all 11 | 11 NOT_EQUAL | **11 EQUAL** | 11 up |
| probe: case-call scan hits | 13 | none (procedural cases, or no call in a gen case) | 13 EQUAL | 13 EQUAL | 0 |
| probe: 300 random gate cases (seed 509) | 300 | none | 266 EQUAL, 17 STRICT_NOTEQUAL, 17 NOT_EQUAL | same | 0, strict detail 0 |
| probe: this pass's cases | 33 | 28 up | 27 NOT_EQUAL, 1 STRICT_NOTEQUAL, 5 EQUAL | 33 EQUAL | 28 up (`R11U509_OFF=1` reproduces HEAD) |
| Surelog suite: region hits, cast-width rows, SplitFile (26 names, both modes) | 54 | StringRange, GenRegionMultiItem | 8 CMP_EQUAL, 22 CMP_NOTEQUAL, 24 SLANG_REJECT | 10 CMP_EQUAL, 20 CMP_NOTEQUAL | StringRange d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| uhdm2rtlil: region hits + cast-width rows (38 names, both modes) | 76 | const_func, rotate, gen_region_bare_always | 30 CMP_EQUAL, 42 CMP_NOTEQUAL, 2 STRICT_NOTEQUAL, 2 SLANG_REJECT | 34 CMP_EQUAL, 38 CMP_NOTEQUAL | const_func d/t, rotate d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |

- StringRange, const_func and rotate were EQUAL in the v1.87 baselines (results/golden_surelog.csv,
  results/golden_uhdm2rtlil.csv). v1.88 had moved them, and this pass restores them.
- Split by law:
  - § genRegionEveryItem509 alone (pass 506 switched off on the b06becba0 build) gives rotate EQUAL, and gives
    StringRange and const_func STRICT_NOTEQUAL endcol(4): the case-generate's func_call spans.
    § genCaseCallNameSpan509 then makes those two strict equal.
  - BasicOh, genscope_cont_elem_write_not_mem and jeras_tcb_gpio (an interface) do not move, as predicted.
- Not converted, though predicted to move: GenRegionMultiItem d/t and gen_region_bare_always d/t. Their region
  begins now match golden; the next head is R1.
- No row moved away.

## Residues (first differing object, LHS golden)

- **R1** GenRegionMultiItem, gen_region_bare_always (both modes): golden's definition lists no module-level
  `always` for the processes written in the region; ours lists them (uhdm-cmp `module_inst` vpiProcess
  count). Grid p01-p04, which have no loop-generate and no for loop in the always, are EQUAL, so the
  distinguisher is not decoded yet. A sibling of § uninstDefGenRegionCaUnlisted428: CompileModule's
  definition walk stops at the region.
- **R2** r08, r15 under `--top top`, and r13, r19 in either shape: the region's declarations, localparams
  and instances are listed at module level by ours. Golden lists none for a definition no instance reaches:
  - r13: ours-only `ref_module u`;
  - r19: the localparam `k_lp` listed, and the folded `3` vs ours' operation;
  - r08, r15: ours-only `logic_net w`.
  This is the § uninstDefGenRegionCaUnlisted428 rule, extended to declarations.
- **R3** r24, c01-c04: a call in a BARE (region-less) generate condition or case item gets golden's
  `vpiFunction` binding and ours does not (`function: (work@dut.f)` golden-only). The spans are now
  equal. Inside a region golden leaves it unbound, as ours does.
- **R4** r21: an interface region; vpiActual on ours' interface cont_assign refs (pre-existing, unchanged).
- **R5** i01: a no-top case with default-less parameters (design `work@dut` vs ours `work@top`), pre-existing.
- **R6** W w03, w07-w11 without a top: the same default-less-parameter elaboration head as R5. They are
  EQUAL with `TOP=top`.

## Where the basejump heads go next

None are left: with this pass the basejump family is 355 EQUAL and 5 SURELOG_ONLY, of 360. The open
v1.88 region heads are R1 (2 rows, both modes) and R2.
