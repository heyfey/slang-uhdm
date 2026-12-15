# v11u739repro: verification of pass 739

Verifier of r11u739repro (four laws about LAW-S bare typedef copies). Base
333323b29. The implementer's binary was rebuilt and its numbers reproduced.
Every clause was judged by object lists: idnew, per-key counts of golden,
base and patched, and the ref-to-actual map of each copy. A cell's verdict
was never enough, because the copies are invisible to both comparators.

## Verdicts

- § lawSCopyOwnsRange739 (COPYRANGE): ACCEPT.
- § lawSCopyPerDecl739 (PERDECL): ACCEPT WITH FIX. Three fixes:
  - § lawSCopyRespannedKept739v
  - § lawSCopyPropParent739v
  - § lawSCopyCloneKept739v
- § retNameRefChain739 (RETREFCHAIN): ACCEPT WITH FIX (§ retNameQualCopy739v),
  plus one named gap: a logic-vector return type.
- § unitImpParamTsOwnCopy739 (UNITPARAMTS): ACCEPT.

## Fixes

Each fix is under `fixOn(739, "R11V739_<NAME>_OFF")`, in UhdmExporter.cpp
final739. The pairs are listed in CLAUSES.

- RESPAN, § lawSCopyRespannedKept739v.
  - Problem: in held-out cell y04, the split gave each generate-scope
    declaration a parentless copy that carried the generate declaration's
    span. Golden never writes that object.
  - Fix: a shared copy whose own line is not its range's line keeps the
    base sharing.
  - Result: y04 idnew 0 in both modes; golden-only keys go from 66 (base)
    and 38 (implementer) to 45.
  - Cases: gs/genfirst, gs/genif and gs/genlast are the abstentions;
    gs/nogen runs the split and moves toward golden.
- PROPPARENT, § lawSCopyPropParent739v.
  - Problem: the split left a class property's copy parentless.
  - Golden parents a property's copy at the property, and a method local's
    copy at nothing.
  - Pair: pd/nested (go 12 to 1, idnew 0) against pd/nestedloc.
- RETQUAL, § retNameQualCopy739v.
  - Problem: when a return type is written `pk::r_t` in a module or
    interface function, the chain wrote an `r_t` copy with an alias.
  - Golden copies the qualified listing object and writes no chain.
  - Pair: rc/qmodfn against rc/qmodfnimp (import).
  - Results: rc/bifcfn goes from CMP_FAIL to STRICT_EQUAL; rc/bmodfn goes to
    oo 0.
- CLONESHARED, § lawSCopyCloneKept739v.
  - Scope: the locals of an out-of-body method's copy listed under a
    package that does not declare the class. This is the import view:
    `q::host_c::f` under package q.
  - Problem: the split gave those locals parentless plain-alias copies.
    Golden parents them at the reference and writes a chain.
  - Fix: abstain and keep the base binding.
  - Cases: r11u462 RV/rv04 idnew goes from 1 to 0; rc/cloneq.
  - A first predicate keyed on "several variables share one full name" was
    far too wide. On BuildUVMPkg vis went from 596 to 1471, so it was
    replaced by the package/class predicate. With the final predicate, every
    UVM row reads the implementer's exact distances.

## Identity

On the final binary, R11U739_OFF gives the pristine bytes and R11V739_OFF
gives the implementer's bytes. This holds on 203 case directories in both
modes: v11u739, r11u739, r11u462, and the master's y01 to y04. Each
R11V739_* switch alone restores the implementer's bytes on its own cell.

## Grid

The verifier's grid has 96 cells, run in both modes. 62 cells are
STRICT_EQUAL in both modes and are under tests/probe/v11u739repro/cases with
LAW files. The rest are residues under cases/ here. Every residue is idnew 0
except two:

- fe/oobref and fe/oobval read +1 range. The base already writes its own
  copy, which golden lacks, for a foreach index over a formal of an
  out-of-body method, and that copy already owned its range in the base.
  The copies this pass gives a range are golden's.
- y02 reads +1, for the same reason: three surplus return-variable clone
  copies from the base.

## Held-out cells y01 to y04

Both modes reproduced exactly. Object totals are golden/base/patched:

| Cell | Totals | Note |
|---|---|---|
| y01 | 436/383/438 | Missing: the module_inst import listing copies (6) and import_typespec 'p' |
| y02 | 839/765/822 | idnew 1, as above |
| y03 | 2069/1397/1547 | First difference: the real parameter decompile, "1.5" against "1.500000". Not this pass. |
| y04 | 681/631/652 | After RESPAN |

## UVM rows

Rows were run from the worktree path, so the `__FILE__` columns shift.
Base-to-patched deltas are comparable; main-path numbers are in the gate.

| Row | Binary | all | vis |
|---|---|---|---|
| SimpleUVM d | base | 12831 | 8721 |
| SimpleUVM d | implementer and verified | 9713 | 5589 |
| Scoreboard d | base | 12859 | 8683 |
| Scoreboard d | implementer and verified | 9743 | 5551 |
| BuildUVMPkg d | base | 8213 | 3537 |
| BuildUVMPkg d | implementer and verified (path-free) | 5212 | 596 |

BuildUVMPkg's ours-only objects rise from 320 to 373. Every ref_typespec key
above golden equals the base's count, with two exceptions:

- uvm_reg_addr_t: +2 from the base's foreach loop copies.
- uvm_bitstream_t: +1 from the base's surplus chain copy.

uvm_reg_data_t matches golden exactly: 215 copies and 400 ranges.

First decompile difference:

- SimpleUVM and Scoreboard: `__FILE__` path constants (a worktree artefact).
- BuildUVMPkg: `uvm_resource_types::rsrc_sv_q_t all[int]`. Golden writes an
  array_var; ours writes a logic_var. This is a base defect. Minimal source:
  cases/d8 (`typedef b q_t[$]` in a class, `t::q_t all[int];` as a method
  local).

## sv-tests sample (final binary, 39 rows)

- 19 UVM rows: content moved.
  - Up to 18 idnew per row: none is the pass's own. 8 are the base's
    foreach and struct-member copies of uvm_reg_addr_t, whose ^- parent is
    wrong in the base as well.
  - The unit-parameter copies (`int_typespec 149:1` and others) are golden's
    shape: own, and parented at the reference. The per-key count runs above
    golden only because the base's instance-side sharing differs from
    golden's.
- 20 class rows: no byte change.

## Hunks beside passes 735, 729 and 737

- UhdmExporter.cpp: none of those passes touches this file.
- ModuleEmit.cpp and TypeEmit.cpp: their hunks are far from ours. Ours are
  at 19246, 19420, 19913 to 19998 and 24574; theirs are at 17865, 26407 and
  on, 33773, 62411 and 69973.
- LawState.h: all three append after portCopyRt732, so the tail of that file
  conflicts textually.
- Possible semantic interplay, not a textual conflict:
  - 729: typedef element clones in emitTypedefs.
  - 737: buildStructTs.

## Prediction of the gate, written before it ran

- probe: regressions=0. Conversions are the implementer's seven:
  - r11u468 SP/sp07
  - r11u474 RG/rg11
  - AP/ap02 and ap04
  - PC/pc08 and pc26
  - VC/vc05

  The new cases of v11u739 and r11u739 are only-fresh.
- surelog: regressions=0, conversions=0.
- uhdm2rtlil: regressions=0, conversions=0.
  - const_func_case_chain moves toward golden: distance 24 to 6.
  - pkg_class_only reaches distance 0 (from 5).
  - Both stay STRICT_EQUAL.
- svtests: regressions=0, conversions=0. Only the UVM rows' content moves.

## Gate

The gate ran on the final binary (verified.bin), on the probe, surelog,
uhdm2rtlil and svtests stages. Exit status: 0.

| Stage | Result |
|---|---|
| probe | regressions=0, conversions=7, changes=0, only-fresh=118, only-committed=0 |
| surelog | regressions=0, conversions=0, changes=0, only-fresh=0, only-committed=0 |
| uhdm2rtlil | regressions=0, conversions=0, changes=0, only-fresh=0, only-committed=0 |
| svtests | regressions=0, conversions=0, changes=0 |

- probe: the seven conversions are exactly the predicted ones (STRICT_NOTEQUAL
  depth to EQUAL). The 118 only-fresh rows are the cases of r11u739 and
  v11u739.
- surelog: Earlgrey_0_1 read CMP_NOTEQUAL in both modes and did not time
  out.
- All stages match the prediction.

Key distances read on the gate's own databases (main checkout path) against
the cached goldens, with the control at 333323b29 as the base:

| Row (default mode) | base all | base vis | verified all | verified vis |
|---|---|---|---|---|
| SimpleUVM | 7937 | 3251 | 4819 | 119 |
| Scoreboard | 7971 | 3219 | 4855 | 87 |
| BuildUVMPkg | 8213 | 3537 | 5212 | 596 |

SimpleUVM and Scoreboard share the same first strict difference in base and
verified. Ours writes an `int index__` local in the `__m_uvm_field_automation`
begin of uvm_reg_mem_hdl_paths_seq (uvm_object_defines.svh:1674), and golden
writes no such object. This is not this pass.

## Content scan (gate against control 333323b29)

56250 pairs differ in bytes:

| Verdict | Pairs |
|---|---|
| STRICT_EQUAL (bytes only) | 55943 |
| ONLY_SWEEP (the new cases) | 118 |
| STRICT_NOTEQUAL | 187 |
| RAW_STRICT_EQUAL | 2 |

Every content mover was read by its key distance to its own golden, base
against verified, and by idnew.

- probe: 18 rows. They are the 7 conversions and the 11 moved cases read in
  item 3 (rv01, rv03, rv04, vc01, rv06, rv12, r01/r02 reduction, ut16, v16,
  l09). All move toward golden, and rv04 reads idnew 0.
  - r11u123canon t07_nested_struct_dag16 (RAW_STRICT_EQUAL) has the same
    object list. Run alone, base and verified write the same bytes and no
    law fires: it is not a mover.
- surelog: 9 rows, all moving toward golden.

  | Row (both modes) | base | verified |
  |---|---|---|
  | MiniAmiq | 44813 | 39732 |
  | SeqDriver | 42993 | 38836 |

  BuildUVMPkg, SimpleUVM and Scoreboard are given above.
- uhdm2rtlil: 4 rows, both modes, idnew 0.

  | Row | base | verified |
  |---|---|---|
  | const_func_case_chain | 24 | 6 |
  | pkg_class_only | 5 | 0 |
- svtests: 157 rows.
  - 156 are UVM rows whose distance falls (for example 12852 to 9664).
  - tnoc is RAW_STRICT_EQUAL with an unchanged object list (1096796 both).
  - idnew per row is 18 to 375. Read on the largest (uvm_test_init), none
    of these objects is a new object of the pass:
    - The 358 `constant '' 0:0 ^range` sit in the `int_typespec` ranges of
      the unit-parameter copies. Those ranges move toward golden (base 122,
      verified 301, golden 401). The key count runs above golden only
      because of the base's 224 `array_typespec` ranges, which golden
      lacks.
    - The parentless typedef copies above golden (UVM_FILE, uvm_action,
      uvm_reg_data_t, uvm_reg_addr_t) come from two base defects. First,
      the base's own copies for the uvm_pkg classes it lists in an
      importing package's view (`agent_a_pkg::uvm_component::...`): golden
      parents those copies at the reference, and they are unchanged here,
      which is the CLONE abstention. Second, the base's foreach and
      struct-member copies. Every uvm_pkg local the pass split now has
      golden's shape.

## Landing check (master, land-change 1a)

The verified patch on the head five landings later (passes 735, 729,
737, 738 and 736 beneath it; one textual conflict, in
src/law/LawState.h, both sections kept). Four held-out cells of the
master (`landing/y01` to `y04`: class declarations of package vector
typedefs, out-of-body methods, compilation-unit imports, boundaries)
and the 12 cases of the first pair of every law, in the default mode
and with `-elabuhdm`, control binary of the head against the landing
binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No cell holds fewer of golden's objects than the control.
- Golden's objects ours lacks, control to landing, default mode then
  `-elabuhdm`: y01 62 to 7 and 62 to 7; y02 94 to 37 and 28 to 3; y03
  690 to 540 and 546 to 436; y04 66 to 45 and 66 to 45. y01 and y02
  read STRICT_EQUAL before and after (the comparators do not read
  the copies); y03 and y04 stay CMP_FAIL for the causes of item 2.
- One key above golden's and the control's count, named in item 2:
  y02, default mode, `range` at 3:17 under `logic_typespec data_t`,
  golden 43, control 44, landing 46 (the base's surplus return-clone
  copies own a range now like every copy; one new object). No other
  key above; y04's generate-scope copies are gone with the verifier's
  RESPAN fix.
- The pass's own 163 cases (both directories, tests and tools) on the
  landing binary against the verifier's binary: the same bytes in
  both modes, all of them.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. The seven predicted probe conversions
(r11u468repro SP/sp07, r11u474repro RG/rg11, r11u478repro AP/ap02 and
ap04, r11u513repro PC/pc08 and pc26, v11u474repro VC/vc05) and no
other verdict; the 118 new probe cases read EQUAL. Content scan
against the control sweep of the head: the rows of item 3 and of the
verifier's scan and nothing else (11 older probe cases; BuildUVMPkg,
SimpleUVM, MiniAmiq and SeqDriver in both modes and Scoreboard in
the default mode; const_func_case_chain and pkg_class_only in both
modes, equal before and after; 156 rows of the sv-tests stage that
compile the UVM library).
