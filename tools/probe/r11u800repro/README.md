# Pass 800 (r11u800repro): two laws for one-field census heads (17, 7); heads 6 and 13 named, not taken

Targets: census heads 17 (named_fork vpiJoinType), 7 (int_typespec vpiSigned), 6 (constant vs operation) and 13 (ref_typespec vpiName) of the census taken before pass 789. Base: the pushed head 2f0581b9b4 (passes 769 and 771 to 795 landed). The base binary is the master's landing build of it. No independent verifier ran in this pass; the master's verify-pass follows.

Each law is proved on golden pairs in both views (`-parse` and `-elabuhdm`). The equal cases are under tests/probe/r11u800repro/cases. Residues, boundary cells that are not equal on either binary, and the head-13 evidence are under tools/probe/r11u800repro/cases. CLAUSES holds the clause table.

## Step 0: shapes of the heads

| Head | Cases still open | Shape | One rule? | Taken |
|---|---|---|---|---|
| 17 | v131_c_nest, f_two, h_three, g131_e_endlbl. The family also holds v131_b_empty, e_one, g_more and g131_c_nest, whose first divergence falls in other heads (fork_stmt, vpiEndLabel). | An EMPTY fork, named or unnamed. Golden v1.96 writes vpiJoinType and the end label; ours writes neither. | yes | law 1 |
| 7 | r10rgg8 L_1b1_it, L_2b11_it, L_8b101010_it, L_u0_it, L_u1_it, a_intret; r11u273 f03_unb1_int; r11u287 c05, k26; v11u287 ve21 | The return int_typespec of a function whose call a cont_assign folds to a binary literal: golden unsigned, ours signed. | yes | law 2 |
| 6 | v11u269 VO o09, o32, o41, o51, o65; v11u475 vx06, vx10; r11u301 a06; r11u173 x07; v11u304 vc16 | At least five shapes. (a) `^` at the parse-view instance clone of a select-Lhs cont_assign (o09, o32, o41, o51, o65). (b) `^` over a genvar (vx06). (c) `^` in an interface (vx10). (d) a ternary over an x-literal localparam (a06). (e) a cast in a generate-if (vc16). (f) an interface struct pattern (x07). | no | no |
| 13 | v11u206 a02, a04; r11u206 e04; r11u121 t43; r11u213 c04; v11u121 a2_child_twice; r11u298 cp18; r11u288 pc05 | The ref_typespec of a cast to a TYPE PARAMETER: golden names it after the parameter, ours leaves the name empty. | no (see below) | no |

### Which cases a fix of the first divergence makes equal

- Head 17: all 8 cases. The fork fields are the whole difference in both views. v131_g_more also moves one int_typespec in the unreached tail, and that does not fail either comparator.
- Head 7: the parse view (the view the probe stage reads) of L_1b1_it, L_2b11_it, L_8b101010_it and L_u0_it differs by that one line, so these 4 convert. L_u1_it, a_intret and f03_unb1_int first differ at the folded `'1`: golden has a fresh INT:4294967295 at the assignment, ours shares the definition's constant. They move one line toward golden. r11u287 c05, k26 and v11u287 ve21 fold the call to a different value (golden INT:4294967295 vpiConstType 7, ours UINT:1). That is another fold rule, and our law does not reach those cases.

## Law 1: § emptyForkJoinTail800 (R11U800_EMPTYFORKJOIN_OFF)

Site: src/StmtEmit.cpp, at the join-tail gate of § parBlockJoinTailAfterFirstItem131.

§ parBlockJoinTailAfterFirstItem131 reproduced a quirk of Surelog up to v1.93. The par_block loop stepped off the end of an empty fork's child list, so the join keyword was never typed and the end-label search started one node past it.

Surelog v1.96 CompileStmt.cpp:439-475 has an `isJoin(item)` test ("An empty `fork ... join : label` starts at its join keyword"). The loop now stays on the join keyword of an empty fork, so:
- the fork types its join keyword (vpiJoinType 2 for join_any, 1 for join_none, nothing written for join);
- a named fork records its end label.

The pin move to v1.94 opened every case of law 131's family (results/moved_by_surelog-v1.94.txt). The new law takes over every cell law 131's gate held, and law 131's code is not edited. With the switch set, the binary writes the base's bytes.

Grid: tests/probe/r11u800repro/cases/F, 10 cells, all STRICT_EQUAL in both views on the patched binary.
- f01 to f05: empty forks, named and unnamed, all three joins, with and without end labels.
- f06 and f07: controls, `fork join` and a non-empty fork, already equal on the base.
- Placements: f08 a task, f09 a generate-for of three iterations with a generate-if and instances inside, f10 a class method in a package.

Census cases converted, all STRICT_EQUAL in both views:
- r10v131repro: v131_b_empty, v131_c_nest, v131_e_one, v131_f_two, v131_g_more, v131_h_three;
- r10uvm131repro: g131_c_nest, g131_e_endlbl;
- tools/probe/v11u599repro/residue/s_fork_2 (a residue directory, not gated).

## Law 2: § sharedRetBinUnsignsIntTs800 (R11U800_RETBINUNSIGN_OFF)

Site: src/ModuleEmit.cpp, retLitShareDrain273, right after § fnRetLitRhsSharesDefConst273 installs the definition's return constant as the elaborated cont_assign's Rhs.

Surelog v1.96 UhdmWriter::writeCont_assign reduces the elaborated Rhs and runs CompileHelper::adjustSize(tps, ...) on the constant, where `tps` is the left side's typespec (the bound signal's). adjustSize (CompileHelper.cpp:4613-4626) handles a vpiBinaryConst whose typespec is an int_typespec this way:

    if (!signedLhs) itps->VpiSigned(false);

`signedLhs` is true only for an int, logic or bit typespec with vpiSigned. The shared return constant's typespec is the FUNCTION's return int_typespec, so in golden the function's own return type reads unsigned: it is one object, and the change shows wherever that object is referenced.

The law: when the shared constant is BIN with no x or z digit, its typespec is an int_typespec, the left side is typed and that typespec is not signed, clear vpiSigned on that int_typespec.

Grid: tests/probe/r11u800repro/cases/H, plus tools/probe/r11u800repro/cases/H for the cells that are not equal on either binary.
- Converted, STRICT_EQUAL in both views: h01, h04 (the function in the top module), h10 (`'0`), h11 (`4'b1010`), h12 (two instances), h16 (bit [31:0] left side).
- Controls, equal on both binaries:
  - h02 (the call is not folded), h03 (the function is not called), h06 (the call is in an initial);
  - the boundaries h05 (`return 1`, UINT), h07 (signed left side), h08 (`1'h1`, HEX), h09 (an integer return), h15 (an int left side).
- Not equal on either binary, unchanged by the law:
  - h17 (`1'bx`) and h18 (part-select left side) are boundaries: golden keeps vpiSigned;
  - h13 (a generate-for with a select left side) keeps vpiSigned in golden;
  - h14 (a package function) is the abstention.

Coverage: golden clears the bit in 7 grid cells (h01, h04, h10, h11, h12, h16, h14). The law reproduces it in 6; h14 is the abstention.

Census cases converted: r10rgg8repro/cells L_1b1_it, L_2b11_it, L_8b101010_it, L_u0_it. They are STRICT_EQUAL in the parse view. In the elaborated view uhdm-cmp still differs at the position of an unreached cont_assign, as on the base.

Moved toward golden, still not equal: L_u1_it, a_intret and r11u273 FR/f03_unb1_int (one dump line closer in both views).

## Head 13: not one rule (evidence tools/probe/r11u800repro/cases/C)

- Casts to a type parameter in a module body, a generate-if or a generate-if with an override are equal on the base: c01, c02, c04, c05, c08, c09.
- In a generate-FOR, golden does not resolve the cast's type at all. The ref's actual is an `unsupported_typespec (t)`, where ours binds the default's logic_typespec (c06, no override, first divergence the actual).
- With a type override, golden also names the ref `t` (c07). The census cases (v11u206 a02, a04, r11u206 e04, r11u121 t43, r11u213 c04, v11u121 a2_child_twice) are that sub-shape, but golden there resolves the actual to the override's logic_typespec. Our c07 does not show that: two rules, whose boundary between resolved and unsupported is not decoded.
- The class sub-shape (r11u298 cp18, r11u288 pc05) binds the actual to the default's typespec and names the ref, where ours binds an unsupported_typespec.
- Left for a pass that can decode the generate-for binding (Surelog's compileTypespec fallback inside a loop generate).

## Head 6: not one rule

The VO cases (a) are one rule, but a wider one than `^`.
- § selOpFoldReducibleKinds269v keeps the operation for every kind whose raw reduceExpr result the general fold does not write.
- Since v1.88, golden reduces `^` as it reduces `&` (UINT, size 64, no span).
- The `&`, `|`, `<<`, `-` and `*` twins (tools/probe/v11u269repro/cases/VO o02 to o08, o11 and others) are open in the same way.

A law for `^` alone would be fitted to these cases. The rule is the raw reduceExpr encoding per operator class at the select-Lhs clone, and it is left for a pass of its own. Shapes (b) to (f) are singles.

## Checks

- Switch-off identity: with R11U800_OFF=1 the patched binary writes the base's bytes on all 314 cells that give a database, in both views. The cells are the pass's cases, the target cases, the r10v131 and r10uvm131 families, and the neighbours. The 6 cells slang rejects give no database on either binary (exit 3 on both).
- Neighbours, both views: 243 tools/probe cells (every tools/probe case with a fork, and the directories of r10rgg8, r10vrgg8, r10rgg9, r10rgg10, r10rgg12, r11u273, v11u273, r11u795, v11u795, r11u539). One cell moved, v11u599repro residue/s_fork_2, NOT_EQUAL to STRICT_EQUAL in both views; the others keep their bytes.
- Objects: 0 of the 60 moved cells (both views) hold an object (kind, name, parent kind) above both golden's and the base's count. Neither law mints an object: law 1 writes two fields, law 2 clears one.

## Predicted movers

- Probe stage, conversions (8 + 4): r10v131repro v131_b_empty, v131_c_nest, v131_e_one, v131_f_two, v131_g_more, v131_h_three; r10uvm131repro g131_c_nest, g131_e_endlbl; r10rgg8repro cells L_1b1_it, L_2b11_it, L_8b101010_it, L_u0_it. Plus the new cases of this pass.
- Moved toward golden, still NOT_EQUAL: r10rgg8repro cells L_u1_it, a_intret; r11u273repro FR/f03_unb1_int.
- Suite stages: no row. No empty fork stands in the sv-tests, Surelog or uhdm2rtlil sources searched. The folded-return suite row Rggen (pre_decode) returns `logic`, which the law does not read.

## Gate

One gate on the final binary, stages probe, surelog, uhdm2rtlil and svtests (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`), exit 0:

- probe: `regressions=0 conversions=12 changes=0 only-fresh=24 only-committed=0`. The 12 conversions are exactly the predicted ones: the 8 cases of law 131's family and the 4 r10rgg8 cells. The 24 fresh rows are this pass's cases, all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

Content scan against the landing sweep of the base: 39 rows moved in content.
- 24 are this pass's new cases (ONLY_SWEEP).
- 12 are the conversions.
- 3 are the predicted moves toward golden: r10rgg8 cells L_u1_it, a_intret and r11u273 FR/f03_unb1_int.
- No suite row moved. Two pairs read RAW_STRICT_EQUAL, bytes only: r11u123canon arms/t07_nested_struct_dag16, and sv-tests tnoc, which is read by the raw walk.

## Residues

- r10rgg8 L_u1_it, a_intret and r11u273 FR/f03_unb1_int: the folded `'1` at the elaborated cont_assign. Golden has a fresh INT:4294967295 constant typed by a ref to the return int_typespec, where ours shares the definition's BIN constant.
- r11u287 EV c05, k26 and v11u287 VE ve21: the call folds to INT:4294967295 (vpiConstType 7) in golden, UINT:1 in ours. Their int_typespec vpiSigned lines are a second face.
- tools/probe/r11u800repro/cases/H/h14_pkg_fn: a package function's folded return is not shared by § fnRetLitRhsSharesDefConst273, so the law does not fire, and golden clears vpiSigned there too.
- Heads 6 and 13: see above.

No Surelog bug found that the LRM decides. The unsupported_typespec of a cast to a type parameter in a generate-for (c06) looks like an unresolved binding, but it has no effect the LRM names in a database.
