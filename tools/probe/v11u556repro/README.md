# v11u556repro — verifier of pass 556 (the `$unit` declarations Surelog v1.92 moved)

Verdict: **ACCEPT-WITH-FIX**.

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.
Probe verdicts are measured with the probe harness's arguments
(`--single-unit --nobuiltin`); P = the base binary, V = the verified binary.

## 1. Reproduction

- The implementer's patch applied to the base and built gives a binary
  byte-identical to the implementer's frozen binary (same md5).
- The implementer's grid (22 cases under tests/probe/r11u556repro, 7 residues
  under tools/probe/r11u556repro/cases) reads exactly as its README's table:
  20 NOT_EQUAL -> EQUAL, ua10 and ua12 EQUAL on both (controls), the residues
  NOT_EQUAL (ua15 STRICT_NOTEQUAL) on both binaries.
- Source decode: `CompileModule::importUnitScopeSignals_`
  (third_party/Surelog/src/DesignCompile/CompileModule.cpp:254-302) read in
  full; the candidate collection (own file first, a name of two other files
  ambiguous), the shadowing by `getPorts()`/`getSignals()`, the lexical scan
  over every `slStringConst` of the definition and the `std::set` (byte) order
  are transcribed faithfully by `unitVarImports556`. The `slStringConst`
  forms checked against slang's `Identifier` tokens: a system task name is one
  `$name` constant (SV3_1aTreeShapeListener.cpp:1043-1065, so `$display` does
  not import `display`, as slang's SystemIdentifier does not); escaped
  identifiers, package-scoped names, hierarchical paths, attributes, block
  labels, the definition's own name and macro-expanded text all count on both
  sides (grid below). The one form that differs is `ps_identifier` with a
  scope (`p::name` in a delay value or an assignment-pattern type, joined into
  one constant at :1351-1356); not met on any case.

## 2. What broke, and the fixes (both under the implementer's law, own switches)

Both are orderings of the definition (def-view) net listing that the
implementer's README states but its code did not reach. Neither is a
pristine-right cell (every module that reads a `$unit` variable is wrong on
the base binary), but both are the law's own claim ("after every port group")
failing on legal SystemVerilog.

1. **Interface-port nets before the imports** (`R11V556_IFCPORTFIRST_OFF`,
   src/ModuleEmit.cpp, def-view module listing). A typed interface port
   (`ifc.mp p`) mints its bare logic_net in a loop after the collectNetOrder
   listing, so the imports landed before it. Golden: `a, o, p, label` for
   `module m(input logic a, ifc.mp p, output int o)` (VI/vi01), and
   `o, p, zlab, minted` with a connection-minted net (vi03). Fix: the
   interface-port nets are rotated in front of the first imported net.
   vi01, vi03, vb10 NOT_EQUAL -> EQUAL.
2. **Directionless-var ports before the imports when a net is minted too**
   (`R11V556_VARPORTFIRST_OFF`, src/EmitHelpers.h `collectNetOrder`). The
   implementer put a directionless-var port (`int v` after `input logic a`)
   after the imports and the minted nets when the definition also mints a net
   (its README: "not on the grid"). Golden def view: `a, b, v, u1, imp`
   (VC/vc03); ours was `a, b, u1, imp, v`. Fix: the var ports go before the
   imports in both shapes. vc03's def view now reads golden's; vc03 and vc04
   stay NOT_EQUAL on the elaborated view, where `int v` is an `int_var` on
   ours and a `logic_net` on golden: the same as the base binary with no
   `$unit` variable (control: the same source without `u1`), not this law.

`R11V556_OFF=1` drops both fixes; `R11U556_OFF=1` (or the three law
switches together) drops the law with them.

## 3. Attack grid (scratch cases; EQUAL ones moved to tests/probe/v11u556repro/cases)

| case | axis | P | V |
|---|---|---|---|
| VA/va01_escaped_order | escaped `\zz+q `, `Bb`, `_c`, `a1`, `aa`: byte order | NE | EQ |
| VA/va02_comment_string | name in a comment and a string only | NE | EQ |
| VA/va03_ifdef_skipped | name in an `ifdef`-skipped region and an uninvoked macro | NE | EQ |
| VA/va04_macro_expanded | name only after macro expansion | NE | NE (fold, see residues) |
| VA/va11_nested_module | reference in a nested module | NE | EQ |
| VA/va13_module_same_name | `$unit` variable named like the module | NE | EQ |
| VA/va14_unit_net_noinit | file-scope `wire [3:0]`, no initializer | NE | EQ |
| VA/va15_macromodule | `macromodule` | NE | EQ |
| VA/va16_bind | name only in a file-scope `bind` | EQ | EQ |
| VA/va17_ifc_inst_namesake | module instantiates an interface of that name | NE | EQ |
| VA/va18_attr_only | name only in an attribute | NE | EQ |
| VA/va19_named_block_label | name only as a block label | NE | EQ |
| VA/va23_always_write | `always_ff` write | NE | EQ |
| VA/va09_class_pkg_user | only a file-scope class and a package read it | EQ | EQ |
| VB/vb01_two_importers_nofold | two modules, three instances, two parameterizations | NE | EQ |
| VB/vb02_gen_loop_nofold | read in a generate loop | NE | EQ |
| VB/vb03_tf_body_nofold | read in a module function and task | NE | EQ |
| VB/vb05_enum_namesake | module enum literal of that name | NE | EQ |
| VB/vb07_inst_namesake | module instance of that name | NE | EQ |
| VB/vb08_unit_scope_ref | `$unit::label` beside a module `label` | SNE | SNE (same bytes) |
| VB/vb09_nested_hier | two levels, two instances | NE | EQ |
| VB/vb10_interface_import_modport_user | interface and modport user both import | NE | EQ (fix 1) |
| VB/vb11, vb12, VT/vt03-vt05 | `$unit` task: with a package task, automatic/ref args, output args, a static task writing a `$unit` variable, a module task of the same name | NE | EQ |
| VI/vi01_ifcport_order, vi03_ifcport_childmint | typed interface port + import (+ minted net) | NE | EQ (fix 1) |
| VI/vi02_generic_port, vi05_mod_func_only | generic interface port; module function read | NE | EQ |
| VM/vm01-vm03 (multi-file, tools/probe) | other file's variable by lexical use only; a name in two other files (ambiguous); own file and another | NE | EQ (both unit modes where slang accepts) |

No pristine-right, patched-wrong cell was found.

## 4. Residues (cases under tools/probe/v11u556repro/cases; all NOT_EQUAL on both binaries)

| case | first differing object | why not this law |
|---|---|---|
| VA/va05, va04, va06, va21, va22, va24 (scratch) | elaborated cont_assign Rhs: golden folds the initialized variable to a constant (`UINT:8` for `label + 1`) | a module-local `int label = 7; assign o = label + 1;` fails the same way on the base binary |
| VA/va07, VI/vi04 | def-view interface function `return label`: golden binds the ref_obj to the elaborated `int_var work@top.i.label`, ours unbound | with an interface-local `int label` the base binary binds it (control EQUAL): the def-view interface-function binding does not see the imported symbol |
| VA/va10 (= ua13) | parameter port `label` beside `$unit label`: golden binds the module's ref to the imported logic_net | slang binds the parameter |
| VA/va20 (= ua16 family) | a typedef-typed `$unit` variable with an initializer: golden adds the net-declaration cont_assign (`vpiNetDeclAssign`) | a module-local typedef'd struct with an initializer fails on the base binary too (first object inside that cont_assign's Rhs operation); the file-scope form is the implementer's ua16 residue |
| VB/vb04 | genvar `gi` beside `$unit gi`: golden binds the generate refs to the imported int_var | binding of a genvar namesake |
| VB/vb06 | clocking `cb.req`: golden hier_path, ours ref_obj | same on the base binary with a module-local `req` |
| VC/vc03, vc04 | elaborated `int v` (directionless-var port): golden logic_net, ours int_var | same with no `$unit` variable on the base binary |
| VT/vt01 | file-scope `import "DPI-C" task` listed on the design | the implementer's named DPI residue; the law moved it closer |
| VT/vt02 | out-of-body class methods at file scope | the implementer's named residue; closer under the law |

## 5. Switch-off identity (138 cases: this pass's and the implementer's cases, residues, the 73 moved probe rows)

- verified binary, `R11U556_OFF=1`: 138 of 138 byte-identical to the base binary.
- verified binary, the three law switches together: 138 of 138 identical to the base.
- verified binary, `R11V556_OFF=1` (and the two fix switches together): 138 of
  138 identical to the implementer's binary.

## 6. Full gate on the verified binary

See the end of this file (filled from the gate log).

One `tests/sweep.sh` run, all five stages, frozen verified binary:

    probe       regressions=0 conversions=71 changes=2 only-fresh=47
    surelog     regressions=2 conversions=0 changes=0
    uhdm2rtlil  regressions=24 conversions=0 changes=0
    downstream  regressions=1 (DIVERGENT=16 EQUIVALENT=54 IDENTICAL=1386)
    svtests     regressions=0 conversions=4 changes=1
    rc=1 (also: law index stale, since tools/probe/v11u556repro gained files during the run)

- probe: the implementer's 71 conversions and two CHANGEs (gv31a6, UI/ui11
  NOT_EQUAL -> STRICT_NOTEQUAL) reproduced; only-fresh 47 = the implementer's
  22 and the verifier's 25 cases, all EQUAL.
- svtests: conversions hdlconvertor_std2017 p230, p332, p530, p728 (as the
  implementer). chapter-5/5.6.4--compiler-directives-debug.sv reads EQUAL
  (the implementer's regression was the symlinked slot). CHANGE rsd.sv
  SURELOG_CRASH -> TIMEOUT is Surelog's side under load.
- surelog ApbSlave (2 rows) and uhdm2rtlil ibex_* (24 rows, both modes):
  harness artifacts, not this pass. These rows' goldens are per-location
  (`-I..` arguments); the cache entries the gate named as hits were gone
  from the golden cache when inspected after the run. Our database is
  byte-identical to the implementer's binary's on them (ibex_wb_stage
  checked), and a rerun of exactly these rows under the heavy lock (goldens
  rebuilt) reads `regressions=0` on both corpora.
- downstream mul_unsigned IDENTICAL -> EQUIVALENT: the base binary and the
  verified binary write the same database (md5 equal), and a rerun of the row
  reads IDENTICAL on both: a flake of the equivalence run.

Evidence not in the gate: tools/probe/v11u556repro/cases/VI/vi03 and
VB/vb10 (EQUAL with the fix, NOT_EQUAL on the implementer's binary), the
multi-file VM cases, and the residues of section 4.
