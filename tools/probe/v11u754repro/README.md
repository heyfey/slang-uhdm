# Pass 754, verifier (v11u754repro)

Verified: the implementer's pass 754 (tools/probe/r11u754repro), both
rounds, on cfb27f251. Surelog was never run on Tnoc, the sv-tests tnoc
row, Earlgrey_0_1, BlackBePipeInt or a UVM row: their goldens came from
the cache. Every cell runs with the exit status of our binary, uhdm-dump
and both comparators checked (all 0). Equality is judged with collection
on.

## Verdict per law

| law | verdict |
|---|---|
| § evalRunOpArgFormalTs754 | holds. C c4 and D d7 were CMP_FAIL in the elaborated view; their first divergence (`package p > function g > ... > operation > ref_typespec`) is the same on the base, and the stamps of the patched binary are golden's (two stamped operations, one in each package listing, on the same objects). The difference is the listing's structure, not the law: both cases moved to tools/probe as residues. The H cells are STRICT_EQUAL in both views. |
| § sysBitsClog2KeepsRun754 | holds (I and H cells reproduced). |
| § uninstIfaceParamEnumBare754 | holds; attacked with an array pattern, a conditional default, an untaken generate instance and a function returning the enum: equal in both views (K). Residue: a generate block's localparam (k1_gen_local_lp, nearer). |
| § tpFormalSharesDefaultTs754 | holds where it fires. Gap: golden moves the default's typespec to the last bare formal under a type-parameter override too (N q1 q4 q7 q8, module q9); the law abstains there with base bytes. An attempt to cover it (tpFormalOverrideFace754v) never reached its site under an override and was removed. Residue: with `parameter DATA_TYPE DEFAULT`, golden's moved typespec is parented at DEFAULT (Tnoc tbcm_selector; the base's parent differs as well). |
| § runOpArgBareByStatement754 | holds where it fires; no cell of the R grid (nesting, actual, callee, trigger; 62 cells) is further from golden and none has a new or lost object. Gaps where golden is bare and the law abstains with the base's stamp: a case item, and in an if arm a parameter operation, `f(x)+1`, a cast, `$bits`, a parameter member; in the body's own return a parameter, a literal, a parameter member; a continuous-assignment trigger. The clause "a call keeps the stamp" has no pair: golden is bare for a call actual (ia7). |
| § uninstIfaceTdPortConnected754 | holds with two verifier fixes. It listed tnoc_utils and tnoc_packet_if with objects golden has nowhere: struct_var locals in begin blocks (golden ref_var: § blockTdThroughPortRefVar754v) and logic_nets of subroutine locals minted in the tnoc_router and tnoc_fabric definitions (§ connIfaceSubNoStaleNet754v). W w5 / w12's alias was the base's subroutine defect: § subTdThroughPortShares754v binds golden's object; both are STRICT_EQUAL and moved to tests. Left: the base's per-definition surplus on the newly listed definitions (an import_typespec under the interface, parameter ref_typespec copies of tnoc_pkg), the same pattern the base writes for every interface it lists. |
| § uninstIfaceAliasVarNoNetType754 | holds; attacked under an untaken and a taken generate (X x2, x3: equal in both views). |
| typeParamDimsVarIsRefVar754 (R3) | CUT: the ref_var drops golden's range and its two constants (w02: four golden objects lost). The code is removed; R3 with R4 is the next cause. |

## Verifier laws

- **§ subTdThroughPortShares754v** (TaskFuncEmit.cpp; switch
  `R11V754_TDPORTSHARE_OFF`). A subroutine return, formal or local declared
  with a typedef written over a name taken through an interface port binds
  the port interface's typedef object § ifacePortTdSharesIfaceTs633 shares,
  never a clone at the use. Pairs: P p1 / p4, p2 / p2_localtd, p3 /
  p3_localtd. Abstains where 633 minted the object at the typedef itself
  (X x1, base bytes).
- **§ blockTdThroughPortRefVar754v** (StmtEmit.cpp; switch
  `R11V754_BLKTDPORT_OFF`). A block-item local (a begin of a subroutine or
  of a process) of such a typedef is a ref_var. Pair: U u8 / u5; u7 an
  always_comb.
- **§ connIfaceSubNoStaleNet754v** (ModuleEmit.cpp emitInterfaceDef, state
  `connIfaceDefs754v` in LawState.h; switch `R11V754_CONNNONET_OFF`). The
  definitions § uninstIfaceTdPortConnected754 connects emit their
  subroutines with no implicit-wire target. Evidence: the Tnoc row (golden
  mints offset / burst_length only in the first u_utils instance; ours put
  them and nine tnoc_packet_if locals in the tnoc_router and tnoc_fabric
  definitions). No minimal cell reproduced the stale target (U u6, u10, u11).

Every verifier law has its own switch; `R11V754_OFF=1` drops all three.

## Merge check (item 1)

rebased.bin equals the implementer's final2 on all 209 cells in both
views. `R11U754_OFF=1` gives base.bin's bytes on all cells and on the three
Tnoc rows. On the verified binary: `R11U754_OFF=1 R11V754_OFF=1` gives
base.bin's bytes on all 305 cells in both views; `R11V754_OFF=1` alone
gives rebased.bin's bytes on every cell but those of the cut R3 (w02, Y y1
y3 y4 y8 y9). Cells where a 752 law and a 754 law meet (X x1 to x3): x2 and
x3 equal, x1 abstains with base bytes. The neighbouring passes' probe
cases (750 to 756, both trees, 718 cells): byte-identical to base.bin.

## `--parent 1` (item 7)

On every cell uhdm-cmp reads equal on the base and whose bytes move:
no new parent difference (N q10 has the base's one; n1 none).

## Timing (item 4)

BuildUVMPkg and sv-tests chapter-16/16.10--property-local-var-uvm:
byte-identical to base, 5-8 s on both. Tnoc rows (default, testflags,
sv-tests): base 75 / 59 / 61 s, verified 103 / 94 / 85 s on a machine at
load 14 (rebased 46 / 53 s at a quieter moment); no timeout.

## Grid

305 cells (the implementer's 209 plus the verifier's R, P, N, U, X, K),
both views. No cell further from golden by verdict against the base except
D d2, E e2, E e3 in the elaborated view, where the line count of the dump
grows while the stamped operations are golden's (same as rebased.bin).
idnew against the base: the stamp ref_typespecs (C c4, D d7, toward
golden), Y y3's typespec at 6:38 under the type parameter (golden's).

## Residues

- C c4, D d7 (elaborated view): the package listing's structure, a
  pre-existing cause.
- P p3_local_inst: a logic_net actual (another cause).
- U u1, u2 _inst / _uninst, u6, u9: the interface port's actual (a
  logic_net in golden, the instance in ours), another cause.
- N q1 q4 q7 q8 q9 (override gap), q10 (module, one depth difference
  left, nearer).
- R grid gaps above.
- The Tnoc rows keep the base's per-definition surplus on the three newly
  listed interfaces.

## Surelog behaviour noted (not filed)

- R T t5_ca_n7_assign: golden stamps an actual with `q::f`'s formal
  (2:28) where the call names the `f` of another package: evalFunc
  resolves the callee by name across packages.

## Rule slips

Two `sed -i` edits during the pass (src/ModuleEmit.cpp's two call sites of
tpFormalSharesDefaultTs754, since restored by Edit to the implementer's
text, and the case X x1's dut.sv).

## Rows after the pass

First divergence (uhdm-cmp) on the verified binary, Tnoc default,
testflags and the sv-tests tnoc row alike: `ref_var
work@tbcm_selector.demux.demuxed_data` 54:29 in golden, a
`packed_array_var` in ours: the cut R3, with R4 (golden's typespec of
that ref_var keeps its range and an element typespec) the next cause.
Earlgrey_0_1 and BlackBePipeInt (both modes) and uhdm2rtlil
genvar_param_slice_by_struct_array_member stay EQUAL.

## Gate (probe, surelog, uhdm2rtlil, svtests; verified binary frozen)

Exit status 0. probe `regressions=0 conversions=0 changes=0
only-fresh=62` (the implementer's 33 cases and the verifier's 29, all
EQUAL); surelog and uhdm2rtlil `regressions=0 conversions=0 changes=0`;
svtests `regressions=0 conversions=0 changes=1`: generated/tnoc/tnoc
DIFFERENT -> TIMEOUT (120 s cap; the control's run took 106.1 s under the
gate's load). Against the prediction below, that change was not
predicted. The row alone on the same machine, alternating: base.bin 71.0
and 68.2 s, verified 74.1 and 72.6 s (+5 %, the three definitions
listed); the timeout is the cap under load, a risk the landing gate can
meet again.

Content scan against the control of cfb27f251: 64 rows moved. 62
ONLY_SWEEP (the new probe cases), NOT_EQUAL Tnoc default and testflags
(open; against golden by idlist keys no golden object lost, the objects
added are the base's per-definition surplus on the three listed
interfaces and the DATA_TYPE typespec at golden's place under another
parent); the sv-tests tnoc row has no database (TIMEOUT). One
RAW_STRICT_EQUAL probe row (bytes only).

## Gate prediction (written before the gate)

Probe stage: the verifier's new cases (tests/probe/v11u754repro, 29) and
the implementer's cases EQUAL; C c4 and D d7 left tests/probe. Surelog,
uhdm2rtlil and sv-tests stages: `regressions=0`, no verdict moves. The
content scan against the control of cfb27f251 moves the three Tnoc rows
(open, toward golden) and possibly open rows with typedefs through
interface ports used in subroutines.

## Landing check (master, land-change 1a)

The verified patch was written on the head before passes 758 and
757 and is landed on the head after them: a three-way apply without
a conflict; the change of each of the six sources equals the
verifier's tree line for line. On the landing binary, against the
control binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 62 equal cases of this pass (both directories): the landing
  binary gives the verified binary's bytes on every one and all
  read STRICT_EQUAL in both modes.
- Four held-out cells of the master (`landing/z01`: package width
  functions calling a log2 helper; `landing/z02`: an interface no
  instance elaborates and type-parameter formals; `landing/z03`:
  package function actuals in assignments and nested returns;
  `landing/z04`: interfaces no instance elaborates and
  type-parameter dimensions in subroutines): `z03` is equal before
  and after with the control's bytes; `z02` moves from CMP_FAIL to
  STRICT_NOTEQUAL on `line` in both modes; `z01` and `z04` stay not
  equal and move nearer golden in both modes (order-free distance
  17 to 10 and 226 to 137 dump lines in the parse view, 17 to 10
  and 232 to 143 elaborated; `z04` held four of golden's objects
  fewer than the base under the law that was cut: it holds all of
  them now). No cell holds fewer of golden's objects than the
  control and no reached key stands above golden's and the
  control's count.
- 33 further held-out cells of passes 745 to 758 and seven pair
  cells of pass 750: the control's bytes in both modes.
- The sv-tests tnoc row run alone: 73.5 s on the landing binary,
  77.1 s on the control (the limit is 120 s): the pass does not
  slow the row.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; 62 new probe
cases read EQUAL; the sv-tests tnoc row reads DIFFERENT as in the
baseline (no timeout in this run). Content scan against the
control sweep: Tnoc of the Surelog suite in both modes and the
sv-tests tnoc row (not equal before and after, nearer golden by
the verifier's reading), the new cases, and nothing else: no equal
row and no other open row moved.
