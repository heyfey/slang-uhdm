# r11u538 — package-pattern values of unpacked-array and struct parameters (ibex PMP reset parameters); signed defparam values

Implementer pass; no independent verifier has run yet. Base 1254ec2e8 (v1.88
matrix, passes 494-537 landed; the work started at 3487ab117 and was rebased
onto 03e609fab, 9e7fd8fa6, fd1081876 and 1254ec2e8). Direction in every note:
golden = Surelog v1.88 (`-`, left), ours = slang-uhdm (`+`, right).

Targets: the downstream ibex remainder (ibex_core, ibex_lockstep, ibex_top,
ibex_top_tracing EQUIVALENT: the child paramod name lost `PMPRstAddr` /
`PMPRstCfg`), and pass 535's verifier case a10_defparam (`UINT:-5`, the plugin
failed on our database).

## Laws

All switched; `R11U538_OFF` drops the pass.

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § pkgArrParamRefValue538 | R11U538_PKGARRREF_OFF | src/ParamEmit.cpp (emitParameters, before the generic `passigns->push_back`; records), src/UhdmExporter.cpp (design-final drain after § mdimRefConcatKeepsRef534 and § connClog2ArgParamClone536; replaces), src/law/LawState.h (`uarPkgRef538()`, `elabUarPa538()`) | CompileExpression.cpp:1054-1114 (getValue's `pkg::name` arm: the package's complex value, the declaring parameter's typespec attached, `flattenPatternAssignments` installs flattened, unparented operands at :1108-1112) | An unpacked-array module parameter whose default is `p::NAME` (a package unpacked-array parameter set by a pattern) has a copy of the package's pattern tree as its Rhs, not a `ref_obj`. In the definition listing: an op75 spanning the `p::` prefix (the reference's start to its name's start), no typespec, the operands copies of the package tree (package spans, parented at the copy), every inner ref_typespec named after the module. In the elaborated listing: the same, plus a ref_typespec named after the instance onto the parameter's own typespec, and a struct element's first operation carries the element width. An override actual written `p::NAME` keeps the package tree's spans and is typed by the package parameter's typespec. The definition listing of a body that is only instantiated overridden reads the declaration default. The package's elaborated listing loses the parents of its pattern leaves. Abstains on a bare imported name (u08), a package value that is not an op75 (u07: our package listing is an `array_expr`), and any tree with other kinds than operation, constant, tagged_pattern, ref_obj. |
| § unpArrOvParentClone538 | R11U538_OVPARENTCLONE_OFF | src/ParamEmit.cpp (`ovParent538`, called at the generic recording site), drain as above | NetlistElaboration.cpp:593-612 (the overridden instance's complex value, bound by DesignElaboration from the parent's value) | The elaborated override of an unpacked-array parameter by the bare name of a parent parameter (`.P(Q)`, ibex `.PMPRstAddr(PMPRstAddr)`) is a copy of the parent's elaborated Rhs at the actual's span, every ref_typespec renamed to the child instance, the top typespec's actual kept (the parent's). Ours emitted the child's own declaration default. The parent is found by dropping trailing components of the child's path. |
| § structOvParentFlat538 | R11U538_STRUCTOVFLAT_OFF | src/ParamEmit.cpp (`ovParent538`, also called from the integer-fold override arm), drain as above | CompileExpression.cpp:1108-1112 (flattenPatternAssignments over the package value) | A packed-struct parameter overridden the same way (ibex `.PMPRstMsecCfg(PMPRstMsecCfg)`), whose parent parameter (through a chain of such relays) is defaulted to `p::NAME`, is an op75 at the actual's span, typed by a ref_typespec named after the child onto the child parameter's typespec, whose operands are copies of the member values (tagged patterns dropped). Ours folded the value into a UINT constant. A parent with a literal pattern default keeps the fold (u15, golden). |
| § defparamNegValueKind538 | R11U538_DPNEGVAL_OFF | src/ParamEmit.cpp (the defparam arm of emitParameters; `dpSetter538` reads the setter from the instance's HierarchyOverrideNode) | DesignElaboration.cpp:2522 (evalExpr of the defparam value), NetlistElaboration.cpp:523-560 (`uhdmValue()` / `vpiValType()`), ExprBuilder.cpp:160-165 with Value.cpp:1234-1258 (unary minus gives an Integer Value), ExprBuilder.cpp:528-533 (an unsized decimal is set as uint64) | A NEGATIVE defparam value is written as Surelog's evaluator types it: a unary minus `-5` is `INT:-5` const type 7; any other expression over unsized literals (`2 - 6`) is Unsigned and wraps at 64 bits (`UINT:18446744073709551612` const type 9, then masked to 32 bits by § signedImplicitRhsIntTs535: golden `UINT:4294967292`). Ours wrote `UINT:-5`, which the plugin could not read. Positive values are unchanged. |

## Grid (pristine 1254ec2e8 / this pass; DD dump-diff lines, CMP= / CMP! uhdm-cmp, S= / S! strict, then the plugin flow on both databases: YS_IDENT same RTLIL and netlist)

| case | pristine | this pass | home |
|---|---|---|---|
| dfp/a10_defparam (pass 535's v11u535 a10) | CMP= S! YS_STAT:OK/FAIL | CMP= S= YS_IDENT | tests/probe/r11u538repro/cases/dfp/a10_defparam |
| dfp/d02_pos_on_signed (control) | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| dfp/d03_neg_on_int | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| dfp/d04_neg_on_untyped | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| dfp/d05_neg_expr (`2 - 6`) | CMP! S! YS_STAT:OK/FAIL | CMP= S= YS_IDENT | tests/probe |
| dfp/d06_neg_default_pos_dp (control) | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| dfp/d07_signed_ranged | CMP= S! YS_STAT:OK/FAIL | CMP= S= YS_IDENT | tests/probe |
| uar/u01_pkg_ref_default | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u02_child_relay | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u03_child_default_only | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u06_struct_enum | CMP! S! YS_DIFF | CMP= S! YS_IDENT | tests/probe (STRICT_NOTEQUAL: fullname of the child's cont_assign operands, not this law) |
| uar/u09_override_literal | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u11_local_ref_ctl (no package) | CMP= S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| uar/u12_localparam_pkgref | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| uar/u13_only_def (`.P(p::A)`) | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u14_struct_relay | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u15_struct_relay_lit (control) | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| uar/u16_struct_relay_two | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| uar/u04_struct_elem | CMP! S! YS_DIFF | CMP! S! YS_DIFF | residue here: golden keeps the child's `P[0] ^ P[1]` cont_assign unfolded over an array of structs, ours folds it to 7 |
| uar/u05_ibex_shape | CMP! S! YS_DIFF | CMP! S! YS_IDENT | residue here: the `[p::MAXR]` dimension constant (golden decompile 4 size 32 at the `p::` prefix with an int ref; ours `p::MAXR` size 64) |
| uar/u07_default_key | CMP! S! YS_DIFF | unchanged | residue here: `'{default: 8'h5a}` package listing is our `array_expr` where golden keeps the op75 with a tagged pattern; the law abstains |
| uar/u08_import_bare | CMP! S! YS_DIFF | unchanged | residue here: unqualified imported name, the `::` arm does not run; golden still differs (not decoded) |
| uar/u10_two_level | CMP! S! YS_DIFF | CMP! S! YS_IDENT | residue here: the same `[p::N]` dimension as u05 |

`tools/probe/r11u538repro/run_grid.sh <binary> <workdir> <case dir>...`
reproduces every cell (under the heavy lock).

## Measurements

This pass's binary on 1254ec2e8 against the 1254ec2e8 control rows (the
landing sweep of pass 536). The full gate was not run by this pass.

| set | result |
|---|---|
| downstream, the 28 ibex rows + hierdefparam + lrm_parameter_signed | ibex_core, ibex_cs_registers, ibex_lockstep EQUIVALENT -> IDENTICAL; ibex_top, ibex_top_tracing EQUIVALENT (synth now equal; `nohier il` name-table numbering only); ibex_pmp EQUIVALENT (unchanged, E1); the other 24 IDENTICAL unchanged |
| downstream, 60 random IDENTICAL rows | 60 IDENTICAL |
| uhdm2rtlil, the same 30 rows x 2 modes | 60 unchanged |
| probe, every r11u523repro / v11u523repro case (40) | 40 unchanged (EQUAL 36, STRICT_NOTEQUAL 4) |
| probe, 300 random cases | 300 unchanged (EQUAL 273, STRICT_NOTEQUAL 19, NOT_EQUAL 8) |
| sv-tests, 40 random rows | 40 unchanged |
| the 18 moved cases (scripts/check_probe.py) | EQUAL 17, STRICT_NOTEQUAL 1 (u06, fullname) |
| `R11U538_OFF=1` on the 23 grid cases | byte-identical to the pristine 1254ec2e8 binary |

Predicted movers: the four ibex rows named in the target (PMPRstAddr /
PMPRstCfg defaults and relays), ibex_cs_registers (its own PMPRst defaults),
and the defparam cases; nothing else in the samples moved.

## Residues

- ibex_top, ibex_top_tracing: EQUIVALENT `nohier il` only. The RTLIL is equal
  once the name table is resolved; ours interns one more name before the
  `ibex_top.sv:769` cells (name-table numbering, no netlist effect).
- The `[p::NAME]` unpacked dimension of a module parameter (u05, u10): golden
  folds it at the prefix span with the int typespec; not taken.
