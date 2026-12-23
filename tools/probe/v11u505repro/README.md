# v11u505 — verification of r11u505 (§ timeLitScaled505, § timeLitModuleUnit505)

Base ac1920f14. Patch /tmp/r11u505.patch applied clean. The verified binary was built in this worktree
from the patch plus the fix below. The pristine binary is the frozen pris_ac1920f14.bin. r505b is the
implementer's frozen final. Control: /tmp/int504. LHS is golden (Surelog v1.88), RHS ours.

## Verdict: ACCEPT-WITH-FIX

Neither law breaks anything. No pristine-right, patched-wrong cell was found on any grid, stage or
attack case. One gap is fixed: § timeLitModuleUnit505 recorded an extent whose first or last token
comes from a macro at the macro's DEFINITION text (getFullyOriginalLoc). A literal inside it is
looked up at its EXPANSION site, so the two never matched. As a result:

- a module whose whole text is a macro expansion read 1ns/1ns (golden 2500 for 2.5ns under 1ps);
- a module whose `endmodule` comes from a macro was dropped from the index (golden 1500, ours 2);
- a class written by a macro inside a module took the module's unit (golden 3, ours 2500).

All three cells were wrong on the pristine binary too, so they are wrong->wrong, not breaks.

**Fix** (src/EmitHelpers.h, buildTimeScopes505, `fixOn(505, "R11V505_MACROEXT_OFF")`): the start of an
extent maps to getFullyExpandedLoc and its end climbs getExpansionRange(..).end(). That is the
expansion site, the same frame as the literal lookup. The three cases go STRICT_NOTEQUAL -> EQUAL.
With R11V505_MACROEXT_OFF=1 (or R11V505_OFF=1) the output is byte-identical to r505b on the 66-case
grid, the 75 attack cases, the 20 probe cases and 2 UVM rows.

## Reproduced headline numbers (verified binary; pristine in brackets)

| stage | claim | measured |
|---|---|---|
| grid tests/probe/r11u505repro (30) | 30 STRICT_NOTEQUAL -> 30 EQUAL | [30 STRICT_NOTEQUAL value] -> 30 EQUAL |
| grid with R11U505_TIMELITUNIT_OFF | 17 fall back | 17 STRICT_NOTEQUAL (the same 17: C/c03, G/g08, M x11, S/s03 s07 s11 s13) |
| sv-tests, 30 rows (20 UVM: chapter-16 x4, chapter-18 x4, uvm_classes_0..3 x1, uvm-examples x4, testbenches x3, uvm x1; 5.8; 5.7.2; 8 EQUAL rows with a time literal or `timescale) | 24 EQUAL, 4 depth(1), 5.7.2 value(2) | [22 STRICT_NOTEQUAL value, 8 EQUAL] -> 25 EQUAL (16 UVM + 5.8 + 8 controls), 4 uvm-examples STRICT_NOTEQUAL depth(1), 5.7.2 value(2) unchanged; regressions 0 against int504 |
| Surelog suite BuildUVMPkg, InterfaceModPort x {default, testflags} | 4 CMP_EQUAL strict equal | [4 STRICT_NOTEQUAL value(5)/value(4)] -> 4 CMP_EQUAL, strict equal |
| probe stage, every case with `[0-9](s\|ms\|us\|ns\|ps\|fs)\b`, `timescale or timeunit in its sources (44, fenced paths dropped before opening, own pass dirs excluded) | 3 movers, 0 away | 39 EQUAL->EQUAL, 3 STRICT_NOTEQUAL->EQUAL (r10buvm2repro/a4_macro, r10uvm29repro/t39a, t39c), 1 STRICT_NOTEQUAL unchanged, 1 NOT_EQUAL unchanged; 0 away |

## Switch-off identity (md5 of the .uhdm, same work-directory path, old output deleted first)

| set | R11U505_OFF = pristine | R11U505_TIMELITFS_OFF = pristine | R11V505_OFF = r505b | R11V505_MACROEXT_OFF = r505b | TIMELITUNIT_OFF: ours = r505b's |
|---|---|---|---|---|---|
| grid (66) | 66/66 | 66/66 | 66/66 | 66/66 | 66/66 |
| 20 probe cases (17 random + the 3 movers) | 20/20 | 20/20 | 20/20 | 20/20 | 20/20 |
| attack cases (73 that produce a database) | 73/73 | 73/73 | 73/73 | 73/73 | 73/73 |
| UVM: chapter-16/16.12--property-interface-uvm, uvm-examples/uvm_vif_config_db | 2/2 | 2/2 | 2/2 | 2/2 | |

With every switch on, the verified binary equals r505b on all 66 grid cases, the 20 probe cases and 70
of the 73 attack cases. The other 3 are the macro-extent cases.

## Attack grid (tests/probe/v11u505repro/atk, residues in cases/)

Generator: gen.py. A case that is not EQUAL on the verified binary lives under cases/. The axes:

- U: every unit, with and without a fraction, underscores, leading zeros, half-up/half-down at the
  precision, under 12 timescales (none, 1ps/1ps, 1ns/1ps, 10ns/1ns, 1s/1ms, 100ms/1us, 1fs/1fs,
  1us/1us, 10us/10us, 100ns/100ps, 1ps/1fs, 1ns/1ns). Also values past 2^63 and 2^64 fs
  (20000s, 18446744073709551616ns, 9223372036854775807fs, 9223372036854775808fs).
- T: timeunit or timeprecision alone, timeunit x/y, both orders, finer and coarser than the
  `timescale; in modules and interfaces.
- F: several `timescale in one file, the directive after a module, child before parent, one child
  under two parents, a module or the directive in an include file, shifted lines, two includes with a
  directive change between them.
- S: nested modules (3 levels), interface in a 10ns module, class in an interface, class properties
  (module class and package class), package function and task called from a module, $unit function and
  parameter, program, generate in an interface, always/final, realtime, ternary/case/arithmetic,
  procedural, gate, net and intra-assignment delays, wait, clocking skews with 1step, tiny second
  fractions, macros (nested arguments, a macro in a package and a module, a module, header, endmodule,
  class or package written by a macro), macromodule, one include in a package and a module.
- P: parameter override and defparam from a 1ps parent into a 1ns child.

Exponents (`1e3ns`) are not legal time literals and were not tested. Each cell gives the check_probe
status (strict head):

| case | what it varies | pristine | r505b | verified |
|---|---|---|---|---|
| F/f_child_before_parent | child module (1ps) defined before its parent (10ns | STRICT_NOTEQUAL value(28) | EQUAL | EQUAL |
| F/f_mod_in_include | a whole module in an include file, timescale in the includer | STRICT_NOTEQUAL value(12) | EQUAL | EQUAL |
| F/f_parent_before_child | parent (10ns) defined before its child (1ps | STRICT_NOTEQUAL value(28) | EQUAL | EQUAL |
| F/f_three_ts_mid | three timescales, module after the second, third after the module | STRICT_NOTEQUAL value(34) | EQUAL | EQUAL |
| F/f_ts_in_include | timescale inside an include file before the module | STRICT_NOTEQUAL value(12) | EQUAL | EQUAL |
| F/f_ts_in_include_mod_in_include | timescale and module both in an include file, lines shifted | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| F/f_two_includes_shift | two included modules, the second after a timescale change in the includer | STRICT_NOTEQUAL value(28) | EQUAL | EQUAL |
| F/f_two_instances | one child (1ps) instantiated twice in two parents (1ns, 100ns | STRICT_NOTEQUAL value(12) | EQUAL | EQUAL |
| F/f_two_ts_two_mods | two timescales in one file, two top modules | STRICT_NOTEQUAL value(28) | EQUAL | EQUAL |
| P/p_defparam | defparam with a time literal from a 1ps parent into a 1ns child | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| P/p_override_child_cmp | child (1ns) compares $time with a parameter overridden by a 1ps parent | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_always_mod | always and final blocks of a 10ns module | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| S/s_class_in_iface | class inside an interface (1ps | STRICT_NOTEQUAL value(20) | EQUAL | EQUAL |
| S/s_class_prop_in_mod | class properties initialised with time literals, class in a 1ps module and in a package | STRICT_NOTEQUAL value(4) | EQUAL | EQUAL |
| S/s_clocking | clocking block skews with time literals and 1step in a 1ps module | EQUAL | EQUAL | EQUAL |
| S/s_delays_1ps | procedural delays, gate delays and net delays in a 1ps module | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_expr_forms | time literals in ternary, arithmetic, case items and $time subtraction (1ps | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| S/s_func_task_mod | function and task of a 1ps module, local time vars assigned procedurally | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| S/s_gen_in_iface | for-generate inside an interface (1ps | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_iface_diff_ts | interface (1ps) instantiated in a 10ns module, both compare | STRICT_NOTEQUAL value(34) | EQUAL | EQUAL |
| S/s_include_twice | one include file expanded in a package function and in a 1ps module function | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_localparam_mod | a module localparam time literal compared in a 1ps module | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_macro_class_in_mod | a class written by a macro inside a 1ps module, and the module text around it | STRICT_NOTEQUAL value(3) | STRICT_NOTEQUAL value(1) | EQUAL |
| S/s_macro_defines_module | a module whose whole text comes from a macro, under 1ps | STRICT_NOTEQUAL value(4) | STRICT_NOTEQUAL value(4) | EQUAL |
| S/s_macro_endmodule | a 1ps module whose endmodule comes from a macro | STRICT_NOTEQUAL value(2) | STRICT_NOTEQUAL value(2) | EQUAL |
| S/s_macro_header | a 1ps module whose header comes from a macro | STRICT_NOTEQUAL value(2) | EQUAL | EQUAL |
| S/s_macro_in_pkg_and_mod | one macro expanded in a package function and in a 1ps module | STRICT_NOTEQUAL value(6) | EQUAL | EQUAL |
| S/s_macro_nested_args | a time literal passed through two macro levels inside a 1ps module | STRICT_NOTEQUAL value(2) | EQUAL | EQUAL |
| S/s_macro_pkg_in_mod_file | a package written by a macro, then a 1ps module | STRICT_NOTEQUAL value(4) | EQUAL | EQUAL |
| S/s_macromodule | macromodule (10ns) and a module (1ps) after it | STRICT_NOTEQUAL value(28) | EQUAL | EQUAL |
| S/s_nested_mod_tu | nested module with its own timeunit inside a 1ps module | STRICT_NOTEQUAL value(30) | EQUAL | EQUAL |
| S/s_nested_three | three nested modules (1ps outer, inner with literals in both | STRICT_NOTEQUAL value(4) | EQUAL | EQUAL |
| S/s_pkg_import_func | package function imported into a 1ps module, called and compared | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_program_in_mod_ts | program (1ps) instantiated in a module | STRICT_NOTEQUAL value(27) | EQUAL | EQUAL |
| S/s_realtime_proc | realtime and time variables assigned procedurally in a 1ps module | STRICT_NOTEQUAL value(6) | EQUAL | EQUAL |
| S/s_task_in_pkg_called_mod | a package task with a delay and a comparison, called from a 1ps module | STRICT_NOTEQUAL value(2) | EQUAL | EQUAL |
| S/s_tiny_s_fraction | second unit with tiny fractions in a 1ps module | STRICT_NOTEQUAL value(12) | EQUAL | EQUAL |
| S/s_unit_func | a $unit function and a $unit-scope comparison | STRICT_NOTEQUAL value(15) | EQUAL | EQUAL |
| S/s_unit_param | a $unit parameter time literal compared in a 1ps module | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| S/s_wait_event | wait and intra-assignment controls with time literals in a 10ns module | STRICT_NOTEQUAL value(2) | EQUAL | EQUAL |
| T/i_tp10ps_tu1ns_none | interface timeprecision 10ps; timeunit 1ns;, top with timeunit 1ns | STRICT_NOTEQUAL value(27) | EQUAL | EQUAL |
| T/i_tp1fs_ts1s1ms | interface timeprecision 1fs; under 1s/1ms | STRICT_NOTEQUAL value(24) | EQUAL | EQUAL |
| T/i_tp1ps_none | interface timeprecision 1ps;, top with timeunit 1ns | STRICT_NOTEQUAL value(27) | EQUAL | EQUAL |
| T/i_tu100ns_div10ns_none | interface timeunit 100ns/10ns;, top with timeunit 1ns | STRICT_NOTEQUAL value(24) | EQUAL | EQUAL |
| T/i_tu100ps_div1ps_ts1ns1ns | interface timeunit 100ps/1ps; under 1ns/1ns | STRICT_NOTEQUAL value(27) | EQUAL | EQUAL |
| T/i_tu10ns_ts1ps1fs | interface timeunit 10ns; under 1ps/1fs | STRICT_NOTEQUAL value(24) | EQUAL | EQUAL |
| T/i_tu10ps_tp1fs_ts1s1ms | interface timeunit 10ps; timeprecision 1fs; under 1s/1ms | STRICT_NOTEQUAL value(27) | EQUAL | EQUAL |
| T/i_tu1ps_ts1ns1fs | interface timeunit 1ps; under 1ns/1fs | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| T/i_tu1us_none | interface timeunit 1us;, top with timeunit 1ns | STRICT_NOTEQUAL value(24) | EQUAL | EQUAL |
| T/t_tp10ps_tu1ns_none | module timeprecision 10ps; timeunit 1ns; | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| T/t_tp1fs_ts1s1ms | module timeprecision 1fs; under 1s/1ms | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| T/t_tp1ps_none | module timeprecision 1ps; | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| T/t_tp_coarser_than_tu | timeunit 1ns with timeprecision 10ns (precision coarser than unit | SLANG_FAIL | SLANG_FAIL | SLANG_FAIL |
| T/t_ts_prec_coarser | timescale 1ns/10ns (precision coarser than unit | SLANG_FAIL | SLANG_FAIL | SLANG_FAIL |
| T/t_tu100ns_div10ns_none | module timeunit 100ns/10ns; | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| T/t_tu100ps_div1ps_ts1ns1ns | module timeunit 100ps/1ps; under 1ns/1ns | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| T/t_tu10ns_ts1ps1fs | module timeunit 10ns; under 1ps/1fs | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| T/t_tu10ps_tp1fs_ts1s1ms | module timeunit 10ps; timeprecision 1fs; under 1s/1ms | STRICT_NOTEQUAL value(18) | EQUAL | EQUAL |
| T/t_tu1ps_ts1ns1fs | module timeunit 1ps; under 1ns/1fs | STRICT_NOTEQUAL value(12) | EQUAL | EQUAL |
| T/t_tu1us_none | module timeunit 1us; | STRICT_NOTEQUAL value(16) | EQUAL | EQUAL |
| U/big_1fs1fs | literals past 64 bits of femtoseconds under 1fs/1fs | STRICT_NOTEQUAL value(8) | EQUAL | EQUAL |
| U/big_1ns1ps | literals past 64 bits of femtoseconds under 1ns/1ps | STRICT_NOTEQUAL value(8) | EQUAL | EQUAL |
| U/big_none | literals past 64 bits of femtoseconds under no timescale | STRICT_NOTEQUAL value(8) | EQUAL | EQUAL |
| U/u_100ms1us | units, fractions, underscores, leading zeros, half rounding under 100ms/1us | STRICT_NOTEQUAL value(48) | EQUAL | EQUAL |
| U/u_100ns100ps | units, fractions, underscores, leading zeros, half rounding under 100ns/100ps | STRICT_NOTEQUAL value(50) | EQUAL | EQUAL |
| U/u_10ns1ns | units, fractions, underscores, leading zeros, half rounding under 10ns/1ns | STRICT_NOTEQUAL value(50) | EQUAL | EQUAL |
| U/u_10us10us | units, fractions, underscores, leading zeros, half rounding under 10us/10us | STRICT_NOTEQUAL value(50) | EQUAL | EQUAL |
| U/u_1fs1fs | units, fractions, underscores, leading zeros, half rounding under 1fs/1fs | STRICT_NOTEQUAL value(58) | EQUAL | EQUAL |
| U/u_1ns1ns | units, fractions, underscores, leading zeros, half rounding under 1ns/1ns | STRICT_NOTEQUAL value(56) | EQUAL | EQUAL |
| U/u_1ns1ps | units, fractions, underscores, leading zeros, half rounding under 1ns/1ps | STRICT_NOTEQUAL value(56) | EQUAL | EQUAL |
| U/u_1ps1fs | units, fractions, underscores, leading zeros, half rounding under 1ps/1fs | STRICT_NOTEQUAL value(52) | EQUAL | EQUAL |
| U/u_1ps1ps | units, fractions, underscores, leading zeros, half rounding under 1ps/1ps | STRICT_NOTEQUAL value(52) | EQUAL | EQUAL |
| U/u_1s1ms | units, fractions, underscores, leading zeros, half rounding under 1s/1ms | STRICT_NOTEQUAL value(48) | EQUAL | EQUAL |
| U/u_1us1us | units, fractions, underscores, leading zeros, half rounding under 1us/1us | STRICT_NOTEQUAL value(50) | EQUAL | EQUAL |
| U/u_none | units, fractions, underscores, leading zeros, half rounding under no timescale | STRICT_NOTEQUAL value(56) | EQUAL | EQUAL |

Tally: 61 STRICT_NOTEQUAL->EQUAL->EQUAL (the law works), 3 STRICT_NOTEQUAL->STRICT_NOTEQUAL->EQUAL
(the fix), 1 EQUAL control (s_clocking: a skew writes no constant), 8 NOT_EQUAL residues on all three
binaries, 2 SLANG_FAIL. The two SLANG_FAIL cases set a precision coarser than the unit, which slang
rejects and which is out of scope. Two more cases were dropped before the grid ran: Surelog raises a
syntax error on an interface nested in a module, and a timeprecision after a module item is illegal.

Multi-file, run by hand (mf/, mfrun.sh; Surelog takes every file in one call, slang-uhdm uses
--single-unit):

| case | content | pristine | verified |
|---|---|---|---|
| mf2 | a.sv `timescale 1ns/1ps; b.sv: a module, then `timescale 1ps/1fs, then a module | CMP_EQUAL strict value(22) | strict equal |
| mf3 | a.sv module then a trailing `timescale 10ps/1fs; b.sv no directive | value(16) | strict equal |
| mf4 | a.sv 100ps/1ps; b.sv a package; c.sv a module, no directive (carried through two files) | value(16) | strict equal |
| mf5 | a.sv 1ps/1fs; b.sv a module with `timeunit 10ns`, precision carried | value(14) | strict equal |

## Residues, ranked (first divergence on the verified binary; every one is the same on the pristine binary)

1. **Elaborated parameter value** (p_override_child_cmp, s_localparam_mod): golden's param_assign
   Rhs has vpiDecompile (`2`, `4000`) and ours has none. This is the implementer's P family (adjustSize).
2. **Folded package parameter in a module expression** (s_pkg_import_func): `$time > PT + 1ns` with
   `parameter time PT = 3ns` in a package under 1ps. Golden: UINT:3 (the package's 1ns default), no
   decompile. Ours: UINT:3000 with vpiDecompile:3000, slang's evaluated value. The time_typespec also
   sits in a different order.
3. **Net and gate delays** (s_delays_1ps): `wire #3ns w`: golden has vpiDecompile `#3` with UINT:3
   (the token, unscaled; the same as the implementer's c06), ours has `#3ns` with UINT:0. `and #(1.5ns)`:
   golden has a vpiDelay constant UINT:1500 (scaled to 1ps), ours has no vpiDelay.
4. **$unit parameter** (s_unit_param): golden UINT:4 vpiConstType 9, ours INT:4 vpiConstType 7 plus a
   decompile; the time_typespec order differs.
5. **defparam** (p_defparam): golden keeps the child's default UINT:2 in the elaborated param_assign
   under `defparam c1.P = 7ns`. Ours writes 7000 with a decompile and a ref_typespec.
6. **Generate scope in an interface** (s_gen_in_iface): golden's named_begin G is missing. This is the
   implementer's G family; golden's values there are 1ns-scaled, consistent with the law.
7. **One include in a package and a module** (s_include_twice): the values are right (3 in the package,
   2500 in the module). Golden folds `2.5ns + 9200s` to 9200000000003 in one listing of the package
   function, and ours keeps the operation.

The 4 uvm-examples rows move value(5) -> depth(1), as the implementer reported. The 5.7.2 row keeps
value(2): a REAL literal with separators, not a time literal.

## Audit

The patch touches src/EmitHelpers.h, ExprEmit.cpp, ParamEmit.cpp, UhdmExporter.cpp, law/LawState.h,
tests/LAWS.md, tests/probe/r11u505repro (30 cases) and tools/probe/r11u505repro. results/*.csv is
untouched. There is no getenv outside LawSwitch.h, no per-pass header and no fenced path.
