# v11u535 — verifier of pass 535 (type-parameter casts, formals and returns; implicitly signed parameters)

Verdict: **ACCEPT-WITH-FIX**. Two breaks found and fixed, each under its own
switch. Base **3487ab117** (pass 532 landed). The implementer measured on
797f3109f. Its patch applies cleanly on 3487ab117, and every grid cell reads
the same on both bases.

Direction everywhere: golden = Surelog (LHS, `-`), ours = slang-uhdm (RHS, `+`).

## Fixes

| switch | law | break | fix |
|---|---|---|---|
| R11V535_CASTSCOPE_OFF | § castTypeParamRefName535 (src/ExprEmit.cpp) | **36 probe cases went from EQUAL or STRICT_NOTEQUAL to NOT_EQUAL** (uhdm-cmp `decompile`). They are pass 298's casts to a type parameter from another declaration: a nested module (r11u298repro/cases/NC, v11u298repro/cases/VN, v11u294repro VM vm13), an extern or out-of-block method body (CP cp20 cp24 cp25, VP vp04 vp15), a derived class or an inner class (VP vp03 vp13). Golden leaves that ref_typespec bare. | The name is given only when the cast's nearest enclosing module, interface, program, package or class declaration (or out-of-block subroutine body) is the type parameter's declaring scope syntax. Compare the scope's own syntax, not the parameter declarator: an overridden instance's parameter does not carry it, and a first draft lost r11u535 c01 c02 c08 and v11u535 b17 b18. All 36 are restored, and every r11u535 and v11u535 case still reads EQUAL. |
| R11V535_GENFORMAL_OFF | § tpPackedFormalWrap535 (src/TaskFuncEmit.cpp) | The README's "generate-scope function abstains" did not hold. tools/probe/v11u535repro/cases/tpf/f18_gen_formal (a function in a generate block with formal `T [1:0] v`) went from DD7 to DD33, both CMP! YS_DIFF. Golden's definition formal is `unsupported_typespec T`, and the elaborated io_decl binds T's default object with no dims. | Abstain when the subroutine's parent scope is not the type parameter's scope, the same boundary as § tpRetBindsDefault535. f18 is back to DD7 (the pristine bytes). |

## Reproduction (797f3109f: pristine md5 d5020d5a, patch as delivered 72324921)

All 42 implementer cells reproduce: verdict, dump-line count and yosys
verdict, in both columns (30 tests/probe cases plus 12 tools/probe
residues). `R11U535_OFF=1` gives the pristine bytes on all 42.

## Final binary (3487ab117 + verified patch, md5 a6c658c9) against the 3487ab117 control rows (/tmp/int532)

| stage | result |
|---|---|
| probe, full stage (35199 cases) | 0 moved away. 90 moved up: 72 NOT_EQUAL -> EQUAL, 17 NOT_EQUAL -> STRICT_NOTEQUAL, 1 STRICT_NOTEQUAL -> EQUAL. The list is in probe_movers.csv. The 63 new cases (30 r11u535 + 33 v11u535) read EQUAL 63. |
| uhdm2rtlil corpus, both modes (3066 rows) | 0 moved away. 6 moved up: iface_method_call_type_param_inst and lrm_parameter_signed d/t CMP_NOTEQUAL -> CMP_EQUAL strict-equal; typeparam_cast_port_actual d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:fullname(1) |
| Surelog suite minus the fenced tests, both modes (1758 rows) | 0 moved |
| sv-tests, all rows (2346) | 0 moved through slang-uhdm. 1 Surelog-side row changed: generated/rsd/rsd.sv TIMEOUT -> SURELOG_CRASH (golden producer, not our binary) |
| downstream, full stage (1533 rows) | 2 EQUIVALENT -> IDENTICAL (iface_method_call_type_param_inst, lrm_parameter_signed), 0 moved away |

typeparam_cast_port_actual is a mover the implementer did not predict. It is
a cast-name conversion that stops at a full-name difference.

## Switch-off identity (final binary)

- `R11U535_OFF=1` equals the 3487ab117 pristine bytes on every case of the
  grid (102 of 102: the implementer's 42 and these 60).
- Each law switch alone reverts only its law. Where nothing fires, every
  switch, `R11V535_OFF` and both V switches equal pristine (37 cases).
- 20 random tests/probe cases: 20 of 20 identical (`R11U535_OFF=1` vs pristine, same output path).
- 20 random uhdm2rtlil rows, both modes (40 databases, same work directory, old output deleted): 40 of 40 identical.
- The two random samples ran on the first patched binary (73ef8c71, before
  the CASTSCOPE fix). A redraw on the final binary was queued behind the
  master's sweep on the shared lock and was cancelled. Both fixes sit inside
  the law's own `lawOn` branch, so `R11U535_OFF=1` cannot reach them. The
  102-case grid above ran on the final binary.

## Attack grid (cases/, final binary; pristine = 3487ab117; verdicts uhdm-cmp, strict, yosys flow)

Axes: signed and unsigned parameters, typed (int, integer, byte,
logic signed [7:0], bit signed [15:0], signed [7:0]), implicit, ranged;
negative, positive, computed and wide values; overrides by literal, by
expression, by parameter, positional, defparam; several instances; interface,
class, generate and package. Type-parameter casts, returns and formals with
struct, enum, vector, bit, scalar, typedef and type-parameter defaults and
overrides, in a module, an interface, a modport import, a task, a class, a
generate block, a localparam type, a typedef of T and a parameter value.

| case | pristine | final | home |
|---|---|---|---|
| sgn/a03_unsigned_minus_one | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a04_signed_pos_expr | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_bit_signed__15_0_ | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_byte | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_int | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_integer | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_logic_signed__7_0_ | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a05_typed_signed__7_0_ | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a11_override_param_expr | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a13_three_insts_wide | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a14_default_from_param | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a18_positional | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a20_chain | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a21_unsigned_override_neg | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| sgn/a24_signed_override_big | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a26_signed_neg_shift | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a27_pkg_param_ref | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpc/b03_enum_default | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpc/b14_tp_default_other_tp | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpc/b17_cast_name_clash | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpc/b18_inst_in_gen | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpc/b19_signed_cast_of_tp | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpf/f11_struct_formal_dims | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpf/f12_multidim | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpf/f16_override_int | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpf/f19_two_formals | CMP! S! YS_STAT:OK/NOGATES | CMP= S= YS_IDENT | tests/probe |
| tpf/f21_scalar_default | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpf/f22_formal_plus_ret | CMP! S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpr/r01_struct_ret | CMP= S= YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpr/r02_bit_ret | CMP= S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpr/r04_enum_ret | CMP! S! YS_IDENT | CMP= S= YS_IDENT | tests/probe |
| tpr/r07_scalar_default | CMP= S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| tpr/r08_iface_ret_override | CMP= S! YS_DIFF | CMP= S= YS_IDENT | tests/probe |
| sgn/a01_big_int_default | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| sgn/a02_unsized_hex_all_ones | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| sgn/a10_defparam | CMP! S! YS_STAT:OK/FAIL | CMP= S! YS_STAT:OK/FAIL | tools/probe |
| sgn/a15_iface | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| sgn/a16_class | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| sgn/a19_gen_localparam | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| sgn/a23_one_bit_lit | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| sgn/a25_unsigned_big_default | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| tpc/b02_struct_default | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| tpc/b04_typedef_default_two_insts | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| tpc/b06_localparam_type | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpc/b08_gen_for_cast | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| tpc/b10_typedef_of_tp | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpc/b12_task_cast | CMP! S! YS_DIFF | CMP= S! YS_DIFF | tools/probe |
| tpc/b15_cast_in_param | CMP! S! YS_IDENT | CMP! S! YS_IDENT | tools/probe |
| tpc/b16_iface_modport_func | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| tpf/f13_bit_default | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpf/f14_typedef_default | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| tpf/f15_task_output | CMP! S! YS_DIFF | CMP= S! YS_IDENT | tools/probe |
| tpf/f17_class_formal | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpf/f18_gen_formal | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpf/f20_unpacked_too | CMP! S! YS_DIFF | CMP! S! YS_DIFF | tools/probe |
| tpr/r03_typedef_ret | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| tpr/r05_overrides | CMP! S! YS_DIFF | CMP! S! YS_IDENT | tools/probe |
| tpr/r09_gen_func_ret | CMP= S! YS_DIFF | CMP= S! YS_DIFF | tools/probe |
| tpr/r10_class_ret | CMP= S! YS_DIFF | CMP= S! YS_DIFF | tools/probe |
| tpr/r11_dim_ret | CMP= S! YS_DIFF | CMP= S! YS_DIFF | tools/probe |

No cell is pristine-right and final-wrong. The only pristine-to-patched
dump growth left is r03 below, and its yosys verdict improved.

## Residues (first differing object; ranked by downstream effect)

1. **sgn a10_defparam**: `defparam u1.K = -5` over `parameter signed K = -2`.
   Ours writes the value string `UINT:-5` with vpiConstType 7, so the plugin
   fails (`stoll`) on our database in both columns. Golden is `INT:-5`. The
   law fixed the size and the typespec (CMP! -> CMP= S!). The value string
   comes from the defparam path, which predates this pass.
2. **ibex PMPRstAddr / PMPRstCfg** (implementer's uar u01-u05): not taken. It
   is a twin of § pkgPatParamSubst523 for an unpacked-array parameter's
   default or override, CompileExpression.cpp:1067-1100.
3. **tpf f13_bit_default** (`T [3:0]` with T = `bit [1:0]`): golden writes a
   packed_array_typespec, ours a bit_typespec. The law covers logic_typespec
   only. **f20_unpacked_too** (`T [1:0] x [2]`): the formal still spans
   type..dims, so the law does not fire on an unpacked formal. **f17_class_formal**
   (class T) abstains by design.
4. **sgn a01 a02 a23 a25** (wide or sized literal defaults): ours puts a
   literal-width range on the int_typespec and golden has none. This is the
   same family as r11u535 g17. a02 decompiles as `'hFFFFFFFF` where golden
   writes `32'hFFFFFFFF`.
5. **tpr r03_typedef_ret, tpc b04, tpf f14** (typedef default of T): the
   return and formal now bind the right default (yosys YS_DIFF -> YS_IDENT on
   r03 and f14). The typedef object is still shared differently: golden keeps
   a design-parented w6_t plus a type-parameter-parented copy, and ours
   re-parents the design one. r03 grew DD36 -> DD44 and is still CMP!.
6. **tpr r09 (generate function) and r10 (class)**: return T abstains, as the
   law states. Strict line/col only.
7. **tpc b02 b06 b08 b10 b12 b15 b16, sgn a15 a16 a19**: object differences
   that predate this pass (struct-default cast copies, localparam type,
   generate-for casts, typedef-of-T name, task formal span, interface
   cont_assign, class parameter, generate localparam). They improved or were
   unchanged.
