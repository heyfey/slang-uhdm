# v11u528: verification of pass 528 (§ pkgElemTsCloneInst528, § paramTableSelElemTs528)

Verifier pass of r11u528. Base c9d570ba6 with /tmp/r11u528.patch applied. Pristine binary = c9d570ba6
(md5 2f5ea757), law binary = base + patch (md5 9370d56c). Direction: golden = Surelog v1.88.

## Verdict: ACCEPT

No pristine-right, patched-wrong cell in 70 grid cases, the probe stage, either corpus, sv-tests or the
downstream stage. No verifier fix was needed, so no `R11V528_*` switch exists. The patch touches only
src/ModuleEmit.cpp, src/ParamEmit.cpp, tests/LAWS.md and the pass's own directories. It does not edit
results/, hard-code any paths or dispatch a fenced test.

## Reproduction (implementer's grid, 25 cells)

All 25 cells read as the implementer tabled them: PE pe01-pe04, pe07 and pe08 EQUAL; pe05, pe06,
HX hx01-03 and hx05 NOT_EQUAL; ts01, ts02 and ts05 STRICT endcol; ts04 EQUAL; ts03 STRICT endcol on both
binaries; r11u522 T t01/t07 endcol, t06 col, t03 EQUAL, t02/t04 NOT_EQUAL, t05 endcol on both binaries.

## Attack grid (tools/probe/v11u528repro/cases, moved cells under tests/probe/v11u528repro/cases)

pristine -> law. "law fires" means the law binary's bytes differ from the pristine binary's.

| case | shape | pristine | law | note |
|---|---|---|---|---|
| A a01 | `cfg_pkg::LUT[cfg_pkg::IDX]`, `[IDX-1]` | NOT_EQUAL | EQUAL | moved |
| A a06 | struct-element table (control) | EQUAL | EQUAL | abstains (packed_array_typespec), moved |
| A a11 | two packages, same table name, different shapes | NOT_EQUAL | EQUAL | moved |
| A a16 | `cfg_pkg::LUT[SEL]`, two instances, SEL 1 and 3 | NOT_EQUAL | STRICT fullname(1) | moved |
| A a18 | `import cfg_pkg::*`, `LUT[IDX]`, localparam table | NOT_EQUAL | EQUAL | moved |
| A a21 | ascending 3-D table, one and two selects | NOT_EQUAL | EQUAL | moved |
| A a02 / a13 | genvar index in a generate for | NOT_EQUAL | NOT_EQUAL | residue (as pe06): golden keeps bit_select unfolded |
| A a03 | signed table | NOT_EQUAL | NOT_EQUAL | residue: constant vpiDecompile |
| A a04 | `bit` table | NOT_EQUAL | NOT_EQUAL | residue: constant vpiDecompile |
| A a05 | unpacked table | NOT_EQUAL | NOT_EQUAL | abstains; residue: constant decompile |
| A a07 | select in an interface | NOT_EQUAL | NOT_EQUAL | abstains; residue: constant decompile |
| A a08 | part selects `LUT[2][3:0]`, `LUT[1:0]` | NOT_EQUAL | NOT_EQUAL | abstains; residue: ref_obj |
| A a09 | table = other parameter | NOT_EQUAL | NOT_EQUAL | residue: ref_obj BASE in param_assign |
| A a10 | implicit type `parameter [3:0][7:0]` | NOT_EQUAL | NOT_EQUAL | residue: int_typespec vpiInstance |
| A a12 | typedef'd table type | NOT_EQUAL | NOT_EQUAL | residue: logic_typespec(lut_t) name |
| A a14 | always_comb and function readers | NOT_EQUAL | NOT_EQUAL | abstains; residue: constant decompile |
| A a17 | net declaration assignment | NOT_EQUAL | NOT_EQUAL | abstains; residue: constant decompile |
| A a19 | package table built from another package's table | NOT_EQUAL | NOT_EQUAL | law fires on `base_pkg::PAIR[0]`; first diff unchanged (operation in param_assign) |
| A a20 | module parameter of a package typedef | NOT_EQUAL | NOT_EQUAL | abstains; residue: operation in param_assign |
| A a22 | 2-bit elements plus a one-bit select | NOT_EQUAL | NOT_EQUAL | law fires; package diff gone, residue: constant vpiSize (1-bit select) |
| B b02 / b03 / b04 / b07 | shortint / longint / integer / int signed K | NOT_EQUAL | STRICT endcol(1) | moved |
| B b08 | `tbl_pkg::word_t K` (typedef of int unsigned) | NOT_EQUAL | STRICT endcol(1) | moved |
| B b09 | 2-D table, single select | NOT_EQUAL | STRICT col(1) | moved |
| B b13 | module `#(parameter int unsigned K = ...)` | NOT_EQUAL | STRICT endcol(1) | moved |
| B b14 | `import tbl_pkg::*`, `T2[1][0]` | NOT_EQUAL | EQUAL | moved |
| B b16 | 4-D table, three and two selects | NOT_EQUAL | STRICT endcol(2) | moved |
| B b18 | `T2[R][1]`, two instances | NOT_EQUAL | STRICT endcol(2) | moved |
| B b20 | module-local signed table, int K | NOT_EQUAL | EQUAL | moved |
| B b01 / b05 | byte / byte unsigned K (16-bit element truncated) | NOT_EQUAL | NOT_EQUAL | law fires; residue: constant decompile (truncation) |
| B b15 | 48-bit element into int unsigned | NOT_EQUAL | NOT_EQUAL | law fires; residue: constant decompile |
| B b11 | `T2[tbl_pkg::ROW][0]` | NOT_EQUAL | NOT_EQUAL | law fires; residue: ref_typespec(work@top.tbl_pkg::T2) under constant |
| B b19 | K in an interface | NOT_EQUAL | NOT_EQUAL | law fires; package diff gone, residue: logic_var v |
| B b06 | untyped K | NOT_EQUAL | NOT_EQUAL | abstains; residue: ref_typespec under constant |
| B b10 / b12 / b22 / b23 | K read by always_comb / in a generate block / by another parameter / by a function | NOT_EQUAL | NOT_EQUAL | abstains; golden has the law's element logic_typespec (package Instance) here too: the law's reach is limited to the cont-assign fold path |
| B b17 | `bit` table | NOT_EQUAL | NOT_EQUAL | abstains (dump identical modulo ids); residue: var_select |
| B b21 | typedef-element table | NOT_EQUAL | NOT_EQUAL | abstains (dump identical modulo ids); residue: logic_typespec vpiInstance |
| B b24 | K declared in the package | NOT_EQUAL | NOT_EQUAL | abstains; residue: logic_typespec vpiInstance |

17 cases moved to tests/probe/v11u528repro/cases (A 6 with LAW pkgElemTsCloneInst528, B 11 with LAW
paramTableSelElemTs528). On the law binary they read 7 EQUAL and 10 STRICT_NOTEQUAL. 28 stay here as residues.

## Residues, ranked

1. paramTableSelElemTs528's reach: K read only by always_comb, a function or another parameter, or K
   declared in a generate block (b10, b12, b22, b23). Golden carries the same element typespec with the
   package Instance. The law sits on the continuous-assignment fold path only.
2. A genvar-indexed select in a generate for (a02, a13, as pe06): golden keeps the bit_select unfolded.
3. A narrower integer atom than the element (byte, byte unsigned, b01/b05) and a wider element (b15):
   the folded constant's decompile differs.
4. Constant decompile of signed, `bit`, unpacked, interface, always, function and net-declaration selects
   (a03, a04, a05, a07, a14, a17).
5. A parameter index under ParamEmit (b11): ref_typespec(work@top.tbl_pkg::T2) under constant.
6. hex_literal_wildcard_digits and paramod_struct_default_array_fill (census F4/F5): CMP_NOTEQUAL on both
   binaries, as claimed.

## Switch-off identity

- R11U528_OFF=1 against pristine: 90 of 90 md5-identical (70 grid cases + 20 random probe cases, seed
  5281). Each switch alone (R11U528_PKGELEMTSINST_OFF, R11U528_PARAMTABLESELTS_OFF) restores the pristine
  bytes of exactly the cases its law changed: 26 and 12. 52 cases are untouched by either law.
- uhdm2rtlil: 20 random CMP_EQUAL names (seed 5282), both modes, same work directory with old output
  deleted: 40 of 40 databases identical (pristine, OFF and ON alike).

## Full gate (law binary = final binary, base c9d570ba6, against the c9d570ba6 control rows)

| stage | rows | moved | detail |
|---|---|---|---|
| probe | 34748 (34720 + 28 new) | 1, toward golden | v11u254repro/cases/P/vp07_otherpkg_idx NOT_EQUAL -> EQUAL; the 28 new cases are 14 EQUAL and 14 STRICT_NOTEQUAL (endcol 12, fullname 1, col 1) |
| uhdm2rtlil, both modes | 3066 | 6 | pkg_packed2d_localparam_elem_addr_decode d/t -> CMP_EQUAL strict equal; pkg_table_flat_multi_index d/t -> STRICT endcol(3); pkg_param_elem_select d/t -> STRICT fullname(2) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 | PkgParamElemSelect d/t -> CMP_EQUAL strict equal; PackedTableFlatSelect d/t -> STRICT endcol(3) |
| sv-tests | 2346 | 0 | |
| downstream | 1533 | 0 | verdict counts identical to control |

The committed results/golden_surelog.csv lists 798 names, but the control and the suite list 883.
Both claimed Surelog movers are among the 85 names missing from the baseline. The suite was run as the
control's 883 names minus the 4 fenced ones. check_svtests reports p489 and scr1 as EQUAL -> DIFFERENT and
two status changes (p751, rggen) against results/golden_svtests.csv. The c9d570ba6 control has the same four rows,
so this pass did not cause them.
