# Pass 711 (r11u711repro): a plain interface port view types the pattern a parameter initializer reads

Implementer pass. No independent verifier has run on this pass yet.

## Table by cause

Rows read on the base (d0e4167b2) in both modes, golden against ours, with
`uhdm-cmp`, the strict comparator and dumps. Distances are `all/vis`: the
object keys golden and ours do not share, with and without the parent in the
key (the near-golden ranking's measure). The default mode comes first, then
the testflags mode.

| Row | Divergence (in order) | Cause | Taken |
|---|---|---|---|
| GenForIfaceLocalparamNestedGen (s) | 1. In the child's port view `work@top.c.sub`, the CFG param_assign's Rhs operation has no reference to `p::cfg_t` named by the view. 2. The leaf constant `32` has no reference to DAT's `int unsigned` named by the view. 3. The BYT Lhs is our copy, where golden reuses the definition's parameter. The comparators do not read this one. | 1 and 2: the interface's localparam `BYT = CFG.BUS.DAT/8` is evaluated on the view's own Rhs. 3: no comparator reads it. | **§ pvMemberReadPatTsNamed711.** The row reads STRICT_EQUAL in both modes. |
| iface_port_elab_array_count (u) | 1. The interface typedef `req_t` ends at 14:34 in golden (the next declaration's end) and at 13:45 in ours. 2. The order of the package typedef listing (`cfg_t`, `hsk_t`) inside the interface. 3. A port view's `req` is a logic_var in golden and a logic_net in ours. 4. The range of `req_dly` in a port view is the `req_s_dly` range object (14:19) in golden. 5. Range constants are typed by `int_typespec` in golden. | Five causes. Two are spans and object shares, 1 and 4. | No. The chain is read from dumps only. |
| PackedEnumArrayPattern (s) | 1. The elaborated parameters Def, Idx, Pos and Desc bind a `logic_typespec (fp_pkg::fmt_unit_types_t)` copy, where golden binds a `packed_array_typespec` copy. Golden's copy holds a typedef alias, a range and an element reference `work@dut.<P>.fp_pkg::fmt_unit_types_t` to the enum. 2. The value is `UINT:21` / `6'd21`, where golden writes `BIN:010101` / `6'b010101` with const type 3 and a reference named `work@dut` to that copy. In every row cell golden's bits are the LRM's value. | 1 is the boundary of law 646, whose copy `q646` is a `logic_typespec` (residue EA/ea03 of pass 646). 2 follows the typespec kind. | No. Minimal cell: `tools/probe/r11u711repro/cases/E2/x02_enum_arr_qual`. The 706 grid E fails at the same two objects. |
| func_unpacked_table_param (u) | 1. A parameter typed by the unpacked typedef `perm_lists_t` binds an anonymous array_typespec with an extra vpiSize:1. 2. The typedef ends at 8:57 in ours and at 8:47 in golden, the end of the first unpacked dimension. 3. The line of a loop variable's int_typespec differs. 4. Golden keeps `PERM[0][i]` as a var_select, where ours folds it to a constant. | Four causes. Cause 4 is a fold golden does not do. | No. Read from dumps and the 706 grid H. |
| pattern_index_key_struct_array (u) | 1. The parameter's typespec is a packed_array in golden and an int in ours. 2. The tagged patterns `0:` and `1:` are kept, with references named `<scope>.0`. 3. The Rhs typing of the unpacked array pattern. | Index-keyed patterns are kept as tagged_pattern. | No. |
| struct_alias_array_pattern (u) | 1. The `rule_t [1:0]` parameter binds the bare struct `rule_t` in golden: Surelog drops the packed dimension of a typedef alias. 2. Golden therefore keeps the value as a pattern operation, where ours folds it to a constant. | 1 is a Surelog typing quirk; 2 follows from 1. | No. |
| pkg_param_cast_width (u) | 1. The owning package of a copy is `sha3_pkg` in golden and `kmac_pkg` in ours. 2. vpiSize 256 on the pattern operation. 3. Golden keeps a ref_obj to `kmac_pkg::AppCfgLcCtrl`, where ours writes the operation. | Several causes. | No. |
| default_pattern_enum_elem_rows (u) | 1. Golden folds enum constants inside the patterns to `INT:<n>` of size 2, where ours writes `ref_obj (pack::PARALLEL)`. 2. Further on, the same fold at every element. | A value fold of golden's evaluator. No rule was found on pairs. | No. |

Shared causes: none among these rows. Pass 706's chain notes for the
first row (the "extra BYT parameter" and "struct copies differ in the
unreached section") are not comparator divergences. Once 1 and 2 are
fixed, the row is STRICT_EQUAL.

## The law: § pvMemberReadPatTsNamed711

- **Switch:** `R11U711_PVMEMBERREADTS_OFF`.
- **State:** `PvMemberRead711` and `pvMemberRead711()` in `src/law/LawState.h`.
- **Sites:**
  - `src/ModuleEmit.cpp`: `pvMemberReadPatTs711`, the record, taken at the interface-port view site in `emitInstance` after `emitInterfaceInstance` returns. Plain views only (`connMp9` empty).
  - `src/ParamEmit.cpp`: `pvMemberReadPatTsDrain711`, the stamp, which runs design-final after `ifPortViewPas419`.

**The rule, stated over the source.** Take an interface port declared without a modport and connected without one, and an interface parameter whose type is a struct and whose port-view Rhs is a pattern operation. Suppose a parameter initializer of the interface reads a member chain `P.a` or `P.a.b...` of that parameter (a localparam or a header parameter, inside any expression, `$clog2` included). Then in that port view:

- the Rhs operation gets a reference named by the view (`work@top.c.sub`) to P's struct typespec;
- the constant at the end of the chain gets a reference named by the view to its member's typespec.

Each is written only when the object has no reference yet. An inner pattern operation keeps the unnamed reference it already holds. A chain that ends on a struct member, which is an operation, types only the outer operation (p10). This is UHDM ExprEval's hierarchicalSelector walk on the view's own Rhs, the walk that `patNestedMemberReadInPlaceTs570` quotes for the home view.

**Clauses and pairs** (`CLAUSES` holds the same lines):

- (B) The interface reads a member chain in a parameter initializer: p01_row against p14_noread. The two differ only in `BYT = CFG.BUS.DAT/8` against `BYT = 4`.
- (B) The read stands in a parameter initializer, not in a variable's packed range: g14_plain_default against g13_range_read.
- (B) Only the end constant is typed: g12_flat_default (reads DAT) against g15_flat_second_member (reads W).
- (B) The view is a plain port's: q01_mpdecl_plain_default against q02_mpport_default. The two differ only in `bus_if sub` against `bus_if.m sub`. In the modport view golden leaves the constant of the default value bare.
- (A) A modport view of an overridden instance: golden types the end constant there too (p07_mpport). The law abstains on modport views, which are another producer.

**Axes covered.**

| Axis | Cells |
|---|---|
| Override by bare imported name | p01 |
| Default value, no override | g14, q01, g12, g15: they fail before and after on a home-view cause; the port-view objects match golden |
| Sized literal in the pattern | p11 |
| Header parameter initializer | p05 |
| `$clog2` read | p08 |
| Depth one, two and three | p13, p01, p09 |
| Two members read | p06 |
| Two views | p02 |
| Three views | p16 |
| Views inside a generate-for of three iterations | p03 |
| View inside a generate-if | p04 |
| The row's nested generate inside the child | p12 |
| Both modes | every cell |

## Grid coverage (cases P plus the G copies, 22 cells, both modes)

- **Where golden's port-view objects differ from the base:** 19 cells. The law writes golden's objects in all 19.
- **Cells that read STRICT_EQUAL in both modes on the final binary:** 8. They are under `tests/probe/r11u711repro/cases/P` with LAW files: p01, p02, p05, p11, p12, p14 (a control, equal before and after) and p16.
- **Default mode only:** p03 and p04 are STRICT_EQUAL in the default mode. In the testflags mode they are STRICT_NOTEQUAL on `fullname`: a port view under a generate block names its BYT Lhs by the view (`work@top.gk[0].c.sub.BYT`), where `portViewParamDefName130` writes `work@bus_if.BYT`. That is law 130's boundary, not this law's, and the base fails earlier in those cells.
- **The other residues** fail on causes outside this law, all of them on the base as well:
  - p06, p09: the home view's nested typing of law 570 (two members; depth three);
  - p08: the base's typed BYT Rhs constant in the port view;
  - p10: the home view's struct-leaf fold;
  - p13, g12, g15: the flat-struct package fold;
  - g13, g14, q01, q02: the home view's inner operation, which the base types and names;
  - p15: the home view.
- **Objects neither golden nor the base has:** 0 new kinds. `lcobjects.sh` flags 4 cells, each in both modes, with `idnew=1`:
  - g14 and q01: key `ref_typespec ^operation`. Golden 2, base 2, ours 3.
  - p08: key `ref_typespec ^constant`. Golden 3, base 3, ours 4.
  - p06: key `ref_typespec ^constant`. Golden 6, base 5, ours 7.

  In each of these cells the object the law adds is golden's object at the same place in the port view. The count goes above golden's because of a surplus the base already had elsewhere: in g14 and q01, the base's typed inner operation in the home view; in p08, the base's typed BYT constant in the port view; in p06, the base's home-view typing. In every cell `go_n` < `go_p`, and no unreached object is new.
- **Switch-off identity:** with `R11U711_OFF=1`, 102 runs (grids P, G, E and H, both modes) give the base's bytes.
- **Exit status:** 0 for the binary and for `uhdm-dump` on every cell in both modes. `uhdm-cmp` and the strict comparator return only their verdict codes.

## Predicted movers (written before the gate)

- **Surelog suite:** GenForIfaceLocalparamNestedGen converts in default and testflags, CMP_NOTEQUAL → STRICT_EQUAL. Other open rows with a plain interface port whose interface reads a struct parameter's member in a parameter initializer may change content, toward golden. No regression.
- **uhdm2rtlil:** no conversion expected. None of the six uhdm2rtlil targets reads a struct-parameter member in an interface parameter initializer behind a plain port. No regression.
- **Probe:** the 7 new cases (only-fresh). No regression.

## Distances of the targets (all/vis; default, then testflags)

| Row | Base | Final binary |
|---|---|---|
| GenForIfaceLocalparamNestedGen | 72/54, 70/52 | 70/52, 68/50, **STRICT_EQUAL** in both modes (551 and 459 objects). What remains is golden's unreached part. |
| iface_port_elab_array_count | 136/128, 136/128 | unchanged |
| PackedEnumArrayPattern | 142/142, 142/142 | unchanged |
| func_unpacked_table_param | 198/142, 198/142 | unchanged |
| pattern_index_key_struct_array | 198/158, 198/158 | unchanged |
| struct_alias_array_pattern | 196/194, 196/194 | unchanged |
| pkg_param_cast_width | 282/212, 282/212 | unchanged |
| default_pattern_enum_elem_rows | 357/349, 357/349 | unchanged |

## Gate (final binary, stages probe, surelog and uhdm2rtlil; exit 0)

| Stage | regressions= line | Movers |
|---|---|---|
| probe | `regressions=0 conversions=1 changes=0 only-fresh=7 only-committed=0` | r11u162verify/cases/cx/x02_pv_fold_and_nested_pat_plain converts, NOT_EQUAL → EQUAL. It is a plain port view reading `CFG.BUS.DAT` in a localparam, the law's own shape, and was not predicted by name. The 7 new cases are fresh and EQUAL. |
| surelog | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` | GenForIfaceLocalparamNestedGen, default and testflags, as predicted |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` | none, as predicted |

The svtests and downstream stages were not run, as an implementer's gate
does not. No sv-tests row is predicted to move: the law fires only on an
interface port view whose interface reads a struct parameter's member in a
parameter initializer.

## Content scan against control/d0e4167b2

The scan found 56 pairs whose content moved:

- **4 conversions:** GenForIfaceLocalparamNestedGen in both modes, and the probe case x02_pv_fold_and_nested_pat_plain.
- **7 new probe cases** (ONLY_SWEEP).
- **The open probe row r11u1repro/grid2,** NOT_EQUAL before and after. It moved toward golden: its plain views `work@top.a2.q` and `work@top.a3.q` gain the outer operation's and the end constant's named references. Golden has 4 such references per view, the base 2 and ours 4. The dump distance falls from 969 to 941 lines in the default mode and from 1287 to 1259 in the testflags mode. idnew prints nothing in either mode. The struct there is unpacked, and golden types it the same way.
- **3 RAW_STRICT_EQUAL pairs:** Tnoc in both modes and the probe case r11u123canon t07. The raw walk lists a shared object once, so these read equal only on the raw walk.
- **45 pairs of `__FILE__` noise:**
  - 36 ibex and prim_lfsr_perm rows of uhdm2rtlil, both modes;
  - 9 UVM rows of the Surelog suite: SimpleUVM, MiniAmiq, SeqDriver and ApbSlave in both modes, Scoreboard in the default mode.

  The base binary was rerun on each of these rows' own command line in this worktree. Each rerun reads STRICT_EQUAL under `--canon-fullname 2` against the gate's database, so the pass touched none of them.

No other open row moved.
