# Pass 629 (r11u629repro): a constant both sides write, with another text, width or value kind

Implementer pass, base ae1472f5f. Three laws:
§ boundLeafValueKind629, § uniqOvPlainEnc629, § caCastLeafFold629.
No independent verifier had run when this README was written.

## Census of the 13 target tests, by cause (both modes)

Read on golden and on the control sweep of the base, both modes (the
default mode and the test's own flags read alike for every row).

| test | first difference | cause | after this pass |
|---|---|---|---|
| u: paramod_override_inlined_localparam | `INT:4` vs `UINT:4` of a parameter leaf in a part-select bound of an elaborated port connection (`a[H-1:0]`, `H = 2**IdWidth`) | P2, § boundLeafValueKind629 | **EQUAL** (both modes) |
| u: paramod_wide_array_param | `vpiSize` 64 vs 32 of an untyped override (`.cord_dims_p(2)`) in a child instantiated twice with different values | O, § uniqOvPlainEnc629 | **EQUAL** (both modes) |
| u: yosys_issue_6406_sv_casts | three module-scope cont_assign folds over size casts: golden `INT:-2` / `INT:256` / `INT:-5`, ours `UINT:254` / `INT:0` / `UINT:251` | C, § caCastLeafFold629 | first difference gone, reachable dump equal; what remains: the typedef casts (`signed_byte'(a)`, `unsigned_byte'(…)`, `signed_struct'(a)`, `unsigned_union'(a)`): golden writes standalone copies of the typedefs' logic_typespecs and ranges that ours lacks, and parents the union member's logic_typespec otherwise. Another cause, not taken |
| u: bits_type_param | `$bits(entry_t)` of a module typedef whose members are type parameters: golden evaluates it at the type parameters' DEFAULTS (3) in the definition's param_assign and parameter value and in the elaborated parameter's value; only the elaborated param_assign carries the override's 50 | T | not taken: a new evaluation (the typedef at default type parameters) in three places |
| s: CastStructMemberSize | a range bound that reads a struct parameter's member: golden shares the pattern operand's constant | S (pass 621) | not taken |
| u: iface_member_packed_elem_select | S, plus a ref_typespec name | S | not taken |
| u: param_shadows_wildcard_import | the package's W param_assign value (10 vs 9) and a typedef parent | two causes | not taken |
| u: union_array_elem_member_write | an enum constant as a dimension size | pass 625's cause | left to pass 625 |
| s: CompoundAssignRhsAlias | F2: a compound assignment in a constant function aliases its right local (Surelog#4214); golden's reduced values carry `INT:` and size 32, 28 lines | F2 | not taken |
| u: ibex_cs_registers | P1, 787 reachable lines | P1 | not taken |
| s: BlackParrotComplex | Surelog folds a concatenation-initialised unpacked parameter element to `1'b0` and instantiates a different module in a generate-if | K | not taken |
| s: MacroPasteName | preprocessor: macro expansion inside `` `" `` strings and an undefined macro's text | preprocessor | not taken |
| s: Rggen | first difference a constant `1` vs `0` at 30:22; 3340 reachable lines, most of them param_assign and interface_inst placement | large | not taken |

Two tests convert. One more loses its first difference; what remains is
another cause, named above.

## The laws

### § boundLeafValueKind629 (ModuleEmit.cpp, foldBareParamBoundIn; R11U629_BOUNDLEAFKIND_OFF)

When a parameter leaf of an operation bound in an elaborated child's
part-select connection is folded, golden's constant is the parameter's
value as UHDM's reduceExpr reads it (the ref_obj arm answers
`inst->getValue(name)`). So its kind is the value's. `2**I`, `I-0`,
`I*2`, `8/I` and `-(...)` give INT; `I+2`, `I|1`, `1<<I`, `$clog2` and
literals give UINT, whatever the declared type. The instantiating
instance's param_assign already carries that kind. The leaf takes it
when the digits are the same.

Grid BL (P2g: operators x declared types x bound positions, 216 cells):

- 34 cells convert in default mode, 32 in elab mode.
- The remaining moved cells are residues of other causes (CLAUSES).

### § uniqOvPlainEnc629 (ParamEmit.cpp, override encoding; R11U629_UNIQOVPLAIN_OFF)

v1.95 encodes an untyped parameter's override the same way whether or
not the instance is uniquified. The tested shapes:

- a child instantiated twice with different values;
- a child with a generate block;
- an interface;
- a child in a generate block.

Golden reads one constant per pair of default and override forms. The
uniquified arm wrote the v1.87 encoding (UINT at the value's width).
Under the law, an untyped, unranged parameter with a default takes the
plain arms. It abstains on a sized based literal actual and on a
parameter with no default.

Grids:

- OU (Og): 6 default forms x 6 override forms x 4 shapes, 144 cells.
- Og2: interface, generate parent, typed, ranged and no-default, 46 cells.

Results:

- Og: 32 cells convert in each mode.
- Og2: 10 cells convert in each mode.
- 10 Og2 interface cells move to STRICT_NOTEQUAL parent in elab mode.
  That is the interface's cont_assign parent and full name. The lit_*
  interface cells already show this difference on the base.

### § caCastLeafFold629 (ModuleEmit.cpp, genTernInt64Eval22 / caFoldEnc27 / the module-scope cont_assign install; R11U629_CASTLEAF_OFF)

A size cast is a leaf of reduceExpr's int64 fold. In the base, the
module-scope install declined every cast, and slang's value (the
target-width arithmetic) stood. The cast's constant:

- `N'(e)`: UINT at N, sign-extended to INT when the operand is a signed
  predefined-integer parameter.
- `W'(e)`: UINT at W. A negative operand is not folded.

The operators then combine as in the landed fold: sub, mul, div and
minus give INT; add gives UINT unless an operand is INT or DEC. A UINT
result is masked to the target width (adjustSize).

Grid CF (Cg): 38 expressions x target widths 8 and 16, plus a child
module and two generate-scope cells, 79 cells. 46 convert in each mode.

## Clauses

See CLAUSES: each clause has a minimal pair or is a named abstention
with its residue cases.

## Grid coverage (final binary)

| grid | cells | golden != base | ours right (converted) | base-equal kept | regressions | idnew prints (both modes) |
|---|---|---|---|---|---|---|
| CF / Cg | 79 | 60 | 46 / 46 (default / elab) | 19 / 19 | 0 | 0 |
| BL / P2g | 216 | 175 default, 107 elab | 34 / 32 | 41 / 109 | 0 | 0 |
| OU / Og | 144 | 92 | 32 / 32 | 52 / 52 | 0 | 0 |
| OU / Og2 | 46 | 39 | 10 / 10 | 7 / 7 | 0 | 0 |

- **Switch-off check.** With R11U629_BOUNDLEAFKIND_OFF,
  R11U629_UNIQOVPLAIN_OFF and R11U629_CASTLEAF_OFF set, all 485 cells of
  each mode are byte-identical to the pristine binary.
- **Target tests.** idnew prints nothing on the three moved targets in
  either mode. The other ten targets are byte-identical to the base.

## Predicted movers (written before the gate)

- uhdm2rtlil:
  - paramod_override_inlined_localparam: to EQUAL, both modes.
  - paramod_wide_array_param: to EQUAL, both modes.
- Content moves with no verdict change: uhdm2rtlil
  yosys_issue_6406_sv_casts, both modes.
- probe: the new cases under tests/probe/r11u629repro read EQUAL. Open
  probe cases whose first difference is one of these three constants
  may convert. No row leaves EQUAL.
- surelog: no mover predicted.

## Residues

The residue cases are under cases/ here, with their clause in CLAUSES:

- BL: a bare bound; the bit/logic/integer typespec kind; a conditional's
  param_assign kind.
- OU: a sized literal actual; no default; a typed parameter's cast; an
  interface's cont_assign parents; the cast of a large override.
- CF: a negative parameter-width operand; `signed'`; a cast of a cast;
  a type cast; a generate scope.

## Gate (frozen final binary; stages probe, surelog and uhdm2rtlil)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=50`. The 50
  fresh rows are this pass's cases, all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`. The four
  conversions are paramod_override_inlined_localparam and
  paramod_wide_array_param, both modes, as predicted.
- Not run: svtests (no target there) and downstream (the master's
  landing gate). The predicted downstream movers are the four converted
  uhdm2rtlil rows and yosys_issue_6406_sv_casts in both modes (its
  database bytes moved; its verdict did not).

## Content scan against the base's control sweep

101 pairs have moved content:

- 50 are this pass's new probe cases.
- 6 are the target rows: the four conversions and
  yosys_issue_6406_sv_casts in both modes. Read against golden,
  yosys_issue_6406_sv_casts's reachable dump is now golden's. The
  remaining difference is the typedef-cast typespec copies (census
  table).
- 45 open rows are known noise:
  - ibex and prim rows, uhdm2rtlil, both modes;
  - SimpleUVM, MiniAmiq, SeqDriver and Scoreboard (UVM `__FILE__`
    strings);
  - ApbSlave (a column).

  For each of the 45, the pristine binary was rerun on the row's own
  command line in this worktree. Against the gate's database, every one
  reads STRICT_EQUAL under `uhdm-strictcmp --canon-fullname 2`: the pass
  does not touch them.
- Tnoc (both modes) and one probe case read RAW_STRICT_EQUAL.

No open row moved.
