# Pass 675 (r11u675repro): the open rows nearest to golden, strict-only rows at 0 to 12 keys

Implementer pass. No independent verifier has run on this pass yet (the
campaign's verifier follows). Base f8394d74a (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `-` / golden = Surelog;
RHS / `+` = ours.

## Table by cause

Every target was read in both modes on the base (control sweep of
f8394d74a), golden against ours with `uhdm-strictcmp` and with the parent
field (`--parent 3`). The two modes have the same cause in every row.

| Test | What differs (all objects) | Cause | Golden pairs? | Taken |
|---|---|---|---|---|
| yosys_issue_4871_multiline_string (u) | 2 `attribute desc` ends (6:6-6:38 golden, 6:6-7:16 ours), def and elaborated listing | Surelog ends an object at its last token's start line, start column + text length; a string continued over a line is one token. Laws 220/224 move constants and the objects ending where a constant ends; an attribute value is no constant | yes, ML m01/m02 | **yes**, § strContTokenEnd675 |
| TfClassTypedDefault (s) | full names of the out-of-body `R::include_coverage` and its three formals' typespec references (`work@top.R::...` golden, `R::...` ours); parents of the function and of the call's arguments | `R::f(...)` finds the `$unit` method by name and sets `tf->VpiParent(call)` at every call compiled; full names are computed through that chain | yes, OB grid | **yes**, § unitOobLastCallParent675 (the arguments' parent is not taken: parent-only, see residues) |
| concat_folded_replication_port_actual (u) | the folded `{Pad{1'b0}}` constant's ref_typespec full name (empty golden, `work@dut.u_c.data_i` ours); its parent (none golden, the concatenation ours) | a replication folded as the direct operand of a concatenation in an elaborated port actual has no parent; its typespec reference is named through that (empty) chain | yes, RP r13/r14 | **yes**, § catReplFoldUnparented675 |
| ArrayExprFuncArg (s) | one int_typespec location (the fold of `MAX_VADDR_CNT(VADDR, CNT)`: golden the function's return type 25:17, ours the parameter's 34:12) | as pass 604/666 named it: the evaluation replay (law 497's emulator) records no fold for a call whose actual is an unpacked array (`folds 0` in the 497 trace), so § typedParamFoldTs519 abstains | not re-measured | no: needs the replay to run an unpacked-array formal |
| lrm_tristate_gates (u) | binding identity: golden's `~en_a` operand inside `en_b & ~en_a` (a gate terminal) is bound to the definition's `logic_net en_a`, ours to the instance's | a gate terminal's nested operands keep the definition binding in golden; grid GT (default mode): `~en` alone, `eb & en`'s second operand, `eb & (en & ec)`'s inner operands, `~a` read the definition net, the first operand of a binary operation the instance net; the elaborated mode (`-elabuhdm`) reads all of them equal on the base | partly (GT t01-t07), rule not stated (the first-operand exception is not decoded) | no |
| ClogParam (s), ClogOfParamOfInstanceInitializedByStructMember (u) | the child's `Aw = $clog2(Depth)`: golden's argument is the SAME hier_path object as the child's `Depth` param_assign right side (`Info.x`, not folded), ours a copy at Depth's span with its own ref_obj and ref_typespec | Surelog substitutes the instance's unresolved complex value of `Depth` uncopied; the value exists only because Surelog does not fold `Info.x` of a cast-initialized struct parameter (`Depth` stays 999) | no minimal pair outside this Surelog non-fold | no |
| typaram_typedef_2d, typaram_pav_dims (u) | typedef chain over a type parameter: golden lists `entry_t` / `pair_t` / `data_t` typespecs with the module as parent and a separate expansion per use; ours shares | as pass 611 named it (shape of law 524's residues) | no | no |
| FuncStruct (s) | the package typedef `sha_word_t`: golden's copy named bare `sha_word_t` with a ref_typespec to `hmac_pkg::sha_word_t` under the function's formal; ours the qualified typespec directly; parents of the package typedef clones (module vs package) | package typedef clones per import (laws 111, 215); not decoded | no | no |
| unpacked_struct_member_default (u) | elaborated `assign lo = p1.lo;` and `assign l2 = p2.b;`: golden folds the member read to the member's DEFAULT value constant (4'h5 at the default's span, 4'h9), ours keeps the hier_path | Surelog reduces a read of an unpacked struct variable's member to the member's declared default. That holds here only because nothing writes p1.lo; a written member would fold to a value the variable does not hold (IEEE 1800-2017 7.2.2: the default is the initial value only) | golden-only cell `cases/SD/s01_default_written` (`initial p1.lo = 4'h7;` beside `assign lo = p1.lo;`): golden still folds to 4'h5, a value the variable does not hold after time 0 (IEEE 1800-2017 7.2.2: a member default is an initial value; 10.3: a continuous assignment reads the current value) | no (named and left for the user: a value that contradicts the source, not a form) |

## Laws

### § strContTokenEnd675 (R11U675_STRCONTEND_OFF)

Site: `src/UhdmExporter.cpp` `setLoc` and `locKey497` (helper
`strContEnd675`). Surelog: `ParseUtils::getEndLineColumn`
(third_party/Surelog/src/Utils/ParseUtils.cpp:42-48), the end of a token is
its own line and its start column plus its text length. Rule: an object
whose source range ends at the closing quote of a string literal that is
continued over a line (backslash-newline inside the literal) ends on the
literal's start line at the literal's start column plus the raw text's
length (continuation backslashes and newlines counted). The literal is the
text from the range's last `"` back to the unescaped `"` before it. A macro
location is not read (residue m15). Laws 220 and 224 keep their cells:
the constants and the objects ending where a constant ends already had this
end, so every other ML cell is byte-identical.

### § unitOobLastCallParent675 (R11U675_OOBCALLPARENT_OFF)

Site: `src/TypeEmit.cpp` `unitOobLastCallParent675`, run design-final from
`src/ParamEmit.cpp` after law 224's drains. Surelog: CompileExpression.cpp
:7408-7422, the `cls::m(...)` arm finds the `$unit` method by its `cls::m`
name (getTaskFunc) and sets `tf->VpiParent(call)` at every call it
compiles; UHDM computes every full name nobody stored from the parent chain
(BaseClass::ComputeFullName, which skips a func_call's name). Rule: the
`$unit` class's out-of-body method (listed on the design as `cls::m`) is
parented to the last call that compiles it and its full name (and each
stored full name under it that began with `cls::m`) is read through that
call. Order measured: module definitions in name order (o05/o20; o13
declaration order does not count); inside a module the subroutines first
(o25 against o29), the other items in source order (o07, o26, o27, o28).
Abstains when any call of the method is in a generate scope, a class, a
package, an interface, a program or outside every module (o15, o19, o21,
o22, o24); a method nobody calls keeps the design (o03, golden too).

### § catReplFoldUnparented675 (R11U675_CATREPLUNPARENT_OFF)

Site: `src/ModuleEmit.cpp` `foldConnReplNested54`'s walk (law 54's fold
of a nested replication in an elaborated port actual). Rule: when the
replication's direct parent is a concatenation, the folded BIN constant has
no parent and its ref_typespec stores an empty full name (golden reads it
through the empty chain). A binary operation (r14) or a ternary arm inside a
concatenation (r16) keeps law 54's parent and name. Count literal or
parameter (r01/r02), package-parameter count (r07), two replications (r15),
a concatenation under a binary operation (r17), two instances (r08), a
generate-for of three (r09).

The clause table with its pairs is `CLAUSES` in this directory.

## Grid and coverage

Cells under `tests/probe/r11u675repro/cases/{ML,OB,RP}` read STRICT_EQUAL
in both modes on the final binary; the cells under `cases/` here are
residues or evidence. Every cell was run on the pristine and the final
binary in both modes (`-elabuhdm` / `--elabuhdm` the second).

| Grid | cells | golden differs from the base | the law gets right | moved away / new key / parent rise |
|---|---|---|---|---|
| ML (continued strings) | 15 | m01 (law's shape), m15 (macro), m03 m04 m07-m11 m13 (other causes, CMP_FAIL) | m01 both modes | 0 / 0 / 0 |
| OB (`$unit` out-of-body calls) | 29 | 26 | 21 both modes (o26/o27 take golden's parent and name, CMP_FAIL for another cause) ; 5 abstentions (generate, class) | 0 / 0 / 0 |
| RP (replications in port actuals) | 16 | 9 | 9 both modes | 0 / 0 / 0 |
| GT (gate terminals, evidence for lrm_tristate_gates) | 7 | 6 default mode | not taken | byte-identical |

New keys: `idnew.py` (golden, base, final) printed nothing on any changed
cell. Parent differences against golden (`strictcmp.parent --parent 3`): in
none of the 62 changed cell-modes does the count rise. Generate axis: RP
r09 (generate-for of three) converts; OB o15/o22 (generate) abstain with
golden's other rule named; ML m11 (generate-for) unchanged, CMP_FAIL for
another cause.

## Movers (predicted before the gate)

Conversions: TfClassTypedDefault (Surelog, d and t),
yosys_issue_4871_multiline_string (uhdm2rtlil, d and t),
concat_folded_replication_port_actual (uhdm2rtlil, d and t). Probe: the 44
new cases of this pass. No other row is expected to change its status; a
row with a `$unit` out-of-body method called from a module, an attribute
or other object ending at a continued literal, or a replication inside a
concatenation in a port actual may change bytes.

## Residues

- Parent of the call's arguments (OB, TfClassTypedDefault): golden parents
  the argument expressions of a `cls::m(...)` call to the call
  (CompileHelper.cpp:5066-5131, only when unparented); ours leaves them
  without a parent. Parent field only (not in the verdict); not changed.
- OB o15/o22/o24 (generate), o19/o21 (class method): the law abstains.
- ML m15: a continued literal from a macro argument (golden ends on the
  macro line).
- The open targets of the table above.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0. sv-tests and downstream not run (no target there; the
verifier's and the master's gates read them).

- probe: regressions=0 conversions=8 changes=0 only-fresh=44. The 44 are
  this pass's cases. The 8 older cases that convert are the laws' shapes
  in earlier passes' grids, all toward golden: r11u432repro TN/tn13 and
  TP/tp04, r11u479repro PC/pc11 and PC/pc11u, v11u402repro VO/vo02_static_used,
  v11u424repro VP/vp04, v11u501repro VA/va04_extern (`$unit` out-of-body
  method called from a module: § unitOobLastCallParent675), v11u137repro
  brk/e01_repl_in_concat (§ catReplFoldUnparented675).
- surelog: regressions=0 conversions=2 (TfClassTypedDefault d, t).
- uhdm2rtlil: regressions=0 conversions=4 (concat_folded_replication_port_actual
  d, t; yosys_issue_4871_multiline_string d, t).

Every suite mover was predicted; the 8 probe conversions were not named
before the run (the prediction named suite rows only).

Content scan (`scripts/content_scan.sh` of the gate against the control
sweep of f8394d74a): 103 pairs moved in content. 44 ONLY_SWEEP are this
pass's new cases; 14 are the conversions above (8 probe, 6 suite). The other
45 (the ibex and prim_lfsr_perm uhdm2rtlil rows and ApbSlave, MiniAmiq,
Scoreboard, SeqDriver, SimpleUVM in both modes) are the worktree's
checkout path in a `__FILE__` string: the PRISTINE binary rerun on each
row's own command line in this worktree reads STRICT_EQUAL
(`--canon-fullname 2`) against the gate's database, all 45. No open row
moved.
