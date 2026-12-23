# Pass 727 (implementer)

Base e13c3ad63. Three laws, each switched; with `R11U727_OFF=1` the binary
writes the base's bytes on every cell of the three grids in both modes (154
runs) and on both converted rows.

No independent verifier has run on this pass yet (v11u727repro is the
verifier's).

## Targets

| row | mode | before (all/vis) | after (all/vis) | verdict after |
|---|---|---|---|---|
| uhdm2rtlil packed_func_formal_elem_width | default | 20/18 CMP_NOTEQUAL | 2/0 | STRICT_EQUAL 839 |
| uhdm2rtlil packed_func_formal_elem_width | testflags | 20/18 CMP_NOTEQUAL | 2/0 | STRICT_EQUAL 749 |
| uhdm2rtlil struct_array_elem_pattern_assign | default | 52/28 CMP_NOTEQUAL | 32/8 | STRICT_EQUAL 814 |
| uhdm2rtlil struct_array_elem_pattern_assign | testflags | 52/28 CMP_NOTEQUAL | 32/8 | STRICT_EQUAL 724 |
| uhdm2rtlil param_2d_unpacked_default_map | both | 128/112 | 128/112 | not taken |
| surelog ParamUnpacked2DDefault | default / testflags | 79/67, 93/75 | same | not taken |
| surelog StructParamPatternChildOverride | both | 103/87 | same | not taken (first cause pass 725's) |
| uhdm2rtlil default_pattern_enum_elem_rows | both | 357/349 | same | not taken (no end) |

(all = object keys not shared with golden, parent kept; vis = parent dropped.
The keys left on the converted rows are parents and weakly referenced copies,
which neither comparator reads.)

### packed_func_formal_elem_width, chain

1. The elaborated `SUB[i]` with `SUB = gsl(N)` (a `while` loop with branches):
   golden folds the element select; the base keeps the call because
   caBitTableCallWordFold579 reads only straight-line bodies. Removed by
   § caBitTableCallRunLastSel727.
2. The definition's `SUB` typespec: golden binds the io_decl typespec of
   `gol`'s formal, since `OFF = gol(SUB)` is two-dimensional (Surelog's
   evalFunc rebinds the reduced argument's typespec to the formal's). Removed by
   § defParamArgFormalTs727.
3. The weakly referenced typespec copies follow from 2 (gone with 2).

### struct_array_elem_pattern_assign, chain

1. `2'(k)` as a member of an assignment pattern in a generate-for
   cont_assign: golden writes `UINT` constant size 2, no typespec. Removed by
   § genPatSizeCastFolds727.
2. and 3. The rest are parents, cont_assign identity and weakly referenced
   objects, which neither comparator reads.

### Rows not taken

- param_2d_unpacked_default_map / ParamUnpacked2DDefault: (a) golden writes
  `ref_var ret` with an implicit module `logic_net ret` where ours writes a
  `packed_array_var`; (b) the second loop variable shares the first loop's
  int_typespec; (c) golden writes nested `array_expr` for
  `'{default: {32'b0, 32'b0}}` where ours writes operation 75 with a
  tagged_pattern; (d) golden folds `IdTable = build_map()` to a 64-bit BIN
  typed by a `map_t` copy where ours keeps the func_call (uhdm-cmp's first
  difference: `ref_typespec work@remap.IdTable.map_t`). No scratch build was
  made for these.
- StructParamPatternChildOverride: its first cause is the child's `INT`
  binding the type parameter's default `logic` (7:38) where ours binds the
  overriding struct. That is pass 725's ground, so it was not taken.
- default_pattern_enum_elem_rows: golden folds the enum rows of the pattern
  and writes about 15 copies of the enum and packed-array typespec chain (one
  per element), while ours keeps `ref_obj PARALLEL/DISABLED`. Golden also has
  no cont_assign at 22:10 where ours has one. The chain shows no end, so the
  row was not taken.

## Laws

- § caBitTableCallRunLastSel727 (ModuleEmit.cpp, `R11U727_BITCALLRUN_OFF`).
  The table builder of caBitTableCallWordFold579 is run statement by
  statement with slang's evaluator. The element select folds when the last
  executed write to the returned local is a select write.
  - It keeps the call under these conditions:
    - evalFunc's poison from evalFuncUnreducedOperandKeepsCall287 applies.
    - A write to the returned local reads a packed-array formal bound to a
      parameter. This clause also overrides the straight-line fold of 579,
      shown by a11/a12.
  - It abstains:
    - for a module any instance of which overrides a parameter. Golden's
      answer for every instance follows the first elaborated instance: g4
      cells n35/n3d keep, n53/nd3 fold.
    - in a generate scope (m06).
- § defParamArgFormalTs727 (UhdmExporter.cpp, `R11U727_DEFPARGTS_OFF`).
  - A two-dimensional body parameter whose initializer calls a function of
    the module rebinds the definition-view typespec of every bare
    two-dimensional parameter actual. The new binding is the io_decl
    typespec of the formal in the definition's function.
  - It rebinds only where a continuous assignment (module or generate scope,
    under an operator too) reads the consumer by an element select: that is
    where golden's evalFunc runs on the consumer. A consumer read nowhere,
    read whole, read in an always_comb, read by a part select of the select,
    read by a parameter or read by a net initializer keeps the own typespec
    (b18 to b25).
  - The last such call in source order wins.
  - The law runs after drainShareDefParamTs, so the elaborated Rhs keeps the
    parameter's own object (b16).
- § genPatSizeCastFolds727 (ExprEmit.cpp, `R11U727_GENPATCAST_OFF`).
  - Scope: a size cast of a genvar-and-literal expression that is a member
    of an assignment pattern in a generate-scope cont_assign Rhs.
  - It becomes an unsigned `UINT` constant of the cast width at the cast's
    span, with no typespec or decompile. Widths 1, 8, 32, 33, 63, 64, 65 and
    128 were checked.
  - It abstains:
    - where the value does not fit 64 bits. c32 is a 65-bit cast of a
      negative value, where golden writes the 64-bit wrap
      18446744073709551614. That is not the LRM's 65-bit value, so it is an
      abstention against the LRM.
    - for a cast under an operator, a parameter operand or a net operand.

The clauses and their cases are in `CLAUSES`.

## Grids

- `cases/A`: 34 cells. The axes are body shapes, minimal pairs, two and
  three instances, overrides, generate-for, relay, package function and
  port.
- `cases/B`: 24 cells.
- `cases/C`: 38 cells. The axes are named and positional members, module
  and generate scope, generate-if, nested generate, instance in generate,
  three instances, widths, signedness, and operand forms.

Results:

- Default mode: 49 cells are STRICT_EQUAL. They are copied under
  tests/probe/r11u727repro with LAW files. No cell that was STRICT_EQUAL on
  the base loses equality, in either mode.
- The remaining unequal A and B cells first differ at the elaborated
  func_call argument (`ref_obj A` against our folded constant), or at the
  elaborated param_assign of an overridden instance. Both are base
  differences outside this pass.
- c22 and c24 differ at the base's array_net element of the later instances.
- lcobjects: no flag beyond the base, except one. In elabuhdm mode, c25 has
  three constants whose golden parent is unset and whose ours is the
  operation. Parents are not read by either comparator, and the cell is
  CMP_FAIL on the base for another reason (the tagged_pattern wrappers in
  elab mode).
- idnew: only that c25 key.
- Neighbouring passes' probe cases: 946 cases of 108, 232, 276, 579, 707,
  715, 717, 721 and 722, with their verifiers. All are byte-identical with
  the base.

## Predicted movers (written before the first gate, unchanged for the second)

- uhdm2rtlil: packed_func_formal_elem_width and
  struct_array_elem_pattern_assign, both modes, move to EQUAL. No other row
  moves.
- surelog: no row moves.
- probe: the 49 new r11u727repro cases are new rows, all EQUAL. No existing
  case moves.

## First gate (failed) and the fix

- The first gate ran on binary b3, where law B had no read clause. It read
  probe regressions=37 and surelog regressions=2 (FuncInModule, both
  modes).
- Every regressed row is a module whose two-dimensional consumer
  (`P2 = f2(P1)`) is never read by a continuous assignment. Golden keeps
  P1's own typespec there.
- cases/B b18 to b25 (from scratch grid g5) gave the read clause.
- On the rebuilt binary, all 37 probe cases and FuncInModule are
  STRICT_EQUAL again, and both target rows stay STRICT_EQUAL.
- The neighbouring-pass probe run before the first gate had not included
  the passes of the r2_rggen family: r10rgg6repro, r10vrgg2repro,
  r10vrgg6repro, r11u246repro and v11u573repro.

## Second gate and content scan

- The second gate ran on the final binary, with probe, surelog and
  uhdm2rtlil. It exited 0.
  - probe: regressions=0, and the 49 new cases are EQUAL.
  - surelog: regressions=0, with no row moving.
  - uhdm2rtlil: regressions=0 and conversions=4, the two target rows in
    both modes, as predicted.
- Content scan against the control e13c3ad63 moved these rows:
  - the four converted target databases;
  - the 49 new probe cases;
  - r11u123canon t07_nested_struct_dag16, the known exception;
  - surelog MultiDimParamFuncCall in both modes. It is an open row that
    stays CMP_NOTEQUAL. Laws A and B move it toward golden: key distance
    23/19 goes to 5/1 in default mode and 33/29 to 12/8 in testflags mode.
    Its first remaining difference is the typespec golden gives the
    elaborated func_call `gsl` at 28:38.
