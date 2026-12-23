# Pass 686 (r11u686repro): the one struct of a type parameter, a member's packed-array bound kept

Implementer pass on base eaced6b41 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4).  Direction everywhere: LHS / golden = Surelog, RHS = ours.
No independent verifier ran on this pass yet; the campaign's verify pass follows.

## Table by cause (targets of the brief; key distance base -> this pass, default / testflags)

| test | distance | what differs (golden vs ours) | cause | taken |
|---|---|---|---|---|
| uhdm2rtlil struct_member_typeparam_array | 18 / 18 -> **0 / 0** (STRICT_EQUAL) | (1) the type parameter's anonymous struct: golden ONE object at the last net, member refs named through it; ours a twin copy per signal and the parameter's own, the twin's names bare; (2) the member `entry_t [N-1:0] arr`'s bound: golden the operation `N-1` (`work@dut.bundle_t.arr.N`), ours folded | (1) a twin of the type parameter's struct (typeParamStructLastNetParent273 abstained for twins, pass 681 took only the whole-assign reset); (2) the module typedef's packed array over a named element folded its bounds | yes: § tpStructTwinIsOneObject686, § memberNamedPkdBoundKept686 |
| uhdm2rtlil typeparam_default_twin_inst | 18 / 18 -> 18 / 18 | golden clones the relayed type parameter's typespec per overriding instance (`leaf #(.T(T))`), parented at each instance's type_parameter or unparented by a cont_assign; ours shares one object | the relay clone per instance of a non-aggregate type (pass 577 names, pass 637 copies only structs); cases/K k02 is its minimal reproduction | no |
| uhdm2rtlil typeparam_relay_member_range | 22 / 22 -> 22 / 22 | a localparam substituted inside an elaborated port actual's hier_path part select; orphan constants; resp_t's parent | value substitution in a port actual, not decoded | no |
| uhdm2rtlil net_whole_assign_genscope_inst | 11 / 11 -> 11 / 11 | two int_typespecs swapped (the `Seed` parameter's, the function formal's), the `mask_t` W operation, constants' parents | several causes, not decoded | no |
| uhdm2rtlil packed_typedef_elem_select | 14 / 14 -> 14 / 14 | typedef copies of a packed array element | pass 682's ground | no |
| uhdm2rtlil genfor_local_unpacked_array_pattern_assign | 12 / 12 -> 12 / 12 | generate-for local unpacked array | pass 674's ground | no |
| uhdm2rtlil genscope_fifo_dyn_write | 12 / 12 -> 12 / 12 | a type-parameter element packed array variable in a generate scope | pass 674's ground | no |
| uhdm2rtlil instance_array_port_slice | 25 / 25 -> 25 / 25 | implicit `logic_net NUMWAYS` | pass 662's ground | no |
| Surelog ClassScopedClassTypedef | 10 / 13 -> 10 / 13 | the class typedef rename, the `int` default's parent | pass 672's ground | no |
| Surelog ClassScopedTypedefMember | 18 / 38 -> 18 / 38 | the same | pass 672's ground | no |
| Surelog FuncStruct | 12 / 10 -> 12 / 10 | a package function's constant binds a cloned `sha_word_t` | pass 675's ground | no |
| Surelog MultiDimParamFuncCall | 23 / 33 -> 23 / 33 | the evaluator | not decoded | no |

## Laws

### § tpStructTwinIsOneObject686 (src/UhdmExporter.cpp, typeParamStructLastNetParent273; switch R11U686_TWINONE_OFF)

Golden writes ONE struct for a type parameter's anonymous struct default,
and every signal of the type binds it, whatever writes the signal (grid T:
no write t01, `always_comb` t03, a member write t04, two instances t06).
That struct's parent follows typeParamStructLastNetParent273's rules:
- a net-kind struct goes to the last signal of the type (t02, t09, t28);
- a variable-kind struct stays at the type parameter (t01);
- a whole continuous assignment or an initializer unparents it.

When the members name another type parameter, ours wrote each signal a twin
copy, and law 273 stood aside for twins (TPSTRUCTNET_TWIN). Pass 681 handled
only the case where a whole assignment resets the twin. The law now treats the
signal of a twin as the signal of the parameter's struct, rebinds the twin's
references (twinRef681v) to the parameter's struct, and lets 273 parent and
rename it.

The law abstains in two cases, and the struct keeps the base's bytes:
- an unpacked array with an initializer (t17: golden has a second struct there);
- an instance with a task or function whose formal or return type is anonymous
  (t34: golden's one struct carries the formal's span, and ours writes that
  formal a logic_typespec).

### § tpStructNetInitResets686 (same function; switch R11U686_INITRESET_OFF)

A declaration with an initializer (`bundle_t c = f;`, with or without `var`)
of a signal whose struct is net-kind is a net declaration assignment in
golden. Golden writes it as a cont_assign, and writeCont_assign's reset leaves
the struct unparented (t16, t18, t19, t29). Ours writes that signal as a
variable with an initializer and no cont_assign, so the reset is read here.

A variable-kind struct declared with `var` and an initializer stays at the
variable (t30). The initialized signal itself is still a struct_var in ours
where golden has a struct_net and a cont_assign. That is another cause, so the
law's cases are residues: nearer to golden, not equal.

### § memberNamedPkdBoundKept686 (src/TypeEmit.cpp mkBound, and the bound renaming in typeParamStructLastNetParent273; switch R11U686_MEMBERPATBOUND_OFF)

A struct or union member written as a packed array over a named element
(`ap::entry_t [N-1:0] arr`) keeps its bound as written when the bound is not a
literal: an operation, a parameter reference or a call, all named through the
member (`work@dut.bundle_t.arr.N`). This holds for a module typedef and for a
type parameter's default (grid R: r03, r08, r11, r12, r16, r17, r20, r21,
r24 union, r25 to r29). Ours folded such a bound to a constant.

The boundaries:
- a literal bound stays a constant (r13);
- a package typedef folds (r15);
- a typedef in a generate block is not measured (r23), and the law stays off
  there (it requires an instance body home).

## Grid coverage (it8, both modes)

Grids T (t01..t34), R (r01..r29) and K (k01..k07), plus passes 681 (r and v),
273 (r and v), 637 and 577: 345 cells per mode.

- Strictly equal: 266 cells on this pass, against 220 on the base.
- No cell that was equal on the base left equal.
- lcobjects: no FLAG in either mode; no new key above both golden's count and
  the base's.
- Pass 681's residues c07, c08, c09, c17 and l03 now read STRICT_EQUAL in both
  modes. They stay in that pass's tree.
- With `R11U686_OFF=1`, the output is byte-identical to the base on t02, t10,
  t17, t26, r03 and r25.

## Residues (tools/probe/r11u686repro/cases)

- t07: the overriding instance's `$unit` typedef endcol and parent.
- t10, t11, t15, t16, t18, t19, t29: the initialized signal is a struct_var in
  ours, where golden has a struct_net and a cont_assign. Nearer to golden.
- t17: an unpacked array with an initializer. The law abstains (same as the base).
- t20, t30: the endcol of the `var`-declared struct_var.
- t31 (`wire bundle_t b = f;`), t32 (interface): same as the base.
- t34: a function formal of the type. The law abstains (same as the base).
- r15: a package typedef (another arm).
- r23: a generate typedef. Not taken.
- K (k01..k07): the relay clone per instance. k02 differs, as on the base.

## Predicted movers (written before the gate)

- uhdm2rtlil struct_member_typeparam_array, default and testflags:
  CMP_FAIL -> EQUAL (conversions).
- New probe cases tests/probe/r11u686repro (19 under T, 21 under R): EQUAL.
- Possible content moves without a status change in open rows that carry a
  type parameter's anonymous struct with a member naming another type
  parameter, or a member packed array over a named element with a parameter
  bound (cva6-like struct parameter rows).
- No regression.

## Gate (probe, surelog, uhdm2rtlil; exit 0)

    probe      regressions=0 conversions=2 changes=1 only-fresh=40 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Against the prediction:

- uhdm2rtlil struct_member_typeparam_array, default and testflags:
  CMP_NOTEQUAL -> CMP_EQUAL, as predicted (strictly equal on the grid).
- The 40 new cases read EQUAL, as predicted.
- Not named in the prediction, same family (an unpacked array of a type
  parameter's anonymous struct; § tpStructTwinIsOneObject686 removes the
  twin): r11u206repro/cases/TE/e17 (STRICT_NOTEQUAL endline -> EQUAL) and
  r11u273repro/cases/TP/t10_unpacked (STRICT_NOTEQUAL fullname -> EQUAL).
- CHANGE r11u112repro/grid/k/k14_unpacked, fullname(10) -> fullname(12).
  Toward golden: key distance 0/19 -> 1/1 (the twin's 19 objects are
  gone; the struct's endline and endcol now match golden). The fullname
  count rises because the member ref_typespecs of the one struct, whose
  fullname golden writes `work@top.u.u.a` and ours `a` (pass 112's
  ground, unchanged), are now reached on three more paths. The one key
  left: golden parents the struct to `struct_net u`, ours leaves it
  unparented.

## Content scan against the base's control sweep

90 pairs moved in content: 40 are the new cases, 5 are the gate's movers
above (3 probe cases, struct_member_typeparam_array in two modes), 45 are
Surelog rows (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave) and
uhdm2rtlil rows (the ibex_* rows, prim_lfsr_perm). The base binary, run in
this pass's checkout on each of those 45 rows' own command lines, writes
the same bytes as this pass's binary: the checkout path in a `__FILE__`
string, not content. No open suite row moved.
