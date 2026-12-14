# Pass 733 (implementer): an unpacked-array table built by a function, § unpTdParamNamedClone733, § unvaluedTableSelKeeps733, § tableCallArgBare733 and § multiDimTdRetTwin733

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Base dfb763931.  Distances: `all` = object keys (kind, name, line:col,
parent kind) golden and ours do not share, `vis` = the same without the
parent, reached objects (the campaign's nearvis measure).

| Test | Verdict before -> after (default / testflags) | all/vis before -> after (default; testflags the same) |
|---|---|---|
| func_unpacked_table_param (u) | CMP_NOTEQUAL / CMP_NOTEQUAL -> STRICT_NOTEQUAL line / STRICT_NOTEQUAL line | 198/142 -> 0/0 |
| pkg_param_cast_width (u) | CMP_NOTEQUAL / CMP_NOTEQUAL -> unchanged | 282/212 -> 282/212 |
| struct_param_compare_genif (u) | CMP_NOTEQUAL / CMP_NOTEQUAL -> unchanged | 1204/1098 -> 1204/1098 |
| StructPatternCompare (s) | CMP_NOTEQUAL / CMP_NOTEQUAL -> unchanged | 1315/1189 (testflags 1371/1247) -> unchanged |

func_unpacked_table_param: the chain, each cause removed in a scratch
build in turn (the row is `localparam perm_lists_t PERM =
get_permutations(...)` with `typedef int unsigned perm_lists_t
[NoRounds][InpWidth]`, read as `PERM[0][i]` in a generate-for):

1. (C3) the generate-scope continuous assignment `p[i] = PERM[0][i]`:
   golden keeps a var_select, ours folded it to a constant -> § unvaluedTableSelKeeps733.
2. (C2) the elaborated param_assign's kept func_call: golden writes the
   literal actual bare, ours stamped the formal's int_typespec -> § tableCallArgBare733.
3. (C4) the function's return variable: golden's twin of the
   two-dimension typedef has the listing's multi-dimension shape (span
   through the first `]`, two ranges), ours the one-range twin -> § multiDimTdRetTwin733.
4. (C1) the parameter's typespec: golden a named clone of the typedef
   with an alias (definition: to the listing; elaborated: to a copy of it
   that keeps the listing's instance), no vpiSize and vpiSigned on the
   parameter; ours an unnamed array_typespec at the declaration -> § unpTdParamNamedClone733.
5. (C5) the second `for` loop's variable takes the first loop's
   int_typespec (golden 19:12, ours 22:12).  This is pass 729's
   forInitStampFirstOfName729 (not in this base); left to it, not
   written here.  It is the only field left: with every law of this pass
   the row reads uhdm-cmp equal and strict `line` only, both modes, key
   distance 0/0.  With 729 landed beside this pass the row is expected to
   read STRICT_EQUAL in both modes (not measured: the two passes are in
   different trees).

pkg_param_cast_width (read to its first three divergences; no law
written, grid cases/K):

1. The package listing's cast `NSPrefixW'({...})` in `AppCfgLcCtrl`:
   golden vpiSize 256, ours none.  Golden sizes it when a module reads
   the package parameter inside an UNPACKED-ARRAY parameter's pattern
   (K k02 body localparam array, k03 port array, k04 child, k05 even
   when nothing reads the array, k08 two elements); a scalar parameter
   with the same default does not (k01 port, k06 body parameter, k07
   child port; and pass 728's verifier grid R r05).  This is the sizing
   rule the 728 verifier asked for, on pairs: k03 / k01.
2. The definition view of `pd`: golden keeps `ref_obj
   kmac_pkg::AppCfgLcCtrl` inside `'{kmac_pkg::AppCfgLcCtrl}`; ours
   expands the package pattern there (K k02..k05, k08: golden 1 or 2
   ref_obj, ours 0).
3. The elaborated `u.KmacAppCfg` param_assign: golden's array pattern
   holds the package pattern flattened (positional operands, the cast
   sized 256 with a ref_typespec `work@dut.u`); ours keeps tagged
   patterns under an operation of size 266.
   None was removed in a scratch build (see Slips).

struct_param_compare_genif and StructPatternCompare (same divergences;
read from the dump, not removed in a scratch build):

1. The package's elaborated listing of `SeedInfoPageSel`: golden folds
   `{SeedBank, CreatorInfoPage}` to a 4-bit BIN constant (4'b0001), ours
   keeps the concatenation of two UINT constants (pass 707's fold
   abstains here, its cases t04, t11).
2. The `sel: SeedInfoSel` operand: golden's operand is the parameter's
   own value constant (parented at its param_assign, a ref_typespec to
   the bit_typespec 7:13), ours a fresh untyped constant.
3. The same two shapes in `IsolatedPageSel` (line 15) and per elaborated
   scope.

## Laws

### § unpTdParamNamedClone733 (R11U733_UNPTDCLONE_OFF)

src/ParamEmit.cpp: the unpacked-array parameter branch (after the
definition's `defParamArrayTs` record) and the elaborated pattern
operation's typespec (beside concatArrParamDefTs151); predicate
`unpTdParamAlias733`.  A module parameter, not overridden, declared with
the bare name of a typedef of the module's own body that is an unpacked
array of an integral non-aggregate element, is typed by a NAMED clone of
the typedef's listing (the typedef's span and name, the listing's ranges,
the unitAssocTdMultiDim406 shape for two or more dimensions, inner
references named `<param>.<typedef>`) whose Typedef_alias reaches the
listing in the definition and, in the elaborated module, a copy of the
listing (no alias, named `<param>.<typedef>.<typedef>` within, the
listing's instance); the parameter carries no vpiSize and no vpiSigned.
An elaborated pattern value (`'{1, 2, 3, 4}`) is typed by its own named
clone (`<inst>.<typedef>`) whose alias reaches a second clone
(`<inst>.<typedef>.<typedef>`, no instance).  Cases B, D d11.

### § unvaluedTableSelKeeps733 (R11U733_UNVALSEL_OFF)

src/ModuleEmit.cpp, `unvaluedTableSel733` and its three readers in
emitContAssigns (module scope: the elaborated module lists the
definition's cont_assign; the generate-scope element fold; the general
fold).  A continuous assignment whose whole right side is an element
select of an unpacked-array parameter (not overridden) initialized by a
call of a user function keeps the select when Surelog leaves the call
unvalued: two or more unpacked dimensions (ExprEval::setValueInInstance
stores a two-index write as the whole variable, so evalFunc's result is
dropped and the param_assign keeps the func_call), or
srlgParamCallUnvalued (a body parameter, c04).  Cases A, C, D.

### § tableCallArgBare733 (R11U733_TABLEARG_OFF)

src/ExprEmit.cpp, beside law 500's def-view arm.  The elaborated
parameter-initializer call of a function whose return type has two or
more unpacked dimensions keeps an integer-literal actual bare (c06),
where a one-dimension call kept for its body parameter stamps the
formal's typespec (c04).

### § multiDimTdRetTwin733 (R11U733_RETTWIN406_OFF)

src/TaskFuncEmit.cpp, the unpacked-array typedef return twin.  The twin
of a module-body typedef with two or more written dimensions is built in
the listing's unitAssocTdMultiDim406 shape (golden a01: 2:11 to 2:31,
two ranges, the int element).  Package, `$unit` and class typedefs keep
the base's twin (e04 unmeasured beyond its first divergence).

## Pairs, abstentions and residues

CLAUSES lists every clause with its pair or residue.  Residues under
cases/ (not equal, before and after, unless noted):

- A a03, a06, C c01: a one-dimension table built by a call: golden folds
  the call to an array_expr (and selects of it to constants); the base
  keeps the func_call.  Not on the row's chain.
- A a12, D d10: a two-dimension PATTERN table read in a generate block:
  golden's cont_assign Rhs is the pattern's own leaf object (shared,
  parented at the pattern); ours a fresh constant.  STRICT_NOTEQUAL type
  after (CMP_FAIL before).
- A a14, E e06: a parameter actual of the kept call (`f(S)`): golden
  types it by the parameter's own int_typespec, ours by the formal's.
  STRICT_NOTEQUAL line after (CMP_FAIL before).
- D d12: a default-pattern value folds to an array_expr whose typespec
  stays the base's unnamed one.  STRICT_NOTEQUAL name (default) after.
- D d04: an instance overriding a parameter the typedef's dimensions
  read: golden marks the elaborated param_assign vpiOverriden.
- B b07 (package typedef), b08 (`$unit`), b09 (struct element), b11
  (packed two-dimension typedef), E e01 (typedef plus own dimensions),
  e02 (overridden parameter), e03 (interface), e04 (package typedef
  returned), e05 (overridden table): abstentions; the law does not fire
  on b07, b08, b09, b11, e01, e03.
- C c03, c05, c07, c08: scalar int / packed neighbours of grid C (c05 and
  c07 equal on the base and after; c03 and c08 unchanged).
- K k01..k08: the reader grid of pkg_param_cast_width's first divergence
  (base binary only).

Parent-only, not read by either comparator: the module typedef
LISTING's range operation `INT:1` constant is parented in ours and
unparented in golden (base, every cell); lcobjects counts it as the one
`idnew` key of every cell of the grids.

## Coverage

Held-out neighbours, all STRICT_EQUAL in both modes: generate-for of 1
(d01), 3 (d02, two rows), 4 iterations; generate-if (a15); two (a13)
and three (d03, overrides of another parameter) instances; dimensions
read from module parameters (d05, as the row); `parameter` keyword
(d07); byte, logic and int unsigned elements (d08, a09); ranged
dimensions (d09); three dimensions (a10); two tables (d06); a module
scope read (a04); always_comb and operand reads (a16, a11).

Switch-off identity: with the four R11U733 switches set, every grid cell
(A to E, K: 56 cells) gives a dump identical to the base's, both modes.
Neighbouring passes (22, 245, 249, 251, 301, 406, 500, 516, 529, 579,
631, 645, 670, 721, 723, 725, 727, 728 and their verifiers; 1485 probe
cases): our databases byte-identical in dump to the base's, both modes.

## Predicted movers

func_unpacked_table_param default and testflags: CMP_NOTEQUAL ->
STRICT_NOTEQUAL (line, pass 729's cause).  The 32 new probe cases
(only-fresh).  No other row expected; a suite row with a module-body
unpacked-array typedef parameter or a multi-dimension module typedef
return would move in content.

## Gate (probe, surelog, uhdm2rtlil; the frozen final binary)

Exit 0.  probe: regressions=0 conversions=0 changes=0 only-fresh=32 (the
32 cases of this pass, EQUAL).  surelog: regressions=0 conversions=0
changes=0.  uhdm2rtlil: regressions=0 conversions=0 changes=2, the two
predicted (func_unpacked_table_param default and testflags CMP_NOTEQUAL
-> STRICT_NOTEQUAL line).  Movers equal the prediction.

Content scan against the control sweep of the base: 55522 pairs with
different bytes, 55487 STRICT_EQUAL, 1 RAW_STRICT_EQUAL
(r11u123canon t07_nested_struct_dag16: dumps differ only in the source
path of the worktree), 32 ONLY_SWEEP (the new cases), 2 NOT_EQUAL (the
row of this pass, both modes).  No other row moved in content.

## Slips

- The first divergences of pkg_param_cast_width,
  struct_param_compare_genif and StructPatternCompare were read from the
  dumps and the K grid; none was removed in a scratch build (the brief
  asks for three removals per row not taken).
- The neighbouring passes' 1485 cases and the switch-off identity were
  measured on the build before the last one, which differs from the
  final binary in comments only (dumps identical on the cases checked).
