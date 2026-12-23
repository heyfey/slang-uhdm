# r11u558repro — the non-ANSI port with an explicit name and an internal expression, as Surelog v1.92 writes it

Matrix: slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Base b7f6e66cc.
Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict

Three switched laws transcribe Surelog commit 0edb984065 ("Compile non-ANSI
ports with an explicit name and an internal expression (#4268)"). They bring
back to EQUAL the four Surelog tests (ExplicitPort, ExplictiPorts, PortExpr,
ExplicitPortExpressions, both modes), lrm_header_port_expr (uhdm2rtlil, both
modes) and the 17 probe cases the v1.92 goldens moved. Gate results: the Gate section.
No independent verifier has run yet (the campaign master assigns one).

## The question, answered

Pass 146 transcribed v1.88. Of its laws, v1.92 leaves two alone:
§ portExprOperandAtExpr146 (each operand sits at its token in the expression)
and § portExprElabDefNets146 (elaborated operands bind the definition's
nets). Both still hold on the v1.92 goldens and the grid. v1.92 changed three
other things, all in `setDirectionAndType` / `compilePortDeclaration`
(CompileHelper.cpp) and in the LowConn writers (UhdmWriter.cpp,
NetlistElaboration.cpp):

1. **A referenced name is no longer a port.** v1.88 pushed every declared name
   that no port carried by its exact name into the module's ports. So
   `.a({b, c})` gave three ports, and `.a(b)` gave two. v1.92 marks a name that
   an explicitly named port's expression references (`referenced`,
   CompileHelper.cpp:1764-1799) and leaves it out of the ports (:1869-1871).
   It stays an internal signal, so its definition net keeps its own typespec.
2. **Typespec only for the first BARE match.** The full-match walk
   (:1802-1851) replaces the port's name by the expression's name only when the
   expression is a bare reference (`bare`, :1819-1828), and `break`s at the
   first match. A select or concatenation port, and a second bare port on the
   same name, take only direction and net kind (:1786-1795). v1.88 left a port
   that no walk reached "of unspecified type" (CP0340), and elaboration wrote it
   as a `logic_var`. v1.92 makes it a typed-less net.
3. **A select is kept.** `.y(out[3:0])` is stored as a port_expression
   (:1956-1963). Both LowConn writers now call `compilePortExpression`
   (CompileExpression.cpp:7842-7887). Each port_reference goes through
   `compileSelectExpression` (Reduce::No). The result is parented to the port
   for a single reference, or to a vpiConcatOp for several.

No source used here is rejected by Surelog v1.92. Commit 7b9c48b573 (an error
on a port declared inconsistently) did not move any cell of the grid.

## Laws (src/ModuleEmit.cpp; `R11U558_OFF=1` drops all three)

| law | switch | sites | rule | abstains |
|---|---|---|---|---|
| § portExprRefNotPort558 | `R11U558_REFNOTPORT_OFF` | `explicitPortKept558`: the three own-port loops (def, top, child elab) and `emitModuleDef`'s `explicitPortSyms` for defNetOmitsTypespec224 | the referenced name earns no port. Its def net carries its typespec. Supersedes the own-port pass of explicitPortOwnPorts and the explicit-port clause of defNetOmitsTypespec224 | the unnamed concat `module f({a, b})` (Surelog's interface-port reading, § unnamedConcatIfaceAnchor146). The interface definition writer is untouched (not measured) |
| § portExprTsBareFirst558 | `R11U558_TSBARE_OFF` | `explicitPortTyped558` / `typedPort558`: emitPortExprPort's typedef, the def / top / child port typedefs, and the elaborated minted net in emitInstance | the declaration's typespec goes to the first port, in port order, that is named like it or references it barely. Every other explicit port, and its minted net, is untyped, and that net is a NET, not a var. Supersedes the head-operand typedef of emitPortExprPort and the first-symbol rule of explicitPortTs / explicitPortTsSeen | a concatenation with an operand named like the port, and a one-operand concatenation `.a({b})` (bare to Surelog, grid g21) |
| § portExprSelectLowConn558 | `R11U558_SELLOWCONN_OFF` | `portRefSelect558`: def / top / child LowConn of an explicit port, and each concat operand in emitPortExprPort | the LowConn is a part_select, bit_select or indexed_part_select, as compileSelectExpression writes it (see the § comment for the fields). It has no written full name and no actual | any bound that is not a plain decimal literal (grid g22) |

With every switch set, the output is the pristine binary's, byte for byte
(117 sources, final binary: the grid, the five target tests and every
gated pass 146/153/123/137 case). Each switch alone breaks the cases listed in `evidence/grid.tsv`.

## Grid (`drivers/grid.sh <binary> <outdir>`; cases moved to tests/probe/r11u558repro/cases/pe)

`evidence/grid.tsv` gives one row per case: the pristine verdict, the law
binary's verdict, and the laws whose switch breaks it. 23 cases: 19 go from
NOT_EQUAL to STRICT_EQUAL and 4 are residues. The cases vary three axes: bare,
part, bit or indexed select, and concat with a select operand; one or two ports
on one name, in either order; top versus instantiated.
`tools/probe/r11u146repro/grid/pe/p3_select` (a concat operand with a select,
a 146 residue) also converts.

## Movers

Predicted (`drivers/predict.py` over every corpus tree, fence-filtered, before
the gate): the four Surelog tests, lrm_header_port_expr, Xgate (DEFERRED, not
run), and the 17 probe cases whose sources hold an explicitly named header
port (the 14 of the brief's list, r11u123canon e02 x2 and v11u137 c07).
No sv-tests source holds the shape. Observed: exactly the predicted rows that the gate runs (the Gate section);
no unpredicted mover.

## Residues (first differing object, LHS golden)

* **g12_samename_psel_top, g17_concat_out_inst** (also
  r11u153verify r03_output_dir): an explicit port named like its declaration
  (`.A(A[2:1])` / `.i(i)`). Surelog finds the port by name (`found`,
  CompileHelper.cpp:1803-1806) and mints no second Signal, so there is one net,
  the port list's. We list two `logic_net (work@top.A)`: the minted port net and
  the body declaration. The head is `module_inst` (vpiNet size). This was
  already so in pristine and is a separate rule in collectNetOrder.
* **g21_concat_one_top**: `.a({b})` is a bare reference to Surelog (a
  `ref_obj b` LowConn on the module). slang gives a one-operand MultiPort, so we
  write a concat. The head moved from `logic_net(b) > ref_typespec` to
  `port(a) > ref_obj(b)`.
* **g22_psel_param_top**: a parameter bound `out[W-1:0]`. The law abstains, so
  we keep the reference. The head moved to `port(y) > part_select(out)`.
* v11u146 y2_positional (positional `{x[1], x[0]}` HighConn: its bit_select
  operands) and y4_gen (generate-scope instantiation binding) moved to later
  heads that are not this rule's. r02_nested_concat and r07_elab (tools copy):
  Surelog fails to compile them on both binaries.

## Gate (one full `tests/sweep.sh`, binary md5 85536b8da11d9c552d198e38e904847f)

Every stage reads `regressions=0`.

* probe: `regressions=0 conversions=17 changes=0 only-fresh=19`. The 17
  conversions are r11u123canon e02 (x2), r11u146repro esc/e1 and pe/p1, p2,
  p4, p5, r11u153verify pe/r01, r04, r05, r06, r07, v11u137repro c07, and
  v11u146repro pe/y1, y3, y5, y6. The 19 only-fresh rows are this pass's cases,
  all EQUAL.
* surelog: `regressions=0 conversions=8`: ExplicitPort, ExplicitPortExpressions,
  ExplictiPorts and PortExpr, default and testflags.
* uhdm2rtlil: `regressions=0 conversions=2`: lrm_header_port_expr, default and
  testflags.
* downstream: `not identical and not excused=0`, `regressions=0`.
* svtests: `regressions=0 conversions=0 changes=0`.

The sweep exited 1 for one reason only: `law index STALE`. tests/LAWS.md was
regenerated before this README was written, and the README names the laws.
The master regenerates the index at landing. No stage set the exit code.
