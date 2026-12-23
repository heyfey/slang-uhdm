# r11u651: which typespec a folded value carries (nine targets read by cause; one law)

Base `55bd3d0be` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`). Implementer, slot C.
No independent verifier has run yet (the campaign's verifier follows).
Direction everywhere: `<` / LHS = golden (Surelog), `>` / RHS = ours.

## 1. Table by cause (both modes, each row's own command line, the base's control sweep)

Every target is a long tail: the census head is the first difference, and each row
holds several causes behind it (object-list differences between golden and ours per
row, default mode: const_func_case_chain 67, GenForStructParamBound 88,
genloop_inst_no_override_pkg_param_child 275, inside_wildcard_pattern_member 153,
loopvar_param_struct_elem_guard 171, packed_param_ascending_inner_select 12,
SizeCastParamWildcard 97, StructParamPatternInitCast 114; BlackBePipeInt is a
2.1M-line dump).  No target converts in this pass.

| test (rows) | first difference, where, view | cause | taken |
|---|---|---|---|
| BlackBePipeInt (s, d/t) | `bp_common_pkg` param_assign > operation > operation > constant `56` (2568:18): golden's substituted member read of a keyed package pattern with a string `default:` carries the member's `integer_typespec`; ours none | package struct-pattern member reads inside a kept ternary (`(O.a == "inv") ? D.a : O.a`); reproduced on cells P/p06, p07; behind it the same cells differ in folding (`(O.c == 7) ? 3 : O.c` folds in golden, P/p03) and even a whole member read differs (Q/q01) | no: a cluster of fold causes (648/649 ground) before the typespec; cells kept as evidence |
| GenForStructParamBound (s, d/t) | generate-for bound `CFG.HSK.DLY` substituted by the positional pattern's leaf constant typed by the member's int_typespec; ours keeps the range | shared leaf under a generate bound (pass 624 withdrew a law there, pass 639 left it) | no |
| const_func_case_chain (u, d/t) | the replay's stamp of the return typespec on each case arm a run returned through (`F64: return 64` ...); ours stamps none of the later arms | evalFuncLocalLitTs497's replay reaches only the first run of a callee called in a loop with an enum cast; second cause: the override value is golden's BIN shared with the cont_assign, ours a UINT copy typed by the parameter's declared type (`pk::ifmt_logic_t` vs golden's `ifmt_logic_t`) | no (grid E: e01-e06 show a third cause, below) |
| genloop_inst_no_override_pkg_param_child (u, d/t) | constant 29:16 typed by a logic_typespec of the package struct | struct typespec copies with folded ranges (pass 624 withdrew) | no |
| packed_param_ascending_inner_select (u, d/t) | the elaborated value of `bit signed [1:-1][0:3] P` carries a location-less logic_typespec `[1:65535]`; `ROW = P[1]` is golden's `1'b1` (a Surelog value quirk), `assign o3 = ROW[0]` is then folded and cloned | Surelog's select evaluation on an ascending signed multi-dimensional parameter | no (a value quirk, not a typespec rule) |
| inside_wildcard_pattern_member (u), SizeCastParamWildcard (s) | the int_typespec of an untyped package localparam with a size-cast wildcard value carries `[W-1:0]` in golden; ours none | behind it: golden folds the import copy's size cast (`W'('h0_b00?)` to BIN with `?`), ours keeps the operation; and `inside {P}` substitutes the value | no: the import-copy fold is pass 649's ground (649 named these as CW and CR and left them) |
| loopvar_param_struct_elem_guard (u), StructParamPatternInitCast (s) | golden keeps an operation where ours writes a constant: the import copy of a packed array-of-struct pattern parameter (loopvar); `Cfg.XLEN'(1)` under a constant-function struct parameter (StructParamPatternInitCast, ours a 1000000-bit UINT from spCastBinQuirk109) | loopvar: multi-dimensional packed parameter kept unreduced (pass 648 named it and left it); StructParamPatternInitCast: golden folds `build_config(Base)` to a typed constant where ours writes a struct_var, then the casts stay operations (r11u109 grid f1 c01-c06 are the open probe rows of the same shape) | no: several causes each |

The cause taken came out of the grid of the const_func_case_chain head (grid E, then F):
the elaborated continuous assignment's copy of a call-valued typed parameter.

## 2. The law

### § caCopyCallValueTs651 (R11U651_CACALLTS_OFF)

Sites: `src/ModuleEmit.cpp` (the drain of `pendingParamCloneTs` records the copy's
reference and the typespec it made), `src/UhdmExporter.cpp` (after
`stampEvalFuncLocals497`, which types the param_assign Rhs), state
`caCallTs651()` in `src/law/LawState.h`.

Golden's rule: `assign o = P;` with `P` a typed parameter whose whole initializer is a
user-function call is reduced by writeCont_assign (UhdmWriter.cpp:2101, :2285) to
adjustSize's clone (CompileHelper.cpp:4518) of P's elaborated param_assign Rhs, so
the copy's typespec is a clone of the typespec that Rhs carries: the function's RETURN
typespec (a package function's clone keeps the package as its instance), not P's
declared one.  The same rule pass 487 decoded for untyped parameters
(caFoldTsFollowsPa487: "the copy carries a typespec exactly when that Rhs does").
The base cloned P's declared typespec.

Clauses with their pairs: `CLAUSES`.  Abstentions (residues under `cases/F`):
typedef'd return (b10), enum return (c03), packed-array parameter (b12, golden equal
at the copy), generate block (c02), interface (c01).

With `R11U651_OFF` or `R11U651_CACALLTS_OFF` set the bytes are the pristine binary's
(116 runs: every cell of this pass, both modes).

## 3. Grid coverage (cases F, both modes)

31 cells (`tests/probe/r11u651repro/cases/F`: 12, `tools/probe/r11u651repro/cases/F`: 19),
axes: package / module function, port parameter / localparam, typed / untyped,
return type (int unsigned, int, integer, byte, logic vector, typedef, enum), value sign,
returned literal / expression / case arm, call whole / under an operator, narrower left
side, two instances, generate block, interface, override, the call in the assignment
itself, a literal initializer.

- Cells where golden's copy carries the return typespec and the base did not: 17
  (a01 a02 a04 b04 b06 b07 b10 b11 b13 b14 b15 c02 c06 c08 s02 s03, c01 not written on
  the base).  The law reproduces it in 14 (all but b10, c02 abstained; c01 base gap).
- Converted to STRICT_EQUAL in both modes: b04, b13, b15, c06, c08, s03.
- Moved nearer, still open (cause A below): a01 a02 a04 b06 b07 b11 b14 s02.
- Untouched controls, equal on both: b03 b08 c05 c09 c11 s04.
- Objects neither golden nor the base has (`idnew.py`): none on any cell, either mode.
  Object counts: the patched count equals the base's on every moved cell except b04
  (+3, golden has 8 more than the base), so the replaced typespec is erased, not left
  unreached.  Parent records (`--parent 3`) unchanged on every moved cell.

## 4. Residues by cause

- **A. The returned literal's width follows a typed parameter** (a01 a02 a04 b05 b06
  b07 b11 b14 s01 s02, E e01 e06): golden's evaluated return literal in the function
  body (the stored object, resized in place) takes the CALLING parameter's width
  (`int unsigned P` 32, `logic [7:0] P` 8 (s01), `int P` with a `byte` return 32 (s02),
  `longint P` 64, untyped P keeps 64 (b03)).  Ours keeps 64.  Not taken: the replay
  (evalFuncLocalLitTs497) does not carry the root parameter to the literal it stamps.
- **B. A typed parameter's own INT value** (c04, c07): golden's param_assign Rhs (the
  shared copy) is typed by the function's return typespec, ours by the parameter's.
- **C. Typedef and enum returns** (b10, c03): base gaps in the Rhs's typespec and form.
- **D. Generate block, interface** (c02, c01).
- Evidence grids of the targets not taken: E (replay), P and Q (package struct-pattern
  member reads), R (untyped package localparam ranges).

## 5. Predicted movers (written before the gate)

- probe: the 12 new cases under `tests/probe/r11u651repro` read EQUAL; no other case
  changes verdict.
- Surelog suite and uhdm2rtlil: no conversion and no verdict change.  Content moves,
  toward golden, measured on their own command lines: MultiDimParamFuncCall (`NEXT =
  gnn(SUB)`, 241 to 237 dump lines), func_default_args (45 to 41),
  packed_func_formal_elem_width (232 to 228); object counts unchanged.  Possible
  further content movers among multi-file rows not run singly (ArianeElab, ArianeElab2,
  ParamOverload3, EvalFuncPack, EvalFuncArray, BlackParrotMuteErrors, EnumMultirange,
  StructParameterInGenScope, func_default_arg_outer_scope, enum_funcsized_member_replication).
- sv-tests: not run by this implementer (the shape is a typed parameter set by a user
  function and read whole by a continuous assignment; any sv-tests mover is content only).

## 6. Gate (stages probe, surelog, uhdm2rtlil; frozen final binary; exit 0)

    probe      regressions=0 conversions=4 changes=2 only-fresh=12 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

Movers against the prediction:
- Suite rows: none, as predicted.
- Probe: the 12 new cases are EQUAL, as predicted.  NOT predicted: four earlier cases
  of exactly the law's shape (a module function, a typed localparam set by the call,
  read whole by an assign) convert STRICT_NOTEQUAL line -> EQUAL: r11u137repro
  grid/fc/fc06_localparam, r11u497repro cases/A/a03_param_call, r11u515repro
  cases/CA/p04_typed_int_return, r11u516repro cases/F/f04_typed_param; and two change
  `fullname(2) -> fullname(1)` toward golden: r11u294repro cases/PS/ps25_ufcall,
  v11u294repro cases/VS/vs16_userfn (the same shape, a module function over a struct
  parameter member).  The prediction missed them because it was drawn from the suite
  rows only; none is outside the law's predicate.

Content scan against the base's control sweep (72 pairs not STRICT_EQUAL):
- 12 ONLY_SWEEP and 6 STRICT_NOTEQUAL probe pairs: the new cases and the 6 gate movers above.
- MultiDimParamFuncCall, func_default_args, packed_func_formal_elem_width (both modes):
  the predicted content movers.  At the moved object, the elaborated cont_assign's copy
  of `NEXT = gnn(SUB)` / `G = g(1)` / `NEXT = gnn(SUB)`, ours now binds the function's
  return int_typespec (24:5, 5:22, 53:5), the one golden binds there; before it was
  the parameter's declared int (30:14, 12:14, 60:14).
- 43 more pairs (UVM rows, ibex rows, prim_lfsr_perm, ApbSlave): pristine and final on
  each row's own command line give the same bytes (the checkout path), not content.
- RAW pairs (Tnoc both modes, r11u123canon t07): the same bytes on both binaries.
