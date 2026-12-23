# r11u668repro: the nearest open rows on generate scopes

Implementer of pass 668 on the matrix slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4 (base 1bea6bcdb). The campaign's verifier follows; no
independent verifier has run yet.

Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause (both modes read: d = default `--single-unit`, t = the test's flags `--single-unit --nobuiltin`)

Every target reads the same object keys in d and t on the base, and the same
after this pass; each line holds for both modes.

| test | what differs on the base (all keys) | where / view | cause | taken |
|---|---|---|---|---|
| gen_region_bare_always | an extra `always` (and its statement tree) in the definition's process list | def view, an `always ... begin ... end` written directly in `generate ... endgenerate` | (R) Surelog compiles a region item into the definition only when sl_collect_all finds no begin/fork block, generate construct or instance in it (DesignElaboration.cpp:1028-1061) | yes: `§ regionItemBlockNotLifted668`; STRICT_EQUAL d/t |
| bit_typed_memory_genscope | the generate block statement of `bit [W-1:0] RAM [D-1:0]` written as logic_var / logic_typespec without its range | def view, an unpacked array declared in a generate block | (M) the element's keyword decides typespec and variable kind | yes: `§ defGenArrElemKeywordKind668`; STRICT_EQUAL d/t (one unreached object, the base's own) |
| genscope_unpacked_array_inst_driven_dynread | `i[1:0]` in an elaborated port actual: golden a 2-bit BIN constant, ours a part_select (and 4 unreached ref_obj `i`, the base's, unchanged) | elab port high-conn in a generate-for | (G) high_conn_ recompiles the actual with Reduce::Yes: a select of a genvar or parameter is its bits | yes: `§ connParamSelFoldBin668`; STRICT_EQUAL d/t |
| genvar_shadows_child_port | (1) the width `(3 - i)` of an indexed part-select actual: golden INT 64 at `3`, ours UINT 32 over the expression | elab port actual in a generate-for | (W) the width goes through the same reduceExpr fold as the base (pass 623's base law) | yes: `§ connIpsWidthReduceEnc668` |
| genvar_shadows_child_port | (2) `(N)'(...)` in a generate block's continuous assignment: golden a fresh integer_typespec at `N` valued by N, ours the declaration's int_typespec with a ref_obj `N` hung on it | elaborated generate block | (C) the generate block is a concrete instance, the parenthesized width folds as in a generate block's function | yes: `§ genCaParenParamCastFolds668`; with (1) STRICT_EQUAL d/t (two unreached logic_typespec, the base's own) |
| net_whole_assign_genscope_inst | strict only: the elaborated parameter `Seed`'s typespec (the parameter's own against the function formal's) depends on which instance is elaborated first | elab parameters of instances in a generate-for and in the body | (F) golden keeps the parameter's own typespec for the instance elaborated first in source order (gen-for first: f03); ours keeps it for the body instance | no: decoded on grid F (f03 the only failing cell, f04-f07 equal), not proven as a rule of instance order; left |
| genscope_comb_local_thread | (a) `k` in `pkg::TBL[s[k*4 +: 4]]` unbound in golden, bound to the int_var in ours; (b) the index select's full name `tp::TBL::tp::TBL::s` against ours `work@...gen.TBL.s`; (c) extra unreached logic_typespec 0:0 | elaborated generate scope, a package parameter indexed by a local's select | (K) the package-parameter index inside a generate scope; module scope (l09) is equal on the base | no: reproduced on L l06-l08, rule not proven this pass; left (also pass 666's ground: the folded bit-select of a package parameter) |
| genscope_parent_local_inplace_slice | the same three keys as the line above | as above | (K) | no, as above |
| genfor_local_unpacked_array_pattern_assign | 12 keys: indexed part-select width constants parented to the ips in ours (golden unparented) in the def view; an extra vpiActual on `fmux_in`; an import_typespec parent; an extra constant 0:0 | def and elab views of a generate-for with an unpacked local and an assignment pattern | several causes, a long tail | no: not decoded to rules this pass |

Shared causes: (W) and (G) both stand on the elaborated high-conn of a port
actual in a generate scope (the Reduce::Yes recompile); (K) is shared by
genscope_comb_local_thread and genscope_parent_local_inplace_slice.

## Laws

### § regionItemBlockNotLifted668 (R11U668_REGIONBLOCK_OFF)

Site: src/ModuleEmit.cpp, the definition's process loop where a process in a
generate region is pushed to the region list. A process written directly in
`generate ... endgenerate` is appended to the definition's process list only
when its item holds no `begin`/`fork` block anywhere inside; with one it
stays only under gen_region -> begin. Grid R (r01-r18), all STRICT_EQUAL in
both modes.

### § defGenArrElemKeywordKind668 (R11U668_DEFGENELEMKIND_OFF)

Site: src/ModuleEmit.cpp, the definition-view arm of an unpacked array
declared in a generate block. The element typespec and variable follow the
keyword: bit (bit_typespec with ranges, bit_var), byte, shortint, int,
longint, integer (their own kinds, vpiSigned unless `unsigned`), logic and
reg the base's arm; a `signed` keyword marks the typespec. `time` abstains.
Grid M.

### § connParamSelFoldBin668 (R11U668_CONNPARAMSEL_OFF)

Site: src/ExprEmit.cpp, helper `connParamSelBits668` and the RangeSelect /
ElementSelect arms of emitExpr in the elaborated high-conn of a port actual.
A bit-select or simple part-select of a genvar or of the instance's
parameter with constant bounds is a BIN constant of the bits (Decompile the
bits, `1'b<bit>` for a bit-select), located over the select. Abstains: a
bit-select of a non-genvar parameter (golden locates it at the parameter's
value: passes 663 and 666's ground), an operand of a concatenation, a
package parameter, an indexed part-select, x/z, bind, a call argument.
Grid G.

### § connIpsWidthReduceEnc668 (R11U668_CONNIPSWIDTH_OFF)

Site: src/ExprEmit.cpp, the genvarConnFold indexed part-select width block
(boundary of pass 623's base law). A computed width (`-` `+` `<<` `>>` `|`)
takes red623's encoding at 64 bits, located at the first operand. `*`
abstains (golden keeps the operation). Grid W.

### § genCaParenParamCastFolds668 (R11U668_GENPARENCAST_OFF)

Site: src/ExprEmit.cpp, the size-cast arms (before the parenthesized
parameter-width reuse arm). In an elaborated generate block's continuous
assignment, `(N)'(x)` with N a parameter of the module is a fresh
integer_typespec at N, valued UINT, parented at its ref_typespec. A bare
width `N'(x)` is unchanged (named int_typespec, equal on the base); a
procedural block, a package parameter and a generate block's localparam
abstain. Grid C.

The clauses and their pairs: CLAUSES.

## Grid coverage

121 cells (tests/probe/r11u668repro/cases: 79 STRICT_EQUAL in both modes;
tools/probe/r11u668repro/cases: 42 residues and decoding cells F K L). Every
cell exits 0 in both modes. idnew prints nothing in any cell (one key on the
first cast build, `integer_typespec 5:17 ^-`, made the law parent the
typespec at its ref, as golden). Unreached objects never rise; elaborated
cells:

| cell | base | mine |
|---|---|---|
| R r10 twice | 17 | 17 |
| R r14 generate-for of three | 234 | 90 |
| R r17 instance array | 153 | 81 |
| R r18 chain of three | 33 | 33 |
| M m05 generate-for | 20 | 20 |
| M m20 twice | 47 | 47 |
| M m23 instance array | 76 | 76 |
| M m24 chain of three | 44 | 44 |
| G g06 generate-for of three | 90 | 84 |
| G g11 twice | 19 | 11 |
| G g12 instance array | 51 | 41 |
| G g13 chain of three | 19 | 15 |
| W w07 generate-for of three | 87 | 87 |
| W w12 twice | 133 | 133 |
| W w13 chain of three | 68 | 68 |
| C c10 generate-for of three | 14 | 14 |
| C c13 twice | 25 | 25 |
| C c15 chain of three | 22 | 22 |
| C c16 instance array | 54 | 54 |

## Predicted movers

uhdm2rtlil: gen_region_bare_always, bit_typed_memory_genscope,
genscope_unpacked_array_inst_driven_dynread, genvar_shadows_child_port to
EQUAL (both modes). Probe: the new cases of tests/probe/r11u668repro (79).
Surelog suite: none predicted.

## Residues

| case | cause |
|---|---|
| M m13 m14 | elaborated element typespec of a `signed` vector array misses vpiSigned (another site) |
| M m15 | `time` element, not modelled |
| G g17 g22 g23 | location of a folded bit-select of a non-genvar parameter (golden: at the parameter's value) |
| G g14 g15 | package parameter select in a port actual |
| G g18 | indexed part-select of a genvar (other arm) |
| G g20 | a concatenation actual folds whole in golden |
| W w04 | `*` width keeps the operation |
| W w09 | outside a generate scope: an end column on the base |
| W w14 | package parameter in the width: golden keeps the operation |
| C c01 c02 c03 c06 c08 | the module-body cast (golden reuses the declaration typespec): differs on the base elsewhere |
| C c09 | procedural block in a generate block: golden's typespec unparented |
| C c17 | qualified package parameter width |
| C c19 | a localparam of the generate block |
| F f01-f07 | instance-order typespec of an elaborated parameter (net_whole_assign_genscope_inst) |
| K k01-k05, L l01-l09 | package-parameter index in a generate scope (genscope_comb_local_thread, genscope_parent_local_inplace_slice) |

## Switch-off identity

`R11U668_OFF=1` on the final binary against the base binary: the probe
stage run twice (49420 databases, every one byte-identical, same verdict
file), and the 121 grid cells in both modes (242 runs, byte-identical).

## Gate (probe surelog uhdm2rtlil, final binary), exit 0

    probe:      regressions=0 conversions=0 changes=0 only-fresh=79 only-committed=0
    surelog:    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0

Movers against the prediction: uhdm2rtlil bit_typed_memory_genscope,
gen_region_bare_always, genscope_unpacked_array_inst_driven_dynread,
genvar_shadows_child_port, CMP_NOTEQUAL to EQUAL in both modes (as
predicted). Surelog suite GenRegionMultiItem, CMP_NOTEQUAL to EQUAL in both
modes: not predicted; it is the generate-region rule (§ regionItemBlockNotLifted668).
Probe: the 79 new cases, all equal.

## Content scan against the control of the base

134 pairs moved in content: the 79 new cases, the 10 converted rows, and 45
open or equal rows (surelog ApbSlave, MiniAmiq, Scoreboard, SeqDriver,
SimpleUVM; uhdm2rtlil ibex_* and prim_lfsr_perm, both modes). Each of the 45
rerun with the base binary on the row's own command line in this worktree
reads STRICT_EQUAL to the gate's database: checkout-path content, no open
row moved. Two RAW_STRICT_EQUAL pairs (surelog Tnoc, both modes) and one
probe case of pass 123 are raw-walk equal.
