# v11u514repro: adversarial verification of pass 514 (ten laws for the v1.88 sv-tests rows)

Base 74db0c453 (v1.88 matrix, passes 494 to 513 landed). The implementer's
patch was rebased onto this base by the master (src/law/LawState.h keeps the
sections of pass 513 and pass 514). Direction in every diff: LHS / `-` /
golden = Surelog v1.88, RHS / `+` = ours.

## Verdict: ACCEPT-WITH-FIX

- The implementer's numbers reproduce:
  - 12 sv-tests rows convert to EQUAL.
  - The 60 grid cases read EQUAL.
  - The probe movers go toward golden. The full probe stage shows 35 of them, the implementer's 34 plus r11u295repro ES e09.
- Two breaks on legal SystemVerilog, both in § unitFwdTypedefAfterOrphan514. Pristine reads EQUAL; the implementer's binary reads STRICT_NOTEQUAL `differ:name(3)`. Both are fixed.
- One wrong-to-wrong defect in § ifaceClassTypeParamLeaks514 is fixed: three or more same-named interface-class type parameters.
- The open question in the implementer's README is decoded: why the first registered object reads EQUAL.
- Gates on the verified binary, against the HEAD control rows: no row and no case moves away from golden in any stage.

## Binaries

| name | what | md5 |
|---|---|---|
| pristine | HEAD 74db0c453, the master's control binary | 694377913c2fae07f090046600c9b108 |
| implementer | this worktree at the rebased patch, built once | 75d3da47d02a51b10e8b95450ef927f3 |
| verified | this worktree at /tmp/r11u514.verified.patch | a4104b5135850b6df00b5ad261c66191 |

An intermediate verified build (3fad5f50...) carried a third change. That
change skipped a let formal that the call gives no actual. It changed no
database on any case, so it was dropped. The verified binary was rebuilt, and
every stage below ran on the verified binary.

## The fixes

1. **§ unitFwdTypedefAfterOrphan514: an alias of an alias** (`R11V514_FWDALIAS_OFF`, [UhdmExporter.cpp:21101](../../../src/UhdmExporter.cpp#L21101)).
   - **Example:** `typedef int base_t; typedef base_t der_t; typedef der_t;`.
   - **Golden:** the listed twin of § unitFwdTypedefTwin414 keeps its alias on the real `der_t`, whose own Typedef_alias already names `base_t`. Golden has no reachable der_t clone.
   - **Implementer:** re-pointed the alias at a new clone.
   - **Fix:** the law abstains when the real typespec already carries a Typedef_alias.
   - **Cases:** grid VF f03 (int) and f07 (`logic [1:0]`). Both read EQUAL on pristine, STRICT_NOTEQUAL `name(3)` on the implementer and EQUAL verified.
   - **Not affected:** f08 (`typedef base_t;` after an alias of it) reads EQUAL verified.
2. **§ ifaceClassTypeParamLeaks514: the shared object is the LAST declarator** (`R11V514_TPLAST_OFF`, [ParamEmit.cpp:31462](../../../src/ParamEmit.cpp#L31462) and [UhdmExporter.cpp:4498](../../../src/UhdmExporter.cpp#L4498)).
   - **The decode, Surelog side:** Surelog's writeElabParameters ([UhdmWriter.cpp:471-499](../../../third_party/Surelog/src/DesignCompile/UhdmWriter.cpp#L471)) loops over the definition's parameters. For each type_parameter with no named override in `instance->getTypeParams()`, it erases the earlier entry of the same name and pushes the definition object ("These point to the sole copy", [:491](../../../third_party/Surelog/src/DesignCompile/UhdmWriter.cpp#L491)). The elaborated listing therefore holds the LAST same-named declarator. Golden b10 lists `work@top.T` 5:30, the declarator in `ic2`.
   - **The decode, our side:** the implementer registered the FIRST declarator. § instTypeParamSharesDef120's post-pass (`shareInstTypeParams120`, [UhdmExporter.cpp:4457](../../../src/UhdmExporter.cpp#L4457)) then swapped it for "the first same-named definition entry that is not this one". With two declarators that is the last one, which is why "first" read EQUAL. With three it is the second: VQ q09 and q10 read STRICT_NOTEQUAL `line(2)`, the elaborated T at 4:28 against golden 6:28.
   - **Fix:** register the last declarator, and let the post-pass leave alone an entry that already is one of the definition's objects.
   - **Result:** q09 and q10 read EQUAL. b10, q06 and the other two-declarator cases stay EQUAL.
   - LawState.h `ifaceClsTp514` records the decode.

## Gates (verified binary against the HEAD control rows of 74db0c453)

| stage | control | verified | moved toward golden | moved away |
|---|---|---|---|---|
| probe, full stage (33667 control cases + 156 new) | EQUAL 30326 / STRICT_NOTEQUAL 2034 / NOT_EQUAL 1307 | EQUAL 30487 / STRICT_NOTEQUAL 2037 / NOT_EQUAL 1297 (of 33823) | 35 | 0 |
| sv-tests (2346) | EQUAL 1919 / STRICT_NOTEQUAL 1 / DIFFERENT 21 | EQUAL 1931 / STRICT_NOTEQUAL 0 / DIFFERENT 10 | 12 | 0 |
| uhdm2rtlil, both modes (3066 rows) | CMP_EQUAL 2266 / CMP_NOTEQUAL 588 | CMP_EQUAL 2272 / CMP_NOTEQUAL 582 | 6 | 0 |
| Surelog suite minus the fenced tests, both modes (879 tests, 1758 rows: the 794 of results/golden_surelog.csv plus the 85 more the control lists) | CMP_EQUAL 916 / STRICT_NOTEQUAL 14 / CMP_NOTEQUAL 189 | CMP_EQUAL 931 / STRICT_NOTEQUAL 17 / CMP_NOTEQUAL 171 | 18 | 0 |
| downstream (uhdm2rtlil plugin, 1533) | IDENTICAL 1318 / DIVERGENT 37 | IDENTICAL 1320 / DIVERGENT 35 | 2 | 0 |

- **sv-tests, the 12 conversions:**
  - These rows go DIFFERENT -> EQUAL: let_construct, 13.4.3 const-function, 6.20.3 parameter_type, 8.26.6.2 parameter_type_conflict, hdlconvertor p328, p469, p488, p723, p729 and p780, and typedef_test_0.
  - 5.7.2 real-constants goes STRICT_NOTEQUAL -> EQUAL.
  - No other row changes status or strict detail.
  - check_svtests.py prints "regressions=6" against the committed results/golden_svtests.csv: fx68k, p489, scr1, utd-sv ctu_jtag_id, utd-sv ctu_mask_id and typedef_test_18. All six are DIFFERENT in the HEAD control too, the baseline's v1.87 reading, and this pass did not cause them.
- **Surelog suite, 18 rows move toward golden:**
  - CMP_NOTEQUAL -> CMP_EQUAL in both modes: EvalFuncCont, Func128Bits, InstanceListPorts, RepeatStmt, SequenceInst, UnitElabBlock and YosysOldSimpleSpi.
  - FuncStatic, both modes: CMP_NOTEQUAL -> STRICT_NOTEQUAL `type(1)`.
  - LetFormalSubst: testflags -> CMP_EQUAL, default -> STRICT_NOTEQUAL `depth(1)`. Its default-mode strict detail is the same kind as residue 6, `depth(1)`. Its source was not opened.
- **Downstream:** ansi_grouped_port_dims and param_port_bare_type go DIVERGENT -> IDENTICAL. Every other verdict is unchanged. The stage exits 1 against the committed baseline, which reports 146 rows neither identical nor excused. The verdict counts differ from the HEAD control only by these 2 movers.
- **uhdm2rtlil:** ansi_grouped_port_dims, func_local_shadows_genvar and func_tern_hint go CMP_NOTEQUAL -> CMP_EQUAL, in both modes.
- **Probe:**
  - 32 cases go NOT_EQUAL -> EQUAL, 2 go STRICT_NOTEQUAL -> EQUAL, and r11v184 vc02_ca_gen_class goes NOT_EQUAL -> STRICT_NOTEQUAL `fullname(2)`. That is the implementer's list plus r11u295repro/cases/ES/e09_two_on_line.
  - One STRICT_NOTEQUAL case changes detail: r11u124repro/real/r04_under goes from value(3) to name(2), toward golden. `REAL:1000.500000` is now right.

### The retired laws (412, 414, 428 and its verifier's)

The full probe stage reads every case of these passes. None moves away:

| pass | control EQUAL / STRICT / NOT_EQUAL | verified | movers |
|---|---|---|---|
| r11u412repro | 41 / 1 / 1 | 42 / 1 / 0 | TP tp01 -> EQUAL |
| v11u412repro | 52 / 1 / 0 | 52 / 1 / 0 | none |
| r11u414repro | 44 / 0 / 7 | 46 / 0 / 5 | FT ft03, RM rm03 -> EQUAL |
| v11u414repro | 137 / 4 / 4 | 138 / 4 / 3 | VQ vq06 -> EQUAL |
| r11u428repro | 37 / 2 / 7 | 42 / 2 / 2 | PP pp02, pp06, pp07, pp08, pp09 -> EQUAL |
| v11u428repro | 47 / 2 / 9 | 55 / 2 / 1 | VF vf01, vf02, vf04, vf05, vf06, vf07, vf09, vf11 -> EQUAL |
| r11u420repro (the grouped-port cases) | 72 / 1 / 4 | 76 / 1 / 0 | AP ap01, ap03, ap04, ap05 -> EQUAL |

In the Surelog suite and uhdm2rtlil, no row the control reads equal moves.

## Switch-off identity (verified binary, uhdm-dump compared)

- **The case set:** 192 cases. They are both grids under tests/probe (r11u514repro and v11u514repro), the implementer's 16 residues in tools/probe/r11u514repro, my 25 residues in tools/probe/v11u514repro, and 20 random probe cases (seed 5141).
- **`R11U514_OFF=1` against pristine:** 192 of 192 identical.
- **`R11V514_OFF=1` against the implementer's binary:** 192 of 192 identical.
- **Each law switch alone** (`R11U514_<X>_OFF=1`), on that law's own grid (implementer and verifier cases), against pristine: identical on every case.

  | GROUPVEC | RANDMEMBER | FWDAFTER | KWLESSTP | IFACECLSTP | DEFGENPKG | FUNCFOLDTS | REALBARE | INSTLIST | LETCLONE |
  |---|---|---|---|---|---|---|---|---|---|
  | 24/24 | 9/9 | 19/19 | 12/12 | 16/16 | 18/18 | 17/17 | 11/11 | 20/20 | 23/23 |

  No law changes a case outside its own grid.
- **uhdm2rtlil, 20 random rows in both modes (40 databases, seed 514):** each run used the same work directory, and verify_golden deletes slang.uhdm before each run.
  - `R11U514_OFF=1` against pristine: 40 of 40 dumps identical.
  - The law on: 40 of 40 identical too. No law fires on these rows.

## Attack grid (tests/probe/v11u514repro/cases when EQUAL or STRICT_NOTEQUAL, tools/probe/v11u514repro/cases otherwise)

Axes the implementer's grid did not vary:
- **instance lists:** arrays, parameter overrides named and positional, one port, UDP primitives, gate primitives, interface lists, mixed named and positional, generate, empty, `.*`, expression actuals, interface ports.
- **lets:** defaults, nested lets, package lets, assertions, two calls in one expression, a formal used twice, always_comb, expression actuals, if conditions, named reorder, ternary, system-function bodies, generate blocks, let calls inside function arguments.
- **grouped ports:** interface and program headers, signed, inout, wire, var, bit, struct leaders, a logic leader before the first direction, two instances.
- **constant functions:** overrides, localparams, generate scopes, struct, shortint, bit and signed returns, a call inside an expression, two instances.
- **package calls:** two packages, a module function shadowing a package function, header imports, case generates, tasks, two instances, nested generates, calls in arguments.
- **keyword-less type parameters:** followed by a value parameter, overrides, two types, interfaces, struct defaults, uses in the body.
- **interface classes:** two and three classes, two parameters, two instances, package, interface, an implementing class, non-top.
- **forward typedefs:** two types, bit, alias of alias, before and after, enum, array.
- **`rand` members:** unions, package structs, packed structs, typedef'd members.
- **real literals:** parameters, class properties, function defaults, expressions, attributes.

| grid | case | pristine | implementer | verified | cell |
|---|---|---|---|---|---|
| VC | c01_override | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c02_localparam | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c03_gen_scope | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c04_struct_ret | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c05_shortint | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c06_nested_call_expr | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c07_two_instances | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c08_bit_ret | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VC | c09_signed_logic_ret | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VF | f01_two_types_after | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VF | f02_fwd_after_bit | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VF | f03_alias_of_alias_after | EQUAL | STRICT_NOTEQUAL differ:name(3) | EQUAL | BREAK in the implementer binary, fixed (R11V514_FWDALIAS_OFF) |
| VF | f04_fwd_before_and_after | NOT_EQUAL | EQUAL | EQUAL | law works |
| VF | f05_enum_kw_after | EQUAL | EQUAL | EQUAL | right/right |
| VF | f06_array_after | NOT_EQUAL | EQUAL | EQUAL | law works |
| VF | f07_logic_alias_of_alias_after | EQUAL | STRICT_NOTEQUAL differ:name(3) | EQUAL | BREAK in the implementer binary, fixed (R11V514_FWDALIAS_OFF) |
| VF | f08_base_and_alias_after | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g01_iface_hdr | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g02_signed_group | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g03_inout_inherit | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g04_wire_then_logic | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g05_var_kw | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g06_out_bit_group | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g07_struct_then_logic | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g08_logic_then_dir | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g09_program | EQUAL | EQUAL | EQUAL | right/right |
| VG | g10_inst_two | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g11_reg_out_group | NOT_EQUAL | EQUAL | EQUAL | law works |
| VG | g12_logic_no_range_then_unp | NOT_EQUAL | EQUAL | EQUAL | law works |
| VI | i01_array_list | EQUAL | EQUAL | EQUAL | right/right |
| VI | i02_param_named | NOT_EQUAL | EQUAL | EQUAL | law works |
| VI | i03_param_positional | EQUAL | EQUAL | EQUAL | right/right |
| VI | i04_one_port | NOT_EQUAL | EQUAL | EQUAL | law works |
| VI | i05_real_udp | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VI | i06_gate_list | EQUAL | EQUAL | EQUAL | right/right |
| VI | i07_iface_list | EQUAL | EQUAL | EQUAL | right/right |
| VI | i08_mixed_conn | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VI | i09_gen_list | STRICT_NOTEQUAL differ:name(12) | EQUAL | EQUAL | law works |
| VI | i10_empty_conn | EQUAL | EQUAL | EQUAL | right/right |
| VI | i11_wildcard | NOT_EQUAL | EQUAL | EQUAL | law works |
| VI | i12_expr_conn | NOT_EQUAL | EQUAL | EQUAL | law works |
| VI | i13_udp_shape_param | EQUAL | EQUAL | EQUAL | right/right |
| VI | i14_three_ports_pos | EQUAL | EQUAL | EQUAL | right/right |
| VI | i15_iface_port_list | NOT_EQUAL | EQUAL | EQUAL | law works |
| VK | k01_type_then_param | NOT_EQUAL | EQUAL | EQUAL | law works |
| VK | k02_override | NOT_EQUAL | EQUAL | EQUAL | law works |
| VK | k03_two_types | NOT_EQUAL | EQUAL | EQUAL | law works |
| VK | k04_iface | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VK | k05_typed_default_struct | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VK | k06_used_in_body | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l01_default | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VL | l02_nested | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VL | l03_pkg_let | EQUAL | EQUAL | EQUAL | right/right |
| VL | l04_assert | EQUAL | EQUAL | EQUAL | right/right |
| VL | l05_two_in_one | NOT_EQUAL | STRICT_NOTEQUAL differ:line(8) | STRICT_NOTEQUAL differ:line(8) | residue |
| VL | l06_formal_twice | NOT_EQUAL | STRICT_NOTEQUAL differ:depth(1) | STRICT_NOTEQUAL differ:depth(1) | residue |
| VL | l07_no_args | SURELOG_FAIL | SURELOG_FAIL | SURELOG_FAIL | not a test (one tool rejects the source) |
| VL | l08_always_comb | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l09_expr_actual | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l10_if_cond | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l11_two_assigns | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l12_named_reorder | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l13_ternary | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l14_sysfunc_body | NOT_EQUAL | EQUAL | EQUAL | law works |
| VL | l15_gen_block | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VL | l16_default_override | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VL | l17_default_named | NOT_EQUAL | - | NOT_EQUAL | residue |
| VL | l18_pkg_two_modules | STRICT_NOTEQUAL differ:fullname(3) | STRICT_NOTEQUAL differ:fullname(3) | STRICT_NOTEQUAL differ:fullname(3) | residue |
| VL | l19_let_in_func_arg | NOT_EQUAL | EQUAL | EQUAL | law works |
| VN | n01_param_sep | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VN | n02_class_prop | STRICT_NOTEQUAL differ:value(2) | EQUAL | EQUAL | law works |
| VN | n03_func_default | STRICT_NOTEQUAL differ:value(2) | EQUAL | EQUAL | law works |
| VN | n04_expr_assign | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VN | n05_attr | EQUAL | EQUAL | EQUAL | right/right |
| VP | p01_two_pkgs_imported_second | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | residue |
| VP | p02_mod_func_and_pkg | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p03_hdr_import | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p04_case_gen | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p05_initial_task | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p06_two_instances | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p07_nested_gen | NOT_EQUAL | EQUAL | EQUAL | law works |
| VP | p08_call_in_arg | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q01_two_iface_classes | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q02_two_params_one_class | NOT_EQUAL | STRICT_NOTEQUAL differ:type(1) | STRICT_NOTEQUAL differ:type(1) | residue |
| VQ | q03_two_instances | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q04_pkg_iface_class | EQUAL | EQUAL | EQUAL | right/right |
| VQ | q05_in_interface | EQUAL | EQUAL | EQUAL | right/right |
| VQ | q06_same_name_twice | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q07_with_implementing | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q08_non_top | NOT_EQUAL | EQUAL | EQUAL | law works |
| VQ | q09_three_same_name | NOT_EQUAL | STRICT_NOTEQUAL differ:line(2) | EQUAL | law works with the verifier fix (R11V514_TPLAST_OFF) |
| VQ | q10_three_nested | NOT_EQUAL | STRICT_NOTEQUAL differ:line(2) | EQUAL | law works with the verifier fix (R11V514_TPLAST_OFF) |
| VR | r01_rand_union | NOT_EQUAL | EQUAL | EQUAL | law works |
| VR | r02_pkg_struct | NOT_EQUAL | EQUAL | EQUAL | law works |
| VR | r03_rand_packed_struct | SLANG_FAIL | SLANG_FAIL | SLANG_FAIL | not a test (one tool rejects the source) |
| VR | r04_rand_typedef_member | NOT_EQUAL | EQUAL | EQUAL | law works |

Cells (96):
- 49 + 2 where the law works, the 2 only with the verifier fix (q09, q10).
- 2 breaks in the implementer's binary (VF f03, f07), both fixed.
- 14 right/right.
- 27 residues, wrong on both binaries. Three of them (VL l05, l06, VQ q02) move NOT_EQUAL -> STRICT_NOTEQUAL. None reads worse in either judge. One reads 2 dump lines further from golden (VP p01, residue 9).
- 2 not tests:
  - VL l07: Surelog rejects a let with no port list.
  - VR r03: slang rejects `rand` in a packed struct.

## Residues, ranked by reach

1. **A constant-function parameter used in a continuous assignment** (VC c01, c02, c03, c05, c06, c07, c08, c09).
   - Golden folds `assign o = P` per instance to a constant that carries the function's return typespec. Ours keeps the def-view assignment shape: the elab cont_assign is missing or different.
   - Every VC case reads closer on the verified binary (c02: 40 -> 31 dump lines).
2. **A struct-returning constant function** (VC c04): golden stamps the member values (BIN:0101) on the struct typespec members. Ours does not.
3. **A let in a generate block** (VL l15): golden keeps a `func_call (f)` in the gen scope. Surelog's gen-block component has no let statement, so compileTfCall falls through to a call. Ours inlines it.
4. **A let formal with a default** (VL l01, l16, l17): the let_decl BODY already emits the defaulted formal `y` as a constant `y` (UINT:0). Golden keeps ref_obj `work@top.f.y`. Pristine has the same defect, and the call clone inherits it.
5. **A nested let** (VL l02): golden's let_decl `f` body holds `g(y)` inlined, with `y` parented at the let_decl. Ours lists g's formal `work@top.g.x`.
6. **A formal used twice** (VL l06, STRICT `depth(1)`): Surelog compiles each actual once and shares it (CompileHelper.cpp:4775-4818, as ours does). The elaborated copy in golden then holds two distinct ref_obj clones parented at the operation. Ours shares one, parented at the cont_assign.
7. **Two calls of one let in one parent object** (VL l05, STRICT `line(8)`): the implementer's abstain. Golden's actuals carry the call-site spans; ours carry the formal positions.
8. **A package let called from a module** (VL l18, STRICT `fullname(3)`): not moved; pristine reads the same.
9. **Two packages declaring the called function** (VP p01, the implementer's PF c05):
   - The call binds correctly: p1::f in the def view, p2::f in the elab view, as golden.
   - Ours also lists p1::f in the module's vpiTaskFunc, 20 -> 22 dump lines.
   - No pristine-EQUAL case can reach this: pristine leaves the call unbound, which is NOT_EQUAL.
10. **An interface class parameter whose default names another leaked type parameter** (VQ q02, STRICT `type(1)`): golden binds the default `T` to the int_typespec of T's default. Ours writes a logic_typespec.
11. **Forward typedefs:**
    - VF f01: two $unit types, each with a forward typedef after its definition. Golden lists twins for both; § unitFwdTypedefTwin414 models only the first.
    - VF f02: a `bit [7:0]` alias used as a port type (vpiParent of the listed typespec, member range).
12. **A UDP instance list** (VI i05): the UDP definition's io_decl listing, unrelated and unchanged.
13. **A mixed named and positional list** (VI i08): golden lists the first instance's ref_module ports differently. Unchanged in reach: 58 -> 38 dump lines.
14. **Keyword-less type parameters:**
    - VK k04: in an interface, golden lists no type_parameter for the interface. The interface path is not the law's, and pristine reads the same.
    - VK k05: a struct default makes golden list a `logic_net s_t` in the module. A Surelog quirk, unmodelled.
15. **Real literals:**
    - VN n01: the elab real_var's vpiParent, and a localparam decompile with an exponent separator.
    - VN n04: golden folds `1_0.5 * 2_0.0` to REAL:210.000000.
