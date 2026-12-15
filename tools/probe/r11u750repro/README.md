# Pass 750 (implementer): the Earlgrey_0_1 row

Target: the Earlgrey_0_1 row of the Surelog suite, both modes. On base
da0f33232 it read CMP_NOTEQUAL in both modes. Surelog was never run on the
row: its goldens came from the cache. No independent verifier ran in this
pass; the verify-pass is the master's.

| mode | base | pass 750 |
|---|---|---|
| default | CMP_NOTEQUAL; 22791 keys only in golden, 9756 only in ours | STRICT_EQUAL, 2173945 objects; 22760 and 9756 |
| testflags (`--elabuhdm`) | CMP_NOTEQUAL; 26882 and 13679 | STRICT_EQUAL, 1343911 objects; 26851 and 13679 |

Keys are the `idlist195` keys (kind, name, line, parent kind and name),
collection on. The keys that stay are objects neither comparator reaches.
The largest group is cause 1 of the brief: the parentless param_assigns of
generate localparams. All 1152 of them are in golden's weakly referenced
tail. Cells A a1 to a3 read STRICT_EQUAL on the base in both modes, so they
are not a cause of the row. Causes 2 and 3 of the brief only move parents:
the row reads STRICT_EQUAL without `--parent`, and with `--parent 3` it
reads 12398 (default) and 11262 (testflags) objects whose parent differs.

## Chain of divergences

| # | mode | first divergence | cause | law |
|---|---|---|---|---|
| 1 | both | prim_present sbox4_32bit, a for-init literal in the elaborated function body: golden leaves it unstamped, ours stamped it | Surelog does not run a call whose argument select stays unreduced (UHDM ExprEval evalFunc, the set-args loop, reduceExpr and get_value with a shared invalidValue) | § selectActualStopsRun750 |
| 2 | testflags | a call argument `P + 1` style constant operation: golden has no typespec on it, ours stamped the formal's | the formal-typespec stamp of call arguments | § constOpArgBare750 |
| 2 | default | prim_present `assign data_state_sbox = ...` in gen_round.gen_enc.gen_d64: the Lhs was bound to a variable two generate blocks out, golden leaves it unbound | the walk is one hop | § lhsAncestorOneHop750 |
| 3 | both | u_ram1p_ram_main `Aw = vbits(Depth)`: golden UINT:14, ours INT:14 | Surelog's vpiConditionOp returns the taken arm's own constant when it is sized | § ternArmUintKept750 |
| 4 | both | usbdev `localparam int NEndpoints = usbdev_reg_pkg::NEndpoints;` beside `import usbdev_reg_pkg::*`: the elaborated phantom's typespec. Golden has the package's int_typespec 10:13, ours had the own 91:14. uhdm-cmp shows it as `package usbdev_reg_pkg` against `<null>` (the copy's vpiInstance) | the own value is the package parameter's constant | § phantomSelfReadKeepsImportTs750 |
| 5 | default (strict `actual`) | prim_fifo_sync `assign fifo_empty = (fifo_wptr == fifo_rptr);` in gen_normal_fifo under u_hmac (4 objects): golden binds hmac's `fifo_empty`, ours the own local | UhdmWriter writeCont_assign re-binds the Lhs of an operation Rhs to bindVariable's answer, which climbs module instances | § ancestorLhsRebind750 |

After 5 the row reads STRICT_EQUAL in both modes; no chain is left.

## Laws

- **§ selectActualStopsRun750** (TaskFuncEmit.cpp, Emu497 runCall,
  `R11U750_SELACTSTOP_OFF`). A design call whose argument is an unreduced
  select of a module signal is not run when the select ends in a range or
  reads a signal in an index. A concatenation is the same when its operands
  pass Surelog's prescan and the in-order walk reaches such a select or a
  literal after one. The call then stamps no body literals and folds
  nothing. Grid C and B.
- **§ constOpArgBare750** (ExprEmit.cpp, argCtxOk,
  `R11U750_CONSTOPARG_OFF`). An argument of a call to a PACKAGE function
  carries no formal typespec when it is a constant operation over
  literals, parameters and genvars (casts allowed). Grids E, D and K. The
  package clause came from the first gate: the law without it regressed
  13 probe cases of module functions (r11u276 CA ca04, v11u276 VA and VC
  vc05, v11u477 VA va20, v11u571 CA a10, v11u645 AC c04, v11u144 pf x7).
  The pair k01 (module function, stamped) against k03 (package function,
  bare) separates the two.
- **§ lhsAncestorOneHop750** (ModuleEmit.cpp, bindGenLocal9,
  `R11U750_LHSONEHOP_OFF`). The Lhs binds an ancestor generate block's
  variable only one generate block out. Grid F.
- **§ ternArmUintKept750** (ParamEmit.cpp, constCallProducer63,
  `R11U750_TERNARMUINT_OFF`). A ternary return whose two arms are both of a
  UINT kind (an unsized literal, an addition, `$clog2`) produces UINT.
  Grid G.
- **§ phantomSelfReadKeepsImportTs750** (ParamEmit.cpp, the 547 phantom
  loop and a design-final drain, `R11U750_PHSELFREAD_OFF`). The leading
  phantom of an own parameter whose value is `pkg::NAME` of the shadowed
  import keeps the import's typespec. That typespec hangs under the
  phantom's reference, so the import copy stays unreached as on the base.
  It applies only where the own param_assign keeps its own Rhs (pass 264's
  QUALSHADOW shape: no parameter port list, no 264v abstention). The first
  gate showed that without this condition the law broke six v11u264 VQ
  generate-read cases (vq18, vq20 to vq23, vq26), where the own Rhs is
  already the package constant's clone. Grid I.
- **§ ancestorLhsRebind750** (ModuleEmit.cpp at
  genCaAncestorNetShadowUnbinds98's walk, and a design-final drain in
  ParamEmit.cpp; `R11U750_ANCLHSBIND_OFF`; default view only). It writes
  the Lhs half of the clone that law 98 decoded and left unclaimed. The
  strict comparator's `actual` field reads it. Grid J.

The clauses and their cases are in `CLAUSES`. Every case under
`tests/probe/r11u750repro/cases` reads STRICT_EQUAL in both modes with
this pass's binary. No case that read STRICT_EQUAL on the base reads
otherwise. `idnew.py` reports no new key on any case in either mode. With
`R11U750_OFF=1` every case gives the base's bytes in both modes (298 runs).

## Residues (tools/probe/r11u750repro/cases)

- C c09 (a parameter base with a range: golden runs, a strict `type`
  divergence of the base stays).
- C c29 (default `type`, the typespec of a var_select argument; testflags
  is now equal).
- C c34 (`type`).
- C c33 and c36 (an or and a replication operand: golden stops, the law
  abstains).
- C c46 and c50 (a parameter operand in a concatenation: another
  divergence).
- E e09 (a generate-if parameter fold).
- G g10 (ternary arms of two kinds: the taken arm decides per call).
- I i02 (an untyped localparam reading a package parameter, no shadow).
- I i09 (default view: the port-actual fold of `M = pk::N` in a child
  override keeps the package typespec in golden). This is the next free
  cause in this family.
- I i14 and i16 (a shadow that reads another package parameter).
- A a1 to a3 (cause 1, equal on the base) and H h01 to h03 (header
  imports, equal on the base): evidence only.

## Predicted movers (written before the gate)

- Earlgrey_0_1, default and testflags: CMP_NOTEQUAL to STRICT_EQUAL
  (conversions).
- No other verdict. An early run of the surelog and uhdm2rtlil stages on a
  scratch build with the first four laws read `regressions=0
  conversions=0` in both stages. The two later laws fire only on a phantom
  that reads its own import and on a gen-scope Lhs shadowed by an
  ancestor instance.

The first gate (all six laws, before the two restrictions above) read
`regressions=19 conversions=29` in the probe stage. The surelog stage read
`regressions=0 conversions=2` (Earlgrey_0_1, both modes) and the uhdm2rtlil
stage `regressions=0 conversions=0`. The 19 probe regressions came from
§ constOpArgBare750 (13) and § phantomSelfReadKeepsImportTs750 (6). With the
restrictions, all 19 give the base's bytes again (`pn=SAME`). Predicted for
the second gate: probe conversions from § ancestorLhsRebind750 (the
r10earl98, r10vearl98, r10vearl113 and r11u198 ancestor-namesake cases),
from § phantomSelfReadKeepsImportTs750 (r11u264 P p06 and p15, v11u264 VQ
vq02, vq08, vq10 to vq12, vq24, vq27 to vq30) and from
§ constOpArgBare750 (v11u266 VA va02 and va03, v11u232 FX); Earlgrey_0_1
in both modes; no regression.

## Gate and content scan (second gate, the final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit status 0:

- probe: `regressions=0 conversions=29 changes=2 only-fresh=126`. The 29
  conversions are the predicted ones, plus r10earl63 c2_head63. The 2
  changes move toward golden: r10earl98 g3_rhs98 goes from `actual(11)` to
  `line(4)`, and r10vearl118 v2_fenceface from `actual(14)` to `actual(12)`.
- surelog: `regressions=0 conversions=2` (Earlgrey_0_1 default and
  testflags).
- uhdm2rtlil: `regressions=0 conversions=0`. ibex_top's bytes are the
  base's in both modes: 10071 keys only in golden and 1417 only in ours, of
  them 185 `parameter` under a param_assign, unchanged.

The content scan against the control sweep of da0f33232 found 159 moved
pairs: 126 new cases of this pass, the 29 probe conversions, the 2 changes
and the two Earlgrey_0_1 databases. One more pair reads RAW_STRICT_EQUAL
(r11u123canon t07_nested_struct_dag16); no law of this pass fires in it, and
the base and the final binary give the same bytes on it locally.
