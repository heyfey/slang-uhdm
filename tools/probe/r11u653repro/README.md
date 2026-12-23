# Pass 653 (r11u653repro): an anonymous enum with packed dimensions, the inline enum's member values, and the fold of a select-target enum assignment

Base 1faf39aff, pins slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4.
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Implementer only: no independent verifier ran on this pass.

## Table by cause

The brief's six tests, both modes. In each one golden has a struct_typespec or
packed_array_typespec where ours writes a logic_typespec.

| test (census head) | what differs first | where | view | cause | taken |
|---|---|---|---|---|---|
| s:EnumPackedDim (d, t) | `vpiRange` of the typespec of `ep3`. Golden has a packed_array_typespec over an enum. Ours has a logic_typespec. | dut.sv:8 | both | An anonymous enum with packed dimensions after its members. New in Surelog v1.96, commit d4eaa7bc8e. | yes, § anonEnumPackedDimTs653 |
| s:EnumPackedDim (next) | The variable is a packed_array_var in golden and an enum_var / logic_var in ours. | dut.sv:8 | both | Same cause: makeVar_ dispatches on the typespec kind. | yes, § anonEnumPackedDimVar653 |
| s:EnumPackedDim (next) | `B` binds an unlocated enum_const parented at the reference. Ours binds the listed constant. | dut.sv:9-10 | definition | UhdmWriter lateBinding finds no enum_var typespec, so it mints from the value map. | yes, § anonEnumDimRefCopy653 |
| s:EnumPackedDim (next) | The elaborated `assign ep3[0] = B` is a fresh cell with the folded constant. Ours shares the definition's cell. | dut.sv:9-10 | elaborated | writeCont_assign reduces an enum-member right side and clones the cell, for every left side and not only a whole name. | yes, § caSelLhsEnumRhsFold653 |
| s:EnumPackedDim (next) | `B = 8'h3c` is `UINT:60` in golden and `HEX:3c` in ours (in the typespec, the copy and the fold). | dut.sv:8 | both | The inline enum's member value is ExprBuilder's number. | yes, § anonEnumBasedLitValue653 |
| u:local_param_shadows_import, s:LocalParamShadowsImport (d, t) | An unpacked-array parameter whose element is a type parameter bound to a package struct. Golden has a struct_typespec (`p::copro_t`). Ours has a logic_typespec at the type parameter's name. | parameter | elaborated | The element typespec of an array parameter over a type parameter. It is not tied to the shadowing (minimal cell, scratch q/lp01). The tail runs past 3000 pattern lines. | no |
| u:pattern_index_key_struct_array (d, t) | A localparam unpacked array of a module-local struct typedef. Golden's element is a struct_typespec. Ours is a logic_typespec at the typedef name (positional patterns too). | localparam | both | The element of an array parameter over a local typedef. Long tail of pattern / tagged_pattern. Probably the same cause as the row above. | no |
| u:relayed_typeparam_dependent_default (d, t) | The definition-view port `rule_t [N-1:0]`, over a struct type-parameter default whose range depends on a parameter. Golden has a packed_array_typespec (range folded). Ours has a logic_typespec. A literal range is equal. | port | definition | The packed array over a type-parameter default. The tail has the type_parameter's parenting and refs named `rule_t.idx`. | no |
| s:ClassAliasScopeType (d, t) | A nettype over a class-scope struct, reached through a class typedef. Golden has struct_typespec `narrowTsum` with Typedef_alias and a struct_var. Ours has logic_typespec / struct_net. | dut.sv (class) | both | The spans of `T` inside the class (golden 9:32). Not decoded. | no |

## Laws

### § anonEnumPackedDimTs653 (TypeEmit makeTypespec, dims arm; ParamEmit, StmtEmit, TaskFuncEmit parents; R11U653_ANONENUMDIM_OFF)

Golden's rule: Surelog reads the packed dimensions after the last
Enum_name_declaration (CompileType.cpp:1364-1373). It wraps the enum_typespec
in a packed_array_typespec (:1524-1535):

- The wrapper is located by `populateCoreMembers(type, type)` at the FIRST
  member's declarator, name and value included.
- The wrapper is parented at the declaring scope (`pstmt`): the variable for a
  module or package variable, the begin of a function body, the block of a
  block local.
- It carries one range per written dimension.
- Its Elem is an unnamed ref to the unlocated enum_typespec.
- A package variable's package stamp lands on the enum's base typespec, not on
  the wrapper.

Ours wrote a logic_typespec carrying the ranges.

Clauses (CLAUSES):

- The dimensions: ep01 against ep02.
- A written base type: ep30 against ep03. With no base, golden spans the
  wrapper over more than the first member and the variable stays a logic_net
  (residues ep03, ep31, ep32).

Abstentions:

- a port (ep06);
- a typedef (ep08);
- a function's return (ep27);
- unpacked dimensions (ep12);
- a generate-block variable (ep17).

### § anonEnumPackedDimVar653 (TypeEmit makeVar and makeEnumArrayVar; UhdmExporter class properties; R11U653_ANONENUMVAR_OFF)

Golden's rule: ElaborationStep::makeVar_ dispatches on the typespec kind:

- A module variable, a package variable and a class property of the wrapped
  type are packed_array_vars with vpiVisibility.
- A subroutine local and a block local are logic_vars (the base wrote
  packed_array_var / enum_var).

Clauses:

- ep10 against ep02.
- ep11 against ep09.
- ep19 against ep01.

### § anonEnumDimRefCopy653 (ExprEmit named-value arm, UhdmExporter pendingEnumRefs twin, TypeEmit anonEnumCopy653; R11U653_ANONENUMREF_OFF)

Golden's rule: UhdmWriter's lateBinding (UhdmWriter.cpp:3994-4060) binds an
unresolved reference in this order:

1. the typedef-map enums;
2. the module's enum_var typespecs;
3. the design parameters.

The variable is now a packed_array_var, so none of these holds the member, and
lateBinding mints an enum_const from `mod->getValue`:

- name, value and size;
- the Value's `decompiledValue` (Value.cpp:1881): the digits of a number,
  `<size>'b<digits>` of a string-held binary;
- parented at the reference, unlocated.

There is one constant per reference site. An elaborated cell that is cloned
keeps the definition's actual.

Clauses:

- ep01 against ep02.
- ep25 against ep26.
- ep36 against ep23.

### § caSelLhsEnumRhsFold653 (ModuleEmit emitContAssigns; R11U653_SELENUMFOLD_OFF)

Golden's rule: UhdmWriter::writeCont_assign reduces a right side that is an
enum member to the member's constant. It clones the cell per instance, with
the left side cloned too (a part select's bounds, an indexed select's base and
width, parented at the select). This holds for a select or concatenation
left side as it does for a whole name. Details:

- The fold constant has the member's value at the member's size, with no
  left-side width adjust.
- Its decompile is the decimal of an INT/UINT value, otherwise the written one.
- In a child instance, the member of the definition's own typedef is found
  through its declaration site (sf12).

Clauses:

- sf02 against sf01;
- sf05 against sf13 (a signal right side shares);
- sf07 against sf06 (a package-qualified member shares the definition's cell);
- sf03 against sf02 (size).

Abstentions: a generate block (sf11), an interface (sf18).

### § anonEnumBasedLitValue653 (TypeEmit buildEnumTs, based-literal arm; ModuleEmit enum fold; R11U653_ANONENUMLIT_OFF)

Golden's rule: an INLINE enum is compiled by CompileType.cpp:1452
`m_exprBuilder.evalExpr`. An inline enum is one written in the declaration
itself (a variable, or a struct member, typedef'd struct or not). The slIntConst
arm of evalExpr (ExprBuilder.cpp:451-519) makes a based literal a number:

- a sized literal is `UINT:<value>` at its size (signed or not);
- an unsized one is `INT:<value>` with no size;
- x/z digits and literals wider than 64 bits stay strings.

The elaborated fold of such a member decompiles the digits. A typedef enum
(module, package, `$unit`) keeps the literal's own encoding.

Clauses:

- av14 against av02;
- ep23 against av11;
- ep22 against ep35.

Abstentions: x/z (ep36's `A`) and wider than 64 bits (av13).

## Grid coverage

The case tree has 69 cells: 49 under tests/probe/r11u653repro and 20 under
tools/probe/r11u653repro/cases. Each cell was run with both binaries against
golden, in both modes.

- On 60 cells golden differs from the base by the comparators.
- This pass's binary reads STRICT_EQUAL on 40 of those 60, in both modes.
- The 9 cells equal on the base stay equal.
  - Three of them (av08, av14, av15) carry an enum_const value the comparators
    do not reach (base `HEX:3c`, golden `UINT:60`). Their dumps now read
    golden's byte for byte.
- No cell holds an object that neither golden nor the base has: idnew prints
  nothing over all 69 cells, in each mode.
- No base-equal cell differs in parent (`--parent 3`).
- Every case under tests/probe/r11u653repro reads STRICT_EQUAL in both modes.
- The target EnumPackedDim reads STRICT_EQUAL in both modes on its own command
  line (209 and 103 objects).

## Predicted movers (written before the gate)

- s:EnumPackedDim /d and /t: CMP_NOTEQUAL to EQUAL.
- The 49 fresh probe rows of this pass are EQUAL.
- Stay open with their content moved:
  - s:BlackBePipeInt (an inline enum with based member values; the static
    scan of the corpora lists no other swept row with one);
  - any open row with a continuous assignment to a select or concatenation
    whose right side is an unqualified enum member (§ caSelLhsEnumRhsFold653
    is general). Such rows that are equal on the base already have golden's
    fold, so none is predicted to leave EQUAL.
- No other suite row is predicted to move.
- s:LocalParamShadowsImport, u:local_param_shadows_import,
  u:pattern_index_key_struct_array, u:relayed_typeparam_dependent_default
  and s:ClassAliasScopeType stay open and unmoved.

## Residues

- EP:
  - ep03, ep31, ep32: no base type; golden spans the wrapper wider.
  - ep06: port.
  - ep08: typedef. The fold of § caSelLhsEnumRhsFold653 takes 4 keys closer.
  - ep12: unpacked.
  - ep17: generate block.
  - ep27: function return.
  - ep02: no dimensions. This is the base's anonymous-enum ref_typespec
    fullname/parent difference (below).
- AV:
  - av01, av04, av05, av06, av07, av13: the values now read golden's. Left is
    the base's ref_typespec of an anonymous enum_var: golden's is unnamed and
    unparented, ours is named `work@top.e` and parented at the var.
  - av09: a function-local anonymous enum is a logic_var in golden.
  - av10: a package variable's enum typespec parent and package stamp.
  - av12: no base. Golden folds `e = A` to `UINT:0`.
  - av03: package typedef fold decompile `3c`.
- SF: sf18 (interface).
- Rows: the four not-taken rows of the table by cause, 8 rows.

## Gate and content scan (final binary)

Switch-off run first. Pass 653 was switched off (`R11U653_OFF=1`) and the
probe stage swept:

- the only regressions were the 40 fresh rows of this pass that differ on the
  base;
- its content scan against the control holds every committed probe row
  content-equal;
- the switched-off binary writes the pristine binary's bytes on all 69 cells
  (both modes) and on EnumPackedDim.

Gate, stages probe, surelog and uhdm2rtlil, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=49 (all 49 EQUAL).
- surelog: regressions=0 conversions=2: s:EnumPackedDim default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL, as predicted.
- uhdm2rtlil: regressions=0 conversions=0.

Content scan against the base's control sweep: 51579 pairs differ in bytes;
96 have content moved.

- 49 are the fresh rows.
- 2 are the mover s:EnumPackedDim.
- 45 are the checkout path. For each, the pristine binary rerun on the row's
  own command line in this worktree reads STRICT_EQUAL to the final binary:
  - s:MiniAmiq, s:SeqDriver, s:SimpleUVM (d, t);
  - s:Scoreboard (d);
  - s:ApbSlave (d, t; equal rows, still equal);
  - 36 ibex / prim_lfsr_perm rows of uhdm2rtlil.
- 3 RAW_STRICT_EQUAL rows (s:Tnoc d and t, one probe row) are byte-identical
  between pristine and final on their own command line.

So no open row's content moved apart from the converted target. The
prediction that s:BlackBePipeInt would move was wrong: its enums are typedefs,
and the static scan's hit was a false positive.
