# r11u798repro: a compilation-unit parameter initialised by a concatenation

Target: the Surelog-suite row `FileLocalParam` (CMP_NOTEQUAL in both flag
sets). Golden is Surelog v1.96. Direction in every diff: `<` / LHS golden,
`>` / RHS ours.

## Step 0: the causes of the row

The row (cases/A/a0_row, a copy of the test's `dut.sv`):

    localparam AWIDTH = 16;
    localparam [AWIDTH:0] MAP = {AWIDTH};
    module top(); parameter D = MAP;
      if (D == 17'b...10000) begin GOOD good(); end endmodule

The two views differ only in `vpiElaborated`. On the base binary the
database has NO `gen_scope_array genblk1`, `gen_scope`, `module_inst good`
under `work@top`, although slang elaborates the branch. Four causes:

1. `MAP` gets no value. UhdmExporter.cpp marks every `$unit` parameter whose
   initializer is a concatenation or replication as unfoldable
   (`unfoldableInit9`, commit b03cee934e, Scr1SvTests battery: "concat stays
   unfolded"), so the parameter has no value, no Rhs, no typespec, and it is
   put in `unitParamNoValue`. Golden v1.96 folds it when the parameter has a
   type (cases/E). The untyped one keeps the operation (e02).
2. The generate scope. `genIfUnitMisevalFalse` (ModuleEmit.cpp, commit
   60863006ba, Scr1 pass 11) reads every parameter in `unitParamNoValue` as
   Surelog's "unvaluable" and evaluates the condition FALSE (no arm). That rule
   is right for a never-valued or cross-file parameter. For a parameter that
   has no value only because of a concatenation it is wrong: golden takes the
   arm in every shape, typed or untyped (B/b07, B/b08, G/g01, G/g02, G/g08).
3. (pass 799) the module parameter `D = MAP`: golden's elaborated constant has a
   ref_typespec bound to a clone of MAP's int_typespec (C/c3_modparam,
   C/c5_modlocal, A/a1_lit).
4. (pass 799) the range bound `[AWIDTH:0]` of a `$unit` parameter naming another
   `$unit` parameter: golden folds it to `UINT:16` size 32 with a ref_typespec
   to a clone of AWIDTH's typespec. Ours writes `ref_obj` (C/c1_rangeref
   against C/c2_rangelit).

The master gave causes 3 and 4 to pass 799. Its cells stay here as residues
under cases/C ("pass 799").

## The laws

### § unitCatFold798 (R11U798_UNITCATFOLD_OFF)

Sites: src/EmitHelpers.h `unitCatDigits798` (the digits; also read by
`pkgCatDigits496` for a `$unit` parameter's module-side read) and
src/UhdmExporter.cpp (the `$unit` parameter road).

A `$unit` parameter that is declared with a type, a range or a signing and whose
initializer is a concatenation or replication folds to a binary constant. This
is the parameter's value and its param_assign Rhs, typed by the parameter's
typespec. Surelog: CompileHelper.cpp compileParameterDeclaration compiles it
with Reduce::Yes (the `pkgPackedConcatFolds496` predicate). UHDM ExprEval
vpiConcatOp concatenates `toBinary(VpiSize)` of each operand: an unsized
decimal literal is a 64-bit constant and folds only as the ONE operand; an
untyped `$unit` parameter operand is 32 bits. adjustSize (CompileHelper.cpp:4518)
then truncates only under a logic_typespec and only for a concatenation.
Digits:

| width of the concatenation against the declared width | logic / reg | implicit range, `signed`, bit, int, integer |
|---|---|---|
| narrower or equal | own digits | own digits |
| wider, concatenation | truncated to the declared width, decompile = digits | own digits, no decompile |
| wider, replication | own digits, decompile | own digits, decompile |

The size is always the declared width. A replication always carries its
digits as decompile; a concatenation carries them only when truncated.

### § unitCatGenValued798 (R11U798_CATGENVALUED_OFF)

Sites: src/UhdmExporter.cpp (records), src/ParamEmit.cpp `srlgMisevalSyntax`
and the elabMiseval record, src/ModuleEmit.cpp `genIfUnitMisevalFalse` and
`genLoopUnitMiseval`.

A `$unit` parameter that the file pass leaves without a value only because
of a concatenation the evaluator folds is valued when Surelog elaborates a
generate condition or a loop bound that reads it. The same holds for a
parameter that reads only such parameters (G/g05 `B = MAP + 1`), and for a
module parameter recorded as misevaluated only through them. Golden takes
the then-arm or unrolls the loop. A concatenation the evaluator refuses (an
unsized operand among several) keeps the old rule (G/g10, G/g11, G/g12: golden
takes the else-arm or no loop). So does an untyped parameter of another root
file (X/x01, `--single-unit`: golden takes the then-arm, ours keeps the
base's miseval; a named abstention), and so does an override actual (G/g14).

### § unitCatRhsOperation798 (R11U798_CATRHSOP_OFF)

Site: src/UhdmExporter.cpp (the `$unit` parameter road).

An UNTYPED `$unit` parameter (no type, no range, no signing) whose
initializer is a concatenation or replication of literals keeps that
initializer as its param_assign Rhs: the operation tree, compiled with
Reduce::No. Every literal constant in that tree has no parent in golden
(`constant ^-`, E/e02, B/b08, G/g08); the operations keep theirs. That Rhs
is not registered as a value for a reader to splice (G/g05 keeps the base's
reference). An operand that names a parameter abstains (G/g13: golden writes
a ref_obj operand that may be reordered).

## Grid and results (both views; base = the landing build of c1293e6eeb)

Every cell was run in the parse view and in the `-elabuhdm` / `--elabuhdm`
view. Surelog's log has no `ERR:` or `SNT:` on any cell. Our binary,
uhdm-dump and both comparators exit 0. With `R11U798_OFF=1`, the binary
writes the base's bytes on every cell in both views.

Converted to STRICT_EQUAL in both views (they move to tests/probe/r11u798repro,
28 cases):

- E: e01 e02 e03 e04 e05 e06 e07 e09 e10 e12 e13 e15 e16 e18 e19 e20 e21 e22
  e23 e24 e25 e26 e27 e28 (§ unitCatFold798; e02 is § unitCatRhsOperation798).
- B/b10_direct (`if (MAP == 16)` reading a typed concatenation parameter).
- G/g02_direct_untyped and G/g03_loop_untyped (§ unitCatGenValued798 and
  § unitCatRhsOperation798).
- G/g12_loop_multi (§ unitCatRhsOperation798; § unitCatGenValued798 abstains,
  and golden unrolls no loop).

Coverage of § unitCatFold798: golden folds a typed `$unit` concatenation in
26 cells (E without e02, e08, e11, e14, e29). The law reproduces 24 of them.
It abstains on e11 (an unsized based operand: golden writes an empty `BIN:`)
and e29 (byte). e08 and e14 are not folds in golden.

Coverage of § unitCatGenValued798: golden takes the arm or unrolls the loop
in 10 cells (b07 b08 b13 g01 g02 g03 g05 g06 g08 g09). The law gives golden's
arm in all of them. The rows outside its clauses (x01 cross-file, g14
override) keep the base's arm, which differs from golden.

Cells that move toward golden but stay not equal (residues):

- A/a0_row (the row), A/a2_concat, B/b03, b04, b05, b09, b12, b13: what is
  left is causes 3 and 4 (pass 799). The row's object-key difference in both
  views, golden `<` against ours `>`, is exactly:
  `< constant 13:16 ^param_assign` (the clone of MAP's Rhs at D's span),
  `< constant 3:13 ^range` x2, `< constant 3:20 ^range`,
  `< int_typespec 1:1 ^ref_typespec` x2, `< int_typespec 3:12 ^ref_typespec`,
  `< range 3:12 ^int_typespec`, `< ref_typespec ^constant` x3,
  `> ref_obj 'AWIDTH' 3:13 ^range`. The gen_scope_array genblk1, the gen_scope
  and the module_inst good are present in both views.
  The `ref_obj 'AWIDTH' ^range` (and `ref_obj 'AW' ^range` in b09) is an object
  neither golden nor the base has in that cell. It is the base's own cause-4
  shape (the base writes `ref_obj 'A' ^range` in C/c1_rangeref). It shows
  here because MAP now has its typespec, as golden has. Pass 799 replaces it.
- B/b07, b08, G/g01, g05, g06, g07, g08, g09: golden's arm is now taken.
  What is left is the elaborated value of the module parameter `D = MAP`:
  golden folds it to `64'b<64 digits>` size 64, and ours keeps the base's
  ref_obj (§ elabUnitMisevalNoFold, not changed here). In g05 golden also
  folds `B = MAP + 1` in the `$unit` pass (UINT:17 with a typespec), and ours
  keeps the base's operation.
- G/g10, g11, G/g04 (refused concatenation): golden takes the else-arm. The
  base and this pass write the else scope without its instance (unchanged).
- G/g14 (override actual) and X/x01 (cross-file, `--single-unit`): golden
  takes the then-arm. The law abstains there, and both stay the base's.
- E/e08, e11, e14, e29, C/c7_pkgconcat (a package `{16}`: golden 64 digits,
  ours the § pkgPackedConcatFolds496 slang-width digits): unchanged.
- C/* are pass 799's cells (causes 3 and 4): unchanged.

tools/probe/r11u532repro/cases/XG (two root files, `--single-unit`): all ten
cells keep the base's bytes except g04_concat_rhs. Its typed `bit [1:0] C =
{1'b1, 1'b0}` now folds under § unitCatFold798, and golden's then-arm `t` is
taken. The dump difference to golden goes from 76 lines to 10, and those 10
are the weakly-referenced tail's order only.

No independent verifier has run on this pass yet. The verifier of the
campaign follows.
