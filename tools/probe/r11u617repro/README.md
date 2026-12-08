# r11u617repro — where golden keeps a range bound's expression and where it folds it (census heads 2 and 5)

Implementer pass (no independent verifier has run yet). Base 8f175a815
(slang v12.2, Surelog / UHDM v1.95, uhdm2rtlil v0.71.3). Targets: the 11
tests of census head 2 (golden operation, ours constant) and the 6 of head 5
(golden constant, ours operation), 17 tests, 34 rows in the two modes.

Direction everywhere: `-` / LHS = golden (Surelog), `+` / RHS = ours.

## Census by cause (the first thing: it decides the order)

The first object where golden and the base differ was read for every test
and both modes (refmap diff of the control sweep's database against the
golden, then the object's source construct). One cause per deciding place in
Surelog; the cause with the most tests first.

| # | cause: the deciding place | tests (rows) | head | taken |
|---|---|---|---|---|
| C1 | the definition listing substitutes a PACKAGE parameter's value into an expression it otherwise keeps (CompileHelper compileExpression with reduce off still resolves `pkg::P` / an imported `P` through the package's elaborated value: an `int`-typed constant inside the kept operation). Ours keeps the reference, or folds the whole operation | DivisionOfSize, OverriddenTableSelect, param_genscope_localparam_elem_override, genvar_param_slice_by_struct_array_member, prim_lfsr_perm (10) | 2 and 5 | no: residue R1 |
| C2 | an elaborated type parameter overridden with a module-local vector typedef: `elabTypeParameter_` clones the definition's typedef typespec, whose bounds were compiled unreduced (`TW-1` kept); ours built the clone from slang's folded type | TypeParamRelayBitsScope, typaram_bits_declaring_scope (4) | 2 | **yes: § tpOvrTdCloneKeepsDefRange617** |
| C3 | a definition-listing net range whose bound names an enum constant through a package alias: golden keeps the operation, ours folds | packed_array_enum_alias_elem_read, packed_array_enum_alias_width (4) | 2 | no: residue R3 (further diffs behind it) |
| C4 | ibex `lfsr_seed_t` (a package typedef whose width is a package parameter expression) read in the definition listing: golden the folded constant, ours the operation | ibex_dummy_instr, ibex_if_stage (4) | 5 | no: residue R4 (tens of further diffs) |
| C5 | the loop variable of a `foreach` over a module's packed vector: Surelog's foreach compilation hands the loop variable a copy of the DECLARATION's typespec (definition listing: bounds unreduced); ours minted a fresh typespec from slang's folded type | foreach_comb (2) | 2 | **yes: § foreachLoopVarDeclVecTs617** |
| C6 | `$bits` of a package alias typedef in the elaborated listing: golden keeps the call unreduced | bits_pkg_typedef_alias (2) | 2 | no: residue R6 |
| C7 | a packed array whose element is a type parameter, in the definition listing | struct_member_typeparam_array (2) | 2 | no: residue R7 |
| C8 | a `$unit` typedef's leaf width | packed_typedef_elem_leaf_width (2) | 5 | no: residue R8 |
| C9 | an indexed part-select's operand in a generate-for local's pattern assignment | genfor_local_unpacked_array_pattern_assign (2) | 5 | no: residue R9 |
| C10 | a struct member element write's range | struct_member_elem_writes_update_range (2) | 2 | no: residue R10 |

C1 is the largest cause and is not taken: its places (a range bound, a
parameter value, a case item, an index) each read a different compile path
and the grid of this pass did not reach a rule that holds over them. What the
grid did show of it: FE/f23 and TP/t20, t26 (below) are its minimal cells:
golden writes `pk::W - 1` as `operation(constant 3 typed int, 1)` in the
definition listing, where both new laws abstain.

C2 and C5 are both opened by v1.95 (results/moved_by_surelog-v1.95.txt lists
TypeParamRelayBitsScope and typaram_bits_declaring_scope).

## Law § tpOvrTdCloneKeepsDefRange617 (C2)

Switch `R11U617_TPTDRANGE_OFF`. Site: src/ParamEmit.cpp, the elaborated
type_parameter's typedef-clone branch (`else if (!its)` after
§ tpEnumCopyAtTypedef184), and the relay branch above it
(§ tpRelayCopyRefChainName577's `typeParamElabTs` share). Helper
`tdDefRangeCopy617` (src/TypeEmit.cpp); clone registry `tpTdClone617`
(src/law/LawState.h).

Golden's rule: the type parameter of an elaborated instance whose override
names a typedef declared in a module, written as a `logic` / `bit` vector
with ranges, carries a clone of the definition's typedef typespec, its bounds
the definition's compiled expressions (`TW-1`, `8-1`, `$clog2(N)`), the
references stored without a full name (the reader names them through the
clone's parent chain), bound under `--elabuhdm` to the parameter of that
name in the instance that holds the type parameter. A relay of such a type
parameter (`cache #(.tag_t(tag_t))` inside an overridden `relay`) holds its
own clone, not the relay's.

Clauses (CLAUSES): the parameter is OVERRIDDEN (t01 against t21: a
`localparam type T = l_t` has no clone of this form); the typedef's written
type is the vector itself (t01 against t15, an alias `typedef tag_t tag2_t`);
every reference in a bound names a parameter of the typedef's own module (t02
against t20 `pk::W`, t26 imported `W`: golden substitutes the package value,
C1); a relay level gets its own clone (t29, t30 against the base: elab mode).
Abstentions: t14 (an unpacked typedef), t16 (a typedef in a generate block:
no definition-listing site), t25 (a packed array of the typedef), t27 (an
interface child; the law moves it toward golden, the rest is the interface
variable's typespec, another cause).

## Law § foreachLoopVarDeclVecTs617 (C5)

Switch `R11U617_FEDECLTS_OFF`. Site: src/StmtEmit.cpp, the foreach loop
variable's typespec (the `makeTypespec(*arrSym)` mint), drained in
src/UhdmExporter.cpp before `pendingLoopVarTs9` (`foreachPortLv617`,
src/law/LawState.h); copy helper `declVecTsCopy617` (src/TypeEmit.cpp).

Golden's rule: the loop variable of `foreach (s[i])` over a module's port,
variable or net declared `logic` / `bit` with packed ranges and no type name
is a `logic_var` / `bit_var` over an unparented COPY of the declaration's
typespec as the definition listing holds it (bounds unreduced: `N-1`,
`N*M-1`, `$clog2(N)-1`, `L-1` of a localparam, the imported package
parameter's substituted constant), the copy's references bound to the
parameter under `--elabuhdm` while the declaration's stay unbound (the copy
is a copy: f01 elab). The same in always_comb / always_ff / initial, a task
of the module, two loops over one declaration, nested loops, a child
instantiated twice with two overrides, an uninstantiated module, a signed
and an ascending range, a `reg` and a `var` declaration.

The copy's span is the minted typespec's (the whole written type), not the
declaration object's: golden's copy of `logic [3:0][3:0] d` ends after the
last dimension where the declaration's own typespec ends after the first,
and `logic [7:0] v = 8'h5` likewise (the first gate on a binary that copied
the declaration's span read six probe cases EQUAL -> STRICT_NOTEQUAL on
endcol: r11u443repro PV/pv03, r11u587repro FG/var_vec2, r11u588repro
K/k09_packed_dim, v11u443repro VP/vp09 and VP/vp22, v11u588repro
D/d21_packed2; cells f35 to f37 added for it; all six EQUAL again, and the
1308 probe cases holding a `foreach` read their baseline status).

Clauses (CLAUSES): written vector with no type name (f02 against f08, a
typedef'd vector); a module, not an interface (f05 against f11); the
statement not under a generate construct (f02 against f20); no scoped name
in a bound (f28 against f23, C1); the declaration in the module body (f02
against f33, a block-local variable, and f10, a function formal).
Abstentions: f09 (a generate block's variable), f13 (a packed struct array),
f15 (an implicit-type net `wire [N-1:0] w = s`: golden binds the folded
object to the iterated reference and the unfolded one to the loop variable,
ours the reverse, at the base too). Moved toward golden, not equal: f19 and
f32 (the loop variable now golden's; the iterated reference's typespec
differs as at the base).

## Grids and coverage

`cases/TP/*` (27 cells) and `cases/FE/*` (37 cells), each run in both modes
(default and `--elabuhdm`) on golden, the base binary and the final binary,
and with both switches set (bytes = the base's, every cell, both modes).
Cells that read strictly EQUAL in default mode moved to
`tests/probe/r11u617repro/cases/<G>/<case>` (a `LAW` file each); residues
stay here.

| grid | cells | golden differs from base (def / elab) | final EQUAL (def / elab) | non-equal cells moved | object neither golden nor base has |
|---|---|---|---|---|---|
| TP | 27 | 23 / 23 | 19 / 19 (15 converted + 4 equal at base) | t27 toward golden (refmap 4→2, elab 5→3) | 0 |
| FE | 37 | 35 / 35 | 26 / 26 (24 converted + 2 equal at base) | f19, f32 toward golden (4→2, elab 13→9 / 11→7) | 0 |

Every abstention cell reads byte-identical to the base in both modes.

## Predicted movers (written before the gate)

Converted to EQUAL in both modes: uhdm2rtlil foreach_comb,
typaram_bits_declaring_scope; Surelog TypeParamRelayBitsScope (6 rows,
measured on the single rows with the final binary). Probe stage: the new
cases under tests/probe/r11u617repro read EQUAL (new rows, no baseline). No
row moves away.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary:
exit 0. probe regressions=0 conversions=0 changes=0 only-fresh=45 (the 45
new cases, all EQUAL); surelog regressions=0 conversions=2
(TypeParamRelayBitsScope default, testflags); uhdm2rtlil regressions=0
conversions=4 (foreach_comb, typaram_bits_declaring_scope, both modes).
Movers = the prediction, nothing else. (A first gate, on a binary whose loop
variable copy took the declaration's span, read six probe regressions on
endcol; see the FE law above. The gate was run again on the fixed binary.)

## Content scan (against the control sweep of 8f175a815)

54 row databases differ in content (49 NOT_EQUAL, 2 STRICT_NOTEQUAL, 3
RAW_STRICT_EQUAL; the 45 new probe cases are ONLY_SWEEP). The 6 target rows
are the conversions. The other 48 (the 17 ibex rows and prim_lfsr_perm of
uhdm2rtlil in both modes; SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Tnoc in
both modes and Scoreboard default of the Surelog suite; one canon probe
database) read the same reference map as the control (0 lines) and differ
only by the checkout path: a `__FILE__` string constant (the control sweep
ran in another checkout) and, in ApbSlave, the columns after that macro's
expansion. No open row moved by either law.

## Residues

R1 (C1, 5 tests, 10 rows): package parameter substitution in kept
expressions; cells FE/f23, TP/t20, t26. R3, R4, R6 to R10: one cause each
(table), not reached by this pass. FE/f15, f19, f32, f33, f09, f13, f10 and
TP/t14, t16, t25, t27 are the named abstentions above.
