# v11u567repro: verification of pass 567 (§ assertActionScopeLastInst567)

Verdict: **ACCEPT** (no pristine-right, patched-wrong cell found; no fix made).

Base c4bd0e741 (265b8a15a plus the verified patch of pass 564). Matrix slang
v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Direction in every diff:
LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. The implementer's
patch applied as it is; the rebuilt binary is byte-identical to the
implementer's frozen binary (same md5).

## The rule, read again in Surelog's source

- CompileStmt.cpp:291-336 (paSeq_block) and :382-431 (paPar_block) make a
  `begin` / `named_begin` / `fork_stmt` / `named_fork` with a name at most;
  no full name is stored.
- UHDM scripts/classes.py:72-79: `VpiFullName()` synthesises the name from
  the parent chain (BaseClass.cpp ComputeFullName: the VpiName of every
  ancestor up to the design) the first time it is read, and caches it.
- UhdmWriter.cpp:4170-4174 (writeElabModule): each elaborated instance lists
  the definition's shared assertion vector and re-parents every assertion at
  itself, so the chain read at save time runs through the LAST instance
  written. The assertion object itself has no stored full name either
  (no setter in CompileAssertion.cpp), so the block and the assertion read
  the same instance: the law rides on § propAssertLastInstPath188's order and
  can be no more right or wrong than the assertion's own name.
- No reader of a block's full name runs before the save in Surelog's
  compile (the eight `VpiFullName()` reads of DesignCompile are classes,
  hier_path selects and a class typespec; UHDM's ExprEval reads a scope's
  name on an out-of-bound error path only), so nothing caches an earlier
  instance's name.

## Reproduction

The implementer's grid (tests/probe/r11u567repro/cases/AB, 15 cases):
every cell as its README states (11 pristine STRICT_NOTEQUAL -> STRICT_EQUAL,
4 controls STRICT_EQUAL on both). Driver `grid3.sh <root> <workdir>
<pristine> <patched> <case dir>...` (Surelog once per case; pristine,
patched, patched with R11U567_OFF=1 and with R11U567_ASSERTACTIONSCOPE_OFF=1;
uhdm-cmp then uhdm-strictcmp; byte comparison of both switched-off databases
with pristine's).

Moved rows through verify_golden.py (uhdm2rtlil corpus, both modes):
ibex_ex_block and ibex_prefetch_buffer read STRICT_NOTEQUAL differ:fullname
(8 / 4) on pristine and CMP_EQUAL strict equal on the patched binary.

Switch-off identity: with R11U567_OFF=1 and with
R11U567_ASSERTACTIONSCOPE_OFF=1, every case of AB and of this pass's grid,
and the four ibex databases (R11U567_OFF=1), are byte-identical to the
pristine binary's.

Residue statements of the implementer's README checked on two clusters:
AssignmentPatternInAssignmentPattern (`ref_typespec` golden `work@top`,
ours empty) and typaram_typedef_2d (record after the first full name: name
`pair_t` 12:11 golden versus `entry_t` 13:11 ours): both as stated.

## Attack grid (tests/probe/v11u567repro/cases/VB; residues under residue/)

| case | axis | pristine | pass 567 |
|---|---|---|---|
| b01_two_parents | instances in two parent modules (instantiated in reverse source order of the defs) | STRICT_NOTEQUAL | STRICT_EQUAL |
| b02_two_depths | depth 1 then depth 2 | STRICT_NOTEQUAL | STRICT_EQUAL |
| b03_two_depths_rev | depth 2 then depth 1 | STRICT_NOTEQUAL | STRICT_EQUAL |
| b04_inst_array | instance array `u_c [1:0]` | STRICT_NOTEQUAL | STRICT_EQUAL |
| b05_gen_loop | generate loop of three instances | STRICT_NOTEQUAL | STRICT_EQUAL |
| b06_gen_if_arms | both arms of a generate if, parent instantiated with P=0 and P=1 | STRICT_NOTEQUAL | STRICT_EQUAL |
| b07_parent_twice | a parent instantiated twice | STRICT_NOTEQUAL | STRICT_EQUAL |
| b08_two_tops | two tops `zz_top`, `aa_top` each instantiating the module | STRICT_NOTEQUAL | STRICT_EQUAL |
| b09_params_differ | different parameter values per instance, labelled block | STRICT_NOTEQUAL | STRICT_EQUAL |
| b10_assume_cover_seq | assume (else begin), cover sequence (begin), cover property (begin : cp) | STRICT_NOTEQUAL | STRICT_EQUAL |
| b11_in_always | concurrent assertion inside an always block (not shared) | STRICT_EQUAL | STRICT_EQUAL |
| b12_immediate | `assert #0`, `assert final`, immediate asserts with begin actions in always_comb and in a named initial, beside a shared assertion | STRICT_NOTEQUAL | STRICT_EQUAL |
| b13_gen_scope_assert | the assertion in a generate block of the module | STRICT_EQUAL | STRICT_EQUAL |
| b15_other_begins | function begin, always `begin : blk`, initial begin, generate block with an always begin, beside a shared assertion | STRICT_NOTEQUAL | STRICT_EQUAL |
| b16_nested_fork_begin | pass `begin : pass_b` holding `fork : f1` with named and unnamed begins, `else fork ... join_any`, two instances | STRICT_NOTEQUAL | STRICT_EQUAL |
| b17_iface_port_two_mods | interface instance passed to two modules | STRICT_EQUAL | STRICT_EQUAL |
| b18_iface_array | interface array | STRICT_NOTEQUAL | STRICT_EQUAL |
| b19_iface_in_sub | interface instantiated in a module instantiated twice, labelled block | STRICT_NOTEQUAL | STRICT_EQUAL |
| b21_bind | the module bound into a target (`bind dut chk ...`) | STRICT_NOTEQUAL | STRICT_EQUAL |
| b22_case_in_action | a case statement with begins in the action | STRICT_NOTEQUAL | STRICT_EQUAL |
| b23_expect_and_restrict | `restrict property`, `expect ... else begin` in an initial, beside a shared assertion | STRICT_NOTEQUAL | STRICT_EQUAL |
| b24_top_and_inst | a second, unrelated top | STRICT_NOTEQUAL | STRICT_EQUAL |
| b25_stmt_label | statement labels `else e_lbl: begin`, `f_lbl: fork` | STRICT_NOTEQUAL | STRICT_EQUAL |
| b26b_disable_iff | unlabelled assertion with disable iff, pass begin, two instances | STRICT_NOTEQUAL | STRICT_EQUAL |
| b28_genscope_two_inst | the assertion in a generate block of a module instantiated twice | STRICT_EQUAL | STRICT_EQUAL |
| b29_iface_genloop_modport | interfaces in a generate loop, passed through a modport | STRICT_NOTEQUAL | STRICT_EQUAL |
| b31_nested_imm_assert | an immediate assertion with its own begin inside the action | STRICT_NOTEQUAL | STRICT_EQUAL |
| b32_hier_arg | a hierarchical reference into a child instance in the action | STRICT_NOTEQUAL | STRICT_EQUAL |

No pristine-right, patched-wrong cell. Every switched-off database equals
pristine's byte for byte.

## Residues (wrong on both binaries; tools/probe/v11u567repro/residue)

1. **b14_var_in_action** (STRICT_NOTEQUAL on both): the law renames the
   labelled block (pristine's first difference, `named_begin act`), but the
   other objects inside the action keep the definition's prefix: `int_var k`
   golden `work@top.u_c.p_x.act.k`, ours `work@chk.p_x.act.k`; then
   `bit_select s`, `for_stmt`, the loop's `int_var i`. Golden synthesises
   all of them from the chain like the block; the renamer lists only
   ref_obj, hier_path, ref_typespec, property / sequence declarations, the
   assertion and (now) the four block kinds. Next: extend the renamer per
   kind on a grid, checking each kind is lazily named in Surelog (a
   bit_select inside a hier_path is stored, CompileHelper.cpp:2739).
2. **b30_mixed_order** (CMP_NOTEQUAL on both, uhdm-cmp's head a
   definition-view `logic_net clk`, the same on both): golden's last instance is
   `top.u_tail.u_c` (source order: generate loop `g`, instance array, `u_last`,
   `u_tail`); ours re-binds in the order instances first, generate blocks
   after, so the shared assertion and (with this pass) its block read
   `top.g[1].u_g`. This is § propAssertLastInstPath188's visit order, not
   this law's; pristine names the assertion the same way.
3. **b26a_prop_decl_one** (CMP_NOTEQUAL on both): a named property
   declaration with two instances, the known multi-instance structural
   difference of pass 188's grid; the block reads golden's name on the
   patched binary.
4. **b20_program**, **b27_checker** (CMP_NOTEQUAL on both): golden lists no
   assertion in the program / checker instance; ours does (program), or the
   checker instance differs at the top. Not this law's.

## Gate

Full gate (`tests/sweep.sh`, all five stages, exit 0) on the verified
binary (the implementer's binary, same md5: no fix was needed), at base
c4bd0e741:

    probe       regressions=0 conversions=1 changes=0 only-fresh=127
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0
    downstream  regressions=0 (not identical and not excused=0)
    svtests     regressions=0 conversions=0 changes=0

Pass 567's movers: probe r11u424repro/cases/UI/ui11 STRICT_NOTEQUAL ->
EQUAL; uhdm2rtlil ibex_ex_block and ibex_prefetch_buffer, default and
testflags, STRICT_NOTEQUAL differ:fullname -> CMP_EQUAL; 15 + 28 new probe
cases (r11u567repro AB, v11u567repro VB), all EQUAL. Pass 564's (on the
base, not yet in the baselines): TypeOperator and lrm_type_operator, both
modes, CMP_NOTEQUAL -> CMP_EQUAL, and its 84 new probe cases. No case of
passes 188 or 424 left EQUAL. Earlgrey_0_1 testflags read as its baseline
(the implementer's TIMEOUT did not happen again).
