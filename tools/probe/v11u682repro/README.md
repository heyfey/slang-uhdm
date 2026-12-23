# Pass 682, verifier (v11u682repro)

Base 54e847917 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch applied in its worktree. Direction everywhere: golden
(Surelog) first, base second, ours third. Both modes (default, `-elabuhdm`).

## Verdict

| law | verdict |
|---|---|
| § bitsLiteralArgKeeps682 | ACCEPT-WITH-FIX (§ bitsLitUnsizedCloneTsCopy682v, § caOpDelayElabFolds682v, § bitsLitIdxLhsShares682v) |
| § caBitsLiteralShares682 | ACCEPT-WITH-FIX (§ caOpDelayElabFolds682v, § caParenRefDelayIsRef682v) |
| § caRefDelayDefNoSysTs682 | ACCEPT (§ caParenRefDelayIsRef682v widens it to `#(D)`) |
| § tdElemElabCopyGenScope682 | ACCEPT-WITH-FIX (§ tdElemGenVarKeepsAlias682v) |

No independent verifier note applies: this is the verify-pass.

## Reproduction

The implementer's 54 gate cases (`tests/probe/r11u682repro`) read
STRICT_EQUAL in both modes on the implementer's binary and on the verified
one. The two claimed rows, uhdm2rtlil `unpacked_elem_packed_row_select` and
`unsized_literal_wide_xz`, read CMP_FAIL on the base and STRICT_EQUAL in both
modes on the verified binary.

## The master's findings

1. **Golden's objects lost (k34, h03 `wire [7:0] n2 = $bits('1);`, and the
   cont-assign twin k01).** Read object by object: Surelog's
   writeCont_assign clones a cell whose right side holds an unsized constant
   after it stamped the kept call's result reference, so in golden the
   reference of the clone binds a COPY of the left side's typespec parented at
   the reference; in the elaborated view the listed clone's reference binds
   that same copy, and the definition cell stays reached through it. The
   pass wrote no copy: in the elaborated view the base's objects that golden
   also holds were left unreached. Fixed by § bitsLitUnsizedCloneTsCopy682v
   (src/ModuleEmit.cpp at both stamps, the continuous assignment and the net
   declaration assignment; src/UhdmExporter.cpp in the drain of the pending
   system-call typespecs; state in src/law/LawState.h). A reference delay
   clones before the stamp: no copy (golden the same). The 12 keys left in
   `unsized_literal_wide_xz` were exactly those copies; the row is
   STRICT_EQUAL. On the verified binary no cell of any grid holds fewer of
   golden's objects than the base, except DX/opfirst_s (below).
2. **Sharing by delay.** Grid DL (no delay, `#1`, `#D`, `#(D + 1)`,
   `#(1, 2)`, `#(D, 2)`; sized and unsized; one instance, two, an override)
   and DX (`#(1 + 1)`, `#(D * 2)`, `#(D)`, `#L`, `#(1:D:3)`, `#(D + 1, 2)`).
   Golden: in the elaborated view a delay that is one binary operation gives
   a listed cell that is not the definition's (the right side folded to a
   constant); in the default view it shares. A min:typ:max value and every
   two-value list share. The pass shared and kept the call in the elaborated
   view of an operation delay: § caOpDelayElabFolds682v makes both the share
   and the elaborated keep abstain there (the folded constant golden writes is
   the base's delay emission and stays a residue). `#(D)` is written by golden
   as the reference `#D` is (ref_obj); ours writes an operation (older
   cause), so § caParenRefDelayIsRef682v reads the syntax for the three delay
   tests of the pass. `$signed`, `$unsigned`, `$clog2` of a literal under a
   reference delay: STRICT_EQUAL (DF *_ref). A user function under a reference
   delay is not stamped on the base and is unchanged.
3. **`$bits` written twice in a select index.** The second copy was the
   base's fresh elaborated cell for a select on the left of an unpacked array
   (callIdxLhs): the base writes it for every index; golden shares the
   definition's cell. For a `$bits(<literal>)` index the fresh cell now kept a
   second call; § bitsLitIdxLhsShares682v shares the definition's cell there
   (SY arr_bits_s/u/str STRICT_EQUAL both modes; a literal, a `$clog2` and a
   signal's `$bits` index equal before and after). Homes of h01 (grid HL) and
   argument kinds of h02 (grid HA): equal objects in a localparam, a
   parameter operand, a function, a flip-flop, a case arm, a ternary, a
   replication, a part select, an initial block, a string and a zero
   argument; a range and a generate condition fold in golden and ours.
   Residues (base causes): the elaborated pattern member (golden keeps, ours
   folds), a concatenation of literals as argument, an operation over the
   call (evaluator), a generate body.
4. **tdElemElabCopyGenScope682 over g01 to g03.** g03 lost golden's alias
   clone of `var t b [2]` in a generate block: golden keeps the alias clone
   parented at the element variable of a `var`-qualified declaration (grid TV
   gen_var, gen_var_init against gen_plain). § tdElemGenVarKeepsAlias682v
   makes the law abstain there; no key of g01 to g03 is below the base now.
   The keys left in g01 and in `unpacked_elem_packed_row_select` are the
   base's (the row is STRICT_EQUAL; its residual keys before were the
   callIdxLhs bit select and cell of lines 5 and 6, present on the base).
5. **k13_ca_signed.** The int_typespec of the signed literal argument had no
   parent; golden parents it at the literal's reference. Written in
   § bitsLitUnsizedCloneTsCopy682v's stamp; k13 reads no new object.

## Grids (tools/probe/v11u682repro, generators gen_grid.py, gen_sx.py, gen_homes.py, gen_tv.py)

160 cells besides the implementer's (DL 36, DF 12, NW 28, DX 12, SY 14, HL 14,
HA 14, UC 5, TV 8; plus the master's g01 to g03, h01 to h03). The cells equal
in both modes on the verified binary are under
`tests/probe/v11u682repro/cases` (63); the rest stay under `cases` here.
Judged by the object lists (lcobjects.sh, idnew.py): no FLAG (no reached
object golden and the base lack, no new parentless object) in either mode on
any cell, none farther from golden than the base by dump lines.

One key below the base: DX/opfirst_s (`#(D + 1, 2)`), `operation 3:12
^operation` 2/2/1. The base's second one was the operation of its own
(fresh, wrongly shaped: the operand a constant `D + 1`) elaborated cell; golden
shares, so the verified binary shares too; golden's second operation is the
inner `+` of the definition's delay, which ours writes as on the base (base
cause). Named residue, not a loss of the law.

## Switch-off identity

231 cases (every case of r11u682repro, v11u682repro, lc682, the two rows),
both modes, 462 comparisons each:

- `R11U682_OFF=1` vs the pristine binary: 462 SAME.
- the four `R11U682_*` switches together vs pristine: 462 SAME.
- `R11V682_OFF=1` vs the implementer's binary: 462 SAME.
- the five `R11V682_*` switches together vs the implementer's binary: 462 SAME.

## Predicted movers (written before the gate)

- uhdm2rtlil: `unpacked_elem_packed_row_select`, `unsized_literal_wide_xz`,
  default and elaborated mode, to STRICT_EQUAL.
- probe: the new cases of r11u682repro and v11u682repro, all STRICT_EQUAL.
- surelog: none (one source holds `$bits` of a literal, in a localparam; its
  content may move without a status change).
- svtests: none (no source holds `$bits` of a literal).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, after `scripts/law_index.py`: exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=117 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers: uhdm2rtlil `unpacked_elem_packed_row_select` and
`unsized_literal_wide_xz`, default and testflags, CMP_NOTEQUAL to CMP_EQUAL,
as predicted; probe only-fresh 117 = the implementer's 54 cases and the
verifier's 63, all equal. (A first start of the gate was stopped in its first
stage because tests/LAWS.md had gone stale with this README; the gate above
is the one run.)

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of
54e847917: 56184 pairs differ in bytes, 55858 STRICT_EQUAL, 4
RAW_STRICT_EQUAL, 117 ONLY_SWEEP (the new probe cases), 203 NOT_EQUAL and 2
STRICT_NOTEQUAL. Of the 205 moved pairs two are the pass's conversions
(`unpacked_elem_packed_row_select`, `unsized_literal_wide_xz`, both modes);
the other 201 (the UVM rows of the Surelog corpus, the ibex rows and
prim_lfsr_perm of uhdm2rtlil in both modes, 156 UVM-based sv-tests rows) were
rerun with the base binary on their own command lines in this worktree: all
201 read STRICT_EQUAL against the verified binary's database
(`uhdm-strictcmp --canon-fullname 2`). They moved by the checkout path alone;
no open row's content moved.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 683, landing binary
against the binary of that head: 6 held-out cells (`landing/`) and
the first pair of every clause table, 24 cells, both modes. Every
run exits 0. In each mode 12 convert to STRICT_EQUAL (`landing/g01`
and eleven pair cells), 3 stay equal and 9 stay open; no cell reads
further from golden than the base. No cell holds fewer of golden's
objects than the base (over all cells golden's objects missing 931
to 536; `landing/h03`, the delays and net declarations the first
check found losses in, 55 to 10 and 88 to 16; `landing/h01` 30 to 6
and 47 to 13; `landing/g03` 38 to 34 and 42 to 38), none holds a
key above golden's and the base's count, none a new object without
a parent that golden does not have; reached objects beyond golden
over all cells 589 to 294.

### The landing gate

Full gate on the landing binary of passes 682 and 684 together (one
gate, one commit per pass), exit 0, regressions=0 on all five
stages. Of this pass: uhdm2rtlil 4 conversions
(unpacked_elem_packed_row_select and unsized_literal_wide_xz in
both modes); downstream unsized_literal_wide_xz from DIVERGENT to
IDENTICAL; Surelog and sv-tests: no row changed. Probe: 117 new
cases, all equal; no older case moved. Content scan against the
control sweep: beside the converted rows of the two passes one open
row moved, struct_array_param_pattern (pass 684's).
