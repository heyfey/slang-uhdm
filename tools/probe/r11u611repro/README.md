# Pass 611 (r11u611repro): the full name golden gives a reference to a type and a reference inside a type

Implementer pass. Base 41523797e (dev/slang-v12.2-surelog-v1.94-uhdm-v1.94-uhdm2rtlil-v0.71.2).
No independent verifier has run yet (a verifier follows in the campaign).

Target: the first-divergence census rank 1 at the base: 13 tests (26 row-modes)
STRICT_NOTEQUAL with `fullname` as the first differing strict field.

Direction everywhere: A, LHS, `-` = golden (Surelog v1.94); B, RHS, `+` = ours.

## Census of the 13 tests (every differing record, `uhdm-strictcmp --max 200`)

| group | object, where it hangs | golden against ours | tests (records) | outcome |
|---|---|---|---|---|
| G1 type parameter default under a struct member | ref_obj `W` in the range of a type parameter's default `logic [W-1:0]` bound by a struct member | `<in>r_t.data.W` / `<in>d_t.W` (the default's parent: the member against the type_parameter) | typeparam_relay_name_capture, TypeParamRelayNameCapture (15/14 per mode); the only difference | § tpMemberReparentsDefault611: both convert |
| G2 indexed part select width under a var_select | ref_obj / folded constant's ref_typespec in the width of `q[i][0+:W/2]` | `...g_rf[0].rf.rf` / `...g_rf[0].rf` (named through the ips, not the var_select) | genloop_two_ff_halves_unpacked_elem (8); the only difference | § vsIpsWidthNamesByIps611: converts |
| G3 generate-array path index in the elaborated cont-assign clone | ref_obj `N` in `g[N-1].dout_reg` of `assign dout = g[0].dout_reg ^ g[N-1].dout_reg` | `...g[N - 1].dout_reg.g.N` / `...g[N - 1].dout_reg.N` (index parent: the bit_select against the hier_path) | genscope_memory_dyn_index (1); the only difference | § elabCaGenArrIdxAtElem611: converts |
| G4 enum cast clone | ref_obj `W` in the base logic_typespec of an enum typespec reached through a cast `q_e'(...)` in the elaborated view | `<in>q_e.W` / empty | enum_array_unpacked_elem_write (16) | residue: Surelog clones the enum typespec (and its base typespec, parented at the base ref_typespec) per elaborated cast; ours shares the definition's object whose base logic_typespec has no parent. Needs a per-cast clone; one shared object cannot carry both golden names (definition: empty, clone: `...q_e.W`). Minimal: tools/probe/r11u611repro/cases/E/e01 (module-level cast, golden `<in>e_t.W`, ours empty) |
| G5 type parameter struct default unparented | ref_typespec `arr` of a member of `parameter type bundle_t = struct packed {...; entry_t [3:0] arr;}` | `<in>arr` / `<in>bundle_t.arr` | struct_arrayfield_nested_read (4) | residue: golden's struct default has no parent; a plain struct default with the same continuous assignment keeps the type_parameter (a30), the member typed by another type parameter with dims is the candidate (that cell, tools/probe/r11u611repro/cases/S/s05, is not uhdm-cmp equal) |
| G6 folded constant / pattern parenting | ref_typespec under a folded replication constant, under a tagged pattern | empty / `work@dut.u_c.data_i`, empty / `work@dut`; `work@top` / empty | concat_folded_replication_port_actual (1), cond_pattern_packed_struct_array_elem (2), AssignmentPatternInAssignmentPattern (1) | residue: the constant / pattern is unparented in golden (vpiParent differences also on the unnamed objects); passes 601/607 own constants' typespecs |
| G7 typedef of a type parameter (walk diverges) | ref_typespec under `data_t` / `entry_t` / `second_alias_t.x` / `hdr_t.inv` | the typedef's copy (`work@top.data_t`) against ours (`data_t`), and different objects listed (names, spans) | typaram_pav_dims (3), typaram_typedef_2d (5), TypedefAlias u2r (5), func_zero_arg_reads_signal (5) | residue: the walk diverges (different typespec objects, § tpMemberBindsDefDefault524's residues m05/m10 shape); not a naming rule |

Probe census: the sampled run of 200 `STRICT_NOTEQUAL differ:fullname` probe rows
was queued behind the sweep lock and withdrawn (the probe corpus is 42k rows; the
gate's probe stage measures the movers instead).

## Laws

### § tpMemberReparentsDefault611 (R11U611_TPMEMBERPARENT_OFF) — src/TypeEmit.cpp, buildStructTs and buildUnionTs

Surelog's struct / union member loop ends with `member_ts->VpiParent(m)`
(CompileType.cpp:1961-1970) on whatever compileTypespec returned; for a type
parameter's bare name that is the parameter's own Actual_typespec (the default
object § tpMemberBindsDefDefault524 binds), so the last member compiled that
names the parameter owns it: golden `<in>s_t.a.W`, `<in>s_t.b.W` for two
members (a07), `<in>r_t.e.W` for the second of two structs (a08). Ours left the
type_parameter as parent and stored the parameter's chain name on the range's
references (`work@dut.d_t.W`). The law re-parents the default at the member and
unstores the references' full names inside it (UHDM's ComputeFullName then reads
the chain). Overrides § tpMemberBindsDefDefault524's "the shared object keeps its
own parent" in these cells.

Golden's exception (found on the grid, not in the source): a continuous
assignment writing a whole variable / net of the parameter's type in the body
(a24, a29 an output port, a13, a19, a03) leaves the default with NO parent; ours
keeps the type_parameter there, which reads strictly equal, so the law abstains
(tpDefaultCaLhsVar611). An overriding instance (a17) re-parents in golden even
then: residue.

Clauses: CLAUSES (a01/a02, a04/a03, a20/a24; abstentions a17, 524's m05/m10).

### § vsIpsWidthNamesByIps611 (R11U611_VSIPSWIDTH_OFF) — src/ExprEmit.cpp, the var_select trailing indexed_part_select

The width twin of § vsIpsBaseNamesByIps147: a width that is not a bare name names
its references through the ips (whose own name doubles the base): golden
`work@dut.q.q.W`, ours `work@dut.q.W`; a bare width keeps the var_select's name
in golden too (b03, b13). Clauses: b01/b13, b15/b16.

### § elabCaGenArrIdxAtElem611 (R11U611_ELABCAGENIDX_OFF) — src/ExprEmit.cpp, the HierarchicalValue path builder

The elaborated module's continuous assignment whose right-hand side is an
operation is Surelog's clone (UhdmWriter::writeCont_assign's operation arm, the
clone § hierPathSelIdxCloneKeepsElem178v / § elabCaBaseSelRefIdxAtElem290
measured on member paths): clone_tree parents the index of the leading select of
a generate-array path at the clone's bit_select. An expression index reads
`work@dut.g[N - 1].r.g.N` (ours `...r.N`), a reference index `work@dut.g[K].r.K`
(ours `work@dut.K`). Non-operation right-hand side (c02), a process (c04), the
definition view keep ours. The `--elabuhdm` listing was already equal at the base
(c01, c06 with --elabuhdm on both sides) and the law stays out of it.
Clauses: c05/c02, c01/c04.

## Grid (tests/probe/r11u611repro/cases, residues tools/probe/r11u611repro/cases)

`tools/probe/r11u611repro/grid.sh <binary> <workdir>` runs each case (golden
first) and prints the uhdm-cmp and strict verdicts.

| cells | golden's name differs from base | new binary right | moved away |
|---|---|---|---|
| A (31) | a01 a04 a06 a07 a08 a09 a10 a11 a14 a17 a18 a20 a21 a22 a23 a25 a26 (17) | 15 of 17 (a17 abstention; a22 now strictly differs on a `line` field of the block-local variable's typespec, a pre-existing difference behind the fixed name) | 0 |
| B (15) | b01 b02 b04 b05 b06 b08 b09 b10 b11 b12 b15 (11) | 11 of 11 | 0 |
| C (11) | c01 c03 c05 c06 c07 c08 (6) | 6 of 6 | 0 (c09-c11 uhdm-cmp not equal at both binaries for other reasons) |

Switch-off identity: `R11U611_OFF=1` on the new binary writes the pristine
binary's bytes on all 53 grid cells.

Invariants of the grid templates and the cell that flips each:
- A: one module (flipped: a09 interface, a10/a11 a child instance, a10 two
  instances); a packed struct typedef (a04 anonymous, a06 union, a14 unpacked,
  a27 a type parameter's struct default); one member of the parameter (a07 two,
  a08 two structs); default in force (a11, a17 override); `logic [W-1:0]` default
  with a parameter bound (a28 a literal default); no other use of the parameter
  (a03, a13, a15, a18 port, a20-a26 variable positions, a29 a port written).
- B: an unpacked array of a parameter-width vector; `+:` (b09 `-:`); width forms
  `W/2` `W-4` `$clog2(W)` `W` `4` (b01-b05, b07); base `0` (b08 a reference base);
  two selects (b10 three); module process (b02, b12 continuous assignment /
  always_comb, b06 b11 generate scope).
- C: a generate array `g` of one variable `r`; operation right-hand sides `^`
  (c01), `~` (c05), `?:` (c07), `{}` (c08); index `N-1` (c03 `N-2`, c06 a
  parameter reference `K`); module-level continuous assignment (c04 process, c09
  generate-scope assignment, c10 net declaration assignment).

## Movers (predicted before the gate)

- surelog: CONVERSION TypeParamRelayNameCapture default and testflags.
- uhdm2rtlil: CONVERSION genloop_two_ff_halves_unpacked_elem, genscope_memory_dyn_index,
  typeparam_relay_name_capture (default and testflags each).
- probe: the new r11u611repro rows (only-fresh); possible CONVERSION / CHANGE of
  earlier cases with the three shapes (a var_select's ips with an arithmetic width,
  e.g. r11v140repro/sca/a19_elem_ips_width, v11u312repro/cases/VP/vp07_width_lp;
  a struct member typed by a type parameter, r11u524repro cases; a generate-array
  path in an elaborated operation continuous assignment). No regression.
- svtests (not run by the implementer): rows with a var_select trailing ips with
  an arithmetic width may move toward golden; none predicted to regress.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final binary: exit 0.

- probe: regressions=0 conversions=6 changes=0 only-fresh=50 (the 50 cases of
  this pass, all EQUAL). Conversions, STRICT_NOTEQUAL differ:fullname -> EQUAL:
  r11u149verify/cases/scv/n01_2d_elem_ips_width, r11v140repro/sca/a19_elem_ips_width,
  v11u246repro/cases/PE/e15_ips_width, v11u308repro/cases/VA/va14_rdcat
  (§ vsIpsWidthNamesByIps611); v11u225repro/cases/FA/f01, f02 (§ elabCaGenArrIdxAtElem611
  on an interface-array path `b[K].w` in an operation right-hand side).
- surelog: regressions=0 conversions=2 (TypeParamRelayNameCapture, both modes).
- uhdm2rtlil: regressions=0 conversions=6 (genloop_two_ff_halves_unpacked_elem,
  genscope_memory_dyn_index, typeparam_relay_name_capture, both modes each).

Against the prediction: surelog and uhdm2rtlil exactly as predicted; probe as
predicted in kind (a19 named), plus the interface-array cells f01/f02, which
the prediction did not name (the law's path builder is shared by generate and
interface arrays).

## Residues

- tools/probe/r11u611repro/cases/A/a17: an overriding instance with a continuous
  assignment to a variable of the parameter type; golden re-parents at the member
  (`<in>s_t.a.W`), ours `<in>d_t.W` (law abstains).
- tools/probe/r11u611repro/cases/A/a12: struct typedef inside a generate block:
  uhdm-cmp not equal at both binaries (gen_scope listing).
- tools/probe/r11u611repro/cases/A/a22: after the name, strict `line` of a
  block-local variable's logic_typespec (golden 1:56, ours 5:5).
- tools/probe/r11u611repro/cases/C/c09, c10, c11: uhdm-cmp not equal at both
  binaries (generate-scope continuous assignment, net declaration assignment, a
  select of the path).
- G4-G7 above (8 tests, 16 rows).
