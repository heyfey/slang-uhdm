# r11u639: a typed pattern under a cast (eight targets with a ref_typespec under a constant or an operation)

Base `0392a493e` (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`). Implementer, slot A.
No independent verifier has run yet (the campaign's verifier follows).

## 1. Census: the eight targets by cause (both modes, each row's own command line)

Direction: `<` golden = Surelog, `>` ours.  Every target's v1.95 golden was compared with its
v1.96 golden: no target's golden moves with the pin (0 differing lines each).

| test | first difference | cause | after this pass |
|---|---|---|---|
| CastAssignmentPattern (Surelog, d/t) | `q_cast <= ent_t'{free: 1'b1, default: '0}`: golden op67 typed `ent_t` over an op75 typed `ent_t` spanning from the brace, tagged patterns, the default key's string_typespec unlocated; ours an untyped op75 spanning from the cast | **P** (taken): Surelog #4184 (CompileExpression.cpp paCast arm) compiles a keyed pattern written under a cast with compileAssignmentPattern and stamps the cast's typespec on it | **converted, both modes** |
| ParamNoSubst (Surelog, t only) | the elaborated import copy of a package pattern parameter read in the importing module carries the parameter's typespec in golden (no-subst mode only) | **S** (not taken): measured (a read in an override or a cont_assign types it, no read leaves it equal), a law beside noSubstOpTsAnyOp618 wants its own pass | unchanged |
| const_func_case_chain (uhdm2rtlil) | the function-evaluation replay (evalFuncLocalLitTs497) stops after the first return of a case over an enum formal called with an enum cast; second cause: the folded value's form (golden BIN shared with the cont_assign, ours a separate UINT) | **E** (not taken: two causes in the replay) | unchanged |
| genloop_inst_no_override_pkg_param_child (uhdm2rtlil) | struct typespec copies with folded ranges (pass 624's verifier withdrew the law that reached it) | **F** (not taken) | unchanged |
| packed_param_ascending_inner_select (uhdm2rtlil) | a Surelog value quirk and a location-less logic_typespec under the constant | **Q** (not taken) | unchanged |
| BlackBePipeInt (Surelog) | many causes in a 2.1M-line dump | not taken | unchanged |
| GenForStructParamBound (Surelog) | a shared leaf under a generate bound (pass 624 withdrew an attempt) | **F** (not taken) | unchanged |
| GenForIfaceLocalparamNestedGen (Surelog) | the interface port view of a pattern, then parent and tail differences | not taken | unchanged |

Taken: P (the only cause that brings a target to EQUAL in one law; it is the only suite or
sv-tests row with a cast over a pattern outside a parameter declaration).

Tnoc (not a target): its sources write no cast over a pattern; the law does not reach it
(its rows are in the gate's Surelog stage and in the content scan).

## 2. The law

### § castPatternUnderCastOp639 (R11U639_CASTPAT_OFF)

With the switch set the bytes are the pristine binary's (every grid cell of the three grids, both modes: 142 runs
identical).

Rule (golden of the grid below, Surelog CompileExpression.cpp paCast arm since #4184): a pattern
written under a cast `T'{...}` in an expression context is
- keyed: an op67 (vpiCastOp) at the cast's span typed by T, over an op75 typed by T spanning from
  the brace, its keys tagged as for a bare pattern; the `default` key's string_typespec has no
  location; a constant value has no parent;
- positional: an op67 over an op33 of the items spanning from the brace, a constant item without
  parent;
- a predefined integer target (`int'{default: 1}`) gets a fresh signed int/integer/shortint/
  longint/byte typespec at the type keyword.

Under a parameter declaration, a type parameter or a parameter override (Surelog's
paConstant_cast, which builds a Constant_concatenation the pattern compiler never sees) nothing
changes: the r10sing4 concatenation laws keep that ground.  A replicated pattern abstains (golden
an unsupported_expr).  A pattern read through parentheses (`(T'{...})`) is the same.

Sites:
- `src/EmitHelpers.h` `castPatSyn639` / `castPatExprCtx639`: the context predicate.
- `src/ExprEmit.cpp` emitExpr, ahead of repStructPatRebuild557: builds the tree; the pattern
  under the cast keeps its tags when re-emitted (`castPatKeepTags639`, LawState.h, read by the
  structured-pattern arm), values are parented at the tagged_pattern in the elaborated
  continuous assignment.
- `src/ModuleEmit.cpp` the continuous assignment: in the elaborated view the cast tree is kept
  (no general fold, no flatten, no first-compile orphan, not a flatten carrier in a conditional
  arm) when ExprEval's cast arm cannot reduce it (a struct, union or array target, a keyed pattern
  under a predefined integer type); a vector or enum target reduces as before and the constant is
  written as writeCont_assign's operation leg writes it (value, UINT, no location, no parent:
  golden c41); the keys' string_typespecs are the definition's (clone_tree shares them).  In a
  port connection the cast's, the pattern's and the keys' typespec references and the values'
  references are named through the formal (connCastTsNamedByPort193's walk).
- `uhdm_main.cpp` before UhdmAdjuster: for a cast whose reduction cannot install a result (no
  arm, a keyed integer pattern, or a holder the adjuster does not write into: an assignment) the
  pattern's typespec reference is held back while the adjuster runs and put back after.
  ExprEval's cast arm would first fold the pattern against it (foldPatternToConstant) and mint
  objects attached nowhere, which Surelog's save collects (m_gc) and ours does not.

The clause pairs stand in `CLAUSES`.

## 3. Grid coverage (both modes, `--single-unit`)

Grid of 52 cells (the converted ones and controls under `tests/probe/r11u639repro/cases/C`, the open ones under `cases/R` here; varying names, types, values and place: procedural and continuous
assignment, if condition, case item, ternary arm, port actual, function return, package function,
task, initial, interface, generate block, child instantiated twice, parameter-valued child, package
type, enum member value, nested casts and bare patterns inside a cast, unpacked struct, predefined
integer targets, a typedef'd vector and packed-array target, parameter contexts and overrides).

- converted (base CMP_FAIL, now STRICT_EQUAL in both modes): 34 cells, under
  `tests/probe/r11u639repro/cases/C` with the five controls (c01, p02, p03, p08, p09: equal and
  untouched).
- moved nearer, open: c12, c18, c22, c33, c41, c43 (residues below).
- untouched (abstained): c08, c09, c11, c30, p07.
- `idnew.py` (objects neither golden nor the base has) prints nothing on any cell in either
  mode.  The parent check (`--parent 3`) on the converted cells lists only what bare patterns show
  on both binaries (a pattern constant parented in ours) and one pre-existing field: a
  compilation-unit packed struct used only by a cast keeps no parent in ours, golden parents it at
  the design (the base's rule parents it only for a module signal use).
- The grids of the two causes not taken (E: 14 cells, S: 6 cells) are byte-identical on both
  binaries.

## 4. Residues (by cause)

- Alias copy of a typedef'd vector / packed-array cast target (c33, c41, c43): golden's cast
  refers to a clone of the typedef carrying a Typedef_alias (the weaklyReferenced tail); the rest
  of the tree is golden's.
- Generate block definition view (c18): written by the syntax emitter (TypeEmit emitSyntaxExpr),
  not reached; its elaborated view also differs on the genvar size cast's fold.
- Interface (c22): the elaborated interface instance's continuous assignment is missing on both
  binaries.
- C-style unpacked array typedef (c12): the typedef's listing differs on both binaries.
- Abstained: parameter override actual (c08), variable initializer (c09: golden writes the cast
  only in the elaborated view), replicated pattern (c11, p07), module-body localparam (c30).

## 5. Predicted movers (written before the gate)

- Surelog suite, both modes: CastAssignmentPattern to EQUAL (measured on its own command lines
  with the frozen binary: STRICT_EQUAL 537 / 397 objects, idnew empty).
- probe: the new cases under `tests/probe/r11u639repro` read EQUAL.
- No other row: of the suite trees only CastAssignmentPattern writes a cast over a pattern
  outside a parameter declaration (CastStructMember and rp32 are rejected by slang;
  DefaultPatternAssign and typed_named_pattern write it in parameter declarations and read
  byte-identical on both binaries).

## 6. Gate (stages probe, surelog, uhdm2rtlil; frozen final binary)

- probe: regressions=0, the 39 new cases EQUAL.
- surelog: regressions=0 conversions=2 (CastAssignmentPattern default and testflags, as predicted).
- uhdm2rtlil: regressions=0 conversions=0.
- Content scan against the base's control sweep: besides CastAssignmentPattern, 45 rows read
  moved (ibex and prim_lfsr_perm in uhdm2rtlil; SimpleUVM, MiniAmiq, SeqDriver, ApbSlave and
  Scoreboard in the Surelog suite) and Tnoc reads RAW_STRICT_EQUAL. Rerun in this pass's checkout,
  every one of these rows is byte-identical between the base binary and this pass's binary. The
  control sweep ran in another checkout, so the differences come from `__FILE__` and include paths,
  not from the law.
