# r11u562repro — the specparam that Surelog v1.92 moved

Implementer pass 562 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71, on the base that carries pass 560. No independent verifier
has run on this pass yet.

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Fifteen rows were EQUAL against Surelog v1.88's goldens and left EQUAL when
the goldens moved to v1.92: twelve probe cases (eleven under
§ specArgPairsImportedFormal468, one under § specifyRefNoDefNet422),
uhdm2rtlil lrm_specparam_specify in both modes, and sv-tests
chapter-6/6.20.5--specparam.sv. The first divergence split them in two
groups:

- vp02, lrm_specparam_specify, 6.20.5: golden lists every specparam as a
  `parameter` (vpiLocalParam 1) with its `param_assign`, in both views; ours
  listed nothing. This is the law of this pass.
- the eleven 468 cases: uhdm-cmp `LHS: <null>`, `RHS: package p`, the
  vpiInstance of the typespec of a package variable in uhdmtopPackages when a
  file-scope import sits in the package's file. Pass 562 first wrote a second
  law for it, then found that pass 560 (verified, landing first) carries the
  same rule as § unitImpPkgVarTsNoInst560, wider; the duplicate was removed
  and this pass's grid U now runs as probe cases of the pass 560 law.

## The law

### § specparamIsLocalparam562 — switch `R11U562_SPECPARAM_OFF` (uhdm_main.cpp)

Source: Surelog commit `36d9a5bcbe`. `CompileModule::collectModuleObjects_`
(third_party/Surelog/src/DesignCompile/CompileModule.cpp:1119-1137; the
interface arm :1809-1824) hands a `Specparam_declaration`'s
`List_of_specparam_assignments` to `compileParameterDeclaration` with
localParam = true in the DEFINITION pass (tree order, so a specparam inside a
specify block takes its place among the module's parameters);
`isLocalParamDecl` (DesignElaboration.cpp:90-91) keeps it local in the
elaborated instance; a single-expression mintypmax value is that expression
(CompileExpression.cpp:2155-2163).

Rule, measured: golden for a specparam is the golden of the same text with
`localparam` written at the column of the assignment list (grid S, the
aligned comparison of golden against golden: identical but for one field),
except that the implicit typespec spans the assignment LIST (`d = 1, e = 2`)
rather than the declaration (`localparam d = 1, e = 2`), because the node
compiled is the list. The declaration's packed dimension is a sibling of the
list and is never read: `specparam [3:0] w = 8'h1` is typed like the unranged
`localparam w = 8'h1` (an int_typespec whose [7:0] comes from the literal;
s06, s21 against s20).

Implementation: the parse tree is rewritten before slang elaborates it (the
§ ansiContPortPrevUnpacked527 precedent in uhdm_main.cpp): each specparam
declaration of a module body becomes a `localparam` declaration statement
whose keyword token is located at the first declarator (so the declaration
span is the list span), with no packed dimension; one inside a specify block
leaves the block and is placed in the module body just before it. The
emitters then write it through the localparam path unchanged.

Abstains: a declarator with parentheses (`PATHPULSE$ = (r, e)`, which Surelog
v1.92 rejects with a syntax error: s16; and the one-value `= (2)` form, s27);
the whole rewrite when the design as written has an error (slang rejects a
specparam in a parameter value, 6.20.5--specparam_inv; a localparam would be
accepted) or the rewritten design has one. Interfaces: slang rejects a
specparam there (s11), so nothing to do.

Old laws: on v1.88 a specparam was not compiled; the emitters'
`SymbolKind::Specparam` branches transcribe that and still serve the
abstained declarations. § specifyRefNoDefNet422 is untouched (its case vp02
moved only because the specparam was not listed).

### Grid U: pass 560's law on this pass's shapes

tests/probe/r11u562repro/cases/U (LAW `unitImpPkgVarTsNoInst560`): the cells
measured for the removed law, all EQUAL on the pass binary (which holds
pass 560): `import p::*` (u01-u06, u10-u12, a program too), the controls
u07_module_import and u08_no_import. drivers/pkgvar.cpp (built like
tools/uhdm-strictcmp against UHDM) lists each package and module variable's
typespec, parent and instance. On every U cell, residues included, pass
560's binary gives the elaborated package variables' typespec the golden
vpiInstance (named import u13: `v` keeps package p, `w` none); no cell where
the two implementations differed.

## Grid and cases

Equal cells are cases under tests/probe/r11u562repro/cases (S: 20 under this
law; U: 11 under § unitImpPkgVarTsNoInst560; each with a LAW file); residues stay under tools/probe/r11u562repro/cases.
Run with `grid.sh <out> <case-dir>...` (`SLANG_UHDM` names the binary).

| case | what it pins | pristine | pass 562 |
|---|---|---|---|
| S/s01_module_int | module-body specparam, unused | NOT_EQUAL | EQUAL |
| S/s02_specify_path | specify specparam in a path delay | NOT_EQUAL | EQUAL |
| S/s03_two_reals | two reals, rise/fall delay | NOT_EQUAL | EQUAL |
| S/s04_assign_delay | read as `assign #d` | NOT_EQUAL | EQUAL |
| S/s05_mintypmax | `1:2:3` value | NOT_EQUAL | EQUAL |
| S/s06_packed_dim | `[7:0]` never read | NOT_EQUAL | EQUAL |
| S/s07_two_instances | child twice | NOT_EQUAL | EQUAL |
| S/s08_pathpulse | `PATHPULSE$ = 3` | NOT_EQUAL | EQUAL |
| S/s10_order_params | parameter, specparam, localparam | NOT_EQUAL | EQUAL |
| S/s12_real | real value | NOT_EQUAL | EQUAL |
| S/s13_timing_check | `$setup` limit | NOT_EQUAL | EQUAL |
| S/s14_specparam_first | before a parameter | NOT_EQUAL | EQUAL |
| S/s15_specify_order | specify specparam between parameters: tree order | NOT_EQUAL | EQUAL |
| S/s18_sized | `8'd3` | NOT_EQUAL | EQUAL |
| S/s20_localparam_control | control `localparam w = 8'h1` | EQUAL | EQUAL |
| S/s21_dim_ignored | `[3:0]` with an 8-bit literal | NOT_EQUAL | EQUAL |
| S/s23_two_specify | two specify blocks | NOT_EQUAL | EQUAL |
| S/s24_string | string value | NOT_EQUAL | EQUAL |
| S/s28_param_child | parameterized child, override and default | NOT_EQUAL | EQUAL |
| S/s29_three_delays | three reads in one path delay | NOT_EQUAL | EQUAL |
| U/u01..u06, u10..u12 | file-scope import shapes (pass 560's law) | EQUAL (base holds 560) | EQUAL |
| U/u07_module_import, U/u08_no_import | controls | EQUAL | EQUAL |

Target rows of this law on the pass binary: v11u422repro VP/vp02,
lrm_specparam_specify (both modes) and 6.20.5--specparam.sv EQUAL. The eleven
468 targets are pass 560's movers (all on its binary, which the base is).

## Residues (tools/probe/r11u562repro/cases)

| case | pristine -> pass | first differing object (golden vs ours) |
|---|---|---|
| S/s09_list_expr (`specparam a = 1, b = a + 1`) | NOT_EQUAL -> STRICT_NOTEQUAL | strict #24 endcol: the elaborated folded Rhs constant of `b`, golden span 2:24-2:25 (the operand `a`), ours 2:24-2:29 (the whole `a + 1`, the localparam golden) |
| S/s25_param_expr (`specparam s = P + 1`) | NOT_EQUAL -> STRICT_NOTEQUAL | same field as s09 |
| S/s26_specparam_ref (specify `specparam t = d`, `d` a module specparam) | NOT_EQUAL -> NOT_EQUAL | elaborated param_assign Rhs constant `1`: golden vpiSize 64, ours 32 (the localparam golden is 32: an elaborated specparam value folded from another specparam keeps the definition's size) |
| S/s27_pathpulse_paren (`PATHPULSE$a$y = (2)`) | NOT_EQUAL -> NOT_EQUAL | the law abstains on a parenthesized declarator; golden lists the parameter (module_inst Parameters) |
| S/s11_interface_rejected | SLANG_REJECT | slang: member not allowed in interface declaration (out of scope) |
| S/s16_pulse_two_values | SURELOG_FAIL | Surelog v1.92 syntax error on `PATHPULSE$ = (3, 4)` (out of scope) |
| U/u09_named_import, U/u13_named_one (`import p::v;` at file scope) | NOT_EQUAL on both binaries | the elaborated module_inst work@top: golden lists the named-imported variable as module nets/variables (twice, like the wildcard import § unitVarImportedSignal556 models); ours none. Not a typespec-instance rule (that half of u13 is right under pass 560). |
| U/u14_typedef_array | NOT_EQUAL -> NOT_EQUAL (both binaries) | the package's unpacked array variable's element `bit_var` (golden lists it, ours null), then typedef-typed package variables as `logic_net` |
| tests/probe/r11v23repro/adv/x08_concat_specparam | NOT_EQUAL -> NOT_EQUAL | the specparam is listed now; next head a generate-scope cont_assign Rhs constant (the `{SP, SP}` fold) |

## Predicted movers

- probe: v11u422repro VP/vp02 (CONVERSION); x08_concat_specparam may change
  (NOT_EQUAL either way); the 31 cases of this pass (only-fresh: S 20 under
  this law, U 11 under pass 560's, all EQUAL).
- uhdm2rtlil: lrm_specparam_specify default and testflags CONVERSION.
- sv-tests: chapter-6/6.20.5--specparam.sv and hdlconvertor_std2017 p125,
  p844, p884 (specparams in a module body and in specify blocks, mintypmax
  values) CONVERSION.
- surelog: none (every row whose sources hold a specparam is rejected by
  slang or Surelog: Google, Unisim, Yosys*, Icarus, Verilator, TestMacros).

## Measurements

Switch-off identity: with `R11U562_OFF=1` (equivalently
`R11U562_SPECPARAM_OFF=1`) the pass binary writes the pristine binary's
bytes on 43 of 43 cases of this pass and its rows; the 44th, the interface
case, is rejected by slang on both binaries.

Final full gate (`tests/sweep.sh`, one run, all five stages, frozen pass
binary; the base carries pass 560, not yet promoted), exit 0:

    probe       regressions=0 conversions=71 changes=5 only-fresh=92
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=51 IDENTICAL=1389 SLANG_REJECT=68 STATUS_DIFF=9)
    svtests     regressions=0 conversions=13 changes=0

- This law: probe v11u422repro VP/vp02; only-fresh the 31 cases of this
  pass, all EQUAL; uhdm2rtlil lrm_specparam_specify default and testflags;
  sv-tests chapter-6/6.20.5--specparam.sv and hdlconvertor_std2017 p125,
  p844, p884. Exactly the predicted movers.
- Pass 560 (on the base): the other 70 probe conversions, the 5 changes to
  STRICT_NOTEQUAL and 61 only-fresh cases; DelayAssign both modes; sv-tests
  easyUVM/top.sv, class_member_test_2/3/4/6/7/8/9, hdlconvertor p600.
