# v11u495 — adversarial verification of pass 495

Base 0d377880d (Surelog v1.88 / UHDM v1.88). Implementer patch /tmp/r11u495.patch (34 files,
applies clean). Laws `§ sizeFormFoldedDim495` (R11U495_SIZEFOLD_OFF) and
`§ patternElemWidthByCount495` (R11U495_PATELEMW_OFF). Pristine binary build188/slang-uhdm
(md5 b8587ab6975dbb17f350f8555e16abc2); verified binary built in this worktree
(md5 2c2177e28ae84e8221fe796cad058c85).

## Verdict: ACCEPT-WITH-FIX

One break on legal SystemVerilog, fixed under `fixOn(495, "R11V495_CLASSTP_OFF")`:

- a CLASS property whose `[N]` depends on a class TYPE parameter (`logic [3:0] u [$bits(T)/8]`,
  `u4 [LB]` with `localparam int LB = $bits(T) / 4`) reads golden `vpiSize:1`: Surelog's class
  compile keeps `$bits(T)` unfolded in the right bound. We fold that bound to a constant (a
  range residue that predates this pass), so the law took our constant as its witness and wrote
  4 / 32 / 8. Pristine right (1), patched wrong. A value-parameter `[N]` in the same class does
  fold in the golden (`T a [N]` reads 2) and stays folded.
- Fix: `classTypeParamDim495` (src/TypeEmit.cpp) skips a dimension when the declarator's parent
  scope is a ClassType and the dimension expression names a class type parameter, either
  directly or through a class parameter, localparam or typedef initializer. Cases
  tools/probe/v11u495repro/cases/SZ/a28_class_static (K::u) and a29_class_bits (K::u1, K::u4).
  With the fix, K::u, K::u1 and K::u4 read 1 = golden. K::a, K::s, u2, u3 and u5 keep the
  law's value = golden.

## Reproduction (verified binary)

| set | claimed | measured |
|---|---|---|
| probe cluster (470) back to v1.87 status | 322 | 322 (148 still not) |
| probe stage, all 32039 rows vs base control /tmp/bump188 | boundary 300 of 300 unchanged | 322 changed, all 322 toward v1.87, 0 away, 0 other |
| uhdm2rtlil cluster (50) back | 28 | 28 (22 still not) |
| uhdm2rtlil stage, all 3066 rows vs base control | 0 moved away | 56 changed, all 56 to CMP_EQUAL + strict equal: the 28 cluster rows and 28 more (14 tests x 2 modes) that the v1.87 baseline does not have as EQUAL (13 tests new in uhdm2rtlil v0.71, plus ibex_register_file_latch, SLANG_REJECT at v1.87); 0 away |
| surelog cluster (8) back | 2 | 2 (IfGenTypeBinding x2; 6 still CMP_NOTEQUAL) |
| the pass's own gate cases (7) | 6 EQUAL + sp02 STRICT_NOTEQUAL | same |
| this pass's gate cases (11) | — | 9 EQUAL + 2 STRICT_NOTEQUAL (a09 col, a22 endcol) |

The extra uhdm2rtlil conversions: comb_mixed_array_default_chunks, ff_array_reset_default_elem_writes,
genif_array_comb_slice_write_child_inst, genloop_comb_unpacked_elem_slice_write, genscope_enum_array_port,
genscope_mem_access, genscope_scalar_elem_array_share, genscope_struct_array_elem_field_case_write,
genscope_unpacked_array_per_elem_ff, ibex_register_file_latch, iface_array_port_elem_count_deep,
nested_pattern_2d_unpacked_order, unpacked_elem_packed_row_range_write, unpacked_port_packed2d_word_select
(default and testflags each). Promote them with the landing.

## Switch-off identity

- `R11U495_OFF=1`: byte-identical to the pristine binary on 86 of 86 sources (the implementer's
  19 cells, these 47 attack cases, 20 random probe cases, 3 of them with include files run in
  their own directories).
- `R11U495_SIZEFOLD_OFF=1 R11U495_PATELEMW_OFF=1`: byte-identical to the pristine binary on 83 of
  83 (the same set minus the 3 include cases).
- `R11V495_CLASSTP_OFF=1`: byte-identical to the implementer's frozen binary
  /tmp/r11u495_bin/slang-uhdm.v3 on 83 of 83. The fix changes 2 of those 83 (a28, a29).

## Attack grid (cells = one object's vpiSize; p = pristine, n = verified)

47 cases, 178 object cells + 56 pattern-operand cells. Before the fix: RW 3
(a28 K::u, a29 K::u1, K::u4). After the fix: RR 32, WR 171, WW 31, RW 0.

| case | axis | result (golden / p / n) |
|---|---|---|
| a01 | `[pkg::N]`, `[pkg::M]` scoped package params, var + net | WR x3 |
| a02 | wildcard-imported package param, `[DEPTH/2]` | WR x3, EQUAL (gate) |
| a03 | constant function call `[half(W)]`, `[half(8)]`, 2 instances | WR x6 |
| a04 | `[$clog2(W)]`, `[$clog2(W)+1]`, `[$bits(a)]`, override | WR x8, EQUAL (gate) |
| a05 | generate-for / generate-if localparam `[GL]`, `[CL]` | WR x5, EQUAL (gate) |
| a06 | module type parameter `[$bits(T)]`, `[TB]`, override | WR x6 |
| a07 | multi-dim `[P][Q][2]`, `[P+1][P-1]`, `[2][P][0:Q-1]`, `[P*Q][4]`, 2 instances | WR x10 |
| a08 | ANSI ports `input wire [P]`, `output logic [P]`, `[P+1]`; `tri`, `wor` nets | WR x5 |
| a09 | non-ANSI ports | WR x2, STRICT_NOTEQUAL col (gate) |
| a10 | package class with value param `[N]`, `[PN]`, `[N*2]`; plain class | WR x5 |
| a11 | interface-array ports `.R(3)`, `.R(L)` | WR x2 |
| a12 | unpacked-struct member arrays, array of structs | WR x1 |
| a13 | typedef'd unpacked dims `t_a x`, `t_a y [Q]`, `t_l u [Q]` | WW x3 (golden counts declarator dims only: 2 2 2; p 4 3 6, n 8 6 6) |
| a14 | `[ONE]`, `[(4)]`, `[(P)]`, `[-(-P)]`, `[P'(2)]`, `[P>2?5:6]` | WR x4, WW x1 (`?:` golden 6 = evalExpr's no-instance value, n 5) |
| a15 | multi-declarator `a [P], b [Q], c [2]`, 3 instances | WR x11 |
| a16 | interface-body var/net `[N]`, `[N+1]`, override | WR x4, WW x2 (interface wire `w` not emitted, both binaries) |
| a17 | genvar-dependent `[i]`, `[i*2]`, `[i+1]` | WR x8 |
| a18 | enum-constant dims `[E3]`, `[E2+1]` | WR x3 |
| a19 | large folded sizes 1024, 65536, 1024x1024 | WR x3, EQUAL (gate) |
| a20 | package unpacked params `[N]`, `[f(1)]`, `[$clog2(8)]`, `[N][2]` | WR x4, WW x2 (`D [N][2]`: golden 6, n 3: outer dim only) |
| a21 | package vars/nets hoisted into the importer | WR x3 |
| a22 | `[N]` with N=1, `[N+Z]`, `[Z+2]` with Z=0 | WR x1, STRICT_NOTEQUAL endcol (gate) |
| a23 | packed+unpacked, bit/int/byte/integer/reg element kinds | WR x7, EQUAL (gate) |
| a24 | top-level module params | WR x3, EQUAL (gate) |
| a25 | package params `[3][2]`, `[N][2]`, `[2][N]` | WW x6 (golden 6; p 3/1/1, n 3/3/2: outer dim only, predates the pass for the literal case) |
| a26 | param chain through 2 levels of hierarchy (def vs elab) | WR x6, EQUAL (gate) |
| a27 | interface-array ports `[R]`, `[R*2]`, no override | WR x2 |
| a28 | module-scope class, type + value params | WR x2, RW x1 before the fix, then RR |
| a29 | package class: `[$bits(T)]`, `[$bits(int)/8]`, `[N*$bits(byte)]`, `[LB]`, `[$clog2(N)+1]`, `[N>1?3:4]`, plain class `[$bits(shortint)]` | WR x4, RW x2 before the fix, then RR; WW x1 (`?:`) |
| a30 | function / task / named-block locals, package function | no vpiSize on either side; n bytes = p bytes |
| a31 | interface-array port sized by a type param and a param derived from it | WR x4 |
| a32 | sized/based literals `[4'd3]` `[3'b101]` `[8'h0A]` `['d6]` `[8'o7]` `[2'b10][3'd3]` | WR x7 |
| a33 | one package, two importers (wildcard, explicit, scoped) | WR x3, EQUAL (gate) |
| a34 | interface-array ports sized by package params | WR x2 |
| b01 | 1-level flat patterns | no stamp on either side |
| b02 | 2-level patterns, 4 shapes, one ascending | WR x5, RR x2, WW x1 (ascending: golden stamps only the first row, we stamp both ends; predates the pass) |
| b03 | 3-level, logic and bit | WR x2, WW x2 (bit) |
| b04 | 4-level | WR x2, EQUAL (gate) |
| b05 | replication `'{3{..}}`, inner replication | WR x2 |
| b06 | `default:`, keyed rows | WR x2 |
| b07 | mixed rows (pattern + vector constant) | WR x3, WW x1 (a middle row that is a pattern gets a stamp in the golden; we stamp only the ends) |
| b08 | variable init, continuous assign, always_ff, localparam | WR x2, WW x1 (cont. assign pattern not stamped; predates the pass) |
| b09 | parameter default, port connection, parameter override | WR x2, WW x2 (port and override patterns not stamped) |
| b10 | package parameter and localparam | WR x3, WW x1 (package last row) |
| b11 | packed-struct element, typedef'd row | WR x4 |
| b12 | bit signed, `[3:0][0:0][7:0]`, `[0:0][0:0][7:0]` | WR x3, WW x2 (bit) |
| b13 | bit rows, bit typedef rows, logic signed, logic typedef rows | WR x4, WW x6 (bit) |

## Residues (ranked by cells; none is a break)

1. Pattern rows over `bit` (b03, b12, b13: 10 cells). Surelog's `adjustOpSize` gives a
   `bit_typespec` the generic branch (CompileHelper.cpp after :5638, `Bits(rtps)` = the full
   width: 24, 32). A `bit` typedef row array is a `packed_array_typespec` sized by its element
   (4). The law is written for logic_typespec. Pristine was wrong too (6/8/12).
2. Unpacked parameter multi-dim (a20 D, a25 E F G: 8 cells). The parameter site multiplies only
   the outer dimension (`uat9...range.width()`). This predates the pass (literal `[3][2]`: p 3).
3. Pattern stamp placement (b02, b07, b08, b09, b10: 6 cells): ascending ranges, a middle
   pattern row, cont-assign / port / override patterns. All predate the pass.
4. Typedef'd unpacked dims (a13: 3 cells): the golden counts only the declarator's own dims.
5. `[cond ? a : b]` with a parameter condition (a14 d, a29 u6: 2 cells): Surelog's evalExpr
   evaluates the condition without the instance and takes the else arm (6, 4).
6. Interface-body wire array not emitted (a16 w: 2 cells; the implementer's sn03).

## Cases

Gate (tests/probe/v11u495repro/cases, LAW files): SZ/a02 a04 a05 a19 a23 a24 a26 a33 EQUAL,
SZ/a09 a22 STRICT_NOTEQUAL; PW/b04 EQUAL. Evidence (tools/probe/v11u495repro/cases): the other
36, with LAW files. tests/LAWS.md regenerated (`law_index.py --check` clean).
