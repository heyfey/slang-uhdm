# Pass 744: the bindings that kept the UVM rows of the Surelog suite open

Targets: the rows that compile the UVM library. Surelog suite: Scoreboard
(87 keys), SimpleUVM (119), BuildUVMPkg (596), MiniAmiq, SeqDriver; sv-tests
stage: the 158 open UVM rows, the smallest `uvm/uvm_files.sv`.

Base a01daf021. Every number below is a run of our binary on the row's own
command line (the main checkout's corpus paths, so `__FILE__` strings match
golden), read by `uhdm-cmp` and `uhdm-strictcmp` against the cached golden.
Equality is judged with the collection on.

## Causes

| # | Cause | Rows | Minimal source | Status |
|---|---|---|---|---|
| 1 | a reference under a plain concatenation in an eager binding window of an in-body class method (a condition, a case item, an assertion, a call argument) was bound; Surelog compiles a concatenation's operands before it parents the operation (CompileExpression.cpp:4177-4196), so the eager `bindVariable` walk (CompileStmt.cpp:3550) stops there, and an in-body method has no late binding | Scoreboard, SimpleUVM, BuildUVMPkg, MiniAmiq, SeqDriver (first difference: `index__` in `uvm_is_match(str__, {..., $sformatf("[%0d]", index__)})`, uvm_reg_mem_hdl_paths_seq field automation) | `cases/K/k01_if_concat` | § classMethodConcatOperandBare744 |
| 2 | a hoisted class-property name that is a type of a package the module's FILE imports at file scope minted a `logic_net` in the module; Surelog's `lateBinding` skips the mint when `fC->getDataType(name)` finds it | SimpleUVM (`work@top.uvm_phase`, `bit predecessors[uvm_phase]`) | `cases/H/h21_fileimp_explicit` | § fileImportTypeNoHoistNet744 |
| 3 | a part-select and an indexed part-select of a local or a formal in an importer's copy of a package subroutine were left unbound; golden binds them as a bit-select there | SeqDriver, MiniAmiq (uvm_oneway_hash `crc1[7:0]`) and the open probe rows r11u450repro IX ix01 ix04 ix08 ix09 ix13 ix17 ix18 ix19 | `cases/P/p11_plain_psel` | § cloneLocalPartSelBind744 |
| 4 | a for-loop variable written as the direct argument of a class-receiver call in an importer copy (`hdl_paths.get(i)`) took the home loop variable: cloneForIncBindsHomeVar238's drain ran after hierCallArgTakesBase39 and overwrote the receiver binding golden writes | SeqDriver, MiniAmiq | `cases/R/r05_oob_param_loop` | § recvArgBaseOverLoopVar744 |
| 5 | a variable typed by a class-scoped typedef with a dimension (`t::q_t all[int];`): golden writes an `array_var` whose element is a `class_var` typed by `unsupported_typespec t::q_t`; ours a `logic_var` with `class_typespec` (every cell of the grid differs, the typedef with no dimension too) | BuildUVMPkg (uvm_resource_pool::sort_by_precedence `all`, 17985:37) | `tools/probe/r11u744repro/cases/Q/q01_queue_assoc_int` | open, named |
| 6 | a hier_path built by a token-pasting macro (`` `define M(Q,I) Q``.value[I] ``): golden names it `rq.value[iter]` and spans it from the expansion; ours renders `rq.value[ == ]` and shifts the columns after the macro | uvm_files and the other sv-tests UVM rows (1800.2 uvm_resource_pool.svh:137, used at :248) | `tools/probe/r11u744repro/cases/M/m01_macro_cat_cond` | open, named |

## Build, cause removed, keys left per row

Keys: the parent-free key distance the brief ranks by (golden-only plus
ours-only keys of kind, name and span). Causes 1 to 4 change bindings only,
which the key does not hold, so the keys stand still; the keys left on the
converted rows are objects neither comparator reaches.

| Build | Cause removed | Scoreboard d | SimpleUVM d / t | BuildUVMPkg d / t | SeqDriver d / t | MiniAmiq d / t | uvm_files |
|---|---|---|---|---|---|---|---|
| base | none | CMP_NOTEQUAL, 87 keys | CMP_NOTEQUAL / CMP_NOTEQUAL, 119 | CMP_NOTEQUAL / CMP_NOTEQUAL, 596 | CMP_NOTEQUAL / CMP_NOTEQUAL, 5376 | CMP_NOTEQUAL / CMP_NOTEQUAL, 5360 | DIFFERENT (decompile) |
| b1 | 1 | STRICT_EQUAL, 87 | CMP_NOTEQUAL (the `uvm_phase` net), 119 | CMP_NOTEQUAL (cause 5), 596 | | | DIFFERENT (cause 6) |
| b2 | 1, 2 | STRICT_EQUAL | STRICT_EQUAL / STRICT_EQUAL, 119 | | STRICT_NOTEQUAL actual (30 objects) | STRICT_NOTEQUAL actual (45 objects) | |
| b3 = final | 1, 2, 3, 4 | STRICT_EQUAL 270376 objects | STRICT_EQUAL 335152 / 335164 objects | CMP_NOTEQUAL / CMP_NOTEQUAL (cause 5), 596 | STRICT_EQUAL 476676 / 476688 objects, 5376 | STRICT_EQUAL 436533 / 436533 objects, 5360 | DIFFERENT (cause 6) |

Scoreboard with its test flags stays SLANG_REJECT (slang rejects the sources).

## Laws

| Law | Switch | Site |
|---|---|---|
| § classMethodConcatOperandBare744 | R11U744_CONCATBARE_OFF | ExprEmit.cpp, the NamedValue binding gate (a disjunct of the in-body silence) |
| § fileImportTypeNoHoistNet744 | R11U744_FILEIMPTYPE_OFF | ModuleEmit.cpp bindHoistedClassPropRefs, before the mint |
| § cloneLocalPartSelBind744 | R11U744_CLONEPSEL_OFF | UhdmExporter.cpp exportDesign, the pkgCloneLocalRefBind37 sweep admits the two selects; TypeEmit.cpp cloneStmtHomeVarRef17 moves them to the home variable |
| § recvArgBaseOverLoopVar744 | R11U744_RECVARGLOOP_OFF | UhdmExporter.cpp pass 39's sweep records the arguments it binds (LawState.h recvArgTookBase744); ParamEmit.cpp drainPaNameCopySrc38 skips them in pass 238's drain |

`R11U744_OFF`, and the four switches together, give the base's bytes: 176
cells x 2 modes (every cell of this pass and r11u450repro IX) byte-identical
with the base binary, and SimpleUVM and SeqDriver (default) byte-identical
with the control sweep's databases.

Clauses, pairs and abstentions: `CLAUSES`. Every case under
`tests/probe/r11u744repro/cases/` (121) is STRICT_EQUAL in both modes;
lcobjects flags none (no `oo_n > oo_p`, no `go_n > go_p`, idnew 0) and no
cell moved further from golden. The elaborated mode was STRICT_EQUAL before
and after on the concatenation and part-select cells (bytes of the K and R
cells move only in weakly referenced objects, toward golden: the order-free
distance falls, e.g. K/k01 6 to 0).

Residues under `cases/` here:

- `K/k15_concat_sel` (`{pk}[k]`): CMP_FAIL in both modes before and after,
  another cause.
- `H/h11` to `h16`, `h19`, `h20`: the net is gone as golden has it; golden
  also lists an out-of-body method twice under its class when a wildcard
  import stands at file scope (an extra `vpiMethod`), not taken.
- `P/p02_imp_pkg_use`: equal in default mode with the law; the elaborated
  mode differs in a full name before and after.
- `P/p28_two_inst_gen`: an importer function that calls the copied function
  differs in the call's listing, before and after (the part-select is fixed).
- `P/p29_pkg_var_unpacked_psel`: a slice of an unpacked array local,
  CMP_FAIL before and after, another cause.
- `Q/*`: cause 5, every cell CMP_FAIL before and after.
- `M/*`: cause 6; m01 m04 m06 (token paste) differ, m02 m03 m05 (written
  out, or a macro without a paste) are equal.

No Surelog bug found that contradicts IEEE 1800-2017 in the laws of this
pass: each is a binding (or a net) of Surelog's output that the LRM does not
define.

Pass 450 recorded that golden leaves a right-side indexed part-select, a
select in a condition and a select over a formal bare in a clone body
(cases/IX); uhdm-cmp does not read a part-select's actual, and the strict
comparator reads them bound (IX ix01 ix04 ix08 ix09 ix13 ix17 ix18 ix19,
open probe rows of the base, convert with § cloneLocalPartSelBind744).

No independent verifier ran inside this pass (the master assigns one).

## Predicted movers (written before the gate)

- surelog stage: Scoreboard default, SimpleUVM default and testflags,
  SeqDriver default and testflags, MiniAmiq default and testflags convert
  to EQUAL. BuildUVMPkg stays open (cause 5). No other row changes status.
- probe stage: r11u450repro/cases/IX ix01 ix04 ix08 ix09 ix13 ix17 ix18 ix19
  convert; any other open probe row whose only difference is an unbound
  part-select in an import clone may convert; the 121 new cases read EQUAL.
- svtests stage: no conversion (every UVM row keeps cause 6 or another
  first difference); the class rows and the other equal rows stay EQUAL.
