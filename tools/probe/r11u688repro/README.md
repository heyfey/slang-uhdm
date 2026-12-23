# Pass 688 (r11u688repro) — implementer

Base 90d55eef4. Grids: `cases/X` (a call bound to a package's import clone
of a subroutine, reached through `export`), `cases/P` (a bare package
parameter as the actual of a call that is a continuous assignment's right
side), `cases/Q` (the first listing's copy of a package pattern parameter
the instance reads). The strictly EQUAL cells are under
`tests/probe/r11u688repro/cases/` (each with a `LAW` file, 58 cases, both
modes); the residues stay here (`cases/X`, `cases/P`, `cases/Q`, and `cases/U`
for the row left open). Clauses: `CLAUSES`. LHS / golden = Surelog v1.96;
RHS = ours. No independent verifier has run on this pass yet.

## Table by cause

Key distance = object keys (kind, name, line, parent kind and name) golden
and ours do not share, ours-only + golden-only, default / testflags
(`-elabuhdm`). Verdicts with collection on.

| test | what differs (golden vs ours) | cause | taken | distance before -> after | verdict after |
|---|---|---|---|---|---|
| lrm_package_export (u, 96) | STRICT name, both modes: the actual `a` of `inc(a)` holds the formal copy of `top_pkg::inc` (alias `nib_t`) in golden, of `base_pkg::inc` (alias `base_pkg::nib_t`) in ours | the call binds the export clone; Surelog's evalFunc stamps the actual with the formal of the function it binds | **§ exportCloneCallArgOwnFormal688** | 96/96 -> 96/96 (the binding is not in the key) | STRICT_EQUAL d/t |
| func_unpacked_table_arg_bit_accum (u, 38) | CMP: the elaborated package parameter `A2X` (the actual of `aes_mvm(d, A2X)`) typed with the formal's element typespec in golden, its own in ours | evalFunc's argument binding writes through the reference to the elaborated package's parameter when the value is not substituted by a constant | **§ pkgParamArgRebindTop688** | 38/38 -> 38/38 (the rest: parents and shared cont_assigns neither comparator reads) | STRICT_EQUAL d/t |
| AssignmentPatternInAssignmentPattern (s, 154/150) | STRICT fullname: the outer pattern's ref_typespec of the elaborated import copy named `work@top` and parented at the operation in golden, unparented and unnamed in ours | impPatCopyFirstListingUnparented215 strips the reference law 530 minted for the instance's read; golden keeps it on the first listing | **§ impPatFirstReadRefKeeps688** | 154/150 -> 154/150 | STRICT_EQUAL d/t |
| func_const_table_packed_elem_select (u, 22) | first: package 2-D typedef copies (pass 680's ground). Also the elaborated package parameter `RndCnstRandPermDefault` (a concatenation) passed to `perm_data`: golden rebinds it to the formal's typespec | the second is the P law's cause | partly (the P law moves it) | 22/22 -> 14/14 | CMP_NOTEQUAL (the first cause) |
| unit_typedef_bits_port_width (u, 37) | golden mints `logic_net (work@b.op_e)` for `$bits(op_e)` when the `$unit` typedef sits in an earlier file; in one file it folds the call (U u02 STRICT_EQUAL) | Surelog contradicts IEEE 1800-2017 6.10 (implicit nets only in port expressions, instance terminals, continuous-assignment left sides) and 20.6.2 / 3.12.1 | no: left for the user (cases/U/u01_two_files) | 37/37 | open |
| typedef_chain_dims (u, 39) | the elaborated `data_t [3:0] arr` is a logic_var with typespec `data_t` in golden, a packed_array_var with logic_var elements in ours | packed array over a named type (pass 687's ground) | no | 39/39 | open |
| struct_array_elem_pattern_assign (u, 52) | the cast `2'(k)` folded in g_leaf (pass 683 found no rule) plus constant parents | — | no | 52/52 | open |
| array_var_elem_copy_field_write (u, 86) | struct_typespec end span (46:28 vs 23:4) at the `'{default: PredecDefault}` sites, golden's weak struct copies | — | no | 86/86 | open |
| const_func_case_chain (u, 43) | return constants stamped with the function's return typespec (10 refs), typedef copies | long tail | no | 43/43 | open |
| param_default_pattern_packed_words (u, 40) | typedef copies, unparented generate cont_assigns | long tail | no | 40/40 | open |
| typeparam_cast_in_genblock (u, 151) | type parameter (pass 686's ground) | — | no | 151/151 | open |
| loopvar_param_struct_elem_guard (u, 169) | members of a pattern-valued package parameter (pass 684's ground; its binary does not move it) | — | no | 169/169 | open |

## The laws

**§ exportCloneCallArgOwnFormal688** (UhdmExporter.cpp, in the formal-copy
re-point of importedFreeCallTakesFirstListingImport227 / law 231; switch
`R11U688_CLONECALLARG_OFF`). A call bound to a package's import clone of a
subroutine (`top_pkg::inc` of `base_pkg::inc`, through `export` and a
wildcard import, or qualified): the argument's typespec was the home
listing's formal copy (same kind, name and span, alias `base_pkg::nib_t`),
golden's is the clone's own copy (alias `nib_t`). The stamp is re-pointed
when it is a typespec of the callee formal copy's kind, name and span whose
alias names another typedef. The home-package call (x02), a formal without
an alias (x08 `logic [3:0]`, x10 `int`) and an always_comb call (x06, golden
on the base) are left. A call written with another package's name than the
clone's (`base_pkg::inc` in a package function of a package importing
`top_pkg::*`, x23; `zp::zf` in `ap`, probe r11u492repro RC rc04) binds the
clone in ours while golden keeps the home copy: the law abstains (the call's
written qualifier is kept in its name).

**§ pkgParamArgRebindTop688** (ExprEmit.cpp records at the call's argument
stamp, UhdmExporter.cpp applies design-final; switch
`R11U688_PKGPARAMREBIND_OFF`). A package parameter written bare (wildcard,
explicit or body import) as the actual of a call that is a continuous
assignment's (or net declaration assignment's) whole right side: golden's
ELABORATED package parameter takes the formal's typespec (evalFunc binds the
formal through the reference to the elaborated parameter), when its
param_assign's right side is not a constant. Qualified `pk::T` (p08), the
call under an operator (p06), a procedural call (p05) and a module
localparam (p04) are left; a value Surelog folds to a constant (p18, p19) is
not rebound.

**§ impPatFirstReadRefKeeps688** (ParamEmit.cpp, in
impPatCopyFirstListingUnparented215; switch `R11U688_READREFKEEPS_OFF`).
The first listing's copy of a package pattern parameter which the instance's
source reads and which law 530 typed with its reference (importNestedPatTs530
for a nested pattern, importBailPatTs530 for a flat one with a cast member,
probe im05): golden keeps that reference parented at the operation and named
by the instance (`work@top`, `work@top.u1`), where law 215 unparented it and
cleared the name. A flat member list of plain values (q07), which law 530
does not type, keeps law 215; an unread parameter (q11) is left. (A first
draft required a nested member and missed im05: the gate's probe stage
showed it, the predicate is law 530's reference alone.)

## Coverage

Every grid in both modes, pristine against this pass (`prun.sh`), object
check (`lcobjects.sh`, idnew) on every grid in both modes. Instances: 1, 2
and 3 (x13, x13b, x_i2b, x_i3b; p12, p15, p_i2, p_i3; q10, q12, q_i2,
q_i3), generate-for with 3 iterations (x14, x_gfc; p13, p_gf; q13, q_gf),
generate-if (x12, x_gi; p11, p_gi; q_gi). Each switch off gives back the
base's database on every case of its grid (23/23, 18/18, 17/17).

Probe: tests/probe/r11u530repro IM im05 and im06 go from STRICT fullname to
STRICT_EQUAL (the Q law), the other IM cases are byte-identical.
tests/probe/r11u492repro RC: byte-identical to the base (rc04 regressed
under the first gate's binary, before the qualifier abstention).

## First gate (superseded)

The first gate's binary (the Q law with a nested-member clause, the X law
without the qualifier abstention): probe regressions=1 (r11u492repro RC
rc04_qualified_call EQUAL -> STRICT name) conversions=1 (im06); surelog
regressions=0 conversions=2; uhdm2rtlil regressions=0 conversions=4. Both
laws were corrected (above) and the gate run again on the final binary.

## Residues

- P (p01 and every converted cell): golden keeps the parameter's typespec
  from before the rebind (array_typespec under the elaborated parameter, its
  element and reference) among the weakly referenced objects; our collection
  drops it once nothing refers to it. Ours-only keys fall by 3, golden-only
  rise by 3; neither comparator reads them.
- P p03, p10, p18, p19: an older law's residue, the definition module's
  import copy of a constant parameter rebound (7 or 4 line fields); p10 had
  14, this law's 7 are gone. p07: a constant first argument (folded call),
  CMP_FAIL on the base; STRICT type default after, CMP_FAIL elaborated.
- Q q01, q04: the unread flat parameter `F` beside the nested one: its
  reference stays parented at its operation as on the base (golden's is
  unparented, weakly referenced). The key count swaps (idnew 1) because the
  nested `A`'s reference is now parented as golden's.
- X x24 (a call qualified by the clone's package in a package function):
  the law fires, CMP_FAIL on the base and after for another cause.
- X x15, x18 (constant actuals), x16 (explicit import), x_i2 / x_i3 / x_gf
  (unpacked ports of the exported typedef), x_gfb (generate-block variable
  of the exported typedef): other causes, NOTEQUAL on the base and after.
- U u01: Surelog's implicit net for `$bits` of a `$unit` typedef in an
  earlier file (see the table); u02 is the one-file pair, STRICT_EQUAL.

## Predicted movers of the gate (probe, surelog, uhdm2rtlil)

Conversions: uhdm2rtlil lrm_package_export and
func_unpacked_table_arg_bit_accum (default and testflags), Surelog
AssignmentPatternInAssignmentPattern (default and testflags), probe
r11u530repro IM im05 and im06, and the 58 new cases of
tests/probe/r11u688repro. Content movers without a verdict change:
func_const_table_packed_elem_select (22 -> 14). No regression.

## Gate (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0:
probe regressions=0 conversions=3 (r11u530repro IM im05, im06;
v11u530repro IM a_port_named_same, not predicted: the same law 530 reference)
only-fresh=58 (the new cases, all EQUAL); surelog regressions=0
conversions=2 (AssignmentPatternInAssignmentPattern d/t); uhdm2rtlil
regressions=0 conversions=4 (func_unpacked_table_arg_bit_accum,
lrm_package_export d/t). The downstream and sv-tests stages were not run
(no target there); the verifier's gate covers sv-tests.

Content scan against the control sweep of the base: the conversions above,
func_const_table_packed_elem_select d/t (key distance 22 -> 14, the P law;
golden's rebind of `RndCnstRandPermDefault`), and 44 open rows (the ibex
family, prim_lfsr_perm, ApbSlave, MiniAmiq, Scoreboard, SeqDriver,
SimpleUVM, both modes) whose databases differ from the control's only by the
checkout path inside `__FILE__` strings and the columns after them: the
control was swept in another checkout. Each of the 44 is byte-identical to
the base binary run in this pass's checkout.
