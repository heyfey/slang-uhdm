# Pass 795 (r11u795repro): a folded call's value is the literal of the return its `if` or `case` arm runs

Implementer pass on the probe-set census (census789, heads 1, 4, 12/10). Direction everywhere: LHS, `-`, golden =
Surelog v1.96; RHS, `+` = ours. Base: the local commit "pushed head 7a4f90fa9f plus pass 792 as verified"; base
binary = pass 792's verified build. No independent verifier has run yet (the campaign's verifier follows).

## 0. Step 0: heads 1 and 4 on the base binary (both views)

Head 1 (61 cases, all NOT_EQUAL in the baseline, all CMP_FAIL in both views but r11u457 KC/kc19, cmp-equal in the
elaborated view). Golden has a `ref_typespec` under a constant that ours leaves bare. v11u195 E/e08 and v11u236
E/e08 now first diverge elsewhere (a package listing). The other 59 fall into these groups:

| group | cases | golden's object | examples |
|---|---|---|---|
| S | about 41 | a struct-pattern member constant (`'{a: 1'b1, ..}`) read through a member select, typed in place with the member's typespec and parented at the reader (operation, range, cont_assign) | r11v163 ip/e02-e04, r11u217 X/x02, v11u193 pm08, v11u192 pk07, r11v178 u09, r11u268 Q q07 q10 q17, v11u268 VQ (4), v11u289 VC/VI/VM (5), r11u289 m19, r11u252 s16 d04, r11u168 r03 r04, r11u109 p07, v11u94 b2_cfg94; a pattern passed as an argument: r11u191 c03, r11u196 cc02, r11u177 m08 |
| F | 12 | a constant in a function body typed when a call folds (return by the return type, an assignment by its target), no parent | r10uvm138 g138_d_inst, r10vrgg5 v3 v4 v8, r11u162 u02, r11u170 a03, r11u224 bt02, r11u425 up52, r11u457 kc19, v11u187 c14, v11u287 mi_xor, v11u480 va14 |
| T | 3 | a generate-scope ternary arm reads a parameter or enum | r11u22 b16 d14 g07 |
| R | 2 | a range bound that a call folds | r11v131 c06_range_decl, r11u137 fc16 |
| single | 2 | | v11u116 h1_sva, v11u539 f12_forever_ret_var |

Pass 778 (section 0) split S into A2, A3 and B1-B8 and judged it not one rule. The open S cases carry several other
differences on the base (r11v163 e03: the member names' string_typespec parents and the import copy's ref_typespec
parents too). Under the master's limits S stays named here.

Head 4 (14 cases, CMP_FAIL in both views): (a) 7 cases where a generate-scope ternary with a constant condition
folds to one constant (r11u23 c07 c09 c26 h06, r11v23 w15 x04 x05): golden writes BIN at the target width, typed
int_typespec and parented at the cont_assign; ours writes the 64-bit INT arm. These are 626's named abstentions
(replication t35, parameter arm t40-t42). (b) 2 cases: a concatenation parameter's constant under its
param_assign (r11u114 f2/b13, v11u114 set1/e03). (c) 3 cases: `assign o = A3[n]` on a struct-array concatenation
(r11u151 G2 h01 h03 h05). (d) 2 cases: `assign o = p::BX` (v11u427 VP vp01 vp10, beside pass 793's law, left).

## 1. Group F decoded: the folded call shares the executed return's literal

The grid `cases/F` measures how a continuous assignment `assign o = f(<literals>)` folds. The straight-line
shapes are already equal on the base: f01 `return 5`, f03 a local returned, f04 a logic return, f07 a parameter,
f09 a package function. The open cells are the ones where the return stands under an `if` or a `case`. Surelog's
`ExprEval::evalStmt` runs one arm (`templates/ExprEval.cpp:8481-8535`). The reduced value is the executed
return's own literal object, so golden's cont_assign Rhs is that constant at the literal's span (shared, or a
copy at the span, by § fnRetLitRhsSharesDefConst273's kind rule). The base's replay (`constCallFold`) poisoned
every statement that holds a return, so the call fell to slang's tryEval: a location-less constant
(STRICT_NOTEQUAL `file`).

### § condArmExecutedRet795 (`R11U795_CONDRET_OFF`, src/ModuleEmit.cpp, `constCallFold`'s replay)

Rule: in the all-literal-actual replay, an `if` / `if`-`else` whose condition reads only the formals and literals
runs the arm whose int64 value is > 0. A plain `case` whose expression and items read only formals and literals
runs the first item equal by int64. No item runs when none matches and there is no default. A default never runs
in Surelog, so that shape abstains. The replay then goes on in the arm (a return there is terminal; an assignment
sets the local or the return variable). A write the replay does not model (a select of a local) leaves its target
unknown, as before. When the law decided a statement the base poisoned on, and the replay ends on a fold that is
not an integer literal (a parameter) or ends on a HEX literal, the base's poison is kept.

Clauses: `CLAUSES` beside this README. Each pair differs in the property alone:

| clause | golden shares (law) | golden does not |
|---|---|---|
| every actual a literal | F/f42 `f(2)` | F/f17 `f(i)` (the call is kept) |
| the condition reads formals and literals only | F/f37 `n > 1` | F/f38 `n > P` (fresh constant) |
| a literal fold, not a parameter | F/f37 `return 7` | F/f51 `return P` (fresh INT typed by the return type) |
| a HEX literal keeps the poison | F/f45 `8'd42` | F/f28 `8'h2a` (golden keeps the call) |
| an unmodelled write leaves its target unknown | F/f53 `d = 4'b0000` | F/f52 `d[3] = 1'b0` (computed) |

Abstentions (golden shares, the law leaves the base's bytes; residues under tools/probe/r11u795repro/cases/F):
f43 an operation actual, f48 a call in the condition, f40 a parameter case item, f32 a negative condition value,
f46 a `matches` condition, f47 `casez`, f22 a case that falls to its default (golden keeps the call).

Equal cells on the pass binary, both views (tests/probe/r11u795repro/cases/F, LAW files): f11 f12 f13 f14 f15
f16 f18 (a three-iteration generate-for) f20 (package function; moved to the residues by the verifier, whose
condArmPkgCallee795v makes a package callee abstain: tools/probe/v11u795repro/README.md) f23 f25 f27 f29 (generate-if) f31 (two
instances) f34 f37 f39 f41 f42 f45 f49 f53 convert from STRICT_NOTEQUAL/CMP_FAIL. f17, f38, f51 and f52 are
equal on both binaries.

Coverage: golden shares the executed arm's literal in 27 grid cells and the law reproduces 21 of them. The other
six are f32, f40, f43, f47, f48 (abstentions) and f30 (an unsized `'1` return, which the base also fails in its
straight-line form, f33). In f22 and f46 golden keeps the call.

None of head F's census cases convert. Their arms read locals (va14 `case (q[1])`), return a system call (bt02,
f10 `$bits`: golden types the body's folded constant in place), take a negative actual (f24, `-1`) or are
unsized (f30). They stay residues of group F with these cells.

## 2. Measurements

- Grid (49 cells, both views, base against pass binary): every cell that moved converted to STRICT_EQUAL. Every
  other cell keeps the base's bytes. Surelog logs are free of `ERR:` and `SNT:`.
- Neighbour directories under tools/probe (r/v11u273, 287, 539, 553, 571, 712, r10rgg8, r10vrgg8: 464 cells, both
  views): four cells move, all to STRICT_EQUAL (v11u539 A/a24, A/g02_case_default_match_label, r11u287 EV/c07,
  v11u287 VM/mi_lit_add). Every other cell keeps the base's bytes; 4 cells fail slang on both binaries.
- Objects neither golden nor the base has: 0. Every moved cell is STRICT_EQUAL to golden; the law adds no object,
  it relocates the fold to the literal.
- Switch identity: with `R11U795_OFF=1` the pass binary writes the base's bytes on every grid and neighbour cell
  (section 3).

## 3. Gate

One gate on the final binary, stages probe, surelog, uhdm2rtlil and svtests (exit 0). The prediction was
written before the gate.

- probe: `regressions=0 conversions=8 changes=1 only-fresh=96`. The conversions are r11u539 FL/c01_if_local_then_return,
  v11u287 VM/mi_lit_xor, v11u425 VB/vb07, v11u539 A/e08_if_taken_same A/f09_if_formal_ret_literal
  A/f10_if_formal_taken A/g01_case_label_match A/g06_case_default_noassign. The CHANGE is v11u273 VF/vf02_case_returns
  (fullname(5) -> type(1)): its two matched case calls are equal now, and the third falls to its default, where golden
  keeps the call (the f22 abstention). The fresh rows are this pass's 25 cases and pass 792's 71.
- surelog: `regressions=0 conversions=0 changes=0`. uhdm2rtlil: the same.
- svtests: `regressions=0 conversions=1`, the base's uvm_wait_for_signal (pass 792).
- Content scan against the base's control sweep (base792): 35 rows moved, namely the 8 conversions, vf02, this pass's
  25 new cases, and an sv-tests UVM row that the control lacks (ONLY_SWEEP, uvm_param_vif_config_db). Two rows
  differ in bytes only (RAW_STRICT_EQUAL: r11u123canon t07 and Tnoc, also listed in pass 793's scan). No suite row's
  content moved.

## 4. Residues and next heads

- Group F: va14 (a case on a local array element), bt02 / f10 (a `$bits` return: golden types the body's folded
  constant with the return typespec), c14, mi_xor, g138 (enum return in parse view), up52, kc19, u02 (607's
  abstention), a03: each its own shape. f24 (`f(-1)`) shows Surelog reading `if (n)` with n = -1 as false (val >
  0, ExprEval.cpp:8513): IEEE 1800-2017 12.4 says a nonzero known value is true. That is a Surelog bug; the cell
  is kept as a residue and is not modelled.
- Head 1 group S (about 41 cases): not taken (778's judgement stands; the open cases carry other differences).
- Head 4 (a): 626's abstentions t35 (replication) and t40-t42 (parameter arm). Not taken in this pass.
