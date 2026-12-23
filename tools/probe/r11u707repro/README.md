# Pass 707 (implementer): folds of a concatenation inside a struct parameter's pattern

Base 3a027a8e6 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Independent verifier: not yet run (the master assigns one).

## Prediction (written before the gate)

- surelog: CONVERSION ParamSubstituteComplex, default and testflags. No other mover.
- uhdm2rtlil: no mover.
- probe: 31 only-fresh cases under tests/probe/r11u707repro, all equal. No change to an existing case.
- sv-tests and downstream were not run. The laws act only on a concatenation member of a struct parameter's pattern in the elaborated flatten, so no mover is expected there.

## Gate (final binary, stages probe surelog uhdm2rtlil)

Exit status 0.

| Stage | Result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=31 only-committed=0` |
| surelog | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`: CONVERSION ParamSubstituteComplex default and testflags (CMP_NOTEQUAL -> CMP_EQUAL; strict comparator STRICT_EQUAL both) |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |

The movers are exactly the prediction.

The first gate run read the same databases but failed the law-index check: clause texts held `|` characters, and the clause table splits on that character. The text was fixed and the gate run again.

Content scan against control/3a027a8e6 found 78 moved pairs:

- 31 are the fresh cases.
- 2 are the converted row.
- 45 are the known `__FILE__`-path rows: 36 ibex and prim rows, the UVM rows (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard) and ApbSlave.

All 45 were rerun with the base binary on their own command line in this worktree. Each reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database. No open row moved.

ParamSubstituteComplex goes from key distance 95 to 83. The 83 are typespec clones and parents that neither comparator reads.

## Laws

Both laws are in `src/ParamEmit.cpp`, inside the elaborated struct-pattern flatten of `emitParameters` (RULE 4 of r9psc and the concat fold under it). `R11U707_OFF` switches both off; with it, every grid cell and the target row are byte-identical to the base binary.

### patConcatOneBitOpFold707 (`R11U707_ONEBITCAT_OFF`)

RULE 4 (r9psc) says that a concat member with an operation element is not folded. That rule was measured before UHDM f680f99 (#1169). Since then, `ExprEval::reduceExpr` folds these operators to a 1-bit UINT, so the vpiConcatOp arm no longer aborts and the concat folds:

- logical: `!`, `&&`, `||`
- reduction: `& ~& | ~| ^ ~^`
- `reduceCompOp` operators, which were already 1 bit: `== != < <= > >=`

The law's predicate, as a property of the source, is that every operation element of the concat is one of those operators. Its operands must be literals, integral parameter references, or further such operators. When that holds, the concat folds like a concat of references and literals: a BIN constant at the member size, with no typespec.

Measured on golden in cases/oc:

- Bitwise binary `&` and `^` (64-bit fold) keep the operation, and so does `===` (no arm).
- Every operator in the set above folds.

Abstentions:

| Construct | Golden | Residue cases |
|---|---|---|
| `~A`, `A + B`, `A ? B : A`, a part-select operand | Folds, at an operand-dependent width | a12, a15, a16, a20 |
| A struct localparam in a generate block | Folds, but this flatten is not reached | t07 |
| The package's own listing | Folds at the concat's width | t04 |

### patConcatOwnWidthBits707 (`R11U707_CATOWNBITS_OFF`)

When a concat member folds, golden writes the concat's own bits: the sum of the operand widths, from the vpiConcatOp arm's `cval`. `adjustOpSize` then resets only vpiSize to the member width. We used to re-encode the value at the member width.

| Case | Golden value | vpiSize |
|---|---|---|
| 4 bits into 5 | `0111` | 5 |
| 6 bits into 5 | `011101` | 5 |
| `{4'hA, 2'b01}` into 8 | `101001` | 8 |

Measured in cases/cw.

## Side finding (not taken)

RULE 3 (r9psc) writes the member's typespec on a folded concat of parameter references only. Golden writes it only when another parameter reads that member through a select:

- `parameter f_t G = F.M` (cw/r03) gets the typespec.
- Without that read (cw/r01, cw/w07), there is none.

That is a state effect of Surelog's evaluator, and no target row needs it. It is recorded here and not taken.

## Grid

The grid has 49 cells (o1 to o5), both modes. Golden differs from the base in 41 of them. This binary makes 31 strictly equal in both modes; those 31 are the cases under tests/probe.

The cells this binary changes but does not make equal are t02, t03, t04, t06, t08, t11 and w07. Every one of them is closer to golden than the base (gn < gp). The remaining divergences are the abstentions and the struct-copy family.

lcobjects.sh over all cells, both modes: no FLAG, idnew empty, no object that neither golden nor the base has.

## Table by cause

Distances are `all`/`vis` from nearvis701, default mode. Only ParamSubstituteComplex's chain was measured with a scratch build (this pass's binary). The other rows were read on golden against ours and reduced to minimal golden cells. None of their first causes was removed in a scratch build.

| Row | Divergences read (in order) | Cause, with minimal cell | Taken | Before → after |
|---|---|---|---|---|
| ParamSubstituteComplex (s) | (1) `IntFmtMask` concat of `&&`/`\|\|` elements: golden BIN:0011 at size 5, ours an operation. (2) After (1): the fold's value string, golden `0011`, ours `00111`. | (1) patConcatOneBitOpFold707; (2) patConcatOwnWidthBits707 (cells oc/*, cw/*). After both: STRICT_EQUAL in both modes. The remaining keys are typespec copies and parents that neither comparator reads. | yes | 95/71 → STRICT_EQUAL d+t |
| genvar_param_slice_by_struct_array_member (u) | (1) The package parameter `{96'({..}), 104'({..})}`: golden keeps the concat of size casts, ours a 200-bit constant (and a BIN value on the parameter). (2) A > 64-bit package parameter read in a cont_assign: golden keeps `ref_obj pk::X`, ours substitutes the constant (scratch g6/k04, no cast). (3) The struct-array member reads (`PartInfo[k].offset`): golden's per-use copies (179 constants, 45 tagged_patterns). | (1) A size cast reduces to a UINT of its width below 64 bits (concat folds, k09/k02 equal), to a 64-bit UINT at 64 (the concat aborts, k08), and not at all above 64 (k01/k07 keep the cast). (2) A rule of its own (k04). | no: (1) and (2) are evaluator boundaries on several existing laws (impCopyCastFold, r10fsv2 L4); not decoded within the pass | 730/712, unchanged |
| param_genscope_localparam_elem_override (u) | (1) Generate localparam `INITIAL_VALUE = {16 x 2'hN}`: golden keeps the reordered concat operation, ours folds to UINT. (2) The override `INITIAL_VALUE[i][j]`: golden keeps a var_select. | (2) is the multi-dimensional packed-parameter select family (g7/p02, p06: a two-index select of a 3-D packed parameter stays a var_select, also substituted into the child). The one-index select of a 2-D parameter folds to ONE bit (g7/p01, p05: BIN:0 size 1 where IEEE 1800-2017 7.4.5 gives 2'b01). | no: the select family is the user's decision | 910/846, unchanged |
| param_packed_3d_elem_override (u) | (1) `INIT[1][2]` override: golden keeps the var_select, ours the value 2'b01. (2) The same for 16 generate instances. (3) The generate localparam's concat, as in the row above. | The same family (g7/p02). | no | 1029/965, unchanged |
| genscope_packed3d_indexed_partsel (u) | (1) The definition listing: generate variables `box_t rho_in` take a per-variable clone of `box_t` at 5:5, where golden takes the module's typedef object (2:11). (2) The range ref_obj `W` fullname: golden `work@top.box_t.W`, ours `box_t.W`. (3) 100 generate-scope parameter/param_assign pairs only golden writes (pass 700's residue). | (1) and (2) are on the boundary of passes 697/700 (generate typedef variables). | no | 890/886, unchanged |
| ff_reset_loop_named_pattern_cfg_index (u) | (1) The child's `output pkg::pad_attr_t [N-1:0] attr_o`: golden writes a packed_array_net and no variable, ours a packed_array_var. (2) Behind it, 64 typespec_member and 48 enum_typespec copies (the struct-copy family). | (1) The minimal pair g8/q01 (package-qualified struct type with packed dims: net) against g8/q02 (the same type imported: variable). q03 (literal range) also gives a net, q04 (scalar) a struct_net, already equal. Site: the ANSI port signal in ModuleEmit (pass 662's bareAnsiTdDims laws cover only a port with no direction). | no: identified, not written | 722/660, unchanged |
| StructPatternCompare (s), struct_param_compare_genif (u) | (1) Golden has nothing where ours binds a range ref_obj to package parameter `BankW`'s constant (minimal g9/m03). (2) Behind it, golden's per-use copies of `page_addr_t` (88 typespec_member, 46 to 76 struct_typespec). | Golden copies the typespec `bit [BankW-1:0]` per use, and the copy's ref_obj has no actual. Ours shares one typespec whose ref_obj is bound. This is the struct-copy family. | no | 1356/1222 and 1204/1098, unchanged |

Shared causes: the multi-dimensional select family covers the two `elem_override` rows. The per-use struct/typespec copies stand behind ff_reset_loop, StructPatternCompare and struct_param_compare_genif.
