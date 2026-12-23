# v11u543: verification of pass 543 (Surelog v1.88's per-parent genblk counter and the unnamed-block splice)

Verdict: **ACCEPT-WITH-FIX**. Base c862089fc (passes 541 and 542 landed; the work started at 84089ceea
and was rebased onto c862089fc; tests/LAWS.md regenerated). Direction in every note: LHS / golden =
Surelog v1.88; RHS = ours.

## Surelog citations (v1.88, 51a0770979)

All of them are as the implementer states. DesignElaboration.cpp:780-783 has the per-parent
`m_genBlkIndex.try_emplace(parent, 1)` (map at DesignElaboration.h:123). Line 1500 builds
`indexedModName` before the splice. Lines 1537-1539 hold the item loop. In reduceUnnamedBlocks_,
2849-2866 test the leaf with `find("genblk")`, which matches anywhere in the name, not only as a
prefix. ModuleInstance.cpp:383 sets `child->m_parent = this`, and 386-394 move the sub-instances up.
Elaboration runs once (elaborate(), lines 96-108) and no instance is deleted, so a stale-pointer
counter is ruled out.

## Reproduction

The implementer's 17 grid cases were rerun with a grid script that deletes the output before each run.

| binary | GB cmp/strict |
|---|---|
| pristine 84089ceea, and c862089fc | 16 NE/NE, g05 EQ/EQ |
| implementer at 84089ceea and rebased | 17 EQ/EQ |

The implementer's switch-identity claim holds when the output is deleted first. On the 17 cases with
`R11U543_OFF`, with `R11U543_GENBLKPERPARENT_OFF` alone and with the four switches set together, the
database is byte-identical to the pristine binary's.

## What broke, and the fix

There was no pristine-right, patched-wrong cell: 0 of 52 attack and grid cells. But 13 attack cells
read wrong under the law's own mechanism (cmp or strict), and so did 1 more that is pristine
strict-wrong. All of them are fixed under `lawFixOn(543, "R11V543_<X>_OFF")`, and `R11V543_OFF`
drops all four fixes.

| fix | switch | rule | cells |
|---|---|---|---|
| SUBSTR | R11V543_SUBSTR_OFF | Surelog's trigger is `find("genblk")`. A child whose name CONTAINS `genblk` (`my_genblk`) triggers only when it equals the parent's leaf, and a loop never does | A/a12 cmp |
| STALE | R11V543_STALE_OFF | a hoisted child that did not trigger keeps the spliced block as `m_parent`. A later splice of it rewrites the detached block's child list, so the tree keeps its level. A child of it that would trigger takes `m_parent` = the spliced block, and its path is `<spliced>.<c>` | A/a21 cmp, VC/c04 |
| DESCPATH | R11V543_DESCPATH_OFF | the instance path through the spliced block (getFullPathName) reaches every descendant of a non-triggering child: gen_scope_array and gate names. A descendant of a hoisted block takes its elaboration path for the gate terminals, `<spliced>.<child>.<grand>`. The hoist loop takes both bases from its parent's paths, not from the gen_scope chain | A/a01 a14 a18 a22, VC/c01 (pristine strict-wrong) c03 |
| SELTERM | R11V543_SELTERM_OFF | a SELECTED gate terminal (`o[1]`) names through the gen_scope chain, not the gate's instance path (golden `work@dut.genblk2.g2.o`, gate `work@dut.genblk1.genblk2.g2`) | A/a02 a13 a19 |

Switch check on the final binary, with the output deleted before each run:

- On the 52 grid and attack cells, `R11U543_OFF`, `R11U543_GENBLKPERPARENT_OFF` and the four law
  switches together each give 0 of 52 differing from the pristine c862089fc binary.
- `R11V543_OFF` gives 0 of 52 differing from the implementer's rebased binary.
- On 20 random probe cases and 20 random uhdm2rtlil rows (both modes, 60 databases):
  `R11U543_OFF` against pristine differs in 0, and `R11V543_OFF` against the implementer's binary
  differs in 0.

## Attack grid (cmp/strict; pristine c862089fc / implementer / verified)

| case | shape | pristine | implementer | verified |
|---|---|---|---|---|
| VA/a01 | depth 3: unnamed > unnamed > two unnamed ifs, gates | NE/NE | EQ/NE | EQ/EQ |
| VA/a02 | four siblings: if, if, case, for | NE/NE | EQ/NE | EQ/EQ |
| VA/a03 | unnamed, named, unnamed siblings | NE/NE | EQ/EQ | EQ/EQ |
| VA/a04 | loop body with two unnamed ifs | EQ/EQ | EQ/EQ | EQ/EQ |
| VA/a06 | two instances, parameters pick different arms | NE/NE | EQ/EQ | EQ/EQ |
| VA/a08 | case arms, each with two unnamed ifs | NE/NE | EQ/EQ | EQ/EQ |
| VA/a10 | a variable in the unnamed block | NE/NE | EQ/EQ | EQ/EQ |
| VA/a11 | an unnamed else-if arm | NE/NE | EQ/EQ | EQ/EQ |
| VA/a12 | named child `my_genblk`, then an unnamed if | NE/NE | NE/NE | EQ/EQ |
| VA/a13 | genblk1 trigger, then an unnamed for with gates | NE/NE | EQ/NE | EQ/EQ |
| VA/a14 | a non-trigger child with a gate grandchild | NE/NE | EQ/NE | EQ/EQ |
| VA/a15 | module instances in hoisted children | NE/NE | EQ/NE | EQ/NE (R1) |
| VA/a16 | an assign and a net in a non-trigger child | NE/NE | EQ/EQ | EQ/EQ |
| VA/a17 | case first, then an if | NE/NE | EQ/EQ | EQ/EQ |
| VA/a18 | two top unnamed blocks, two ifs each | NE/NE | EQ/NE | EQ/EQ |
| VA/a19 | loop > unnamed > two unnamed ifs | NE/NE | EQ/NE | EQ/EQ |
| VA/a20 | one child, with a variable | EQ/EQ | EQ/EQ | EQ/EQ |
| VA/a21 | depth 3, mixed, sibling counts 1-3 | NE/NE | NE/NE | EQ/EQ |
| VA/a22 | a non-trigger child holding a loop with gates | NE/NE | EQ/NE | EQ/EQ |
| VB/b01 b02 b05 | generate region forms | NE/NE | EQ/EQ | EQ/EQ |
| VB/b03 | direct nesting `if (1) if (1) begin` | NE/NE | EQ/NE | EQ/NE (R2) |
| VB/b04 | generate region, loop with named and unnamed if | EQ/EQ | EQ/EQ | EQ/EQ |
| VB/b06 | named child `genblk_x` | NE/NE | EQ/EQ | EQ/EQ |
| VB/b07 | named child `xgenblk1`, alone | NE/NE | NE/NE | EQ/EQ |
| VC/c01 | gate grandchild under a hoisted named child | EQ/NE | EQ/NE | EQ/EQ |
| VC/c03 | gate grandchildren under a trigger and a non-trigger child | NE/NE | NE/NE | EQ/EQ |
| VC/c04 | a non-trigger child with a named and an unnamed child | NE/NE | NE/NE | EQ/EQ |

The following cases were not moved into tests/probe:

- a05 (interface): NE in all three, a `logic_var` in an interface instance, not this law.
- a09: a module instance in the spliced block. Golden hoists; the older guard keeps the level.
  This is residue R3.
- c02: a NAMED parent whose name contains `genblk` is spliced by Surelog. This is residue R4.
- a07 and a24: slang rejects a reference to an unnamed generate block without
  `--allow-genblk-reference`.
- a23: illegal, since gates are not allowed in an interface.

## Residues (ranked)

1. **R1, A/a15.** Instance port high-conn ref_objs in a hoisted child use the elaboration path
   (`work@dut.genblk1.genblk1.x`); ours uses `work@dut.genblk1.x`. This is strict only, 9 fields.
2. **R2, VB/b03.** Direct nesting: the gate terminals of `if (1) if (1) begin` read
   `work@dut.genblk1.genblk1.a` in golden. This is strict only and pristine-wrong.
3. **R3, a09.** An unnamed block holding a module instance plus ifs: Surelog splices it. This is
   cmp-wrong in all three.
4. **R4, c02.** A named parent containing `genblk`, with a named child: Surelog splices it. This is
   cmp-wrong in all three.

## Gate (verified binary at c862089fc, compared with the c862089fc control rows)

| stage | rows | moves |
|---|---|---|
| probe (full) | 35970 | 1 conversion (r11u171repro/cases/G/g12_case_and_ifs_in_elseif NOT_EQUAL -> EQUAL); 46 new cases: 44 EQUAL, VA/a15 and VB/b03 STRICT_NOTEQUAL (fullname); 0 regressions |
| uhdm2rtlil, both modes | 3066 | 0 |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 conversions (GenBlockSiblingNames d/t, GenerateUnnamed d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal); 0 regressions |
| sv-tests | 2346 | 0 database moves; generated/rsd/rsd.sv SURELOG_CRASH -> TIMEOUT (no Surelog database either way; the single rerun was stopped by the machine's memory reaper) |
| downstream | 1533 | 0 |
