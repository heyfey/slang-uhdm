# Pass 682 (r11u682repro) — implementer

Base 54e847917 (slang v12.2, Surelog / UHDM v1.96, uhdm2rtlil v0.71.4).
Grids: `cases/BL` (`$bits` of a literal) and `cases/TG` (an unpacked array of
a module typedef declared in a generate block). The strictly EQUAL cells (both
modes) are under `tests/probe/r11u682repro/cases/` with a `LAW` file; the
residues stay here under `cases/`. Clauses: `CLAUSES`. LHS / golden = Surelog
v1.96; RHS = ours. No independent verifier has run on this pass yet.

## Table by cause

Twelve uhdm2rtlil targets, read in both modes against golden on the base
(object keys golden and ours do not share, idlist; the two modes read the
same counts on every target). Converted: 2.

| target (keys) | what differs | cause | taken | after (default / testflags) |
|---|---|---|---|---|
| unpacked_elem_packed_row_select (16) | the elaborated `sheet0` / `sheet1` (generate block `g_chi_w`) element typespec: golden a clone of `sheet_t` with no parent, no vpiTypedefAlias, no vpiInstance, its `W-1` bound an unlocated INT constant; ours the definition's named alias clone parented to the variable | the boundary of modTdElemElabCopy517 (module scope only) | yes, `§ tdElemElabCopyGenScope682` | STRICT_EQUAL / STRICT_EQUAL (6 keys left: the module-scope cont_assigns at lines 5-6, golden shares the definition's cell, ours copies it; no comparator reads it, cells TG t12 read the same) |
| unsized_literal_wide_xz (36) | `$bits('hz_0000_0000)` and two more: golden keeps the sys_func_call (argument constant, vpiTypespec ref to the left side's typespec) in both views, ours folded to 32 / 33 | `$bits` of a literal never folds in the definition compile | yes, `§ bitsLiteralArgKeeps682` | STRICT_EQUAL / STRICT_EQUAL (12 keys left: golden's call ref binds a copy of the left side's logic_typespec with its range, ours binds the net's; strict reads it equal) |
| packed_func_formal_elem_width (20) | `assign s0 = SUB[0]` with `SUB = gsl(N)`: golden folds the elaborated select to a 16-bit BIN constant, ours keeps the bit_select; ours writes a bit_typespec with ranges under the parameter golden lacks | the evaluator's fold of a select of a parameter initialised by a constant function (OFF = gol(SUB) is not folded by golden) | no: the boundary between SUB and OFF is not decoded | unchanged |
| elem_copy_field_write_alias (21) | golden's struct_typespec `ctrl_t` copy with six members under a ref_typespec, a constant under an operation (line 62) | not decoded | no | unchanged |
| func_const_table_packed_elem_select (22) | import_typespec parents, per-parameter copies of `rand_perm_t` in ours, int_typespec copies | passes 671 / 680 named it (typedef copy per use); pass 679's binary leaves it at 22 keys | no | unchanged |
| typedef_packed_alias_elem_dyn_row_select (34) | elaborated element clones of the `$unit` typedefs `WordIdx` / `LineT` (golden parentless, ours parented); a ternary port actual in an instance of a generate loop | modTdElemElabCopy517's home clause ($unit is outside it; this pass's law keeps that clause, residue TG/r21_unit) and a port-actual cause | no | unchanged (pass 679's binary: 34 keys) |
| packed_struct_array_member_read (35) | `$bits(rom_digest_i[k].data)` as a parameter override (hier_path kept by golden), packed_array_net against ours' var | not decoded | no | unchanged |
| dyn_elem_member_slice_compound_write (46) | a hier_path's name and more | not read in depth | no | unchanged |
| unit_typedef_bits_port_width (37) | `$bits(op_e)` of a `$unit` enum typedef reached through a macro from another file: golden binds `op_e` as a logic_net and keeps the call | a cross-file `$unit` resolution quirk of Surelog | no | unchanged |
| func_unpacked_table_arg_bit_accum (38) | the vpiInstance of a logic_typespec under an array_typespec (package) | not decoded | no | unchanged |
| param_default_pattern_packed_words (40) | a range of a logic_typespec where ours writes an int_typespec; generate-scope indexed part selects; an integer_typespec of a cast | several | no | unchanged |
| const_func_case_chain (43) | a typespec reference under a constant | not read in depth | no | unchanged |

Pass 679's binary (scratch E) leaves unpacked_elem_packed_row_select (16),
typedef_packed_alias_elem_dyn_row_select (34) and
func_const_table_packed_elem_select (22) where the base has them; no hunk of
this pass touches `materializeDefNetTs`.

## The laws

**§ bitsLiteralArgKeeps682** (`R11U682_BITSLIT_OFF`, ExprEmit.cpp, the
`$bits` keep decision beside bitsCallArgNeverFolds133). Surelog's
`compileBits` folds only when `getTypespec` types the argument; a literal is
neither a data type nor a signal, so the definition compile mints the
sys_func_call with the literal as its argument and the elaborated cell keeps
it. Golden keeps the call for every literal form (unsized, wide, sized,
`'b1`, `'1`, decimal, signed, string, real) in a continuous assignment, an
always_comb, an if and a case arm, a function and a task body, a
parameter's definition value and the definition's port actual. It folds in
the views compiled with Reduce::Yes: the elaborated port actual (k28_port
against k56_port_via_ca) and the elaborated package listing (k43_pkg_func,
k48_import_func, k54_pkg_class_ooblock), but not in a method written in a
class body (k47_pkg_class).

**§ caBitsLiteralShares682** (`R11U682_BITSLITSHARE_OFF`, ModuleEmit.cpp,
beside caBitsTypeParamShares540). writeCont_assign reduces such a call to
nothing, so it clones the cell only through DetectUnsizedConstant (a
constant of vpiSize -1) or a reference delay. Golden's elaborated listing
shares the definition's cell for 8'h1, 40'h1, 'b1 (no vpiSize), 5, a string
and a real, and clones for 'h1, 'hz, 'd5, '1, 'sh1 (k26_child2_sized against
k40_child2_unsized, where the share is visible in the names); a literal
delay keeps the share, a parameter delay clones (k46 against k49).

**§ caRefDelayDefNoSysTs682** (`R11U682_REFDLYTS_OFF`, ModuleEmit.cpp, the
definition-view stamp of a whole-right-side system call). A cell whose delay
is a reference is cloned before the stamp, so the definition's call keeps no
typespec (k53_signed_delay_param, `$signed` too, where the base wrote one)
against a literal delay (k52_signed_delay).

**§ tdElemElabCopyGenScope682** (`R11U682_TDELEMGEN_OFF`, TypeEmit.cpp,
widening modTdElemElabCopy517's home clause). The elaborated element of an
unpacked array of a module logic typedef declared in a generate block (any
depth: for-generate of one and three iterations, if-generate, nested, a
child module) is the clone without alias, instance or parent, one per
iteration, as at module scope. A block of a process keeps the alias clone
(t03_gen1 against t28_block_plain).

## Grid coverage

80 cells (BL 52, TG 28), both modes, final binary against pristine
(`prun.sh`, `lcobjects.sh`):

- the base is not equal to golden in 69 cells (each mode); the patched
  binary reads STRICT_EQUAL in both modes in 44 of them. The 54 gate cases
  are those 44 and 10 controls equal on both binaries; the 25 cells left
  are the residues below (unchanged or closer, none further).
- an object neither golden nor the base has (`idnew.py`): 1 cell,
  BL/k13_ca_signed: the `'sh1` argument's int_typespec without a parent
  (golden parents it to the ref_typespec). It is the literal emitter's
  existing shape (k57_signed_operand writes the same on the base); the cell
  reads STRICT_EQUAL in both modes.
- golden's objects missing rose in one cell, BL/k34_netdecl in
  `--elabuhdm` (10 to 14): golden's unreached definition cell of the net
  declaration (kept by a parent pointer) is no longer in our file; the
  reached view reads STRICT_EQUAL. Unreached objects do not decide (COMMON,
  2026-12-11); named here.
- switch-off identity: `R11U682_OFF=1` gives the pristine bytes on all 80
  cells.

## Residues (tools/probe/r11u682repro/cases)

| cell | first differing object | cause |
|---|---|---|
| BL/r27_cast | `$bits(4'(1))`: golden keeps the call, ours folds | a cast is not a literal; abstained |
| BL/k23_gen3, BL/k44_gen_if_sized | the elaborated generate-scope cell: golden keeps the call, ours folds (as on the base) | the generate-scope elaborated cont_assign path |
| BL/k31_lparam_unsized, k36_range, k42_port_unsized, k50_pkg_param | the evaluator's value: `$bits('h1)` is -1 to Surelog (4294967295, -2, 18446744073709551615), a sized one gives no parameter value | the evaluator over a kept call |
| BL/k24_func, k25_operand, k32_plus_unsized | golden does not reduce a function or an operation over the kept call | the same |
| BL/k39_sel_lhs_sized | golden stamps the definition call under a part-select left side | the stamp of a select left side |
| BL/k41_netdecl_sized | the net declaration assignment's elaborated share | the net-declaration path |
| BL/k57_signed_operand, k58_signed_call_arg | the signed literal's int_typespec parent | the literal emitter (base) |
| TG/r13_child2 | the definition view of a child's generate scope | other causes; the law's objects match |
| TG/r14_bit | bit typedef (modTdElemElabCopy517's base-kind gate) | abstained |
| TG/r15_pkg, r21_unit, r17_gen_local_td, r18_iface | the typedef's home | abstained |
| TG/r16_scalar, r19_dyn, r20_net | other paths | abstained |
| TG/t24_gen_in_always_ctl, t27_func_local, t28_block_plain | a process or function local (golden keeps the alias clone; the cells differ for another cause) | pair partner |

## Predicted movers

uhdm2rtlil: unpacked_elem_packed_row_select and unsized_literal_wide_xz
convert in both modes (CMP_NOTEQUAL to STRICT_EQUAL). No other suite row
holds `$bits` of a literal that slang accepts (Surelog
ProceduralNameChecks has one; slang rejects the test). Rows with an
unpacked array of a module logic typedef in a generate block may move in
content (42 corpus files hold a generate and a module logic typedef; not
enumerated). Probe stage: only this pass's new cases. sv-tests (not run):
rows with `$bits` of a literal in a module or a module typedef array in a
generate block, none named.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=54 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    CONVERSION unpacked_elem_packed_row_select default   CMP_NOTEQUAL -> CMP_EQUAL (strict equal)
    CONVERSION unpacked_elem_packed_row_select testflags CMP_NOTEQUAL -> CMP_EQUAL (strict equal)
    CONVERSION unsized_literal_wide_xz default           CMP_NOTEQUAL -> CMP_EQUAL (strict equal)
    CONVERSION unsized_literal_wide_xz testflags         CMP_NOTEQUAL -> CMP_EQUAL (strict equal)

The movers are the predicted ones; the 54 new cases read EQUAL with the
strict comparator equal. Not run: sv-tests and downstream.

Content scan against the control sweep of the base: 103 pairs moved in
content. 54 are this pass's new probe cases (only in the sweep), 4 are the
conversions above, and the other 45 (the UVM rows SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard, ApbSlave's column, the ibex and prim rows of
uhdm2rtlil, Tnoc read by the raw walk, and one probe case read RAW
equal) are the worktree's checkout path: the pristine binary rerun on
each row's own command line in this worktree gives a database
STRICT_EQUAL (`--canon-fullname 2`) to the gate's, Tnoc byte-identical. No
open row moved.
