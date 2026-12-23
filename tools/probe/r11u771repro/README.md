# Pass 771 (r11u771): the UVM chain of user packages, `class_typespec (uvm_resource)` 53:3-53:15

Base: local commit c229af280a, which is the pushed head 0ffcf95596 (passes
762 and 766) plus passes 767, 768 and 769 as delivered. The base binary is
that tree's build. Every "base" below is that binary. No Surelog run on a
UVM row; every row's golden comes from the cache.

No independent verifier has run on this pass yet; the master assigns one.

## Step 0: the table of the 156 UVM rows on the base

On the base, 2 of the 156 rows read STRICT_EQUAL: generated/uvm-examples/apb_protocol_monitor
and uvm/uvm_files.

| First divergence | Rows | Owner |
|---|---|---|
| strict `endline` of enum_typespec `uvm_pkg::uvm_core_state` (uvm_object_globals.svh 693:1; golden 714:35, ours 704:18) | 115 | pass 770 |
| strict `file` of the `int` under the pair type_parameter of a `$unit` class's copy of `uvm_resource#(TYPE) __tmp_rsrc__` (golden uvm_resource_defines.svh 53:17, ours uvm_resource_specializations.svh 53:17), the eight uvm_classes_2 rows | 8 | pass 770 (respanArgFileFollows770) |
| `class_typespec (uvm_resource)` 53:3-53:15, the chain of user packages | 10 | this pass |
| `ref_typespec (<pkg>::uvm_re_match::retval)` | 9 | pass 772 |
| `ref_typespec (work@packet_out)` / `(work@packet_in)` | 5 + 3 | pass 772 |
| `decompile:` | 3 | pass 770 |
| `package uvm_pkg` | 1 | pass 770 |

## The table by cause

| # | What differs | Where | Cause | Taken |
|---|---|---|---|---|
| 1 | golden one class_typespec for the two class_var copies of `tmp` in each importing package object, ours one per copy | a package that imports the home `up` and a package `bp` that copied `up`'s constructor local (the repeated Signal of pkgDupSignalLeftoverNet451) | Surelog compiles the Signal's type once; every entry of the repeated Signal binds it | yes: § impPkgCopySpecShared771 |
| 2 | the leftover net of that declaration: golden the whole-span class_typespec with the type_parameter / param_assign pair, ours the bare one | the same package | the leftover net is written by writeNets over the type syntax, which impCopySpecPair769 decoded for a module's net copy | yes: § leftNetSpecPair771 |
| 3 | a class copy of `__tmp_rsrc__` taken from a package that holds an importer's copy (a_pkg's): golden a fresh unparented pair, ours the bare listing clone | sv-tests uvm_many_to_one: `ABC_layering` in abc_pkg, twelve of its sixteen copies | clsImpCopySpecPair760 searched only the package the copy came from for the declaration | yes: § clsImpCopyThroughPkg771 |
| 4 | an importing module's two elaborated copies (one per import path) of the declaration: golden one class_typespec, ours one each | the module importing the chain; on chapter-18/18.13.1--urandom_1 and chapter-16/16.12--property-uvm it is the walk divergence pass 770 reported (golden's next object a class_var at depth 2, ours a type_parameter `T` at depth 5) | as cause 1, in the module | yes, then cut by the verifier: pass 769's verified law impCopyVarSpecShared769v shares these copies at the same site, and the verifier's chainCopyShared771v lifts its chain branch (tools/probe/v11u771repro/README.md) |
| 5 | strict `file` of the re-located type argument | the uvm_classes_2 rows | setLoc keeps a file already written | no: respanArgFileFollows770 has it. My own version was withdrawn from this patch. Its class-name arm cell tools/probe/r11u771repro/cases/F/f10 went to the master for 770's verifier: golden dut.sv 13:8, base spec.svh 13:8 |

## The laws

| Law | Switch | Site | Cases |
|---|---|---|---|
| § impPkgCopySpecShared771 | `R11U771_IMPPKGSHARE_OFF` | src/ModuleEmit.cpp, the impPkgCopySpecPair762 loop (around the clsImpCopySpecPair760 call; the 762 and 769 lines themselves unchanged) | tools/probe/r11u771repro/cases/C |
| § leftNetSpecPair771 | `R11U771_LEFTNETPAIR_OFF` | src/ParamEmit.cpp, pkgDupSignalLeftoverNet451's net typespec, after pkgNamedDimEnd280 | tools/probe/r11u771repro/cases/C |
| § clsImpCopyThroughPkg771 | `R11U771_CLSCOPYTHRU_OFF` | src/ModuleEmit.cpp, inside the clsImpCopySpecPair760 lambda (after its declaration search) | tools/probe/r11u771repro/cases/C (c10, c11) |
| (cut by the verifier) impCopySpecShared771 | `R11U771_IMPCOPYSHARE_OFF` | was src/ParamEmit.cpp, emitPackageVar's elaborated-copy hook; the site holds pass 769's verified law | tools/probe/r11u771repro/cases/C |

`R11U771_OFF=1` gives the base binary's bytes on every cell (C: 11 cells in four modes, 44 runs, through the cell harness; C and F: 33 cells in the two nobuiltin modes, all byte-identical).

The clauses, each a golden pair or a named abstention, are in CLAUSES.

### The grid

tools/probe/r11u771repro/cases/C, eleven cells in four modes. All of them
read CMP_FAIL on the base and on the final build, for causes that are
the base's and that come first:
- golden lists a module `logic_net` named after the typedef argument
  (`work@top.it_t`) when the module imports only the chain;
- package-level differences in the home `up` listing;
- `import_typespec` parents and an extra constant.

So no cell reaches STRICT_EQUAL, and no case goes under tests/probe.

The law is judged by keys: (kind, name, line, parent kind) of every
`class_typespec res`, `type_parameter T`, `class_var tmp` and
`logic_net tmp`.

| View | Cells | Golden keys from the base (one cell each) | From the final build |
|---|---|---|---|
| parse view, both modes (nd, bd) | c01 to c11 | 7, 14, 0, 0, 15, 12, 14, 14, 14, 15, 11 | 0 on all eleven |
| elaborated view (ne, be) | all but c08 | 4 on c03 and c04, the base's | 4 on each, the base's |
| elaborated view (ne, be) | c08 | 14 | 0 |

In the elaborated view the remaining keys are the base's: c03 and c04,
which no law touches, show them too.

The new-object check (`newobj.sh`) found 0 cells and modes with an
object that neither golden nor the base has.

The F cells are the file law's evidence; that law is now pass 770's.
- f05 to f10: the `$unit` class copy, first spelling elsewhere or not,
  plain or through a macro.
- f01 to f04, g01 to g06, h01 to h04, k01 and k02: shapes whose own
  differences (a `p::res::pv` class_var golden lists in the generic for a
  data-type argument, an extern method listing) come first.

### Rows

| Build | 10 chain rows (first divergence) | urandom_1, property-uvm (strict) |
|---|---|---|
| base | `class_typespec (uvm_resource)` 53:3 | endline; behind it, the walk divergence (depth) at the module's `__tmp_rsrc__` |
| final | `ref_typespec (<pkg>::uvm_re_match::retval)` (pass 772's) | endline (770's); the walk divergence gone; behind it `file`/`line` of `enum_typespec uvm_pkg::uvm_door_e` (golden uvm_reg_block.svh 2293:47-2293:57, ours uvm_reg_model.svh 181:4-186:17) at depth 4-5 |

On uvm_many_to_one, the counts of `class_typespec uvm_resource` 53:3 by parent:

| | unparented | at a class_var | at a ref_typespec (orphans) |
|---|---|---|---|
| golden | 324 | 48 | 0 |
| base | 248 | 112 | 136 |
| final | 324 | 48 | 0 |

The suite rows after the last build all read STRICT_EQUAL with the base
binary's bytes:
- SimpleUVM, SeqDriver, MiniAmiq and ApbSlave in both modes;
- Scoreboard in the default mode;
- BuildUVMPkg in both modes.

### The table of the 156 rows after the last build (final.bin)

The 10 chain rows moved to `ref_typespec (<pkg>::uvm_re_match::retval)`,
pass 772's head (9 + 10 = 19 rows). No other row's verdict moved, and
STRICT_EQUAL stays at 2 (apb_protocol_monitor, uvm_files). By group:
115 endline, 19 retval, 8 file, 5 packet_out, 3 packet_in, 3 decompile,
1 `package uvm_pkg`, 2 STRICT_EQUAL.

### Predicted movers of the gate (written before it runs)

None. The probe stage holds no case of this pass, and the laws fire only
on a declaration repeated in a container or a class copy through an
importer's package. The surelog stage's UVM rows read their base bytes
(the suite check above). The svtests stage's UVM rows keep their statuses
(the table above). Prediction: `regressions=0` and `conversions=0` in
every stage.

## Next

`enum_typespec uvm_pkg::uvm_door_e` in the module's copy on urandom_1 and
property-uvm: golden spans the enum at the use, uvm_reg_block.svh
2293:47-57; ours uses the typedef's own span. Not decoded.

## Residues

- The chain cells' own base differences (above).
- The elaborated view's four keys (the base's).
- The orphan class_typespecs parented at a ref_typespec that importVarCopy5's
  clone leaves when a pair replaces it (the base's; not in the walk).
