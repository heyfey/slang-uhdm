# Pass 660 (r11u660repro): a constant golden writes where ours keeps a call, and the kind of a folded call

Implementer pass on base 67a1a7ff3 (Surelog and UHDM v1.96). No independent
verifier has run on this pass yet.

## 1. The five targets by cause

Every target is a uhdm2rtlil test, both modes (`/d` default, `/t` the test's
own flags). Each row was read on this base: golden against ours, ids
stripped, in the control sweep of 67a1a7ff3.

| test | what differs first | where, view | cause | taken |
|---|---|---|---|---|
| func_default_args /d /t | (f) y1 `g(4)`: golden a constant UINT:7, ours the `func_call` kept; (g) y2 `g(4,5)`: golden UINT:9, ours INT:9 | cont_assign rhs, module listing and instance | (f) UHDM v1.94+ ExprEval::evalFunc binds an omitted trailing argument to its reduced default (UHDM 5a325c9, #1233), so golden folds a call that omits a default, which law 196 (evalFuncOmittedDefaultKeepsCall196) still keeps; (g) the value kind of a fold is the kind the value FLOWED with through evalFunc (each argument constant keeps its own kind, a predefined-integer return hands the result back verbatim), not the base's "INT for a call with arguments" | **taken**: § omittedDefaultBound660, § callFoldFlowKind660. Both rows read uhdm-cmp equal; the one strict difference left is y4's typespec (12:14 against the return's 5:22), pass 651's ground (the typespec of an assignment's copy of a parameter folded from a call) |
| ff_nested_cfg_guard /d /t | a struct parameter folded from a call of a call (`buildCfg(setUserCfg())`) to a 130-bit BIN constant | parameter, instance | a struct-valued fold through nested calls; about 3700 dump lines and 360 hunks behind it, the shape passes 630, 643 and 654 left | not taken |
| ibex_dummy_instr /d /t, ibex_if_stage /d /t | golden folds the elaborated clone of a wildcard-imported package typedef's range (`LfsrWidth-1`, INT:31 at W's span, size 64) where ours keeps the operation, and writes an unaliased typespec copy where ours shares the range | elaborated typespec clone | cause C3 of pass 617, still open (residues tools/probe/r11u649repro/residue/TD c04 c06 c07, r11u630repro/cases/R/r05 CMP_FAIL on this base); about 1288 hunks behind it, many of other causes (package tagged-pattern parents) | not taken |
| prim_lfsr_perm /d /t | an operation kept where golden folds a multi-dimensional package parameter used as an override actual | override actual, instance | cause C4 (residue OV/d04 of pass 639/651 still CMP_FAIL); about 1230 hunks behind `__FILE__` path strings | not taken |

New on this base: nothing in the four untaken rows; their first differences are
the ones earlier passes named. The smallest cause golden pairs can prove is
func_default_args's: its two parts are one rule each, and the row moves to
STRICT_NOTEQUAL (pass 651's typespec stands behind it).

## 2. § callFoldFlowKind660 (R11U660_CALLFLOWKIND_OFF)

Sites: src/ParamEmit.cpp (`argKind660`, `callFoldFlowKind660`, the seeds of
law 621's `callKindModel621` and its NonInt660 kind), src/ModuleEmit.cpp
(the module-scope call fold and the generate-scope `gcv` fold).

Golden's rule (UHDM templates/ExprEval.cpp evalFunc 8876-9010, law 621's
expression table): a folded call's constant is INT or UINT as its value
flowed. Each actual is a constant of its own kind: an unsized decimal is
UINT, a sized decimal INT, a hex, octal, binary or unbased literal non-INT;
a module localparam or untyped parameter INT. Inside the body `+` is INT
when an operand is INT, `-`, `*`, `/`, `%`, `**` and unary minus are INT,
the bitwise operators and shifts UINT. A predefined-integer return hands the
result back verbatim; a `logic` vector return goes through the
logic_typespec arm and comes back UINT whatever it flowed as; a `bit`
vector return keeps the flow. A UINT value is written unsigned. The base
wrote INT for any call with arguments and, for an argless call, UINT unless
negative at module scope and UINT always in a generate scope.

Clauses and pairs: CLAUSES (B lines: g01/g02, g03/g01, g45/g05, g34/g03,
g10/g13, g38/g13, g57/g11, g47/g56, g07/g01, g27/g15, g48/g49, g54/h09,
g58/g60, g59/g54, g16/h14).

Abstentions (the base's rule stays, residues under cases/): a generate-for
(g14, g21: golden sizes 64, no clone, parents at the cont_assign, the base's
shape), a logic formal (g24), a written formal (g26), a bare hex formal
returned (g32, golden keeps the call), an overridden parameter, a package
parameter, an enum or a call actual (g41 to g44), an unbased `'1` actual
(g23, golden re-encodes it in place), a class static function (g55).

## 3. § omittedDefaultBound660 (R11U660_DFLTBOUND_OFF)

Site: src/ModuleEmit.cpp, `r196OmittedDefaultKeeps` (law 196's keep and its
refinements 196v and 204v), before the keep is decided.

Golden's rule (UHDM v1.94+ evalFunc): the omitted trailing formals of a
positional call are bound to their reduced defaults, and the call folds as
an explicit one would. Law 607 already decodes the boundary: a middle empty
slot or a named call gets an INT:0 placeholder (f06 INT:4, f07 INT:1), so
the law abstains there.

Pairs: f01/f02 (omitted against explicit), f05/f26, f03/f19 (CLAUSES).
Abstentions: f06, f07 (placeholders), f29 (`f(1, )`, a trailing empty slot
golden fills with the placeholder), f24 (a default reading a module
variable: slang does not value it), f22 (a `'1` default golden re-encodes
in place), a default not built from literals only (f08, f20 a parameter,
f32 an enum constant; the open probe cases r11u276repro CA/ca12_default_arg
`y = K` and r11u153verify fa/g04_default_arg `x = B`, where golden keeps the
call, and r11u278repro K/k32 `x = K` with K = p::A, where golden folds
UINT: the first switch-on run folded all three and raised their surplus,
so the law abstains there), a call whose kind § callFoldFlowKind660 does
not model (f30, f31, f34, f35: a logic or bit vector formal; golden folds
UINT; f33, a `byte` formal, folds and is equal), f10 (generate-for), f16
(a branch returning the literal: golden locates the fold at the returned
literal, the explicit twin f28 does the same on the base).

## 4. § intFoldSharesRetTs660 (R11U660_INTFOLDTS_OFF)

Sites: src/TaskFuncEmit.cpp (law 497's typing of a folded call, evalFuncFoldRetTs497),
src/law/LawState.h (`intFoldKnown660`), the two fold sites of
src/ModuleEmit.cpp (they record the constants § callFoldFlowKind660
answered INT for).

Golden's rule: UHDM's INT reduce arms return a constant whose ref_typespec
keeps pointing at the evaluator's typespec, the declared return typespec,
so an INT fold has no typespec clone; a UINT fold has one. The base cloned
for both (an unreachable object no verdict showed: h09 STRICT_EQUAL on the
base with one object more than golden; f03, f04, f15 showed it as a rise
once § omittedDefaultBound660 folded them INT). Only where
§ callFoldFlowKind660 answered INT: an INT the base wrote by its own rule
keeps its clone (g07).

Pairs: h09/h10, h01/h02, h03/h04. Abstentions: h05, h06 (a typedef return),
h15 (generate-for).

## 5. Grid coverage and object counts

Grids under tests/probe/r11u660repro/cases (strictly equal in both modes on
the final binary, 82 cases) and tools/probe/r11u660repro/cases (residues,
30 cells): G (argument forms, operators, return types, argless calls,
named calls, packages), F (omitted defaults), H (INT against UINT typing).
Generate scopes: a generate-if (g15, g27, g28, g29, g48, g49, g51, g62,
f09, h11), a generate-for with three iterations (g14, g21, f10, h15:
abstentions), a module in a generate block (g16, f12, h14), a module
instantiated twice (g17, f13, h07).

Both modes (default, `--elabuhdm`) give the same verdicts: 112 cells, 77
not strictly equal on the base, 82 strictly equal on the final binary, 47
conversions, 0 cells lost.

Census (every key of every database, 224 runs): the surplus over golden
falls from 786 objects (base) to 693, the deficit from 360 to 212. No key stands above both golden's and
the base's count except the named ones below. Each one is the base's own
shape for the explicit twin, counted on the base:

- f09 (both modes): one parentless generate-scope constant, the base's g15
  shape (the same count).
- f10 (both modes): the generate-for shape of g14 (6 constants, 3 int
  typespecs, the same counts).
- f12 (elab): the cont_assign/ref_obj counts of g16 on the base (5 and 4).
- f16 (both modes): the fold's constant is unlocated where golden locates it
  at the returned literal; on the base the explicit twin f28 has the same key.
  The totals equal golden's in the default mode. This is the one grid cell
  whose surplus rises (0 to 1, a key swap). The open probe cases
  r11u204verify DF/e07 and v11u196repro DF/x06 show the same swap (surplus 0
  to 2 and 0 to 1, deficit 20 to 2 and 14 to 1, both NOT_EQUAL to
  STRICT_NOTEQUAL).

Switch-off identity: the pristine binary and the final binary with
`R11U660_OFF=1` write byte-identical databases on all 48031 probe cases
(default mode, the gate's command line) and on the 112 cells of this pass
in both modes. Each switch alone changes its own cases (CALLFLOWKIND 66,
DFLTBOUND 14, INTFOLDTS 30 of the 82).

## 6. Predicted movers

Written before the gate.

- uhdm2rtlil: func_default_args default and testflags, CMP_NOTEQUAL to
  STRICT_NOTEQUAL (one line, pass 651's typespec). No regression. EQUAL rows
  whose content changes, read in the content scan: rows with an INT call fold
  lose the unreachable return-typespec clone (§ intFoldSharesRetTs660), and
  rows with an argless or UINT call fold change kind.
- surelog: no status move predicted.
- probe: the 82 new cases EQUAL. Conversions to EQUAL: r11u196repro
  DF/d03, v11u497repro k39_default_formal. Toward equal (NOT_EQUAL to
  STRICT_NOTEQUAL): r11u204verify DF/e07, v11u196repro DF/x06. Content
  changes with no status move (switch-on run of the final binary against
  the base binary, 16 cases outside this pass): EQUAL r11u137repro
  eb/eb03_pkg_func, r11u546repro P/p10_int_param, v11u276repro
  VC/vc15_int_both, v11u425repro VQ/vq32, v11u553repro B/b30, v11u608repro
  x05_pkg_func_local_two_callers, v11u621repro S/s11_assign (the
  unreachable clone § intFoldSharesRetTs660 drops, or the kind of an argless
  fold); open r11u204verify X/x1, v11u273repro VF/vf02_case_returns,
  v11u275repro VA/va06_iface_func, v11u276repro VO/vo07_signed_formal,
  v11u497repro h12_localparam_actual (none leaves its status; census: no
  rise). No regression.

## 7. Gate

One run, on the frozen final binary, `tests/sweep.sh --corpus "probe
surelog uhdm2rtlil"`, exit 0:

- probe: `regressions=0 conversions=2 changes=2 only-fresh=82
  only-committed=0`. Conversions: r11u196repro DF/d03, v11u497repro
  k39_default_formal. Changes: r11u204verify DF/e07 and v11u196repro DF/x06,
  NOT_EQUAL to STRICT_NOTEQUAL (file). The 82 fresh cases are this pass's.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=2`. func_default_args
  default and testflags, CMP_NOTEQUAL to STRICT_NOTEQUAL (line, 1 object:
  pass 651's typespec).

Every mover is the predicted one.

Content scan against the control sweep of 67a1a7ff3: 139 pairs moved. 82 are
this pass's new probe cases. 10 are the probe cases named in section 6 (and
the RAW_STRICT_EQUAL r11u123canon arms t07). func_default_args is the gate
mover. The other 47 suite pairs (the ibex modules, prim_lfsr_perm, and the
Surelog rows SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave and Tnoc,
both modes) give byte-identical databases when the pristine binary is rerun
on each row's own command line in this worktree: checkout paths, not content.
No open suite row was moved by the pass.

## 8. Residues

- Not taken: ff_nested_cfg_guard (2 rows), ibex_dummy_instr and ibex_if_stage
  (4 rows, cause C3), prim_lfsr_perm (2 rows, cause C4); see section 1.
- func_default_args (2 rows): one strict field left, pass 651's rule.
- Grid residues (tools/probe/r11u660repro/cases, 30 cells), by cause:
  - generate-for shape: g14, g21, f10, h15.
  - INT:0 placeholder of an empty slot or a named call: f06, f07, f29.
  - unbased `'1` re-encoded in place: g23, f22.
  - parameter, enum or call actual or default, not modelled: g41, g42, g43,
    g44, f08, f20, f32.
  - a formal of a vector type: g24, f30, f31, f34, f35.
  - a written formal: g26.
  - a bare hex formal (golden keeps the call): g32.
  - a class static function: g55.
  - a default that reads a variable: f24.
  - a localparam default (line): f17.
  - the fold located at the returned literal: f16, f28.
  - a typedef return (line): h05, h06.
