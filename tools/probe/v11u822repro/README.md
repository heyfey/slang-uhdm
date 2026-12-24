# Pass 822, verifier (v11u822repro)

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

Base: the pushed head a95dd88bc6 (passes 818, 819 and 820 as verified).
The implementer wrote the pass on an older base; the master moved the
patch with `git apply -3` (the rebased binary). Cells are run by the
campaign's cell runner (Surelog `-parse -nobuiltin -nocache`, ours
`--nobuiltin`) in four settings: d (default view), e (`-elabuhdm` /
`--elabuhdm`), ds and es (the same with `--single-unit`, the probe
stage's setting). Every verdict is uhdm-cmp, then the strict comparator.
Every run of ours exited 0 (an exit-status log per grid: empty); uhdm-dump
and both comparators ran on every cell. Object identity: every object key
(kind, name, line:col, parent kind and name; idlist23) of golden, base and
patched, the campaign's landing check (FLAG when the patched database
holds more reached objects beyond golden than the base, lacks more of
golden's, or holds a key above both counts).

## Verdict

| law | verdict | what changed |
|---|---|---|
| § wideNameCastKeepsOp822 | ACCEPT-WITH-FIX | § scopedWidthFolds822v, § wideOperandKeepsCast822v narrow it |

`R11V822_OFF=1` gives the implementer's bytes (the rebased binary) and
`R11U822_OFF=1` the base's bytes on every cell (below).

## Item 1: the merge, the implementer's numbers, the switch-off identity

The rebased binary on the implementer's 13 cases (tests/probe), 5 residue
cases (tools/probe), its 35 G cells and O, R, T cells of its scratch (S
s01: Surelog fails on it, SURELOG_FAIL in every setting, not evidence) and
the master's y01 y02: 13 of 13 cases STRICT_EQUAL in d e ds es; no cell
where the base is equal and the rebased binary is not; the residues as the
implementer's table says. `--single-unit` changes no verdict here.

Switch-off identity, byte for byte, every cell of this verification (the
implementer's, mine, y01 y02: 199 cells, d e ds es):

| binary | switches | against | same / different |
|---|---|---|---|
| rebased | `R11U822_OFF=1` | base | 792 / 0 (198 cells) |
| rebased | `R11U822_WIDECASTOP_OFF=1` | base | 792 / 0 |
| verified | `R11U822_OFF=1` | base | 792 / 0 (198 cells) |
| verified | `R11U822_WIDECASTOP_OFF=1` | base | 796 / 0 |
| verified | `R11V822_OFF=1` | rebased | 796 / 0 |
| verified | `R11V822_SCOPEDWIDTH_OFF=1 R11V822_WIDEOPND_OFF=1` | rebased | 796 / 0 |

Neighbours: every residue cell under tools/probe of r11u/v11u 557, 612,
818, 819, 820 (310 cells; the tests/probe halves are in the gate), d and
e, base against the verified binary: 618 of 620 byte-identical; the 2
others are r11u612 PC c14_wide_add (`96'h1 + 96'h2`), which moves to
golden's operation (dump lines to golden 90 to 61, no object flagged).

## Item 2: the census as a judge

The tool (the implementer's defcensus5, copied, run unchanged) on 22 rows
of the two suites (goldens from the cache through the control sweep's
`cmds.txt`; ours: the control sweep's database for a not-equal row, the
base binary on the row's sources for an equal one):

| row | gate | census items: equal / CMP / STRICT / MISSING | census's first difference | comparator's first difference | agree |
|---|---|---|---|---|---|
| LargeHexString | EQUAL | 9/0/0/0 | - | - | yes |
| TypeParamBitsBoundType | EQUAL | 14/0/0/0 | - | - | yes |
| LocalParamShadowsImport | EQUAL | 7/0/4/0 | fullname of a ref_typespec `<in>p::copro_t.instr` | - | NO: 4 invented |
| FuncStructVal | EQUAL | 8/7/0/0 | extra-in-ours constant 70:23 under a param_assign | - | NO: 7 invented |
| StructPatternCompare | EQUAL | 12/0/0/0 | - | - | yes |
| prefix | EQUAL | 7/0/0/0 | - | - | yes |
| genscope_fifo_dyn_write | EQUAL | 11/0/0/0 | - | - | yes |
| struct_access | EQUAL | 7/0/0/0 | - | - | yes |
| genvar_iface_struct | EQUAL | 16/0/0/0 | - | - | yes |
| iface_modport_omits_iface_port | EQUAL | 24/0/0/0 | - | - | yes |
| reordered_pattern_param_override | EQUAL | 11/0/0/0 | - | - | yes |
| MacroPasteName | CMP | 5/1/1/0 | constant 14:14 decompile under $display | the same | yes |
| MultiDimParamFuncCall | CMP | 6/1/0/0 | ref_typespec missing under func_call gsl | the same | yes |
| TopParam | CMP | 7/0/0/2 | top instances missing | design name (no top) | yes |
| TypeParamMemberAccess | CMP | 10/2/7/0 | constant 39:16 size 8 / 56 (def work@is, STRICT) | constant 39:16 in u_is | same object; the census reads instance u_is cmp-equal |
| UnsignedParam | CMP | 7/1/0/1 | module_inst work@top missing | the same | yes |
| instance_array_port_slice | CMP | 7/3/0/0 | allModules work@mux2 children | the same | yes |
| packed_param_ascending_inner_select | CMP | 6/1/0/0 | constant 4:30 decompile `1'b1` / `4'b1100` | ref_typespec of constant 3:41 | another object, real in the dumps |
| param_genscope_localparam_elem_override | CMP | 7/1/16/0 | operation / constant at 45:13 | the same | yes |
| typedef_chain_dims | CMP | 9/1/0/0 | logic_var / packed_array_var arr | the same | yes |
| unit_typedef_var_shadow | CMP | 5/1/1/0 | $bits call / constant 22:15 (def), array / logic typespec T (inst) | array / logic typespec T | yes |
| unpacked_struct_member_default | STRICT | 6/0/1/0 | fullname `<in>lo` (the spurious kind) | type: constant / hier_path #270 | NO: names a difference the comparator excuses |

Counts: of 11 rows the gate reads EQUAL, 9 read all equal; 2 rows have 11
items the census reads not equal (it invents work). Of 11 rows the gate
reads not equal, every one has at least one not-equal item (no row
hidden); the first difference agrees with the comparator's on 9 rows, on 1
it is another real difference, on 1 it is a difference the strict
comparator excuses.

What the tool does not compare, read from its source:
- the design's own fields outside the seven definition lists and the top
  instances: include_file_infos, the design-level typespecs, let_decls,
  task_funcs, parameters and param_assigns (the `$unit` items);
- per item only the FIRST difference (a group counts items by first
  cause; a fix moves an item to its next cause);
- the strict step's full-name and span excuses (`--canon-fullname 4`) are
  computed over the item's own walk, not over the whole database, so a
  use-site name golden gives in other listings reads as a difference
  (LocalParamShadowsImport, unpacked_struct_member_default);
- uhdm-cmp's Compare runs per item with a fresh visited set, so an object
  the whole-design compare meets once can fail in an item (FuncStructVal:
  7 items, the whole compare equal);
- an object reached through a reference outside the item that fails is
  added to a global skip set, its parent chain included, and pre-marked
  visited in every later item: the item that owns it, judged later,
  never compares it (order-dependent; it can hide a cmp-only difference:
  TypeParamMemberAccess's u_is reads cmp-equal where uhdm-cmp fails
  inside it); an object whose chain reaches no item (an orphan, a
  design-level object) is never reported;
- the parent field (as the gate);
- items of ours with no golden counterpart are listed (EXTRA) but are not
  in the groups.

Verdict on the tool as a judge: a good locator of first differences on
the row (it agrees with the comparators where both name one) and a
measure that over-counts: its "not equal" is not the gate's. It should be
committed under tools/ (tools/census/ with a README) because the next
passes and a reader cannot repeat the row's measure without it; before
that it needs: the build script and runner without machine paths (the
golden and binary from arguments), the PairCtx of the strict step built
over the whole database, a per-item verdict cross-checked against the
whole-design uhdm-cmp, the skip set made per item, a line for the design's
own fields, and these 22 rows as its test.

## Item 3: the law's clauses (verifier's grid)

Grid: 123 cells (W widths, F width forms, O operands, P operators, B
based literals, T parameter types, R readers, S sites, X and Y pairs),
written from the construct's axes, d e ds es. The 74 that read
STRICT_EQUAL in every setting on the verified binary are under
tests/probe/v11u822repro/cases, 25 residues and pair partners under
tools/probe/v11u822repro/cases (each with a LAW file); the rest stay in
the verifier's scratch. Template axes and the cells that flip them: the
parameter's type (`bit [D-1:0]`: T t01 untyped, t02 logic, t03 signed,
t04 narrower, t05 int, t06 struct, t07 typedef); the width's declaration
(`int unsigned`: F f07 untyped, f08 int, f12 module port); the reader (no
reader of P: R r01..r10); one instance (S s10, s15, y15); the package
imported once with `*` (R r05, r06, r08, r09); the parameter keyword (F
f01 localparam, S s02 body parameter, s01 port).

Classes over all cells (c6, verified binary): base wrong / patched right
61 cells in every setting, both right 19, both wrong 61 (of them 39 where
golden keeps more operations than we write: gaps where the law abstains,
the base's bytes), mixed 3 (S s03 and Y y15 right in d, not in e; T t06
right in e). No cell where the base is right and the verified binary is
not; no flagged cell. Coverage: of the cells where golden keeps the
operation, the law reproduces it in 61 of about 100.

| axis | value | golden | base | verified |
|---|---|---|---|---|
| width | 63, 64 | folds | equal | equal |
| width | 65, 100, 128, 256 | keeps the operation | not equal | equal |
| width form | a parameter, a localparam, an int, a module port parameter, `64 + 64` | keeps | not equal | equal |
| width form | a written number `128'(...)` | folds | equal | equal |
| width form | a scoped name `q_pkg::D'(...)` | FOLDS | equal (x04) / not | equal (x04); the base's bytes |
| width form | `(D)'`, `(D+0)'`, `$bits(t)'` | folds | equal or not | the base's bytes |
| width form | a type `t_t'`, a type parameter, `signed'` | keeps more | not equal | the base's bytes (gap) |
| operand | `1'b1`, `1`, `2'd1`, `1'b0`, `64'hffff...`, `65'd1`, `70'd5` | keeps | not equal | equal |
| operand | `65'h1`, `100'b1`, `130'h1` | keeps the CAST too | not equal | the base's bytes |
| operand | a nested cast `D'(D'(1'b1))` | keeps the outer cast | not equal | the base's bytes |
| operand | `'1`, a parameter, `-1` | keeps more | not equal | the base's bytes (gap) |
| operator | `<<`, `+`, `|` over a kept one, parenthesised, literal first, `<< 200`, `+ 100` | keeps | not equal | equal |
| operator | `>>`, `&`, `^`, `|` of a leaf and an int, `>>>` | folds | not equal elsewhere | the base's bytes |
| operator | `-`, `*`, `==`, `<`, `!`, `?:`, `{}`, `{n{}}`, `<<<`, `& ` of kept, `<< 3'd7`, `<< 64'd7`, `<< D` | keeps more | not equal | the base's bytes (gap) |
| based literal | `128'h1`, `100'b1`, `72'o7`, `65'h1`, `128'ha`, a value over 64 bits, `+ 1`, `+ 128'h2` | keeps | not equal | equal |
| based literal | `128'd1`, `128'hx`, `128'hz`, `100'b1x`, alone | folds | equal | equal |
| based literal | `128'H1`, `128'hA`, `128'h0_1`, `128'sh1` | keeps (own text) | not equal | the base's bytes (gap) |
| site | package parameter and localparam, module body parameter, port parameter, localparam, interface (d), generate-if instance, nested instance, uninstantiated module, module before package | keeps | not equal | equal |
| site | generate-for localparam, program | folds | equal | equal |
| site | class parameter, continuous assignment, function default, range bound, override actual | keeps more | not equal | the base's bytes (gap) |
| reader | `assign o = P`, `P[31:0]`, `p_pkg::P`, a variable's initializer, `always_comb`, another parameter, an instance's assign | keeps; reader typed | not equal | not equal, every moved field toward golden |
| instances | 128 and 100, 128 and 32, 128 and 16, interface 128 and 40 | per instance | not equal | equal (interface: d only) |

Both views (d and e) give the same class on every cell but S s03, Y y15
(interface instance: e not equal on both binaries) and T t06.

The parameter keeps no value: over the 428 cells whose database the law
changes, 1336 parameter objects lose their value; at every one golden has
no value. No value golden holds is removed. Every param_assign right side
the law changes (1190 over all cells) becomes golden's kind, span,
decompile, size and value; none moves away (one apparent move in S s09 e
is uhdm-dump printing a shared object once; the cell is STRICT_EQUAL).

## Fixes

- § scopedWidthFolds822v (`R11V822_SCOPEDWIDTH_OFF`): the law took a
  width written as a scoped name; golden folds it. Pairs (the `pkg::`
  prefix alone differs): X x05 / x04 (module localparam: the base equal,
  the rebased binary NOT equal: a break), x00 / x01, x03 / x02. The law
  abstains on a scoped name.
- § wideOperandKeepsCast822v (`R11V822_WIDEOPND_OFF`): the law wrote a BIN
  leaf for a cast whose operand is a hexadecimal, binary or octal literal
  wider than 64 bits; golden keeps the cast operation (op 67, its
  typespec) over the literal as written (a constant neither golden nor the
  base has). Pairs: X x07 `D'(64'h1)` / x06 `D'(65'h1)`; x11 `D'(65'd1)`
  / x06 (a decimal is reduced). The same for an operand that is not a
  literal as written: W w128 / Y y18 `D'(D'(1'b1))` (slang drops the inner
  cast of the same type). The law abstains (residues O o04, X x06 x09, Y
  y18).

## Item 4: the row (Earlgrey_f49474bc)

Exports through the campaign's one-at-a-time runner, the census on each
(the tool copied unchanged):

| run | binary | mode | time, memory | first difference | objects ours; golden-only / ours-only keys | equal definitions; equal instances |
|---|---|---|---|---|---|---|
| b | base | default | 11:30, 6.9 GB | packed_array_typespec top_racl_pkg::racl_policy_vec_t under work@prim_racl_error_arb | 8614030; 752868 / 184721 | 366 of 727; 26932 of 32991 |
| v | verified | default | 14:36, 7.0 GB | the same | 8617995; 748495 / 184313 | 385; 26980 |
| bt | base | testflags | the control sweep's database of the base | (CMP_NOTEQUAL in the control) | - | 366 of 727; 26757 of 32752 |
| t | verified | testflags | the gate's database (CMP_NOTEQUAL) | - | - | 385; 26805 |

Testflags, item by item (bt against t): 0 items equal on the base and not
on the pass; the items that changed are again exactly the GCMIPoly ones
(29 definitions: 19 EQUAL, 10 at their next cause; 194 instances: 48
EQUAL, 146 at their next cause).

The census of b is byte-identical to the implementer's b2, the census of
v to its l2 (the two fixes do not touch the row: no scoped width, no wide
operand under a named cast there).

Item by item (base against verified; definitions 727, instances 32991):
no item equal on the base is not equal on the verified binary (0). The
items whose first difference changed are exactly the GCMIPoly ones
(aes_pkg.sv:98:42, param_assign/operation): 29 definitions (19 now
EQUAL, 4 of them STRICT now, 6 CMP at their next cause) and 194
instances (48 EQUAL, 146 at their next cause). No item of any other cause
group moved; the groups that appear or grow (24 by key) are filled only
by those GCMIPoly items at their next cause (aes enum range bounds, the
`3'b011` port decompile, mubi typespec files).

Keys: ours-only keys 184721 to 184313, 0 keys of ours that neither golden
nor the base has. Golden-only keys 752868 to 748495; 442 key lines are
golden-only on the verified binary and were not on the base: 321
`ref_typespec ^constant` (the folded constant's typespec reference the law
removes: a key so generic that golden's other constants' references
count against it) and the bit_typespec, range and constants of
GCMIPoly's own type (98:11..98:28, 21 each; and aes_pkg 465) that the
base held under the folded constant: golden holds those copies under the
reading reference or the instance's operation (the implementer's residue
g08), not under a constant. No object golden holds at the place the law
changes is removed.

## Item 5: other suite rows

Sources of both suites searched by token for a parameter or localparam
whose initializer holds a cast with a name or a based literal wider than 64
bits under `<<`, `+`, `|` or `-`: 26 lines in 17 trees. Outside
Earlgrey_f49474bc and the forbidden rows: dm_csrs.sv in Earlgrey_0_1,
Earlgrey_nexysvideo, Earlgrey_Verilator_0_1, Opentitan, ariane, AzadiRTL,
IncompTitan (a cast to a scoped type `dm::dm_csr_e'`: an alias, the law
abstains), top_earlgrey_nexysvideo (`NumIOs'(...)` over a shift: a cast at
the top, abstains), Verilator t_math_shift (`1'b1 << ~73'b0`: a unary
operand, abstains), fpnew_fma (`unsigned'`), csr_regfile (`CVA6Cfg.XLEN'`:
a member access, abstains), wav-lpddr (a comment). uhdm2rtlil
yosys_issue_6406_sv_casts (casts in assignments) run by hand on both
binaries, both modes: byte-identical. The others are covered by the gate
and the content scan below (none of them may be run by hand).

## Item 6: the master's y01 and y02

Every param_assign's right side (kind, span, decompile, size, value),
golden / base / verified, d and e:

| cell | view | changed by the pass | each to golden's | equal to golden after | differs from golden on both | verdict base / verified |
|---|---|---|---|---|---|---|
| y01 | d | 20 | 20 | 128 of 128 | 0 | CMP / STRICT_NOTEQUAL file |
| y01 | e | 20 | 20 | 128 of 128 | 0 | CMP / CMP |
| y02 | d | 5 | 5 | 46 of 48 | 2 | CMP / CMP |
| y02 | e | 5 | 5 | 48 of 50 | 2 | CMP / CMP |

y02's two: `R = Z'(1'b1) - Z'(1'b1)` (a subtract: golden keeps the
operation, the law abstains; the base's fold) and `H = 128'd1 << 100`
(golden folds to UINT 68719476736 = 2^36, ours 2^100: both binaries;
a Surelog fold, below). Object keys: no key above golden's and the
base's count; y01 holds 12 key lines below both (the typespec copies of
the folded constants of Poly, P65 and Sum: golden holds its copies under
the parameters of the instances, the base under the constant). No
expression that was right on the base is wrong on the pass: no finding.

## Surelog bug found

`localparam logic [127:0] H = 128'd1 << 100;` (and `parameter bit
[127:0] P = 1 << 100;`, cell B b13): Surelog writes the folded value
UINT:68719476736 (2^36: the shift count taken modulo 64, a 64-bit
evaluation) with size 128. IEEE 1800-2017 11.4.10 and 11.6.1: the left
operand is 128 bits wide (context-determined by the 128-bit parameter),
the result is 2^100. Our binary writes the decompile 2^100 (value UINT:0)
on the base and on the pass (residue; not reproduced).

## Item 7: the gate

Prediction (written before the gate): probe `regressions=0
conversions=0 changes=0`, fresh EQUAL cases 13 (r11u822repro) + 74
(v11u822repro) = 87; surelog `regressions=0`, no conversion,
Earlgrey_f49474bc CMP_NOTEQUAL in both modes; uhdm2rtlil `regressions=0`,
the three SLANG_CRASH rows unchanged; svtests `regressions=0`. Content
scan: the 87 new cases, Earlgrey_f49474bc in both modes, nothing else
(t07 and tnoc as noise).

The gate on the frozen verified binary (`--corpus "probe surelog
uhdm2rtlil svtests"`), exit status 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=87
  only-committed=0` (the 87 new cases EQUAL, strict equal)
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`; Earlgrey_f49474bc CMP_NOTEQUAL in both modes
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`; rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top,
  rp32_soc_vfriendly SLANG_CRASH (testflags) as recorded
- svtests: `regressions=0 conversions=0 changes=0`

No REGRESSION, CONVERSION or CHANGE line: the prediction held.

Content scan of the gate against the control sweep of the base, with
the campaign's v2.3 strict comparator: 72381 pairs; 72290 STRICT_EQUAL, 2
RAW_STRICT_EQUAL (probe r11u123canon t07 and sv-tests tnoc: the noise
the brief names), 87 ONLY_SWEEP (the 87 new cases of the pass), 2
NOT_EQUAL: Earlgrey_f49474bc default and testflags (read in item 4,
every changed item toward golden). Content moved: 89, exactly the
prediction; no other row of any stage moved, so no downstream verdict can
move (no uhdm2rtlil row's bytes moved).

## Residues (ranked by what they hold of the row's kind)

1. a reader of a kept parameter (R r01..r10, the implementer's g08):
   golden types the reading operation and keeps the reference unbound;
   ours folds the reader (every moved field toward golden);
2. operators the law does not model (P p02 p03 p07 and the table's gap
   lines), the cast kept over a wide operand (O o04, X x06 x09, Y y18);
3. based literals with an upper-case base or digit, an underscore or a
   signed base (B b05 b06 b07 b14);
4. sites the law does not reach (S s04 class, s06 continuous assignment,
   s12 range bound, F f06 type cast), the interface instance in the
   elaborated view (S s03, Y y15);
5. Surelog's modulo-64 fold of `128'd1 << 100` (y02 H, B b13).

## Paths (repository)

- tools/probe/v11u822repro/README.md, CLAUSES; residue cases under
  tools/probe/v11u822repro/cases (25, each with a LAW file)
- tests/probe/v11u822repro/cases (74 cases, LAW files)
- the fixes: src/ParamEmit.cpp, wideCast822Kind (the Conversion arm)

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 820, 823 and 821
landed (the merged sources hold exactly the verifier's change; every other
file equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 117 single-file cells (87 gate cases and 30 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, every view: 70 go from not equal to
  STRICT_EQUAL, 17 keep the base's bytes (equal before and after).
  Residue cells: 7 move in each view (2 of them to STRICT_EQUAL in the
  parse view, 1 in the elaborated), none further from golden; 23 keep
  the base's bytes. No run dies.
- 184 held-out cells of earlier landings and of this one, parse and
  elaborated view: 182 keep the base's bytes. `landing/z01` (package and
  module parameters built from casts to named widths under `<<`, `|` and
  `+`, in three instances) and `landing/z02` (based literals wider than
  64 bits under `<<` and `+`, named casts at 72 bits, an interface in two
  instances) move toward golden (differing dump lines against golden:
  2011 to 1048 and 437 to 312 in the parse view, 2053 to 1090 and 530 to
  405 elaborated). z01 reaches one strict field (`file`) in the parse
  view. Two older held-out cells have no golden in the elaborated view
  (Surelog v2.3 dies of a segmentation fault on them).
- By object keys: no cell-view holds a key above golden's count and the
  base's. Three cells hold fewer of a key than golden and the base in
  both views: the gate case S `s13_gen_localparam_pkgD` (one
  `ref_typespec` under a constant; the case reads STRICT_EQUAL), the
  residue cell `r01_param_reads` and `landing/z01`. In each it is the
  typespec copy (a `bit_typespec` or `logic_typespec` with its range and
  bounds) the base hung on the folded constant the law no longer writes.
  Golden holds its copies of that key under the instances' parameters
  and the readers, not at the folded constant: the verifier's item
  "writes and removals against golden" names them.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=87 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 87 fresh cases are the pass's own (13 of the implementer, 74 of the
verifier) and read EQUAL. The three rows of uhdm2rtlil recorded as
SLANG_CRASH read so, unchanged.

The content scan against the sweep of the head before the pass: the 87
fresh cases and the open row Earlgrey_f49474bc in both modes, whose
content moves and which reads CMP_NOTEQUAL as before. No other row of a
suite and no other probe case moved.
