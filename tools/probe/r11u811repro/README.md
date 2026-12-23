# Pass 811 (implementer): param_unpacked_struct_array_default

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours. "default" and "testflags" are the uhdm2rtlil stage's two modes
(`--single-unit`, and `--single-unit --nobuiltin` against Surelog
`-nobuiltin`); "def view" is allModules, "elab view" topModules. The cell
runner reads each cell with `-parse` and with `-parse -elabuhdm`.

## Step 0 (written before any edit of a source)

Base binary: the build of a4a50cf79c (scratch pristine.bin).

| Target | default | testflags | `-elabuhdm` cell |
|---|---|---|---|
| `param_unpacked_struct_array_default` (uhdm2rtlil) | CMP_NOTEQUAL (baseline) | CMP_NOTEQUAL (baseline); cell runner CMP_FAIL, 685 dump lines | CMP_FAIL, 687 |

First difference (both modes): the DEFINITION view's `param_assign` of
`DEF` (`localparam s_t DEF = '{a: 8'hA5, b: 4'h3};`). Golden writes its Rhs
as the positional form: the member values as the operation's operands (in
the struct's field order, each parented at the operation), the keys
dropped, and a `ref_typespec` to `s_t` with no parent and no full name.
Ours keeps the two `tagged_pattern`s. The second difference is the source of
it: `localparam s_t TBL [3] = '{default: DEF};` -- golden's def-view
`default:` tagged_pattern holds a COPY of DEF's (rewritten) Rhs, parented at
DEF's `param_assign`, its `ref_typespec` parented at the copy and bound to a
deep copy of `s_t`; ours keeps `ref_obj DEF`. Third: TBL's ELABORATED Rhs,
where golden keeps the assignment-pattern operation (tagged `default:` with
the copy) and ours writes an `array_expr` of three folded constants.
Further causes not read at step 0: TBL2's index key `1:` beside the
`default:`, and the reads `TBL2[1].a`, `TBL[i].a` in the always_comb.

Shape at the place: a keyed (member-name) struct pattern parameter read BY
NAME as the value of a `default:` key of another parameter's initializer,
in a module with no `#(...)` list.

What moved it: a new test (uhdm2rtlil v0.71.5). Neither pin moved the
def-view cause: Surelog v1.96 on cell `cases/A/d02_tbl_default` writes the
same rewritten DEF and the same copy (v1.96 golden read here), and the
release's exporter (slang v12.2) wrote what ours writes. The elab view's
TBL moved with Surelog v2.3 (UHDM fe378b7, #1263: v1.96 wrote the three
elements as operands of the operation, v2.3 keeps the tagged `default:`);
ours wrote the `array_expr` under both.

Decoded producer (Surelog v2.3): `CompileExpression.cpp` compiles a keyed
pattern item (`paStructure_pattern_key`, about :4960-5020); a value that is a
bare `ref_obj` goes through `getValue(name, Reduce::Yes)` unless `ownParam`
holds (the name is a parameter of this component and the component has a
port parameter, i.e. a `#(...)` list). getValue's component arm
(:1185-1215) runs `expandPatternAssignment` over the parameter's
assignment-pattern Rhs, which calls `ExprEval::flattenPatternAssignments`
(UHDM ExprEval.cpp:1031-1265) and writes the result back IN PLACE
(`param->Rhs(rhs)`), then returns `clone_tree(param->Rhs())` re-parented at
the param_assign. The flatten mints the parentless ref_typespec
(ExprEval.cpp:1250-1253).

Nearest laws of the exporter and their boundaries:
- RULE 1 (r9psc) with § patMemberPortListKeepsRef531 (ExprEmit, member
  setters of a parameter initializer's def view): a MEMBER key's bare
  parameter value is replaced by a copy of that parameter's def-view Rhs
  CONSTANT; a definition with a `#(...)` list keeps the ref. It reads
  member keys only, and constant-valued parameters only
  (`defParamRhsConst`).
- § ownPatParamSubst545: the same substitution OUTSIDE parameter
  initializers (`inParamInit` returns), constant values only.
- The unpacked-array `'{default: v}` fill of the elaborated param_assign
  (ParamEmit, DefaultPatternModule / DefaultPatternInt, § defaultFillOneConstant140,
  § defaultFillImportIntOnly153v): writes the `array_expr` for every
  integral element; § defaultFillImportIntOnly153v records that golden
  expands only an `int` element and keeps the pattern for every other one,
  but limits only the import copies.

## Laws

Three laws; the clause table is `CLAUSES`. Switches: `R11U811_OFF` (all),
`R11U811_KEYEDSUBST_OFF`, `R11U811_PATSUBST_OFF`, `R11U811_ELABDEFPAT_OFF`.
State in `src/law/LawState.h` (pass 811 section).

- **§ keyedParamReadSubst811** (ExprEmit `keyedParamReadSubst811`, called
  from the index and default setters of a structured assignment pattern):
  in a MODULE parameter's initializer, a `default:` or index key whose
  value is a bare reference to a parameter of the same module. Definition
  listing: a copy of the read parameter's def-view Rhs constant (RULE 1's
  copy: span, encoding, typespec reference, parent the read parameter's
  param_assign), unless the module has a `#(...)` list (`ownParam`).
  Elaborated listing: a copy of the instance's elaborated Rhs constant at the
  reference's span, no typespec, parented at the tagged_pattern; the
  `#(...)` list is no boundary there. Abstains: package (k09), generate
  block (k08), an expression value (k05).
- **§ readPatParamFlatInPlace811** (same function, struct arm; ParamEmit
  records each def-view param_assign in `defParamPa811`): the read
  parameter's Rhs is a member-keyed pattern of a packed struct typedef of
  the module: it is rewritten in place (member values in field order, each
  parented at the operation, the keys dropped, a parentless unnamed
  ref_typespec to the typedef), and the reader holds a clone parented at the
  read parameter's param_assign with a deep struct copy (§
  patParamAggCopyClone695's builder). The elaborated listing holds a clone of
  the instance's elaborated Rhs parented at the tagged_pattern, its
  constants at the clone (taken out of § tagPatLeafUnparented721v's walk via
  `elabPatClone811`); under a named index key the clone's ref_typespec and
  its member references take the key's name (s06, `work@dut.0`). Abstains:
  `default:` inside the read pattern (s04), a member key's struct value
  (s05), an unpacked struct (s13), enum / aggregate members, an interface's
  definition listing (s17; its elaborated listing does substitute).
- **§ unpackedDefaultKeepsPattern811** (ParamEmit, the elaborated
  `'{default: v}` fill): a module's own unpacked-array parameter given only
  a default keeps the assignment-pattern operation unless the element is
  `int` (`int unsigned` included), which keeps the array_expr fill. The kept
  operation's `default` string_typespec hangs at the key's ref_typespec
  (impCopyTagTsAtRef694, golden k07 / e02).

## Grid (cell runner, both `-parse` and `-parse -elabuhdm`; final binary)

66 cells (B/b06 dropped: slang rejects `'{default: '{a:.., b:..}}` on an
array of struct, as it rejects the suite test
`param_unpacked_struct_array_default_pattern`). 29 convert (base CMP_FAIL,
final STRICT_EQUAL in both modes): a00 (the target), d02, b04, b09, b10, b11,
b13, b14, c04, c05, e04, e05, e06, k03, k06, k07, k13, k14, s01, s02, s06,
s07, s09, s10, s11, s12, s14, s16, s18. Seven were equal and stay equal byte
for byte (d01, b01, c02, c03, e01, e07, e09). The rest stay
not equal; every one of those nearer golden or unchanged (dump-diff lines
golden/final below golden/base on every cell that moved). The 20 distinct
converted cases are under `tests/probe/r11u811repro/cases` (duplicates of
the grid were not copied: d02 = s01, b09 = s14, b10 = s11, b11 = s12,
b13 = k07, c04 = s02, c05 = k06; b04 and b14 shadow s06 and e04).

New-object check (idlist23 keys type/name/parent-type, both modes, 66 cells):
0 cells with an object neither golden nor base has. Switch-off: with
`R11U811_OFF=1` the final binary writes the base's bytes on every cell in
both modes (65 of 65 with output).

## Residues (minimal sources in `cases/`)

- **Reader fold** (S/s03 = B/b05, A/d03): a POSITIONAL struct Rhs read by
  a `default:` key; golden's elaborated `assign o = DEF.a` (and `TBL[1].a`)
  folds to DEF's constant parented at the cont_assign, ours shares the
  definition's cont_assign.
- **int element typespec** (K/k01 = B/b08, k02, k10, k11, k12): the
  elaborated `int` fill's element constants of a default read from a
  parameter carry a ref_typespec (parent the constant, no name) to an
  unlocated signed int_typespec in golden.
- **Kept-pattern literal sizing** (E/e02, e03, e08; S/s19): the kept
  pattern's unsized default literal and unsized struct member values are
  sized at the element / field width in golden (`5` size 32, `'1` UINT:4095
  size 12; s19 `165` size 8, `'1` UINT:15 size 4), e03 types it with a
  byte_typespec; golden keeps e02/e03's elaborated `assign o = TBL[0]`
  unfolded.
- **default key in the read Rhs** (S/s04): golden flattens it too (the
  default fills the remaining fields).
- **member key's struct value** (S/s05): an older fold writes a constant
  there; golden substitutes the clone.
- Abstentions with other causes left: k08/s08 generate, k09 package,
  s13/b12 unpacked struct, s17 interface definition listing; b02, b03 = s15,
  b07, b15, c01, c06, k04, k05 unchanged (pn SAME), causes outside this
  pass.

## Predicted gate movers (written before the gate)

uhdm2rtlil: `param_unpacked_struct_array_default` default and testflags
convert to EQUAL; `param_unpacked_struct_array_default_pattern` stays
SLANG_REJECT (our bytes on the rejected source move; no verdict). Of the 219
uhdm2rtlil tests with an assignment pattern only those two change bytes.
Probe: no regression; this pass's 20 cases read EQUAL. surelog / svtests:
no regression, a few rows with a module's non-int unpacked `'{default: v}`
parameter may move content toward golden without converting.

## Slips

- An earlier iteration changed two call sites of src/ExprEmit.cpp with
  `sed -i` instead of the Edit tool (an argument removed); the content was
  checked by the build and by every later Edit.

No independent verifier ran on this pass yet.
