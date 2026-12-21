# Pass 765 (implementer): an overridden parameter read by a system call in the child shares the override's own object

Targets: ClogParam (Surelog suite) and ClogOfParamOfInstanceInitializedByStructMember
(uhdm2rtlil suite), one 19-line source, both gate modes. Base: the local commit
00434a5a89 (pushed head a261656fc plus passes 761 and 760 as verified).
Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## Table by cause

| Rows | Object | Golden | Base | Cause | Law |
|---|---|---|---|---|---|
| ClogParam (default, testflags), ClogOfParamOfInstanceInitializedByStructMember (default, testflags) | the argument of the elaborated child's `Aw = $clog2(Depth)` | the SAME `hier_path Info.x` object as the Rhs of the child's `Depth` param_assign (the override's own object, at the actual's span 16:15-16:30, not folded) | a fresh copy at `Depth`'s span 3:31-3:36: hier_path, ref_typespec, two ref_obj and a parentless int_typespec (five objects more: 207 vs 212 default, 116 vs 121 elaborated) | Surelog keeps a non-constant override as the instance's complex value and hands that object, uncopied, to every reader compiled in the instance | § ovrArgSharesOverrideRhs765 |

No second cause stands behind it: with the law all four baseline lines read
`uhdm-cmp` equal and STRICT_EQUAL (207, 116, 207, 117 objects).

| Row | Mode | uhdm-cmp base / new | strict base / new |
|---|---|---|---|
| ClogParam | default | equal / equal | STRICT_NOTEQUAL depth / STRICT_EQUAL 207 |
| ClogParam | testflags | equal / equal | STRICT_NOTEQUAL depth / STRICT_EQUAL 116 |
| ClogOfParamOfInstanceInitializedByStructMember | default | equal / equal | STRICT_NOTEQUAL depth / STRICT_EQUAL 207 |
| ClogOfParamOfInstanceInitializedByStructMember | testflags | equal / equal | STRICT_NOTEQUAL depth / STRICT_EQUAL 117 |

## § ovrArgSharesOverrideRhs765 (R11U765_OVRARGSHARE_OFF)

Site: `src/ParamEmit.cpp`, `emitParameters`, the elaborated-view arm that
re-emits a one-argument system call whose argument is a parameter resolving
through the override chain to a struct-member read (`clogMemberInit` /
`clogCall`, an older shape rule that minted the copy).

Surelog: `DesignElaboration.cpp:2425-2445` compiles a named override in the
parent with `Reduce::Yes`; when the result is not a constant (hier_path,
operation, call) it stores it with `instance->setComplexValue(name, expr)`.
`CompileExpression.cpp:1191` (`if (expr *val = instance->getComplexValue(name))
{ result = val; ...}`) returns that object for every reference compiled in the
instance: no clone.  A parameter with no complex value falls to
`CompileExpression.cpp:1261` (`clone_tree(param->Rhs())` plus the parameter's
typespec): the copy the base writes, which stays right for a parameter left at
its own member-read default.

Rule (every clause on a golden pair, `CLAUSES`): in the elaborated view, the
argument of a one-argument system call other than `$bits` that reads a
parameter of the instance is the read parameter's own elaborated param_assign
Rhs object when (1) the parameter is overridden by a NAMED actual, (2) the
member read that the override chain ends in is a member of a struct parameter
whose initializer reaches an explicit cast (directly or through other struct
parameters), and (3) that Rhs is the unfolded override hier_path.  Nothing is
minted; the copy (five objects) is gone from the file.

Pairs (one line apart each):

- overridden / own default: K/k_override (share) / K/k_default (copy).
- named / positional: A/a01 (share) / C/c06 (golden drops the positional
  override: see the Surelog record below).
- cast / pattern / literal / concatenation initializer of the struct
  parameter: A/a01 (share) / A/a03, A/a14, A/a13 (golden folds Depth and Aw).
- through another struct parameter: A/a12 (Base a cast: share) / A/a15
  (Base a pattern: fold); a cast of a pattern A/a11 shares like a cast of a
  literal.
- `$clog2` / `$bits`: A/a01 / B/b01 (`$bits` folds to 32).  `$signed`,
  `$unsigned`, `$size`, `$high`, `$countones` share like `$clog2` (B/b02,
  B/b_sys_*).
- unfolded / folded override: A/a01 / A/a04 (`N = 10`: no call at all).

Abstentions (cells kept under `cases/`, the law does not fire, the base's
bytes stand): a direct actual `.Depth(Info.x)` (A/a02: golden shares, the base
folds the override itself, another cause); an operation actual
`.Depth(Info.x + 1)` (A/a05) and a nested member `Info.i.x` (A/a08), which the
site does not reach; other readers (`$clog2(Depth + 1)` B/b05, a user function
B/b12, a grandchild override B/b14, a bare read B/b03, `Depth - 1` B/b04, a
continuous assignment B/b10): each is written by another emitter road.

Two readers of one parameter (B/b06) both get the same object, as in golden;
two instances (C/c01, C/c02), an instance array (C/c03) and a second instance
with a constant override (C/c07) get one object per instance, as in golden.

## Grid (cases/ here and tests/probe/r11u765repro/cases), both modes

43 cells, 86 cell-mode runs, every one legal for slang and Surelog (no `error`
in slang's log, no `SNT:`/`ERR:` in Surelog's).

- Coverage: golden shares the override object with a system-call argument
  and the base copies it in 22 cells per mode (a01, a06, a11, a12, b02, b06,
  b07, b08, b09, b11, b16, b_sys_countones, b_sys_high, b_sys_size,
  b_sys_unsigned, c01, c02, c03, c04, c05, c07, k_override) plus the four
  target rows: the law shares in all of them (22 of 22, both modes) and in
  no other cell (the 21 other cells per mode keep the base's bytes).
  Golden shares in six more cells the site does not reach (a02, a05, a08,
  b05, b12, b14: the abstentions above).
  STRICT_EQUAL now (and under tests/probe/r11u765repro): a01, a11, b06, b07,
  b08, b09, b11, b_sys_countones, b_sys_high, b_sys_size, c01, c02, c03, c07,
  k_override, both modes; a04, a09, b13 and k_default were equal on the base
  and stay so (pair partners).
- Cells the law moved that stay not equal, by their other cause: a06 (the
  cast's operand `K` in the top), a12 (`Info = Base` in the top), b02 and
  b_sys_unsigned (golden's `$signed`/`$unsigned` call ends at the name,
  col 31), b16 (golden takes the else branch: Surelog record below), c04 and
  c05 (the override object in a generate scope carries the actual's span in
  ours, the localparam initializer's in golden).
- Objects: in every moved cell the patched database holds exactly the base's
  objects less the five of the copy (idlist per key).  `idnew.py` (keys above
  both golden's and the base's count) prints nothing in any cell of the
  default mode; in the elaborated mode c04 and c05 print `hier_path Info.x
  11:21 ^sys_func_call`: no object is added, the existing override object's
  parent became the call, the kind golden's shared object has there; the key
  is new only by the pre-existing span cause above.
- Parents (`--parent 3`): the shared hier_path reads equal; the one parent
  difference left in the targets is the override's int_typespec (golden: the
  top's `N` parameter; ours parentless), present on the base, not read by the
  gate.
- Switch-off identity: `R11U765_OFF=1` and `R11U765_OVRARGSHARE_OFF=1` each
  give the base's bytes on all 86 cell-mode runs.

## Surelog records (internal, not filed)

- C/c06: `child #(N) u` with `localparam int N = Info.x;` and `Info =
  info_t'(10)`: golden leaves `Depth` at its default 999 (no vpiOverriden) and
  folds `Aw = $clog2(Depth)` to UINT:10; IEEE 1800-2017 23.10.2.1 (ordered
  parameter value assignment) makes Depth 10 and Aw 4.
- B/b16: the same named override, `if (Depth > 4) begin : g ... end else
  begin : h ... end` in the child: golden elaborates `h`; with Depth = 10 the
  LRM (27.5) selects `g`.

## Early run (scratch build, the law without the HierarchicalValue arm, same bytes on the grid)

`tests/sweep.sh --corpus "surelog uhdm2rtlil"`: surelog regressions=0
conversions=2 (ClogParam default, testflags); uhdm2rtlil regressions=0
conversions=2 (ClogOfParamOfInstanceInitializedByStructMember default,
testflags); no other mover; Earlgrey_0_1 stays EQUAL in both modes.  (The
run's exit status 1 was the stale law index only.)

## Movers predicted before the gate

- surelog: ClogParam default and testflags convert (STRICT_NOTEQUAL
  differ:depth(1) -> EQUAL); nothing else moves.
- uhdm2rtlil: ClogOfParamOfInstanceInitializedByStructMember default and
  testflags convert; nothing else moves.
- probe: only-fresh for the 19 cases of tests/probe/r11u765repro; no earlier
  case moves.
- svtests (not run by the implementer): none; a one-argument system call of
  an overridden parameter whose override chain ends in a member of a
  cast-initialized struct parameter is not expected there.
- downstream: the two uhdm2rtlil rows' databases move; their synthesis
  verdict is the master's to read.

No independent verifier has run yet at the time of writing (implementer's
README).

## Gate (final binary, md5 7eb8e76c; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`), exit 0

- probe: regressions=0 conversions=2 changes=2 only-fresh=211
  only-committed=0.  The 19 cases of this pass are fresh (both modes: 38);
  the rest of only-fresh are the cases of passes 760 and 761 (r11u760 30,
  r11u761 66, v11u760 50, v11u761 46), in the base and not yet in the
  committed probe baseline.  The two conversions (r11u176 PQ/q11_two_modules,
  v11u176 PQ/q06_qual_and_import_other_mod) and two changes (v11u193
  PM/pm01_two_writers, v11u206 D/d03) are the base's: the base binary and the
  final binary write the same bytes on all four in both modes, and the
  control sweep of the head with passes 760 and 761 reads q11 EQUAL.
- surelog: regressions=0 conversions=2 (ClogParam default, testflags).
- uhdm2rtlil: regressions=0 conversions=2
  (ClogOfParamOfInstanceInitializedByStructMember default, testflags).
- Every suite mover was predicted; none unpredicted.  sv-tests and
  downstream were not run (implementer).

## Content scan (the gate against the control sweep of the head with passes 760 and 761)

59639 pairs: 59615 STRICT_EQUAL, 1 RAW_STRICT_EQUAL (r11u123canon
arms/t07_nested_struct_dag16: base and final write the same bytes in both
modes), 19 ONLY_SWEEP (the cases of this pass) and 4 STRICT_NOTEQUAL: the
four target rows (ClogParam default and testflags,
ClogOfParamOfInstanceInitializedByStructMember default and testflags), each
now STRICT_EQUAL to golden.  No open row moved.
