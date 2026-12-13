# Pass 704 (r11u704repro): three laws, three suite rows

Implementer pass on ten open rows chosen by distance to golden (base: the
tree after pass 699). Three causes taken, three laws, each switched; three rows
read STRICT_EQUAL in both modes. The seven other rows are read to their
chains and left, with the reason given for each.

No independent verifier has run on this pass yet (implementer's record).

## Table by cause

The distances are those of `nearvis.sh`, measured on the row's own command
line in both modes: `all` = object keys (kind, name, line, parent kind) that
golden and ours do not share; `vis` = reached keys without the parent part.
"Before" is the base binary, "after" is this pass's final binary.

| row (suite) | before all/vis (default; testflags) | after all/vis (default; testflags) | status after (both modes) |
|---|---|---|---|
| packed_struct_array_member_read (u) | 35/27; 35/27 | 2/0; 2/0 | STRICT_EQUAL |
| BitsSelectedPrimaryGenvar (s) | 62/50; 70/58 | 4/0; 4/0 | STRICT_EQUAL |
| param_default_pattern_packed_words (u) | 40/30; 40/30 | 32/22; 32/22 | STRICT_EQUAL |
| param_dyn_elem_select (u) | 49/39; 49/39 | unchanged | CMP_NOTEQUAL |
| const_func_case_chain (u) | 43/41; 43/41 | unchanged | CMP_NOTEQUAL |
| typedef_packed_alias_elem_dyn_row_select (u) | 34/28; 34/28 | unchanged | CMP_NOTEQUAL |
| ParamUnpacked2DDefault (s) | 79/67; 93/75 | unchanged | CMP_NOTEQUAL |
| param_2d_unpacked_default_map (u) | 128/112; 128/112 | unchanged | CMP_NOTEQUAL |
| struct_param_member_bit_select (u) | 151/137; 151/137 | unchanged | CMP_NOTEQUAL |
| loopvar_param_struct_elem_guard (u) | 121/119; 121/119 | unchanged | CMP_NOTEQUAL |

What is left on the three converted rows is parent-only, which the parent
comparator reads and the gate does not:
- a generate port actual `rom_digest_i[k].data`: golden leaves the root
  select's iteration constant with no parent (the base writes the same parent).
  This is 1 key on packed_struct_array_member_read and 2 on
  BitsSelectedPrimaryGenvar.
- the parent differences the base already had on
  param_default_pattern_packed_words.

### Chains, row by row (both modes read the same unless named)

**packed_struct_array_member_read and BitsSelectedPrimaryGenvar.** One
chain, three causes, all taken.

1. The top port `p_pkg::keymgr_data_t [N-1:0]` read in a generate-for. Golden
   writes a packed_array_net with a doubled struct_net element; the base wrote
   a packed_array_var (the generate-read rule of the base). Removed by
   § genReadScopedPortStaysNet704.
2. The override `.InWidth($bits(rom_digest_i[k].data))` is unvalued in
   Surelog. Golden:
   - the elab param_assign keeps `sys_func_call($bits, hier_path)`;
   - the child's `in_i` ranges hold `$bits(...) - 1` unreduced, the call
     typed by the parameter's int_typespec;
   - in a generate loop the genvar index is the iteration's UINT constant,
     and the names follow it (`rom_digest_i[0].data`).

   Removed by § ovBitsSelectMemberUnvalued704.
3. Every copy of that hier_path carries vpiExpr bound to the root net
   (`work@top.rom_digest_i`). The root select's index in the param_assign
   copy has no parent. A select past the root is named through the path:
   - `q[1].a[0].a` under the port's range;
   - `work@top.u.in_i.q[1].a[0].a` under the net's range.

   Removed by the same law.

In testflags mode the same chain held, with more copies.

**param_default_pattern_packed_words.** One cause. A generate-scope
`localparam int unsigned RepWidth = RepWidths[d-2]` over a packed parameter
table is typed in golden by an unnamed logic_typespec of the table's element
(`[31:0]`, unparented, at the declared type's span). The base typed it with
the int_typespec. Removed by § genLpTableSelElemTs704.

**param_dyn_elem_select** (not taken). Read three deep:
1. Parameter `UT` typed by the package typedef `fmt_ut_t` (a packed array of
   an enum). Golden binds a packed_array_typespec clone of `fmt_ut_t` with its
   range and enum element. Ours binds a logic_typespec without a range. The
   laws pkgEnumArrayTdAgg646 and pkgAggArrBoundReduce658 abstain here.
2. Its enum element's `ref_typespec` and its three enum_consts are missing
   (3 copies each).
3. The operands of the constant at 21:8–22:26 in the select arithmetic sit
   unparented in golden.

The first cause overlaps pass 701's packed-enum pattern ground (PackedEnumArrayPattern), so it was left.

**const_func_case_chain** (not taken).
1. The constants returned by the package function carry a `ref_typespec` to
   the function's int return typespec in golden (10 keys). That is an effect
   of Surelog's evaluator executing the function; there is no rule on pairs.
2. The `fmt_logic_t` / `ifmt_logic_t` typedef ranges keep `NUM_FP - 1` as an
   operation where ours folds.
3. The package copies of those typedefs, `pk::ifmt_logic_t`, are present in
   ours and absent in golden.

**typedef_packed_alias_elem_dyn_row_select** (not taken).
1. The `$unit` typedef listings: golden spans `LineT` at 23:3 and `WordIdx`
   at 11:9 unparented. Ours binds the variables' own copies. This is pass
   695's residue.
2. A genvar-conditioned port actual `i == 0 ? seedA : seedB`: golden folds it
   per iteration to a ref_obj, ours keeps the operation.
3. `InsnPath` / `LineT` reference typespecs under the logic_var (ours only).

**ParamUnpacked2DDefault and param_2d_unpacked_default_map** (one chain, not
taken).
1. The function's `ret` is a ref_var in golden, a packed_array_var in ours.
2. Golden writes an implicit net `work@dut.ret`.
3. `'{default: ...}` is expanded to array_expr in golden, and the `map_t`
   reference typespec differs.
4. `build_map()` folds.

The first cause (a function's return variable kind under a parameter's
default pattern) was not proven on pairs in this pass, so it was left.

**struct_param_member_bit_select** (not taken).
1. The package param_assign `CFG_FN = build(CFG)`: golden writes the
   operation with CFG's pattern substituted; ours writes func_call(build) over
   ref_obj(CFG).
2. The `p::cfg_t` struct_typespec copies at 24:34 with their members
   (5 each).
3. The `bit [3:0]` member typespecs (7 copies).

This is the evaluator's substitution with no rule on pairs in reach.

**loopvar_param_struct_elem_guard** (not taken).
1. The module's import copy of the pattern-valued package parameter `Info`:
   golden writes the full pattern operation tree (opType 75, tagged_patterns);
   ours writes an empty constant.
2. The 12 tagged_pattern ref_typespecs.
3. The `p::info_t` struct_typespec copies with members.

This is pass 694's ground.

## Laws

### § genReadScopedPortStaysNet704 (ModuleEmit.cpp, R11U704_GENREADNET_OFF)

A top port whose packed-array-of-struct element is READ from a generate scope
stays a packed_array_net when all of the following hold:
- the element type is written `::`-scoped;
- it is a package type;
- the struct passes the strict net scan;
- the port is declared without `var`.

The base's generate-read rule made it a variable. Golden keeps the net
whatever reads it: a continuous assignment, `always_comb`, a child port
actual, a `$bits` override, the whole element. It does so for generate-for
with 1, 2 and 3 iterations, generate-if, `wire` and inout.

Clauses: CLAUSES. Cases: tests/probe/r11u704repro/cases/NT. Residue:
cases/NT/h9_alias (a typedef of the array; the base's name difference stays).

### § genLpTableSelElemTs704 (ModuleEmit.cpp, R11U704_GENLPSELTS_OFF)

A generate-scope integer localparam whose initializer is a select of a packed
parameter table is typed by the element's unnamed logic_typespec. It extends
the module-scope paramTableSelElemTs528 into the generate-scope localparam
drain, giving the package instance as 528 does.

Cases: tests/probe/r11u704repro/cases/GL. They cover:
- generate-for with 2 and 3 iterations, generate-if, nested generate;
- three instances with overrides;
- a port reader;
- a literal index;
- a negative value.

Residues (CLAUSES names each):
- cases/GL/gs03_int_noread
- cases/GL/gs08_pkg
- cases/GL/gs13_two_sel
- cases/GL/gs14_int_ca_expr
- cases/GL/gs17_bit_param

### § ovBitsSelectMemberUnvalued704 (ParamEmit.cpp, TypeEmit.cpp, UhdmExporter.cpp; R11U704_OVBITSSELMEM_OFF)

An override actual `$bits(x[i].m)`, a member reached through a select, is not
valued by Surelog. `$bits(x[i])`, `$bits(x.m)` and `$bits(x.m[i])` fold.

**Writer half (ParamEmit).** The instance's elab param_assign keeps the call.
The parameter joins the base's misevaluated set. In a generate loop, a genvar
index becomes the iteration's constant. The root select's index in this copy
is unparented.

**Reader half (TypeEmit).** A bound naming the parameter holds a copy of that
call:
- at the use site's span;
- typed by the parameter's declared typespec, looked up by name in the
  definition's table when the instance is not the first;
- under the reader's naming: no full name on the hier_path; selects past the
  root and member references are named through the chain.

A bound built under a stale scope (the body of an earlier instance) reads the
parameter of its declaration's own instance, so a sibling instance with a
valued override keeps its folded bound (c_mixed and c_mixed2).

**Drain (UhdmExporter, end of exportDesign).** Every recorded hier_path
binds vpiExpr to the root signal, found by name from the instance's parent
outwards through generate scopes.

The law abstains in two shapes:
- when another parameter of the instance reads the parameter (golden moves
  the param_assign's own call object into that parameter's operation; residue
  cases/OB/c_reader);
- when the call is nested in an expression (residue cases/OB/c_plus).

Cases: tests/probe/r11u704repro/cases/OB, which covers:
- module scope and generate-for (2 and 3 iterations), generate-if;
- two instances, mixed valued/unvalued siblings in both orders;
- scoped and imported types;
- nested selects `q[1].a[0]`.

## Measurements

Grids live in scratch, and the equal cells are copied to
tests/probe/r11u704repro/cases. Every case reads STRICT_EQUAL in both modes on
the final binary:
- 56 cases;
- `lcobjects.sh` on every grid in both modes: no FLAG (idnew=0, go_n never
  above go_p).

All three switches set give the base's bytes on 24 cell/mode runs. Each switch
alone undoes only its own law.

## Predicted movers (written before the gate)

- Surelog suite: BitsSelectedPrimaryGenvar, default and testflags,
  CMP_NOTEQUAL -> STRICT_EQUAL.
- uhdm2rtlil suite: packed_struct_array_member_read and
  param_default_pattern_packed_words, default and testflags,
  CMP_NOTEQUAL -> STRICT_EQUAL.
- No other row changes status; no row leaves EQUAL.

## Gate (final binary, stages probe, surelog and uhdm2rtlil): exit 0

The gate's regression lines:
- probe: `regressions=0 conversions=0 changes=0 only-fresh=56`. The 56 new
  cases of this pass are all EQUAL (strict).
- surelog: `regressions=0 conversions=2`. BitsSelectedPrimaryGenvar converted
  in default and testflags.
- uhdm2rtlil: `regressions=0 conversions=4`. packed_struct_array_member_read
  and param_default_pattern_packed_words converted in default and testflags.

The movers match the prediction exactly.

## Content scan (gate against the control sweep of the base)

107 pairs moved content.
- The 6 pairs of the three converted rows are this pass's.
- ibex_top moved toward golden through § genReadScopedPortStaysNet704
  (`ram_cfg_icache_tag_i` / `ram_cfg_icache_data_i` become the
  packed_array_net with struct_net element that golden writes). This is a
  held-out confirmation of the law, on a row that stays open.
- The other pairs move with the path of the checkout, not with this pass:
  - the UVM rows (MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave);
  - the other ibex_* rows, prim_lfsr_perm and Tnoc (raw, equal).

  The control sweep ran in another checkout, and its databases carry path
  strings: `$error` constants with other columns, `__FILE__`. Rerun on the
  row's own command line in one place, the base and the final binary give the
  same bytes for every one of them.

Every moved open row has a smaller key distance to golden than in the
control, and no key above golden's count.
