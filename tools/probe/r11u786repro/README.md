# Pass 786: rule S of law 287 with a valued actual, the compound copy's span, the importer's copy of 784's share

Implementer pass on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). The base is pass 784 as verified (the pushed head
`dff4473fb5` plus pass 784). Targets:

- census head 4 (b) of `tools/probe/r11u776repro/census.tsv`: the nine
  r11u287repro EV cases f02_loop_lit, k01_lit, k07_flat_lit, k14_k07_nolp,
  k18_k07_one, k22, k23, k24 and l07_cmp_sel_runs;
- head 13 rule (ii): v11u455repro VG vg01, vg04, vg05 and v11u460repro VO
  vo17.

## Step 0: the shapes

- 4 (b) is two rules. Golden folds the call where law 287's rule S kept it
  (law A). The folded constant is the copy a compound assignment made, at
  the span of the object it copied (law B). With law 287's keep switched off
  (`R11U287_EVALKEEP_OFF`), the base already gave k22, k23 and k24. f02, k01,
  k07, k14 and k18 then differed only in that constant's file and span, and
  l07 in its column.
- Head 13 rule (ii) is § oobClsPropActualShares784's share in an importing
  package's copy of the method (law C). The first divergence is golden's
  `ref_obj v` at the copy's return statement, where ours keeps `f(v)`. It is
  not pass 782's typespec rule.

## The laws

### § evalFuncValuedActualFolds786 (switch `R11U786_VALUEDACT_OFF`, ModuleEmit.cpp)

Rule S of § evalFuncUnreducedOperandKeepsCall287 keeps a call whose callee
compares a select of a formal. That holds only while the formal has no
value. evalFunc's "set args" loop reduces each actual in the callee's
scope. An actual it reduces to a constant is bound, the select reads it,
and the call folds. Golden grid `cases/S` (40 cells, both views) gives the
boundary by the actual:

- **folds**:
  - a literal of any base or size (s01 `64'h4`, s02 `4`, s03 `64'd4`, s24);
  - a package parameter (s21);
  - a module parameter or localparam whose initializer is an UNSIZED
    DECIMAL literal (s12 `int Q = 4`, s15, s18 `bit [63:0] Q = 4`, s37
    untyped);
  - with every actual valued (s11), any formal type (s22), a local copy of
    the formal (s09), a package callee (s10).
- **keeps**:
  - a module parameter written with a based or sized literal (s04, s16,
    s25 `64'd4`, s28 `'h4`, and s05, s17, s19, s26, s27, s30);
  - an expression initializer (s36 `2 + 2`);
  - another parameter (s38, s31);
  - an operation reading a module parameter (s08, s20).

  Every keep cell is EQUAL on the base and stays EQUAL.

The law reads only the module's continuous-assignment site (the `module`
site of r287EvalKeeps). The generate scope's site abstains (genvar s07 and
s33: golden folds at size 64).

Abstentions:

- Overridden parameters (s35, s39, s40). Golden folds with the definition's
  value. This is a Surelog bug: IEEE 1800-2017 23.10 gives the instance the
  overriding value.
- An operation of literals (s06) or of a package parameter (s29) is claimed:
  the call folds as golden's. The argument's stamp still differs, which is
  § constOpArgBare750's ground (package callees only), so these stay open
  and moved toward golden.

### § compoundCopiesRhsLoc786 (switch `R11U786_COMPOUNDLOC_OFF`, TaskFuncEmit.cpp)

UHDM v1.96's `setValueInInstance` (`third_party/Surelog/third_party/UHDM/
templates/ExprEval.cpp`, the copy of chipsalliance/Surelog#4214) handles
`+=`, `-=`, `*=` and `/=` as follows:

- it stores a COPY of the constant the right-hand side reduced to, keeping
  its size, typespec and source span;
- it writes the new value into the copy: UINT for `+`, INT for the other
  three.

A literal reduces to itself. A formal reduces to the literal actual evalFunc
bound, a conditional to its taken arm, and a local to the object it holds.
The return hands the copy back. Emu497 tracks this per variable, and the
design-final 497 stamp sets the span (and INT) on the fold.

Golden grid `cases/L`:

- located: l01, l03 (the call's actual, with the formal's typespec), l05,
  l08, l10, l11, l12, l21, l22;
- INT: l04, l13, l14, and l19 (a `bit` return);
- located with a `logic` return: l20;
- unlocated: l02 `nn = nn + 1`, l09 `return nn + 0`.

r11u287 EV l07 (a loop that ran its `+=`) is golden's arm `0`. The base kept
the `nn = 0` literal by § callFoldStateUnknown539's same-value keep. The law
relocates that constant when it is the assignment's own.

Not claimed:

- `|=` stores its right side unchanged (l07: `nn = 3; nn |= 4` folds to 4, a
  Surelog bug). It is left at the base's bytes.
- `%=`, `<<=`, `&=`, `^=` (l15 to l18): the base's bytes.
- A plain write after the compound (l06): golden INT, ours UINT.

### § cloneRetPassArgShare786 (switch `R11U786_CLONEPROPACT_OFF`, ExprEmit.cpp)

`CompileHelper::importPackage` clone_trees the elaborated home's task_funcs.
In the home, § oobClsPropActualShares784 handed back the class-property
actual of `return f(v)`. The copy holds a clone of that actual, parented at
the copy's return statement (the discarded call is not cloned), with the
formal's typespec and no binding. The law admits the property actual in
`importCloneRetCallCopiesShare457`'s window (the `clone457` branch of the
retshare site, `emitExpr`'s call arm in ExprEmit.cpp). It then moves the
handed-back actual to the call's own parent.

- vg01, vg05 and vo17 become EQUAL.
- vg04 moves toward golden: the rest is its own `f(1)` under an add.
- Grid `cases/R`: r04 (static), r05 (inherited) and r07 (under a unary
  minus) are EQUAL. r02 (a formal) and r08 (a local) are the base's and
  EQUAL.
- r06 (a callee returning a literal) keeps 784's abstention.

## Measured

Cells (prun.sh, both views, base `verified.bin` against the pass binary):

- all nine 4 (b) targets and vg01, vg05 and vo17 are STRICT_EQUAL;
- every cell under `tests/probe/r11u786repro` is STRICT_EQUAL;
- every DIFF cell that is still open has fewer lines from golden than the
  base;
- with the three switches off, all 83 cells give the base's bytes in both
  views.

### Gate

The gate ran stages probe, surelog, uhdm2rtlil and svtests on the pass
binary and exited 0.

- probe: `regressions=0 conversions=35 only-fresh=138`.
  - 16 conversions and 97 fresh rows are pass 784's (the base).
  - 12 are the targets: the nine EV cases, vg01, vg05 and vo17.
  - 7 are other compound folds law B locates: r11u287 EV k09_pluseq_tern,
    r11u539 FL s04_straight_compound, r11u573 PO po06_no_select, v11u497
    k19f_comp_sub, k19g_comp_mul, k19h_comp_div and v11u539 A
    a22_compound_local.
- surelog, uhdm2rtlil, svtests: 0 changes.

### Content scan

The content scan against the control sweep of pass 781 found no suite row
with moved content. Open probe rows that moved outside the conversions:

- r11u287 EV c05_cmp_localsel and k26, and v11u287 VE ve21_sel_s_pkg_cmp:
  toward golden (parse view 29 to 8 lines from golden).
- r11u573 PO po05_formal_logand: golden keeps the call. The base's fold (law
  573's ground) now carries the compound's span, so its distance to golden
  is unchanged (39 lines).

No independent verifier has run yet: this is the implementer's record.
