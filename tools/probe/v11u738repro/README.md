# Pass 738, verifier (v11u738repro)

Base 333323b29 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer: tools/probe/r11u738repro.  Verdict: **ACCEPT-WITH-FIX**
(three fixes, every law kept).

| Law | Verdict |
|---|---|
| § ovCmpFoldBin738 | ACCEPT-WITH-FIX: § ovCmpFoldWrap738v (it wrote a bit golden does not write where an operand wraps, a wide reduction or nand, or a cast of a >64-bit operand) |
| § genLpConnValueAtDecl738 | ACCEPT-WITH-FIX: § genLpConnHighConnOnly738v (it fired in the BODY of an interface instantiated in a generate block: Tnoc's 360 objects, none of them golden's at that place) |
| § pkgRetArgValuedNameBare738 | ACCEPT |
| § pkgArrParamRefCopyFile738 | ACCEPT |
| § pkgFnLocalDimEnumBinds738 | ACCEPT-WITH-FIX: § pkgFnLocalDimEnumUnqual738v (a package-qualified enum name `p::A` stays unbound in golden; the law bound it: a base-equal cell left equal) |
| § macroDeclNetUseSiteOrder738 | ACCEPT |

ibex_cs_registers reads STRICT_EQUAL in both modes on the verified binary
(27413 / 27323 objects, rerun from the gate's command lines).

## Reproduction

- ibex_cs_registers, both modes: patched STRICT_EQUAL; base CMP_FAIL.  One
  switch off at a time: OVCMPBIN -> NOT_EQUAL at the param_assign constant
  10:33 (golden BIN 1'b0 size 1); GENLPCONN -> NOT_EQUAL at the bit_select
  index constant 1434:41 (golden UINT:3 size 32); PKGARRFILE -> STRICT_NOTEQUAL
  file (ibex_cs_registers.sv against ibex_pkg.sv at 24:67, 25:67).
  `R11U738_OFF=1`: the base's bytes in both modes.
- The master's held-out cells (verified binary; golden objects ours lacks /
  ours golden lacks, base -> patched): x03 0/0 -> 0/0, STRICT_EQUAL both
  modes; x04 0/60 -> 0/0, STRICT_EQUAL both modes; x01 8/56 -> 8/14
  (elab 10/56 -> 10/14); x02 3/21 -> 3/0 (elab 5/22 -> 5/1).
  - x01: the whole residue is instance l6 (`C === 10`): its subtree is the
    base's bytes in both modes (0 diff lines); golden keeps the operation.
    `&&`, `||`, `!` and `?:` (l8..l11) are equal to golden on the base
    already (UINT:0, UINT:0, UINT:1 and BIN:0 in m1; 0 diff lines in m0 and
    m1, both modes): none of them is a residue.
  - x02: the int formal read as `U[0]` (instance c): golden's cont_assign
    with Rhs the shared constant 1'b1 at 7:34; ours has none (default) or
    keeps a bit_select (elab).  The base's: the same objects missing on the
    base.
- Implementer's 115 equal cases: 230 / 230 cell-modes STRICT_EQUAL on the
  verified binary; residues unchanged.

## Switch-off identity (verified binary, both modes)

600 cell-modes (the implementer's 151 cells and 149 of mine): with
`R11U738_OFF=1 R11V738_OFF=1` the pristine binary's bytes on all; with
`R11V738_OFF=1` the implementer's binary's bytes on all; with a law's own
switch the pristine bytes on every cell of that law's grid (270).  Neighbour
probe cases (passes 8, 93, 431, 492, 522, 534, 538, 557, 576, 602, 650, 690,
707, 722, 725 to 728, 734 with their verifiers, r10buvm8: 1836 cases, 3672
runs): byte-identical to the base, exit 0.

## Fixes

- **§ ovCmpFoldWrap738v** (src/ParamEmit.cpp, `R11V738_CMPWRAP_OFF`).
  Golden's comparison fold reads operands as unbounded 64-bit integers, so
  its bit is not the LRM's where an operand's own arithmetic wraps at its
  width; the implementer's abstentions covered `-` and negatives only, and
  the law wrote the LRM's bit (neither golden's nor the base's) in: addwrap
  `C + 4'd1 == 4'd0` (C = 15: golden 0, LRM 1), mulwrap, shlwrap, powwrap
  (`2**C == 0`, C = 32), redorw (`|C` with bit 32 set: golden reads bits 0..31),
  rednand (`~&` over 4 bits), and wcast0 (`8'(C)` of a 72-bit C: golden
  keeps the OPERATION).  The fix abstains where an `+ * << **` node's exact
  value differs from its value at its width, where `|` reads a set bit above
  31, where `~&` is not over 32 bits, and on an explicit cast of an operand
  wider than 64 bits.  Pairs (fold / abstain, one line apart): W/addnw-addwrap,
  mulnw-mulwrap, shlnw-shlwrap, pownw-powwrap, redorlo-redorw,
  rednand32-rednand, wcs0-wcast0.  In each abstaining cell the other
  instance (no wrap) still folds to golden's bit.
- **§ genLpConnHighConnOnly738v** (src/ExprEmit.cpp,
  `R11V738_GENLPCONNHC_OFF`).  genvarConnFold stays set over the whole body
  of an INTERFACE instantiated in a generate block, so the law fired on
  reads in the interface's own processes (Tnoc tnoc_flit_if
  `flit[FLIT_INDEX]` in an always_comb, 180 fires a mode).  Golden writes
  no constant there (D/b_ifcgen: the definition's ref_obj only; patched
  idnew=1, 6 int_typespec beyond golden and base).  The fix keeps the law to
  a localparam whose generate block encloses the instantiation (its path a
  prefix of genConnPrefix).  Pair D/b_ifcport (an interface instance's port
  connection in the block: golden UINT size 32 + int typespec, folds) against
  D/b_ifcgen (the body read: abstains); this pair varies where the
  localparam stands relative to the instance, in more than one line.
  After the fix Tnoc's databases are the control's bytes in both modes.
- **§ pkgFnLocalDimEnumUnqual738v** (src/TypeEmit.cpp,
  `R11V738_DIMQUAL_OFF`).  G/g_other (`q::QA == ~q::QB` in package p) and
  G/g_selfq (`p::A == ~p::B`) are STRICT_EQUAL on the base and the law
  bound the qualified names golden leaves unbound (a break).  An unqualified
  name imported from another package IS bound by golden (G/g_imp, converts).
  The fix binds only names written without `::`.  Pair G/g_enum - G/g_selfq.

## Attack grid (verified binary, both modes; idnew 0 in every cell)

| Grid | Axes | cells | base equal | ours equal | right->wrong |
|---|---|---|---|---|---|
| C, W, X | widths 33..72, bit 31/63 set, mixed sign, cmp of cmps, + * << ** / ?: ! ~ & ~& ~| | ^, unsized '1 'd, concat, part/bit select, $bits, string, real, cast and concat actuals, second level, x01..x04 | 56 | 1 | 37 | 0 |
| D | int, int unsigned, byte, shortint, integer, bit, enum, untyped, based/sized init; index, sum, part-select, replication, whole actual; nested, inner, if, else, shadowing, from the genvar; named, positional, instance array, gate, interface port; assign / always outside a connection; interface in a generate block | 38 | 7 | 21 | 0 |
| E | enum, formal, local, package parameter, other-package parameter, imported enum, cast/expr return, call statement, cast argument, module function, class method | 13 | 6 | 11 | 0 |
| G | enum, parameter, both, nested ?:, two dims, other-package qualified, own-package qualified, imported, bare, ascending range | 10 | 3 | 8 | 0 |
| F | three files: package/reader/instance split, reader includes package, all in one, package+reader in one include, override instance | 6 | 2 | 5 | 0 |
| K | macro from an include, two nets, int variable, used twice, interface, package, same line, wire with init, object-like decl list, generate, non-top, macro after the written net, object-like type macro | 14 | 5 | 14 | 0 |

Coverage of ovCmpFoldBin738 per instance (both modes, 252 instance
readings): 186 fold to golden's bit, 66 abstain (golden's bit not the LRM's,
or golden keeps an operation, or a gap), 0 fold to another bit.

Comparison fold, golden against the LRM, every abstention clause: signed
negative od_sgn (golden 1, LRM 0), od_sgnlit (0 / 1), od_subwrap (0 / 1),
u31neg (1 / 0); 64-bit with bit 63 w64b63 (0 / 1), 72-bit wshr72 (0 / 1);
x/z of_xz (0 / x).  Cells where the clause abstains but golden's bit IS the
LRM's (narrower than golden, residues): od_neg, od_sgncast, od_wide.
Gaps where golden folds and the law does not: real operands (of_real, real4:
golden right), string compare (str), `bit'(C == 10)` (castact), a second
level `.U(V)` (lvl2, lvl2loc: golden passes the BIN on).  Identity: golden
writes one BIN constant per instance, its parent the reader's cont_assign
(x01 m1.l0 subtree equal to golden, strict comparator binds it).

## Residues

tools/probe/v11u738repro/cases: W (7, abstentions above), C (w64b63, wshr72,
u31neg, castact, str, real4, real4ok, lvl2, lvl2loc, wcast), X (x01: `===`;
x02: the base's bit-select read), D (t_byte, t_shortint, t_integer, t_based,
t_sized, t_untyped, t_enum, u_whole, u_psel, u_rep, c_gate, b_ifc*, a_ifc*:
the interface-body reads are the base's bytes), E (e_other2: golden replaces
another package's parameter by its constant; e_otherl STRICT_NOTEQUAL
fullname), G (g_bare: the folding listing folds a bare enum name; g_range),
F (f3f: the override instance, structural).  ibex_top's third cause: the
pair H/h13 (fails) against H/h10 (equal) confirmed on the verified binary,
left for the next pass.

## Macro net order: reach before the gate

A trace sweep of the implementer's binary over the surelog, uhdm2rtlil and
svtests stages (R11U738_TRACE): the law fires in uhdm2rtlil asgn_binop,
ibex_if_stage, ibex_load_store_unit, ibex_wb_stage (bytes equal to the
control: no order change), ibex_top, ibex_top_tracing; svtests
basejump bsg_launch_sync_sync and bsg_sync_sync (EQUAL, stay EQUAL),
black-parrot (6 rows) and rsd (SURELOG_CRASH: no golden, no database kept).

## Passes 735 and 729 (landed after the base)

No hunk of this patch overlaps theirs.  Nearest: 729's emitParameters
default-fill hunks (defaultFillLeafReadShares729, base line about 25329)
stand about 1100 lines after ovCmpFoldBin738's arm (24223) in the same
function, outside the override else-if chain; 729's ExprEmit hunk
(namedBasePackedDimsLocalIsRefVar729, 44462) about 1900 lines after
genLpConnValueAtDecl738 (42536).  735's hunks (ExprEmit 36395 and 68747,
ParamEmit 32989 and 47296, ModuleEmit) are far from every hunk here.
Neither touches TypeEmit 41079, UhdmExporter 33695 or EmitHelpers.h.

## Predicted movers (written before the gate)

- probe: only-fresh = the new cases of tests/probe/r11u738repro (115) and
  tests/probe/v11u738repro (96), all EQUAL; no other probe row moves.
- uhdm2rtlil: CONVERSION ibex_cs_registers default and testflags
  (CMP_NOTEQUAL -> CMP_EQUAL); content moves, verdict stays: ibex_top and
  ibex_top_tracing (both modes).
- surelog: no mover, no content move (Tnoc equals the control's bytes).
- svtests: no status change; content may move on SURELOG_CRASH rows
  black-parrot and rsd (no database kept); tnoc unchanged.
- regressions=0 in every stage.

## Gate

Verified binary (md5 af218f7808b117c1bb8556f0ed5a58d1), `tests/sweep.sh
--corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=211` (115 + 96 new
  cases, all EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`; Earlgrey_0_1 testflags
  CMP_NOTEQUAL (no timeout); the one TIMEOUT is Google testflags, as in the
  control.
- uhdm2rtlil: `regressions=0 conversions=2`: CONVERSION ibex_cs_registers
  default and testflags CMP_NOTEQUAL -> CMP_EQUAL.
- svtests: `regressions=0 conversions=0 changes=0`.

Movers as predicted.

## Content scan against control/333323b29

217 pairs moved: 211 new probe cases (ONLY_SWEEP) and 6 rows:
ibex_cs_registers (both modes: the conversion), ibex_top and
ibex_top_tracing (both modes: 16 keys changed in each, every one toward
golden, 0 away, 0 keys beyond golden and the control; distance 11573 ->
11541 and 15295 -> 15263: the enum-argument ref_typespecs of
prim_mubi_pkg golden lacks).  No surelog row (Tnoc stays the control's
bytes after § genLpConnHighConnOnly738v) and no sv-tests row moved.
uhdm2rtlil rows whose bytes moved with the verdict not equal (where a
downstream verdict can move): ibex_top, ibex_top_tracing.

## Slips

- One build was started under `timeout 170` and killed; rerun detached.
- One grep for FLIT_INDEX read the main checkout's Tnoc sources (read only);
  later reads used the worktree's copy.
- A neighbour rerun was first started from the wrong directory (relative
  case paths, both binaries failed); rerun from the worktree: 3672 runs
  byte-identical, exit 0.

## Landing check (master, land-change 1a)

The verified patch on the head three landings later (passes 735,
729 and 737 beneath it; it applied without a conflict). Four
held-out cells of the master (`landing/x01` to `x04`: the twelve
operators, formal types and readers, instance contexts, operand
forms), the 18 cases of the first pair of every law (the two-file
pair with both files), in the default mode and with `-elabuhdm`,
control binary of the head against the landing binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No key above golden's and the control's count, no cell
  holding fewer of golden's objects than the control.
- x03 and x04 go from CMP_FAIL to STRICT_EQUAL in both modes. x01
  and x02 move toward golden (objects of ours golden lacks: 56 to
  14 and 21 to 0) and keep the residues named above (`===`, the
  bit-select read of an int formal).
- Pair cells: the first case of every pair converts in both modes
  (nine of nine; the two-file case from STRICT_NOTEQUAL `file`),
  the second is equal before and after or the abstaining side.
- The pass's own 288 cases (both directories, tests and tools) on
  the landing binary against the verifier's binary: the same bytes
  in both modes, 288 of 288; 220 read STRICT_EQUAL in each mode.
ibex_cs_registers is a project row: the gate below reads it.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Movers, all predicted: uhdm2rtlil
ibex_cs_registers converts in the default mode and with the test's
flags (CMP_NOTEQUAL to CMP_EQUAL, strict equal); the 211 new probe
cases read EQUAL. No Surelog, sv-tests or downstream row moves.
Content scan against the control sweep of the head: the converted
row and the open rows ibex_top and ibex_top_tracing in both modes
(16 keys each, toward golden); nothing else.
