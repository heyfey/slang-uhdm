# r11u581repro — a $unit typedef's bound that reads a package keeps its tree

Implementer pass 581. Base 69cc02c87 (slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs.

## Where this comes from

Census head "golden keeps an operation where we write a constant (first differing field
`vpiOpType`, golden-only)": 14 rows of 7 tests. A census head is a field, not a rule; the
first divergence of each test sorts them into four clusters:

| cluster | tests | golden's first object | this pass |
|---|---|---|---|
| A: a $unit typedef's bound reads a package symbol | pkg_class_only | `[p::W-1:0]` of `typedef logic [p::W-1:0] word_t;` at file level: operation over ref_obj `word_t.p::W` (unbound) | closed: § unitTdPkgBoundKept581 |
| B: a package typedef alias in a module port bound | bits_pkg_typedef_alias | `$bits(pk::alias_t)-1` of a port range: operation over sys_func_call over ref_obj `work@dut.d_i.pk::alias_t` (`$bits(pk::base_t)` folds, the alias keeps) | open (residue) |
| C: a member typedef's bound inside a package struct / a type parameter's default | struct_member_elem_writes_update_range, struct_member_typeparam_array | operation `N-1` over ref_obj `smw_pkg::smw_pkg::sys_req_t::racl_vec::N` / `work@dut.bundle_t.arr.N` | open (residue) |
| D: a wide / multi-dimensional parameter value kept as a concatenation | OverriddenTableSelect, genvar_param_slice_by_struct_array_member, param_genscope_localparam_elem_override | the param_assign's rhs: operation (vpiOpType 33 or a cast with a ref_typespec to a bit_typespec) where we write the folded constant | open (residue; CompileHelper.cpp:4266-4285 `vpiReordered` path, not attempted) |

Tools: `grid.sh <cases-root> <workdir> [binary]` runs scripts/converge.sh and
build/uhdm-strictcmp on each case; `onoff.py` is the byte scan (below).
Cases: tests/probe/r11u581repro/cases/{UT,PR,CT} (every case EQUAL or STRICT_NE with the
pass), tools/probe/r11u581repro/cases/RS (the residues).

## § unitTdPkgBoundKept581 (R11U581_UNITTDPKG_OFF; R11U581_OFF drops the pass)

Site: src/TypeEmit.cpp `makeTypespec`, the packed-range `emitBound` lambda, before
§ unitParamBoundKeepsTs520; state `unitTdVarPlainClone581` (LawState.h), set by
`emitVectorTypedefArrayVar` around its per-variable plain copy.

Surelog source. CompileDesign.cpp:1720-1731 compiles every file's content in a declOnly pass
before the packages; CompileFileContent.cpp:132-138 compiles the file-level data declarations
(typedefs) there with Reduce::Yes, while the file's package imports are processed only in the
non-declOnly pass (CompileFileContent.cpp:84-92). A file-level typedef whose packed bound
reads a package symbol therefore cannot reduce: the bound keeps the written tree and its
references stay unbound, named `<typedef>.<written name>`. Every copy of the typedef that is
built from that compiled object (the listing, port copies, net copies, subroutine formals,
block-local variables, class members) keeps the tree. The copy an elaborated body VARIABLE
gets is compiled again later and folds.

What the law writes: the bound's tree built from the syntax alone (the emitter's expression
builder binds and substitutes by the declaration's scope): operations with the mapped
vpiOpType, ref_obj with `vpiName` the written name and `vpiFullName` `<typedef>.<name>`, no
actual; literals as the bound constants of § boundSizedLitKept424; `$clog2(..)`/`$bits(..)`
as a sys_func_call whose package-name argument spans only the `p::` prefix (golden
`$clog2(p::W)` 5:23-5:26).

### Clauses and their pairs (golden keeps / golden folds; each pair differs in one property)

| clause | keeps (case) | folds (case) | the one difference |
|---|---|---|---|
| the bound reads a PACKAGE symbol | PR/p1_pkg `[p::W-1:0]` | PR/p1_lit `[8-1:0]` | `p::W` vs `8` |
| ... named `p::W`, `$bits(p::T)` / `$clog2(p::W)` or imported from a package | PR/p2_import `import p::*; [W-1:0]` | PR/p2_unitparam `parameter W=8; [W-1:0]` | W is the package's vs $unit's |
| the typedef is at FILE level ($unit) | PR/p1_pkg | PR/p3_pkgtd (the same typedef inside package `p`) | where the typedef lives |
| not the elaborated copy of a body VARIABLE (module) | PR/p4_net `wire word_t w` | RS/c07 `word_t w` | `wire` |
| (interface) | PR/p5_ifnet `wire word_t d` | PR/p5_ifvar `word_t d` | `wire` |
| (child module) | PR/p6_subnet | RS/f01 | `wire` |
| (block-local variable keeps; body variable folds) | UT/ut21 (in `always_comb begin word_t x;`) | RS/e01 (`word_t x;` in the body) | where `x` is declared |
| (per-variable copy of `word_t [1:0] x`) | — | PR/p7_vararr | the plain per-variable copy folds |

Kept shapes (all EQUAL): `p::W-1`, `p::W`, `p::W*2`, `(p::W)`, `-p::W`, `p::W/2`,
`(p::W-1)`, `p::W-1'b1`, both bounds `[p::W-1:p::W-4]`, first or second packed dimension,
`$clog2(p::W)`, `$bits(p::n_t)-1`, `import p::*`, `import p::W`, `$clog2(W)` with W
imported; consumers: ports, nets, function formals and return, class property, block-local
variable, the bare listing.

Abstentions (the law keeps the pristine fold; residues under tools/probe/r11u581repro/cases/RS):

| case | shape | why abstained / what is left |
|---|---|---|
| a01 | `p::W-1+(2*3)` | golden reduces the literal-only subtree inside the kept tree (INT:6 at the `2`): not reproduced |
| a02 | `p::W-K`, K a $unit parameter | golden clones K's value into the tree: not reproduced |
| a05 | unpacked dim `word_t [p::W]` | a different site (unfolded typedef dims), golden's ref is bound there |
| a06 | struct member `struct packed { logic [p::W-1:0] x; }` | golden names the ref `s_t.x.p::W`: the walk stops at StructType |
| a07 | enum base `enum logic [p::W-1:0]` | golden's enum constants differ (size 1): unrelated, unmeasured |
| b03 | alias `typedef word_t w2_t` | golden builds its own copy named `w2_t.p::W` |
| b04, c02, c03, c07, e01, f01 | body variables | golden folds bare (INT:7, no location, no parent); we fold with a location (pre-existing, not this rule) |
| b16, b18 (PR/p7_vararr, PR/p5_ifvar) | variable copies | STRICT_NE: the same unlocated fold |
| a12, b14, b17, c05, c06 | net type / vpiSigned / submodule copies | NOT_EQUAL with the literal bound too (twins `[7:0]`): pre-existing |
| a09, a13, u06 | unrelated shapes | pre-existing, not this rule |

### Coverage (grids g1-g6 of the construct's axes: bound shape, how the package symbol is named, where the typedef lives, consumer kind, net/variable, view)

57 cells. pristine: 7 EQUAL (controls) and 50 NOT_EQUAL. With the law: 31 EQUAL (24
converted), 5 STRICT_NE (from NOT_EQUAL), 21 NOT_EQUAL (the abstentions above). The law
fires in 41 cells. Cells where we now keep the tree and golden folds: **0** (counted per
cell: kept unbound references `<typedef>.<name>` and operations in ours never exceed
golden's). Cells EQUAL before and not after: 0.

## Byte scan (onoff.py, R11U581_OFF; probe set, surelog and uhdm2rtlil corpora, both modes, fence-filtered)

Predicted movers (a fence-filtered scan of the corpus trees for file-level typedefs whose
packed bound names something; the only one with a package symbol): pkg_class_only (default
and testflags), plus this pass's own cases.

Observed (frozen pass binary vs `R11U581_OFF=1`, and the switched-off run vs the base's
build): rows=43636 same=43606 DIFF=30 TIMEOUT=0 OFFDIFF=0. The 30 movers are
uhdm2rtlil/{default,testflags}/pkg_class_only and 28 of this pass's 34 cases (the six that
do not move are the fold sides and controls: PR/p1_lit, PR/p2_unitparam, PR/p3_pkgtd,
CT/ct01-ct03). Every mover names R11U581_UNITTDPKG_OFF alone. Predicted = observed. No
open probe case of an older pass moves. Switch-off identity: OFFDIFF=0 on every row.
The sv-tests stage is censused by the gate's trace (below).

## Residues: the target tests not closed

All six read CMP_NOTEQUAL in both modes with the pass, with the same first differing object
as on the base (the law does not fire in them).

| test (rows) | cluster | golden's first differing object (LHS) | ours | what was learned |
|---|---|---|---|---|
| bits_pkg_typedef_alias (2) | B | operation `$bits(pk::alias_t)-1` (26:17) of a port range, sys_func_call over ref_obj `work@dut.d_i.pk::alias_t` | the folded constant | inside the test: `$bits(pk::base_t)` folds, `$bits(pk::alias_t)` (an alias of a package typedef) keeps; the module is elaborated, so this is not the $unit declOnly rule; the alias's size is unknown to Surelog's reducer when the port is compiled. Next: a grid on `$bits` of an alias vs a base type, in a port vs a body signal |
| struct_member_elem_writes_update_range (2) | C | operation `N-1` (24:32) over ref_obj `smw_pkg::smw_pkg::sys_req_t::racl_vec::N` | constant | a member `racl_role_t [N-1:0]` of a package struct, reached through a typespec_member; golden's logic_typespec there has no location and the name repeats the package; the bound stays unreduced in the member's typespec |
| struct_member_typeparam_array (2) | C | operation `N-1` (19:16) over ref_obj `work@dut.bundle_t.arr.N` | constant | the default of a type parameter `entry_t [N-1:0]` as a struct member: an extension of law 35's family; port var/net differences follow |
| OverriddenTableSelect (2) | D | the param_assign's rhs operation (8:39) with a ref_typespec to the parameter's bit_typespec | the folded constant | a wide/unpacked parameter value overridden: golden keeps the assignment pattern / concatenation with vpiReordered (CompileHelper.cpp:4266-4285) |
| genvar_param_slice_by_struct_array_member (2) | D | operation vpiOpType 33 (19:54) under the param_assign | constant | same family: a multi-element parameter value kept as a concatenation |
| param_genscope_localparam_elem_override (2) | D | operation (45:13) with ref_typespec `work@top.g_register_10.g[0].g_bit_field_2.g[0]` | constant | same family, in a generate scope |

Residue cases of the law's own grid: tools/probe/r11u581repro/cases/RS (table above).

## Gate

One full `tests/sweep.sh` on the frozen pass binary, run after tests/LAWS.md was
regenerated (so this README carries no gate numbers: they are in the pass's report, and the
landing commit records them). Expected conversions: uhdm2rtlil pkg_class_only default and
testflags (CMP_NOTEQUAL to EQUAL); the new probe cases; no regression.
