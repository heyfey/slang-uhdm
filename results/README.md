# Results: slang v12.3, Surelog v2.3, UHDM v2.3, uhdm2rtlil v0.71.5

This directory holds what the gate measured with the tool versions named in
the title, the ones pinned as submodules under `third_party/` on this
branch (sv-tests at commit `579f6484`). Everything on this page is bound to
these versions. A commit that moves a version measures the baselines again
and updates this page. How the gate works is in
[tests/README.md](../tests/README.md).

## The baselines

| File | Rows |
|---|---|
| `golden_surelog.csv` | 12792: 6396 rows in two modes. 977 tests with one command line, the 5404 commands of the 18 batch tests of Verilog and SystemVerilog sources (named `<test>/<source of the command>`) and one row for each of the 15 batch tests of VHDL sources |
| `golden_uhdm2rtlil.csv` | 5772: the 2886 tests of uhdm2rtlil in two modes (1962 of its first directory level and 924 of its four nested corpora, named `<corpus>/<test>`) |
| `golden_svtests.csv` | 2346: one per sv-tests test |
| `golden_probe.csv` | one per probe case (the count is in the root README) |
| `downstream_uhdm2rtlil.csv` | 2886: one downstream verdict per uhdm2rtlil test |
| `opened_by_slang_options.txt` | the rows that left `SLANG_REJECT` when the gate began to give slang the options under which it accepts what Surelog accepts, as the gate's compare lines |
| `known_deaths.txt` | the cells under `tools/probe` and `tests/probe` on which slang-uhdm is known to die, each with the view and who owes the fix. The gate fails on a death that is not listed and on a listed one that no longer dies |

The sv-tests baseline reads EQUAL 1952, DIFFERENT 19,
SURELOG_ONLY 36, BOTH_REJECT 323, SLANG_ONLY 8, SURELOG_CRASH 7, TIMEOUT 1. The `uvm` tests
compile the UVM that Surelog bundles, 1800.2-2020.3.1. The per-mode counts
of the two suites are the generated table of GOLDEN_EQUIVALENCE.md, section
3.3. The other csv files of this directory are scoreboards of earlier
passes and earlier versions. They are history and no input of the gate.

## Tests that are not equal

253 tests that both tools compile are not EQUAL in the default mode: 212
of the Surelog suite (S), 30 of uhdm2rtlil (U), 11 of sv-tests (V). They
fail, and the counts of the root README count them as failing. With the
test's flags they are not equal either, except 92 commands of the batch
tests, `Ariane2024` and `YosysOpenSparc`, which write no database there
(`-nouhdm`, `-noelab`, `-nocomp`), and `UnitLibrary`, which slang rejects
there.

216 of them are open rows, targets for the exporter:

- 58 tests that slang compiles only with the options under which it
  accepts what Surelog accepts (`SLANG_ACCEPT` in
  scripts/verify_golden.py, GOLDEN_EQUIVALENCE.md 2.12): S 53 (37 commands
  of the batch tests and 16 single tests), U 3 (1 of them a nested test),
  V 2. The gate passes those options since this measurement, and 78
  more such tests were equal at once. In most of the commands the first
  difference is an instance of a module that no file of the command
  defines: golden holds the instance in the elaborated design, and the
  exporter does not write it yet. `opened_by_slang_options.txt` names
  them. The counts of the bullets below are without them.
- S: `Earlgrey_f49474bc` is a new test of Surelog v2.3 and the largest
  design of the suite (a golden of 558 MB, 9.2 million objects).
  slang-uhdm exports it in ten minutes, and the database is not equal
  yet.
- S: `Ibex`. Its file list names its sources through a variable that
  the command line defines (`-DPRJ_DIR=...`). The harness gives
  slang-uhdm that variable now, both tools compile the test, and the
  database is not equal yet.
- S: 145 commands of the batch tests of the Surelog suite (Verilator
  81, Unisim 23, Icarus 14, YosysTests 11, YosysTestSuite 3, Yosys 3,
  Zachjs 10, the six GoogleSet tests 0). The gate read a batch test as
  one row without a source before: of the 5404 commands 4623 are equal,
  slang rejects 400 and Surelog gives no golden for 196. Each is a
  single command on one or a few small files.
  `opened_by_gate_coverage.txt` names them, and the most frequent first
  differences are a constant where the exporter keeps an operation
  (14 tests), a constant's decompiled text (7) and a reference where
  the exporter keeps an operation (6).
- S: `Keywords1364` and `YosysOpenSparc`, and U: `port_sign_extend` and
  `various_port_sign_extend`. Their Verilog files use a SystemVerilog
  keyword as a name (`bit`, `do`, `ref`). slang-uhdm reads such a file
  under the keyword version that frees the word now, both tools compile
  the tests, and the databases are not equal yet. Three of the batch
  commands above are open for the same reason.
- S: `Sv2023SoftUnionTolerance`, and U: `lrm_inside_tolerance`. Their
  sources use a construct of 1800-2023 that Surelog reads. slang-uhdm
  compiles them at 1800-2023 now, and the databases are not equal yet.
- U: 5 tests of the four nested corpora of uhdm2rtlil (`slang_issues`
  3, `yosys_issues` 2, `sv_elab_issues` 0, `sv_tests` 0). The gate
  did not discover these corpora before: of their 924 tests 885 are
  equal, slang rejects 24, 9 are in the table below and 1 is among
  the tests of the first bullet. The 5 are small single-file tests. `opened_by_gate_coverage.txt` names them.
- V: one test of the hdlconvertor collection. slang compiles it with the
  options of the first bullet, and slang-uhdm writes its database with
  exit status 4: it names a construct it left out, a cycle delay `##`
  as a timing control. The sv-tests stage read such a run as a rejection
  and compares it now, as the other stages do.
  `opened_by_gate_coverage.txt` names it.

4 more tests are open rows with the test's flags only, and are not among
the 253:

- S: `AzadiRTL`. Without the test's flags slang rejects it (a design
  element without a time scale beside others that have one).

- U: `rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top` and
  `rp32_soc_vfriendly`. Without the test's flags slang rejects their
  sources (the counts of the root README are taken in that mode). With
  the test's flags slang compiles them and the databases are not equal:
  a gap of the exporter. The first difference is a package parameter's
  value inside an assignment pattern, which Surelog writes as an
  operation. The downstream stage runs with the test's flags and reads
  the three as `DIVERGENT`: the plugin reads both databases and the
  netlists differ.

For the other 37 the cause is known and lies in slang or in Surelog, not
in the exporter, so no pass takes them as a target, and the baselines keep
their measured status. "Blocked by" names the tool: Surelog where its
database contradicts IEEE 1800-2017 (the exporter does not copy a wrong
value), slang where it gives the exporter nothing to export, both where
the two evaluate differently and the standard decides for neither.

| Blocked by | Cause | Tests |
|---|---|---|
| Surelog | An element select of a multi-dimensional packed parameter folds to one bit of its value (7.4.5) | S `MultiDimParamFuncCall`; U `packed_param_ascending_inner_select`, `param_genscope_localparam_elem_override`, `param_packed_3d_elem_override`; V `generated/rggen/rggen.sv` |
| Surelog | An unpacked array concatenation parameter is evaluated as a packed vector, and a generate branch is chosen on that value (10.10) | S `BlackParrotComplex` |
| Surelog | An unsized fill assigned to a struct with a type-parameter member is sized by the parameter's default type in an instance that overrides it (6.20.3) | S `TypeParamMemberAccess` |
| Surelog | A parameter in an instance array's range, in a generate-if without begin/end, becomes an implicit net (6.10) | U `instance_array_port_slice` |
| Surelog | A `'{default: v}` actual of an unpacked array port is folded to one constant (10.9.1) | U `port_default_pattern_unpacked_array`, `slang_issues/issue_1759_compat_vcs_allow_default_0_in` |
| Surelog | `T [d] v` drops `[d]` when `T` is a typedef of a named type with a packed dimension (7.4.1) | U `typedef_chain_dims` |
| Surelog | Compilation-unit scope (3.12.1): a `$unit` struct member typed through a `$unit` import stays unresolved; `$bits` of a `$unit` typedef in another file binds an implicit net; a `$unit` variable takes a module's typedef of the same name | U `unit_struct_member_pkg_type`, `unit_typedef_bits_port_width`, `unit_typedef_var_shadow` |
| Surelog | A read of an unpacked struct variable's member is folded to the member's default value (7.2.2) | U `unpacked_struct_member_default`, `sv_tests/unpacked-structures-members-default-value` |
| Surelog | A constant function that writes part selects of its return variable gives the parameter no value: its right side is an empty constant or an unnamed struct variable (13.4.3) | U `slang_issues/issue_1705_concatenation_lhs_assignment_loses_signedness_fl` |
| Surelog | A macro that pastes its argument behind an escaped identifier names every expansion by the formal, so two instances in one scope have one name (22.5.1) | U `slang_issues/issue_451_sigsegv_for_diagnostics_s1`, `slang_issues/issue_451_sigsegv_for_diagnostics_s2`, `slang_issues/issue_455_macro_argument_does_not_expand_if` |
| Surelog | A function argument that writes its direction and no data type takes the data type of the argument before it, where it is `logic` (13.3) | U `yosys_issues/issue_6365_gowin_gw2a_byte_masked_memories_mapped` |
| Surelog | The class-scoped return type of an out-of-block method binds a `$unit` typedef of the same name (8.24) | V `hdlconvertor_std2012_p154_1`, `hdlconvertor_std2017_p190` |
| Surelog | An assertion in a module binds a clocking block's property of the same name | V `hdlconvertor_std2017_p482` |
| Surelog | A defparam written in a second top-level module is not applied (23.10.1) | V `hdlconvertor_std2017_p733` |
| Surelog | A defparam in a generate block that sets a parameter of an instance of the same block is not applied (23.10.1) | S `Verilator/t_gen_defparam.v` |
| Surelog | A sized decimal literal wider than 64 bits gets the value 0 (5.7.1) | S `Verilator/t_const_overflow_bad.v` |
| Surelog | An untyped parameter set to `'1` is one bit wide; a 4-bit parameter that reads it gets 15, not 1 (6.20.2) | S `Verilator/t_math_width.v` |
| Surelog | `$ln` in a constant expression is not evaluated, so the generate loop it bounds has no iteration (20.8.2, 27.4) | U `sv_elab_issues/issue_196_unroll_limit_exhausted_on_constant_function` |
| slang | A module whose value or type parameter has no default gets no top instance (Surelog elaborates one) | S `TopParam`; U `valueless_param_ref_not_a_signal`; V `hdlconvertor_std2017_p737` |
| slang | A module that is instantiated only by itself is no top module and gets no instance, so nothing of it can be listed (Surelog lists its definition) | U `yosys_issues/issue_2212_suggestions_to_improve_debug_visualisation_in` |
| slang | A nested interface port gets no scope, so two modules of the design and the three instantiated under them cannot be listed | S `Tnoc`; V `generated/tnoc/tnoc.sv` |
| slang and Surelog | A macro name built by a `` paste beside another expansion: the two preprocessors paste in different orders and 22.5.1 orders neither | S `MacroPasteName` |
| slang and Surelog | A signed 64-bit parameter compared with an unsized decimal literal above 2^63: slang widens the literal (the comparison is false), Surelog compares 64 bits (true); 5.7.1 gives an unsized literal "at least 32 bits"; a generate branch is chosen on the result | S `UnsignedParam` |

On two sources slang-uhdm writes no database and the cause lies in a
pinned library, so the exporter cannot end it. They are failing tests
with a known cause. Neither is a row of the three suites: the gate
compares no database of them. `known_deaths.txt` names the cells of the
first, which the gate runs. The second is a test of uhdm2rtlil that the
gate runs without `--elabuhdm`.

| Blocked by | Cause | Source |
|---|---|---|
| slang | A packed tagged union constant that `matches` reads in a constant expression throws inside slang's compilation, before the export (`std::get: wrong index for variant`). Surelog rejects the source | the cells `tools/probe/v11u511repro/slfail/CQ/cq04_param` and `tools/probe/r11u853repro/cases/TU/tu03_packed_fn` |
| UHDM | With `--elabuhdm`, UHDM's elaboration step interprets a function's loop of 2^32 rounds and the run ends out of memory. Surelog with `-elabuhdm` ends the same way, so no golden exists. Without that option the test is EQUAL | U `slang_issues/issue_1889_internal_compiler_error_assertion_location_faile` |

One sv-tests row is not compared at all:
`generated/uvm-examples/uvm_tb_build_ss_tb.sv` (`TIMEOUT`). Surelog runs
into the harness's time limit, so no golden exists, and slang rejects the
sources.

## Records of version moves

A commit that moves a version records the rows the move opened or changed:
`moved_by_slang-v12.2.txt` (slang v12.2 with Surelog fixed),
`moved_by_surelog-v1.92.txt`, `moved_by_surelog-v1.94.txt` (with
uhdm2rtlil v0.71.2), `moved_by_surelog-v1.95.txt` (with uhdm2rtlil
v0.71.3), `moved_by_surelog-v1.96.txt` (with uhdm2rtlil v0.71.4) and
`moved_by_slang-v12.3-surelog-v2.3.txt` (slang v12.3 and Surelog v2.3
together, with uhdm2rtlil v0.71.5).
UHDM's schema changed in the moves to v1.94 and to v1.95, so uhdm2rtlil
moved with Surelog. It did not change in the move to v1.96, and uhdm2rtlil
v0.71.4 pins Surelog v1.96 itself. uhdm2rtlil v0.71.5 pins a Surelog commit
before v2.3 whose UHDM has the model and the capnp schema of v2.3. The rows
the strict comparator's reference-target field opened (with Surelog v1.94)
are named in `opened_by_reference_target.txt`. The rows that entered the
baselines when the gate's coverage was corrected (the nested corpora of
uhdm2rtlil and `Ibex`, then the batch tests of the Surelog suite and the
sources of 1800-2023, then the Verilog files that use a SystemVerilog
keyword as a name, then the sources that declare an escaped identifier
whose text is no simple name) are named in `opened_by_gate_coverage.txt`.
The rows that left `SLANG_REJECT` when the gate began to give slang the
options under which it accepts what Surelog accepts are named in
`opened_by_slang_options.txt`.
