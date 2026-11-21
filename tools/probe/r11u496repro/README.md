# r11u496 — § pkgPackedConcatFolds496: a PACKED package parameter's concatenation folds (§ pkgCatCopyIsFoldedBin496, § pkgCatReadIsFoldedBin496, § pkgCatDefaultReadIsFoldedBin496)

Base 0d377880d (the matrix bump to Surelog v1.88 / UHDM v1.88). Target: the residue family
pass 495 named "a package parameter's concatenation folds to a BIN constant" (91 rows, all
the ibex rows of uhdm2rtlil), Surelog 0c946cf656 "compileParameterDeclaration: fold a
concatenation assigned to a PACKED package parameter (#4202)". No independent verifier has
run on this pass yet.

## Verdict

Four switched laws, one predicate plus three writing sites. Measured on the final binary
(base + this patch) against `R11U496_OFF=1` on the same binary:

- probe, the 377 cases that declare a package parameter with a `{` RHS: 63 back to their v1.87
  status (56 EQUAL, 7 STRICT_NOTEQUAL), 0 away, 131 equal on both; 146 stay not equal, none
  of them on this fold any more except the residues listed below (first divergences: 68
  ref_typespec missing, 54 struct_var vpiAutomatic, 24 other).
- probe, the census list `cluster_constant__vpiDecompile` (245 probe rows): 6 back, 0 away;
  the rest of that census is another family (module-scope and override values).
- uhdm2rtlil (165 tests x 2 modes: the bump regressions plus every test reading a package
  concat): base + 496 moves only `pkg_concat_param_default` (new v0.71 test, CMP_NOTEQUAL ->
  CMP_EQUAL both modes); the ibex rows need pass 495 first (their first divergence on the base
  is § sizeFormFoldedDim495's `PmpCfgRst` size). On base + 495 + 496 (495 applied from
  /tmp/r11u495.verified.patch, measured against 496 OFF on the same binary): 12 rows back to
  CMP_EQUAL (ibex_branch_predict, ibex_decoder, ibex_icache, ibex_multdiv_fast,
  ibex_multdiv_slow, ibex_wb_stage, both modes) plus pkg_concat_param_default x 2, 0 away.
- surelog (116 tests x 2 modes): `PkgConcatParamFold` (the commit's own test, new in v1.88)
  CMP_NOTEQUAL -> CMP_EQUAL both modes, on the base and on base + 495; 0 away
  (Earlgrey_0_1/testflags read TIMEOUT once under load and CMP_NOTEQUAL, its base status, alone).
- boundary: 300 random probe cases outside the predicted set, 0 moved, 300 of 300 databases
  byte-identical ON vs OFF; the 30 probe cases with a `$unit` concat parameter byte-identical.

## The rule (Surelog source)

`CompileHelper::compileParameterDeclaration`,
third_party/Surelog/src/DesignCompile/CompileHelper.cpp (pinned 51a077097):

- `:3938` `isMultiDimension = isMultidimensional(ts, component)` (two or more ranges on the
  parameter's own typespec, or an unpacked dimension, `:3895-3937`).
- `:3980-3983` only a PACKAGE or `$unit` (FileContent) parameter compiled with no instance.
- `:3985` the RHS subtree holds a `Constant_concatenation` (a replication holds one too).
- `:4002-4010` `foldable` is false when any `slIntConst` of the RHS spells `x`, `z` or `?`.
- `:4011-4020` `foldable` is false when the RHS holds an `Assignment_pattern`,
  `Array_member_label` or `DEFAULT`.
- `:4021-4036` `packedTarget` holds only for a `logic`, `bit`, `int`, `integer`, `byte`,
  `shortint` or `longint` typespec.
- `:4037-4042` v1.87 set `isMultiDimension = true` (Reduce::No) for every concatenation; v1.88
  does so only when `!packedTarget`.
- `:4045-4047` the RHS is compiled with the pass's own `reduce`: `FunctorCompilePackage`
  (CompilePackage.cpp:63, 68) compiles the package with `Reduce::Yes` (the ELABORATED
  package, read by every importer) and then `Reduce::No` (the DEFINITION package listing,
  CompileHelper.cpp:4165-4171, which keeps the operation).

So in v1.88 such a parameter is an ordinary folded constant: the elaborated package listing,
both module listings of every import copy, and every module-side read substitute the value.
The value form follows the reducer: a concatenation folds to `BIN:<bits>` with no
vpiDecompile; a replication to `BIN:<bits>` with the bare bits as vpiDecompile; the
elaborated MODULE listing's import copy (adjustSize at the module) writes `<w>'b<bits>`.

## Laws

| law | switch | site | what it writes |
|---|---|---|---|
| § pkgPackedConcatFolds496 | R11U496_PKGCATFOLD_OFF | src/EmitHelpers.h `pkgPackedConcatFolds496` (the predicate, `:3938-4047` above, read off slang's syntax and type); gates § pkgElabConcatTreeNoFold54 (both halves, src/ParamEmit.cpp), the imported-concat keep clause beside it, § paramDefRhsIsOp, § impCopyCatReadIsRef116 (src/ExprEmit.cpp), § unknownOperandDeclinesFold102 (x/z through an operand parameter), § imppCopyOpReadIsRef114 / § pkgQualOpReadIsRef114 case items (src/StmtEmit.cpp) | every keep-the-operation rule of v1.87 abstains for such a parameter |
| § pkgCatCopyIsFoldedBin496 | R11U496_CATCOPY_OFF | src/ParamEmit.cpp `emitParameters`, first Rhs dispatch | the elaborated package Rhs, a module's import copy (definition and elaborated listing) and an import copy inside another package: BIN at the parameter's width over the whole init, the scope's ref_typespec; vpiDecompile none (concat) / bits (replication), `<w>'b<bits>` in the elaborated MODULE listing |
| § pkgCatReadIsFoldedBin496 | R11U496_CATREAD_OFF | src/EmitHelpers.h `pkgCatReadBin496`, called from the package-parameter read road of src/ExprEmit.cpp | a module-side read: BIN; vpiDecompile `<w>'b<bits>` for a package-QUALIFIED read in an expression, none (concat) / bits (replication) through a wildcard import or as a module parameter default (param_assign home) |
| § pkgCatDefaultReadIsFoldedBin496 | R11U496_CATDEFAULT_OFF | src/ParamEmit.cpp `emitParameters`, beside § pkgCatCopyIsFoldedBin496 | a module parameter whose default is a bare read of such a parameter, elaborated listing: BIN `<w>'b<bits>` over the whole default, ref_typespec named by the module and bound to the PACKAGE parameter's typespec (concat, equal widths) |

`R11U496_OFF` drops the pass. With every switch set the database is byte-identical to the
base binary on the grid (the 32 cells measured on the pristine base before any change: 32 of 32 dumps identical).

## Grid (tools/probe/r11u496repro/cases/g1, golden = Surelog v1.88)

Every cell is one package (or `$unit`) parameter read by one module; base and pass 496 are
the probe verdict of the case (EQUAL = uhdm-cmp and strict equal).

| cell | golden v1.88 package listing | base | pass 496 | where |
|---|---|---|---|---|
| a01_logic | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a01_logic |
| a02_localparam | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a02_localparam |
| a03_bit | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a03_bit |
| a04_int | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a04_int |
| a05_integer | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a05_integer |
| a06_byte | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a06_byte |
| a07_shortint | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a07_shortint |
| a08_longint | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a08_longint |
| a09_untyped | keeps (no typespec) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a09_untyped |
| a10_typedef | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a10_typedef |
| a11_struct | keeps (struct_typespec) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a11_struct |
| a12_enum | keeps (enum target, cast) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a12_enum |
| a13_xlit | keeps (x literal) | EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a13_xlit |
| a14_qlit | keeps (? literal) | EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a14_qlit |
| a15_repl | folds, decompile = bits | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a15_repl |
| a16_concat_plus | folds (UINT, the `+` road) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a16_concat_plus |
| a17_branch | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a17_branch |
| a18_unit | folds ($unit) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a18_unit |
| a19_unpacked | keeps (unpacked) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a19_unpacked |
| a20_multipacked | keeps (2 packed ranges) | EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a20_multipacked |
| a21_signed | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a21_signed |
| a22_literals | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a22_literals |
| a23_crosspkg | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a23_crosspkg |
| a24_unused | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a24_unused |
| a25_width | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a25_width |
| a26_modparam | module scope (out of the law) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a26_modparam |
| a27_enumop | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a27_enumop |
| a28_wide | folds (72 bits) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a28_wide |
| a29_modparam_init | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a29_modparam_init |
| a30_funcarg | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a30_funcarg |
| a31_nested | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a31_nested |
| a32_unsized | folds (and Y = X copies BIN) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a32_unsized |
| a33_implicit | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a33_implicit |
| a34_implsigned | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a34_implsigned |
| a35_reg | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a35_reg |
| a36_enumtypedef | keeps (enum typedef) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a36_enumtypedef |
| a37_pkdarr_typedef | keeps (packed-array typedef) | EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a37_pkdarr_typedef |
| a38_bit1 | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a38_bit1 |
| a39_funcarg_in_init | folds (f({..})) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a39_funcarg_in_init |
| a42_intunsigned | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a42_intunsigned |
| a45_xviaparam | folds (BIN:x1x1) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a45_xviaparam |
| a46_typedef_otherpkg | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a46_typedef_otherpkg |
| a47_twoimporters | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a47_twoimporters |
| a48_hexlit_pkgcast | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a48_hexlit_pkgcast |
| a49_impl2dim | folds (implicit: no typespec ranges) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a49_impl2dim |
| a50_signedonly | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a50_signedonly |
| a51_time | keeps (time) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a51_time |
| a53_logic1dim_desc | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a53_logic1dim_desc |
| a54_repl_qual | folds | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a54_repl_qual |
| a55_repl_case | folds | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a55_repl_case |
| a56_repl_wide | folds (40 bits, size 40) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a56_repl_wide |
| a57_moddefault | folds (module param default) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a57_moddefault |
| a58_pkg2pkg | folds (copy in another package) | NOT_EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/a58_pkg2pkg |
| a59_castcat | folds (UINT, size cast over concat) | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/a59_castcat |
| c01_binop_control | control: `C0 + 4'h5` folds UINT | EQUAL | EQUAL | tests/probe/r11u496repro/cases/g1/c01_binop_control |
| c02_implicit_binop | control: implicit type, binop | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/c02_implicit_binop |
| c03_x_binop | control: x through binop | NOT_EQUAL | NOT_EQUAL | tools/probe/r11u496repro/cases/g1/c03_x_binop |


## Movers

Predicted: every probe case whose source declares a package parameter with a `{` RHS (377
cases, scanned), the uhdm2rtlil and Surelog rows whose sources do (47 + 34 tests) and the
bump regressions of those corpora (131 + 87 tests).

Measured movers are the rows above, every one predicted by the scan or the regression list.
Probe cases back (63): r10earl54repro/pkC_54; r11u111repro/grid/f5/{e02_noq_enum, e04_noq_ownparam,
e16_concat_two_params}; r11u114repro/grid/f2/{b03, b04, b12}, f3/{c02, c03, c05};
r11u51repro/grid/vb2_concat_bound; r11v11u118repro/grid/v1/{v03_task, v04_portdef, v05_ovr,
v07_idxvar, v09_vsvar, v10_3d, v12_ifsel, v15_class, v16_bitselbnd, v18_cmp,
v20_program_like_seq, v26_vs_ff, v28_vs_idx (S), v30_vs_genfor (S)}, v2/{w02_idx_pkgfunc,
w03_initial, w04_unpacked (S), w07_ovr_idx, w09_latch, w10_casex, w12_nb_blk},
v3/{x01_vs_pkgbound (S), x02_vs_pkgbound_ff (S), x03_vs_pkgbound_func (S), x04_vs_paren,
x05_ps_pkgbound_lpinit (S), x07_ps_pkgbound_class, x09_ps_pkgbound_task};
v11u111repro/brk/f5/{x51_clog2_concat, x53_nested_param_concat, x58_unused_concat_param,
x60_hdr_import_sub, y54_sized_cast_enum, y56_otherpkg_enum_only, z51_three_mods_import};
v11u114repro/grid/set1/{e05, h01, q05, q09, q11, q14, q16}, set2/{n02, n05, n07};
v11u116repro/arms/{h1_ff_lhsidx, h1_two, r1_expl, r1_imp2, r3_expl, r3_qual};
v11u252repro/cases/VF/vf13_concat_param_operand. (S) = STRICT_NOTEQUAL, its v1.87 status;
every other one EQUAL.

## Residues (first differing object, LHS golden)

Each still differs on both binaries unless noted; LHS = golden.

- size cast over a concatenation (`3'({3'({3'h1})})`): golden's elaborated package Rhs is
  `constant UINT:1` size 3 (the cast reduces), ours keeps the vpiCastOp tree (the v1.87 cast
  laws § castElabFoldTargetKinds r11u12 / § impSizeCastFoldLocated252 still keep it). Cell
  a59_castcat; probe r11u252repro/cases/F/f15_concat_operand_ctl, f16_repl_operand_ctl,
  v11u114repro/grid/set2/m02; uhdm2rtlil DivisionOfSize; Surelog ParamTypespec.
- a unary operator over a concatenation (`-{4'h1, 4'h2}`, v11u114repro/grid/set2/n06): golden
  folds, the read constant differs.
- a read inside a generate scope or a package function (v11u114repro/grid/set1/e03, e10,
  r11u114repro/grid/f2/b13, cell a30_funcarg): golden substitutes the constant
  (`constant BIN` at the read), ours keeps `ref_obj (pk3::g::P)` / the generate-scope copy.
- a parameter chain `Y = X` (cell a32_unsized): golden copies X's BIN form into Y's value and
  every read of Y; ours writes UINT.
- a concatenation in a conditional branch (cell a17_branch): golden BIN, ours UINT (the
  conditional road).
- a read as a range bound (`output logic [p1::X:0] o`, cell a25_width): golden `constant BIN`
  size 4 spanning `p1::X` with a ref_typespec to the package typespec, ours `UINT:5` size 64 at
  the qualifier.
- case items: golden parents the bare-import read constant at the import copy's param_assign
  and gives it a ref_typespec (cell a55_repl_case); ours leaves both unset (pre-existing for
  every case-item constant of § imppCopyOpReadIsRef114).
- `$unit` parameter (cell a18_unit): golden folds (value and Rhs); the `$unit` road
  (UhdmExporter.cpp `unfoldableInit9`) is untouched, so ours keeps no value and no Rhs.
- implicit-type parameters (cells a33, a34, a49, a50): the folds are right; what differs is
  the read constant's int_typespec (golden the range span `[3:0]`, ours the whole declaration),
  and the binop control c02_implicit_binop differs the same way on the base: pre-existing.
- abstain side, not this law: a09_untyped (vpiReordered on the package concat), a26_modparam
  (vpiReordered on a module concat), a11/a12/a19/a36/a39/a51 and c03 (other v1.88 fields);
  each is byte-identical between the two binaries.
- uhdm2rtlil ibex rows still not equal on base + 495 + 496: ibex_alu (a conditional over an
  enum parameter compare, `constant 1'b0` vs `INT:0`), ibex_cs_registers (`PMPRstAddr`
  size 32 vs 64), ibex_ex_block (ref_typespec missing), ibex_compressed_decoder,
  ibex_dummy_instr, ibex_if_stage, ibex_pmp, ibex_top, ibex_top_tracing, ibex_tracer
  (function-local variables: vpiAutomatic, pass 494's family).
