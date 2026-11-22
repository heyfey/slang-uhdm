# v11u512repro: verification of pass 512 (r11u512repro)

Base c90079028 (v1.88 matrix). Implementer patch /tmp/r11u512.patch applied
clean; binaries: pristine a87d00da (frozen at the base), implementer's law
binary d7166041 (r512_v4.bin), my build of the implementer's patch
00ee5ace, verified binary c99ed0a5 (implementer + three fixes). Direction in
every diff: golden = Surelog v1.88. Control = /tmp/int511 (HEAD sweep at the
base); the pristine binary reads the control's status on every mover rerun
(Surelog 12 of 12, uhdm2rtlil 14 of 14, the 41 claimed probe movers).

## Verdict: ACCEPT-WITH-FIX

Three pristine-right -> patched-wrong cells on legal SystemVerilog, each fixed
under its own `fixOn(512, ...)` switch; all eight laws otherwise reproduce.

| fix | switch | law | what broke (pristine EQUAL / closer -> implementer worse) | the fix |
|---|---|---|---|---|
| 1 | R11V512_TICKKEY_OFF | § indexKeyNamesPattern512 | the unsized keys `'b0` `'b1` `'B0` `'B1` (`'{'b1: 5, default: 0}`): implementer names the tagged_pattern `'b1`; golden keeps it nameless (VK vk01, vk02, vk19: EQUAL -> NOT_EQUAL) | these are Surelog lexer tokens of their own (TICK_b0 .. TICK_B1, grammar/SV3_1aLexer.g4:35-41), not an slIntConst: added to the one-tick exclusion list, src/ExprEmit.cpp:59894 |
| 2 | R11V512_KEYSPACE_OFF | § indexKeyNamesPattern512 | a key with a blank between size and base (`2 'd1`, `4 'h3`): implementer names the pattern `2 'd1`, golden `2'd1` (VK vk08, vk18) | blanks removed from the key text, src/ExprEmit.cpp:59902 (both NOT_EQUAL -> EQUAL) |
| 3 | R11V512_CATSELCONST_OFF | § concatSelectNameless512 | a concatenation select in a CONSTANT-expression position: a localparam / package parameter value, an ANSI port default (`{4'h1, 4'h2}[5:2]`, `[5]`): golden still drops the select (constant_primary `constant_concatenation [constant_range_expression]`, grammar/SV3_1aParser.g4:3577; compileSelectOnExpression accepts only paRange_expression, src/DesignCompile/CompileExpression.cpp:5175-5177, the check at :5176) and keeps the bare concatenation; the implementer built the part_select (VC vc04, vc15, vc16, vc20: dump diff 12 -> 63, 44 -> 95, 25 -> 50, 43 -> 90 lines) | the law abstains under a ParameterDeclaration, an ImplicitAnsiPort or an EnumType (src/EmitHelpers.h:5324 catSelConstCtx512); the four cells read pristine's bytes again |

## Reproduction (verified binary; harnesses: check_probe.py of this tree, the main checkout's check_svtests.py, verify_golden.py, downstream_uhdm2rtlil.py; --jobs 2 under the shared lock)

| claim | measured |
|---|---|
| sv-tests 23 of 51 open rows DIFFERENT -> EQUAL | 23 DIFFERENT -> EQUAL, all strict equal, the same 23 names; whole stage 2346 rows: nothing else moves against the control |
| 40 random sv-tests rows 0 moved | whole stage run instead: 0 rows other than the 23 move |
| probe 494 sampled, 41 movers toward golden | full probe stage (33464 control rows + 157 new cases): 50 NOT_EQUAL -> EQUAL, 3 NOT_EQUAL -> STRICT_NOTEQUAL (k05_struct_signed_init endcol, v11u195 T t05 col, v11u291 VA va05 fullname: the implementer's 3), 0 away. Every one of the implementer's 41 movers moves; 12 further movers outside the sample: r11u130 g1 e04_anon_values, g8 k06_struct_signed_multiline, r11u401 evidence NX nx01_unit, r11u404 UX ux10 ux11 ux20 ux21, r11u412 ER er04, UP up07, v11u412 VE ve01 ve04, v11u432 VE ve03. Stage totals EQUAL 30248, STRICT_NOTEQUAL 2031, NOT_EQUAL 1340, SLANG_FAIL 1, SURELOG_FAIL 1 (of 33621) |
| implementer's grid (48 cases) | 39 gate cases EQUAL; the 9 evidence cases as the README states (IFF c03 c05, SS s05, IK k04, EN e06, UX u02 u06 NOT_EQUAL; IK k07 STRICT_NOTEQUAL; PR p01 EQUAL) |
| Surelog suite (not run by the implementer) | 879 names x 2 modes = 1758 rows, fenced names excluded by word boundary: 12 rows CMP_NOTEQUAL -> CMP_EQUAL strict equal (ArrayPatternIndexKey, CompoundAssignExpr, EnumRangedMembers, PatternAssignInteger, StructPackedSigned, UnpackedTypespec, both modes), 0 away |
| uhdm2rtlil corpus (not run) | 3066 rows: 14 rows CMP_NOTEQUAL -> CMP_EQUAL strict equal (PatternIndexes, asgn_expr_sv, assignment-pattern, lrm_implication_equiv, lrm_operators_unsigned, struct_access, svtypes_struct_simple, both modes), 0 away |
| downstream (not run) | 1533 tests, main-checkout harness: 6 move toward Surelog, 0 away: asgn_expr_sv, lrm_implication_equiv, lrm_operators_unsigned, svtypes_struct_simple EQUIVALENT -> IDENTICAL; assignment-pattern, yosys_issue_6406_sv_casts DIVERGENT -> IDENTICAL (totals IDENTICAL 1317, EQUIVALENT 88, DIVERGENT 38, STATUS_DIFF 22, SLANG_REJECT 66, SURELOG_FAIL 2) |

## § enumRangedMemberSurelogVal412 retired: every ranged-enum site

- probe gate cases of pass 412 (er01 .. er04, VE ve01 ve02 ve04 ve09): NOT_EQUAL -> EQUAL, all eight (v1.88's golden had already left 412's v1.87 shape).
- probe gate cases whose source holds a ranged member (10 outside passes 512 and v11u512): 5 EQUAL -> EQUAL, 5 NOT_EQUAL -> EQUAL.
- pass 412 evidence (tools/probe): er05 NOT_EQUAL -> EQUAL; er06 (41 -> 29 dump lines), ve06 (57 -> 53), ve08 (24 -> 2) closer; ve03, ve05 unchanged; ve07 63 vs 59 lines, but every value now equals golden's (`enum {a, b=3, c}` c = INT:4, golden 4, pristine 2): the extra lines are a class-scope typedef enum_typespec golden lists and ours does not (pre-existing, same as VE ve08_class below).
- Surelog suite EnumRangedMembers both modes -> CMP_EQUAL; no Surelog-suite, uhdm2rtlil or sv-tests row moves away.
- The non-ranged arm 412 also carried (a member following an explicit value in an inline enum, v1.87 `enum {x=5, z}` z = 1): v1.88 follows the explicit value (src/DesignCompile/CompileType.cpp:1421), slang's value: VE ve13_inline_after_expl and ve14 EQUAL.
- Descending, ascending, `[N]`, explicit-valued, negative, two ranged members, a name with digits (`s1[2]` -> `s10`, `s11`), a struct member type, a package import, a parameterised base width, an interface: VE ve01 .. ve20 (table below).

## Attack grid (tests/probe/v11u512repro/cases = EQUAL / STRICT_NOTEQUAL on the verified binary; tools/probe/v11u512repro/cases = the rest)

Columns: pristine, implementer's patch, verified; class (residues: dump-diff lines vs golden, pristine -> verified, file paths masked).

| grid | case | pristine | implementer | verified | class |
|---|---|---|---|---|---|
| VA | va01_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va02_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va03_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va04_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va05_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va06_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va07_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va08_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va09_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va10_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va11_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va12_op | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va13_if | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va14_while | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va15_chain | EQUAL | EQUAL | EQUAL | right/right |
| VA | va16_member | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va17_unpacked_elem | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va18_partsel | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va19_func_ret | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=36 pat=36 |
| VA | va20_ternary | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va21_task_arg | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va22_compound_in_cmp | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va23_for_cond | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va24_class | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=38 pat=38 |
| VA | va25_plain_nested_cmp | NOT_EQUAL | EQUAL | EQUAL | works |
| VA | va26_div_const_lhs_logic | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc01_nonlit | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=35 pat=35 |
| VC | vc02_nested | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc03_operand | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc04_param | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=12 pat=12 |
| VC | vc05_if | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc06_parambound | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=66 pat=66 |
| VC | vc07_plus | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=56 pat=56 |
| VC | vc08_func | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc09_based_idx | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc10_three_ops | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc11_genif | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=17 pat=17 |
| VC | vc12_dim | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=28 pat=28 |
| VC | vc13_paramover | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=84 pat=84 |
| VC | vc14_enumval | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=20 pat=20 |
| VC | vc15_pkgparam | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=44 pat=44 |
| VC | vc16_bitsel_param | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=25 pat=25 |
| VC | vc17_casegen | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=17 pat=17 |
| VC | vc18_varinit | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=40 pat=40 |
| VC | vc19_netdecl | NOT_EQUAL | EQUAL | EQUAL | works |
| VC | vc20_portdef | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=43 pat=43 |
| VE | ve01_modtypedef | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve02_unit_typedef | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve03_inline_explicit | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve04_two_ranged | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve05_param_use | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=106 pat=28 |
| VE | ve06_case | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve07_pkg_import | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve08_class | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=59 pat=67 |
| VE | ve09_iface | NOT_EQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL differ:endcol(1) | toward golden |
| VE | ve10_one | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve11_func | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=39 pat=19 |
| VE | ve12_param_mod | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=38 pat=14 |
| VE | ve13_inline_after_expl | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve14_modtd_after_expl | EQUAL | EQUAL | EQUAL | right/right |
| VE | ve15_ranged_last_desc | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve16_struct_member | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve17_unit_inline | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=9 pat=9 |
| VE | ve18_name_digit | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve19_param_bound | SURELOG_FAIL | SURELOG_FAIL | SURELOG_FAIL | residue pris=0 pat=0 |
| VE | ve20_negative | NOT_EQUAL | EQUAL | EQUAL | works |
| VE | ve21_typedef_expr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=22 pat=12 |
| VI | vi01_immassert | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi02_property | EQUAL | EQUAL | EQUAL | right/right |
| VI | vi03_genif | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=17 pat=17 |
| VI | vi04_nested | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi05_reduction | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi06_localparam_fold | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=27 pat=25 |
| VI | vi07_func | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi08_seq_prop | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi09_ifcond | NOT_EQUAL | EQUAL | EQUAL | works |
| VI | vi10_param_default | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=43 pat=41 |
| VK | vk01_tick_b1 | EQUAL | NOT_EQUAL | EQUAL | right/right |
| VK | vk02_tick_b0 | EQUAL | NOT_EQUAL | EQUAL | right/right |
| VK | vk03_1bz | SLANG_FAIL | SLANG_FAIL | SLANG_FAIL | residue pris=163 pat=163 |
| VK | vk04_tick_h1 | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk05_1b1 | EQUAL | EQUAL | EQUAL | right/right |
| VK | vk06_4b | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk07_under | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk08_spaced | NOT_EQUAL | NOT_EQUAL | EQUAL | works |
| VK | vk09_d1 | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk10_zero | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk11_TICK_D | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk12_1h1 | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk13_nested | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk14_param | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk15_pkg | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=48 pat=28 |
| VK | vk16_packed | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk17_struct_member_arr | NOT_EQUAL | EQUAL | EQUAL | works |
| VK | vk18_spaced_hex | NOT_EQUAL | NOT_EQUAL | EQUAL | works |
| VK | vk19_TICK_B1 | EQUAL | NOT_EQUAL | EQUAL | right/right |
| VS | vs01_pkg_import | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs02_nested | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs03_port | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs04_union_signed | EQUAL | EQUAL | EQUAL | right/right |
| VS | vs05_anon_var | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs06_param_type | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs07_array | NOT_EQUAL | EQUAL | EQUAL | works |
| VS | vs08_class_member | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu01_logic8_x | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu02_bit4_z | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu03_integer | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu04_signed_lit | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu05_truncate | EQUAL | EQUAL | EQUAL | right/right |
| VU | vu06_qmark | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu07_localparam | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu08_two | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu09_signed_type | NOT_EQUAL | EQUAL | EQUAL | works |
| VU | vu10_underscore | NOT_EQUAL | EQUAL | EQUAL | works |
| VX | vx01_typedef_mod | NOT_EQUAL | EQUAL | EQUAL | works |
| VX | vx02_pkg | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=16 pat=4 |
| VX | vx03_upper | NOT_EQUAL | EQUAL | EQUAL | works |
| VX | vx04_braced | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue pris=8 pat=8 |

Implementer-column NOT_EQUAL on vk01, vk02, vk19 (fix 1) and the part_select
cells of vc04, vc15, vc16, vc20 (fix 3, NOT_EQUAL both ways but further from
golden) are the breaks. Totals of the 118 cases: 79 law works, 9 right/right,
1 toward golden (STRICT), 29 residue/abstain, 0 breaks on the verified binary.

## Residues, ranked by reach

1. Concatenation select in a constant-expression position (VC vc04, vc11 .. vc17, vc20): golden keeps the bare concatenation and folds it WITHOUT the select (`{4'h1,4'h2}[5:2]` -> BIN:0010, size 8 decompile `{4'h1,4'h2}`); ours folds with the select (BIN:0100). Same on pristine; the law abstains there (fix 3). vc14 adds the enum follower value (golden INT:19 = 0x12 + 1).
2. Assignment-in-expression as a `return` operand (VA va19_func_ret, va24_class): ours emits an `assignment` (the statement shape), golden operation(82); the law's site is not reached on this path (pristine same).
3. `<->` folded in a parameter / generate condition (VI vi03, vi06, vi10; the implementer's IFF c03): golden keeps the operation, ours folds (pristine same).
4. Ranged enums in a class (VE ve08: the class typedef enum_typespec golden lists under class_defn is missing), $unit inline enum variable (ve17), a parameter use of a member (ve05, 106 -> 28 lines), function-local (ve11 39 -> 19), parameterised module (ve12 38 -> 14), typedef with an expression value (ve21 22 -> 12): all closer, none equal.
5. Non-literal / indexed concat selects (VC vc01, vc06, vc07) abstain by design; vc18 (a variable initializer) the law is not reached.
6. Index keys in a package parameter (VK vk15, 48 -> 28 lines); enum x/z replication in a package (VX vx02, 16 -> 4) and the doubly braced form `{4{{1'bx}}}` (vx04, unchanged).
7. Not legal on one side: VK vk03 `1'bz` key (slang rejects), VE ve19 `S[W]` with a parameter bound (Surelog writes no database).

## Switch-off check

186 inputs (the implementer's 48 grid cases, my 118 attack cases, 20 random
probe cases), probe argv, each configuration run in the same directory:

| check | result |
|---|---|
| R11U512_OFF=1 == pristine bytes | 186 of 186 |
| R11V512_OFF=1 == implementer's binary (r512_v4.bin) bytes | 186 of 186 |
| a law switch alone, law not traced on the input: bytes == verified | 1358 of 1361; the 3 are R11U512_ENUMRANGED_OFF on r11u512 EN e04, VE ve13, VC vc14: the retired § enumRangedMemberSurelogVal412's non-ranged arm (a member after an explicit value) comes back with the switch, which is the designed coverage of the retirement |
| a law switch alone, law traced: bytes differ | 127 of 127 |
| uhdm2rtlil, 20 random rows x 2 modes, harness command lines replayed in the same work directory (output deleted first) | 40 of 40: R11U512_OFF=1 == pristine and R11V512_OFF=1 == implementer |

## Fence

No fenced test was opened, run or copied. The Surelog-suite row list was
built by scripts/lists.py from results/golden_surelog.csv plus the control's
names, the fenced names read from the FENCED= line and dropped by word
boundary, never printed; the probe walk drops fenced paths before opening a
file (none in tests/probe); uhdm2rtlil and sv-tests ran their whole corpora as
the gate does.

## Scripts (tools/probe/v11u512repro/scripts)

lists.py (fence-free row lists, probe shape lists), sw.sh (switch-off md5 per
configuration), u2rsw.py (uhdm2rtlil switch-off), rd.sh (golden / pristine /
verified dump-diff counts), stages.sh (whole-corpus stages under the lock),
cmp.py (csv-aware row comparison against the control).
