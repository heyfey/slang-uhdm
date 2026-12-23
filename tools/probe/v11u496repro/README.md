# v11u496 — adversarial verification of pass 496 (§ pkgPackedConcatFolds496, § pkgCatCopyIsFoldedBin496, § pkgCatReadIsFoldedBin496, § pkgCatDefaultReadIsFoldedBin496)

Base e7209f124 (v1.88 matrix, passes 494 and 495 landed). Implementer patch r11u496 (made against
0d377880d) applied with `git apply -3`, 0 unmerged. Binaries built in this worktree (in-tree deps):
pristine = base, patched = base + 496, verified = base + 496 + the fix below. Golden = Surelog
v1.88 (51a077097). Baselines: results/golden_*.csv (v1.87 statuses); control = the base sweep.

## Verdict: ACCEPT-WITH-FIX

No pristine-right, patched-wrong cell in 76 attack cases, the implementer's 57-cell grid, 20 random
probe cases and every corpus row. One law-shaped inaccuracy found and fixed: the folded constant's
digits when the concatenation's own width differs from the parameter's width.

### The fix — § pkgPackedConcatFolds496, `pkgCatDigits496` (src/EmitHelpers.h), `fixOn(496, "R11V496_CATWIDTH_OFF")`

The patch wrote the parameter's value at the PARAMETER's width w. Golden writes the
CONCATENATION's digits (width wc of the initializer before the implicit conversion):

| case | source | golden | patch | fix |
|---|---|---|---|---|
| f02 / b37 extend | `logic [7:0] X = {2'b01, 2'b10}` | `BIN:0110`, size 8, qualified read `8'b0110` | `BIN:00000110` | wc digits |
| f01 / b36 truncate | `logic [3:0] X = {4'h1, 4'h2}` | `BIN:0010` + vpiDecompile `0010` (package elab Rhs, import copy, wildcard read) | no decompile | truncated concat takes the replication decompile form |
| f04 repl truncate | `logic [3:0] X = {3{2'b01}}` | `BIN:010101` (all wc digits), decompile `010101`, qualified `4'b010101` | `BIN:0101` | replication keeps all wc digits (the replication evaluated on its own) |
| f03 repl extend | `logic [7:0] X = {2{2'b01}}` | `BIN:0101` | `BIN:00000101` | wc digits |

Sites: `pkgCatReadBin496` (reads), the § pkgCatCopyIsFoldedBin496 and
§ pkgCatDefaultReadIsFoldedBin496 Rhs in src/ParamEmit.cpp. Equal widths (every implementer cell,
every corpus row) are untouched: the fix returns `pkgCatBits496(v, w)` there.

## Numbers (verified binary)

- probe, the 377 cases with a package parameter whose RHS has a `{` (scan of tests/probe, own
  cases and fenced names excluded): 63 back to the v1.87 status (56 EQUAL, 7 STRICT_NOTEQUAL),
  0 away, 147 EQUAL on both, 167 not equal on both (126 NOT_EQUAL, 41 STRICT_NOTEQUAL).
  The implementer's split "131 equal on both, 146 stay" sums to 340, not 377; the 63 / 0 reproduce.
- probe, full stage (32219 cases) against the control (32107 common): 63 moved, all 63 back to
  the v1.87 baseline status, 0 away; new cases 36 r11u496 (all EQUAL) and 76 v11u496.
- uhdm2rtlil, full corpus (1533 tests x 2 modes, fenced excluded) against the control: 16 rows
  moved, all CMP_EQUAL + strict equal, 0 away: ibex_branch_predict, ibex_compressed_decoder,
  ibex_decoder, ibex_icache, ibex_multdiv_fast, ibex_multdiv_slow, ibex_wb_stage (each back to
  the v1.87 baseline) and pkg_concat_param_default (new in v0.71), both modes.
  ibex_compressed_decoder is one more than the implementer's 12: pass 494 is in this base.
- Surelog, full corpus (879 tests x 2 modes, fenced excluded): PkgConcatParamFold CMP_NOTEQUAL
  -> CMP_EQUAL (strict equal) both modes, 0 away; Earlgrey_0_1 kept its control status.

## Switch-off identity

- `R11U496_OFF=1` on the verified binary vs pristine, same work-directory path length: 507 of
  507 probe databases byte-identical (the 412-case scan set incl. the implementer's 35 gate
  cases, the implementer's 21 tools/probe grid cells, 76 attack cases; 2 cases write no db);
  on the patch-only binary: 412 of 412 + 108 of 108 (grid, attack, 20 random probe cases).
- 20 random uhdm2rtlil rows x 2 modes: 40 of 40 databases byte-identical (patch-only binary).
- `R11V496_CATWIDTH_OFF=1` on the verified binary vs the patch-only binary: 507 of 507 identical.

## Attack grid, § pkgPackedConcatFolds496 (tests/probe/v11u496repro/atk = EQUAL; tools/probe/v11u496repro/atk = the rest)

pristine / patch / verified probe verdict. E = EQUAL, N = NOT_EQUAL.

| axis | cells | pristine -> verified |
|---|---|---|
| 2-state signed, ascending, offset range, integer, byte/shortint, typedef int, logic unsigned, scalar 1-bit | b02 b10 b11 b28 b42 c05 c06 c03 | N -> E |
| repl inside concat, concat inside repl, nested, concat of folded concats, repl with param count | b05 b06 b07 c04 c11 | N -> E |
| operands from three packages, x through another package's parameter, package function in the concat, $clog2/$bits casts, negative literal | b08 c01 b29 b30 c10 | N -> E |
| two declarators in one statement, wildcard + qualified in one module, interface, module function, initial/$display, binop read, `$bits` read, package-to-package binop, unread module default | b32 b19 b26 c02 c12 c08 d03 c15 e03 | N -> E |
| width mismatch (the fix) | b36 b37 f01 f02 f03 f04 f06 f07 | N -> N (patch) -> E |
| abstain: z literal, packed struct target | b03 b46 | E -> E (byte-identical) |
| abstain: unpacked target, assignment pattern in concat, `$unit`, conditional over a concat | b01 b04 b09 b45 | N -> N, byte-identical to pristine |
| residues (below) | 32 cells | N -> N, smaller diff in every one |
| control: plain-literal module default read (e01) | e01 | N -> N, byte-identical |
| not legal / no golden | b25 streaming (Surelog writes no db), b43 `$unit` read in a package (slang rejects) | — |

Every NOT_EQUAL attack cell's dump diff is smaller on the verified binary than on pristine, or
unchanged and byte-identical (abstain cells); none grew.

## Residues of § pkgPackedConcatFolds496 (first differing object; LHS golden), ranked by cells

1. A module parameter whose default is `pkg::X`, READ in the body or passed on (b13, b18, b33,
   b41, d01, d04, e02, e04, b34, d02): golden binds the Rhs constant's ref_typespec to an
   UNLOCATED logic_typespec clone; ours to the package's located typespec. Pre-existing: the
   control e01 (`X = 4'b0110`, no concat) differs the same way on pristine. Not this law.
2. Reads the read road does not reach: generate scopes (b14, b15), package function body (b16),
   range bounds (b17, b31), class property initializer (b35), port connection (c09, ours
   `ref_obj work@dut.u.d.X`), case items (b40), enum member value (c16, ours `INT:6`, golden
   `BIN:0110`), parameter chains `Y = X` / `export` (b24, b39), module localparam concat of
   package params (c13), selects (b27). Same family as the implementer's a25/a30/a32/a55.
3. Module default variants: width differs from X (b20), untyped default (b21), expression
   default (b23), extend default (f05), replication default (b22: golden `4'b0101` in the elab
   listing, ours `0101`, plus a replication count constant golden leaves without vpiParent).
4. Value spelling: a `?` reached through an operand parameter (b44) — golden `BIN:?101`, ours
   `BIN:z101` (SVInt has no `?`); an `int` read of a 16-bit concat (b38) — golden reads
   `{8'hff, 8'h00}` as `INT:-256` (the concat's digits sign-extended), ours `65279`.
5. Signed shift of a folded signed parameter (b12), two declarators one with an x literal (c17),
   unpacked target (b01), pattern in concat (b04), `$unit` (b09, the implementer's a18).

## Evidence cases of § pkgPackedConcatFolds496 (tools/probe/v11u496repro/atk, not equal on the verified binary)

- b01_unpacked_cat
- b04_patt_in_cat
- b09_unit
- b12_signed_neg
- b13_hier_read
- b14_genif
- b15_genfor
- b16_pkgfunc
- b17_rangebound
- b18_multiinst
- b20_default_width
- b21_default_untyped
- b22_default_repl
- b23_default_expr
- b24_pkgchain
- b25_stream
- b27_select
- b31_pkg_range_use
- b33_localparam_default
- b34_wild_default
- b35_class
- b38_int_signed_cat
- b39_export
- b40_always_case
- b41_override_from_top
- b43_unit_read_in_pkg
- b44_qmark_in_operand_param
- b45_cond_cat
- c09_portconn
- c13_modcat_of_pkg
- c16_enumval
- c17_two_decls_mixed
- d01_top_default_chain
- d02_typedef_default
- d04_two_defaults
- e01_ctl_plain_default_read
- e02_default_read_once
- e04_default_read_twice
- f05_extend_default
