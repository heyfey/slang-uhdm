# v11u663repro: verifier of pass 663

Base 8ad517f19 (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4); the implementer's patch applied with
`git apply -3`. Direction everywhere: golden (Surelog) first, ours second.

## Verdict

| Law | Switch | Verdict |
|---|---|---|
| § genCaParamBitSelFold663 | `R11U663_GENPARAMBITSEL_OFF` | ACCEPT |
| § bitRangeOvPatReorder663 | `R11U663_BITRANGEOVPAT_OFF` | ACCEPT-WITH-FIX: § bitRangeReplAbst663v (`R11V663_REPLABST_OFF`) |

The fix: a keyed pattern with a member valued by a top-level replication (`'{a: {2{2'b01}}, b: 4'hC}`,
cases/R/r_v_repl) made the kept op75's copy of the folded member bind a parentless
`int_typespec`. Golden's copy is parented at the instance's `ref_typespec` (`work@dut.c0`), so one
`int_typespec ^-` stood above both golden's and the base's count, reached, in both modes. The cell read
STRICT_EQUAL: neither comparator reads that parent. The law now abstains there, and the cell writes the
base's bytes. Nested in a concatenation (r_v_repl_cat) the law adds nothing beyond golden and stays on.
The int-formal twin on law 108's road (r_v_repl_int) is base-equal and writes no such object.

## Rebase check (row and the implementer's cells, rebased binary)

- StructPatternParamBitSelect, the row's own command lines from the control sweep: CMP_NOTEQUAL to
  STRICT_EQUAL in both modes (1223 / 1133 objects), exit 0. Totals golden/base/patched: default
  1059/1033/1061 (unreached 0/2/2); own flags 1359/1475/1439 (unreached 0/304/80). New unreached 0.
  Reached objects beyond golden: 66 to 0 in both modes. The one key above golden and the base is
  `ref_typespec ^operation` (+2): golden's 2 reached references, plus the base's 2 unreached orphans
  under the package pattern.
- The implementer's 87 cells × 2 modes: 174 runs exit 0, `uhdm-dump` exits 0. 41 cells go CMP_FAIL to
  STRICT_EQUAL in each mode; every other cell is byte-identical. New unreached 0. idnew prints only
  `ref_typespec ^operation`, +1 per converted pattern cell (+2 in o51). In o06/o32 (import) the base's
  orphan is reached (g/b/n reached 1/1/2), and the total reached beyond golden stays 8/8 and 6/6.
- The master's 29 landing cells (lc663) × 2 modes: exit 0 everywhere. 18 convert in both modes; g06,
  g13 and g14 move nearer; the rest stay at the base's distance; none moves further. r07 reads
  STRICT_EQUAL in both modes on both comparators. Golden's 97 objects ours lacks there are its import
  copies of the package parameters (`import_typespec 'pk'`, `parameter 'SV'..'SN' ^param_assign` with
  their typespec trees). The base lacked 129; the law adds 32 of golden's. The remaining 97 are the
  import ground, not this pass's.

## Attack grid (held out; scratch drivers locgrid.py, locb.py, patgrid.py, cell.sh, objs.py here)

`cell.sh` runs golden, pristine and patched in both modes, with exit status, `uhdm-dump` status, both
comparators, totals, unreached and new unreached (the `unreach` lister), the idnew keys, and the
reached objects beyond golden. Cells: 150 of mine (G 90, LB 12, R 38, R2 3, R3 3, T 4), 87 of the
implementer's, 29 of the master's, all in both modes on the verified binary: every run exits 0 and
every `uhdm-dump` exits 0. Three first drafts of R cells were illegal (slang rejected them, rc 3, in
both binaries alike); they are rewritten as R3.

### § genCaParamBitSelFold663: the location clause (grid G: 6 defaults × 15 overrides, plus LB)

Defaults: sized `4'b1010`, unsized `'1`, decimal `10`, unsized based `'hA`, an expression, a
concatenation; in LB, a reference to an earlier parameter and a system call. Overrides: none, sized,
unsized based, decimal, `'1`, the parent's parameter, a localparam, a package parameter bare after an
import and qualified, an operation, a concatenation, a pattern-valued struct parameter qualified and
bare, a member of one, positional; in LB, the parent's own pattern-valued and literal-valued struct
parameters, a cast of a pattern parameter, a chained pattern parameter, a typed pattern, a positional
array pattern, a ternary, a pattern under `^`.

Golden's rule as measured: golden folds every cell to a 1-bit constant per iteration. The constant is
located at the formal default's first column (6:39, also for an expression, a concatenation, a
reference 7:73 and a system-call default). There are four exceptions: (a) an override that reads a
parameter valued by a keyed pattern, directly or through a chain, is unlocated (opat, opatb,
lb_pstruct, lb_chain, o47); (b) a positional array-pattern override gives one constant per element,
located at the element; (c) a typed pattern or a pattern under an operator is not folded at all;
(d) a cast of a pattern parameter is located at the default again. The law fires on two of these
shapes: the literal default with a literal override, and the pattern-parameter override. It is right
in every cell where it fires: 32 G cells and lb_pstruct, × 2 modes, convert or move only toward golden.
Everything else is a named abstention (CLAUSES), because rules (b) to (d) show the "unlocated" side is
not one predicate a widening could take blind. Coverage: golden folds in all 90 G cells; the law
fires in 32 (24 literal, 8 pattern) and converts each of them in both modes.

Location pair (minimal, same value 0110, the override's form alone): G/g_dsz_osz against G/g_dsz_opat:
6:39 against 0:0, both STRICT_EQUAL patched.

One rule with law 520: both are UHDM's reduce of a bit-select of the parameter's elaborated value
constant, located at that constant's first column (`VpiEndColumnNo(col + 1)`) and unlocated for a
computed value. Law 520 reads module-body assignments; 663 lifts the same reduce into generate scopes.

### § bitRangeOvPatReorder663 (grid R: 38 cells + R2/R3)

Axes: the formal (`bit [7:0]`, `[0:7]`, `[1:0][3:0]`, `signed`, `[11:0]` wider than the struct, a
typedef, a scalar `bit`, no type); the struct (2 members, 3 members, an enum member, members of
`bit`, members that do not fill the formal); the keys (in order, reordered, `default:`, a member plus
`default:`); the member values (sized hex, unsized based, decimal, `'1`/`'0`, binary, with x/z, a
cast, a signed based literal, a string literal, a concatenation, a replication, a system function,
a localparam read); the actual (qualified, bare after an import, qualified after an import, a module
localparam, the parent's own parameter, a member, an array element); the instance (once, twice,
positional, a generate-for of three, a generate-if); and two crosses.

| Outcome | Cells |
|---|---|
| CMP_FAIL to STRICT_EQUAL, both modes | 29 (base, f_2d, f_asc, f_sgn, f_wide, i_*, k_*, s_bitmem, s_narrow, v_bin, v_cast, v_dec, v_fill, v_str, v_unsz, v_xz, v_concat, v_repl_cat, a_bare, a_qualimp, a_modlp, a_parent, both crosses) |
| nearer, still open | f_td, s_enum, s_three (reached beyond golden −1), v_sysf (to STRICT_NOTEQUAL endcol: the `$bits` constant's end column, which the base writes in the package too) |
| abstains, base bytes | v_lparam, v_sgndec, a_member, a_idx, v_repl (after the fix) |
| not the law (base-equal) | f_bit1, f_untyped |
| **break, fixed** | v_repl: `int_typespec ^-` 3 against golden 2 and base 2 |

Coverage (cells where golden keeps the pattern): the law reproduces it in 29 + 4 nearer of 38.

### Objects, parents, erasure

- Every cell, both modes: new unreached = 0. Reached objects beyond golden never rise. idnew prints
  only `ref_typespec ^operation` (golden's reached reference beside the base's orphan), and nothing
  after the fix.
- `uhdm-strictcmp --parent 3` on all 266 moved databases. Every parent record of a patched database
  stands on the same objects in a twin where the laws do not fire and the base reads STRICT_EQUAL:
  T/t_rbase_int 7 (law 108's int road: package operand constants `-`, struct clone `package`, member
  typespecs), T/t_ofill_nosel 1 (`bit_typespec`), T/t_g11_nosel 8 (`logic_var` typespecs),
  T/t_abare_int 62 against our 20 (import). No law writes a parent record the base lacks.
- Nothing is erased. Law 1 writes one constant as the right side instead of building the select (the
  --elabuhdm drop in unreached objects, b01 31→10, is the base's select copies no longer written).
  Law 2 reverses a vector and skips minting a second `ref_typespec`. Neither calls an erase.

### Unvaried axes and the cells that flip them

The G template has a generate-for of four, a genvar index, the whole right side, an output wire port
bit on the left side and one instance. They are flipped by the master's g07 (if/case, literal index),
g08 (nested loops), g09 (index expressions), g10 (operand, ternary, concatenation), g11 (a block
variable and a net), g14 (a child inside a generate block, a loop of three), g15 (procedural), g16 (a
net initializer), g17 (loops of one, two and three), and the implementer's b20/b21. The R template has
the child's body `assign q = R` and the default `'0`, flipped by o12 (sized default), r12 (the bit read
in a loop) and the master's r cells.

## Switch-off identity

The whole probe set (`tests/probe`, 49 287 cases), one stream per case:
`R11U663_OFF=1` on the verified binary against the pristine binary, and `R11V663_OFF=1` against the
rebased (implementer's) binary. Result: 0 of 49 287 differ for either switch. The pristine and the
verified binaries differ in exactly the 81 cases of the pass (41 under r11u663repro, 40 under
v11u663repro). One case writes an empty stream in all four binaries alike (the probe set's
SLANG_FAIL). The streams were compared byte for byte; the exit status was read in the cell grids,
where every run exits 0.

## Prediction of the gate's movers (written before the gate)

- probe: only-fresh = 81 (41 of the implementer's under tests/probe/r11u663repro, 40 of mine under
  tests/probe/v11u663repro), all EQUAL (checked with check_probe.py on the verified binary: 81/81
  EQUAL, strict equal); no other probe row moves.
- surelog: CONVERSION StructPatternParamBitSelect default and testflags, CMP_NOTEQUAL to CMP_EQUAL.
- uhdm2rtlil: none. svtests: none. A scan of the sv-tests sources (fenced first) found no core that
  assigns a whole bit-select of a packed parameter in a continuous assignment, and no source that
  overrides a `bit` formal with a pattern-valued struct parameter.
- content scan: StructPatternParamBitSelect in both modes, plus the checkout-path rows (ibex,
  prim_lfsr_perm, UVM rows, ApbSlave), to be shown by the pristine rerun.

## Residues (tools/probe/v11u663repro/cases), ranked

1. G: the override forms golden locates at the default (parent parameter, localparam, package
   parameter, operation, concatenation, member, cast, ternary, literal-valued struct parameter) and
   the non-literal defaults: one rule away (locate at the default unless the value comes from a
   pattern), but LB shows the pattern side splits three ways.
2. R: v_lparam, v_sgndec, a_member, a_idx, v_repl (abstentions); v_sysf (the base's `$bits` end column).
3. LB/lb_pstruct: both laws right; the package's chained parameter `SCHN = SPAT` remains (not this pass).

No slip of the gate; slips of the verifier are in the final report.

## Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

```
probe cases: EQUAL=46313 NOT_EQUAL=651 SLANG_FAIL=1 STRICT_NOTEQUAL=2322 (of 49287)
probe:      regressions=0 conversions=0 changes=0 only-fresh=81 only-committed=0
surelog:    CONVERSION StructPatternParamBitSelect default CMP_NOTEQUAL -> CMP_EQUAL
            CONVERSION StructPatternParamBitSelect testflags CMP_NOTEQUAL -> CMP_EQUAL
            regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
sv-tests:   BOTH_REJECT=330 DIFFERENT=171 EQUAL=1788 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)
            regressions=0 conversions=0 changes=0
```

The movers are the prediction exactly. The sv-tests TIMEOUT row is TIMEOUT in the baseline too.

Content scan against the control sweep of 8ad517f19: 284 rows moved in content. 81 are ONLY_SWEEP (the
new cases). 2 are StructPatternParamBitSelect (the conversion). 45 suite rows (ibex and prim_lfsr_perm
× 2 modes, ApbSlave, MiniAmiq, SeqDriver and SimpleUVM × 2, Scoreboard default) and 156 sv-tests rows
(constraint, UVM, testbench rows) are the checkout path. The pristine binary rerun on each suite row's
own command line in this worktree, and on a spread of 20 of the sv-tests rows, reads STRICT_EQUAL
against the gate's database under `--canon-fullname 2` (65 of 65, rc 0). No uhdm2rtlil row moved in
content, so no downstream verdict can move.

## Round 2: the chain (§ bitRangeOvPatChain663v, § bitRangeParamReadAbst663v)

The landing check sent the patch back once for a chain of instances (master cells h08_three_levels_pattern_then_bit_read, h12_chain_mid_override_no_bit_read, h14_chain_four_levels_twice):
`top -> mid #(.MV(pk::SV)) -> ch #(.RV(MV))`. The inner instance's param_assign carried an op75 of the
wrong form (typed by the formal's bit_typespec, not reordered, tagged_pattern operands), 7 keys above
golden's and the base's count, and a new unreached `ref_obj 'SV'` without a parent.

What made it. § bitRangeOvPatReorder663 keeps the op75 as mid's elaborated param_assign Rhs. The
inner override `.RV(MV)` then reads a parameter whose elaborated Rhs is not a constant, so
`exprElabParamUnreduced` answers true and the unreduced-override road (ovUnreduced9, ParamEmit.cpp)
emits mid's *initializer* under mid's prefix with pattern substitution on: the package pattern
expanded into tagged patterns, an unattached `ref_obj 'SV'`, and a ref_typespec bound through
bindOrParkParamTs to the formal's bit typespec.

Golden's rule, on pairs (cases/C):
- the head of the chain is a keyed-pattern struct parameter: golden keeps the op75 at EVERY level,
  typed by a ref_typespec named for that instance (`work@dut.m.i`) to the struct, with plain
  constants (c01_two two levels, c02_three three, h14_chain_four_levels_twice four levels twice, c18_three_twice_qual three twice, c06_positional positional
  override, c07_leaf_bitread and h12_chain_mid_override_no_bit_read with and without the leaf's bit read in a generate loop, c20_parent_struct a parent's
  struct parameter, c21_modlp_struct a module localparam); a literal at the head folds (c13_mid_literal_ov).
- the operands stand reversed with vpiReordered when any formal of the chain descends (c09_mid_asc mid
  ascending, c14_leaf_asc leaf ascending), in order when every formal ascends (c22_all_asc).

The fix, § bitRangeOvPatChain663v (switch R11V663_CHAIN_OFF): at the admission of § bitRangeOvPatReorder663 an actual that
reads an overridden `bit` formal is followed hop by hop to the struct parameter at the head, so the
inner instance takes the law's form; the reordering is inherited from any descending hop; the
location decision of § genCaParamBitSelFold663 (ModuleEmit.cpp) follows the same hops. The
parameters whose Rhs the law kept as the op are recorded (`bitRangeOp663`, LawState.h), and the
unreduced-override road abstains for an actual that reads one, so where the chain abstains the inner
instance keeps the base's fold.

The chain abstains (the base's bytes stand) for:
- a hop that is not an overridden instance parameter (golden writes other forms):
  - § bitRangeOvPatChain663v h11_chain_through_top_bit_parameter: the top's own parameter;
  - § bitRangeOvPatChain663v h13_chain_mid_default_is_struct_param: the parent's default names it.
- a hop read by a parameter initializer of its instance (golden types the op through the reader):
  - § bitRangeOvPatChain663v c12_mid_localparam, c15_unused_localparam.
- the inner instance or an ancestor in a generate block (under --elabuhdm the base's duplicate
  scope copies would leave the kept references unreached: 6 new unreached `ref_obj 'LV'` measured
  on the first draft):
  - § bitRangeOvPatChain663v c04_gen3, c05_inner_in_gen3.
- the head names the package parameter bare after an import (golden shares one struct clone the
  chain would write twice: 13 keys above the base measured on the first draft):
  - § bitRangeOvPatChain663v c19_two_bare, c03_three_twice_bare.
- an instance whose parent keeps its literal default (the g_dsz_opar form of round 1):
  - § bitRangeOvPatChain663v h08_three_levels_pattern_then_bit_read's m1; its m0 half is c07_leaf_bitread, equal.

§ bitRangeParamReadAbst663v (switch R11V663_PARAMREAD_OFF), found on the same grid at one level:
when a parameter initializer of the instance reads the overridden formal (`localparam bit [7:0]
Y = R;`), golden types the kept op75 through a clone of the reader's bit typespec, not the struct;
the law abstains there and the base's fold stands:
- § bitRangeParamReadAbst663v c16_onelevel_localparam against r_base;
- § bitRangeParamReadAbst663v c17_onelevel_param_expr (`$bits(R)`): a base residue at the reader's value.

Other residues of the grid, the base's bytes:
- § bitRangeOvPatChain663v c08_mid_logic: a `logic` mid formal (base STRICT_NOTEQUAL line);
- § bitRangeOvPatChain663v c10_positional_pat: a positional pattern at the head;
- § bitRangeOvPatChain663v c11_repl_member: a replication member.

### Counts (golden/base/ours; new unreached; keys above golden and the base; reached beyond golden base/ours)

| cell | mode | verified.bin (round 1) | verified2.bin |
|---|---|---|---|
| h08_three_levels_pattern_then_bit_read | default | CMP_FAIL 484/480/505, newunr 1, idnew 8, 35/38 | CMP_FAIL 484/480/503, newunr 0, idnew 1, 35/16 |
| h08_three_levels_pattern_then_bit_read | elab | CMP_FAIL 572/628/653, newunr 1, idnew 8, 38/41 | CMP_FAIL 572/628/635, newunr 0, idnew 1, 38/19 |
| h12_chain_mid_override_no_bit_read | default | CMP_FAIL 264/249/266, newunr 1, idnew 8, 11/6 | STRICT_EQUAL 264/249/272, newunr 0, idnew 1, 11/0 |
| h12_chain_mid_override_no_bit_read | elab | CMP_FAIL 277/273/291, newunr 1, idnew 8, 14/9 | STRICT_EQUAL 277/273/297, newunr 0, idnew 1, 14/3 |
| h14_chain_four_levels_twice | default | CMP_FAIL 391/323/355, newunr 2, idnew 16, 26/14 | STRICT_EQUAL 391/323/399, newunr 0, idnew 1, 26/0 |
| h14_chain_four_levels_twice | elab | CMP_FAIL 405/355/389, newunr 2, idnew 16, 29/17 | STRICT_EQUAL 405/355/433, newunr 0, idnew 1, 29/3 |

The one key above golden and the base is `ref_typespec ^operation`, golden's reached reference
beside the base's unreached orphan (as in round 1). The `ref_obj 'SV'` without a parent is gone from
every cell; h11_chain_through_top_bit_parameter and h13_chain_mid_default_is_struct_param keep the base's own one (byte-identical to the base).

### Checks on verified2.bin

- 300 cells (the 29 + 10 master cells, the implementer's 87, my round-1 grids, cases/C), both modes:
  new unreached 0 everywhere, no key above golden and the base other than `ref_typespec ^operation`,
  reached objects beyond golden never above the base.
- Byte identity (375 cell directories and StructPatternParamBitSelect, both modes): with
  R11V663_CHAIN_OFF and R11V663_PARAMREAD_OFF set, verified2.bin writes verified.bin's bytes in
  every run; with them on, only cases/C cells and h08_three_levels_pattern_then_bit_read, h12_chain_mid_override_no_bit_read, h14_chain_four_levels_twice differ. R11U663_OFF against the
  pristine base: identical on cases/C, H and the suite row (72 of 72).
- check_probe.py over the pass's tests/probe cases: 94 of 94 EQUAL, strict equal.

### Prediction of the gate's movers, round 2 (`--corpus "probe surelog"`)

- probe: only-fresh = 94 (41 of the implementer's, 53 of mine), all EQUAL.
- surelog: CONVERSION StructPatternParamBitSelect default and testflags (its bytes are verified.bin's).
- uhdm2rtlil and sv-tests rows the change can reach: none (see the scan in the report).

### Gate, round 2 (verified2.bin, `tests/sweep.sh --corpus "probe surelog"`, exit 0)

```
probe cases: EQUAL=46326 NOT_EQUAL=651 SLANG_FAIL=1 STRICT_NOTEQUAL=2322 (of 49300)
probe:      regressions=0 conversions=0 changes=0 only-fresh=94 only-committed=0
surelog:    CONVERSION StructPatternParamBitSelect default CMP_NOTEQUAL -> CMP_EQUAL
            CONVERSION StructPatternParamBitSelect testflags CMP_NOTEQUAL -> CMP_EQUAL
            regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
```

The movers are the prediction exactly. uhdm2rtlil and sv-tests were not run in round 2: the change
acts only where § bitRangeOvPatReorder663 is admitted at some level of a chain, whose first level is
a `bit` formal overridden by a keyed-pattern struct parameter. A scan of the uhdm2rtlil tests and the
sv-tests sources (fenced first) for such an override (the `bit` formals of every tree that also holds
a keyed-pattern parameter, against those parameters as actuals) finds none, and round 1's gate moved
no row of either stage in content.

Independent verifier: this pass (v11u663) verifies r11u663; round 2 was written by the verifier
after the landing check, so no second agent read the chain fix.

## Round 3: instance arrays (§ bitRangeChainArrAbst663v, § bitRangeGenArrParAbst663v)

The landing check (verified2 on the new head) found one shape: the chain's leaf is an instance array
(master j03, here c23_leaf_array). It converted, but under --elabuhdm held 2 new unreached
`ref_obj 'RV' ^cont_assign` on the base's element copies. Two more shapes on the same grid broke
verified2 the same way: an array leaf under a generate-for (c25_leaf_array_gen3, 12 new unreached)
and a middle array in a generate-for (c28_mid_array_in_gen3_pkg, 12 new unreached: the generate
walk stopped at the array and missed the generate above it).

- § bitRangeChainArrAbst663v (switch R11V663_CHAINARR_OFF): the chain abstains when its inner
  instance is itself an array element (c23_leaf_array, c25_leaf_array_gen3); an array higher up is
  walked through, so a generate above it abstains as before (c28_mid_array_in_gen3_pkg,
  c27_mid_in_gen3_parent) and a middle array outside a generate keeps the chain
  (c24_mid_array, STRICT_EQUAL). The direct arrays (master j11, j13) are the law's own and stay.
- § bitRangeGenArrParAbst663v (switch R11V663_GENARRPAR_OFF): a round-1 shape the grid found. An
  instance-array element in a generate block whose actual names the parent's parameter: golden
  locates the kept op75 at that parameter's default, the law at the actual (12 keys above golden
  and the base, reached beyond golden 69 to 75, c26_mid_array_in_gen3); the law abstains there.
  The same array outside a generate (c24_mid_array) and a package actual (c28_mid_array_in_gen3_pkg)
  stay with the law.

Cases, one law each:
- § bitRangeChainArrAbst663v c23_leaf_array (master j03), c25_leaf_array_gen3: the abstention.
- § bitRangeChainArrAbst663v c28_mid_array_in_gen3_pkg, c27_mid_in_gen3_parent: walked to a generate.
- § bitRangeGenArrParAbst663v c26_mid_array_in_gen3: the abstention; c24_mid_array is the chain's equal case.

Unreached objects (golden/base/ours) in --elabuhdm; default mode equals the base in all three:

| cell | verified2.bin | verified3.bin |
|---|---|---|
| c23_leaf_array (j03) | 0/49/51 | 0/49/49 |
| c24_mid_array | 0/27/27 (STRICT_EQUAL) | 0/27/27 (STRICT_EQUAL) |
| c25_leaf_array_gen3 | 0/101/113 | 0/101/101 |

Checks on verified3.bin: 329 cells (the 56 master cells, the implementer's, my grids and cases/C),
both modes: new unreached 0, no key above golden and the base other than `ref_typespec ^operation`,
reached beyond golden never above the base. With R11V663_CHAINARR_OFF and R11V663_GENARRPAR_OFF set,
verified3.bin writes verified2.bin's bytes in all 868 runs (434 cell directories with the pass's
cases and StructPatternParamBitSelect, both modes); with them on, only j03 (= c23) and c23, c25,
c26, c28 differ.

### Gate, round 3 (verified3.bin, `tests/sweep.sh --corpus "probe surelog"`, exit 0)

```
probe cases: EQUAL=46327 NOT_EQUAL=651 SLANG_FAIL=1 STRICT_NOTEQUAL=2322 (of 49301)
probe:      regressions=0 conversions=0 changes=0 only-fresh=95 only-committed=0
surelog:    CONVERSION StructPatternParamBitSelect default CMP_NOTEQUAL -> CMP_EQUAL
            CONVERSION StructPatternParamBitSelect testflags CMP_NOTEQUAL -> CMP_EQUAL
            regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
```

Prediction (95 fresh probe cases, all EQUAL; the one suite conversion) met. Both round-3 switches
only narrow the law, so the uhdm2rtlil and sv-tests reach of round 2 (none) stands.

## Landing check (master, land-change 1a)

Three rounds. Round 1 (39 cells) and round 2 (56 cells) each sent the
patch back for a chain of instances: the operation at the inner
instance in another form than golden's with an unreached reference,
then a chain whose leaf is an instance array (j03) with two unreached
references in the elaborated view. Round 3, on the landing binary
(head after pass 664, built together with pass 665): 56 held-out cells
in both modes (`landing/<cell>/dut.sv`: g01 to g17 the generate
bit-select, r01 to r12 the override, h01 to h14 chains, j01 to j13
instance arrays, generate blocks and crosses with pass 662). Every run
exits 0; 30 from not equal to STRICT_EQUAL per mode, 13 nearer, none
further by objects (h05 reads four dump lines further in the
elaborated view with 12 objects fewer and half the objects beyond
golden: an alignment of the dump, not objects); in no cell is the
number of unreached objects above the base's, and reached objects
beyond golden rise nowhere. j03 keeps the base's fold (not equal, the
named residue). The first clause pair of every law of both clause
tables rerun (12 cells, both modes): every run exits 0, 6 convert per
mode, none further.

### The landing gate

Full gate on the landing binary (this pass and pass 665 built and
gated together, one commit each), exit 0, regressions=0 on all five
stages. Surelog suite: StructPatternParamBitSelect equal in both
modes. Probe: 95 new cases, all equal; no existing case moved by this
pass. uhdm2rtlil, sv-tests and the downstream verdicts: no row moved
by this pass. Content scan against the control sweep: the converted
row and the new cases only.
