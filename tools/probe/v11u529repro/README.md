# v11u529 — verification of pass 529 (r11u529)

Adversarial verifier of r11u529 (six laws, R11U529_OFF drops the pass). The
implementer measured on c9d570ba6. This verifier rebased the patch onto
**65303aebf** (passes 527 and 528 landed; the one conflict, the tail of
src/law/LawState.h, keeps both records) and added the three verifier fixes
below. Direction in every note: golden = Surelog v1.88, ours = slang-uhdm.

## Verdict: ACCEPT-WITH-FIX

| | |
|---|---|
| reproduced | every cell of the implementer's 43-case grid (36 tests/probe cases EQUAL; h06, h07 STRICT_NOTEQUAL fullname(1); h05, t09, u15, u16, u21 NOT_EQUAL; the downstream verdicts as claimed) on the implementer's binary at c9d570ba6 and on the final binary at 65303aebf |
| break found | HQ/hq01, an unpacked-array parameter overridden by a STRUCTURED pattern (`#(.P('{0: 5, 1: 6}))`, `'{default: 7}`) that the child reads by an element select (`assign a = P[0]`): downstream EQUIVALENT on the pristine binary, **DIVERGENT** on the implementer's |
| fixed (R11V529_OVTAGSEL_OFF) | the break: Surelog keeps the definition's shared bit_select there (no reduce); ours folded it per instance |
| narrowed / widened (R11V529_UNSZVALID_OFF) | § caUnsizedBasedLitLhsWidth529 and § ndaUnsizedBasedLitNetWidth529 resize exactly when UHDM's get_value reads a value: a literal past 64 bits abstains (ua02 `'h1_0000_0000_0000_0000`, the implementer's binary wrote size 70 where the pristine one and golden keep -1); a hex / octal literal whose LEADING digit is valid resizes even with a later x/z (ua04 `'h8000000x`, `'o7z`, golden 40); a binary literal with an x/z digit abstains (ua18, ua19 `'b1z`: golden takes the all-ones mask arm); an unsigned net-declaration binary literal worth other than 1 resizes (ua13 `wire [39:0] ib = 'b1010`, golden 40) |
| widened (R11V529_TDALIAS_OFF) | § tdArrLocalBareVar529: a typedef OF a typedef (`typedef a_t b_t; b_t x;`) is the `ref_var` over the listing object (golden TB tb09), not the bare array_var |
| switch-off identity | 128 of 128 databases: R11U529_OFF = the five R11U529_*_OFF together = the pristine 65303aebf binary's bytes; R11V529_OFF = the implementer's binary's bytes (table below) |
| full gate at 65303aebf | 0 rows moved away from the master's 65303aebf control on any stage (table below) |

## The fixes

| fix | switch | site | Surelog | rule |
|---|---|---|---|---|
| § ovUnpackedArrActualTree529, structured override select | R11V529_OVTAGSEL_OFF (and the law's switches) | src/ModuleEmit.cpp, emitContAssigns (`skipGeneralFold` before the general fold) | [UhdmWriter.cpp:2280](../../../third_party/Surelog/src/DesignCompile/UhdmWriter.cpp#L2280) (the reduce leg needs a constant; a select of a tagged-pattern param tree does not reduce) | an element select of an unpacked-array parameter whose instance override is a StructuredAssignmentPattern keeps the definition's shared Rhs; golden HQ hq01 o1 and o2 list the def's bit_select cont_assigns, and the plugin reads the value off the param_assign tree the law now writes (downstream IDENTICAL). A positional override (hq06) still folds. |
| § caUnsizedBasedLitLhsWidth529 / § ndaUnsizedBasedLitNetWidth529, value rule | R11V529_UNSZVALID_OFF | src/ModuleEmit.cpp, `unszLitHasValue529` and both law sites | [CompileHelper.cpp:4455](../../../third_party/Surelog/src/DesignCompile/CompileHelper.cpp#L4455) (`get_value`, then `if (!invalidValue)` at :4457), [ExprEval.cpp:2180](../../../third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp#L2180) (HEX arm), [NumUtils.h:56](../../../third_party/Surelog/third_party/UHDM/templates/NumUtils.h#L56) (`strToInt`: std::from_chars reads a valid prefix, fails on no digit or on a value past uint64) | resize iff the digits after the base have a valid leading prefix that fits in 64 bits; binary with x/z abstains; at a net declaration an unsigned binary literal not worth 1 resizes too |
| § tdArrLocalBareVar529, typedef of a typedef | R11V529_TDALIAS_OFF | src/TaskFuncEmit.cpp and src/StmtEmit.cpp (the ref_var arm) | the same compileVariable typedef arm the law cites: the alias resolves to the shared listing object | `typedef a_t b_t; b_t x;` in a function, task or block is a `ref_var` bound to the listing object b_t (golden TB tb09 `ref_var (work@top.f.x)` -> `array_typespec (b_t)`) |

Every fix sits inside a `lawOn(529, ...)` guard, so R11U529_OFF drops it with the law.

## Attack grid

45 new cases. Columns: pristine 65303aebf / the implementer's binary
(c9d570ba6) / the final binary (65303aebf). Each column gives the
scripts/check_probe.py status (NE = NOT_EQUAL, STRICT_NE = STRICT_NOTEQUAL),
the dump-diff lines DD, and the downstream verdict of the uhdm2rtlil plugin
(the downstream harness's `one()` on each case, `-sv dut.sv`). On the final
binary no cell moves away from pristine on either axis.

| case | pristine 65303aebf | implementer c9d570ba6 | final 65303aebf | home |
|---|---|---|---|---|
| HQ/hq01 | NE DD341 EQUIVALENT | NE DD113 DIVERGENT | NE DD145 IDENTICAL | tools/probe/v11u529repro/cases/HQ/hq01 |
| HQ/hq02 | NE DD247 EQUIVALENT | NE DD176 EQUIVALENT | NE DD176 EQUIVALENT | tools/probe/v11u529repro/cases/HQ/hq02 |
| HQ/hq03 | NE DD80 DIVERGENT | NE DD80 DIVERGENT | NE DD80 DIVERGENT | tools/probe/v11u529repro/cases/HQ/hq03 |
| HQ/hq04 | NE DD153 EQUIVALENT | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/HQ/hq04 |
| HQ/hq05 | NE DD380 EQUIVALENT | NE DD50 IDENTICAL | NE DD50 IDENTICAL | tools/probe/v11u529repro/cases/HQ/hq05 |
| HQ/hq06 | NE DD228 DIVERGENT | EQUAL DD8 IDENTICAL | EQUAL DD8 IDENTICAL | tests/probe/v11u529repro/cases/HQ/hq06 |
| HQ/hq07 | NE DD270 EQUIVALENT | NE DD235 EQUIVALENT | NE DD235 EQUIVALENT | tools/probe/v11u529repro/cases/HQ/hq07 |
| HQ/hq08 | NE DD245 EQUIVALENT | NE DD111 EQUIVALENT | NE DD111 EQUIVALENT | tools/probe/v11u529repro/cases/HQ/hq08 |
| HQ/hq09 | NE DD150 EQUIVALENT | NE DD150 EQUIVALENT | NE DD150 EQUIVALENT | tools/probe/v11u529repro/cases/HQ/hq09 |
| HQ/hq10 | NE DD155 EQUIVALENT | STRICT_NE DD60 IDENTICAL | STRICT_NE DD60 IDENTICAL | tools/probe/v11u529repro/cases/HQ/hq10 |
| TB/tb01 | NE DD118 EQUIVALENT | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb01 |
| TB/tb02 | NE DD118 EQUIVALENT | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb02 |
| TB/tb03 | NE DD79 DIVERGENT | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb03 |
| TB/tb04 | NE DD186 STATUS_DIFF | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb04 |
| TB/tb05 | NE DD80 EQUIVALENT | NE DD80 EQUIVALENT | NE DD80 EQUIVALENT | tools/probe/v11u529repro/cases/TB/tb05 |
| TB/tb06 | NE DD183 EQUIVALENT | EQUAL DD56 IDENTICAL | EQUAL DD56 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb06 |
| TB/tb07 | NE DD171 EQUIVALENT | EQUAL DD4 IDENTICAL | EQUAL DD4 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb07 |
| TB/tb08 | NE DD152 STATUS_DIFF | EQUAL DD4 IDENTICAL | EQUAL DD4 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb08 |
| TB/tb09 | NE DD91 EQUIVALENT | NE DD101 IDENTICAL | NE DD59 IDENTICAL | tools/probe/v11u529repro/cases/TB/tb09 |
| TB/tb10 | NE DD206 EQUIVALENT | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb10 |
| TB/tb11 | NE DD78 STATUS_DIFF | EQUAL DD46 IDENTICAL | EQUAL DD46 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb11 |
| TB/tb12 | NE DD409 DIVERGENT | EQUAL DD296 IDENTICAL | EQUAL DD296 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb12 |
| TB/tb13 | NE DD480 IDENTICAL | EQUAL DD104 IDENTICAL | EQUAL DD104 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb13 |
| TB/tb14 | NE DD118 STATUS_DIFF | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb14 |
| TB/tb15 | NE DD251 DIVERGENT | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/TB/tb15 |
| TB/tb16 | NE DD174 EQUIVALENT | not run | NE DD116 IDENTICAL | tools/probe/v11u529repro/cases/TB/tb16 |
| UA/ua01 | NE DD12 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua01 |
| UA/ua02 | NE DD8 IDENTICAL | NE DD2 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua02 |
| UA/ua03 | NE DD16 DIVERGENT | EQUAL DD2 IDENTICAL | EQUAL DD2 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua03 |
| UA/ua04 | NE DD6 IDENTICAL | NE DD4 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua04 |
| UA/ua05 | NE DD14 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua05 |
| UA/ua06 | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua06 |
| UA/ua07 | EQUAL DD126 IDENTICAL | EQUAL DD126 IDENTICAL | EQUAL DD126 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua07 |
| UA/ua08 | NE DD46 IDENTICAL | NE DD46 IDENTICAL | NE DD46 IDENTICAL | tools/probe/v11u529repro/cases/UA/ua08 |
| UA/ua09 | NE DD148 DIVERGENT | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua09 |
| UA/ua10 | NE DD24 DIVERGENT | NE DD24 DIVERGENT | NE DD24 DIVERGENT | tools/probe/v11u529repro/cases/UA/ua10 |
| UA/ua11 | NE DD89 DIVERGENT | NE DD89 DIVERGENT | NE DD89 DIVERGENT | tools/probe/v11u529repro/cases/UA/ua11 |
| UA/ua12 | NE DD14 DIVERGENT | NE DD14 DIVERGENT | NE DD14 DIVERGENT | tools/probe/v11u529repro/cases/UA/ua12 |
| UA/ua13 | NE DD693 IDENTICAL | NE DD679 IDENTICAL | STRICT_NE DD675 IDENTICAL | tools/probe/v11u529repro/cases/UA/ua13 |
| UA/ua14 | NE DD2 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua14 |
| UA/ua15 | NE DD2 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua15 |
| UA/ua16 | NE DD16 IDENTICAL | EQUAL DD10 IDENTICAL | EQUAL DD10 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua16 |
| UA/ua17 | NE DD2 IDENTICAL | EQUAL DD0 IDENTICAL | EQUAL DD0 IDENTICAL | tests/probe/v11u529repro/cases/UA/ua17 |
| UA/ua18 | NE DD16 DIVERGENT | not run | NE DD8 DIVERGENT | tools/probe/v11u529repro/cases/UA/ua18 |
| UA/ua19 | NE DD232 DIVERGENT | not run | NE DD222 DIVERGENT | tools/probe/v11u529repro/cases/UA/ua19 |

Axes: HQ = unpacked-array parameter overrides (named and default patterns,
a parameter name, defparam, 2-D, expressions, several instances, a typedef'd
parameter type, a generate loop, replication, ascending and descending
dimensions); TB = typedef'd unpacked-array locals (function, task, named and
unnamed blocks, initialisers, own dimension, parameterized and repeated
instances, package and scoped names, 2-D, typedef chains, struct elements,
an interface function, a static function with a nested block, module signals
in parameterized and generate instances); UA = unsized based literals (widths
1, 31, 32, 33, 64, 65, 70; values past 32 and 64 bits; signed hex, octal and
binary; x/z; decimal and fill literals; typedef, struct, int, longint,
integer and bit left sides; procedural assigns; port connections; parameters;
comparisons in cont_assigns, nested, procedural and generate conditions;
other operators; net declarations; several instances; an interface; a
generate block; a delay; concatenation and select left sides).

The determinism of § tdArrInstSigByDecl529's walk over the pointer-keyed
`typedefTs` map: TB tb06, tb12, tb13 written three times each read one md5 each.

## Residues (first differing object, golden / ours)

| case | object |
|---|---|
| HQ hq01 | the tagged_pattern constants' parent (golden the tagged_pattern, ours none) and the elaborated cont_assigns: golden lists the definition's own, ours writes per-instance copies of the same bit_select (downstream IDENTICAL) |
| HQ hq02 | a parameter-name override `#(.P(L))` (the implementer's h05 residue) |
| HQ hq03 | defparam of an unpacked-array parameter: golden's elaborated value keeps the default `'{0, 3}`, ours the defparam's 41, 42 (downstream DIVERGENT on both binaries) |
| HQ hq05, hq07, hq08, hq09 | an override with operations, a typedef'd parameter type, a generate-loop genvar override, a replication pattern: the operands' shapes (law-adjacent; hq05 and hq08 closer) |
| HQ hq10 | strict fullname(1), the implementer's h06 residue |
| TB tb05 | a declarator dimension over the typedef (the implementer's t09 abstain) |
| TB tb09, tb16 | the listing object of a typedef of a typedef (its span, vpiTypedefAlias and range bounds), not the local |
| UA ua08 | a parameter's unsized literal `parameter logic [39:0] P = 'h80000000`: golden size 40, ours -1 (the parameter path, not this law's site) |
| UA ua10, ua11 | a comparison folded under another operator, procedurally, in a parameter or in a generate condition: § unszSignedLitCmpZeroExt529 reads only a top-level comparison in a cont_assign (downstream DIVERGENT on both binaries) |
| UA ua12 | `'sh80000000 + 0`, `>>>`, `~'h7FFFFFFF`: operator Rhs (another fold) |
| UA ua13 | strict type(1) (an int_typespec listing); the net-declaration widths now equal |
| UA ua18, ua19 | `'b1z` worth 1: golden a fresh UINT all-ones cell (the mask arm), ours keeps BIN:1z |

## Switch-off identity (md5 of the database, same work path, old output deleted)

128 inputs: the 88 grid cases (the implementer's 43, these 45), 20 random
tests/probe cases and 20 random uhdm2rtlil rows (seed 529, the row's own
arguments).

| configuration | equal to | equal |
|---|---|---|
| R11U529_OFF | pristine 65303aebf | 128/128 |
| the five R11U529_*_OFF together | pristine 65303aebf | 128/128 |
| R11U529_TDARRBARE_OFF / TDARRINST_OFF / OVARRACT_OFF / UNSZLHSW_OFF / UNSZCMP_OFF alone | pristine | 81 / 61 / 73 / 84 / 61 of 128 (each moves only its own cases) |
| R11V529_OFF | the implementer's binary (c9d570ba6) | 128/128 |
| R11V529_OVTAGSEL_OFF / TDALIAS_OFF / UNSZVALID_OFF alone | the final binary | 127 / 126 / 123 of 128 (hq01; tb09, tb16; ua02, ua04, ua13, ua18, ua19) |
| the final binary | pristine | 58/128 |

## Full gate (final binary at 65303aebf, against the master's 65303aebf control rows)

| stage | rows | moved | detail |
|---|---|---|---|
| probe (tests/probe) | 34870 | 0 | 63 new cases (the implementer's 36 + these 27), EQUAL 63 of 63; EQUAL 31784, STRICT_NOTEQUAL 2073, NOT_EQUAL 1013 |
| uhdm2rtlil, both modes | 3066 | 8 | hier_child_param_read, yosys_issue_6346_unsized_literal_bit31, yosys_issue_6305_wide_unsized_literal CMP_NOTEQUAL -> CMP_EQUAL strict-equal; func_local_typedef_unpacked_array CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:line(1) (each in both modes) |
| Surelog suite minus the fenced tests, both modes | 794 x 2 | 0 | |
| sv-tests | 2346 | 1 | rsd.sv TIMEOUT -> SURELOG_CRASH (a Surelog-side status; the committed baseline records SURELOG_CRASH); EQUAL 1936 |
| downstream | 1533 | 4 | func_local_typedef_unpacked_array, hier_child_param_read, net_whole_assign_genscope_inst, yosys_issue_6346_unsized_literal_bit31 DIVERGENT -> IDENTICAL; IDENTICAL 1361 |
