# Pass 708 (r11u708repro): eight open rows read by distance

Implementer pass on base 3a027a8e6. No independent verifier has run yet:
this pass ships as a patch for one.

## Causes, by the rows they move

| Cause | Law (switch) | Rows it moves | Rows it finishes |
|---|---|---|---|
| C2: a generate-block parameter typed by a package typedef of a packed array of another typedef (§ pkgNamedDimsTdNoLawSCopy695's L) | § genLpNamedDimsTdClone708 (`R11U708_GENLPNAMEDDIMS_OFF`) | stamped_gen_param (u) | none alone |
| C3: a definition-view generate-block parameter's right side is a path written by the SEL writer | § defGenLpPathSel708 (`R11U708_GENLPSEL_OFF`) | stamped_gen_param (u) | none alone |
| F1: an own parameter shadowing the wildcard import of the same name, whose default reads it, keeps the import's assembled BIN constant in its phantom | § phantomKeepsAsmImportConst708 (`R11U708_PHASMCONST_OFF`) | ff_nested_cfg_guard (u) | none alone |
| C1: the value of an element select of a package struct parameter's member typed by the element of a fresh copy of the member | § genLpElemSelMemberClone708 (`R11U708_ELEMSELCLONE_OFF`) | stamped_gen_param (u) | stamped_gen_param, with C2 and C3 (STRICT_EQUAL both modes) |
| F2: the definition listing of an overridden module folds its default to the package constant; the overridden instance's value is folded | not taken (measured below) | ff_nested_cfg_guard | |

stamped_gen_param converts (STRICT_EQUAL in both modes, second round).
The two rows the brief put first move toward golden (distance = object keys golden and ours do not share,
idlist, default mode; `all` with the parent in the key, `vis` without):

| Row | before all / vis | after all / vis |
|---|---|---|
| stamped_gen_param | 227 / 215 | 158 / 154 after round one; 76 / 72 (oo 2 / 0, unreached and parent keys) after round two |
| ff_nested_cfg_guard | 376 / 360 | 327 / 309 |

## Measured chains

stamped_gen_param (both modes alike):
1. C3, definition view: `localparam q2::row_t UT = q2::IMPL.UnitTypes[grp]`
   in a generate block. Golden's hier_path is parented at the param_assign
   and spans the `q2::` qualifier, the bit_select is named by the member
   through the bracket, its index hangs at the select. Ours wrote the CFC
   shape. Removed by § defGenLpPathSel708 (scratch build b2, b4).
2. C2, both views: the parameter's typespec. Elaborated: golden an
   unlocated deep clone of L; definition: L itself. Ours a located copy
   over the shared element. Removed by § genLpNamedDimsTdClone708 (b4).
3. C1, elaborated: the value constant's typespec. Read by the object in
   golden's dump: the constant's ref_typespec reads a bare `row_t` whose
   parent is a ref_typespec `q2::q2::impl_t::UnitTypes`, the element ref of
   an unreached `logic_typespec` 14:5 (the member's `row_t [0:1]`), itself
   the actual of a ref under an unreached, unlisted typespec_member
   `UnitTypes` parented at the package struct `q2::impl_t`. One such chain
   per generate iteration (two in the row), each referenced by its one
   constant only. It is neither the package listing's member (whose element
   is L, `q2::row_t`), nor an import copy, nor the parameter's clone of
   § genLpNamedDimsTdClone708: Surelog's reduceExpr deep-clones the member
   at the select. Inside it every typedef copy is named bare (`row_t`, and
   the alias target `ut_e` where the listing reads `q2::ut_e`). Ours built
   no such chain, so neither earlier attempt could reach it (round one).
   Round two: § genLpElemSelMemberClone708 clones the top package struct's
   typespec_member (UHDM clone_tree, uniquified), parents it at the struct,
   names the chain's typedef copies bare and binds the element. Scratch
   builds: b7 (clone, the element renamed only) uhdm-cmp NOT_EQUAL at the
   alias target `q2::ut_e` against golden's `ut_e`; b8 (every typedef copy
   in the chain bare) STRICT_EQUAL 1092 objects default, 1002 testflags;
   b9 = final2 (abstains on a module parameter base, H h02) the same.
4. C4, parent only: the port connection's width expression under an
   indexed part select carries a parent golden does not write
   (`gen_grps.u.a.a_i`). Grid D: equal on both binaries (the comparators
   do not read it). Not taken. With `--parent 3` the row reads 6 parent
   differences: these two constants and, in the child `u`'s parameter
   `UT` (an older law's unlocated clone of `q2::row_t`), the alias chain
   `ut_e` / `q2::ut_e` parented at the package or nothing where golden
   parents them at their refs. `idnew` prints nothing on the row.

ff_nested_cfg_guard (both modes alike):
1. F1: the elaborated phantom param_assign of `CFG` kept the own default's
   func_call `buildCfg(setUserCfg())`; golden keeps the import's packed BIN
   constant. Removed by § phantomKeepsAsmImportConst708 (b1).
2. F2: the definition listing of `child` (overridden by `dut` with
   `.CFG(CFG)`) holds the folded BIN constant in golden at the `cfgp::`
   span, ours the func_call; the overridden instance `u_child`'s parameter
   holds golden's BIN value, ours none. Without any import (cell F f16) the
   same, so this is not F1's: a definition default folded independently of
   the instances. Next divergence after F1. Not taken.
3. The unreached phantom: golden keeps the import copy `CFG` (23:25)
   under an unparented copy of the package's param_assign; ours leaves it
   parented at the module with a full name (idnew on F f09, f14, f17).
   Residue of F1.
4. Strict, two objects: the ref_typespec under the assembled member
   constant `setUserCfg()` (23:44) is named `cfgp` in ours, read through
   the member (`<in>cfgp::cfg_t.u`) in golden (F f09). Residue of F1.

The other six rows, first divergence (default mode, pristine), read off
the comparators. They were read one divergence deep only: no scratch
build removed any of them in this pass (short of the brief's three):
- struct_array_param_pattern: an enum cast `key_sel_e'('0)` inside a
  pattern (32:63) is a folded UINT constant in golden, an operation in ours.
- FuncStructVal: `$unsigned(...)` inside a function's struct value is a
  sys_func_call parent in golden; ours parents at the param_assign.
- OverriddenTableSelect: an overridden table parameter's select is an
  operation (8:39) in golden, ours folded to a constant (19:87, 139503).
- struct_param_indexed_member_read: parent-only on the operands of 19:17
  (vis distance unchanged by parents); first comparator failure deeper.
- ibex_dummy_instr: a range bound `LfsrWidth-1` (720:18) folded to INT 31
  in golden, an operation in ours.
- prim_lfsr_perm: in the control sweep (main checkout) uhdm-cmp's first
  report is a 160-bit constant at 53:59: golden a BIN constant whose
  ref_typespec reads a logic_typespec at 53:13. (Read in a worktree, rows
  whose sources use `__FILE__` differ from the cached golden first in that
  path string; such rows are read under `--canon-fullname 2` or on the
  control's pair.)

## Laws

- § phantomKeepsAsmImportConst708 (src/ParamEmit.cpp, in the § 547 phantom
  loop): see CLAUSES. Abstains when the instance overrides the parameter.
- § genLpNamedDimsTdClone708 (src/ModuleEmit.cpp: the elaborated drain of
  generate-block parameter typespecs, and emitDefGenStmts): see CLAUSES.
  Abstains on a module-level parameter, a whole struct member value
  (golden: the member's typespec, A a14, B b02), and binds no value
  typespec for an element select (C1).
- § genLpElemSelMemberClone708 (src/ModuleEmit.cpp, the same drain):
  see CLAUSES. Abstains unless the member's element is L and the struct is
  a package parameter.
- § defGenLpPathSel708 (src/TypeEmit.cpp defGenRoute161 and the text
  hier_path builder; state defGenLpPath708() in src/law/LawState.h, set by
  emitDefGenStmts around the right side): see CLAUSES. A second select
  (`[g][1]`, golden var_select, H h07) keeps the index at the path.

## Grids

tools/probe/r11u708repro/cases: A (stamped shapes), B (value typespec by
base kind), C (module level against generate), D (port width parent), E
(C2: generate-for 1/2/3 iterations, generate-if, 2 and 3 instances,
interface), F (F1: shadow/import/name pairs, 1 to 3 instances, generate
blocks, interface, overrides), H (C3: package name lengths, member, index,
nested generate, 2 and 3 instances), K (C1: element kinds). Each cell is
judged by all objects (idnew, lcobjects, strictcmp --parent 3) against the
pristine base. The strictly EQUAL cells went to tests/probe/r11u708repro
(round one: E e01 e03 e04 e06-e10, H h08, A a02 a03 a07; round two: A a08
a11 a12 a15 a16, C c04 c05, H h01 h03 h05 h06 h10 h11 h12 h14, K k01 k06
k07; each LAW file names the laws whose switch alone breaks the cell). idnew prints keys on F
f07 f09 f12-f14 f17 f18 (F1's unreached import copy, residue 3 above) and
B b12 (one range under the clone, beside an older stray `q2::ut_e` copy
the base already writes). With all three switches off the dumps equal the
pristine binary's on nine cells.

## Predicted movers (written before the gate)

No row converts. Content moves (both modes) are predicted on
stamped_gen_param and ff_nested_cfg_guard, and on any row with a
generate-block parameter typed by a package typedef of a packed array of a
typedef, a definition-view generate-block parameter whose right side is a
path, or an own parameter shadowing a wildcard import of a function-built
struct: none of these may change status.

## Gate (final binary, `--corpus "probe surelog uhdm2rtlil"`, exit 0)

- probe: `regressions=0 conversions=10 changes=3 only-fresh=12`. The 12
  fresh are this pass's cases. The 10 conversions are older passes' open
  probe cases whose generate-block parameter path now takes the SEL span
  (§ defGenLpPathSel708; r11u117 g13, r11u174 u14, r11u294 pf09 ps10 ps11,
  r11v174 b04, v11u294 vs23, v11u498 b27 b36 b38). The 3 changes (r11u498
  ip07, v11u498 b37 b41) went from col(3 to 6) to fullname(1).
- surelog and uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- No target row converts, as predicted.

## Content scan (against the control sweep of 3a027a8e6)

74 pairs moved. The predicted ones: stamped_gen_param and
ff_nested_cfg_guard (both modes) and the 13 probe cases above. Every
other pair was rerun with the base binary on the row's own command line
from the gate's cmds.txt, in this worktree, and compared with the gate's
database under `--canon-fullname 2`: all 36 ibex pairs (prim_lfsr_perm and
ibex_dummy_instr among them), ApbSlave (2), Scoreboard (1), SeqDriver (2),
SimpleUVM (2) and MiniAmiq (2) read STRICT_EQUAL. They moved against the
control only by `__FILE__` strings and the columns those shift, because
the control was swept in the main checkout's path. Tnoc's two pairs are
RAW_STRICT_EQUAL (bytes only).

## Round two: predicted movers (written before the second gate)

stamped_gen_param converts in both modes (uhdm2rtlil, CMP_NOTEQUAL to
EQUAL). Content moves beyond round one's: rows whose generate-block
parameter selects an element of a package struct parameter's member of
typedef rows. No regression.

## Round two: gate (final2, `--corpus "probe surelog uhdm2rtlil"`, exit 0)

- probe: `regressions=0 conversions=10 changes=3 only-fresh=30` (the same
  10 and 3 as round one; 30 fresh are this pass's cases).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`: stamped_gen_param
  default and testflags, CMP_NOTEQUAL to equal, as predicted.

Content scan against the control: 92 pairs, round one's 74 plus 18 fresh
probe databases of this pass. The 45 ibex and UVM pairs, Tnoc and
ff_nested_cfg_guard are byte-identical to round one's gate databases
(read above); the 13 probe pairs are the gate's 10 conversions and 3
changes; r11u123canon t07_nested_struct_dag16 is RAW_STRICT_EQUAL (bytes
only).
