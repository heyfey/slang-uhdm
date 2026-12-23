# r11u571repro — census head 5: strict comparison, first differing field `type`

Implementer pass 571. Base f3244d819 (the pushed head d27a84952 plus the verified patches of
passes 567 and 568; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The head is three rules

The 16 target rows (8 uhdm2rtlil tests, both modes) are STRICT_NOTEQUAL with exactly one
object of a different UHDM type. Read one by one on the base (`uhdm-strictcmp --dump-a/--dump-b`):

| cluster | tests | first differing object (golden / ours) | rule | Surelog source | this pass |
|---|---|---|---|---|---|
| A: evalFunc poisons on a case item | func_casez_wildcard_items | elaborated `cont_assign` Rhs of `keep2count(8'b00011111)`: `func_call` / `constant` UINT:5 | a case item whose first digit is x/z/? makes get_value fail | UHDM templates/ExprEval.cpp:8099-8123 (case arm), :2156-2205 (get_value), NumUtils.h:56-81 | § caseItemXzKeepsCall571, EQUAL both modes |
| B: a select write in the unvalued-actual replay | func_local_dyn_indexed_partsel_write, func_local_packed2d_outer_partselect | elaborated `cont_assign` Rhs of `f_fill(offset)` / `gen_idx(seed)`: `func_call` / the stale `'0` literal of the function body | the replay skipped `be[off+:2] = ...`; Surelog reads the index with get_uvalue, or stores an unreduced value | ExprEval.cpp:7314-7392, :7490-7520, :7557-7590, :7623-7627, :8094-8096 | § unvaluedSelectWriteKeepsCall571, EQUAL both modes |
| C: enum base range in a package elaborated listing | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu, rp32_r5p_wbu | the elaborated `riscv_priv_pkg`'s `csr_adr_t` member `perm` -> `csr_perm_t` -> base `logic_typespec` range left: `constant` INT:1 / `operation` `2-1` | not decoded (below) | | residue |
| D: foreach array reference typespec | foreach_index_signed_shift | definition listing, `foreach (data_i[i])`'s `ref_var data_i` typespec: `logic_typespec` (the element type parameter's `logic [3:0]`) / unlocated `array_typespec` | not decoded (below) | UhdmWriter.cpp:2580-2960 lateTypedefBinding | residue |

## Nearest existing laws

- § caseItemXzKeepsCall571 is NEW, one more member of the evalFunc keep family that
  § evalFuncSelectKeepsCall148 started (src/ModuleEmit.cpp: § evalFuncCastMemberKeepsCall191,
  § evalFuncOmittedDefaultKeepsCall196, § evalFuncPkgParamVarSelKeepsCall237,
  § evalFuncUnreducedOperandKeepsCall287). It is read in the same two keep lists (the module
  cont_assign site and the generate-scope site). § dfltArgTaintExec204v already modelled the case
  arm for a selector that reads an unset formal; v11u539's R11V539_UNSUPPORTED_OFF fix noted that
  the case arm "matches exactly" for a wildcard case but only abstains the stale-literal replay
  there. Neither models an item that does not parse.
- § unvaluedSelectWriteKeepsCall571 EXTENDS § srlgUnvaluedActualLitRetFold8's replay
  (`UhdmExporter::constCallFold` under `unvaluedFormals8`), whose assignment arm modelled a plain
  name Lhs only and silently skipped a select Lhs, and § selLhsRootWrite559 (Emu497), whose note
  already says a select of an unvalued formal "leaves invalidValue set and the run stops" but which
  only declined to keep the root there; the run itself went on stamping.

## Law 1 — § caseItemXzKeepsCall571 (switch R11U571_CASEXZ_OFF)

`UhdmWriter::writeCont_assign` reduces an elaborated whole-Rhs user call with `evalFunc`, and only
a constant result replaces the Rhs (the producer § evalFuncSelectKeepsCall148 decodes).
`evalStmt`'s `case_stmt` arm (ExprEval.cpp:8099-8123) compares the case expression with each item
expression in order by `get_value` (int64 equality for every case kind: casez and casex have no
wildcard semantics here) and stops at the first equal item; an item without expressions
(`default`) never runs. `get_value` of a binary, octal or hex constant parses its digits with
`NumUtils::parseBinary/parseOctal/parseHex` (ExprEval.cpp:2176-2205) = `std::from_chars` over the
longest valid prefix (NumUtils.h:56-81): a value whose first digit is x, z or ? parses nothing,
`invalidValue` is set, `evalStmt` runs nothing more (:8094-8096) and the call is kept. An inner x/z
just ends the prefix (`4'b1zzz` reads 1).

Implementation: src/ModuleEmit.cpp `r571CaseXzKeeps`, in the evalKeep148 list of the module
cont_assign site and in evalKeepGen148 of the generate-scope site. Claimed only where the scan is
exact: every actual constant, the case statement reached through declarations and expression
statements alone, its expression reading formals only (valued with slang's evaluator from the
actuals), each item expression before the poisoning one an integer literal of at most 63 bits;
the scan stops (no claim) at the first item equal to the case value.

## Law 2 — § unvaluedSelectWriteKeepsCall571 (switch R11U571_SELWRITE_OFF)

In § srlgUnvaluedActualLitRetFold8's territory (an actual Surelog cannot value, so the formal is
unset) the replay skipped an assignment to a select: `be = '0; be[off+:2] = 2'b11; return be;`
folded to the stale `'0`. `ExprEval::setValueInInstance` (ExprEval.cpp:7314-7330) first reduces
the Rhs:
- if it reduces to a value, the indexed_part_select, part_select and bit_select arms
  (:7490-7520, :7557-7590, :7623-7627) read the base / bounds / index with `get_uvalue`; an index
  reading an unset name sets `invalidValue`, and nothing later runs: the call is kept even when the
  returned value does not depend on the write (SW sw04, sw08), and no later literal is stamped;
- if it reads an unset name it does not reduce, and the variable's stored value becomes that
  expression (:7354-7392): a later read of the variable is not a constant (sw02 keeps), while a
  variable never read again changes nothing (sw05 folds).

Implementation: src/ModuleEmit.cpp `constCallFold` (the assignment arm of the replay, one select
of a plain name only: a select of a select is a var_select, which no select arm reads) poisons in
the first case and makes the root unknown in the second; src/TaskFuncEmit.cpp Emu497 `exprStmt`
stops the stamping run in the first case. A select written with constant indices and a constant
value (sw03) is computed by Surelog into a fresh constant: not modelled, left as before (residue).

## Grid (golden = Surelog v1.92; pristine = the base binary, new = this pass)

Gate cases: tests/probe/r11u571repro/cases (CZ, SW, each with a LAW file). Evidence and residues:
tools/probe/r11u571repro/cases. Driver: `grid.sh <work dir> <case dir>...` (SLANG_UHDM names the
binary). "golden" = what golden lists as the elaborated cont_assign Rhs.

| cell | shape | golden | pristine | new |
|---|---|---|---|---|
| CZ/cz01_first_item_z | casez, first item `8'bzzzzzzz0` | keep | STRICT_NOTEQUAL type | STRICT_EQUAL |
| CZ/cz02_plain_items (tools) | control, plain items | fold (arm literal) | NOT_EQUAL | NOT_EQUAL (pre-existing fold-literal residue) |
| CZ/cz03_first_item_match (tools) | first item equal, z item after | fold | NOT_EQUAL | NOT_EQUAL (same residue) |
| CZ/cz04_second_item_z | first item missed, second z | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz05_casex_x | casex `4'bxxx1` first | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz06_inner_z (tools) | `4'b1zzz` matches f(4'b0001) | fold to that arm (4'd7) | NOT_EQUAL | NOT_EQUAL (value residue: slang folds 1) |
| CZ/cz07_case_q | `case`, `4'b???0` first | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz08_return_items | arms return | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz09_hex_z | `8'hz0` | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz10_genscope | call in a generate block | keep | NOT_EQUAL | STRICT_EQUAL |
| CZ/cz11_assign_before | assignment before the casez | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| CZ/cz12_pkg_func | package function | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| SW/sw01_idxpart_formal_base | `be[off+:2] = 2'b11; return be;` | keep | STRICT_NOTEQUAL type | STRICT_EQUAL |
| SW/sw02_bitsel_rhs_formal | `m[0] = s; return m;` | keep | STRICT_NOTEQUAL | STRICT_EQUAL |
| SW/sw03_const_partsel (tools) | `be[1:0] = 2'b11; return be;` | fold (fresh constant) | NOT_EQUAL | NOT_EQUAL (residue) |
| SW/sw04_other_local_idx | `t[off] = 1'b1; return 8'd5;` | keep, `8'd5` bare | NOT_EQUAL | STRICT_EQUAL |
| SW/sw05_other_local_rhs | `t[0] = b; return 8'd5;` | fold | EQUAL | EQUAL |
| SW/sw06_no_select | control | fold | EQUAL | EQUAL |
| SW/sw08_idxpart_then_whole | index write then `be = 8'd7` | keep | NOT_EQUAL | STRICT_EQUAL |
| SW/sw09_bitsel_idx_and_rhs | index and value read the formal | keep | EQUAL | EQUAL |
| SW/sw10_idxpart_return_other | index write, another local returned | keep | EQUAL | EQUAL |

Switch-off identity: with `R11U571_OFF=1` the new binary writes the pristine bytes for every case
of this grid (39 databases, md5), and over the corpora and the probe set (onoff.py, below).

## Residues

- Cluster C (rp32_r5p_alu, _bru, _mdu, _wbu, both modes): first differing object the elaborated
  `riscv_priv_pkg` listing's `csr_adr_t` member `perm` -> enum `csr_perm_t` -> base
  `logic_typespec` (riscv_priv_pkg.sv:31) range left: golden `constant` INT:1 (31:21-22), ours
  `operation` `2-1`. Reduced to cases/EP/ep10_importer_shadows_struct: a package `q` that
  wildcard-imports `p` and declares its own `s_t`, shadowing `p::s_t` (rp32's riscv_isa_i_pkg
  declares its own `csr_adr_t`). Golden: `q` lists `p::e_t` with the range folded, and the
  elaborated `p` listing's enum AND its struct member's enum read folded (one object). Ours: the
  elaborated `p` lists a folded enum but the struct member still points at the unfolded definition
  enum. Without the shadowing typedef (ep11, `p::s_t` imported into `q` too) ours is STRICT_EQUAL;
  without any importer (ep01, ep04) golden's elaborated enum base stays UNFOLDED and ours folds
  (NOT_EQUAL at stage 1, in the weakly-referenced tail: a different, pre-existing residue).
  So golden folds the range of the enum's base typespec in place when an importer package imports
  the enum (CompileHelper::importPackage's typedef copy, src/DesignCompile/CompileHelper.cpp), and
  every holder of that object sees it. The next pass should decode which typespec objects the
  import shares and mutates, and why our struct member keeps the definition enum when the struct
  itself is not imported. ep09 (`q` shadows and a module uses `q::s_t`) is a further stage-1 residue
  of the same area (golden folds `q::s_t`'s range, ours does not).
- Cluster D (foreach_index_signed_shift, both modes): first differing object the definition
  listing's `foreach (data_i[i])` array reference `ref_var data_i`, typespec golden
  `logic_typespec` 10:30-41 (the type parameter `element_t`'s `logic [3:0]`, i.e. the ELEMENT of
  `element_t [Width-1:0]`), ours an unlocated `array_typespec` (the pendingForeachArrayTs drain,
  src/StmtEmit.cpp, mints one for a port). Grid cases/FE: golden binds a port's foreach reference
  to `logic [3:0][3:0]` whole (fe02), to the element typedef for `el_t [3:0]` (fe04), to the type
  parameter's typespec for `el_t [3:0]` and `el_t` (fe01, fe06), and an unlocated array_typespec for
  an unpacked port (fe05); a module variable `el_t [3:0]` binds the element too (fe03, ours the
  variable's own typespec). The binder is `UhdmWriter::lateTypedefBinding`'s module_inst arm
  (UhdmWriter.cpp:2840-2890: variables, parameters, then `port->Typespec()`, then nets), whose
  answer is then wrapped by the unsupported_typespec's ranges (:3117-3136); why a packed port's
  answer is the element and a `logic [3:0][3:0]` port's is the whole type is not decoded. fe01, fe03
  and fe06 are STRICT_NOTEQUAL and fe02, fe04, fe05 NOT_EQUAL on the base.
- cz02, cz03 (a folded call whose golden constant is the executed arm's literal, ours unlocated),
  cz06 (Surelog's prefix parse picks another arm than slang's casez), sw03 (a constant select write
  is computed by Surelog into a fresh constant): not this law's, recorded as evidence.

## Movers

Predicted from the grid and the census before any corpus run: the six target rows of clusters A
and B (func_casez_wildcard_items, func_local_dyn_indexed_partsel_write,
func_local_packed2d_outer_partselect, both modes) and this pass's own cases.

Where the laws fire (`onoff.py`: slang-uhdm alone, with and without `R11U571_OFF=1`, over every
surelog and uhdm2rtlil row in both modes and every tests/probe case, fenced tests dropped; 42592
databases): 22 differ, all others byte-identical. The 22: the six target rows, the 16 cases of
this pass that the laws reach, and three earlier probe cases that were NOT predicted by name:
r11u159verify/cases/lvi/l05_function_body (`index` arm), r11u192repro/cases/B/b17_tf_bounds
(`value` arm), r11u549repro/cases/F/f01 (`index` arm). All three are STRICT_NOTEQUAL `type(1)` in
the baseline and on the base binary and STRICT_EQUAL on this pass's binary (judged by hand with
grid.sh): the same shape as the SW grid, a select written in a function called with an unvalued
actual. No case moved away from golden. sv-tests are not covered by onoff.py; the gate reads them.
