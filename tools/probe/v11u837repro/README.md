# Pass 837, verifier (v11u837repro): untyped parameter typespecs, system calls and variables a cont_assign reads, `$bits` of a typedef chain

Base: a scratch commit of the master, the pushed head 305c061bbc of
`dev/slang-v12.3-surelog-v2.3-uhdm-v2.3-uhdm2rtlil-v0.71.5` plus pass 838 as
verified (pins slang v12.3, Surelog/UHDM v2.3, uhdm2rtlil v0.71.5). The
implementer wrote and gated the pass on an older base (passes 835, 836, 831
and 838 came after it); the master moved the patch with `git apply -3`
(no conflict). Direction in every diff: LHS, `<`, golden = Surelog; RHS,
`>` = ours. Cells are judged in four modes (default view, `-elabuhdm` /
`--elabuhdm`, each with and without `--single-unit` on our side); the two
`--single-unit` variants read as their plain modes on every cell.

## Verdict per law

| law | verdict | what changed |
|---|---|---|
| § untypedParamTsFromDefault837 | ACCEPT-WITH-FIX | three breaks fixed: § untypedParamDecimalDefault837v, § untypedParamPlainStrDefault837v, § untypedParamStrDefparam837v |
| § caSysCallUnreducedShares837 | ACCEPT | no break on 169 held-out cells |
| § caConstVarFoldReducibleInit837 | ACCEPT-WITH-FIX | one break fixed: § caConstVarByteTimeAbstains837v |
| § bitsAliasOfAliasKeeps837 | ACCEPT-WITH-FIX | one break and two cells away from golden fixed: § bitsAliasGenScopeAbstains837v, § bitsAliasScopedIfaceAbstains837v, § bitsAliasNdaPkgTargetLoc837v |

No independent second verifier ran beside this one; the pass is verified once.

## 1. The merge on this base

The patch applies with no conflict marker; `git diff HEAD` holds exactly the
implementer's source change (src/EmitHelpers.h, src/ExprEmit.cpp,
src/ModuleEmit.cpp, src/ParamEmit.cpp), and § untypedParamTsFromDefault837's
drain site sits after pass 838's implicit-range arm (§ implicitRangeFoldBareTs838
and its two verifier abstentions set `implicitMP` false first; the law tests
`implicitMP` after them, so an implicit range is pass 838's and the law sees
only a parameter without a range). Nothing had to be repaired.

- The implementer's 56 cells (43 gate cases, 13 evidence cells), four
  modes, on pristine.bin against rebased.bin: 28 cells go to STRICT_EQUAL in
  every mode, 16 (17 in the elaborated view) were equal and stay so, 12 (11)
  stay not equal. PT/p12 (the implementer's residue "an override through a
  macro", head 5) is EQUAL on this base: pass 836 landed the macro
  instance's connections. It moved to tests/probe/r11u837repro/cases/PT/p12
  and its clause is a boundary now.
- `R11U837_OFF=1`, and the four switches set together: 224 of 224 runs are
  the base's bytes.
- Passes 835, 836 and 838 (597 cells: tests and tools of r11u/v11u835,
  836, 838), four modes, rebased.bin against pristine.bin: 2388 runs, one
  cell moved: tools/probe/v11u835repro/cases/S/s06_int_hex_written (below,
  law 3).

The 43 targets, both modes alike, on pristine.bin (the base) and on
verified.bin (keys = object keys only golden has / only ours has, idlist23):

| row | base: verdict, keys | verified.bin: verdict, keys | first difference on the base |
|---|---|---|---|
| slang_issues/issue_1126_request_for_sign_compare_and_useless_v1 | NOT_EQUAL 8/1 rc=4 | NOT_EQUAL 8/1 rc=4 | integer_typespec 11:28 |
| slang_issues/issue_1283_slang_analysis_multiclocked_property_doesn_t | STRICT_NOTEQUAL col 2/2 | same | strict field |
| slang_issues/issue_1705_concatenation_lhs_assignment_loses_signedness_fl | NOT_EQUAL 2/2 | same | struct_var 16:26 |
| slang_issues/issue_1725_clocking_event_control_rejects_iff_condition | STRICT_NOTEQUAL depth 4/0 | same | strict field |
| slang_issues/issue_1759_compat_vcs_allow_default_0_in | NOT_EQUAL 1/5 | same | constant 12:16 |
| slang_issues/issue_1782_slang_fails_nested_token_paste_macro | NOT_EQUAL 22/4 | same | operation 49:27 |
| slang_issues/issue_1883_unexpected_error_when_connecting_packed_struct | NOT_EQUAL 2/4 | same | constant 25:14 |
| slang_issues/issue_2029_conditional_operator_with_matches_is_constant | NOT_EQUAL 13/0 rc=4 | same | operation 11:16 |
| slang_issues/issue_2057_instance_passed_as_an_argument_to | NOT_EQUAL 5/7 | same | decompile |
| slang_issues/issue_329_double_backtick_in_macros | STRICT_NOTEQUAL col 0/0 | same | strict field |
| slang_issues/issue_565_errors_with_module_range_specification_and | NOT_EQUAL 15/32 | same | decompile |
| slang_issues/issue_896_width_port_trunc_not_flagging_for | NOT_EQUAL 0/8 | same | constant 17:18 |
| slang_issues/issue_995_struct_when_translating_stuct_expression_and | NOT_EQUAL 7/0 | same | begin 8:15 |
| sv_elab_issues/issue_179_support_implication_operator_in_always_block | NOT_EQUAL 6/0 | STRICT_EQUAL 0/0 | constant 12:18 |
| sv_elab_issues/issue_191_release_builds_fail_test_regress_sv_r26 | NOT_EQUAL 6/2 | same | ref_obj NorthIdx 36:33 |
| sv_elab_issues/issue_196_unroll_limit_exhausted_on_constant_function | NOT_EQUAL 2/28 | same | constant 15:43 |
| sv_elab_issues/issue_259_abort_in_variables_cc_123 | NOT_EQUAL 6/2 | same | ref_obj NorthIdx 34:33 |
| sv_elab_issues/issue_70_feature_unimplemented_xor_x_n_1 | NOT_EQUAL 3/1 | same | operation 11:11 |
| sv_elab_issues/issue_78_width_cast_of_expression_not_propagating_v0 | NOT_EQUAL 1/2 | same | int_typespec 7:5 |
| sv_tests/22.5.1--define_expansion_1 | NOT_EQUAL 4/4 | STRICT_EQUAL 0/0 | int_typespec 13:19 |
| sv_tests/22.5.1--define_expansion_10 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:38 |
| sv_tests/22.5.1--define_expansion_14 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:57 |
| sv_tests/22.5.1--define_expansion_15 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:57 |
| sv_tests/22.5.1--define_expansion_16 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:57 |
| sv_tests/22.5.1--define_expansion_17 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:57 |
| sv_tests/22.5.1--define_expansion_2 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:19 |
| sv_tests/22.5.1--define_expansion_3 | NOT_EQUAL 2/2 | STRICT_EQUAL 0/0 | int_typespec 13:38 |
| sv_tests/cast_op | STRICT_NOTEQUAL type 0/3 | STRICT_EQUAL 0/0 | strict field |
| sv_tests/debug-directives | NOT_EQUAL 0/1 | same | constant 13:20 (a `__FILE__` path) |
| sv_tests/isunbounded_function | STRICT_NOTEQUAL type 0/6 | STRICT_EQUAL 0/0 | strict field |
| sv_tests/isunknown_function | STRICT_NOTEQUAL type 0/28 | STRICT_NOTEQUAL type 0/16 | strict field |
| sv_tests/parameter_range | NOT_EQUAL 1/3 | same | constant (a `$bits` in a range) |
| sv_tests/preproc_test_8 | STRICT_NOTEQUAL endcol 0/0 | same | strict field |
| sv_tests/rtoi_function | STRICT_NOTEQUAL type 1/4 | STRICT_EQUAL 1/1 (key noise) | strict field |
| sv_tests/typedef_test_14 | NOT_EQUAL 3/1 | STRICT_EQUAL 0/0 | sys_func_call $bits 14:18 |
| sv_tests/typedef_test_8 | NOT_EQUAL 3/1 | STRICT_EQUAL 0/0 | sys_func_call $bits 11:18 |
| sv_tests/typedef_test_9 | NOT_EQUAL 5/1 | STRICT_EQUAL 2/0 (key noise) | sys_func_call $bits 14:18 |
| sv_tests/unpacked-structures-members-default-value | STRICT_NOTEQUAL type 4/2 | same | strict field |
| yosys_issues/issue_3773_yosys_synthesis_breaks_cpu_functionality_v2 | NOT_EQUAL 0/1 | same | decompile |
| yosys_issues/issue_4151_yosys_optimization_alters_circuit_functionality_h0 | NOT_EQUAL 2/2 | same | logic_typespec 26:10 |
| yosys_issues/issue_50_bram_initialization | NOT_EQUAL 35/81 | same | constant 467:32 |
| yosys_issues/issue_5533_read_verilog_doesn_t_support_imports_h0 | STRICT_NOTEQUAL name 1/3 | same | strict field |
| yosys_issues/issue_5533_read_verilog_doesn_t_support_imports_h1 | STRICT_NOTEQUAL name 1/3 | same | strict field |

15 tests (30 rows) convert on this base, not 7: the eight
define_expansion rows convert because pass 836 is in the base (their rest
was the macro instance's HighConn). rebased.bin and verified.bin read the
same on all 86 rows. Outside the 43: sv_tests/array_queries_multi_dim
converts too (STRICT_NOTEQUAL type on pristine.bin, STRICT_EQUAL in both
modes on rebased.bin and verified.bin; pass 835's range-query laws are in
the base).

## 2. Generality, the held-out grid

Grids (generators under the cases' directories are not kept; every cell is
under tools/probe/v11u837repro/cases/, the equal ones copied to
tests/probe/v11u837repro/cases/ with a LAW file):

| grid | axes | cells |
|---|---|---|
| PD | the default (decimal, sized, unsized based, `'1`, string, real, negative, signed sized, `2+3`, another parameter, `$clog2(8)`, a concatenation, a parenthesized string, none) against the override (none, int, string, real, wider, narrower, a long string) | 97 |
| PP | the override's place (positional, defparam, parent parameter, parent localparam, macro, two levels, a body parameter, two instances, no read, a process read, interface, program, class, generate-for, generate-if, genvar, package, localparam of the parameter), with `signed` and a range on the untyped parameter, an implicit range with a wider override | 41 |
| SG | 37 system calls (on and off ExprEval's list, math, conversion, bit-vector, array queries, `$random`, `$time`, `$test$plusargs`, nested calls, a real cast) with a constant, a parameter and a variable argument, a child instantiated twice, a generate-for, a net declaration assignment | 169 |
| CW, CI, CR, CP, CK | the writer (none, always_ff, always_comb, initial, task, function output, force, `++`, a hierarchical write) by the kind (int, integer, shortint, longint, byte, time, logic, bit, packed struct); 14 initializer forms; 6 read sites; package, `$unit`, interface, generate-for, generate-if, unpacked element, real, a child twice | 116 |
| BG | `$bits` of one, two, three aliases, packed and unpacked dimensions at each level, struct, enum, int, forward typedef, package chain, a chain onto a package typedef, onto a class typedef, type parameters (default, override), read in a cont_assign, a localparam, a range, a process, a function, an operation, a net declaration; twice instantiated, generate-for, interface, in-module chain | 109 |

What every template has in common and the cell that flips it: one top
module (flipped by the twice-instantiated and two-level cells), a 32- or
64-bit output port (PD/PP 64, SG/CV 32; CK/ini_byte_s 8), the read whole
on a cont_assign (flipped by CR and BG read sites), `$unit` declarations
(flipped by pkg, cls, in-module chains), a single file (not flipped: the
grids are single-file cells).

### § untypedParamTsFromDefault837 (law 1)

Golden types an untyped parameter from its WRITTEN DEFAULT in all 97 PD
cells: string default string_typespec, real default real_typespec,
decimal default int_typespec spanning the declaration, any other default
(sized, based, `'1`, negative, an expression, a call, a reference, a
concatenation) no typespec of its own; the override never changes it. The
base types from the override in 19 PD cells (dec_real, dec_str, dec_lstr,
pstr_int/nar/wide/real, real_int/nar/wide/str/lstr, str_real,
ub_int/nar/wide/str/lstr/real). The law writes the string/int decision only
(the real and the "no typespec" kinds are other code): it converts 4 PD
cells and 22 PP cells and moves pstr_nar, pstr_wide, str_nar, str_wide
toward golden.

Breaks found and fixed (each cell further from golden than the base, an
object neither golden nor the base has):
- PD real_str, real_lstr (default 1.5, override a string): golden
  real_typespec, base string_typespec, the law a located int_typespec.
  PD ub_str, ub_lstr (`'h1F`): golden no typespec, the law int_typespec.
  § untypedParamDecimalDefault837v: of the non-string defaults only an
  unsized decimal literal takes the law's int arm; any other abstains.
- PP sgn_si (`parameter signed Q = "A"` overridden by 5): golden
  int_typespec, signed, spanning the keyword; the law gave the elaborated
  copy a string_typespec. § untypedParamPlainStrDefault837v: the string
  arm requires an implicit type with no signing and no range.
- PP defp_si (a defparam sets the string parameter to 5): slang marks no
  defparam as an override, so the drain's UINT fold took the bare-vector
  arm after the law left the int shortcut: a bare logic_typespec [7:0]
  golden and the base lack. § untypedParamStrDefparam837v: a string
  default's copy never takes the bare-vector arm (gn 6 to 2; the rest,
  vpiSize 64 against 8, is the base's).

Pass 838 at the same shortcut: an implicit range is § implicitRangeFoldBareTs838's
(it clears `implicitMP` before the law reads it); PP rng_ds (`[7:0] Q =
102` overridden by "B") converts, PP rng_wide (a wider override) is equal
on both binaries, PP rng_si stays the base's (a residue: golden int_typespec
with the range).

The rule is written twice in the exporter: the base's
`declaredStringLiteralParam` (makeParamTs, no law name, "ParamFile") reads
the declared default for the string case, and the law now decides the same
question first; with the law on it is reached only where the law abstains
(no default, a signed or ranged string default, a non-decimal non-string
default). The drain's `implicitMP` int shortcut is the second site of the
same rule. No earlier law of makeParamTs is contradicted on the grids (the
neighbour run below).

Residues (wrong on base and verified alike): the overridden parameter's
typespec for real and non-decimal defaults (PD real_int, ub_int, dec_real,
str_real and the rest of the 19), class, package and interface parameters
(PP cls_*, pkg_*, intf_si), a parent localparam or parameter as the
override (PP plp_ds, ppar_ds: the implementer's p10, a gap of the same rule:
the param_assign Rhs is the parent's), PP two_ds.

### § caSysCallUnreducedShares837 (law 2)

The predicate is a list of nine names (`$bits $size $high $low $left
$right $clog2 $signed $unsigned`, ExprEval::reduceExpr's arms) plus a real
cast. Golden on SG: every name on the list folds to a fresh cell (clog2,
bits, size, high, low, left, right equal on both binaries); every name off
the list that slang accepts as a whole right side shares the definition's
cell: rtoi, itor, realtobits, countones, onehot, onehot0, isunknown,
countbits, ln, sqrt, pow, floor, ceil, isunbounded, plusargs, and the
argument-less random, urandom, time, stime, increment, dimensions,
unpacked_dimensions (the last seven equal on both binaries). 36 cells
convert in each mode, 0 break. Gaps (wrong on both): the generate-for
cells of every call (the base's generate scope, another mechanism), the
net declaration assignments of castreal, clog2cnt, isunbounded and signed,
the parameter-argument cells (`$countones(P)` and the like, CMP_FAIL to
STRICT_NOTEQUAL: the rest is the elaborated param_assign constant's
typespec), signed_c, unsigned_c. The implementer's residues s05 (select
Lhs), s06 (net declaration), s08 (generate), s10 (interface) are gaps; s07
(an unsized literal) is a boundary golden shows (DetectUnsizedConstant
clones the cell).

### § caConstVarFoldReducibleInit837 (law 3)

The removed guard ("only fold if never written") was not golden's: golden
folds `assign o = a;` of a written `int`, `integer`, `shortint` and
`longint` for every writer of CW and CK (always_ff, always_comb, initial,
task, function output, force; a hierarchical write from another module is
equal on both binaries): CW/none_int against CW/aff_int, both folded in
golden.

Break found and fixed: a `byte` (CW aff_byte, acomb_byte, ini_byte,
force_byte, fout_byte: equal on the base, CMP_FAIL with the law) and a
`time` (CK aff_time, ini_time, further from golden): golden never folds
those two kinds, written or not (the base's fold of a never-written byte
and time is its own gap, CW none_byte, CK none_time).
§ caConstVarByteTimeAbstains837v.

Held otherwise (named): with a written variable the law now gives the
never-written variable's output, and where that output is the base's
residue the written cell takes it too: CI hex_aff, ub_aff, fill_aff,
par_aff, casti_aff, cat_aff, clog_aff, sgn_aff, and
tools/probe/v11u835repro/cases/S/s06_int_hex_written. Golden folds there
(a constant at the elaborated cont_assign: the variable's own initializer
object, adjusted at the left side); ours is a fresh constant at the same
line with the base's never-written encoding (UINT size 32 against HEX size
4 for `8'h3`). placed.py counts one object per cell there (the fresh
constant, golden's printed by reference), in both views. The elaborated
dump lines grow (s06: 25 to 36), the definition view shrinks (16 to 10).
These are the base's never-written residue (pass 835's S/s01 family), not
an object golden lacks.

Read sites: whole (CR whole_aff converts), inside an operation, a port, a
select, a conditional, a process: equal or unchanged on both binaries.
Places: package, `$unit` (CP unit_aff converts), interface, unpacked
element, real, generate (unchanged).

### § bitsAliasOfAliasKeeps837 (law 4)

Golden keeps `$bits(t)` in the definition view for every chain shape of
BG (two and three aliases, a vector, a struct, an enum, an int, a forward
typedef, a chain read through packed or unpacked dimensions, a chain onto a
package typedef) at every read site but the range, and folds the
elaborated cell to a loc-less constant; a one-level typedef folds
(BG one_*). 55 BG cells convert in each mode. The type-parameter
abstention is a boundary golden shows: BG/tp_def (`parameter type T = t1`,
`$bits(T)`: golden folds) against BG/two_ca (`$bits(t1)`: golden keeps);
the six cells of the first gate (r11u57 e3_shadow57, r11v53 x1, x9, x10,
x11, x15) give the base's bytes in all 24 runs.

Breaks found and fixed:
- BG gen_two (the chain read in a generate-for): golden's gen_scope cells
  fold loc-less, the law kept the call there (SNE to CMP_FAIL).
  § bitsAliasGenScopeAbstains837v.
- BG intf_two (the chain read in an interface): golden keeps the call with
  another typespec and folds the elaborated interface's cell, the law
  dropped that cell (removed two golden objects). BG pkg_ca, pkg_proc
  (`$bits(pk::t1)`): golden keeps the call with the argument named
  `pk::t1`, the law named it `t1`. § bitsAliasScopedIfaceAbstains837v.
- BG pkgx_net (`typedef pk::t0 t1; wire [31:0] nw = $bits(t1);`, equal on
  the base): golden's elaborated net-declaration fold keeps its location
  when the chain's target is a package's (or a class's, cls_net) typedef;
  onto a `$unit` typedef it is loc-less (twovec_net).
  § bitsAliasNdaPkgTargetLoc837v.

Residues: the range site (BG *_rng, the implementer's parameter_range and
issue_1883: TypeEmit's site, not reached), pk2/pk3 (`typedef t0 [1:0] t1`:
the typedef's own packed_array typespec, the implementer's a06), in-module
chains (a03), the class chain (cls_*), one_func.

## 3. The six regressions of the first gate

r11u57 e3_shadow57 and r11v53 x1, x9, x10, x11, x15: STRICT_EQUAL and the
base's bytes in all four modes on verified.bin. The abstention is the
boundary BG/tp_def against BG/two_ca above, not a carve-out.

## 4. Objects by place

tools/probe/v11u828repro/bin/placed.py on every cell whose two databases
differ, all grids (589 cells, four modes) and the moved rows: objects added
past golden 0 and golden objects removed 0 on every cell except the nine
named under law 3 (one fresh constant each, held otherwise). Before the
fixes: CW *_byte 3 (definition) and 1 (elaborated) each, BG gen_two 6,
intf_two 2 removed, pkg_* 1 to 2, pkgx_net and cls_net 1.

## 5. The movers nobody predicted

Each read against its own golden (default and elaborated view):

| case | base | verified | by place |
|---|---|---|---|
| r11u140repro/sca/s14_increment, s15_dimensions | STRICT_NOTEQUAL type / CMP_FAIL | STRICT_EQUAL | onlyO 3 to 0, onlyG 4 to 0 |
| r11u256repro/cases/B/b03_unary_sys | STRICT_NOTEQUAL fullname | STRICT_EQUAL | onlyO 9 to 0 |
| r11u428repro/cases/SC/sc08 | STRICT_NOTEQUAL type / CMP_FAIL | STRICT_EQUAL | onlyO 3 to 0 |
| v11u268repro/cases/VM/vm12_two_instances_elab | STRICT_NOTEQUAL fullname / type | STRICT_EQUAL | onlyO 18 to 0 |
| v11u405repro/cases/VU/vu02, v11u428repro/cases/VS/vs13, vs16 | STRICT_NOTEQUAL type / CMP_FAIL | STRICT_EQUAL | onlyO 3 to 0 |
| r11u266repro/cases/A/a30_sysfunc_arg | STRICT_NOTEQUAL name / CMP_FAIL | STRICT_NOTEQUAL name both | onlyG 3 to 0, onlyO 1 to 0 |
| r11u143verify/cases/p139_ca/ca15_countones_param | STRICT_NOTEQUAL file / CMP_FAIL | STRICT_NOTEQUAL file both | onlyG 3 to 0 |
| uhdm2rtlil sv_tests/array_queries_multi_dim | STRICT_NOTEQUAL type | STRICT_EQUAL both modes | converts on this base |

All are law 2's whole-Rhs system calls (`$increment`, `$dimensions`,
`$countones`, `$onehot`, `$isunknown`) and move toward golden only.

## 6. The neighbours

The functions the four laws edit (makeParamTs, the drain of
emitTopPorts, emitContAssigns, srlgBitsFoldArg, the `$bits` fold of
emitExpr) hold laws of 173 passes. Their tools/probe directories (296
directories with cases, plus r11u836 and v11u836: 7823 cells) ran on
pristine.bin and verified.bin, default and elaborated view: 15646 runs,
no exit status differs and none is a crash. 12 cells move (the rest of the
117 byte differences are cells our binary rejects in both builds, no
database written): r11u51 a1_bits_argkind, r11u53 w1_bits_argkind and
w3_typedef_view convert; v11u585 BS/b13_child and b14_child_packed convert
in the default view; r11u405 UB/ub03, r11u428 SC/sc15, r11u643 BT/b03_alias
and b05_vec_of_tp, r11v53 x5_typedef_of_tp, v11u500 a22_typedef_over_tp,
v11u608 c23_bits_typedef move toward golden. By place: nothing added past
golden, nothing of golden's removed, on all 12. Cells right before and
wrong after: 0. The tests/probe directories of the same passes are the
gate's probe stage (below).

## 7. The master's held-out cells y01 to y06

verified.bin gives rebased.bin's bytes on all six (both views). y01, y02,
y03 are the base's bytes (not equal: macros as values, typedef and strict
fields, other mechanisms). y04 (untyped parameters): CMP_FAIL both, dump
distance 294 to 288 (default), 1216 to 1210 (elaborated), nothing added or
removed by place. y05 (variables with initializers): 164 to 146, 382 to
385 (the v_ff and v_wr folds take the never-written encoding, law 3's
named residue); by place onlyG 11 to 8 and onlyO 6 to 6 (default), 9 to 8
and 7 to 6 (elaborated), nothing added past golden. y06 (`$bits` of chains
and system calls): 879 to 733, 1112 to 958; onlyG 51 to 29, onlyO 31 to 16.

## Switch-off identity

`R11V837_OFF=1` on verified.bin gives rebased.bin's (the implementer's)
bytes, `R11U837_OFF=1` gives pristine.bin's, on all 589 grid cells in both
views (1174 of 1174 compiled runs; two cells slang rejects were removed).

## Surelog

No Surelog bug found. Surelog stayed under its limits on every cell of
the grids (no SURELOG_FAIL); 11 neighbour cells read SURELOG_FAIL in the
cell runner (tools/probe cells of earlier passes, known: r37_hugeloop,
cp24_time_1step, w17_ifaceinnerdecl, l24_null, MA m09 m11 o01 o07, S7 s01,
vk12_static_var_task, w12_delay); none of them differs in bytes between
the two binaries.

## Prediction for the gate (written before it ran)

- probe: regressions 0; conversions 8 (r11u140 s14 and s15, r11u256 b03,
  r11u428 sc08, v11u268 vm12, v11u405 vu02, v11u428 vs13 and vs16);
  possibly a CHANGE line for r11u143verify ca15 and r11u266 a30; fresh
  cases 125 (pass 838) + 44 (r11u837) + 71 (v11u837) = 240.
- surelog: regressions 0, no mover.
- uhdm2rtlil: regressions 0; conversions 8 of pass 838 and 32 of this pass
  (issue_179, define_expansion 1, 2, 3, 10, 14, 15, 16, 17, cast_op,
  isunbounded_function, rtoi_function, typedef_test_8, 9, 14,
  array_queries_multi_dim, each in both modes).
- svtests: regressions 0, no mover predicted.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
verified.bin (the tree's build), after `scripts/law_index.py` and its
`--check`: exit status 0.

- probe: `regressions=0 conversions=8 changes=1 only-fresh=240
  only-committed=0`. The eight conversions are the eight predicted; the
  change is r11u143verify/cases/p139_ca/ca15_countones_param
  (STRICT_NOTEQUAL file 5 to file 4, toward golden, predicted as possible);
  r11u266 a30 reads its baseline status. Every fresh case is EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=40 changes=0`: pass 838's 8
  (issue_1121, issue_1169, issue_2017, localparam_logic) and this pass's 32
  as predicted.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1952).

The prediction held on every stage.

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of the
head with pass 838 landed: 159 rows moved.

- 115 ONLY_SWEEP: this pass's own cases (44 r11u837, 71 v11u837).
- 10 probe rows: r11u140 s14 and s15, r11u256 b03, r11u428 sc08, v11u268
  vm12, v11u405 vu02, v11u428 vs13 and vs16 (convert), r11u143verify ca15
  and r11u266 a30 (toward golden). Each one was read against its golden
  above (section 5).
- 34 uhdm2rtlil rows: the 16 converting tests in both modes, and
  sv_tests/isunknown_function in both modes (STRICT_NOTEQUAL type, keys
  0/28 to 0/16, toward golden).
- 2 RAW_STRICT_EQUAL, which do not count as movers.
  - svtests tnoc: the canonical walk overflows on it, and every earlier
    scan lists it the same way.
  - r11u123canon/arms/t07_nested_struct_dag16: the canonical walk
    overflows, and the bytes differ from the control by the worktree's
    case path only. pristine.bin and verified.bin write byte-identical
    databases for it in both views.

No row outside the pass's own targets moved away from golden.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which holds pass 827 and the
correction of the gate's coverage beside the verifier's base (the merge
was clean, and the four sources and the 778 new files read as in the
verifier's tree). The tree's build is the landing binary. Base binary:
the head's build.

- 214 held-out cells of earlier landings (212 with a golden in the
  elaborated view) keep the base's bytes in both views.
- The master's six cells written before the report was read
  (`landing/z01` to `z06`): z01 to z03 keep the base's bytes (not
  reached). z04 (untyped parameters against overrides), z05 (variables
  with initializers) and z06 (`$bits` of typedef chains, whole
  right-hand system calls) are not equal before or after and move toward
  golden: by reached keys 4 to 2, 30 to 27 and 160 to 123 in the
  definition view, 4 to 2, 31 to 27 and 161 to 123 in the elaborated
  view. By place nothing is added past golden.
- The pass's 665 cells in four views (the two views, each also as a
  single compilation unit, which reads as its view in every cell). The
  115 gate cases read STRICT_EQUAL: 83 that were not equal on the base
  and 32 that keep their bytes. Of the 550 evidence cells, in the
  definition view 137 become equal, 3 pass uhdm-cmp and stop at the
  strict comparator, 51 others move, 356 keep their bytes, and 3 that
  were equal stay equal with other bytes (`SG/clog2cnt_v`,
  `SG/countbits_v`, `SG/plusargs_c`: the base listed the continuous
  assignment a second time in a place no comparator reads, the dump is
  golden's now). In the elaborated view 137 become equal, 12 stop at the
  strict comparator, 42 others move, the same 3 stay equal with other
  bytes and 356 keep their bytes. No cell
  that was equal is not equal after. No run dies.
- By reached object keys, over the two views of every cell: 549 nearer
  to golden, 781 the same, 0 further.
- A reached key above golden's and the base's count stands in 10 cells.
  In `CI/casti_aff`, `cat_aff`, `clog_aff`, `expr_aff`, `neg_aff` and
  `sgn_aff` it is one constant under the continuous assignment: golden
  folds the variable there too and writes the constant in another
  encoding (the verifier's residue of the never-written variable). The
  cells are nearer by keys (3 to 2, 5 to 4, 7 to 6) and their elaborated
  dump is longer. In `PD/pstr_nar`, `pstr_wide`, `str_nar` and
  `str_wide` it is a `string_typespec` under a `ref_typespec`: by place
  nothing is added past golden and nothing golden has is removed.

### The landing gate

The full gate of five stages on the build of the tree (exit 0), against
the baselines the correction of the gate's coverage recorded on the
head. It is also the first sweep that reads those baselines again:

- probe: `regressions=0 conversions=8 changes=1 only-fresh=115
  only-committed=0`, as the verifier's gate read them (the 8 cases of
  earlier passes, `r11u143verify` ca15 toward golden, the pass's 115
  cases).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`: every one of the 12792 rows reads its recorded
  status, the batch rows among them, which the verifier's gate did not
  hold.
- uhdm2rtlil: `regressions=0 conversions=32 changes=0`: the 16 tests of
  the verifier's list in both modes.
- downstream: `regressions=0`: sv_elab_issues issue_179 from
  STATUS_DIFF and sv_tests cast_op from EQUIVALENT to IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`.

The content scan against the sweep of the head: the 32 converted rows,
the 8 probe conversions, the pass's 115 cases, and the rows that stay
open and move: `r11u143verify` ca15, `r11u266repro` a30 and sv_tests
isunknown_function (both modes), which the verifier read against their
goldens, and one batch row of the Surelog suite,
`Verilator/t_bitsel_struct2.v`: `$bits` of a typedef of a typedef keeps
its call as golden's does. By place it holds 25 objects only golden has
before and 21 after, 11 only ours before and 9 after, none added past
golden and none golden has removed.
